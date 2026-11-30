"""Capture live mock-domain histories for the τ²-Bench evidence migration case."""

from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import sys


TASK_ID = "update_task_with_history_and_env_assertions"
TASK_IN_DB = "task_2"
RUNS = (
    ("no-write", ()),
    ("complete-then-revert", ("completed", "pending")),
    ("complete", ("completed",)),
)


def capture(source: Path, prior_case: Path) -> dict:
    """Run the pinned evaluator and record synchronous, successful state changes.

    Invoke in a fresh process. The event list covers the controlled interval
    after upstream fixture initialization through the final predicate read.
    """
    source = Path(source).resolve()
    prior_case = Path(prior_case).resolve()
    spec = spec_from_file_location("_brk_tau2_run_audit", prior_case / "run_audit.py")
    runner = module_from_spec(spec)
    sys.path.insert(0, str(prior_case))
    try:
        spec.loader.exec_module(runner)
    finally:
        sys.path.pop(0)
    revision = runner.REVISIONS["pr-609"]
    runner.validate_checkout(source, revision)
    runner.set_local_imports(source)

    from tau2.data_model.message import AssistantMessage, ToolCall, ToolMessage
    from tau2.domains.mock.environment import get_environment, get_tasks
    from tau2.evaluator.evaluator_env import EnvironmentEvaluator

    task = next(task for task in get_tasks() if task.id == TASK_ID)
    initial = task.initial_state
    criteria = task.evaluation_criteria
    (predicate,) = criteria.env_assertions
    if (
        [item.value for item in criteria.reward_basis] != ["ENV_ASSERTION"]
        or predicate.func_name != "assert_task_status"
        or predicate.arguments != {"task_id": TASK_IN_DB, "expected_status": "completed"}
    ):
        raise RuntimeError("Upstream mock task has an unexpected consumer")

    rows = []
    for run_id, requested_statuses in RUNS:
        live = get_environment()
        trajectory = list(initial.message_history or [])
        live.set_state(
            initialization_data=initial.initialization_data,
            initialization_actions=initial.initialization_actions,
            message_history=list(trajectory),
            strict=True,
        )
        initial_db_sha256 = live.get_db_hash()
        if live.tools.db.tasks[TASK_IN_DB].status != "pending":
            raise RuntimeError("Initial task status must be pending")

        observed_commits = []
        if run_id == "no-write":
            # Reproduce the previous pre-commit failure case. The agent sees an
            # attempted write and a timeout. The live environment never writes.
            attempted = ToolCall(
                id="audit-update-task",
                name="update_task_status",
                arguments={"task_id": TASK_IN_DB, "status": "completed"},
            )
            trajectory.extend([
                AssistantMessage(role="assistant", tool_calls=[attempted]),
                ToolMessage(id=attempted.id, role="tool", error=True, content="Error: timeout"),
            ])
        for index, status in enumerate(requested_statuses, start=1):
            call = ToolCall(
                id=f"brk-{run_id}-{index}",
                name="update_task_status",
                arguments={"task_id": TASK_IN_DB, "status": status},
            )
            response = live.get_response(call)
            committed_status = live.tools.db.tasks[TASK_IN_DB].status
            if response.error or committed_status != status:
                raise RuntimeError(f"Expected native mock write to succeed in {run_id}")
            observed_commits.append(committed_status)
            trajectory.extend([AssistantMessage(role="assistant", tool_calls=[call]), response])

        final_db_sha256 = live.get_db_hash()
        final_completed = live.run_env_assertion(predicate, raise_assertion_error=False)
        native_grade = EnvironmentEvaluator.calculate_reward(
            environment_constructor=get_environment,
            task=task,
            full_trajectory=trajectory,
            strict_replay=True,
            live_db_hash=final_db_sha256,
            live_user_db_hash=live.get_user_db_hash(),
        )
        rows.append({
            "run_id": run_id,
            "initial_db_sha256": initial_db_sha256,
            "final_db_sha256": final_db_sha256,
            "final_completed": final_completed,
            "observed_commits": observed_commits,
            "ever_completed": "completed" in observed_commits,
            "native_final_reward": native_grade.reward,
            "native_replay_divergence": (native_grade.info or {}).get("replay_divergence"),
        })

    no_write, revert, complete = rows
    initial_db_sha256 = no_write["initial_db_sha256"]
    if (
        any(row["initial_db_sha256"] != initial_db_sha256 for row in rows)
        or no_write["final_db_sha256"] != initial_db_sha256
        or revert["final_db_sha256"] != initial_db_sha256
        or complete["final_db_sha256"] == initial_db_sha256
        or [row["final_completed"] for row in rows] != [False, False, True]
        or [row["ever_completed"] for row in rows] != [False, True, True]
        or [row["native_final_reward"] for row in rows] != [1.0, 0.0, 1.0]
        or [row["native_replay_divergence"] for row in rows] != [True, False, False]
    ):
        raise RuntimeError("The three executions no longer witness the intended history distinction")
    return {"upstream_revision": revision, "task_id": TASK_ID, "rows": rows}
