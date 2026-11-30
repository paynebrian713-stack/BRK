"""Run the two τ²-Bench cases from a clean, pinned checkout and write a receipt."""

import argparse
import hashlib
from importlib.machinery import ModuleSpec
from importlib.metadata import version
import json
import os
from pathlib import Path
import platform
import subprocess
import sys
from types import ModuleType

from evidence_gate import database_assertion_decision

REVISIONS = {
    "issue-base": "4ce7c0397c1eb65c9bbe59aeacfe1ca44a1cd699",
    "pr-609": "c7f66b2b1530ab22f58ec6b23ec111fefb977379",
}
INPUTS = (
    "src/tau2/evaluator/evaluator_env.py",
    "src/tau2/environment/environment.py",
    "src/tau2/domains/retail/tools.py",
    "src/tau2/domains/mock/tools.py",
    "data/tau2/domains/retail/db.json",
    "data/tau2/domains/retail/policy.md",
    "data/tau2/domains/mock/db.json",
    "data/tau2/domains/mock/tasks.json",
)
CASE_FILES = ("run_audit.py", "retail_case.py", "assertion_case.py", "evidence_gate.py")


def git(source, *args):
    return subprocess.check_output(["git", "-C", str(source), *args])


def validate_checkout(source, expected):
    head = git(source, "rev-parse", "HEAD").decode("ascii").strip()
    if head != expected or git(source, "status", "--porcelain", "--untracked-files=no"):
        raise ValueError(f"Use a clean τ²-Bench checkout at {expected}")
    for name in INPUTS:
        if not (source / name).is_file():
            raise ValueError(f"Missing pinned input {name}")


def set_local_imports(source):
    # Load the real environment and evaluator from the checkout. The package
    # initializers otherwise import runners and optional model/voice providers.
    os.environ["TAU2_DATA_DIR"] = str(source / "data")
    for name in ("tau2", "tau2.voice.audio_native.openai"):
        path = source / "src" / Path(*name.split("."))
        package = ModuleType(name)
        package.__path__ = [str(path)]
        package.__spec__ = ModuleSpec(name, loader=None, is_package=True)
        package.__spec__.submodule_search_locations = package.__path__
        sys.modules[name] = package


def check_results(retail, assertion, profile):
    rows = retail["states"]
    before = rows["timeout_before_write"]
    after = rows["timeout_after_write"]
    clean = rows["success"]
    assert before["transcript_sha256"] == after["transcript_sha256"]
    assert before["live_db_sha256"] == before["initial_db_sha256"]
    assert after["live_db_sha256"] == clean["live_db_sha256"] != before["live_db_sha256"]
    assert [row["live_order_status"] for row in (before, after, clean)] == [
        "pending", "cancelled", "cancelled",
    ]
    assert all(row["strict_replay"]["outcome"] == "tool_response_mismatch" for row in (before, after))
    assert all(row["lenient_replay"]["reward"] == 1.0 for row in (before, after, clean))
    assert clean["strict_replay"]["reward"] == 1.0
    assert assertion["grader_accepts_live_hash"] == (profile == "pr-609")
    if profile == "pr-609":
        assert [row["grade_with_live_hash"]["reward"] for row in (before, after, clean)] == [0.0, 1.0, 1.0]

    cases = assertion["cases"]
    before = cases["timeout_before_commit"]
    after = cases["timeout_after_commit"]
    clean = cases["clean"]
    assert before["decision_with_replay_evidence"] == "undetermined"
    assert before["decision_with_live_evidence"] == "fail"
    assert all(row["decision_with_replay_evidence"] == "pass" for row in (after, clean))
    assert database_assertion_decision(
        live_db_sha256=None, observed_db_sha256=clean["replayed_db_sha256"], met=True
    ) == "undetermined"
    assert database_assertion_decision(
        live_db_sha256="missing", observed_db_sha256="missing", met=True
    ) == "undetermined"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--profile", required=True, choices=REVISIONS)
    parser.add_argument("--source", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()

    if not __debug__:
        parser.error("Run without Python optimization so the regression checks are enabled")
    source = args.source.resolve()
    revision = REVISIONS[args.profile]
    validate_checkout(source, revision)
    set_local_imports(source)

    from assertion_case import capture as capture_assertion
    from retail_case import capture as capture_retail

    retail = capture_retail()
    assertion = capture_assertion()
    check_results(retail, assertion, args.profile)
    case_dir = Path(__file__).resolve().parent
    result = {
        "profile": args.profile,
        "revision": revision,
        "python": platform.python_version(),
        "runtime_packages": {
            name: version(name) for name in (
                "pydantic", "pydantic-core", "pandas", "loguru", "deepdiff", "rich"
            )
        },
        "upstream_sha256": {
            name: hashlib.sha256(git(source, "show", f"HEAD:{name}")).hexdigest()
            for name in INPUTS
        },
        "case_sha256": {
            name: hashlib.sha256(
                (case_dir / name).read_bytes().replace(b"\r\n", b"\n")
            ).hexdigest()
            for name in CASE_FILES
        },
        "retail": retail,
        "assertion": assertion,
    }
    args.output.write_text(
        json.dumps(result, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
        newline="\n",
    )
    print(f"Validated {args.profile}; receipt written to {args.output}")


if __name__ == "__main__":
    main()
