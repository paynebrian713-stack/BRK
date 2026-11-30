"""Determine what a final database assertion can claim from the recorded state."""

import re


def database_assertion_decision(
    *, live_db_sha256: str | None, observed_db_sha256: str | None, met: bool
) -> str:
    """Use an assertion only when its input matches the recorded live database.

    The caller must verify that both digests use the same state encoding, have
    trusted provenance, and cover the assertion's entire input. This function
    only supports a deterministic predicate of that final database.
    """
    if type(met) is not bool:
        raise TypeError("The assertion result must be Boolean")

    def valid_digest(digest):
        return isinstance(digest, str) and re.fullmatch("[0-9a-f]{64}", digest)

    if not valid_digest(live_db_sha256) or not valid_digest(observed_db_sha256):
        return "undetermined"
    if live_db_sha256 != observed_db_sha256:
        return "undetermined"
    return "pass" if met else "fail"
