# Continuous research execution: scope

User request: remove the quotas that repeatedly interrupt dense mathematics work. BRK-01 will enable an explicit local continuous-execution profile: no cumulative attempts/wall/CPU, lifetime-task, workspace-count or per-workspace-revision ceiling. Preserve per-attempt wall/CPU/memory/process limits, single worker, bounded pending queue, source limits, immutable goals/revisions, exact kernel checking and complete historical usage.

Keep the existing mathematical verifier and frozen compilation code byte-identical. Install an operator-owned scheduler/storage adapter at the broker composition boundary with a separate execution-policy fingerprint. This is not an acceptance compatibility alias: the same mathematical fingerprint, target, source and checker still have to match, and previously historical proofs stay historical. New quota modes do not alter mathematical budgets, consumers or debts.

Test threshold crossings beyond all old cumulative caps, queue/timeout gates, replay/CAS and invalid inputs; retain capped-mode regressions. Deploy gracefully with protected backups, validate original current certificates/workspaces, and run a real positive/negative independent Lean verification in BRK_DEMO. No model-facing quota API, new theorem templates or automatic mathematics continuation.

This is a scope record. Actual results and failed attempts will follow; no completion is claimed here.
