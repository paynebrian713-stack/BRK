# NS-128 original-workspace execution quota repair

Engineering owner: BRK-01. Trigger: PR #72 records a zero-attempt square-moment preparation blocked by the shared NS execution batch (12/12). This change adds an operator-only, transactional, idempotent +12-attempt grant to that batch, preserving all historical costs. The effective limit will be 24. BRK_DEMO, per-task/per-attempt limits, wall/CPU ceilings, Lean/mathlib versions, frozen targets and research contracts stay unchanged.

No new MCP interface, mathematical template, certificate whitelist or automatic debt settlement. Resume only the original zero-run preparation task `lean_2dd2ed2035954ad08f82855b572e7dd2`, workspace `ws_e35786f807c446a49af261908051724f`. Stop at real `goal-prepared`; Gaussian proof submission remains with the mathematics chat.

Before deployment: test isolation, rollback, duplicate requests, usage races, configuration tampering and restart. Stop the broker gracefully, protect a SQLite backup, record exact before/after hashes, rotate the gateway fingerprint explicitly and retain prior receipts as historical. Reuse the existing private tunnel. This planning commit is not evidence of completion; final report will contain actual results.
