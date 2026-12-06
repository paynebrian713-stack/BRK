import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro HD
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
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
  change ∀ rho : ℝ → ℝ, _
  intro rho hrho rhoEven rhoInner rhoOuter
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
  change ∀ chi : ℝ → ℝ, _
  intro chi hchi chiEven chiInner chiOuter C0 C1 hC0 hC1 bC0 bC1
  let O : ℝ := n2 Oz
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
  let Rad : ℝ → ℝ → ℝ := fun x y => Real.sqrt (x^2+y^2)
  let Fc : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ℝ := fun F x => F (Rad x.1.1 x.1.2) x.2
  let Oc : ((ℝ×ℝ)×ℝ) → ℝ := fun x => Omega (Rad x.1.1 x.1.2) x.2
  let Cart : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ((ℝ×ℝ)×ℝ) := fun F x =>
   ((-x.1.1*deriv (y (Rad x.1.1 x.1.2)) x.2-x.1.2*Fc F x,
     -x.1.2*deriv (y (Rad x.1.1 x.1.2)) x.2+x.1.1*Fc F x),
    2*y (Rad x.1.1 x.1.2) x.2+Rad x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (Rad x.1.1 x.1.2))
  let u1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.1
  let u2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.2
  let u3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).2
  let curl1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u3 F a t z) b-deriv (u2 F a b) z
  let curl2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (u1 F a b) z-deriv (fun t : ℝ => u3 F t b z) a
  let curl3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u2 F t b z) a-deriv (fun t : ℝ => u1 F a t z) b
  let Geo : (ℝ → ℝ → ℝ) → Prop := fun F =>
   (∃ su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ), ∀ x, su x=Cart F x) ∧
   (∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ, ∀ x, so x=Oc x) ∧
   (∀ a b z : ℝ,deriv (fun t : ℝ => u1 F t b z) a+deriv (fun t : ℝ => u2 F a t z) b+deriv (u3 F a b) z=0) ∧
   (∀ a b z : ℝ,0<Rad a b → (a*curl2 F a b z-b*curl1 F a b z)/(Rad a b)^2=Oc ((a,b),z)) ∧
   (tsupport (Fc F) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)}) ∧
   (tsupport Oc ⊆ {x | 1≤Rad x.1.1 x.1.2 ∧ Rad x.1.1 x.1.2≤2}) ∧
   (∀ z : ℝ,Oc ((0,0),z)=0 ∧ curl1 F 0 0 z=0 ∧ curl2 F 0 0 z=0 ∧ curl3 F 0 0 z=2*F 0 z) ∧
   (∀ a b z theta : ℝ,Cart F ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
    (((Cart F ((a,b),z)).1.1*Real.cos theta-(Cart F ((a,b),z)).1.2*Real.sin theta,
      (Cart F ((a,b),z)).1.1*Real.sin theta+(Cart F ((a,b),z)).1.2*Real.cos theta),(Cart F ((a,b),z)).2)) ∧
   (∀ r z : ℝ,0≤r → Cart F ((r,0),z)=((br r z,r*F r z),bz r z))
  let XC : ℝ → ℝ → Type := fun eps K => {F : ℝ → ℝ → ℝ // Valid F ∧ Geo F ∧ Budget eps K F}
  let PX : (eps K : ℝ) → XC eps K → Rec := fun eps K u => Pi u.val
  let PQX : (eps K : ℝ) → XC eps K → RecQ := fun eps K u => PiQ u.val
  let IX : ℝ → ℝ → Type := fun eps K => {rec : Rec // rec ∈ Set.range (PX eps K)}
  let IQX : ℝ → ℝ → Type := fun eps K => {rec : RecQ // rec ∈ Set.range (PQX eps K)}
  let ReadX : (eps K : ℝ) → XC eps K → IX eps K := fun eps K u => ⟨PX eps K u,Set.mem_range_self u⟩
  let ReadQX : (eps K : ℝ) → XC eps K → IQX eps K := fun eps K u => ⟨PQX eps K u,Set.mem_range_self u⟩
  let FS : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma s r z =>
   gamma*(chi r/(r^2+d^2)*Real.exp (-((z/((d^4)⁻¹))^2))+s*(-(chi r*Real.log (r^2+d^2))/2)*(-2*z*Real.exp (-(z^2))))
  change (0<csharp ∧ 1<K0 ∧
  ∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
  let S : ℝ := (2/3)*Real.log K-Cs
  let d : ℝ := Real.exp (-S)
  let gamma : ℝ := c0*eps
  0<d ∧ d≤(1/4:ℝ) ∧ 0<gamma ∧
  ∀ s : ℝ,(s=1 ∨ s=-1) → ∃ u0 : XC eps K,
   u0.val=FS d gamma s ∧ 0<D eps u0.val ∧
   csharp*Real.sqrt (Real.log K)≤s*C eps u0.val ∧
   ∀ L : ℝ,∃ uL : XC eps K,
   uL.val=Tau L (FS d gamma s) ∧ ReadX eps K uL=ReadX eps K u0 ∧
   energy uL.val=energy u0.val ∧ N uL.val=N u0.val ∧ D eps uL.val=D eps u0.val
  ) → (0<csharp ∧ 1<K0 ∧
  ∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
  ∃ u0 : XC eps K,0<C eps u0.val ∧ csharp*Real.sqrt (Real.log K)≤C eps u0.val ∧
   ∃ L0 : ℝ,∀ L : ℝ,L0≤L → ∃ uL : XC eps K,
   uL.val=Tau L u0.val ∧ ReadX eps K uL=ReadX eps K u0 ∧
   |C eps uL.val| < |C eps u0.val| /2 ∧
   (∀ G : IX eps K → ℝ,(csharp/4)*Real.sqrt (Real.log K)≤
    max (abs (abs (C eps u0.val)-G (ReadX eps K u0))) (abs (abs (C eps uL.val)-G (ReadX eps K uL))))
  )
  intro HB
  classical
  refine ⟨HB.1,HB.2.1,?_⟩
  intro eps heps hepsmax K hK
  let S : ℝ := (2/3)*Real.log K-Cs
  let d : ℝ := Real.exp (-S)
  let gamma : ℝ := c0*eps
  rcases HB.2.2 eps heps hepsmax K hK with ⟨hd,hdmax,hgam,base⟩
  rcases base 1 (Or.inl rfl) with ⟨u0,eu0,hD,lower0,move⟩
  have lower : csharp*Real.sqrt (Real.log K)≤C eps u0.val := by simpa only [one_mul] using lower0
  have cp : 0<C eps u0.val :=
   (mul_pos HB.1 (Real.sqrt_pos.2 (Real.log_pos ((HB.2.1).trans_le hK)))).trans_le lower
  have dfp : 0<D eps (FS d gamma 1) := by rw [←eu0];exact hD
  rcases HD rho hrho rhoEven rhoInner rhoOuter chi hchi chiEven chiInner chiOuter C0 C1 hC0 hC1 bC0 bC1 d hd hdmax gamma 1 with
   ⟨phys,lt,lq,lr,joint,normed,sep⟩
  have heta : 0<abs (C eps (FS d gamma 1))/2 := by
   rw [←eu0]
   exact div_pos (abs_pos.mpr (ne_of_gt cp)) (by norm_num)
  obtain ⟨L0,hL0⟩ := (normed eps dfp).2 (abs (C eps (FS d gamma 1))/2) heta
  have scalar (a c q g : ℝ) (ha : a≤c) (hq : q<c/2) : a/4≤max (abs (c-g)) (abs (q-g)) := by
   have h1 := le_abs_self (c-g)
   have h2 := neg_le_abs (q-g)
   have m1 := le_max_left (abs (c-g)) (abs (q-g))
   have m2 := le_max_right (abs (c-g)) (abs (q-g))
   linarith only [ha,hq,h1,h2,m1,m2]
  refine ⟨u0,cp,lower,L0,?_⟩
  intro L hL
  rcases move L with ⟨uL,eL,peq,ee,nn,deq⟩
  have small : abs (C eps uL.val)<abs (C eps u0.val)/2 := by
   rw [eL,eu0]
   exact (hL0 L hL).1
  refine ⟨uL,?_,peq,small,?_⟩
  · rw [eu0]
    exact eL
  · intro G
    rw [peq]
    calc
     _ = (csharp*Real.sqrt (Real.log K))/4 := by ring
     _ ≤ _ := scalar _ _ _ (G (ReadX eps K u0)) (by simpa only [abs_of_pos cp] using lower) small
end BRKWorkspace
