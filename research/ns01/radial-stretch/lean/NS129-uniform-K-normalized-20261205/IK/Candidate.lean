import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro OLD
  let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
  let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
  let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
  let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
  let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
  let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
  let Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z =>
   iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z
  change ∀ rho : ℝ → ℝ, _
  intro rho hrho rhoEven rhoInner rhoOuter
  let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
  let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
  let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
  let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
  let Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2
  let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun v => (MeasureTheory.eLpNorm v 2 mu).toReal
  let O : ℝ := n2 Oz
  change ∀ chi : ℝ → ℝ, _
  intro chi hchi chiEven chiInner chiOuter C0 C1 C0n C1n chiBound dchiBound
  let I0 : ℝ := Real.sqrt (Real.pi/2)
  let m : ℝ := 3*I0
  let Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2
  let KD : ℝ := 647*Real.exp (1/2)*I0
  let KZ : ℝ := (57/16:ℝ)*I0
  let KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)
  let CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)
  let E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2
  let Cj : ℝ := Bf*I0+m*E2
  let E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2
  let Z : ℝ := (7/4:ℝ)*I0
  let KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0
  let Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB
  let Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)
  let CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)
  let CT : ℝ := 2*C0*CJz*O/Real.sqrt 8
  let S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))
  let CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)
  let CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)
  let CL : ℝ := Real.sqrt (CF*CJ)
  let c0 : ℝ := (2*C0)⁻¹
  let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))
  let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))
  let csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))
  let ell : ℝ → ℝ := fun d => (d^4)⁻¹
  let ff : ℝ → ℝ → ℝ := fun d r => chi r/(r^2+d^2)
  let gg : ℝ → ℝ → ℝ := fun d r => -(chi r*Real.log (r^2+d^2))/2
  let FF : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff d r*A (z/ell d)+sigma*gg d r*B z)
  let JJ : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (FF d gamma sigma r) z
  let JR : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => deriv (fun r : ℝ => JJ d gamma sigma r x.2) x.1
  let JZ : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => deriv (JJ d gamma sigma x.1) x.2
  let GGam : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => (x.1 : ℝ)^(2:ℕ)*FF d gamma sigma x.1 x.2
  let MM : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => (MeasureTheory.eLpNorm (GGam d gamma sigma) ⊤ mu).toReal
  let LL : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => Real.sqrt (n2 (fun x : ℝ×ℝ => FF d gamma sigma x.1 x.2)*n2 (fun x : ℝ×ℝ => JJ d gamma sigma x.1 x.2))
  let TF : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) =>
   (x.1*FF d gamma sigma x.1 x.2)*(JZ d gamma sigma x*deriv (fun r : ℝ => U r x.2) x.1-JR d gamma sigma x*V x.1 x.2)
  let TT : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => ∫ x : ℝ×ℝ,TF d gamma sigma x ∂mu
  change 1<K0 ∧ ∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K → ∀ sigma : ℝ, sigma^2=1 →
   let S : ℝ := (2/3)*Real.log K-Cs
   let d : ℝ := Real.exp (-S)
   let gamma : ℝ := c0*eps
   0<d ∧ d≤(1/4:ℝ) ∧ S0≤S ∧ (Real.log K)/3≤S ∧ MM d gamma sigma≤eps ∧ LL d gamma sigma≤eps*K
  
  let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
   ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc (0:ℝ) (1/4:ℝ),chi r=1) ∧ (∀ r,(1/2:ℝ)≤r → chi r=0) ∧
   0≤C0 ∧ 0≤C1 ∧ (∀ r,0≤r → |chi r|≤C0) ∧ (∀ r,0≤r → |deriv chi r|≤C1)
  have hc : Hyp chi C0 C1 := by
   refine ⟨hchi.of_le (by simp [N]),?_,?_,C0n,C1n,chiBound,dchiBound⟩
   · intro r hr;exact chiInner r (by rw [abs_of_nonneg hr.1];exact hr.2)
   · intro r hr;exact chiOuter r (hr.trans (le_abs_self r))
  have base : max 1 (Real.log 4)≤S0 := le_max_left _ _
  exact (OLD chi C0 C1 hc).2 S0 base
end BRKWorkspace
