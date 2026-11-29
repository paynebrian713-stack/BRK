import Lean
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.LocalExtr.Basic
-- immutable workspace ws_0f3682d570b94abb92739bcab3811e54
open Lean Elab Command
run_cmd do
  let raw : String := "∀ ρ : ℝ → ℝ, ContDiff ℝ 2 ρ → ρ 0 = 1 →\n (∀ r : ℝ, 2 ≤ r → ρ r = 0) →\n ∃ r : ℝ, 0 < r ∧ r < 3 ∧ deriv ρ r < 0 ∧\n r*deriv (deriv ρ) r + 3*deriv ρ r = 0"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ ρ : ℝ → ℝ, ContDiff ℝ 2 ρ → ρ 0 = 1 →
 (∀ r : ℝ, 2 ≤ r → ρ r = 0) →
 ∃ r : ℝ, 0 < r ∧ r < 3 ∧ deriv ρ r < 0 ∧
 r*deriv (deriv ρ) r + 3*deriv ρ r = 0)
end BRKWorkspace
