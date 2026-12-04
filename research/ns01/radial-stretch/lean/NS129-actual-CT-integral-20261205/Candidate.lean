import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro JETS ENV PHYS
  have BASE : (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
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
  let A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let phys : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 phys).toReal
  let Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2
  let AA : (ℝ×ℝ) → ℝ := Function.uncurry A3
  let CC : (ℝ×ℝ) → ℝ := fun x => p x.1 x.2/x.1
  let Tr : ℝ := ∫ z : ℝ, (q 0 z)^2
  ((fun x : ℝ×ℝ => L5 U x.1 x.2)=ᵐ[phys] Oz) ∧
  MeasureTheory.MemLp Oz 2 phys ∧ MeasureTheory.MemLp AA 2 phys ∧ MeasureTheory.MemLp CC 2 phys ∧
  MeasureTheory.Integrable (fun z : ℝ => (q 0 z)^2) ∧ 0≤Tr ∧
  n2 Oz^2=n2 AA^2+8*n2 CC^2+2*Tr ∧
  8*n2 CC^2≤n2 Oz^2 ∧ n2 CC≤n2 Oz/Real.sqrt 8
  ) := by
   let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
   let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
   let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
   let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
    iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z
   change ∀ rho : ℝ → ℝ, _
   intro rho hrho heven hinner houter
   let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
   let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
   let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
   let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
   let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
   let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
   let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
   let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
   let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
   let A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z
   let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
   let phys : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
   let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 phys).toReal
   let Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2
   let AA : (ℝ×ℝ) → ℝ := Function.uncurry A3
   let CC : (ℝ×ℝ) → ℝ := fun x => p x.1 x.2/x.1
   let Tr : ℝ := ∫ z : ℝ, (q 0 z)^2
   change ((fun x : ℝ×ℝ => L5 U x.1 x.2)=ᵐ[phys] Oz) ∧ _
   obtain ⟨cu,cp,cq,cpr,cpz,cqr,cqz,hpR,hpZ,hqR,hqZ,mixed,axis,support,link⟩ :=
    JETS rho hrho heven hinner houter
   obtain ⟨C,hC,nonneg,mem,bounds⟩ := ENV rho hrho heven hinner houter
   let W : ℝ → ℝ := fun z => 2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))
   have cert := PHYS p q 2 W (by norm_num) nonneg mem
    cp.continuous cq.continuous cpr.continuous cpz.continuous cqr.continuous cqz.continuous
    hpR hpZ hqR hqZ mixed axis support bounds
   obtain ⟨iFL,iFA,iFC,iTrace,energy,aPos,cPos,tPos,bound,mLL,mAA,mCC,llsq,aasq,ccsq,normEnergy,normBudget,normBound⟩ := cert
   let LL : (ℝ×ℝ) → ℝ := fun x => pr x.1 x.2+3*p x.1 x.2/x.1+qz x.1 x.2
   let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
   let nu : MeasureTheory.Measure (ℝ×ℝ) := m0.prod MeasureTheory.volume
   have aeNu : ∀ᵐ x : ℝ×ℝ ∂nu, 0<x.1 := by
    have ar : ∀ᵐ r : ℝ ∂m0, 0<r := MeasureTheory.ae_restrict_mem measurableSet_Ioi
    apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (μ:=m0) (ν:=MeasureTheory.volume)
     (p:=fun x : ℝ×ℝ => 0<x.1) (isOpen_lt continuous_const continuous_fst).measurableSet).2
    filter_upwards [ar] with r hr
    exact Filter.Eventually.of_forall (fun _ : ℝ => hr)
   have physEq : phys=nu.withDensity (fun x : ℝ×ℝ => ENNReal.ofReal x.1) := by
    exact MeasureTheory.prod_withDensity_left (by fun_prop : Measurable (fun r : ℝ => ENNReal.ofReal r))
   have aePhys : ∀ᵐ x : ℝ×ℝ ∂phys, 0<x.1 := by
    rw [physEq,MeasureTheory.ae_withDensity_iff (by fun_prop : Measurable (fun x : ℝ×ℝ => ENNReal.ofReal x.1))]
    filter_upwards [aeNu] with x hx
    exact fun _ => hx
   have D2 (f : ℝ → ℝ) : iteratedDeriv 2 f=deriv (deriv f) := by
    rw [show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one]
   have LLeq (r z : ℝ) : LL (r,z)=L5 U r z := by
    dsimp only [LL,L5,pr,p,q,qz]
    rw [D2,D2]
    ring
   have same : LL=ᵐ[phys] Oz := by
    filter_upwards [aePhys] with x hx
    exact (LLeq x.1 x.2).trans (link x.1 x.2 hx)
   have rawSame : (fun x : ℝ×ℝ => L5 U x.1 x.2)=ᵐ[phys] Oz := by
    filter_upwards [aePhys] with x hx
    exact link x.1 x.2 hx
   have mOz : MeasureTheory.MemLp Oz 2 phys := (MeasureTheory.memLp_congr_ae same).mp mLL
   have norms : n2 LL=n2 Oz := congrArg ENNReal.toReal (MeasureTheory.eLpNorm_congr_ae same)
   have normEnergy' : n2 Oz^2=n2 AA^2+8*n2 CC^2+2*Tr := by
    rw [← norms]
    exact normEnergy
   have normBudget' : 8*n2 CC^2≤n2 Oz^2 := by
    rw [← norms]
    exact normBudget
   have normBound' : n2 CC≤n2 Oz/Real.sqrt 8 := by
    rw [← norms]
    exact normBound
   exact ⟨rawSame,mOz,mAA,mCC,iTrace,tPos,normEnergy',normBudget',normBound'⟩
  have JZ : (let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun p => (MeasureTheory.eLpNorm p 2 mu).toReal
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
  let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
  let C : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))
  ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →
  let Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
  let CJz : ℝ := Real.sqrt (C0^2*(3*I0)/2+15*I0*Lg)
  let ell : ℝ → ℝ := fun d => (d^4)⁻¹
  let F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff chi d r*A (z/ell d)+sigma*gg chi d r*B z)
  let J : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (F d gamma sigma r) z
  let Jz : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => deriv (J d gamma sigma r) z
  let NZ : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => Jz d gamma sigma x.1 x.2)
  ∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ, sigma^2=1 →
  (∀ r z : ℝ, Jz d gamma sigma r z=gamma*(ff chi d r*d^8*H (d^4*z)-sigma*gg chi d r*C z)) ∧
  MeasureTheory.MemLp (fun x : ℝ×ℝ => Jz d gamma sigma x.1 x.2) 2 mu ∧
  (∫ r : ℝ, (ff chi d r)^2 ∂radial)≤C0^2/(2*d^2) ∧
  (∫ r : ℝ, (gg chi d r)^2 ∂radial)≤Lg ∧
  NZ d gamma sigma^2=gamma^2*((d^12*(3*I0))*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+15*I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧
  NZ d gamma sigma^2≤gamma^2*((C0^2*(3*I0)/2)*d^10+15*I0*Lg) ∧
  NZ d gamma sigma≤|gamma| *CJz
  ) := by
   as_aux_lemma =>
    have GI (b : ℝ) (hb : 0<b) (n : ℕ) :
        MeasureTheory.Integrable (fun z : ℝ => z^n*Real.exp (-b*z^2)) := by
      simpa only [Real.rpow_natCast] using
        (integrable_rpow_mul_exp_neg_mul_sq (b:=b) hb (s:=(n:ℝ))
          (lt_of_lt_of_le (by norm_num : (-1:ℝ)<0) (Nat.cast_nonneg n)))
    have PG (b : ℝ) (hb : 0<b) (n : ℕ) :
        MeasureTheory.MemLp (fun z : ℝ => z^n*Real.exp (-b*z^2)) 2 MeasureTheory.volume := by
      as_aux_lemma =>
        apply (MeasureTheory.memLp_two_iff_integrable_sq (by fun_prop)).2
        have he : (fun z : ℝ => (z^n*Real.exp (-b*z^2))^2)=
            (fun z : ℝ => z^(2*n)*Real.exp (-(2*b)*z^2)) := by
          funext z
          rw [mul_pow]
          congr 1
          · rw [Nat.mul_comm 2 n,pow_mul]
          · rw [pow_two,← Real.exp_add]
            congr 1
            ring
        rw [he]
        exact GI (2*b) (by positivity) (2*n)
    have CM : (let radial : MeasureTheory.Measure ℝ :=
        (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
        ∀ p : ℝ → ℝ, Continuous p → ∀ B : ℝ, (∀ r : ℝ, B≤r → p r=0) →
          MeasureTheory.MemLp p 2 radial) := by
      as_aux_lemma =>
        dsimp only
        intro p cp B hz
        apply (MeasureTheory.memLp_two_iff_integrable_sq cp.aestronglyMeasurable).2
        rw [MeasureTheory.integrable_withDensity_iff_integrable_smul'
          (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
        have hi := (continuous_id.mul (cp.pow 2)).integrableOn_Icc (μ:=MeasureTheory.volume) (a:=0) (b:=B)
        apply (hi.integrable_indicator measurableSet_Icc).restrict.congr
        filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
        by_cases hh : r ∈ Set.Icc 0 B
        · simp [hh,ENNReal.toReal_ofReal hr.le,smul_eq_mul]
        · have hb : B≤r := by by_contra hn;exact hh ⟨hr.le,le_of_lt (lt_of_not_ge hn)⟩
          simp [hh,hz r hb]
    have PL (ν κ : MeasureTheory.Measure ℝ) [MeasureTheory.SigmaFinite ν] [MeasureTheory.SigmaFinite κ]
        (p q : ℝ → ℝ) (hp : MeasureTheory.MemLp p 2 ν) (hq : MeasureTheory.MemLp q 2 κ) :
        MeasureTheory.MemLp (fun x : ℝ×ℝ => p x.1*q x.2) 2 (ν.prod κ) := by
      as_aux_lemma =>
        apply (MeasureTheory.memLp_two_iff_integrable_sq
          ((hp.aestronglyMeasurable.comp_fst).mul hq.aestronglyMeasurable.comp_snd)).2
        simpa only [Pi.mul_apply,mul_pow] using hp.integrable_sq.mul_prod hq.integrable_sq
    have NSQ (μ : MeasureTheory.Measure (ℝ×ℝ)) (p : (ℝ×ℝ) → ℝ)
     (hp : MeasureTheory.MemLp p 2 μ) :
     (MeasureTheory.eLpNorm p 2 μ).toReal^2=(∫ x : ℝ×ℝ,(p x)^2 ∂μ) := by
     rw [← MeasureTheory.Lp.norm_toLp p hp]
     calc
      ‖hp.toLp p‖^2=inner ℝ (hp.toLp p) (hp.toLp p) := (real_inner_self_eq_norm_sq _).symm
      _ = _ := by
       rw [MeasureTheory.L2.inner_def]
       apply MeasureTheory.integral_congr_ae
       filter_upwards [hp.coeFn_toLp] with x hx
       simp [real_inner_self_eq_norm_sq,Real.norm_eq_abs,hx]
    have ORTH (ν : MeasureTheory.Measure ℝ) [MeasureTheory.SigmaFinite ν]
     (p q a b : ℝ → ℝ) (hp : MeasureTheory.MemLp p 2 ν) (hq : MeasureTheory.MemLp q 2 ν)
     (ha : MeasureTheory.MemLp a 2 MeasureTheory.volume) (hb : MeasureTheory.MemLp b 2 MeasureTheory.volume)
     (ho : ∀ z : ℝ,a (-z)*b (-z)= -(a z*b z)) (gamma sigma : ℝ) (hs : sigma^2=1) :
     let μ : MeasureTheory.Measure (ℝ×ℝ) := ν.prod MeasureTheory.volume
     let w : (ℝ×ℝ) → ℝ := fun x => gamma*(p x.1*a x.2+sigma*q x.1*b x.2)
     MeasureTheory.MemLp w 2 μ ∧
     (MeasureTheory.eLpNorm w 2 μ).toReal^2=gamma^2*((∫ r : ℝ,(p r)^2 ∂ν)*(∫ z : ℝ,(a z)^2)+
      (∫ r : ℝ,(q r)^2 ∂ν)*(∫ z : ℝ,(b z)^2)) := by
     as_aux_lemma =>
      let μ : MeasureTheory.Measure (ℝ×ℝ) := ν.prod MeasureTheory.volume
      let u : (ℝ×ℝ) → ℝ := fun x => p x.1*a x.2
      let v : (ℝ×ℝ) → ℝ := fun x => q x.1*b x.2
      let w : (ℝ×ℝ) → ℝ := fun x => gamma*(p x.1*a x.2+sigma*q x.1*b x.2)
      have mu' : MeasureTheory.MemLp u 2 μ := PL ν MeasureTheory.volume p a hp ha
      have mv' : MeasureTheory.MemLp v 2 μ := PL ν MeasureTheory.volume q b hq hb
      have mw : MeasureTheory.MemLp w 2 μ := by
       simpa only [w,u,v,Pi.add_apply,mul_assoc] using! (mu'.add (mv'.const_mul sigma)).const_mul gamma
      refine ⟨mw,?_⟩
      have cross : (∫ x : ℝ×ℝ,u x*v x ∂μ)=0 := by
       let Ne : (ℝ×ℝ) ≃ᵐ (ℝ×ℝ) := (MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.neg ℝ)
       have mp : MeasureTheory.MeasurePreserving Ne μ μ :=
        (MeasureTheory.MeasurePreserving.id ν).prod (MeasureTheory.Measure.measurePreserving_neg MeasureTheory.volume)
       have ne (x : ℝ×ℝ) : Ne x=(x.1,-x.2) := rfl
       have hi := mp.integral_comp' (fun x : ℝ×ℝ => u x*v x)
       have he : (fun x : ℝ×ℝ => u (Ne x)*v (Ne x))=(fun x => -(u x*v x)) := by
        funext x
        simp only [ne,u,v]
        linear_combination (p x.1*q x.1)*(ho x.2)
       rw [he,MeasureTheory.integral_neg] at hi
       linarith
      have uval : (∫ x : ℝ×ℝ,(u x)^2 ∂μ)=(∫ r : ℝ,(p r)^2 ∂ν)*(∫ z : ℝ,(a z)^2) := by
       have he : (fun x : ℝ×ℝ => (u x)^2)=(fun x => (p x.1)^2*(a x.2)^2) := by funext x;dsimp only [u];ring
       rw [he]
       dsimp only [μ]
       rw [MeasureTheory.integral_prod_mul (fun r : ℝ => (p r)^2) (fun z : ℝ => (a z)^2)]
      have vval : (∫ x : ℝ×ℝ,(v x)^2 ∂μ)=(∫ r : ℝ,(q r)^2 ∂ν)*(∫ z : ℝ,(b z)^2) := by
       have he : (fun x : ℝ×ℝ => (v x)^2)=(fun x => (q x.1)^2*(b x.2)^2) := by funext x;dsimp only [v];ring
       rw [he]
       dsimp only [μ]
       rw [MeasureTheory.integral_prod_mul (fun r : ℝ => (q r)^2) (fun z : ℝ => (b z)^2)]
      have he : (fun x : ℝ×ℝ => (w x)^2)=
       (fun x => gamma^2*((u x)^2+(v x)^2)+2*gamma^2*sigma*(u x*v x)) := by
       funext x
       dsimp only [w,u,v]
       linear_combination gamma^2*(q x.1*b x.2)^2*hs
      rw [NSQ μ w mw,he]
      have isum : MeasureTheory.Integrable (fun x : ℝ×ℝ => (u x)^2+(v x)^2) μ := by
       apply (mu'.integrable_sq.add mv'.integrable_sq).congr
       filter_upwards [] with x
       rfl
      have icross : MeasureTheory.Integrable (fun x : ℝ×ℝ => u x*v x) μ := by
       apply (mu'.integrable_mul mv').congr
       filter_upwards [] with x
       rfl
      have sumEq : (∫ x : ℝ×ℝ,(u x)^2+(v x)^2 ∂μ)=(∫ x : ℝ×ℝ,(u x)^2 ∂μ)+(∫ x : ℝ×ℝ,(v x)^2 ∂μ) := by
       simpa only [Pi.add_apply] using! MeasureTheory.integral_add mu'.integrable_sq mv'.integrable_sq
      calc
       _ = (∫ x : ℝ×ℝ,gamma^2*((u x)^2+(v x)^2) ∂μ)+(∫ x : ℝ×ℝ,(2*gamma^2*sigma)*(u x*v x) ∂μ) := by
        simpa only [Pi.add_apply] using! MeasureTheory.integral_add (isum.const_mul (gamma^2)) (icross.const_mul (2*gamma^2*sigma))
       _ = gamma^2*(∫ x : ℝ×ℝ,(u x)^2+(v x)^2 ∂μ)+(2*gamma^2*sigma)*(∫ x : ℝ×ℝ,u x*v x ∂μ) :=
        congrArg₂ (fun α β : ℝ => α+β)
         (MeasureTheory.integral_const_mul (μ:=μ) (gamma^2) (fun x : ℝ×ℝ => (u x)^2+(v x)^2))
         (MeasureTheory.integral_const_mul (μ:=μ) (2*gamma^2*sigma) (fun x : ℝ×ℝ => u x*v x))
       _ = gamma^2*((∫ x : ℝ×ℝ,(u x)^2 ∂μ)+(∫ x : ℝ×ℝ,(v x)^2 ∂μ))+(2*gamma^2*sigma)*0 :=
        congrArg₂ (fun α β : ℝ => gamma^2*α+(2*gamma^2*sigma)*β) sumEq cross
       _ = _ := by rw [uval,vval];ring
    have M0 : (let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
        let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
        let C : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))
        let I0 : ℝ := Real.sqrt (Real.pi/2)
        (MeasureTheory.Integrable (fun z : ℝ => (B z)^2) ∧ (∫ z : ℝ, (B z)^2)=I0) ∧
        (MeasureTheory.Integrable (fun z : ℝ => (H z)^2) ∧ (∫ z : ℝ, (H z)^2)=3*I0) ∧
        (MeasureTheory.Integrable (fun z : ℝ => (C z)^2) ∧ (∫ z : ℝ, (C z)^2)=15*I0) ∧
        0 < I0 ∧ 0 < 3*I0) := by
      as_aux_lemma =>
        have G : (∀ b : ℝ, 0 < b → ∀ n : ℕ,
         MeasureTheory.Integrable (fun z : ℝ => z^n * Real.exp (-b*z^2)) ∧
         2*b * (∫ z : ℝ, z^(n+2) * Real.exp (-b*z^2)) =
         ((n+1 : ℕ) : ℝ) * (∫ z : ℝ, z^n * Real.exp (-b*z^2))) := by
          have hi (b : ℝ) (hb : 0 < b) (n : ℕ) :
              MeasureTheory.Integrable (fun z : ℝ => z^n * Real.exp (-b*z^2)) := by
            simpa only [Real.rpow_natCast] using
              (integrable_rpow_mul_exp_neg_mul_sq (b := b) hb
                (s := (n : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg n)))
          let I (b : ℝ) (n : ℕ) : ℝ := ∫ z : ℝ, z^n * Real.exp (-b*z^2)
          have hr (b : ℝ) (hb : 0 < b) (n : ℕ) :
              2*b * I b (n+2) = ((n+1 : ℕ) : ℝ) * I b n := by
            let f : ℝ → ℝ := fun z => z^(n+1) * Real.exp (-b*z^2)
            let g : ℝ → ℝ := fun z => ((n+1 : ℕ) : ℝ) * (z^n * Real.exp (-b*z^2)) - 2*b * (z^(n+2) * Real.exp (-b*z^2))
            have hd (x : ℝ) : HasDerivAt f (g x) x := by
              have hp := (hasDerivAt_id x).pow (n+1)
              have hq : HasDerivAt (fun z : ℝ => -b*z^2) (-2*b*x) x := by
                convert ((hasDerivAt_id x).pow 2).const_mul (-b) using 1 <;> (try ext z) <;> simp only [Pi.pow_apply, id_eq] <;> ring
              convert hp.mul hq.exp using 1 <;> (try ext z) <;> simp only [f, g, Nat.add_sub_cancel, pow_succ, Pi.mul_apply, Pi.pow_apply, id_eq] <;> ring
            have hg : MeasureTheory.Integrable g := ((hi b hb n).const_mul ((n+1 : ℕ) : ℝ)).sub ((hi b hb (n+2)).const_mul (2*b))
            have hz := MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable hd hg (hi b hb (n+1))
            have he : (∫ z : ℝ, g z) = ((n+1 : ℕ) : ℝ) * I b n - 2*b * I b (n+2) := by
              dsimp [g, I]
              rw [MeasureTheory.integral_sub ((hi b hb n).const_mul _) ((hi b hb (n+2)).const_mul _)]
              rw [MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul]
            linarith
          exact fun b hb n => ⟨hi b hb n,hr b hb n⟩
        let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
        let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
        let C : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))
        let I0 : ℝ := Real.sqrt (Real.pi/2)
        have hi (n : ℕ) : MeasureTheory.Integrable (fun z : ℝ => z^n*Real.exp (-2*z^2)) := (G 2 (by norm_num) n).1
        have r2 := (G 2 (by norm_num) 0).2
        have r4 := (G 2 (by norm_num) 2).2
        have r6 := (G 2 (by norm_num) 4).2
        norm_num at r2 r4 r6
        rw [show (fun z : ℝ => Real.exp (-(2*z^2)))=(fun z => z^0*Real.exp (-2*z^2)) by funext z; simp [neg_mul]] at r2
        simp only [← neg_mul] at r2 r4 r6
        have i0 : (∫ z : ℝ, z^0*Real.exp (-2*z^2))=I0 := by
          simpa only [pow_zero,one_mul,I0] using integral_gaussian (2:ℝ)
        have expSq (z : ℝ) : Real.exp (-(z^2))^2=Real.exp (-2*z^2) := by
          rw [pow_two,← Real.exp_add]
          congr 1 <;> ring
        have heB : (fun z : ℝ => (B z)^2)=(fun z => 4*(z^2*Real.exp (-2*z^2))) := by
          funext z
          dsimp only [B]
          rw [mul_pow,mul_pow,expSq]
          ring
        have heH : (fun z : ℝ => (H z)^2)=(fun z => 4*(z^0*Real.exp (-2*z^2))-16*(z^2*Real.exp (-2*z^2))+16*(z^4*Real.exp (-2*z^2))) := by
          funext z
          dsimp only [H]
          rw [mul_pow,expSq]
          simp only [pow_zero,one_mul]
          ring
        have mB : MeasureTheory.Integrable (fun z : ℝ => (B z)^2) := by rw [heB]; exact (hi 2).const_mul 4
        have mH : MeasureTheory.Integrable (fun z : ℝ => (H z)^2) := by
          rw [heH]
          exact (((hi 0).const_mul 4).sub ((hi 2).const_mul 16)).add ((hi 4).const_mul 16)
        have bval : (∫ z : ℝ, (B z)^2)=I0 := by
          rw [heB,MeasureTheory.integral_const_mul]
          linarith only [r2,i0]
        have hval : (∫ z : ℝ, (H z)^2)=3*I0 := by
          rw [heH]
          have hs := MeasureTheory.integral_add (((hi 0).const_mul 4).sub ((hi 2).const_mul 16)) ((hi 4).const_mul 16)
          simp only [Pi.sub_apply,MeasureTheory.integral_sub ((hi 0).const_mul 4) ((hi 2).const_mul 16),MeasureTheory.integral_const_mul] at hs
          rw [hs]
          linarith only [r2,r4,i0]
        have heC : (fun z : ℝ => (C z)^2)=(fun z => 144*(z^2*Real.exp (-2*z^2))-192*(z^4*Real.exp (-2*z^2))+64*(z^6*Real.exp (-2*z^2))) := by
          funext z
          dsimp only [C]
          rw [mul_pow,expSq]
          ring
        have mC : MeasureTheory.Integrable (fun z : ℝ => (C z)^2) := by
          rw [heC]
          exact (((hi 2).const_mul 144).sub ((hi 4).const_mul 192)).add ((hi 6).const_mul 64)
        have cval : (∫ z : ℝ, (C z)^2)=15*I0 := by
          rw [heC]
          have hs := MeasureTheory.integral_add (((hi 2).const_mul 144).sub ((hi 4).const_mul 192)) ((hi 6).const_mul 64)
          simp only [Pi.sub_apply,MeasureTheory.integral_sub ((hi 2).const_mul 144) ((hi 4).const_mul 192),MeasureTheory.integral_const_mul] at hs
          rw [hs]
          linarith only [r2,r4,r6,i0]
        exact ⟨⟨mB,bval⟩,⟨mH,hval⟩,⟨mC,cval⟩,by change (0:ℝ)<Real.sqrt (Real.pi/2); positivity,by change (0:ℝ)<3*Real.sqrt (Real.pi/2); positivity⟩
    have RAD : (let a : ℝ := 1/4
    let b : ℝ := 1/2
    let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
     ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
     0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
    let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
    let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    ∀ chi C0 C1, Hyp chi C0 C1 → ∀ d : ℝ, 0<d → d≤a →
    let f := ff chi d
    let g := gg chi d
    let Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
    MeasureTheory.MemLp f 2 radial ∧ MeasureTheory.MemLp g 2 radial ∧
    (∫ r : ℝ,(f r)^2 ∂radial)≤C0^2/(2*d^2) ∧
    (∫ r : ℝ,(g r)^2 ∂radial)≤Lg ∧
    (∀ r : ℝ,0≤r → |r^2*f r|≤C0 ∧ |r^2*g r|≤C0)) := by
      as_aux_lemma =>
        let a : ℝ := 1/4
        let b : ℝ := 1/2
        let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
         ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
         0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
        let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
        let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
        let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
        change ∀ chi C0 C1, Hyp chi C0 C1 → _
        have bb_compact_sq  {p : ℝ → ℝ} (hz : ∀ r, b ≤ r → p r=0) :
            (∫ r, (p r)^2 ∂radial) = ∫ r in (0:ℝ)..b, r*(p r)^2 := by
          dsimp only [radial]
          rw [integral_withDensity_eq_integral_toReal_smul
            (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
          have heq : (fun r => (ENNReal.ofReal r).toReal • (p r)^2)
              =ᵐ[MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))] (fun r => r*(p r)^2) := by
            filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
            simp [ENNReal.toReal_ofReal hr.le,smul_eq_mul]
          rw [MeasureTheory.integral_congr_ae heq,intervalIntegral.integral_of_le (by norm_num [b] : (0:ℝ)≤b)]
          apply MeasureTheory.setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_Ioi
          · intro r hr; exact hr.1
          · intro r hr
            have hb : b ≤ r := by by_contra hh; exact hr.2 ⟨hr.1,le_of_lt (lt_of_not_ge hh)⟩
            simp [hz r hb]
        intro chi C0 C1 hc d hd hdmax
        let f := ff chi d
        let g := gg chi d
        let Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
        have C0n : 0≤C0 := hc.2.2.2.1
        have dp (r : ℝ) : 0<r^2+d^2 := by positivity
        have cf : Continuous f := hc.1.continuous.div ((continuous_id.pow 2).add continuous_const) (fun r => (dp r).ne')
        have cl : Continuous (fun r : ℝ => Real.log (r^2+d^2)) :=
         ((continuous_id.pow 2).add continuous_const).log (fun r => (dp r).ne')
        have cg : Continuous g := (hc.1.continuous.mul cl).neg.div_const 2
        have fz (r : ℝ) (hr : b≤r) : f r=0 := by dsimp only [f,ff];rw [hc.2.2.1 r hr,zero_div]
        have gz (r : ℝ) (hr : b≤r) : g r=0 := by dsimp only [g,gg];rw [hc.2.2.1 r hr];ring
        have mf : MeasureTheory.MemLp f 2 radial := CM f cf b fz
        have mg : MeasureTheory.MemLp g 2 radial := CM g cg b gz
        have chiSq (r : ℝ) (hr : 0≤r) : (chi r)^2≤C0^2 := by
         have hh := (sq_le_sq₀ (abs_nonneg (chi r)) C0n).mpr (hc.2.2.2.2.2.1 r hr)
         simpa only [sq_abs] using hh
        have fbound : (∫ r : ℝ, (f r)^2 ∂radial)≤C0^2/(2*d^2) := by
         rw [bb_compact_sq fz]
         let q : ℝ → ℝ := fun r => r^2+d^2
         have cq : Continuous q := (continuous_id.pow 2).add continuous_const
         have hdq (r : ℝ) : HasDerivAt q (2*r) r := by
          convert ((hasDerivAt_id r).pow 2).add_const (d^2) using 1 <;> simp [q] <;> ring
         have ci : Continuous (fun r : ℝ => r/(q r)^2) :=
          continuous_id.div (cq.pow 2) (fun r => pow_ne_zero 2 (dp r).ne')
         have hprim (r : ℝ) : HasDerivAt (fun t : ℝ => -1/(2*q t)) (r/(q r)^2) r := by
          have hh := ((hasDerivAt_const r (-1:ℝ)).div ((hdq r).const_mul 2)
           (by dsimp only [q];positivity : 2*q r≠0))
          convert hh using 1 <;> (try ext t) <;> field_simp <;> ring
         have iv : (∫ r in (0:ℝ)..b,r/(q r)^2)=1/(2*d^2)-1/(2*(b^2+d^2)) := by
          rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => hprim r) (ci.intervalIntegrable 0 b)]
          dsimp only [q]
          norm_num
          field_simp
          <;> ring
         have hi := intervalIntegral.integral_mono_on (μ:=MeasureTheory.volume) (by norm_num [b] : (0:ℝ)≤b)
          ((continuous_id.mul (cf.pow 2)).intervalIntegrable 0 b)
          ((ci.const_mul (C0^2)).intervalIntegrable 0 b)
          (fun r hr => show r*(f r)^2≤C0^2*(r/(q r)^2) from by
           dsimp only [f,ff,q]
           rw [div_pow]
           have hh := mul_le_mul_of_nonneg_left
            (div_le_div_of_nonneg_right (chiSq r hr.1) (sq_nonneg (r^2+d^2))) hr.1
           convert hh using 1 <;> ring)
         have hn : 0≤C0^2*(1/(2*(b^2+d^2))) := by positivity
         calc
          _ ≤ (∫ r in (0:ℝ)..b,C0^2*(r/(q r)^2)) := hi
          _ = C0^2*(∫ r in (0:ℝ)..b,r/(q r)^2) :=
           intervalIntegral.integral_const_mul (a:=(0:ℝ)) (b:=b) (μ:=MeasureTheory.volume) (C0^2) (fun r : ℝ => r/(q r)^2)
          _ = C0^2*(1/(2*d^2)-1/(2*(b^2+d^2))) := congrArg (fun t : ℝ => C0^2*t) iv
          _ = C0^2/(2*d^2)-C0^2*(1/(2*(b^2+d^2))) := by ring
          _ ≤ C0^2/(2*d^2) := sub_le_self _ hn
        let W : ℝ → ℝ := fun t => (Real.log t)^2-2*Real.log t+2
        let P : ℝ → ℝ := fun t => t*W t
        have wm {x y : ℝ} (hx : 0<x) (hxy : x≤y) (hy : y≤1) : W y≤W x := by
         have ly := Real.log_nonpos (le_trans hx.le hxy) hy
         have lx := Real.log_le_log hx hxy
         have lxn : Real.log x≤0 := lx.trans ly
         have sqb := (sq_le_sq₀ (neg_nonneg.mpr ly) (neg_nonneg.mpr lxn)).mpr
          (show -Real.log y≤ -Real.log x by linarith)
         dsimp only [W]
         nlinarith only [sqb,lx]
        have gbound : (∫ r : ℝ, (g r)^2 ∂radial)≤Lg := by
         rw [bb_compact_sq gz]
         let q : ℝ → ℝ := fun r => r^2+d^2
         have cq : Continuous q := (continuous_id.pow 2).add continuous_const
         have hdq (r : ℝ) : HasDerivAt q (2*r) r := by
          convert ((hasDerivAt_id r).pow 2).add_const (d^2) using 1 <;> simp [q] <;> ring
         have cp (r : ℝ) : HasDerivAt (fun t : ℝ => P (q t)) (2*r*(Real.log (q r))^2) r := by
          have hl := (hdq r).log (dp r).ne'
          have hh := (hdq r).mul (((hl.pow 2).sub (hl.const_mul 2)).add_const 2)
          convert hh using 1 <;> dsimp only [P,W,Pi.mul_apply,Pi.sub_apply,Pi.pow_apply] <;> norm_num <;> field_simp [show q r≠0 from (dp r).ne'] <;> ring
         have ci : Continuous (fun r : ℝ => r*(Real.log (q r))^2) :=
          continuous_id.mul ((cq.log (fun r => (dp r).ne')).pow 2)
         have iv : (∫ r in (0:ℝ)..b,r*(Real.log (q r))^2)=(P (b^2+d^2)-P (d^2))/2 := by
          have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt
            (fun r _ => show HasDerivAt (fun t : ℝ => P (q t)/2) (r*(Real.log (q r))^2) r from by
              convert (cp r).div_const 2 using 1 <;> ring) (ci.intervalIntegrable 0 b)
          convert hh using 1 <;> dsimp only [q] <;> norm_num <;> ring
         have hh := intervalIntegral.integral_mono_on (μ:=MeasureTheory.volume) (by norm_num [b] : (0:ℝ)≤b)
          ((continuous_id.mul (cg.pow 2)).intervalIntegrable 0 b)
          ((ci.const_mul (C0^2/4)).intervalIntegrable 0 b)
          (fun r hr => show r*(g r)^2≤(C0^2/4)*(r*(Real.log (q r))^2) from by
           dsimp only [g,gg,q]
           have h1 := mul_le_mul_of_nonneg_right (chiSq r hr.1) (sq_nonneg (Real.log (r^2+d^2)))
           have h2 := mul_le_mul_of_nonneg_left h1 hr.1
           nlinarith only [h2])
         have hp : b^2+d^2≤1 := by
          have hdSq := (sq_le_sq₀ hd.le (show 0≤a by norm_num [a])).mpr hdmax
          norm_num [a,b] at hdSq ⊢
          linarith only [hdSq]
         have hb2 : 0<b^2 := by norm_num [b]
         have hd2 : 0<d^2 := sq_pos_of_pos hd
         have w1 := mul_le_mul_of_nonneg_left (wm hb2 (le_add_of_nonneg_right (sq_nonneg d)) hp) hb2.le
         have w2 := mul_le_mul_of_nonneg_left (wm hd2 (le_add_of_nonneg_left (sq_nonneg b)) hp) hd2.le
         have padd : P (b^2+d^2)≤P (b^2)+P (d^2) := by dsimp only [P];nlinarith only [w1,w2]
         have eq : C0^2/8*P (b^2)=Lg := by
          dsimp only [P,W,Lg]
          rw [Real.log_pow]
          ring
         calc
          _ ≤ (∫ r in (0:ℝ)..b,(C0^2/4)*(r*(Real.log (q r))^2)) := hh
          _ = C0^2/4*(∫ r in (0:ℝ)..b,r*(Real.log (q r))^2) :=
           intervalIntegral.integral_const_mul (a:=(0:ℝ)) (b:=b) (μ:=MeasureTheory.volume) (C0^2/4) (fun r : ℝ => r*(Real.log (q r))^2)
          _ = C0^2/4*((P (b^2+d^2)-P (d^2))/2) := congrArg (fun t : ℝ => C0^2/4*t) iv
          _ = C0^2/8*(P (b^2+d^2)-P (d^2)) := by ring
          _ ≤ C0^2/8*P (b^2) := mul_le_mul_of_nonneg_left (by linarith only [padd]) (by positivity)
          _ = Lg := eq
        have points (r : ℝ) (hr : 0≤r) : |r^2*f r|≤C0 ∧ |r^2*g r|≤C0 := by
         by_cases rb : b≤r
         · simp [fz r rb,gz r rb,C0n]
         have rhi : r≤b := le_of_lt (lt_of_not_ge rb)
         have qr : r^2+d^2≤1 := by
          have rdSq := (sq_le_sq₀ hr (show 0≤b by norm_num [b])).mpr rhi
          have ddSq := (sq_le_sq₀ hd.le (show 0≤a by norm_num [a])).mpr hdmax
          norm_num [a,b] at rdSq ddSq ⊢
          linarith only [rdSq,ddSq]
         have logn := Real.log_nonpos (dp r).le qr
         have li := Real.log_le_sub_one_of_pos (inv_pos.mpr (dp r))
         rw [Real.log_inv] at li
         have hli := mul_le_mul_of_nonneg_left li (dp r).le
         have cancel : (r^2+d^2)*(r^2+d^2)⁻¹=1 := mul_inv_cancel₀ (dp r).ne'
         have qli : (r^2+d^2)*(-Real.log (r^2+d^2))≤1-(r^2+d^2) := by
          calc
           _ ≤ (r^2+d^2)*((r^2+d^2)⁻¹-1) := hli
           _ = _ := by rw [mul_sub,cancel,mul_one]
         have rl : r^2*(-Real.log (r^2+d^2))≤1 := by
          calc
           _ ≤ (r^2+d^2)*(-Real.log (r^2+d^2)) :=
            mul_le_mul_of_nonneg_right (le_add_of_nonneg_right (sq_nonneg d)) (neg_nonneg.mpr logn)
           _ ≤ 1 := qli.trans (sub_le_self _ (dp r).le)
         constructor
         · dsimp only [f,ff]
           rw [abs_mul,abs_of_nonneg (sq_nonneg r),abs_div,abs_of_pos (dp r),← mul_div_assoc]
           apply (div_le_iff₀ (dp r)).mpr
           have ht := mul_le_mul_of_nonneg_left (hc.2.2.2.2.2.1 r hr) (sq_nonneg r)
           calc
            _ ≤ r^2*C0 := ht
            _ ≤ C0*(r^2+d^2) := by nlinarith only [mul_nonneg C0n (sq_nonneg d)]
         · have he : |r^2*g r|=|chi r| *(r^2*(-Real.log (r^2+d^2)))/2 := by
            dsimp only [g,gg]
            rw [abs_mul,abs_of_nonneg (sq_nonneg r),abs_div,abs_neg,abs_mul,abs_of_nonpos logn]
            norm_num
            ring
           rw [he]
           have ht := mul_le_mul (hc.2.2.2.2.2.1 r hr) rl
            (mul_nonneg (sq_nonneg r) (neg_nonneg.mpr logn)) C0n
           calc
            _ ≤ C0/2 := by simpa only [mul_one] using div_le_div_of_nonneg_right ht (by norm_num : (0:ℝ)≤2)
            _ ≤ C0 := by linarith only [C0n]
        exact ⟨mf,mg,fbound,gbound,points⟩
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun p => (MeasureTheory.eLpNorm p 2 mu).toReal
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
    let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
    let C : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))
    change ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → _
    intro chi C0 C1 hc
    let Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
    let CJz : ℝ := Real.sqrt (C0^2*(3*I0)/2+15*I0*Lg)
    let ell : ℝ → ℝ := fun d => (d^4)⁻¹
    let F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff chi d r*A (z/ell d)+sigma*gg chi d r*B z)
    let J : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (F d gamma sigma r) z
    let Jz : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => deriv (J d gamma sigma r) z
    let NZ : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => Jz d gamma sigma x.1 x.2)
    change ∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ, sigma^2=1 → _
    intro d hd hdmax gamma sigma hs
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal
     (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
    let f := ff chi d
    let g := gg chi d
    obtain ⟨mf,mg,rf,rg,points⟩ := RAD chi C0 C1 hc d hd hdmax
    let Al : ℝ → ℝ := fun z => A (z/ell d)
    let Ad : ℝ → ℝ := fun z => d^4*B (d^4*z)
    let Hd : ℝ → ℝ := fun z => d^8*H (d^4*z)
    have hd4 : 0<d^4 := by positivity
    have he (z : ℝ) : z/ell d=d^4*z := by dsimp only [ell];field_simp <;> ring
    have da (z : ℝ) : HasDerivAt Al (Ad z) z := by
     have hq : HasDerivAt (fun t : ℝ => -(d^4*t)^2) (-2*d^8*z) z := by
      convert (((hasDerivAt_id z).const_mul (d^4)).pow 2).neg using 1 <;> (try ext t) <;> simp only [id_eq,Pi.pow_apply,Pi.neg_apply] <;> ring
     have hae : Al=(fun t : ℝ => Real.exp (-(d^4*t)^2)) := by funext t;simp only [Al,A,he]
     rw [hae]
     convert hq.exp using 1 <;> dsimp only [Ad,B] <;> ring
    have db (z : ℝ) : HasDerivAt B (-H z) z := by
     have hp : HasDerivAt (fun t : ℝ => -2*t) (-2) z := by convert (hasDerivAt_id z).const_mul (-2) using 1 <;> simp
     have he' : HasDerivAt (fun t : ℝ => -(t^2)) (-2*z) z := by
      convert ((hasDerivAt_id z).pow 2).neg using 1 <;> (try ext t) <;> dsimp only [id_eq,Pi.pow_apply,Pi.neg_apply] <;> norm_num <;> ring
     convert hp.mul he'.exp using 1 <;> (try ext t) <;> dsimp only [B,H] <;> ring
    have jf (x : ℝ×ℝ) : J d gamma sigma x.1 x.2=gamma*(-f x.1*Ad x.2+sigma*g x.1*H x.2) := by
     have hh := ((da x.2).const_mul (f x.1)).add ((db x.2).const_mul (sigma*g x.1))
     have hx : HasDerivAt (F d gamma sigma x.1)
      (gamma*(f x.1*Ad x.2+sigma*g x.1*(-H x.2))) x.2 := by
      simpa only [F,f,g,Al,Pi.add_apply,mul_assoc] using! hh.const_mul gamma
     dsimp only [J]
     rw [hx.deriv]
     ring
    have dh (z : ℝ) : HasDerivAt H (-C z) z := by
     have hp : HasDerivAt (fun t : ℝ => 2-4*t^2) (-8*z) z := by
      convert (((hasDerivAt_id z).pow 2).const_mul 4).const_sub 2 using 1 <;> (try ext t) <;> simp only [id_eq,Pi.pow_apply] <;> ring
     have he' : HasDerivAt (fun t : ℝ => -(t^2)) (-2*z) z := by
      convert ((hasDerivAt_id z).pow 2).neg using 1 <;> (try ext t) <;> simp only [id_eq,Pi.pow_apply,Pi.neg_apply] <;> norm_num <;> ring
     convert hp.mul he'.exp using 1 <;> (try ext t) <;> dsimp only [H,C] <;> ring
    have dad (z : ℝ) : HasDerivAt Ad (-d^8*H (d^4*z)) z := by
     have hh := ((db (d^4*z)).comp z ((hasDerivAt_id z).const_mul (d^4))).const_mul (d^4)
     convert hh using 1 <;> (try ext t) <;> (try dsimp only [Ad,Function.comp_def]) <;> ring
    have jfun (r : ℝ) : J d gamma sigma r=(fun z => gamma*(-f r*Ad z+sigma*g r*H z)) :=
     funext (fun z => jf (r,z))
    have zformula (r z : ℝ) : Jz d gamma sigma r z=gamma*(f r*d^8*H (d^4*z)-sigma*g r*C z) := by
     have hz : HasDerivAt (J d gamma sigma r)
      (gamma*((-f r)*(-d^8*H (d^4*z))+(sigma*g r)*(-C z))) z := by
      rw [jfun]
      simpa only [Pi.add_apply,mul_assoc] using! (((dad z).const_mul (-f r)).add ((dh z).const_mul (sigma*g r))).const_mul gamma
     dsimp only [Jz]
     rw [hz.deriv]
     ring
    have mH : MeasureTheory.MemLp H 2 MeasureTheory.volume :=
     (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp only [H];fun_prop)).2 M0.2.1.1
    have mC : MeasureTheory.MemLp C 2 MeasureTheory.volume :=
     (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp only [C];fun_prop)).2 M0.2.2.1.1
    have iHd : MeasureTheory.Integrable (fun z : ℝ => (Hd z)^2) := by
     have hh : MeasureTheory.Integrable (fun z : ℝ => (H (d^4*z))^2) := M0.2.1.1.comp_mul_left' hd4.ne'
     convert hh.const_mul (d^16) using 1
     ext z;dsimp only [Hd];ring
    have mHd : MeasureTheory.MemLp Hd 2 MeasureTheory.volume :=
     (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp only [Hd,H];fun_prop)).2 iHd
    have hdval : (∫ z : ℝ,(Hd z)^2)=d^12*(3*I0) := by
     have ex : (fun z : ℝ => (Hd z)^2)=(fun z => d^16*(H (d^4*z))^2) := by funext z;dsimp only [Hd];ring
     rw [ex,MeasureTheory.integral_const_mul,MeasureTheory.Measure.integral_comp_mul_left (fun z : ℝ => (H z)^2) (d^4)]
     simp only [smul_eq_mul,abs_inv,abs_of_pos hd4]
     rw [M0.2.1.2]
     field_simp [hd.ne',hd4.ne'] <;> ring
    have hEven (z : ℝ) : H (-z)=H z := by simp [H]
    have cOdd (z : ℝ) : C (-z)= -C z := by dsimp only [C];simp only [neg_sq,show (-z)^3= -(z^3) by ring];ring
    have oZ := ORTH radial f g Hd (fun z => -C z) mf mg mHd mC.neg
     (fun z => by
      dsimp only [Hd]
      rw [show d^4*(-z)= -(d^4*z) by ring,hEven,cOdd]
      ring) gamma sigma hs
    have zfun : (fun x : ℝ×ℝ => Jz d gamma sigma x.1 x.2)=
     (fun x => gamma*(f x.1*Hd x.2+sigma*g x.1*(-C x.2))) := by
     funext x
     rw [zformula]
     dsimp only [Hd]
     ring
    have memZ : MeasureTheory.MemLp (fun x : ℝ×ℝ => Jz d gamma sigma x.1 x.2) 2 mu := by
     rw [zfun]
     exact oZ.1
    have zsquare : (NZ d gamma sigma)^2=gamma^2*((d^12*(3*I0))*(∫ r : ℝ,(f r)^2 ∂radial)+15*I0*(∫ r : ℝ,(g r)^2 ∂radial)) := by
     change (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => Jz d gamma sigma x.1 x.2) 2 mu).toReal^2=_
     rw [zfun]
     have hh := oZ.2
     simp only [neg_sq] at hh
     calc
      _ = gamma^2*((∫ r : ℝ,(f r)^2 ∂radial)*(∫ z : ℝ,(Hd z)^2)+(∫ r : ℝ,(g r)^2 ∂radial)*(∫ z : ℝ,(C z)^2)) := hh
      _ = gamma^2*((∫ r : ℝ,(f r)^2 ∂radial)*(d^12*(3*I0))+(∫ r : ℝ,(g r)^2 ∂radial)*(15*I0)) :=
       congrArg₂ (fun u v : ℝ => gamma^2*((∫ r : ℝ,(f r)^2 ∂radial)*u+(∫ r : ℝ,(g r)^2 ∂radial)*v)) hdval M0.2.2.1.2
      _ = _ := by ring
    have Ipos : 0<I0 := M0.2.2.2.1
    have Lgn : 0≤Lg := (MeasureTheory.integral_nonneg (fun r => sq_nonneg (g r))).trans rg
    have CJzsq : CJz^2=C0^2*(3*I0)/2+15*I0*Lg := Real.sq_sqrt (by positivity)
    have core : (d^12*(3*I0))*(C0^2/(2*d^2))=(C0^2*(3*I0)/2)*d^10 := by
     field_simp <;> ring
    have refined : (NZ d gamma sigma)^2≤gamma^2*((C0^2*(3*I0)/2)*d^10+15*I0*Lg) := by
     have h1 := add_le_add (mul_le_mul_of_nonneg_left rf (by positivity : 0≤d^12*(3*I0)))
      (mul_le_mul_of_nonneg_left rg (by positivity : 0≤15*I0))
     rw [zsquare]
     have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg gamma)
     simpa only [core] using h2
    have d1 : d≤1 := by norm_num [a] at hdmax;linarith only [hdmax]
    have d10le : d^10≤1 := pow_le_one₀ hd.le d1
    have normbound : NZ d gamma sigma≤|gamma| *CJz := by
     apply (sq_le_sq₀ ENNReal.toReal_nonneg (mul_nonneg (abs_nonneg gamma) (Real.sqrt_nonneg _))).mp
     have h1 := mul_le_of_le_one_right (show 0≤C0^2*(3*I0)/2 by positivity) d10le
     have h2 := mul_le_mul_of_nonneg_left (add_le_add h1 (le_refl (15*I0*Lg))) (sq_nonneg gamma)
     have e : (|gamma| *CJz)^2=gamma^2*CJz^2 := by rw [mul_pow,sq_abs]
     rw [e,CJzsq]
     exact refined.trans h2
    exact ⟨zformula,memZ,rf,rg,zsquare,refined,normbound⟩
  have EM (t : ℝ) (ht : 0≤t) : |Real.exp (-t)|≤1 := by
   calc
    _ = Real.exp (-t) := abs_of_pos (Real.exp_pos _)
    _ ≤ Real.exp 0 := Real.exp_le_exp.mpr (neg_nonpos.mpr ht)
    _ = 1 := Real.exp_zero
  have BM (z : ℝ) : |(-2*z*Real.exp (-(z^2)))|≤1 := by
   have hl : 2*|z|≤z^2+1 := by nlinarith only [sq_nonneg (|z|-1),sq_abs z]
   have hz : 2*|z|≤Real.exp (z^2) := hl.trans (Real.add_one_le_exp (z^2))
   have hb : |(-2*z*Real.exp (-(z^2)))|=2*|z| *Real.exp (-(z^2)) := by
    calc
     _ = |(-2:ℝ)*z| *|Real.exp (-(z^2))| := abs_mul _ _
     _ = (|(-2:ℝ)| *|z|)*Real.exp (-(z^2)) :=
      congrArg₂ (fun α β : ℝ => α*β) (abs_mul (-2:ℝ) z) (abs_of_pos (Real.exp_pos _))
     _ = _ := by norm_num
   calc
    _ = 2*|z| *Real.exp (-(z^2)) := hb
    _ ≤ Real.exp (z^2)*Real.exp (-(z^2)) := mul_le_mul_of_nonneg_right hz (Real.exp_pos _).le
    _ = Real.exp (z^2+(-(z^2))) := (Real.exp_add _ _).symm
    _ = 1 := by norm_num
  have SM (s : ℝ) (hs : s^2=1) : |s|=1 := by
   nlinarith only [hs,sq_abs s,abs_nonneg s]
  have NSQ (mu : MeasureTheory.Measure (ℝ×ℝ)) (f : (ℝ×ℝ) → ℝ)
   (hf : MeasureTheory.MemLp f 2 mu) :
   (MeasureTheory.eLpNorm f 2 mu).toReal^2=(∫ x : ℝ×ℝ,(f x)^2 ∂mu) := by
   rw [← MeasureTheory.Lp.norm_toLp f hf]
   calc
    ‖hf.toLp f‖^2=inner ℝ (hf.toLp f) (hf.toLp f) := (real_inner_self_eq_norm_sq _).symm
    _ = _ := by
     rw [MeasureTheory.L2.inner_def]
     apply MeasureTheory.integral_congr_ae
     filter_upwards [hf.coeFn_toLp] with x hx
     simp [real_inner_self_eq_norm_sq,Real.norm_eq_abs,hx]
  have MULT (mu : MeasureTheory.Measure (ℝ×ℝ)) (g h : (ℝ×ℝ) → ℝ) (M : ℝ)
   (hM : 0≤M) (hg : MeasureTheory.AEStronglyMeasurable g mu)
   (hh : MeasureTheory.MemLp h 2 mu) (hb : ∀ᵐ x ∂mu, |g x|≤M) :
   let v : (ℝ×ℝ) → ℝ := fun x => g x*h x
   MeasureTheory.MemLp v 2 mu ∧
   (MeasureTheory.eLpNorm v 2 mu).toReal≤M*(MeasureTheory.eLpNorm h 2 mu).toReal := by
   let v : (ℝ×ℝ) → ℝ := fun x => g x*h x
   have hm : MeasureTheory.MemLp (fun x => M*h x) 2 mu := hh.const_mul M
   have ha : MeasureTheory.AEStronglyMeasurable v mu := hg.mul hh.aestronglyMeasurable
   have hn : ∀ᵐ x ∂mu, ‖v x‖≤‖M*h x‖ := by
    filter_upwards [hb] with x hx
    simpa only [v,Real.norm_eq_abs,abs_mul,abs_of_nonneg hM] using
     mul_le_mul_of_nonneg_right hx (abs_nonneg (h x))
   have hv : MeasureTheory.MemLp v 2 mu := hm.mono ha hn
   refine ⟨hv,?_⟩
   have hs : ∀ᵐ x ∂mu, (v x)^2≤(M*h x)^2 := by
    filter_upwards [hn] with x hx
    have hh' := (sq_le_sq₀ (norm_nonneg (v x)) (norm_nonneg (M*h x))).mpr hx
    simpa only [Real.norm_eq_abs,sq_abs] using hh'
   have hi : (∫ x : ℝ×ℝ,(v x)^2 ∂mu)≤(∫ x : ℝ×ℝ,(M*h x)^2 ∂mu) :=
    MeasureTheory.integral_mono_ae hv.integrable_sq hm.integrable_sq hs
   have he : (∫ x : ℝ×ℝ,(M*h x)^2 ∂mu)=M^2*(∫ x : ℝ×ℝ,(h x)^2 ∂mu) := by
    simp_rw [mul_pow]
    rw [MeasureTheory.integral_const_mul]
   have sb : (MeasureTheory.eLpNorm v 2 mu).toReal^2≤
     (M*(MeasureTheory.eLpNorm h 2 mu).toReal)^2 := by
    rw [NSQ mu v hv,mul_pow,NSQ mu h hh]
    exact hi.trans_eq he
   exact (sq_le_sq₀ ENNReal.toReal_nonneg (mul_nonneg hM ENNReal.toReal_nonneg)).mp sb
  have HOLDER (mu : MeasureTheory.Measure (ℝ×ℝ)) (f g : (ℝ×ℝ) → ℝ)
   (hf : MeasureTheory.MemLp f 2 mu) (hg : MeasureTheory.MemLp g 2 mu) :
   MeasureTheory.Integrable (fun x => f x*g x) mu ∧
   |∫ x : ℝ×ℝ,f x*g x ∂mu|≤(MeasureTheory.eLpNorm f 2 mu).toReal*(MeasureTheory.eLpNorm g 2 mu).toReal := by
   refine ⟨hf.integrable_mul hg,?_⟩
   have he : (∫ x : ℝ×ℝ,f x*g x ∂mu)=inner ℝ (hf.toLp f) (hg.toLp g) := by
    rw [MeasureTheory.L2.inner_def]
    apply MeasureTheory.integral_congr_ae
    filter_upwards [hf.coeFn_toLp,hg.coeFn_toLp] with x hx hy
    simp [hx,hy,mul_comm]
   rw [he]
   calc
    _ ≤ ‖hf.toLp f‖*‖hg.toLp g‖ := abs_real_inner_le_norm _ _
    _ = _ := by rw [MeasureTheory.Lp.norm_toLp f hf,MeasureTheory.Lp.norm_toLp g hg]
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun p => (MeasureTheory.eLpNorm p 2 mu).toReal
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
  let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
  let C : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))
  let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
  let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
  let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
   iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z
  change ∀ rho : ℝ → ℝ, _
  intro rho hrho heven hinner houter
  let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
  let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
  let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
  let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
  let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
  let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
  let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
  let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
  let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
  let Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2
  let O : ℝ := n2 Oz
  obtain ⟨rawSame,mOz,mAA,mCC,iTrace,tPos,energy,budget,elliptic⟩ := BASE rho hrho heven hinner houter
  change ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → _
  intro chi C0 C1 hc
  let Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
  let CJz : ℝ := Real.sqrt (C0^2*(3*I0)/2+15*I0*Lg)
  let ell : ℝ → ℝ := fun d => (d^4)⁻¹
  let F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff chi d r*A (z/ell d)+sigma*gg chi d r*B z)
  let J : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (F d gamma sigma r) z
  let Jz : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => deriv (J d gamma sigma r) z
  let CT : ℝ := 2*C0*CJz*O/Real.sqrt 8
  change 0≤CT ∧ _
  have C0n : 0≤C0 := hc.2.2.2.1
  refine ⟨by dsimp only [CT,O,n2];positivity,?_⟩
  intro d hd hdmax gamma sigma hs
  let integrand : (ℝ×ℝ) → ℝ := fun x => (x.1*F d gamma sigma x.1 x.2)*Jz d gamma sigma x.1 x.2*p x.1 x.2
  change MeasureTheory.Integrable integrand mu ∧ _
  obtain ⟨jformula,mJz,rf,rg,jsquare,jbudget,jbound⟩ := JZ chi C0 C1 hc d hd hdmax gamma sigma hs
  let f := ff chi d
  let g := gg chi d
  let Al : ℝ → ℝ := fun z => A (z/ell d)
  have dp (r : ℝ) : 0<r^2+d^2 := by nlinarith only [sq_nonneg r,sq_pos_of_pos hd]
  have fz (r : ℝ) (hr : b≤r) : f r=0 := by dsimp only [f,ff];rw [hc.2.2.1 r hr,zero_div]
  have gz (r : ℝ) (hr : b≤r) : g r=0 := by dsimp only [g,gg];rw [hc.2.2.1 r hr];ring
  have points (r : ℝ) (hr : 0≤r) : |r^2*f r|≤C0 ∧ |r^2*g r|≤C0 := by
   by_cases rb : b≤r
   · simp [fz r rb,gz r rb,C0n]
   have rhi : r≤b := le_of_lt (lt_of_not_ge rb)
   have qr : r^2+d^2≤1 := by
    have rdSq := (sq_le_sq₀ hr (show 0≤b by norm_num [b])).mpr rhi
    have ddSq := (sq_le_sq₀ hd.le (show 0≤a by norm_num [a])).mpr hdmax
    norm_num [a,b] at rdSq ddSq ⊢
    linarith only [rdSq,ddSq]
   have logn := Real.log_nonpos (dp r).le qr
   have li := Real.log_le_sub_one_of_pos (inv_pos.mpr (dp r))
   rw [Real.log_inv] at li
   have hli := mul_le_mul_of_nonneg_left li (dp r).le
   have cancel : (r^2+d^2)*(r^2+d^2)⁻¹=1 := mul_inv_cancel₀ (dp r).ne'
   have qli : (r^2+d^2)*(-Real.log (r^2+d^2))≤1-(r^2+d^2) := by
    calc
     _ ≤ (r^2+d^2)*((r^2+d^2)⁻¹-1) := hli
     _ = _ := by rw [mul_sub,cancel,mul_one]
   have rl : r^2*(-Real.log (r^2+d^2))≤1 := by
    calc
     _ ≤ (r^2+d^2)*(-Real.log (r^2+d^2)) :=
      mul_le_mul_of_nonneg_right (le_add_of_nonneg_right (sq_nonneg d)) (neg_nonneg.mpr logn)
     _ ≤ 1 := qli.trans (sub_le_self _ (dp r).le)
   constructor
   · dsimp only [f,ff]
     rw [abs_mul,abs_of_nonneg (sq_nonneg r),abs_div,abs_of_pos (dp r),← mul_div_assoc]
     apply (div_le_iff₀ (dp r)).mpr
     have ht := mul_le_mul_of_nonneg_left (hc.2.2.2.2.2.1 r hr) (sq_nonneg r)
     calc
      _ ≤ r^2*C0 := ht
      _ ≤ C0*(r^2+d^2) := by nlinarith only [mul_nonneg C0n (sq_nonneg d)]
   · have he : |r^2*g r|=|chi r| *(r^2*(-Real.log (r^2+d^2)))/2 := by
      dsimp only [g,gg]
      rw [abs_mul,abs_of_nonneg (sq_nonneg r),abs_div,abs_neg,abs_mul,abs_of_nonpos logn]
      norm_num
      ring
     rw [he]
     have ht := mul_le_mul (hc.2.2.2.2.2.1 r hr) rl
      (mul_nonneg (sq_nonneg r) (neg_nonneg.mpr logn)) C0n
     calc
      _ ≤ C0/2 := by simpa only [mul_one] using div_le_div_of_nonneg_right ht (by norm_num : (0:ℝ)≤2)
      _ ≤ C0 := by linarith only [C0n]
  have sigmaabs : |sigma|=1 := SM sigma hs
  have abound (z : ℝ) : |Al z|≤1 := EM ((z/ell d)^2) (sq_nonneg _)
  have bbound (z : ℝ) : |B z|≤1 := BM z
  have point (r : ℝ) (hr : 0≤r) (z : ℝ) : |r^2*F d gamma sigma r z|≤2*C0*|gamma| := by
   have pr := points r hr
   have h1 := mul_le_mul pr.1 (abound z) (abs_nonneg _) C0n
   have h2 := mul_le_mul (show |sigma| *|r^2*g r|≤C0 by rw [sigmaabs,one_mul];exact pr.2)
    (bbound z) (abs_nonneg _) C0n
   have hA : |r^2*f r*Al z|≤C0 := by
    calc
     _ = |r^2*f r| *|Al z| := abs_mul _ _
     _ ≤ C0*1 := h1
     _ = C0 := mul_one _
   have hB : |sigma*(r^2*g r)*B z|≤C0 := by
    calc
     _ = |sigma*(r^2*g r)| *|B z| := abs_mul _ _
     _ = (|sigma| *|r^2*g r|)*|B z| := congrArg (fun t : ℝ => t*|B z|) (abs_mul _ _)
     _ ≤ C0*1 := h2
     _ = C0 := mul_one _
   have hsum : |r^2*f r*Al z+sigma*(r^2*g r)*B z|≤C0+C0 :=
    (abs_add_le _ _).trans (add_le_add hA hB)
   have heVal : r^2*F d gamma sigma r z=gamma*(r^2*f r*Al z+sigma*(r^2*g r)*B z) := by
    change r^2*(gamma*(f r*Al z+sigma*g r*B z))=gamma*(r^2*f r*Al z+sigma*(r^2*g r)*B z)
    ring
   calc
    _ = |gamma| *|r^2*f r*Al z+sigma*(r^2*g r)*B z| := (congrArg abs heVal).trans (abs_mul _ _)
    _ ≤ |gamma| *(C0+C0) := mul_le_mul_of_nonneg_left hsum (abs_nonneg gamma)
    _ = _ := by ring
  let Gam : (ℝ×ℝ) → ℝ := fun x => x.1^2*F d gamma sigma x.1 x.2
  let CC : (ℝ×ℝ) → ℝ := fun x => p x.1 x.2/x.1
  let JZX : (ℝ×ℝ) → ℝ := fun x => Jz d gamma sigma x.1 x.2
  let v : (ℝ×ℝ) → ℝ := fun x => Gam x*CC x
  let M0 : ℝ := 2*C0*|gamma|
  have M0n : 0≤M0 := by dsimp only [M0];positivity
  have cchi : Continuous (fun x : ℝ×ℝ => chi x.1) := hc.1.continuous.comp continuous_fst
  have cdn : Continuous (fun x : ℝ×ℝ => x.1^2+d^2) := (continuous_fst.pow 2).add continuous_const
  have cf : Continuous (fun x : ℝ×ℝ => f x.1) := cchi.div cdn (fun x => (dp x.1).ne')
  have cg : Continuous (fun x : ℝ×ℝ => g x.1) :=
   ((cchi.mul (cdn.log (fun x => (dp x.1).ne'))).neg).div_const 2
  have cAl : Continuous (fun x : ℝ×ℝ => Al x.2) := by
   dsimp only [Al,A]
   fun_prop
  have cB : Continuous (fun x : ℝ×ℝ => B x.2) := by dsimp only [B];fun_prop
  have cF : Continuous (fun x : ℝ×ℝ => F d gamma sigma x.1 x.2) := by
   change Continuous (fun x : ℝ×ℝ => gamma*(f x.1*Al x.2+sigma*g x.1*B x.2))
   exact ((cf.mul cAl).add ((cg.const_mul sigma).mul cB)).const_mul gamma
  have cGam : Continuous Gam := (continuous_fst.pow 2).mul cF
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let nu : MeasureTheory.Measure (ℝ×ℝ) := m0.prod MeasureTheory.volume
  have aeNu : ∀ᵐ x : ℝ×ℝ ∂nu, 0<x.1 := by
   have ar : ∀ᵐ r : ℝ ∂m0, 0<r := MeasureTheory.ae_restrict_mem measurableSet_Ioi
   apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (μ:=m0) (ν:=MeasureTheory.volume)
    (p:=fun x : ℝ×ℝ => 0<x.1) (isOpen_lt continuous_const continuous_fst).measurableSet).2
   filter_upwards [ar] with r hr
   exact Filter.Eventually.of_forall (fun _ : ℝ => hr)
  have muEq : mu=nu.withDensity (fun x : ℝ×ℝ => ENNReal.ofReal x.1) := by
   exact MeasureTheory.prod_withDensity_left (by fun_prop : Measurable (fun r : ℝ => ENNReal.ofReal r))
  have aeR : ∀ᵐ x : ℝ×ℝ ∂mu, 0<x.1 := by
   rw [muEq,MeasureTheory.ae_withDensity_iff (by fun_prop : Measurable (fun x : ℝ×ℝ => ENNReal.ofReal x.1))]
   filter_upwards [aeNu] with x hx
   exact fun _ => hx
  have gbound : ∀ᵐ x ∂mu, |Gam x|≤M0 := by
   filter_upwards [aeR] with x hx
   exact point x.1 hx.le x.2
  have mv := MULT mu Gam CC M0 M0n cGam.aestronglyMeasurable mCC gbound
  have hh := HOLDER mu JZX v mJz mv.1
  have same : integrand=ᵐ[mu] (fun x => JZX x*v x) := by
   filter_upwards [aeR] with x hx
   dsimp only [integrand,JZX,v,Gam,CC]
   field_simp [hx.ne']
   <;> ring
  have actualInt : MeasureTheory.Integrable integrand mu := hh.1.congr same.symm
  refine ⟨actualInt,?_⟩
  have vbound : n2 v≤M0*(O/Real.sqrt 8) :=
   mv.2.trans (mul_le_mul_of_nonneg_left elliptic M0n)
  have jupper : n2 JZX≤|gamma| *CJz := jbound
  have vnonneg : 0≤n2 v := ENNReal.toReal_nonneg
  have jnonneg : 0≤|gamma| *CJz := mul_nonneg (abs_nonneg gamma) (Real.sqrt_nonneg _)
  calc
   _ = |∫ x : ℝ×ℝ,JZX x*v x ∂mu| := congrArg abs (MeasureTheory.integral_congr_ae same)
   _ ≤ n2 JZX*n2 v := hh.2
   _ ≤ (|gamma| *CJz)*(M0*(O/Real.sqrt 8)) := mul_le_mul jupper vbound vnonneg jnonneg
   _ = |gamma|^2*(2*C0*CJz*O/Real.sqrt 8) := by dsimp only [M0];ring
   _ = gamma^2*CT := by rw [sq_abs]
end BRKWorkspace
