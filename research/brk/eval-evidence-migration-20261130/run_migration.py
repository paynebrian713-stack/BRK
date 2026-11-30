"""Run the public τ²-Bench case, then audit three changes to its acceptance criteria."""

import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import subprocess

from capture_histories import capture
from migration import Bridge, Criterion, Witness, digest, find_conflict, plan

REPLAY = "mock/native-replay-grade@1"
LIVE = "mock/live-final-task-status@1"
COMMITS = "mock/complete-observed-commit-list@1"
FINAL = Criterion("final_completed", "task_2.status_at_end == completed", LIVE)
EVER = Criterion("ever_completed", "task_2.successful_write_to_completed", COMMITS)
NEVER = Criterion("ever_completed", EVER.predicate, COMMITS, expected=False)
LEGACY_FINAL = Criterion(FINAL.name, FINAL.predicate, REPLAY)
VERSIONS = (
    ("legacy", (LEGACY_FINAL,)),
    ("live-final", (FINAL,)),
    ("live-final-and-history", (FINAL, EVER)),
    ("live-final-and-no-completion-write", (FINAL, NEVER)),
)


def admitted_evidence(scope, row):
    run_id = row["run_id"]

    def make(kind, value, payload):
        return Witness(digest([scope, run_id, kind, value, payload]), value)

    final = make(LIVE, row["final_completed"], row["final_db_sha256"])
    old_grade = row["native_final_reward"]
    if old_grade not in (0, 1):
        raise ValueError("This fixture must produce a Boolean-equivalent native score")
    available = {
        REPLAY: make(REPLAY, old_grade == 1, old_grade),
        LIVE: final,
    }
    # Retain one full journal. The other journals stay in the test oracle,
    # outside the evidence made available to the migration planner.
    if run_id == "complete-then-revert":
        available[COMMITS] = make(COMMITS, row["ever_completed"], row["observed_commits"])
    return available


def check_bridge():
    source = Path(__file__).with_name("CompletionBridge.lean")
    result = subprocess.check_output(["lean", str(source)], text=True).strip()
    if result != "'completionRequiresWrite' does not depend on any axioms":
        raise ValueError(f"Unexpected axiom audit: {result}")
    return {
        "declaration": "completionRequiresWrite",
        "proof_sha256": sha256(source.read_bytes().replace(b"\r\n", b"\n")).hexdigest(),
        "lean_version": subprocess.check_output(["lean", "--version"], text=True).strip(),
        "axiom_audit": result,
        "scope_binding": "Pinned native mock task starts pending and only the harness overwrites task_2 during the interval.",
    }


def audit_case(capture_result, checked_bridge):
    runs = sorted(capture_result["rows"], key=lambda row: row["run_id"])
    scope = digest({
        "adapter": "tau2/mock/task_2/v1",
        "transition": "start pending; only successful task_2 status assignments",
        "upstream": capture_result["upstream_revision"],
        "task": capture_result["task_id"],
    })
    bridge = Bridge(scope, FINAL, EVER, checked_bridge["proof_sha256"], target_value=True)
    stages = {}
    prior = {}
    for version, criteria in VERSIONS:
        next_assessments = {
            run["run_id"]: plan(
                scope,
                run["run_id"],
                version,
                criteria,
                admitted_evidence(scope, run),
                prior.get(run["run_id"], {}).get("assessments", ()),
                bridge,
            )
            for run in runs
        }
        stages[version] = next_assessments
        prior = next_assessments
    projection = ("initial_db_sha256", "final_db_sha256")
    collision = find_conflict(runs, projection, "ever_completed")
    report = {
        "scope": scope,
        "upstream_revision": capture_result["upstream_revision"],
        "task_id": capture_result["task_id"],
        "checked_bridge": checked_bridge,
        "contracts": {
            version: [
                {"criterion": c.name, "predicate": c.predicate, "required_source": c.required_source,
                 "expected": c.expected, "criterion_sha256": c.identity}
                for c in criteria
            ]
            for version, criteria in VERSIONS
        },
        "runs": runs,
        "collision": collision,
        "versions": stages,
        "actions_by_version": {
            version: dict(Counter(row["action"] for run in rows.values()
                                   for row in run["assessments"]))
            for version, rows in stages.items()
        },
    }
    verify(report)
    return report


def verify(report):
    stages = report["versions"]
    assert set(report["collision"]["runs"]) == {"no-write", "complete-then-revert"}
    assert set(report["collision"]["consumer_values"]) == {False, True}
    old_final = stages["legacy"]["no-write"]["assessments"][0]
    live_final = stages["live-final"]["no-write"]["assessments"][0]
    assert (old_final["result"], live_final["result"], live_final["action"]) == ("pass", "fail", "regrade")

    history = stages["live-final-and-history"]
    actions = report["actions_by_version"]["live-final-and-history"]
    assert actions == {"reuse": 3, "transfer": 1, "regrade": 1, "recover_evidence": 1}
    assert history["no-write"]["unresolved"] == ["ever_completed"]
    assert history["complete-then-revert"]["assessments"][1]["result"] == "pass"
    assert history["complete"]["assessments"][1]["action"] == "transfer"
    assert history["complete"]["release"] == "pass"
    inverted = stages["live-final-and-no-completion-write"]["complete-then-revert"]["assessments"]
    assert (inverted[0]["action"], inverted[1]["action"], inverted[1]["result"]) == ("reuse", "regrade", "fail")
    inverted_bridge = stages["live-final-and-no-completion-write"]["complete"]["assessments"][1]
    assert (inverted_bridge["action"], inverted_bridge["result"]) == ("transfer", "fail")

    # A matching witness digest does not authorize borrowing a receipt from a
    # different run or a frozen scope, even when a caller accidentally supplies it.
    witness = Witness("control", True)
    plan_one = plan("scope-a", "run-a", "one", (FINAL,), {LIVE: witness})
    for scope, run in (("scope-a", "run-b"), ("scope-b", "run-a")):
        fresh = plan(scope, run, "two", (FINAL,), {LIVE: witness}, plan_one["assessments"])
        assert fresh["assessments"][0]["action"] == "regrade"
    assert plan("scope-a", "run-a", "two", (FINAL,), {}, plan_one["assessments"])["release"] == "hold"
    stale = Bridge("scope-b", FINAL, EVER, "scope-control", target_value=True)
    fresh = plan("scope-a", "run-a", "two", (EVER,), {LIVE: witness}, plan_one["assessments"], stale)
    assert fresh["assessments"][0]["action"] == "recover_evidence"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", required=True, type=Path)
    parser.add_argument("--prior-case", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    if not __debug__:
        parser.error("Run without optimization to enable the regression checks")
    report = audit_case(capture(args.source.resolve(), args.prior_case.resolve()), check_bridge())
    args.output.write_text(
        json.dumps(report, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8", newline="\n",
    )
    print(json.dumps(report["actions_by_version"], sort_keys=True))


if __name__ == "__main__":
    main()
