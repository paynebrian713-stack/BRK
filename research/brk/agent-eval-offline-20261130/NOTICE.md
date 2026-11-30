# Source attribution

- `pr580_evaluator_env.py` is the unmodified `src/tau2/evaluator/evaluator_env.py` from Sierra Research tau2-bench commit `c60c8c12c5289bf8667e05b571cb6a3996e386fa` (PR #580). The original file bytes and hash are preserved. Its MIT license is reproduced in [tau2-LICENSE](tau2-LICENSE).
- `migration.py` is the unmodified BRK evidence-migration prototype from `9266a0936603b42d0d4ad1591bddddbdecbbe82a`, `research/brk/eval-evidence-migration-20261130/migration.py`. It is reused as a finite acceptance core, without claiming a new formal proof or production integration.
- Native fixture, binding and export APIs come from tau2-bench `989d3285ae669e49503324bdb9981bf14fccedeb`, under the same upstream MIT license. This directory contains an original adapter and regression harness, not a patched upstream release.
