import Lean
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Function.L2Space
-- immutable workspace ws_130c37890e0b4db9b1852c1653fddbf5
open Lean Elab Command
run_cmd do
  let raw : String := "let K (a d : ℝ) : ℝ := ∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2\nlet R (x : ℝ) : ℝ := (Real.log (1+x)+x/(1+x))/2\n(∀ a d : ℝ, 0 < a → 0 < d →\n K a d = Real.log a-Real.log d-1/2+R (d^2/a^2)) ∧\n(∀ x : ℝ, 0 ≤ x → 0 ≤ R x ∧ R x ≤ x) ∧\n(∀ d : ℝ, 0 < d → d ≤ (1/4:ℝ) →\n |K (1/4) d-(-Real.log d)| ≤ Real.log 4+3/2)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let K (a d : ℝ) : ℝ := ∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2
let R (x : ℝ) : ℝ := (Real.log (1+x)+x/(1+x))/2
(∀ a d : ℝ, 0 < a → 0 < d →
 K a d = Real.log a-Real.log d-1/2+R (d^2/a^2)) ∧
(∀ x : ℝ, 0 ≤ x → 0 ≤ R x ∧ R x ≤ x) ∧
(∀ d : ℝ, 0 < d → d ≤ (1/4:ℝ) →
 |K (1/4) d-(-Real.log d)| ≤ Real.log 4+3/2)
)
end BRKWorkspace
