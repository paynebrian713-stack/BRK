import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic
-- immutable workspace ws_a7a7676846dd4bb38586f122c0cdc656
open Lean Elab Command
run_cmd do
  let raw : String := "∀ G : SchwartzMap (ℝ×ℝ) ℂ,(∀ z : ℝ,G (0,z)=0) →\nlet P : ℝ×ℝ → ℂ := fun x => fderiv ℝ G x (1,0)\nlet Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then P x else G x/(x.1:ℂ)\nContDiff ℝ (↑(⊤:ℕ∞)) Q ∧\n(∀ r z : ℝ,Q (r,z)=∫ t in Set.Icc (0:ℝ) 1,P (t*r,z)) ∧\n(∀ z : ℝ,Q (0,z)=P (0,z)) ∧\n(∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖Q x‖≤C)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ G : SchwartzMap (ℝ×ℝ) ℂ,(∀ z : ℝ,G (0,z)=0) →
let P : ℝ×ℝ → ℂ := fun x => fderiv ℝ G x (1,0)
let Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then P x else G x/(x.1:ℂ)
ContDiff ℝ (↑(⊤:ℕ∞)) Q ∧
(∀ r z : ℝ,Q (r,z)=∫ t in Set.Icc (0:ℝ) 1,P (t*r,z)) ∧
(∀ z : ℝ,Q (0,z)=P (0,z)) ∧
(∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖Q x‖≤C)
)
end BRKWorkspace
