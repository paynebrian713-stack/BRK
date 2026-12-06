import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro GEN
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
  let Risk : {X Y : Type} → (X → ℝ) → (X → Y) → (Y → ℝ) → ENNReal := fun {_ _} f read G => ⨆ x,ENNReal.ofReal (|f x-G (read x)|)
  let MM : {X Y : Type} → (X → ℝ) → (X → Y) → ENNReal := fun {_ _} f read => ⨅ G,Risk f read G
  let PredB : (Y : Type) → ℝ → Type := fun Y B => {G : Y → ℝ // ∀ y,|G y|≤B}
  let RM : {X Y : Type} → (X → ℝ) → (X → Y) → ℝ → ℝ := fun {_ Y} f read B => ⨅ G : PredB Y B,⨆ x,|f x-G.val (read x)|
  change ((∀ eps K : ℝ,
   (Set.range (PX eps K) ⊆ Set.range (fun u : XP eps K => PiP u.val)) ∧
   (Set.range (PQX eps K) ⊆ Set.range (fun u : XP eps K => PiQP u.val)) ∧
   ∃ inc : IX eps K → IP eps K, ∃ incQ : IQX eps K → IQP eps K,
    (∀ x, (inc x).val=x.val) ∧ (∀ x,(incQ x).val=x.val) ∧
    Function.Injective inc ∧ Function.Injective incQ ∧
    (∀ G : IP eps K → ℝ,∀ x : IX eps K,(G ∘ inc) x=G (inc x)) ∧
    (∀ G : IQP eps K → ℝ,∀ x : IQX eps K,(G ∘ incQ) x=G (incQ x))) ∧
   ((0<csharp ∧ 1<K0 ∧
  ∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
  let S : ℝ := (2/3)*Real.log K-Cs
  let d : ℝ := Real.exp (-S)
  let gamma : ℝ := c0*eps
  let Fp : ℝ → ℝ → ℝ := FS d gamma 1
  let Fm : ℝ → ℝ → ℝ := FS d gamma (-1)
  (∀ s : ℝ,(s=1 ∨ s=-1) → Valid (FS d gamma s) ∧ Geo (FS d gamma s) ∧ Budget eps K (FS d gamma s) ∧
   csharp*Real.sqrt (Real.log K)≤s*C eps (FS d gamma s)) ∧
  ∃ xp xm : XC eps K,
   xp.val=Fp ∧ xm.val=Fm ∧
   ReadX eps K xp=ReadX eps K xm ∧ ReadQX eps K xp=ReadQX eps K xm ∧
   C eps xm.val= -C eps xp.val ∧ 0<C eps xp.val ∧
   (∀ G : IX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
    max (|C eps xp.val-G (ReadX eps K xp)|) (|C eps xm.val-G (ReadX eps K xm)|)) ∧
   (∀ G : IQX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
    max (|C eps xp.val-G (ReadQX eps K xp)|) (|C eps xm.val-G (ReadQX eps K xm)|))
  ) → (0<csharp ∧ 1<K0 ∧
  ∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
  ∃ u0 : XC eps K,0<C eps u0.val ∧ csharp*Real.sqrt (Real.log K)≤C eps u0.val ∧
   ∃ L0 : ℝ,∀ L : ℝ,L0≤L → ∃ uL : XC eps K,
   uL.val=Tau L u0.val ∧ ReadX eps K uL=ReadX eps K u0 ∧
   |C eps uL.val| < |C eps u0.val| /2 ∧
   (∀ G : IX eps K → ℝ,(csharp/4)*Real.sqrt (Real.log K)≤
    max (abs (abs (C eps u0.val)-G (ReadX eps K u0))) (abs (abs (C eps uL.val)-G (ReadX eps K uL))))
  ) →
   0<csharp ∧ 1<K0 ∧ ∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
   (∃ up um : XP eps K,ReadP eps K up=ReadP eps K um ∧ ReadQP eps K up=ReadQP eps K um ∧
    CP eps um.val= -CP eps up.val ∧ 0<CP eps up.val ∧
    (∀ G : IP eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
     max (|CP eps up.val-G (ReadP eps K up)|) (|CP eps um.val-G (ReadP eps K um)|)) ∧
    (∀ G : IQP eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
     max (|CP eps up.val-G (ReadQP eps K up)|) (|CP eps um.val-G (ReadQP eps K um)|))) ∧
   (∃ up uq : XP eps K,ReadP eps K up=ReadP eps K uq ∧
    (∀ G : IP eps K → ℝ,(csharp/4)*Real.sqrt (Real.log K)≤
     max (abs (abs (CP eps up.val)-G (ReadP eps K up))) (abs (abs (CP eps uq.val)-G (ReadP eps K uq))))))
  ) →
  (0<csharp ∧ 1<K0 ∧
  ∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
  let S : ℝ := (2/3)*Real.log K-Cs
  let d : ℝ := Real.exp (-S)
  let gamma : ℝ := c0*eps
  let Fp : ℝ → ℝ → ℝ := FS d gamma 1
  let Fm : ℝ → ℝ → ℝ := FS d gamma (-1)
  (∀ s : ℝ,(s=1 ∨ s=-1) → Valid (FS d gamma s) ∧ Geo (FS d gamma s) ∧ Budget eps K (FS d gamma s) ∧
   csharp*Real.sqrt (Real.log K)≤s*C eps (FS d gamma s)) ∧
  ∃ xp xm : XC eps K,
   xp.val=Fp ∧ xm.val=Fm ∧
   ReadX eps K xp=ReadX eps K xm ∧ ReadQX eps K xp=ReadQX eps K xm ∧
   C eps xm.val= -C eps xp.val ∧ 0<C eps xp.val ∧
   (∀ G : IX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
    max (|C eps xp.val-G (ReadX eps K xp)|) (|C eps xm.val-G (ReadX eps K xm)|)) ∧
   (∀ G : IQX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
    max (|C eps xp.val-G (ReadQX eps K xp)|) (|C eps xm.val-G (ReadQX eps K xm)|))
  ) →
  (0<csharp ∧ 1<K0 ∧
  ∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
  ∃ u0 : XC eps K,0<C eps u0.val ∧ csharp*Real.sqrt (Real.log K)≤C eps u0.val ∧
   ∃ L0 : ℝ,∀ L : ℝ,L0≤L → ∃ uL : XC eps K,
   uL.val=Tau L u0.val ∧ ReadX eps K uL=ReadX eps K u0 ∧
   |C eps uL.val| < |C eps u0.val| /2 ∧
   (∀ G : IX eps K → ℝ,(csharp/4)*Real.sqrt (Real.log K)≤
    max (abs (abs (C eps u0.val)-G (ReadX eps K u0))) (abs (abs (C eps uL.val)-G (ReadX eps K uL))))
  ) →
  0<csharp ∧ 1<K0 ∧
  ∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
  let f : XP eps K → ℝ := fun u => CP eps u.val
  let p : XP eps K → IP eps K := ReadP eps K
  let q : XP eps K → IQP eps K := ReadQP eps K
  let ell : ℝ := csharp*Real.sqrt (Real.log K)
  Nonempty (XP eps K) ∧
   ENNReal.ofReal ell≤MM f p ∧
   ENNReal.ofReal (ell/4)≤MM (fun u => |f u|) p ∧
   ENNReal.ofReal ell≤MM f q ∧
   (∀ B : ℝ,0≤B → (∀ u : XP eps K,|f u|≤B) →
     MM f p≤ENNReal.ofReal B ∧ MM (fun u => |f u|) p≤ENNReal.ofReal B ∧ MM f q≤ENNReal.ofReal B ∧
     MM f p≠⊤ ∧ MM (fun u => |f u|) p≠⊤ ∧ MM f q≠⊤ ∧
     ENNReal.ofReal (RM f p B)=MM f p ∧ ENNReal.ofReal (RM (fun u => |f u|) p B)=MM (fun u => |f u|) p ∧ ENNReal.ofReal (RM f q B)=MM f q ∧
     ell≤RM f p B ∧ ell/4≤RM (fun u => |f u|) p B ∧ ell≤RM f q B ∧
     RM f p B≤B ∧ RM (fun u => |f u|) p B≤B ∧ RM f q B≤B)
  
  intro HI HX HA
  obtain ⟨cpos,kpos,pairs⟩ := HI.2 HX HA
  refine ⟨cpos,kpos,?_⟩
  intro eps he he1 K hK
  let f : XP eps K → ℝ := fun u => CP eps u.val
  let p : XP eps K → IP eps K := ReadP eps K
  let q : XP eps K → IQP eps K := ReadQP eps K
  let ell : ℝ := csharp*Real.sqrt (Real.log K)
  obtain ⟨⟨up,um,rec,recQ,flip,pos,sgn,sgnQ⟩,⟨vp,vq,recAbs,absg⟩⟩ := pairs eps he he1 K hK
  have ne : Nonempty (XP eps K) := ⟨up⟩
  have g1 := GEN (XP eps K) (IP eps K) ne f p
  have g2 := GEN (XP eps K) (IP eps K) ne (fun u => |f u|) p
  have g3 := GEN (XP eps K) (IQP eps K) ne f q
  have l1 : ENNReal.ofReal ell≤MM f p := g1.1 ell up um sgn
  have l3 : ENNReal.ofReal ell≤MM f q := g3.1 ell up um sgnQ
  have coeff : ell/4=(csharp/4)*Real.sqrt (Real.log K) := by dsimp only [ell];ring
  have l2 : ENNReal.ofReal (ell/4)≤MM (fun u => |f u|) p := by
   apply g2.1 (ell/4) vp vq
   intro G
   rw [coeff]
   exact absg G
  refine ⟨ne,l1,l2,l3,?_⟩
  intro B hB hf
  have haf (u : XP eps K) : abs (abs (f u))≤B := by simpa only [abs_abs] using hf u
  obtain ⟨cl1,eq1,ub1,ft1,nn1,ru1,re1,tr1,lb1⟩ := g1.2 B hB hf
  obtain ⟨cl2,eq2,ub2,ft2,nn2,ru2,re2,tr2,lb2⟩ := g2.2 B hB haf
  obtain ⟨cl3,eq3,ub3,ft3,nn3,ru3,re3,tr3,lb3⟩ := g3.2 B hB hf
  exact ⟨ub1,ub2,ub3,ft1,ft2,ft3,re1,re2,re3,lb1 ell l1,lb2 (ell/4) l2,lb3 ell l3,ru1,ru2,ru3⟩
end BRKWorkspace
