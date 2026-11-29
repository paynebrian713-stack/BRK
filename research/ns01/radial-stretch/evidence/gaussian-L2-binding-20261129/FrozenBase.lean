import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Function.L2Space
-- immutable workspace ws_6f18006e94814042a188de8f808ba325
open Lean Elab Command
run_cmd do
  let raw : String := "∀ (l : ℝ), 0 < l → ∀ n : ℕ, n ≤ 2 → MeasureTheory.MemLp (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2)))) 2 MeasureTheory.volume ∧ MeasureTheory.Integrable (fun z : ℝ => (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2))) z) ^ 2) ∧ (∫ z : ℝ, (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2))) z) ^ 2) = (l / (l ^ n) ^ 2) * (∫ z : ℝ, (iteratedDeriv n (fun x : ℝ => Real.exp (-(x ^ 2))) z) ^ 2)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ (l : ℝ), 0 < l → ∀ n : ℕ, n ≤ 2 → MeasureTheory.MemLp (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2)))) 2 MeasureTheory.volume ∧ MeasureTheory.Integrable (fun z : ℝ => (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2))) z) ^ 2) ∧ (∫ z : ℝ, (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2))) z) ^ 2) = (l / (l ^ n) ^ 2) * (∫ z : ℝ, (iteratedDeriv n (fun x : ℝ => Real.exp (-(x ^ 2))) z) ^ 2))
end BRKWorkspace
