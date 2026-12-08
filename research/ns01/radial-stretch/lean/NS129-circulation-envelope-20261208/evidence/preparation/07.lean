import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Topology.Semicontinuity.Basic
import Mathlib.MeasureTheory.Measure.OpenPos
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic
-- immutable workspace ws_6bc54a289f554e29bbbae48a2b6a12c0
open Lean Elab Command
run_cmd do
  let raw : String := "let Vec : Type := (ℝ×ℝ)×ℝ\n∀ u : Vec → Vec,\n(∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) →\n(∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=\n (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,\n   (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2)) →\n(∀ a b z : ℝ,deriv (fun t : ℝ => (u ((t,b),z)).1.1) a+\n deriv (fun t : ℝ => (u ((a,t),z)).1.2) b+deriv (fun t : ℝ => (u ((a,b),t)).2) z=0) →\nlet F : ℝ×ℝ → ℝ := fun x => if x.1=0 then\n (deriv (fun t : ℝ => (u ((t,0),x.2)).1.2) 0-deriv (fun t : ℝ => (u ((0,t),x.2)).1.1) 0)/2\n else (u ((x.1,0),x.2)).1.2/x.1\nlet J : ℝ×ℝ → ℝ := fun x => -deriv (fun z : ℝ => F (x.1,z)) x.2\nlet Gamma : ℝ×ℝ → ℝ := fun x => x.1^2*F x\nlet m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))\nlet radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet W : ℝ → ℝ := fun r => sSup (Set.range (fun z : ℝ => |r^2*F (r,z)|))\nlet M : ℝ := (MeasureTheory.eLpNorm Gamma ⊤ mu).toReal\nlet nF : ℝ := (MeasureTheory.eLpNorm F 2 mu).toReal\nlet nJ : ℝ := (MeasureTheory.eLpNorm J 2 mu).toReal\nlet lam : ℝ := Real.sqrt (nF*nJ)\n∀ eps K : ℝ,0<eps → eps≤1 → 1<K → M≤eps → lam≤eps*K →\n∃ f : SchwartzMap (ℝ×ℝ) ℝ,\n(∀ x : ℝ×ℝ,f x=F x) ∧\nMeasureTheory.MemLp F 2 mu ∧ MeasureTheory.MemLp J 2 mu ∧ MeasureTheory.MemLp Gamma ⊤ mu ∧\n(∀ r : ℝ,BddAbove (Set.range (fun z : ℝ => |r^2*F (r,z)|))) ∧\nLowerSemicontinuous W ∧ Measurable W ∧ (∀ r : ℝ,0≤W r) ∧ W 0=0 ∧\n(∀ r z : ℝ,|r^2*F (r,z)|≤W r) ∧ (∀ᵐ r : ℝ ∂m0,W r≤M) ∧\nMeasureTheory.Integrable (fun r : ℝ => W r^2/r^3) m0 ∧\n(∫ r : ℝ,W r^2/r^3 ∂m0)≤2*nF*nJ ∧\n(∫ r : ℝ,W r^2/r^3 ∂m0)≤2*lam^2 ∧\nMeasureTheory.IntegrableOn (fun r : ℝ => W r^2/r) (Set.Ioc (0:ℝ) 1) ∧\n(∫ r in Set.Ioc (0:ℝ) 1,W r^2/r)≤eps^2*(2+Real.log K)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let Vec : Type := (ℝ×ℝ)×ℝ
∀ u : Vec → Vec,
(∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) →
(∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
 (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,
   (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2)) →
(∀ a b z : ℝ,deriv (fun t : ℝ => (u ((t,b),z)).1.1) a+
 deriv (fun t : ℝ => (u ((a,t),z)).1.2) b+deriv (fun t : ℝ => (u ((a,b),t)).2) z=0) →
let F : ℝ×ℝ → ℝ := fun x => if x.1=0 then
 (deriv (fun t : ℝ => (u ((t,0),x.2)).1.2) 0-deriv (fun t : ℝ => (u ((0,t),x.2)).1.1) 0)/2
 else (u ((x.1,0),x.2)).1.2/x.1
let J : ℝ×ℝ → ℝ := fun x => -deriv (fun z : ℝ => F (x.1,z)) x.2
let Gamma : ℝ×ℝ → ℝ := fun x => x.1^2*F x
let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let W : ℝ → ℝ := fun r => sSup (Set.range (fun z : ℝ => |r^2*F (r,z)|))
let M : ℝ := (MeasureTheory.eLpNorm Gamma ⊤ mu).toReal
let nF : ℝ := (MeasureTheory.eLpNorm F 2 mu).toReal
let nJ : ℝ := (MeasureTheory.eLpNorm J 2 mu).toReal
let lam : ℝ := Real.sqrt (nF*nJ)
∀ eps K : ℝ,0<eps → eps≤1 → 1<K → M≤eps → lam≤eps*K →
∃ f : SchwartzMap (ℝ×ℝ) ℝ,
(∀ x : ℝ×ℝ,f x=F x) ∧
MeasureTheory.MemLp F 2 mu ∧ MeasureTheory.MemLp J 2 mu ∧ MeasureTheory.MemLp Gamma ⊤ mu ∧
(∀ r : ℝ,BddAbove (Set.range (fun z : ℝ => |r^2*F (r,z)|))) ∧
LowerSemicontinuous W ∧ Measurable W ∧ (∀ r : ℝ,0≤W r) ∧ W 0=0 ∧
(∀ r z : ℝ,|r^2*F (r,z)|≤W r) ∧ (∀ᵐ r : ℝ ∂m0,W r≤M) ∧
MeasureTheory.Integrable (fun r : ℝ => W r^2/r^3) m0 ∧
(∫ r : ℝ,W r^2/r^3 ∂m0)≤2*nF*nJ ∧
(∫ r : ℝ,W r^2/r^3 ∂m0)≤2*lam^2 ∧
MeasureTheory.IntegrableOn (fun r : ℝ => W r^2/r) (Set.Ioc (0:ℝ) 1) ∧
(∫ r in Set.Ioc (0:ℝ) 1,W r^2/r)≤eps^2*(2+Real.log K)
)
end BRKWorkspace
