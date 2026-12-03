import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.MeasureTheory.Group.Integral
-- immutable workspace ws_c03a4cbe0c244f1a817e79e963f8d3b2
open Lean Elab Command
run_cmd do
  let raw : String := "let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)\n∀ rho : ℝ → ℝ,\nContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →\n(∀ r : ℝ, |r| ≤ 1 → rho r=1) → (∀ r : ℝ, 2 ≤ |r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →\n∀ d : ℝ, 0 < d → d ≤ a → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet jr : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => J t z) r\nlet jz : ℝ → ℝ → ℝ := fun r z => deriv (J r) z\nlet ut : (ℝ×ℝ) → ℝ := fun x => x.1*F x.1 x.2\nlet t1 : (ℝ×ℝ) → ℝ := fun x => ut x*jz x.1 x.2*P x.1 x.2\nlet t2 : (ℝ×ℝ) → ℝ := fun x => ut x*jr x.1 x.2*V x.1 x.2\nlet core : (ℝ×ℝ) → ℝ := fun x => ut x*(jz x.1 x.2*P x.1 x.2-jr x.1 x.2*V x.1 x.2)\nlet hfun : (ℝ×ℝ) → ℝ := fun x => ut x*V x.1 x.2\nlet QR : ℝ → (ℝ×ℝ) → ℝ := fun R x => if x.1<R then (hfun x)^2 else 0\nMeasureTheory.MemLp ut 2 mu ∧ MeasureTheory.Integrable t1 mu ∧\nMeasureTheory.Integrable t2 mu ∧ MeasureTheory.Integrable core mu ∧\nMeasureTheory.MemLp hfun 2 mu ∧ MeasureTheory.Integrable (fun x => (hfun x)^2) mu ∧\n(∫ x, core x ∂mu)=(∫ x, t1 x ∂mu)-(∫ x, t2 x ∂mu) ∧\n(∀ R : ℝ, 0<R → MeasureTheory.Integrable (QR R) mu ∧ 0 ≤ (∫ x, QR R x ∂mu) ∧\n (∫ x, QR R x ∂mu) ≤ (∫ x, (hfun x)^2 ∂mu))\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)
∀ rho : ℝ → ℝ,
ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →
(∀ r : ℝ, |r| ≤ 1 → rho r=1) → (∀ r : ℝ, 2 ≤ |r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r
let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →
∀ d : ℝ, 0 < d → d ≤ a → ∀ gamma sigma : ℝ,
let ell : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/ell)
let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)
let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
let jr : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => J t z) r
let jz : ℝ → ℝ → ℝ := fun r z => deriv (J r) z
let ut : (ℝ×ℝ) → ℝ := fun x => x.1*F x.1 x.2
let t1 : (ℝ×ℝ) → ℝ := fun x => ut x*jz x.1 x.2*P x.1 x.2
let t2 : (ℝ×ℝ) → ℝ := fun x => ut x*jr x.1 x.2*V x.1 x.2
let core : (ℝ×ℝ) → ℝ := fun x => ut x*(jz x.1 x.2*P x.1 x.2-jr x.1 x.2*V x.1 x.2)
let hfun : (ℝ×ℝ) → ℝ := fun x => ut x*V x.1 x.2
let QR : ℝ → (ℝ×ℝ) → ℝ := fun R x => if x.1<R then (hfun x)^2 else 0
MeasureTheory.MemLp ut 2 mu ∧ MeasureTheory.Integrable t1 mu ∧
MeasureTheory.Integrable t2 mu ∧ MeasureTheory.Integrable core mu ∧
MeasureTheory.MemLp hfun 2 mu ∧ MeasureTheory.Integrable (fun x => (hfun x)^2) mu ∧
(∫ x, core x ∂mu)=(∫ x, t1 x ∂mu)-(∫ x, t2 x ∂mu) ∧
(∀ R : ℝ, 0<R → MeasureTheory.Integrable (QR R) mu ∧ 0 ≤ (∫ x, QR R x ∂mu) ∧
 (∫ x, QR R x ∂mu) ≤ (∫ x, (hfun x)^2 ∂mu))
)
end BRKWorkspace
