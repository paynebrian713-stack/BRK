import Lean
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Haar.Unique
-- immutable workspace ws_4d3655ef9de741cba0490150b6f5557e
open Lean Elab Command
run_cmd do
  let raw : String := "let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet RN : (ℝ×ℝ) → (ℝ×ℝ) := fun x => (x.1,-x.2)\nlet SN : ℝ → (ℝ×ℝ) → (ℝ×ℝ) := fun L x => (x.1,x.2-L)\nlet J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z\nlet jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r\nlet jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z\nlet T : (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → ℝ := fun F P V =>\n ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu\nlet Q : ℝ → (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → ℝ := fun R F V =>\n ∫ x : ℝ×ℝ, (if x.1<R then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu\n(∀ f : (ℝ×ℝ) → ℝ,\n (∫ x : ℝ×ℝ, f (RN x) ∂mu)=(∫ x : ℝ×ℝ, f x ∂mu) ∧\n (∀ L : ℝ, (∫ x : ℝ×ℝ, f (SN L x) ∂mu)=(∫ x : ℝ×ℝ, f x ∂mu))) ∧\n(∀ f : (ℝ×ℝ) → ℝ, MeasureTheory.MemLp f 2 mu →\n MeasureTheory.MemLp (fun x => f (RN x)) 2 mu ∧\n MeasureTheory.eLpNorm (fun x => f (RN x)) 2 mu=MeasureTheory.eLpNorm f 2 mu ∧\n (∀ L : ℝ, MeasureTheory.MemLp (fun x => f (SN L x)) 2 mu ∧\n MeasureTheory.eLpNorm (fun x => f (SN L x)) 2 mu=MeasureTheory.eLpNorm f 2 mu)) ∧\n(∀ F P V : ℝ → ℝ → ℝ,\n (∀ r z : ℝ, P r (-z)= -P r z) → (∀ r z : ℝ, V r (-z)=V r z) →\n T (fun r z => F r (-z)) P V= -T F P V ∧\n (∀ R : ℝ, Q R (fun r z => F r (-z)) V=Q R F V))\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let RN : (ℝ×ℝ) → (ℝ×ℝ) := fun x => (x.1,-x.2)
let SN : ℝ → (ℝ×ℝ) → (ℝ×ℝ) := fun L x => (x.1,x.2-L)
let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
let T : (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → ℝ := fun F P V =>
 ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
let Q : ℝ → (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → ℝ := fun R F V =>
 ∫ x : ℝ×ℝ, (if x.1<R then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
(∀ f : (ℝ×ℝ) → ℝ,
 (∫ x : ℝ×ℝ, f (RN x) ∂mu)=(∫ x : ℝ×ℝ, f x ∂mu) ∧
 (∀ L : ℝ, (∫ x : ℝ×ℝ, f (SN L x) ∂mu)=(∫ x : ℝ×ℝ, f x ∂mu))) ∧
(∀ f : (ℝ×ℝ) → ℝ, MeasureTheory.MemLp f 2 mu →
 MeasureTheory.MemLp (fun x => f (RN x)) 2 mu ∧
 MeasureTheory.eLpNorm (fun x => f (RN x)) 2 mu=MeasureTheory.eLpNorm f 2 mu ∧
 (∀ L : ℝ, MeasureTheory.MemLp (fun x => f (SN L x)) 2 mu ∧
 MeasureTheory.eLpNorm (fun x => f (SN L x)) 2 mu=MeasureTheory.eLpNorm f 2 mu)) ∧
(∀ F P V : ℝ → ℝ → ℝ,
 (∀ r z : ℝ, P r (-z)= -P r z) → (∀ r z : ℝ, V r (-z)=V r z) →
 T (fun r z => F r (-z)) P V= -T F P V ∧
 (∀ R : ℝ, Q R (fun r z => F r (-z)) V=Q R F V))
)
end BRKWorkspace
