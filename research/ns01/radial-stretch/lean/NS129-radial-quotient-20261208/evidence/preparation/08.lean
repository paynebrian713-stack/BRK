import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Tactic
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.FDeriv.CompCLM
-- immutable workspace ws_a36aaa943d50492cb2ecb6e3ff8b1f53
open Lean Elab Command
run_cmd do
  let raw : String := "let Vec : Type := (ℝ×ℝ)×ℝ\n∀ u : Vec → Vec,\n(∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) →\n(∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=\n (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,\n   (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2)) →\n(∀ a b z : ℝ,deriv (fun t : ℝ => (u ((t,b),z)).1.1) a+\n deriv (fun t : ℝ => (u ((a,t),z)).1.2) b+deriv (fun t : ℝ => (u ((a,b),t)).2) z=0) →\nlet g : ℝ×ℝ → ℝ := fun x => (u ((x.1,0),x.2)).1.1\nlet U : ℝ×ℝ → ℝ := fun x => if x.1=0 then deriv (fun r : ℝ => g (r,x.2)) 0 else g x/x.1\nlet R1 : ℝ×ℝ → ℝ := fun x => fderiv ℝ U x (1,0)\nlet R2 : ℝ×ℝ → ℝ := fun x => fderiv ℝ R1 x (1,0)\nlet Z1 : ℝ×ℝ → ℝ := fun x => fderiv ℝ U x (0,1)\nlet Z2 : ℝ×ℝ → ℝ := fun x => fderiv ℝ Z1 x (0,1)\nlet Q : ℝ×ℝ → ℝ := fun x => if x.1=0 then R2 x else R1 x/x.1\nlet HP : ℝ×ℝ → ℝ := fun x => R2 x+3*Q x+Z2 x\nlet OP : ℝ×ℝ → ℝ := fun x => if x.1=0 then 0 else\n (deriv (fun z : ℝ => (u ((x.1,0),z)).1.1) x.2-\n  deriv (fun r : ℝ => (u ((r,0),x.2)).2) x.1)/x.1\nlet OPz : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => OP (x.1,z)) x.2\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\n∃ v : SchwartzMap (ℝ×ℝ) ℝ,\n(∀ x : ℝ×ℝ,v x=U x) ∧ (∀ z : ℝ,R1 (0,z)=0) ∧\n(∀ r z : ℝ,deriv (fun z : ℝ => (u ((r,0),z)).2) z= -2*U (r,z)-r*R1 (r,z)) ∧\n(∀ r : ℝ,0<r → ∀ z : ℝ,HP (r,z)=OPz (r,z)) ∧\n(∀ z : ℝ,HP (0,z)=4*R2 (0,z)+Z2 (0,z)) ∧\nContDiff ℝ (↑(⊤:ℕ∞)) HP ∧ Measurable HP ∧\n(HP=ᵐ[mu] OPz) ∧ MeasureTheory.MemLp HP 2 mu ∧ MeasureTheory.MemLp OPz 2 mu ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => (HP x)^2) mu ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => (OPz x)^2) mu ∧\n(∫ x : ℝ×ℝ,(HP x)^2 ∂mu)=(∫ x : ℝ×ℝ,(OPz x)^2 ∂mu) ∧\nMeasureTheory.eLpNorm HP 2 mu=MeasureTheory.eLpNorm OPz 2 mu\n∧ let A : ℝ×ℝ → ℝ := fun x => R2 x+Q x+Z2 x\nlet QR : ℝ×ℝ → ℝ := fun x => R1 x/x.1\nlet V0 : ℝ → ℝ := fun z => Z1 (0,z)\nMeasureTheory.MemLp Q 2 mu ∧ MeasureTheory.MemLp QR 2 mu ∧\nMeasureTheory.MemLp A 2 mu ∧ MeasureTheory.MemLp V0 2 MeasureTheory.volume ∧\n(Q=ᵐ[mu] QR) ∧ MeasureTheory.eLpNorm Q 2 mu=MeasureTheory.eLpNorm QR 2 mu ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => (QR x)^2) mu ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => (A x)^2) mu ∧\nMeasureTheory.Integrable (fun z : ℝ => (V0 z)^2) MeasureTheory.volume ∧\n(∫ x : ℝ×ℝ,(OPz x)^2 ∂mu)=\n (∫ x : ℝ×ℝ,(A x)^2 ∂mu)+8*(∫ x : ℝ×ℝ,(QR x)^2 ∂mu)+2*(∫ z : ℝ,(V0 z)^2) ∧\n8*(MeasureTheory.eLpNorm QR 2 mu).toReal^2≤(MeasureTheory.eLpNorm OPz 2 mu).toReal^2 ∧\n(MeasureTheory.eLpNorm QR 2 mu).toReal≤(MeasureTheory.eLpNorm OPz 2 mu).toReal/Real.sqrt 8\n"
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
let g : ℝ×ℝ → ℝ := fun x => (u ((x.1,0),x.2)).1.1
let U : ℝ×ℝ → ℝ := fun x => if x.1=0 then deriv (fun r : ℝ => g (r,x.2)) 0 else g x/x.1
let R1 : ℝ×ℝ → ℝ := fun x => fderiv ℝ U x (1,0)
let R2 : ℝ×ℝ → ℝ := fun x => fderiv ℝ R1 x (1,0)
let Z1 : ℝ×ℝ → ℝ := fun x => fderiv ℝ U x (0,1)
let Z2 : ℝ×ℝ → ℝ := fun x => fderiv ℝ Z1 x (0,1)
let Q : ℝ×ℝ → ℝ := fun x => if x.1=0 then R2 x else R1 x/x.1
let HP : ℝ×ℝ → ℝ := fun x => R2 x+3*Q x+Z2 x
let OP : ℝ×ℝ → ℝ := fun x => if x.1=0 then 0 else
 (deriv (fun z : ℝ => (u ((x.1,0),z)).1.1) x.2-
  deriv (fun r : ℝ => (u ((r,0),x.2)).2) x.1)/x.1
let OPz : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => OP (x.1,z)) x.2
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
∃ v : SchwartzMap (ℝ×ℝ) ℝ,
(∀ x : ℝ×ℝ,v x=U x) ∧ (∀ z : ℝ,R1 (0,z)=0) ∧
(∀ r z : ℝ,deriv (fun z : ℝ => (u ((r,0),z)).2) z= -2*U (r,z)-r*R1 (r,z)) ∧
(∀ r : ℝ,0<r → ∀ z : ℝ,HP (r,z)=OPz (r,z)) ∧
(∀ z : ℝ,HP (0,z)=4*R2 (0,z)+Z2 (0,z)) ∧
ContDiff ℝ (↑(⊤:ℕ∞)) HP ∧ Measurable HP ∧
(HP=ᵐ[mu] OPz) ∧ MeasureTheory.MemLp HP 2 mu ∧ MeasureTheory.MemLp OPz 2 mu ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => (HP x)^2) mu ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => (OPz x)^2) mu ∧
(∫ x : ℝ×ℝ,(HP x)^2 ∂mu)=(∫ x : ℝ×ℝ,(OPz x)^2 ∂mu) ∧
MeasureTheory.eLpNorm HP 2 mu=MeasureTheory.eLpNorm OPz 2 mu
∧ let A : ℝ×ℝ → ℝ := fun x => R2 x+Q x+Z2 x
let QR : ℝ×ℝ → ℝ := fun x => R1 x/x.1
let V0 : ℝ → ℝ := fun z => Z1 (0,z)
MeasureTheory.MemLp Q 2 mu ∧ MeasureTheory.MemLp QR 2 mu ∧
MeasureTheory.MemLp A 2 mu ∧ MeasureTheory.MemLp V0 2 MeasureTheory.volume ∧
(Q=ᵐ[mu] QR) ∧ MeasureTheory.eLpNorm Q 2 mu=MeasureTheory.eLpNorm QR 2 mu ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => (QR x)^2) mu ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => (A x)^2) mu ∧
MeasureTheory.Integrable (fun z : ℝ => (V0 z)^2) MeasureTheory.volume ∧
(∫ x : ℝ×ℝ,(OPz x)^2 ∂mu)=
 (∫ x : ℝ×ℝ,(A x)^2 ∂mu)+8*(∫ x : ℝ×ℝ,(QR x)^2 ∂mu)+2*(∫ z : ℝ,(V0 z)^2) ∧
8*(MeasureTheory.eLpNorm QR 2 mu).toReal^2≤(MeasureTheory.eLpNorm OPz 2 mu).toReal^2 ∧
(MeasureTheory.eLpNorm QR 2 mu).toReal≤(MeasureTheory.eLpNorm OPz 2 mu).toReal/Real.sqrt 8
)
end BRKWorkspace
