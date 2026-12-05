import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Measure.Prod
-- immutable workspace ws_d8cdc89f9705485598317b8786f9ab39
open Lean Elab Command
run_cmd do
  let raw : String := "(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r\nlet q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r\nlet pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z\nlet qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r\nlet qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nContDiff ℝ N (Function.uncurry U) ∧\nContDiff ℝ N (Function.uncurry p) ∧ ContDiff ℝ N (Function.uncurry q) ∧\nContDiff ℝ N (Function.uncurry pr) ∧ ContDiff ℝ N (Function.uncurry pz) ∧\nContDiff ℝ N (Function.uncurry qr) ∧ ContDiff ℝ N (Function.uncurry qz) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) ∧\n(∀ r z : ℝ, pz r z=qr r z) ∧ (∀ z : ℝ, p 0 z=0) ∧\n(∀ r z : ℝ, 2≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0) ∧\n(∀ r z : ℝ, 0<r → L5 U r z=deriv (Omega r) z)\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r\nlet q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r\nlet pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z\nlet qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r\nlet qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z\n∃ C : ℝ, 1≤C ∧\nlet W : ℝ → ℝ := fun z => 2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))\n(∀ z : ℝ, 0≤W z) ∧ MeasureTheory.MemLp W 2 MeasureTheory.volume ∧\n(∀ r ∈ Set.Icc (0:ℝ) 2, ∀ z : ℝ,\n |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧\n |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z)\n) →\n(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z\nlet jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r\nlet jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z\nlet R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)\nlet Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)\nlet n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal\nlet FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>\n (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))\nlet W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))\nlet M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal\nlet lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))\nlet Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>\n MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧\n (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)\n∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r\nlet br : ℝ → ℝ → ℝ := fun r z => r*U r z\nlet bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else\n -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+\n   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)\nlet Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z\nlet velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]\nlet energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu\nlet M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)\nlet M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3\nlet N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>\n ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]\nlet Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×\n ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)\nlet Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>\n (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)\nlet T : (ℝ → ℝ → ℝ) → ℝ := fun F =>\n ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu\nlet Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>\n ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu\nlet RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)\nlet PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)\nlet D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz\nlet C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F\nlet Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>\n (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧\n (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧\n M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\n∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →\n(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\n∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet FS : ℝ → ℝ → ℝ → ℝ := fun s r z => gamma*(f r*Al z+s*g r*B z)\nlet Fp : ℝ → ℝ → ℝ := FS sigma\nlet Fm : ℝ → ℝ → ℝ := FS (-sigma)\nlet Legit : (ℝ → ℝ → ℝ) → Prop := fun G =>\n MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jz G x.1 x.2*P x.1 x.2) mu ∧\n MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jr G x.1 x.2*V x.1 x.2) mu ∧\n MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*(jz G x.1 x.2*P x.1 x.2-jr G x.1 x.2*V x.1 x.2)) mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*V x.1 x.2) 2 mu ∧\n (∀ radius : ℝ, 0<radius → MeasureTheory.Integrable (fun x : ℝ×ℝ => if x.1<radius then ((x.1*G x.1 x.2)*V x.1 x.2)^2 else 0) mu)\nR Fp=Fm ∧ Valid Fp ∧\n(∀ r : ℝ, 0≤r → BddAbove (Set.range (fun z : ℝ => |r^2*Fp r z|))) ∧\n(∀ r : ℝ, 0≤r → BddAbove (Set.range (fun z : ℝ => |r^2*Fm r z|))) ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity Fp x.1 x.2 i)^2) mu ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity Fm x.1 x.2 i)^2) mu ∧\nLegit Fp ∧ Legit Fm ∧\n(Valid Fm ∧ energy Fm=energy Fp ∧ N Fm=N Fp ∧\nPi Fm=Pi Fp ∧ PiQ Fm=PiQ Fp ∧ T Fm= -T Fp ∧\n(∀ eps K : ℝ, D eps Fm=D eps Fp ∧ C eps Fm= -C eps Fp ∧\n (Budget eps K Fm ↔ Budget eps K Fp)) ∧\n(∀ eps : ℝ, ∀ G : Rec → ℝ,\n |C eps Fp| ≤ max (|C eps Fp-G (Pi Fp)|) (|C eps Fm-G (Pi Fm)|)) ∧\n(∀ eps : ℝ, ∀ G : RecQ → ℝ,\n |C eps Fp| ≤ max (|C eps Fp-G (PiQ Fp)|) (|C eps Fm-G (PiQ Fm)|))) ∧\n(∀ L : ℝ, Valid (Tau L Fp) ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3, (velocity (Tau L Fp) x.1 x.2 i)^2) mu ∧\nenergy (Tau L Fp)=energy Fp ∧ N (Tau L Fp)=N Fp ∧ Pi (Tau L Fp)=Pi Fp ∧\n(∀ eps K : ℝ, D eps (Tau L Fp)=D eps Fp ∧ (Budget eps K (Tau L Fp) ↔ Budget eps K Fp)) ∧\nT (Tau L Fp)=(∫ x : ℝ×ℝ, (x.1*Fp x.1 x.2)*(jz Fp x.1 x.2*P x.1 (x.2+L)-jr Fp x.1 x.2*V x.1 (x.2+L)) ∂mu) ∧\n(∀ radius : ℝ, Q radius (Tau L Fp)=(∫ x : ℝ×ℝ, if x.1<radius then ((x.1*Fp x.1 x.2)*V x.1 (x.2+L))^2 else 0 ∂mu)))\n) →\n(∀ mu : MeasureTheory.Measure (ℝ×ℝ), ∀ a b c : (ℝ×ℝ) → ℝ,\nMeasureTheory.MemLp a 2 mu → MeasureTheory.MemLp b 2 mu → MeasureTheory.MemLp c 2 mu →\n∀ P V : ℝ → (ℝ×ℝ) → ℝ,\n(∀ L : ℝ, MeasureTheory.AEStronglyMeasurable (P L) mu) →\n(∀ L : ℝ, MeasureTheory.AEStronglyMeasurable (V L) mu) →\n∀ M : ℝ, 0≤M →\n(∀ L : ℝ, ∀ᵐ x ∂mu, |P L x|≤M ∧ |V L x|≤M) →\n(∀ᵐ x ∂mu, Filter.Tendsto (fun L : ℝ => P L x) Filter.atTop (nhds 0) ∧\n Filter.Tendsto (fun L : ℝ => V L x) Filter.atTop (nhds 0)) →\nlet t1 : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*b x*P L x\nlet t2 : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*c x*V L x\nlet tt : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*(b x*P L x-c x*V L x)\nlet qi : ℝ → (ℝ×ℝ) → ℝ := fun L x => (a x*V L x)^2\nlet qr : ℝ → ℝ → (ℝ×ℝ) → ℝ := fun R L x => if x.1<R then qi L x else 0\nlet DT : (ℝ×ℝ) → ℝ := fun x => M*(|a x*b x| + |a x*c x|)\nlet DQ : (ℝ×ℝ) → ℝ := fun x => M^2*(a x)^2\nMeasureTheory.Integrable DT mu ∧ MeasureTheory.Integrable DQ mu ∧\n(∀ L : ℝ, MeasureTheory.Integrable (t1 L) mu ∧ MeasureTheory.Integrable (t2 L) mu ∧\n MeasureTheory.Integrable (tt L) mu ∧ MeasureTheory.Integrable (qi L) mu ∧\n (∀ᵐ x ∂mu, |t1 L x| + |t2 L x|≤DT x ∧ |tt L x|≤DT x ∧ |qi L x|≤DQ x)) ∧\nFilter.Tendsto (fun L : ℝ => ∫ x,tt L x ∂mu) Filter.atTop (nhds 0) ∧\nFilter.Tendsto (fun L : ℝ => ∫ x,qi L x ∂mu) Filter.atTop (nhds 0) ∧\n(∀ L R : ℝ, MeasureTheory.Integrable (qr R L) mu ∧\n 0≤(∫ x,qr R L x ∂mu) ∧ (∫ x,qr R L x ∂mu)≤(∫ x,qi L x ∂mu)) ∧\n(∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →\n |∫ x,tt L x ∂mu| <eta ∧ ∀ R : ℝ,(∫ x,qr R L x ∂mu)<eta)\n) →\n(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z\nlet jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r\nlet jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z\nlet R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)\nlet Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)\nlet n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal\nlet FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>\n (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))\nlet W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))\nlet M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal\nlet lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))\nlet Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>\n MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧\n (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)\n∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r\nlet br : ℝ → ℝ → ℝ := fun r z => r*U r z\nlet bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else\n -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+\n   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)\nlet Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z\nlet velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]\nlet energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu\nlet M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)\nlet M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3\nlet N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>\n ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]\nlet Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×\n ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)\nlet Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>\n (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)\nlet T : (ℝ → ℝ → ℝ) → ℝ := fun F =>\n ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu\nlet Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>\n ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu\nlet RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)\nlet PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)\nlet D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz\nlet C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F\nlet Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>\n (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧\n (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧\n M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\n∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →\n(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\n∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet FS : ℝ → ℝ → ℝ → ℝ := fun s r z => gamma*(f r*Al z+s*g r*B z)\nlet Fp : ℝ → ℝ → ℝ := FS sigma\nlet Fm : ℝ → ℝ → ℝ := FS (-sigma)\nlet TF : ℝ → (ℝ×ℝ) → ℝ := fun L x => (x.1*Tau L Fp x.1 x.2)*(jz (Tau L Fp) x.1 x.2*P x.1 x.2-jr (Tau L Fp) x.1 x.2*V x.1 x.2)\nlet QF : ℝ → ℝ → (ℝ×ℝ) → ℝ := fun R L x => if x.1<R then ((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2 else 0\nlet Qinf : ℝ → ℝ := fun L => ∫ x : ℝ×ℝ,((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2 ∂mu\n(∀ L : ℝ, MeasureTheory.Integrable (TF L) mu ∧\n MeasureTheory.Integrable (fun x : ℝ×ℝ => ((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2) mu ∧\n (∀ R : ℝ, MeasureTheory.Integrable (QF R L) mu ∧ 0≤Q R (Tau L Fp) ∧ Q R (Tau L Fp)≤Qinf L)) ∧\nFilter.Tendsto (fun L : ℝ => T (Tau L Fp)) Filter.atTop (nhds 0) ∧\nFilter.Tendsto Qinf Filter.atTop (nhds 0) ∧\n(∀ R : ℝ, Filter.Tendsto (fun L : ℝ => Q R (Tau L Fp)) Filter.atTop (nhds 0)) ∧\n(∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →\n |T (Tau L Fp)| <eta ∧ ∀ R : ℝ,Q R (Tau L Fp)<eta) ∧\n(∀ eps : ℝ, 0<D eps Fp →\n Filter.Tendsto (fun L : ℝ => C eps (Tau L Fp)) Filter.atTop (nhds 0) ∧\n (∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →\n |C eps (Tau L Fp)| <eta ∧ ∀ R : ℝ,Q R (Tau L Fp)<eta)) ∧\n(∀ eps : ℝ, 0<D eps Fp → C eps Fp≠0 → 0<Q 1 Fp →\n ∃ L0 : ℝ, ∀ L : ℝ, L0≤L → Pi (Tau L Fp)=Pi Fp ∧\n |C eps (Tau L Fp)| < |C eps Fp| /2 ∧ Q 1 (Tau L Fp)<Q 1 Fp/2 ∧ PiQ (Tau L Fp)≠PiQ Fp)\n)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
 iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
ContDiff ℝ N (Function.uncurry U) ∧
ContDiff ℝ N (Function.uncurry p) ∧ ContDiff ℝ N (Function.uncurry q) ∧
ContDiff ℝ N (Function.uncurry pr) ∧ ContDiff ℝ N (Function.uncurry pz) ∧
ContDiff ℝ N (Function.uncurry qr) ∧ ContDiff ℝ N (Function.uncurry qz) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) ∧
(∀ r z : ℝ, pz r z=qr r z) ∧ (∀ z : ℝ, p 0 z=0) ∧
(∀ r z : ℝ, 2≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0) ∧
(∀ r z : ℝ, 0<r → L5 U r z=deriv (Omega r) z)
) →
(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
∃ C : ℝ, 1≤C ∧
let W : ℝ → ℝ := fun z => 2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))
(∀ z : ℝ, 0≤W z) ∧ MeasureTheory.MemLp W 2 MeasureTheory.volume ∧
(∀ r ∈ Set.Icc (0:ℝ) 2, ∀ z : ℝ,
 |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧
 |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z)
) →
(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
let R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)
let Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)
let n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal
let FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>
 (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))
let W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))
let M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal
let lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))
let Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>
 MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧
 (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)
∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r
let br : ℝ → ℝ → ℝ := fun r z => r*U r z
let bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else
 -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+
   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)
let Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z
let velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]
let energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu
let M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)
let M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3
let N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>
 ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]
let Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×
 ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)
let Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>
 (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)
let T : (ℝ → ℝ → ℝ) → ℝ := fun F =>
 ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
let Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>
 ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
let RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)
let PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)
let D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz
let C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F
let Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>
 (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧
 (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧
 M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F
let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →
(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →
∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →
(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →
∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ,
let ell : ℝ := (d^4)⁻¹
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let Al : ℝ → ℝ := fun z => A (z/ell)
let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
let FS : ℝ → ℝ → ℝ → ℝ := fun s r z => gamma*(f r*Al z+s*g r*B z)
let Fp : ℝ → ℝ → ℝ := FS sigma
let Fm : ℝ → ℝ → ℝ := FS (-sigma)
let Legit : (ℝ → ℝ → ℝ) → Prop := fun G =>
 MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jz G x.1 x.2*P x.1 x.2) mu ∧
 MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jr G x.1 x.2*V x.1 x.2) mu ∧
 MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*(jz G x.1 x.2*P x.1 x.2-jr G x.1 x.2*V x.1 x.2)) mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*V x.1 x.2) 2 mu ∧
 (∀ radius : ℝ, 0<radius → MeasureTheory.Integrable (fun x : ℝ×ℝ => if x.1<radius then ((x.1*G x.1 x.2)*V x.1 x.2)^2 else 0) mu)
R Fp=Fm ∧ Valid Fp ∧
(∀ r : ℝ, 0≤r → BddAbove (Set.range (fun z : ℝ => |r^2*Fp r z|))) ∧
(∀ r : ℝ, 0≤r → BddAbove (Set.range (fun z : ℝ => |r^2*Fm r z|))) ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity Fp x.1 x.2 i)^2) mu ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity Fm x.1 x.2 i)^2) mu ∧
Legit Fp ∧ Legit Fm ∧
(Valid Fm ∧ energy Fm=energy Fp ∧ N Fm=N Fp ∧
Pi Fm=Pi Fp ∧ PiQ Fm=PiQ Fp ∧ T Fm= -T Fp ∧
(∀ eps K : ℝ, D eps Fm=D eps Fp ∧ C eps Fm= -C eps Fp ∧
 (Budget eps K Fm ↔ Budget eps K Fp)) ∧
(∀ eps : ℝ, ∀ G : Rec → ℝ,
 |C eps Fp| ≤ max (|C eps Fp-G (Pi Fp)|) (|C eps Fm-G (Pi Fm)|)) ∧
(∀ eps : ℝ, ∀ G : RecQ → ℝ,
 |C eps Fp| ≤ max (|C eps Fp-G (PiQ Fp)|) (|C eps Fm-G (PiQ Fm)|))) ∧
(∀ L : ℝ, Valid (Tau L Fp) ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3, (velocity (Tau L Fp) x.1 x.2 i)^2) mu ∧
energy (Tau L Fp)=energy Fp ∧ N (Tau L Fp)=N Fp ∧ Pi (Tau L Fp)=Pi Fp ∧
(∀ eps K : ℝ, D eps (Tau L Fp)=D eps Fp ∧ (Budget eps K (Tau L Fp) ↔ Budget eps K Fp)) ∧
T (Tau L Fp)=(∫ x : ℝ×ℝ, (x.1*Fp x.1 x.2)*(jz Fp x.1 x.2*P x.1 (x.2+L)-jr Fp x.1 x.2*V x.1 (x.2+L)) ∂mu) ∧
(∀ radius : ℝ, Q radius (Tau L Fp)=(∫ x : ℝ×ℝ, if x.1<radius then ((x.1*Fp x.1 x.2)*V x.1 (x.2+L))^2 else 0 ∂mu)))
) →
(∀ mu : MeasureTheory.Measure (ℝ×ℝ), ∀ a b c : (ℝ×ℝ) → ℝ,
MeasureTheory.MemLp a 2 mu → MeasureTheory.MemLp b 2 mu → MeasureTheory.MemLp c 2 mu →
∀ P V : ℝ → (ℝ×ℝ) → ℝ,
(∀ L : ℝ, MeasureTheory.AEStronglyMeasurable (P L) mu) →
(∀ L : ℝ, MeasureTheory.AEStronglyMeasurable (V L) mu) →
∀ M : ℝ, 0≤M →
(∀ L : ℝ, ∀ᵐ x ∂mu, |P L x|≤M ∧ |V L x|≤M) →
(∀ᵐ x ∂mu, Filter.Tendsto (fun L : ℝ => P L x) Filter.atTop (nhds 0) ∧
 Filter.Tendsto (fun L : ℝ => V L x) Filter.atTop (nhds 0)) →
let t1 : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*b x*P L x
let t2 : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*c x*V L x
let tt : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*(b x*P L x-c x*V L x)
let qi : ℝ → (ℝ×ℝ) → ℝ := fun L x => (a x*V L x)^2
let qr : ℝ → ℝ → (ℝ×ℝ) → ℝ := fun R L x => if x.1<R then qi L x else 0
let DT : (ℝ×ℝ) → ℝ := fun x => M*(|a x*b x| + |a x*c x|)
let DQ : (ℝ×ℝ) → ℝ := fun x => M^2*(a x)^2
MeasureTheory.Integrable DT mu ∧ MeasureTheory.Integrable DQ mu ∧
(∀ L : ℝ, MeasureTheory.Integrable (t1 L) mu ∧ MeasureTheory.Integrable (t2 L) mu ∧
 MeasureTheory.Integrable (tt L) mu ∧ MeasureTheory.Integrable (qi L) mu ∧
 (∀ᵐ x ∂mu, |t1 L x| + |t2 L x|≤DT x ∧ |tt L x|≤DT x ∧ |qi L x|≤DQ x)) ∧
Filter.Tendsto (fun L : ℝ => ∫ x,tt L x ∂mu) Filter.atTop (nhds 0) ∧
Filter.Tendsto (fun L : ℝ => ∫ x,qi L x ∂mu) Filter.atTop (nhds 0) ∧
(∀ L R : ℝ, MeasureTheory.Integrable (qr R L) mu ∧
 0≤(∫ x,qr R L x ∂mu) ∧ (∫ x,qr R L x ∂mu)≤(∫ x,qi L x ∂mu)) ∧
(∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →
 |∫ x,tt L x ∂mu| <eta ∧ ∀ R : ℝ,(∫ x,qr R L x ∂mu)<eta)
) →
(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
let R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)
let Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)
let n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal
let FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>
 (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))
let W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))
let M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal
let lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))
let Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>
 MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧
 (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)
∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r
let br : ℝ → ℝ → ℝ := fun r z => r*U r z
let bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else
 -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+
   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)
let Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z
let velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]
let energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu
let M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)
let M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3
let N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>
 ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]
let Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×
 ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)
let Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>
 (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)
let T : (ℝ → ℝ → ℝ) → ℝ := fun F =>
 ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
let Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>
 ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
let RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)
let PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)
let D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz
let C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F
let Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>
 (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧
 (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧
 M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F
let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →
(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →
∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →
(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →
∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ,
let ell : ℝ := (d^4)⁻¹
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let Al : ℝ → ℝ := fun z => A (z/ell)
let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
let FS : ℝ → ℝ → ℝ → ℝ := fun s r z => gamma*(f r*Al z+s*g r*B z)
let Fp : ℝ → ℝ → ℝ := FS sigma
let Fm : ℝ → ℝ → ℝ := FS (-sigma)
let TF : ℝ → (ℝ×ℝ) → ℝ := fun L x => (x.1*Tau L Fp x.1 x.2)*(jz (Tau L Fp) x.1 x.2*P x.1 x.2-jr (Tau L Fp) x.1 x.2*V x.1 x.2)
let QF : ℝ → ℝ → (ℝ×ℝ) → ℝ := fun R L x => if x.1<R then ((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2 else 0
let Qinf : ℝ → ℝ := fun L => ∫ x : ℝ×ℝ,((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2 ∂mu
(∀ L : ℝ, MeasureTheory.Integrable (TF L) mu ∧
 MeasureTheory.Integrable (fun x : ℝ×ℝ => ((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2) mu ∧
 (∀ R : ℝ, MeasureTheory.Integrable (QF R L) mu ∧ 0≤Q R (Tau L Fp) ∧ Q R (Tau L Fp)≤Qinf L)) ∧
Filter.Tendsto (fun L : ℝ => T (Tau L Fp)) Filter.atTop (nhds 0) ∧
Filter.Tendsto Qinf Filter.atTop (nhds 0) ∧
(∀ R : ℝ, Filter.Tendsto (fun L : ℝ => Q R (Tau L Fp)) Filter.atTop (nhds 0)) ∧
(∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →
 |T (Tau L Fp)| <eta ∧ ∀ R : ℝ,Q R (Tau L Fp)<eta) ∧
(∀ eps : ℝ, 0<D eps Fp →
 Filter.Tendsto (fun L : ℝ => C eps (Tau L Fp)) Filter.atTop (nhds 0) ∧
 (∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →
 |C eps (Tau L Fp)| <eta ∧ ∀ R : ℝ,Q R (Tau L Fp)<eta)) ∧
(∀ eps : ℝ, 0<D eps Fp → C eps Fp≠0 → 0<Q 1 Fp →
 ∃ L0 : ℝ, ∀ L : ℝ, L0≤L → Pi (Tau L Fp)=Pi Fp ∧
 |C eps (Tau L Fp)| < |C eps Fp| /2 ∧ Q 1 (Tau L Fp)<Q 1 Fp/2 ∧ PiQ (Tau L Fp)≠PiQ Fp)
))
end BRKWorkspace
