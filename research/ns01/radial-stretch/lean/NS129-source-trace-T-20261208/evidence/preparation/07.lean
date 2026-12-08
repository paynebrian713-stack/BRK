import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Complex.Trigonometric
-- immutable workspace ws_c44fc69d075b45bd84b00343995750c9
open Lean Elab Command
run_cmd do
  let raw : String := "∀ U : SchwartzMap (ℝ×ℝ) ℂ,(∀ z : ℝ,fderiv ℝ U (0,z) (1,0)=0) →\nlet R1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (1,0)\nlet R2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ R1 x (1,0)\nlet Z1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (0,1)\nlet Z2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ Z1 x (0,1)\nlet Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then R2 x else R1 x/(x.1:ℂ)\nlet HP : ℝ×ℝ → ℂ := fun x => R2 x+3*Q x+Z2 x\nlet m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))\nlet radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\n∃ (rows q H : ℝ → SchwartzMap ℝ ℂ),\nlet HS : ℝ×ℝ → ℂ := fun x => SchwartzMap.fourierTransformCLM ℂ (H x.1) x.2\nlet n2 : (ℝ×ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 mu).toReal\nlet nz : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal\n(∀ r z : ℝ,H r z=HP (r,z)) ∧\nContDiff ℝ (↑(⊤:ℕ∞)) HP ∧ Measurable HP ∧\nMeasureTheory.MemLp HP 2 mu ∧ MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HP x‖^2) mu ∧\nContinuous HS ∧ Measurable HS ∧ MeasureTheory.MemLp HS 2 mu ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HS x‖^2) mu ∧\n(∫ x : ℝ×ℝ,‖HS x‖^2 ∂mu)=(∫ x : ℝ×ℝ,‖HP x‖^2 ∂mu) ∧ n2 HS=n2 HP ∧\n(∀ z : ℝ,HP (0,z)=4*R2 (0,z)+Z2 (0,z)) ∧\n(∀ r : ℝ,0<r → ∀ z : ℝ,HP (r,z)=R2 (r,z)+3*(R1 (r,z)/(r:ℂ))+Z2 (r,z)) ∧\n(∀ r z : ℝ,Z2 (r,z)=deriv (deriv (fun w : ℝ => U (r,w))) z) ∧\n(∀ r z : ℝ,rows r z=U (r,z)) ∧\n(∀ r xi : ℝ,q xi r=SchwartzMap.fourierTransformCLM ℂ (rows r) xi) ∧\n(∀ xi : ℝ,deriv (q xi) 0=0) ∧\n(∀ r : ℝ,0<r → ∀ xi : ℝ,HS (r,xi)=\n deriv (deriv (q xi)) r+3*(deriv (q xi) r/(r:ℂ))-(((2*Real.pi*xi)^2:ℝ):ℂ)*q xi r) ∧\n(∀ r z : ℝ,deriv (rows r) z=Z1 (r,z)) ∧\n∀ r : ℝ,0≤r →\nMeasureTheory.MemLp (fun z : ℝ => Z1 (r,z)) 2 MeasureTheory.volume ∧\n3*nz (fun z : ℝ => Z1 (r,z))^2≤n2 HP^2 ∧\nnz (fun z : ℝ => Z1 (r,z))≤n2 HP/Real.sqrt 3 ∧ nz (fun z : ℝ => Z1 (r,z))≤n2 HP/Real.sqrt 2\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ U : SchwartzMap (ℝ×ℝ) ℂ,(∀ z : ℝ,fderiv ℝ U (0,z) (1,0)=0) →
let R1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (1,0)
let R2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ R1 x (1,0)
let Z1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (0,1)
let Z2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ Z1 x (0,1)
let Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then R2 x else R1 x/(x.1:ℂ)
let HP : ℝ×ℝ → ℂ := fun x => R2 x+3*Q x+Z2 x
let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
∃ (rows q H : ℝ → SchwartzMap ℝ ℂ),
let HS : ℝ×ℝ → ℂ := fun x => SchwartzMap.fourierTransformCLM ℂ (H x.1) x.2
let n2 : (ℝ×ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 mu).toReal
let nz : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal
(∀ r z : ℝ,H r z=HP (r,z)) ∧
ContDiff ℝ (↑(⊤:ℕ∞)) HP ∧ Measurable HP ∧
MeasureTheory.MemLp HP 2 mu ∧ MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HP x‖^2) mu ∧
Continuous HS ∧ Measurable HS ∧ MeasureTheory.MemLp HS 2 mu ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HS x‖^2) mu ∧
(∫ x : ℝ×ℝ,‖HS x‖^2 ∂mu)=(∫ x : ℝ×ℝ,‖HP x‖^2 ∂mu) ∧ n2 HS=n2 HP ∧
(∀ z : ℝ,HP (0,z)=4*R2 (0,z)+Z2 (0,z)) ∧
(∀ r : ℝ,0<r → ∀ z : ℝ,HP (r,z)=R2 (r,z)+3*(R1 (r,z)/(r:ℂ))+Z2 (r,z)) ∧
(∀ r z : ℝ,Z2 (r,z)=deriv (deriv (fun w : ℝ => U (r,w))) z) ∧
(∀ r z : ℝ,rows r z=U (r,z)) ∧
(∀ r xi : ℝ,q xi r=SchwartzMap.fourierTransformCLM ℂ (rows r) xi) ∧
(∀ xi : ℝ,deriv (q xi) 0=0) ∧
(∀ r : ℝ,0<r → ∀ xi : ℝ,HS (r,xi)=
 deriv (deriv (q xi)) r+3*(deriv (q xi) r/(r:ℂ))-(((2*Real.pi*xi)^2:ℝ):ℂ)*q xi r) ∧
(∀ r z : ℝ,deriv (rows r) z=Z1 (r,z)) ∧
∀ r : ℝ,0≤r →
MeasureTheory.MemLp (fun z : ℝ => Z1 (r,z)) 2 MeasureTheory.volume ∧
3*nz (fun z : ℝ => Z1 (r,z))^2≤n2 HP^2 ∧
nz (fun z : ℝ => Z1 (r,z))≤n2 HP/Real.sqrt 3 ∧ nz (fun z : ℝ => Z1 (r,z))≤n2 HP/Real.sqrt 2
)
end BRKWorkspace
