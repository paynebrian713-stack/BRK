"""Offline consistency check for this archived readback; not a BRK or Lean verifier."""
import json
import sys
from pathlib import Path

def check(root: Path) -> dict:
    data = json.loads((root / "readback.json").read_text(encoding="utf-8"))
    sources = json.loads((root / "sources.json").read_text(encoding="utf-8"))
    calls = data["calls"]
    names = {"state-before", "contract", "frontier", "history", "budget", "relations", "state-after"}
    indexed = {entry["id"]: entry for entry in calls}
    if len(calls) != len(names) or set(indexed) != names:
        raise ValueError("Missing or duplicate readback calls")
    for name, entry in indexed.items():
        if entry["tool_is_error"]:
            raise ValueError(f"Tool error recorded in {name}")
        reply = entry["response"]
        if reply["head"] != data["expected_head"]:
            raise ValueError(f"Inconsistent research head: {name}")
        contract = reply.get("contract_key") if name == "contract" else reply.get("contract")
        research_id = reply.get("id") if name == "contract" else reply.get("research_id")
        if contract != data["expected_contract"] or research_id != data["research_id"]:
            raise ValueError(f"Inconsistent contract or research identity: {name}")
    before = indexed["state-before"]["response"]
    if before != indexed["state-after"]["response"]:
        raise ValueError("State changed between observed endpoint reads")
    if not sources or any(s["commit"] != data["repository_base"] for s in sources):
        raise ValueError("Sources differ from the recorded repository base")
    frozen = indexed["contract"]["response"]["snapshot"]["contract"]
    return {
        "archive_consistency": "checked",
        "checks_scope": "archived-identities-and-explicit-capability-disclosures-only",
        "live_currentness_checked": False,
        "server_authenticity_proved": False,
        "calls": len(calls),
        "repository_base": data["repository_base"],
        "research_head": data["expected_head"],
        "context_version": frozen["context_version"],
        "budget_version": frozen["budget_version"],
        "scope": before["scope"],
        "consumer_count": len(before["consumers"]),
        "payment_count": len(before["payments"]),
        "core_verified_result_count": len(before["verified_results"]),
        "history_evidence_level": indexed["history"]["response"]["evidence_level"],
        "real_dynamics": indexed["history"]["response"]["real_dynamics"],
        "mathematical_budget_mapping": indexed["budget"]["response"]["mathematical_bound_mapping"],
        "measure_overlap": indexed["budget"]["response"]["general_sharing_or_measure_overlap"],
        "transport_status": indexed["relations"]["response"]["status"],
        "recorded_relation_count": len(indexed["relations"]["response"]["relations"]),
        "active_transport_certificate_count": len(indexed["relations"]["response"]["quotient"]["active_certificate_ids"]),
        "handoff_acceptance": "not-established-by-this-audit",
        "formal_proof_checks_run": 0,
        "debt_settlement": False,
    }

if __name__ == "__main__":
    try:
        root = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parent
        print(json.dumps(check(root), ensure_ascii=False, indent=2))
    except (ValueError, KeyError, TypeError, OSError) as exc:
        print(json.dumps({"archive_consistency": "failed", "error": str(exc),
                          "handoff_acceptance": "not-established-by-this-audit"}, ensure_ascii=False))
        raise SystemExit(1)

