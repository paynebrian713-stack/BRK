import Lean
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_1b4b1df9948a47d0908eb19b3e2133b5
open Lean Elab Command
run_cmd do
  let raw : String := "let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)\n∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →\n(∀ r : ℝ, |r| ≤ 1 → rho r=1) → (∀ r : ℝ, 2 ≤ |r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0<d → d≤a →\n∀ gamma sigma : ℝ, sigma^2=1 →\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(ff chi d r*Al z+sigma*gg chi d r*B z)\nlet hfun : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*V x.1 x.2\nlet m : ℝ := 3*I0\nlet E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2\nlet Z : ℝ := (7/4:ℝ)*I0\nlet KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)\nlet KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0\nlet Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB\nMeasureTheory.MemLp hfun 2 mu ∧\n |(MeasureTheory.eLpNorm hfun 2 mu).toReal^2-gamma^2*m*(-Real.log d)| ≤ gamma^2*Ch ∧\n (gamma ≠ 0 → max 1 (2*Ch/m) ≤ -Real.log d → 0 < (MeasureTheory.eLpNorm hfun 2 mu).toReal)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)
∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →
(∀ r : ℝ, |r| ≤ 1 → rho r=1) → (∀ r : ℝ, 2 ≤ |r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let I0 : ℝ := Real.sqrt (Real.pi/2)
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0<d → d≤a →
∀ gamma sigma : ℝ, sigma^2=1 →
let ell : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/ell)
let F : ℝ → ℝ → ℝ := fun r z => gamma*(ff chi d r*Al z+sigma*gg chi d r*B z)
let hfun : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*V x.1 x.2
let m : ℝ := 3*I0
let E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2
let Z : ℝ := (7/4:ℝ)*I0
let KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)
let KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0
let Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB
MeasureTheory.MemLp hfun 2 mu ∧
 |(MeasureTheory.eLpNorm hfun 2 mu).toReal^2-gamma^2*m*(-Real.log d)| ≤ gamma^2*Ch ∧
 (gamma ≠ 0 → max 1 (2*Ch/m) ≤ -Real.log d → 0 < (MeasureTheory.eLpNorm hfun 2 mu).toReal)
)
end BRKWorkspace
