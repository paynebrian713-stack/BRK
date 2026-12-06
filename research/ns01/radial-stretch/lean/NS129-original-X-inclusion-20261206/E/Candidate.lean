import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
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
  let Vec : Type := (ℝ×ℝ)×ℝ
  let Field : Type := Vec → Vec
  let c1 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => (u ((a,b),z)).1.1
  let c2 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => (u ((a,b),z)).1.2
  let c3 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => (u ((a,b),z)).2
  let w2 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => deriv (c1 u a b) z-deriv (fun t : ℝ => c3 u t b z) a
  let w3 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => deriv (fun t : ℝ => c2 u t b z) a-deriv (fun t : ℝ => c1 u a t z) b
  let FP : Field → ℝ → ℝ → ℝ := fun u r z => if r=0 then w3 u 0 0 z/2 else c2 u r 0 z/r
  let UP : Field → ℝ → ℝ → ℝ := fun u r z => if r=0 then deriv (fun t : ℝ => c1 u t 0 z) 0 else c1 u r 0 z/r
  let OP : Field → ℝ → ℝ → ℝ := fun u r z => if r=0 then 0 else w2 u r 0 z/r
  let OPz : Field → ℝ → ℝ → ℝ := fun u r z => deriv (OP u r) z
  let PP : Field → ℝ → ℝ → ℝ := fun u r z => deriv (fun t : ℝ => UP u t z) r
  let VP : Field → ℝ → ℝ → ℝ := fun u r z => deriv (UP u r) z
  let EP : Field → ℝ := fun u => ∫ x : ℝ×ℝ, (c1 u x.1 0 x.2)^2+(c2 u x.1 0 x.2)^2+(c3 u x.1 0 x.2)^2 ∂mu
  let MP1 : Field → ℝ := fun u => (1+M (FP u))*Real.sqrt (EP u)
  let MP0 : Field → ℝ := fun u => (n2 (J (FP u))+n2 (OP u))*(MP1 u)^3
  let NP : Field → Fin 8 → ℝ := fun u =>
   ![EP u,M (FP u),MP0 u,MP1 u,lam (FP u),n2 (jr (FP u)),n2 (jz (FP u)),n2 (OPz u)]
  let PiP : Field → Rec := fun u =>
   (fun r => W (FP u) r.val,fun r z => OP u r.val z,fun r k => ‖FT (FP u) r.val k‖,NP u)
  let TP : Field → ℝ := fun u => ∫ x : ℝ×ℝ,
   (c2 u x.1 0 x.2)*(jz (FP u) x.1 x.2*PP u x.1 x.2-jr (FP u) x.1 x.2*VP u x.1 x.2) ∂mu
  let QP : ℝ → Field → ℝ := fun radius u => ∫ x : ℝ×ℝ,
   (if x.1<radius then ((c2 u x.1 0 x.2)*VP u x.1 x.2)^2 else 0) ∂mu
  let PiQP : Field → RecQ := fun u => (PiP u,fun radius => QP radius.val u)
  let DP : ℝ → Field → ℝ := fun eps u => eps*(n2 (jr (FP u))+n2 (jz (FP u)))*n2 (OPz u)
  let CP : ℝ → Field → ℝ := fun eps u => TP u/DP eps u
  let Phys : Field → Prop := fun u =>
   (∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) ∧
   (∀ a b z : ℝ,deriv (fun t : ℝ => c1 u t b z) a+deriv (fun t : ℝ => c2 u a t z) b+deriv (c3 u a b) z=0) ∧
   (∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
    (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,
      (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2))
  let XP : ℝ → ℝ → Type := fun eps K => {u : Field // Phys u ∧
   (tsupport (fun x : Vec => FP u (Rad x.1.1 x.1.2) x.2) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)}) ∧
   (tsupport (fun x : Vec => OP u (Rad x.1.1 x.1.2) x.2) ⊆ {x | 1≤Rad x.1.1 x.1.2 ∧ Rad x.1.1 x.1.2≤2}) ∧
   M (FP u)≤eps ∧ lam (FP u)≤eps*K ∧ 0<DP eps u}
  let IP : ℝ → ℝ → Type := fun eps K => {rec : Rec // rec ∈ Set.range (fun u : XP eps K => PiP u.val)}
  let IQP : ℝ → ℝ → Type := fun eps K => {rec : RecQ // rec ∈ Set.range (fun u : XP eps K => PiQP u.val)}
  let ReadP : (eps K : ℝ) → XP eps K → IP eps K := fun eps K u => ⟨PiP u.val,Set.mem_range_self u⟩
  let ReadQP : (eps K : ℝ) → XP eps K → IQP eps K := fun eps K u => ⟨PiQP u.val,Set.mem_range_self u⟩
  change ∀ eps K : ℝ,∀ v : XC eps K,
   (∀ r z : ℝ,0≤r → FP (Cart v.val) r z=v.val r z ∧ OP (Cart v.val) r z=Omega r z) ∧
   (∀ r z : ℝ,0<r → UP (Cart v.val) r z=U r z ∧ PP (Cart v.val) r z=P r z ∧ VP (Cart v.val) r z=V r z) ∧
   EP (Cart v.val)=energy v.val ∧ NP (Cart v.val)=N v.val ∧
   TP (Cart v.val)=T v.val ∧ (∀ R : ℝ,QP R (Cart v.val)=Q R v.val) ∧
   DP eps (Cart v.val)=D eps v.val ∧
   ∃ u : XP eps K,u.val=Cart v.val ∧ PiP u.val=Pi v.val ∧ PiQP u.val=PiQ v.val ∧ CP eps u.val=C eps v.val
  
  intro eps K v
  obtain ⟨gs,gos,gdiv,gomega,gFsupp,gOsupp,gaxis,grot,gsec⟩ := v.property.2.1
  have rr (r : ℝ) (hr : 0≤r) : Rad r 0=r := by
   simp [Rad,Real.sqrt_sq_eq_abs,abs_of_nonneg hr]
  have sec1 (r z : ℝ) (hr : 0≤r) : c1 (Cart v.val) r 0 z=br r z := congrArg (fun p : Vec => p.1.1) (gsec r z hr)
  have sec2 (r z : ℝ) (hr : 0≤r) : c2 (Cart v.val) r 0 z=r*v.val r z := congrArg (fun p : Vec => p.1.2) (gsec r z hr)
  have sec3 (r z : ℝ) (hr : 0≤r) : c3 (Cart v.val) r 0 z=bz r z := congrArg (fun p : Vec => p.2) (gsec r z hr)
  have f_eq (r z : ℝ) (hr : 0≤r) : FP (Cart v.val) r z=v.val r z := by
   by_cases hz : r=0
   · subst r
     have fp0 : FP (Cart v.val) 0 z=curl3 v.val 0 0 z/2 := by simp [FP,w3,c1,c2,curl3,u1,u2]
     rw [fp0]
     rw [(gaxis z).2.2.2]
     ring
   · simp only [FP,if_neg hz,sec2 r z hr]
     exact mul_div_cancel_left₀ (v.val r z) hz
  have o_eq (r z : ℝ) (hr : 0≤r) : OP (Cart v.val) r z=Omega r z := by
   by_cases hz : r=0
   · subst r
     simp [OP,Omega]
   · have hp : 0<r := lt_of_le_of_ne hr (Ne.symm hz)
     have hh := gomega r 0 z (by rw [rr r hr];exact hp)
     have hh' : (r*curl2 v.val r 0 z)/r^2=Omega r z := by simpa only [rr r hr,zero_mul,sub_zero,Oc] using hh
     change (if r=0 then 0 else curl2 v.val r 0 z/r)=_
     rw [if_neg hz]
     calc
      curl2 v.val r 0 z/r=(r*curl2 v.val r 0 z)/r^2 := by field_simp
      _=Omega r z := hh'
  have u_eq (r z : ℝ) (hr : 0<r) : UP (Cart v.val) r z=U r z := by
   simp only [UP,if_neg (ne_of_gt hr),sec1 r z hr.le,br]
   exact mul_div_cancel_left₀ (U r z) (ne_of_gt hr)
  have j_eq (r z : ℝ) (hr : 0≤r) : J (FP (Cart v.val)) r z=J v.val r z := by
   change -deriv (FP (Cart v.val) r) z= -deriv (v.val r) z
   rw [show FP (Cart v.val) r=v.val r from funext (fun t => f_eq r t hr)]
  have jz_eq (r z : ℝ) (hr : 0≤r) : jz (FP (Cart v.val)) r z=jz v.val r z := by
   change deriv (J (FP (Cart v.val)) r) z=deriv (J v.val r) z
   rw [show J (FP (Cart v.val)) r=J v.val r from funext (fun t => j_eq r t hr)]
  have jr_eq (r z : ℝ) (hr : 0<r) : jr (FP (Cart v.val)) r z=jr v.val r z := by
   apply Filter.EventuallyEq.deriv_eq
   filter_upwards [eventually_gt_nhds hr] with t ht
   exact j_eq t z ht.le
  have p_eq (r z : ℝ) (hr : 0<r) : PP (Cart v.val) r z=P r z := by
   apply Filter.EventuallyEq.deriv_eq
   filter_upwards [eventually_gt_nhds hr] with t ht
   exact u_eq t z ht
  have v_eq (r z : ℝ) (hr : 0<r) : VP (Cart v.val) r z=V r z := by
   change deriv (UP (Cart v.val) r) z=deriv (U r) z
   rw [show UP (Cart v.val) r=U r from funext (fun t => u_eq r t hr)]
  have oz_eq (r z : ℝ) (hr : 0≤r) : OPz (Cart v.val) r z=Oz r z := by
   change deriv (OP (Cart v.val) r) z=deriv (Omega r) z
   rw [show OP (Cart v.val) r=Omega r from funext (fun t => o_eq r t hr)]
  letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
  have aeRad : ∀ᵐ r : ℝ ∂radial,0<r := by
   dsimp only [radial]
   rw [MeasureTheory.ae_withDensity_iff (by fun_prop)]
   filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
   exact fun _ => hr
  have aePos : ∀ᵐ x : ℝ×ℝ ∂mu,0<x.1 := by
   apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
   filter_upwards [aeRad] with r hr
   exact Filter.Eventually.of_forall (fun _ : ℝ => hr)
  have ncongr (A B : ℝ → ℝ → ℝ) (h : ∀ r z : ℝ,0<r → A r z=B r z) : n2 A=n2 B := by
   apply congrArg ENNReal.toReal
   apply MeasureTheory.eLpNorm_congr_ae
   filter_upwards [aePos] with x hx
   exact h x.1 x.2 hx
  have nf : n2 (FP (Cart v.val))=n2 v.val := ncongr _ _ (fun r z hr => f_eq r z hr.le)
  have nj : n2 (J (FP (Cart v.val)))=n2 (J v.val) := ncongr _ _ (fun r z hr => j_eq r z hr.le)
  have njr : n2 (jr (FP (Cart v.val)))=n2 (jr v.val) := ncongr _ _ jr_eq
  have njz : n2 (jz (FP (Cart v.val)))=n2 (jz v.val) := ncongr _ _ (fun r z hr => jz_eq r z hr.le)
  have no : n2 (OP (Cart v.val))=n2 Omega := ncongr _ _ (fun r z hr => o_eq r z hr.le)
  have noz : n2 (OPz (Cart v.val))=n2 Oz := ncongr _ _ (fun r z hr => oz_eq r z hr.le)
  have me : M (FP (Cart v.val))=M v.val := by
   apply congrArg ENNReal.toReal
   apply MeasureTheory.eLpNorm_congr_ae
   filter_upwards [aePos] with x hx
   rw [f_eq x.1 x.2 hx.le]
  have leq : lam (FP (Cart v.val))=lam v.val := by dsimp only [lam];rw [nf,nj]
  have ee : EP (Cart v.val)=energy v.val := by
   apply MeasureTheory.integral_congr_ae
   filter_upwards [aePos] with x hx
   rw [sec1 x.1 x.2 hx.le,sec2 x.1 x.2 hx.le,sec3 x.1 x.2 hx.le]
   simp [velocity,Fin.sum_univ_succ]
   ring
  have m1e : MP1 (Cart v.val)=M1 v.val := by dsimp only [MP1,M1];rw [me,ee]
  have m0e : MP0 (Cart v.val)=M0 v.val := by dsimp only [MP0,M0];rw [nj,no,m1e]
  have ne : NP (Cart v.val)=N v.val := by
   dsimp only [NP,N]
   rw [ee,me,m0e,m1e,leq,njr,njz,noz]
  have te : TP (Cart v.val)=T v.val := by
   apply MeasureTheory.integral_congr_ae
   filter_upwards [aePos] with x hx
   rw [sec2 x.1 x.2 hx.le,jz_eq x.1 x.2 hx.le,jr_eq x.1 x.2 hx,p_eq x.1 x.2 hx,v_eq x.1 x.2 hx]
  have qe (R : ℝ) : QP R (Cart v.val)=Q R v.val := by
   apply MeasureTheory.integral_congr_ae
   filter_upwards [aePos] with x hx
   rw [sec2 x.1 x.2 hx.le,v_eq x.1 x.2 hx]
  have de : DP eps (Cart v.val)=D eps v.val := by dsimp only [DP,D];rw [njr,njz,noz]
  have pie : PiP (Cart v.val)=Pi v.val := by
   have hw : (fun r : {r : ℝ // 0≤r} => W (FP (Cart v.val)) r.val)=(fun r => W v.val r.val) := by
    funext r
    dsimp only [W]
    rw [show FP (Cart v.val) r.val=v.val r.val from funext (fun z => f_eq r.val z r.property)]
   have ho : (fun r : {r : ℝ // 0≤r} => OP (Cart v.val) r.val)=(fun r => Omega r.val) := by
    funext r z
    exact o_eq r.val z r.property
   have ht : (fun r : {r : ℝ // 0≤r} => fun k => ‖FT (FP (Cart v.val)) r.val k‖)=(fun r => fun k => ‖FT v.val r.val k‖) := by
    funext r k
    dsimp only [FT]
    rw [show FP (Cart v.val) r.val=v.val r.val from funext (fun z => f_eq r.val z r.property)]
   exact congrArg₂ Prod.mk hw (congrArg₂ Prod.mk ho (congrArg₂ Prod.mk ht ne))
  have pqe : PiQP (Cart v.val)=PiQ v.val := by
   apply Prod.ext
   · exact pie
   · funext R;exact qe R.val
  have fs : (fun x : Vec => FP (Cart v.val) (Rad x.1.1 x.1.2) x.2)=Fc v.val := by
   funext x
   exact f_eq _ _ (Real.sqrt_nonneg _)
  have os : (fun x : Vec => OP (Cart v.val) (Rad x.1.1 x.1.2) x.2)=Oc := by
   funext x
   exact o_eq _ _ (Real.sqrt_nonneg _)
  have member : Phys (Cart v.val) ∧
   (tsupport (fun x : Vec => FP (Cart v.val) (Rad x.1.1 x.1.2) x.2) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)}) ∧
   (tsupport (fun x : Vec => OP (Cart v.val) (Rad x.1.1 x.1.2) x.2) ⊆ {x | 1≤Rad x.1.1 x.1.2 ∧ Rad x.1.1 x.1.2≤2}) ∧
   M (FP (Cart v.val))≤eps ∧ lam (FP (Cart v.val))≤eps*K ∧ 0<DP eps (Cart v.val) := by
   rw [fs,os,me,leq,de]
   exact ⟨⟨gs,gdiv,grot⟩,gFsupp,gOsupp,v.property.2.2.2.2.1,v.property.2.2.2.2.2.1,v.property.2.2.2.2.2.2⟩
  let up : XP eps K := ⟨Cart v.val,member⟩
  refine ⟨(fun r z hr => ⟨f_eq r z hr,o_eq r z hr⟩),(fun r z hr => ⟨u_eq r z hr,p_eq r z hr,v_eq r z hr⟩),ee,ne,te,qe,de,up,rfl,pie,pqe,?_⟩
  change TP (Cart v.val)/DP eps (Cart v.val)=T v.val/D eps v.val
  rw [te,de]
end BRKWorkspace
