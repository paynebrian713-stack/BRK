"""Exercise the upstream mock task whose reward depends on an environment assertion."""

import inspect

from tau2.data_model.message import AssistantMessage, ToolCall, ToolMessage
from tau2.domains.mock.environment import get_environment, get_tasks
from tau2.evaluator.evaluator_env import EnvironmentEvaluator

from evidence_gate import database_assertion_decision


TASK_ID = "update_task_with_history_and_env_assertions"


def capture() -> dict:
    """Compare the live predicate, replay predicate and official grader on each run."""
    task = next(task for task in get_tasks() if task.id == TASK_ID)
    initial = task.initial_state
    assert initial is not None
    criteria = task.evaluation_criteria
    assert criteria is not None
    assert [basis.value for basis in criteria.reward_basis] == ["ENV_ASSERTION"]
    assert criteria.env_assertions is not None
    (predicate,) = criteria.env_assertions
    assert predicate.func_name == "assert_task_status"
    assert predicate.arguments == {"task_id": "task_2", "expected_status": "completed"}

    initial_history = list(initial.message_history or [])
    update = ToolCall(
        id="audit-update-task",
        name="update_task_status",
        arguments={"task_id": "task_2", "status": "completed"},
    )
    request = AssistantMessage(role="assistant", tool_calls=[update])
    timeout = ToolMessage(id=update.id, role="tool", error=True, content="Error: timeout")
    grade = EnvironmentEvaluator.calculate_reward
    has_live_hash_input = "live_db_hash" in inspect.signature(grade).parameters

    def replay(history, *, strict=True):
        environment = get_environment()
        environment.set_state(
            initialization_data=initial.initialization_data,
            initialization_actions=initial.initialization_actions,
            message_history=list(history),
            strict=strict,
        )
        return environment

    def predicate_met(environment):
        return environment.run_env_assertion(predicate, raise_assertion_error=False)

    initial_live = replay(initial_history)
    assert predicate_met(initial_live) is False

    def evaluate(live, trajectory, *, strict):
        options = {}
        if has_live_hash_input:
            options["live_db_hash"] = live.get_db_hash()
            options["live_user_db_hash"] = live.get_user_db_hash()
        try:
            reward = grade(
                environment_constructor=get_environment,
                task=task,
                full_trajectory=trajectory,
                strict_replay=strict,
                **options,
            )
        except ValueError as error:
            if "Tool call:" not in str(error):
                raise
            return {"status": "tool_response_mismatch"}
        (check,) = reward.env_assertions
        return {
            "status": "graded",
            "assertion_met": check.met,
            "reward": reward.reward,
            "reports_replay_divergence": (reward.info or {}).get("replay_divergence"),
        }

    cases = {}
    for name in ("clean", "timeout_after_commit", "timeout_before_commit"):
        live = replay(initial_history)
        response = timeout
        if name != "timeout_before_commit":
            actual_response = live.get_response(update)
            assert not actual_response.error
            if name == "clean":
                response = actual_response
        trajectory = [*initial_history, request, response]
        reconstructed = replay(trajectory, strict=False)
        live_met = predicate_met(live)
        replay_met = predicate_met(reconstructed)
        replay_db_matches_live = reconstructed.get_db_hash() == live.get_db_hash()
        assert live_met == (name != "timeout_before_commit")
        assert replay_met is True
        assert replay_db_matches_live == live_met
        strict_grade = evaluate(live, trajectory, strict=True)
        lenient_grade = evaluate(live, trajectory, strict=False)
        assert lenient_grade["reward"] == 1.0
        if has_live_hash_input or name == "clean":
            assert strict_grade["assertion_met"] is True
            assert strict_grade["reward"] == 1.0
        else:
            assert strict_grade["status"] == "tool_response_mismatch"
        if has_live_hash_input:
            assert strict_grade["reports_replay_divergence"] == (name != "clean")
            assert lenient_grade["reports_replay_divergence"] == (
                name == "timeout_before_commit"
            )
        live_hash = live.get_db_hash()
        replay_hash = reconstructed.get_db_hash()
        cases[name] = {
            "recorded_tool_error": response.error,
            "live_db_sha256": live_hash,
            "replayed_db_sha256": replay_hash,
            "live_predicate_met": live_met,
            "replayed_predicate_met": replay_met,
            "replayed_db_matches_live": replay_db_matches_live,
            "decision_with_replay_evidence": database_assertion_decision(
                live_db_sha256=live_hash, observed_db_sha256=replay_hash, met=replay_met,
            ),
            "decision_with_live_evidence": database_assertion_decision(
                live_db_sha256=live_hash, observed_db_sha256=live_hash, met=live_met,
            ),
            "strict_grade": strict_grade,
            "lenient_grade": lenient_grade,
        }

    return {
        "official_task_id": TASK_ID,
        "reward_basis": "ENV_ASSERTION",
        "grader_accepts_live_hash": has_live_hash_input,
        "cases": cases,
    }
