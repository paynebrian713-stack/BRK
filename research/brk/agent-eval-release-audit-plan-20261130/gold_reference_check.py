"""Verify a frozen τ²-Bench #499 reference and its scoped repair controls."""

import argparse
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import subprocess
import sys


DATA = "data/tau2/domains/retail/tasks.json"
USER = "aarav_anderson_8794"
CARD = "gift_card_7245904"


def import_local(path, name):
    spec = spec_from_file_location(name, path)
    module = module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


def capture(source, task_file, prior, migration):
    sys.path.insert(0, str(prior))
    try:
        runtime = import_local(prior / "run_audit.py", "_gold_audit_runtime")
    finally:
        sys.path.pop(0)
    gate = import_local(migration / "migration.py", "_brk_migration")
    revision = runtime.REVISIONS["pr-609"]
    runtime.validate_checkout(source, revision)
    expected_blob = runtime.git(source, "rev-parse", f"HEAD:{DATA}").decode().strip()
    actual_blob = subprocess.check_output(
        ["git", "hash-object", "--no-filters", "--", str(task_file)], text=True
    ).strip()
    if actual_blob != expected_blob:
        raise ValueError("Supply unmodified tasks.json bytes from the pinned revision")
    runtime.set_local_imports(source)

    from loguru import logger
    from tau2.data_model.message import AssistantMessage, ToolCall
    from tau2.data_model.tasks import Task
    from tau2.domains.retail.environment import get_environment
    from tau2.evaluator.evaluator_env import EnvironmentEvaluator

    logger.remove()
    tasks = {
        row["id"]: Task.model_validate(row)
        for row in json.loads(task_file.read_text(encoding="utf-8"))
        if row["id"] in ("44", "64", "105")
    }

    def funded_environment(**options):
        env = get_environment(**options)
        env.tools.db.users[USER].payment_methods[CARD].balance = 25.0
        return env

    def replay(task, constructor=get_environment):
        initial = task.initial_state
        history = list(initial.message_history or []) if initial else []
        env = constructor()
        env.set_state(
            initialization_data=initial.initialization_data if initial else None,
            initialization_actions=initial.initialization_actions if initial else None,
            message_history=list(history),
            strict=True,
        )
        empty = list(history)
        start = env.get_db_hash()
        failures = []
        for action in task.evaluation_criteria.actions:
            call = ToolCall(
                id=action.action_id, name=action.name,
                arguments=action.arguments, requestor=action.requestor,
            )
            response = env.get_response(call)
            if response.error:
                failures.append({
                    "action": action.action_id, "tool": action.name,
                    "diagnostic": response.content,
                })
            history.extend([AssistantMessage(role="assistant", tool_calls=[call]), response])

        def grade(messages):
            result = EnvironmentEvaluator.calculate_reward(
                environment_constructor=constructor,
                task=task,
                full_trajectory=messages,
                strict_replay=True,
            )
            return result.db_check.db_reward

        return {
            "start": start,
            "target": env.get_db_hash(),
            "reference_failures": failures,
            "empty_db_reward": grade(empty),
            "reference_db_reward": grade(history) if not failures else None,
            "final_card_balance": env.tools.db.users[USER].payment_methods[CARD].balance,
        }

    bad = replay(tasks["105"])
    funded = replay(tasks["105"], funded_environment)
    original_64 = replay(tasks["64"])
    corrected = tasks["64"].model_copy(deep=True)
    actions = corrected.evaluation_criteria.actions
    first, second = [a for a in actions if a.action_id in ("64_6", "64_7")]
    assert first.action_id == "64_6" and second.action_id == "64_7"
    assert first.arguments == second.arguments
    corrected.evaluation_criteria.actions = [a for a in actions if a.action_id != first.action_id]
    cleaned_64 = replay(corrected)
    control_44 = replay(tasks["44"])
    global_44 = replay(tasks["44"], funded_environment)

    assert "Insufficient gift card balance" in bad["reference_failures"][0]["diagnostic"]
    assert bad["start"] == bad["target"] and bad["empty_db_reward"] == 1.0
    assert not funded["reference_failures"] and funded["start"] != funded["target"]
    assert funded["empty_db_reward"] == 0.0 and funded["reference_db_reward"] == 1.0
    assert [x["action"] for x in original_64["reference_failures"]] == ["64_6"]
    assert not cleaned_64["reference_failures"] and original_64["target"] == cleaned_64["target"]
    assert original_64["empty_db_reward"] == cleaned_64["empty_db_reward"] == 0.0
    assert cleaned_64["reference_db_reward"] == 1.0 and cleaned_64["start"] == original_64["start"]
    assert not control_44["reference_failures"] and not global_44["reference_failures"]
    assert control_44["target"] != global_44["target"]
    assert control_44["final_card_balance"] == 34.99 and global_44["final_card_balance"] == 42.99

    source_name = "native-retail/validated-reference-db-comparison"
    criterion = gate.Criterion("db_match", "agent final DB equals validated reference DB", source_name)
    scope = gate.digest([revision, expected_blob, "issue499"])

    def checked(task_id, replayed):
        evidence = {}
        if not replayed["reference_failures"]:
            value = replayed["empty_db_reward"] == 1.0
            fingerprint = gate.digest([task_id, replayed["start"], replayed["target"], value])
            evidence[source_name] = gate.Witness(fingerprint, value)
        return gate.plan(scope, task_id, "gold-reference-checked-v1", (criterion,), evidence)

    gate_105 = checked("105", bad)
    gate_64 = checked("64", cleaned_64)
    assert gate_105["release"] == "hold" and gate_105["unresolved"] == ["db_match"]
    assert gate_64["release"] == "fail" and not gate_64["unresolved"]
    return {
        "upstream_revision": revision,
        "tasks_git_blob": actual_blob,
        "scope": "DB component only; changes are local controls, not published task updates",
        "105": {"original": bad, "task105_local_balance25_control": funded, "gate": gate_105},
        "64": {"original": original_64, "drop_rejected_duplicate": cleaned_64, "gate": gate_64},
        "44": {"original": control_44, "shared_balance25_control": global_44},
    }


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for name in ("source", "tasks", "prior", "migration", "output"):
        p.add_argument("--" + name, required=True, type=Path)
    args = p.parse_args()
    if not __debug__:
        p.error("Assertions must be enabled")
    results = capture(
        args.source.resolve(), args.tasks.resolve(), args.prior.resolve(), args.migration.resolve()
    )
    args.output.write_text(json.dumps(results, indent=2) + "\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
