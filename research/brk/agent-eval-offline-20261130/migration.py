"""Plan evidence reuse for a versioned set of Boolean acceptance criteria."""

from dataclasses import dataclass
from hashlib import sha256
import json


def digest(value) -> str:
    return sha256(
        json.dumps(value, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()


@dataclass(frozen=True)
class Criterion:
    name: str
    predicate: str
    required_source: str
    expected: bool = True

    @property
    def observation_identity(self) -> str:
        return digest([self.predicate, self.required_source])

    @property
    def identity(self) -> str:
        return digest([self.predicate, self.required_source, self.expected])


@dataclass(frozen=True)
class Witness:
    fingerprint: str
    value: bool


@dataclass(frozen=True)
class Bridge:
    scope: str
    source: Criterion
    target: Criterion
    proof_sha256: str
    target_value: bool


def plan(scope: str, run_id: str, version: str, criteria, evidence, previous=(), bridge=None) -> dict:
    """Use locally admitted evidence and earlier receipts from the same verifier."""
    reusable = {
        (row["criterion_sha256"], row["witness_sha256"]): row
        for row in previous
        if (row["scope"], row["run_id"]) == (scope, run_id)
        and row["result"] in ("pass", "fail")
    }
    assessments = []
    for criterion in criteria:
        witness = evidence.get(criterion.required_source)
        row = {
            "scope": scope,
            "run_id": run_id,
            "contract_version": version,
            "criterion": criterion.name,
            "criterion_sha256": criterion.identity,
            "required_source": criterion.required_source,
        }
        if witness is None:
            basis = None
            if (
                bridge is not None and bridge.scope == scope
                and bridge.target.observation_identity == criterion.observation_identity
            ):
                source = evidence.get(bridge.source.required_source)
                if source is not None:
                    basis = reusable.get((bridge.source.identity, source.fingerprint))
            if basis is not None and basis["result"] == "pass":
                row.update(
                    action="transfer",
                    result="pass" if bridge.target_value == criterion.expected else "fail",
                    witness_sha256=None,
                    bridge_proof_sha256=bridge.proof_sha256,
                    basis_criterion_sha256=basis["criterion_sha256"],
                    basis_witness_sha256=basis["witness_sha256"],
                    derived_observation=bridge.target_value,
                    reused_from=basis["contract_version"],
                )
            else:
                row.update(action="recover_evidence", result="undetermined", witness_sha256=None)
        else:
            old = reusable.get((criterion.identity, witness.fingerprint))
            if old:
                row.update(
                    action="reuse",
                    result=old["result"],
                    witness_sha256=witness.fingerprint,
                    reused_from=old["contract_version"],
                )
            else:
                if type(witness.value) is not bool:
                    raise TypeError("Admitted witnesses must supply a Boolean observation")
                row.update(
                    action="regrade",
                    result="pass" if witness.value == criterion.expected else "fail",
                    witness_sha256=witness.fingerprint,
                )
        assessments.append(row)
    results = {row["result"] for row in assessments}
    release = "fail" if "fail" in results else "hold" if "undetermined" in results else "pass"
    return {
        "run_id": run_id,
        "release": release,
        "unresolved": [row["criterion"] for row in assessments if row["result"] == "undetermined"],
        "assessments": assessments,
    }


def find_conflict(rows, projection: tuple[str, ...], consumer: str) -> dict | None:
    """Return a concrete equal-projection pair with unequal consumer values."""
    representatives = {}
    for row in rows:
        coordinates = tuple(row[key] for key in projection)
        previous = representatives.setdefault(coordinates, row)
        if previous[consumer] != row[consumer]:
            return {
                "projection": dict(zip(projection, coordinates)),
                "consumer": consumer,
                "runs": [previous["run_id"], row["run_id"]],
                "consumer_values": [previous[consumer], row[consumer]],
            }
    return None
