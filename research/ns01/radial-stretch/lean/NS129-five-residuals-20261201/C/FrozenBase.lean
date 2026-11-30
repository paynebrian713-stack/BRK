import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
-- immutable workspace ws_f1677784003b4aa090138e3dc66acdac
open Lean Elab Command
run_cmd do
  let raw : String := "let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\n∀ p v : Fin 5 → ℝ → ℝ, ∀ G : ℝ×ℝ → ℝ, ∀ alpha beta : Fin 5 → ℝ,\n(∀ i, MeasureTheory.MemLp (p i) 2 radial) →\n(∀ i, MeasureTheory.MemLp (v i) 2 MeasureTheory.volume) →\n(∀ i r, 0 ≤ p i r) → (∀ i z, 0 ≤ v i z) →\nMeasureTheory.AEStronglyMeasurable G mu →\n(∀ᵐ x ∂mu, |G x| ≤ ∑ i : Fin 5, p i x.1*v i x.2) →\n(∀ i, (∫ r : ℝ, (p i r)^2 ∂radial) ≤ alpha i) →\n(∀ i, (∫ z : ℝ, (v i z)^2)=beta i) → (∀ i, 0 ≤ beta i) →\n∀ gamma : ℝ, ∀ R : ℝ×ℝ → ℝ, (∀ x, R x=gamma*G x) →\nlet C : ℝ := 5*∑ i : Fin 5, alpha i*beta i\n∃ mG : MeasureTheory.MemLp G 2 mu, ∃ mR : MeasureTheory.MemLp R 2 mu,\n  (∫ x : ℝ×ℝ, (G x)^2 ∂mu) ≤ C ∧ ‖mG.toLp G‖^2 ≤ C ∧ ‖mR.toLp R‖^2 ≤ gamma^2*C\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
∀ p v : Fin 5 → ℝ → ℝ, ∀ G : ℝ×ℝ → ℝ, ∀ alpha beta : Fin 5 → ℝ,
(∀ i, MeasureTheory.MemLp (p i) 2 radial) →
(∀ i, MeasureTheory.MemLp (v i) 2 MeasureTheory.volume) →
(∀ i r, 0 ≤ p i r) → (∀ i z, 0 ≤ v i z) →
MeasureTheory.AEStronglyMeasurable G mu →
(∀ᵐ x ∂mu, |G x| ≤ ∑ i : Fin 5, p i x.1*v i x.2) →
(∀ i, (∫ r : ℝ, (p i r)^2 ∂radial) ≤ alpha i) →
(∀ i, (∫ z : ℝ, (v i z)^2)=beta i) → (∀ i, 0 ≤ beta i) →
∀ gamma : ℝ, ∀ R : ℝ×ℝ → ℝ, (∀ x, R x=gamma*G x) →
let C : ℝ := 5*∑ i : Fin 5, alpha i*beta i
∃ mG : MeasureTheory.MemLp G 2 mu, ∃ mR : MeasureTheory.MemLp R 2 mu,
  (∫ x : ℝ×ℝ, (G x)^2 ∂mu) ≤ C ∧ ‖mG.toLp G‖^2 ≤ C ∧ ‖mR.toLp R‖^2 ≤ gamma^2*C
)
end BRKWorkspace
