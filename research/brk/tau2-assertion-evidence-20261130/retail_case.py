"""Replay the public τ²-Bench #608 retail cancellation against its evaluator."""

import hashlib
import inspect
import json

from tau2.data_model.message import AssistantMessage, ToolCall, ToolMessage
from tau2.data_model.tasks import Action, EvaluationCriteria, RewardType, Task
from tau2.domains.retail.environment import get_environment
from tau2.evaluator.evaluator_env import EnvironmentEvaluator

ISSUE = "https://github.com/sierra-research/tau2-bench/issues/608"
ORDER_ID = "#W5918442"


def digest_history(history):
    encoded = json.dumps(
        [message.model_dump(mode="json", exclude={"timestamp"}) for message in history],
        sort_keys=True,
        separators=(",", ":"),
    ).encode()
    return hashlib.sha256(encoded).hexdigest()


def grade(task, history, strict, **live_hashes):
    try:
        result = EnvironmentEvaluator.calculate_reward(
            environment_constructor=get_environment,
            task=task,
            full_trajectory=history,
            strict_replay=strict,
            **live_hashes,
        )
    except ValueError as error:
        if "Tool call:" not in str(error):
            raise
        return {"outcome": "tool_response_mismatch"}
    return {
        "outcome": "graded",
        "reward": result.reward,
        "db_match": result.db_check.db_match,
        "replay_divergence": (result.info or {}).get("replay_divergence"),
    }


def capture():
    call = ToolCall(
        id="cancel",
        name="cancel_pending_order",
        arguments={"order_id": ORDER_ID, "reason": "no longer needed"},
        requestor="assistant",
    )
    request = AssistantMessage(role="assistant", content=None, tool_calls=[call])
    timeout = ToolMessage(
        id=call.id, role="tool", content="Error: timeout", error=True,
        requestor="assistant",
    )
    task = Task(
        id="brk-retail-608-db",
        user_scenario={"instructions": "Cancel the specified pending order."},
        evaluation_criteria=EvaluationCriteria(
            actions=[
                Action(action_id="cancel", name=call.name, arguments=call.arguments),
            ],
            reward_basis=[RewardType.DB],
        ),
    )
    supports_live_hash = "live_db_hash" in inspect.signature(
        EnvironmentEvaluator.calculate_reward
    ).parameters

    states = {}
    for name, commits, times_out in (
        ("timeout_before_write", False, True),
        ("timeout_after_write", True, True),
        ("success", True, False),
    ):
        live = get_environment()
        initial = live.get_db_hash()
        if live.tools.db.orders[ORDER_ID].status != "pending":
            raise ValueError("The order in the frozen fixture must be pending")
        response = live.get_response(call) if commits else None
        if response is not None and response.error:
            raise ValueError("The fixture's cancellation unexpectedly failed")
        history = [request, timeout if times_out else response]
        row = {
            "transcript_sha256": digest_history(history),
            "initial_db_sha256": initial,
            "live_db_sha256": live.get_db_hash(),
            "live_order_status": live.tools.db.orders[ORDER_ID].status,
            "strict_replay": grade(task, history, strict=True),
            "lenient_replay": grade(task, history, strict=False),
        }
        if supports_live_hash:
            row["grade_with_live_hash"] = grade(
                task,
                history,
                strict=True,
                live_db_hash=live.get_db_hash(),
                live_user_db_hash=live.get_user_db_hash(),
            )
        states[name] = row
    return {"source": ISSUE, "order_id": ORDER_ID, "states": states}
