"""Operator-only bounded restore; never opens the production data directory."""
import argparse, gzip, hashlib, json, os, sqlite3, tarfile, time
from pathlib import Path

def sha(data):
    return hashlib.sha256(data).hexdigest()

def save(path, value):
    path.write_text(json.dumps(value, indent=2, ensure_ascii=False) + "\n")
    path.chmod(0o600)

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--backup-root", required=True)
    p.add_argument("--root", required=True)
    p.add_argument("--freeze", required=True)
    args = p.parse_args()
    os.umask(0o077)
    started = time.monotonic()
    f = json.loads(Path(args.freeze).read_text())
    base, root = Path(args.backup_root).resolve(), Path(args.root).resolve()
    if root.parent != Path("/local/brk/experiments") or root.exists():
        raise ValueError("A new direct child of /local/brk/experiments is required")
    snap = base / f["snapshot"]
    raw_manifest = (snap / "manifest.json").read_bytes()
    if sha(raw_manifest) != f["snapshot_manifest_sha256"]:
        raise ValueError("Frozen snapshot manifest differs")
    manifest = json.loads(raw_manifest)
    archive = base / f["source_archive"]
    if sha(archive.read_bytes()) != f["source_archive_sha256"]:
        raise ValueError("Archived runtime source differs")
    root.mkdir(mode=0o700)
    raw_dir, data, src = root / "raw-databases", root / "data", root / "src"
    for folder in (raw_dir, data, src):
        folder.mkdir()
    save(root / "freeze.json", f)
    (root / "snapshot-manifest.json").write_bytes(raw_manifest)
    dbchecks = {}
    for name, desc in manifest["databases"].items():
        if Path(name).name != name or Path(desc["archive"]).name != desc["archive"]:
            raise ValueError("Invalid database namespace")
        raw = gzip.decompress((snap / desc["archive"]).read_bytes())
        if sha(raw) != desc["sha256"]:
            raise ValueError("Database digest differs: " + name)
        (raw_dir / name).write_bytes(raw)
        (data / name).write_bytes(raw)
        with sqlite3.connect(data / name) as c:
            if c.execute("pragma integrity_check").fetchone()[0] != "ok":
                raise ValueError("Database integrity failed")
        dbchecks[name] = {"sha256": sha(raw), "bytes": len(raw), "integrity": "ok"}
    with tarfile.open(archive, "r:gz") as tar:
        for member in tar:
            name, dest = Path(member.name), (src / member.name).resolve()
            if name.is_absolute() or ".." in name.parts or not dest.is_relative_to(src):
                raise ValueError("Unsafe archived source path")
            if member.isdir():
                dest.mkdir(parents=True, exist_ok=True)
            elif member.isfile():
                dest.parent.mkdir(parents=True, exist_ok=True)
                with tar.extractfile(member) as stream:
                    dest.write_bytes(stream.read())
                dest.chmod(0o600)
            else:
                raise ValueError("Linked or special archived source rejected")
    profiles = {}
    for name in ("linux-policy.json", "execution-profile-linux.json", "compiler-profile-linux.json"):
        raw = (snap / name).read_bytes()
        json.loads(raw)
        profiles[name] = {"file_sha256": sha(raw)}
        (data / name).write_bytes(raw)
    with sqlite3.connect(data / "tasks.db") as c:
        c.row_factory = sqlite3.Row
        old = dict(c.execute("select * from m3_tasks where id=?", (f["original_task_id"],)).fetchone())
        candidate = json.loads(old["candidate"])
        if candidate["workspace_id"] != f["workspace_id"] or candidate["revision_hash"] != f["revision_hash"]:
            raise ValueError("Selected revision binding differs")
        w = dict(c.execute("select * from m5_workspaces where id=?", (f["workspace_id"],)).fetchone())
        if (w["head"], w["contract"], w["research"]) != (old["head"], old["contract"], f["research_id"]):
            raise ValueError("Workspace context differs")
        oa = c.execute("select result from m3_attempts where id=?", (old["current_attempt"],)).fetchone()
        result = json.loads(oa[0])
        if old["state"] != "verified-lemma" or sha(old["source"].encode()) != f["original_generated_source_sha256"]:
            raise ValueError("Original accepted source differs")
        if result["package_binding"]["target_digest"] != f["original_target_digest"]:
            raise ValueError("Original target differs")
        tasks = [dict(t) for t in c.execute("select id,candidate,current_attempt,state from m3_tasks where research=?", (f["research_id"],))
                 if json.loads(t["candidate"]).get("workspace_id") == w["id"]]
        if w["prepare_task"] not in [t["id"] for t in tasks]:
            raise ValueError("Preparation task not in workspace history")
        count, total, attempts = 0, 0, []
        for task in tasks:
            for a in c.execute("select id,state from m3_attempts where task=?", (task["id"],)).fetchall():
                attempts.append(dict(a))
                for row in c.execute("select path,sha256 from m3_artifacts where attempt=?", (a["id"],)).fetchall():
                    rel = Path("artifacts") / a["id"] / row["path"]
                    if rel.is_absolute() or ".." in rel.parts:
                        raise ValueError("Unsafe evidence path")
                    desc = manifest["files"].get(rel.as_posix())
                    if not desc or desc["sha256"] != row["sha256"]:
                        raise ValueError("Evidence absent from frozen manifest: " + str(rel))
                    original = base / rel
                    if original.is_symlink() or not original.resolve().is_relative_to(base):
                        raise ValueError("Linked evidence rejected")
                    payload = original.read_bytes()
                    if sha(payload) != row["sha256"]:
                        raise ValueError("Evidence digest differs")
                    dest = data / rel
                    dest.parent.mkdir(parents=True, exist_ok=True)
                    dest.write_bytes(payload)
                    count, total = count + 1, total + len(payload)
        revisions = [dict(r) for r in c.execute(
            "select hash,parent,format,length(source) as source_bytes from m5_revisions where workspace=? order by created", (w["id"],))]
        prep = dict(c.execute("select * from m3_tasks where id=?", (w["prepare_task"],)).fetchone())
        pr = json.loads(c.execute("select result from m3_attempts where id=?", (prep["current_attempt"],)).fetchone()[0])
        queue = dict(c.execute("select state,count(*) from m3_tasks where state in ('queued','running') group by state").fetchall())
        if queue:
            raise ValueError("Snapshot has active tasks; do not run a general worker")
    summary = dict(snapshot=f["snapshot"], freeze_main_commit=f["freeze_main_commit"],
        manifest_sha256=sha(raw_manifest), source_archive_sha256=f["source_archive_sha256"],
        database_checks=dbchecks, profiles=profiles, workspace_id=w["id"], original_task_id=old["id"],
        original_source_sha256=sha(old["source"].encode()),
        original_target_digest=result["package_binding"]["target_digest"],
        revision=candidate["revision_hash"], revisions=revisions, selected_tasks=tasks, selected_attempts=attempts,
        evidence_files_restored=count, evidence_bytes_restored=total, prepared_attempt=prep["current_attempt"],
        prepared_context=pr["prepared_context"], snapshot_queue=queue,
        operator_restore_wall_seconds=time.monotonic()-started,
        credential_files_copied=False, raw_databases_private=True, cross_database_atomicity_claimed=False)
    save(root / "restore-summary.json", summary)
    print(json.dumps({k:v for k,v in summary.items() if k not in ("prepared_context", "selected_tasks")}))

if __name__ == "__main__":
    main()
