"""Offline archive consistency checks. Does not execute Lean or issue certificates."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath


def check(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def verify(root: Path) -> dict:
    root = root.resolve()
    manifest = json.loads((root / "checksums.json").read_text(encoding="utf-8"))
    files = manifest["files"]
    for name, meta in files.items():
        relative = PurePosixPath(name)
        check(not relative.is_absolute() and ".." not in relative.parts, "unsafe manifest path")
        path = (root / name).resolve()
        check(path.is_relative_to(root), "archive path escaped root")
        data = path.read_bytes()
        check(len(data) == meta["bytes"], f"byte count mismatch: {name}")
        check(hashlib.sha256(data).hexdigest() == meta["sha256"], f"SHA-256 mismatch: {name}")

    def read(name: str):
        return json.loads((root / name).read_text(encoding="utf-8"))

    receipt = read("evidence/formal-receipt.raw.json")
    task = read("evidence/formal-task.json")
    result = task["result"]
    check(task["task_id"] == "lean_c5b83269d2734aa09d46637e1ce2a1a6", "wrong task")
    check(task["state"] == receipt["state"] == "verified-lemma", "not accepted")
    check(task["current"] is True, "snapshot was not current")
    check(result["acceptance_committed"] is True, "acceptance not committed")
    check(result["acceptance_evidence_identity"] == receipt["acceptance_evidence_identity"]
          == "ec9cbd88524d521f85d4cda75f185d29a0ae92ed5225ecf21b37b7a9f7805dcc", "wrong acceptance identity")
    for key in ("proposition_identity", "frozen_definition_identity", "proof_build_identity",
                "generated_source_sha256", "dependency_manifest_sha256", "pure_proof_data_sha256"):
        check(result[key] == receipt[key], f"receipt identity mismatch: {key}")
    check(result["generated_source_sha256"] == files["Candidate.lean"]["sha256"], "source not bound")
    check(files["proof-body.txt"]["sha256"]
          == "2dd376f48b8e0d33398e0d1a0a1f330692f6c3417db54c75ff28c26f995e2394", "wrong proof body")
    check(files["proof-body.txt"]["bytes"] == 65406, "wrong raw source length")
    check(result["actual_axiom_dependencies"] == receipt["actual_axiom_dependencies"]
          == ["Classical.choice", "Quot.sound", "propext"], "axiom dependency mismatch")
    check(result["debt_settlement"] is False and task["debt_settlement"] is False, "unexpected settlement")
    check(result["consumer_binding_status"] == "not-established", "unexpected binding")

    stages = receipt["stages"]
    check([s["stage"] for s in stages] == [
        "candidate-build", "candidate-kernel-recheck", "candidate-data-extract-untrusted",
        "independent-environment-audit", "trusted-artifact-kernel-recheck"], "incomplete formal stages")
    for stage in stages:
        run = stage["run"]
        check(run["exit_code"] == 0 and not run["resource_limited"] and not run["timed_out"], "failed stage")
        check(run["measurement_complete"] is True, "unknown stage cost")
        name = "logs/formal/" + stage["stage"] + ".log"
        check(stage["log_sha256"] == files[name]["sha256"], "log not bound to stage")

    context = read("evidence/context-check.json")
    check(len(context["fields"]) == 8 and context["contract_record_unchanged"] is True, "context incomplete")
    for field in context["fields"]:
        check(field["unchanged"] is True and field["before"] == field["after"], "context changed")
    history = read("evidence/history.json")
    check([x["state"] for x in history["explorations"]] == [
        "unverified", "unverified", "unverified", "resource-limit", "resource-limit",
        "unverified", "exploration-compiled"], "failure history missing")
    check(all(x["exactlySubmitted"] is True for x in history["source_exact_checks"]), "submitted sources differ")
    for attempt_set in read("evidence/attempts.json").values():
        check(attempt_set["next_cursor"] is None and len(attempt_set["attempts"]) == 1, "attempt pages incomplete")
    return {"status": "archive-consistent", "files_checked": len(files), "formal_stages": len(stages),
            "live_validity_rechecked": False, "lean_executed": False, "debt_settlement": False}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent)
    args = parser.parse_args()
    try:
        print(json.dumps(verify(args.root), ensure_ascii=False))
    except (ValueError, KeyError, OSError) as exc:
        parser.exit(1, f"Archive rejected: {exc}\n")
