import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
-- immutable workspace ws_ae4737fa600b4363a0202c06cde8cf08
open Lean Elab Command
run_cmd do
  let raw : String := "let D : ℝ → ℝ := fun z => (1 / 2 : ℝ) * Real.exp (1 / 4 - z ^ 2) * (12 + 48 * (1 / 4 + z ^ 2) + 16 * (1 / 4 + z ^ 2) ^ 2)\nlet V : ℝ → ℝ := fun z => Real.exp (1 / 4 - z ^ 2) * (2 + 4 * (1 / 4 + z ^ 2))\nlet Q : ℝ → ℝ := fun z => (-2 * z * Real.exp (-(z ^ 2))) * V z\nlet Z : ℝ → ℝ := fun z => z ^ 2 * ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2)))\nMeasureTheory.MemLp D 2 MeasureTheory.volume ∧ MeasureTheory.MemLp V 2 MeasureTheory.volume ∧ MeasureTheory.MemLp Q 2 MeasureTheory.volume ∧ MeasureTheory.MemLp Z 2 MeasureTheory.volume ∧\n(∫ z : ℝ, (D z)^2) ≤ 3 * Real.exp (1 / 4) ^ 2 * (((25 / 2 : ℝ)^2) * (∫ z : ℝ, Real.exp (-(z ^ 2))^2) + 28^2 * (∫ z : ℝ, (z^2 * Real.exp (-(z^2)))^2) + 8^2 * (∫ z : ℝ, (z^4 * Real.exp (-(z^2)))^2))"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let D : ℝ → ℝ := fun z => (1 / 2 : ℝ) * Real.exp (1 / 4 - z ^ 2) * (12 + 48 * (1 / 4 + z ^ 2) + 16 * (1 / 4 + z ^ 2) ^ 2)
let V : ℝ → ℝ := fun z => Real.exp (1 / 4 - z ^ 2) * (2 + 4 * (1 / 4 + z ^ 2))
let Q : ℝ → ℝ := fun z => (-2 * z * Real.exp (-(z ^ 2))) * V z
let Z : ℝ → ℝ := fun z => z ^ 2 * ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2)))
MeasureTheory.MemLp D 2 MeasureTheory.volume ∧ MeasureTheory.MemLp V 2 MeasureTheory.volume ∧ MeasureTheory.MemLp Q 2 MeasureTheory.volume ∧ MeasureTheory.MemLp Z 2 MeasureTheory.volume ∧
(∫ z : ℝ, (D z)^2) ≤ 3 * Real.exp (1 / 4) ^ 2 * (((25 / 2 : ℝ)^2) * (∫ z : ℝ, Real.exp (-(z ^ 2))^2) + 28^2 * (∫ z : ℝ, (z^2 * Real.exp (-(z^2)))^2) + 8^2 * (∫ z : ℝ, (z^4 * Real.exp (-(z^2)))^2)))
end BRKWorkspace
