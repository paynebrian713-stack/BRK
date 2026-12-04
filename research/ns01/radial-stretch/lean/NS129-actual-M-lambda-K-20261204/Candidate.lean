import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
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
  have ALG (I0 C0 Lg CF CJ CL d gamma nF nJ rfv rgv : ℝ)
   (Ipos : 0<I0) (C0n : 0≤C0) (Lgn : 0≤Lg) (CFn : 0≤CF) (CJn : 0≤CJ) (CLn : 0≤CL)
   (hd : 0<d) (d1 : d≤1) (nf0 : 0≤nF) (nj0 : 0≤nJ)
   (CFsq : CF^2=C0^2*I0/2+I0*Lg) (CJsq : CJ^2=C0^2*I0/2+3*I0*Lg) (CLsq : CL^2=CF*CJ)
   (rf : rfv≤C0^2/(2*d^2)) (rg : rgv≤Lg)
   (fsquare : nF^2=gamma^2*((I0/d^4)*rfv+I0*rgv))
   (jsquare : nJ^2=gamma^2*((d^4*I0)*rfv+3*I0*rgv)) :
   nF≤|gamma| *CF/d^3 ∧ nJ≤|gamma| *CJ ∧ Real.sqrt (nF*nJ)≤|gamma| *CL*Real.sqrt (1/d^3) := by
   as_aux_lemma =>
    have d2le : d^2≤1 := pow_le_one₀ hd.le d1
    have d6le : d^6≤1 := pow_le_one₀ hd.le d1
    have fcore : (I0/d^4)*(C0^2/(2*d^2))=C0^2*I0/(2*d^6) := by field_simp <;> ring
    have jcore : (d^4*I0)*(C0^2/(2*d^2))=C0^2*I0/2*d^2 := by field_simp <;> ring
    have fscalar : (I0/d^4)*rfv+I0*rgv≤CF^2/d^6 := by
     have h1 := add_le_add (mul_le_mul_of_nonneg_left rf (by positivity : 0≤I0/d^4))
      (mul_le_mul_of_nonneg_left rg Ipos.le)
     have h2 : I0*Lg≤(I0*Lg)/d^6 := by
      apply (le_div_iff₀ (pow_pos hd 6)).mpr
      exact mul_le_of_le_one_right (mul_nonneg Ipos.le Lgn) d6le
     calc
      _ ≤ (I0/d^4)*(C0^2/(2*d^2))+I0*Lg := h1
      _ = C0^2*I0/(2*d^6)+I0*Lg := congrArg (fun t : ℝ => t+I0*Lg) fcore
      _ ≤ C0^2*I0/(2*d^6)+(I0*Lg)/d^6 := add_le_add (le_refl _) h2
      _ = CF^2/d^6 := by rw [CFsq];field_simp <;> ring
    have jscalar : (d^4*I0)*rfv+3*I0*rgv≤CJ^2 := by
     have h1 := add_le_add (mul_le_mul_of_nonneg_left rf (by positivity : 0≤d^4*I0))
      (mul_le_mul_of_nonneg_left rg (by positivity : 0≤3*I0))
     have h2 := mul_le_of_le_one_right (show 0≤C0^2*I0/2 by positivity) d2le
     calc
      _ ≤ (d^4*I0)*(C0^2/(2*d^2))+3*I0*Lg := h1
      _ = C0^2*I0/2*d^2+3*I0*Lg := congrArg (fun t : ℝ => t+3*I0*Lg) jcore
      _ ≤ C0^2*I0/2+3*I0*Lg := add_le_add h2 (le_refl _)
      _ = CJ^2 := CJsq.symm
    have fnorm : nF≤|gamma| *CF/d^3 := by
     apply (sq_le_sq₀ nf0 (by positivity)).mp
     have hh := mul_le_mul_of_nonneg_left fscalar (sq_nonneg gamma)
     have rhs : (|gamma| *CF/d^3)^2=gamma^2*(CF^2/d^6) := by
      rw [div_pow,mul_pow,sq_abs]
      field_simp <;> ring
     calc
      _ = gamma^2*((I0/d^4)*rfv+I0*rgv) := fsquare
      _ ≤ gamma^2*(CF^2/d^6) := hh
      _ = _ := rhs.symm
    have jnorm : nJ≤|gamma| *CJ := by
     apply (sq_le_sq₀ nj0 (by positivity)).mp
     have rhs : (|gamma| *CJ)^2=gamma^2*CJ^2 := by rw [mul_pow,sq_abs]
     calc
      _ = gamma^2*((d^4*I0)*rfv+3*I0*rgv) := jsquare
      _ ≤ gamma^2*CJ^2 := mul_le_mul_of_nonneg_left jscalar (sq_nonneg gamma)
      _ = _ := rhs.symm
    have lnorm : (Real.sqrt (nF*nJ))≤|gamma| *CL*Real.sqrt (1/d^3) := by
     apply (sq_le_sq₀ (Real.sqrt_nonneg _) (by positivity)).mp
     have hh := mul_le_mul fnorm jnorm nj0 (by positivity : 0≤|gamma| *CF/d^3)
     have sl : ((Real.sqrt (nF*nJ)))^2=nF*nJ := Real.sq_sqrt (mul_nonneg nf0 nj0)
     have sr : (|gamma| *CL*Real.sqrt (1/d^3))^2=(|gamma| *CF/d^3)*(|gamma| *CJ) := by
      rw [mul_pow,mul_pow,Real.sq_sqrt (by positivity : 0≤1/d^3),CLsq]
      field_simp <;> ring
     calc
      _ = nF*nJ := sl
      _ ≤ (|gamma| *CF/d^3)*(|gamma| *CJ) := hh
      _ = _ := sr.symm
    exact ⟨fnorm,jnorm,lnorm⟩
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
  have TOP (μ : MeasureTheory.Measure (ℝ×ℝ)) (p : (ℝ×ℝ) → ℝ) (C : ℝ) (Cn : 0≤C)
   (hp : MeasureTheory.AEStronglyMeasurable p μ) (hb : ∀ᵐ x ∂μ, ‖p x‖≤C) :
   MeasureTheory.MemLp p ⊤ μ ∧ (MeasureTheory.eLpNorm p ⊤ μ).toReal≤C := by
   have mp : MeasureTheory.MemLp p ⊤ μ := MeasureTheory.memLp_top_of_bound hp C hb
   have eb : MeasureTheory.eLpNorm p ⊤ μ≤ENNReal.ofReal C := by
    rw [MeasureTheory.eLpNorm_exponent_top hp]
    exact MeasureTheory.eLpNormEssSup_le_of_ae_bound hb
   refine ⟨mp,?_⟩
   have hh := ENNReal.toReal_mono ENNReal.ofReal_ne_top eb
   simpa only [ENNReal.toReal_ofReal Cn] using hh
  have RS : (let radial : MeasureTheory.Measure ℝ :=
   (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
   let μ : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
   ∀ᵐ x : ℝ×ℝ ∂μ,0≤x.1) := by
   let radial : MeasureTheory.Measure ℝ :=
    (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
   letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal
    (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
   have base : ∀ᵐ r : ℝ ∂MeasureTheory.volume.restrict (Set.Ioi (0:ℝ)),r∈Set.Ioi (0:ℝ) :=
    MeasureTheory.ae_restrict_mem (μ:=MeasureTheory.volume) (s:=Set.Ioi (0:ℝ)) measurableSet_Ioi
   have hd : Measurable (fun r : ℝ => ENNReal.ofReal r) := by fun_prop
   have hr : ∀ᵐ r : ℝ ∂radial,0≤r :=
    (MeasureTheory.ae_withDensity_iff (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ)))
     (f:=fun r : ℝ => ENNReal.ofReal r) (p:=fun r : ℝ => 0≤r) hd).mpr
      (base.mono (fun r h => fun _ => h.le))
   have pairs : ∀ᵐ r : ℝ ∂radial,∀ᵐ z : ℝ ∂MeasureTheory.volume,0≤r :=
    hr.mono (fun r h => Filter.Eventually.of_forall (fun z : ℝ => h))
   have mset : MeasurableSet {x : ℝ×ℝ | (0:ℝ)≤x.1} :=
    measurableSet_le measurable_const measurable_fst
   exact (MeasureTheory.Measure.ae_prod_iff_ae_ae (μ:=radial) (ν:=MeasureTheory.volume)
    (p:=fun x : ℝ×ℝ => 0≤x.1) mset).mpr pairs
  have M0 : (let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
      let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
      let I0 : ℝ := Real.sqrt (Real.pi/2)
      (MeasureTheory.Integrable (fun z : ℝ => (B z)^2) ∧ (∫ z : ℝ, (B z)^2)=I0) ∧
      (MeasureTheory.Integrable (fun z : ℝ => (H z)^2) ∧ (∫ z : ℝ, (H z)^2)=3*I0) ∧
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
      let I0 : ℝ := Real.sqrt (Real.pi/2)
      have hi (n : ℕ) : MeasureTheory.Integrable (fun z : ℝ => z^n*Real.exp (-2*z^2)) := (G 2 (by norm_num) n).1
      have r2 := (G 2 (by norm_num) 0).2
      have r4 := (G 2 (by norm_num) 2).2
      norm_num at r2 r4
      rw [show (fun z : ℝ => Real.exp (-(2*z^2)))=(fun z => z^0*Real.exp (-2*z^2)) by funext z; simp [neg_mul]] at r2
      simp only [← neg_mul] at r2 r4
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
      exact ⟨⟨mB,bval⟩,⟨mH,hval⟩,by change (0:ℝ)<Real.sqrt (Real.pi/2); positivity,by change (0:ℝ)<3*Real.sqrt (Real.pi/2); positivity⟩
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
  change ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → _
  intro chi C0 C1 hc
  let Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
  let CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)
  let CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)
  let CL : ℝ := Real.sqrt (CF*CJ)
  let ell : ℝ → ℝ := fun d => (d^4)⁻¹
  let F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff chi d r*A (z/ell d)+sigma*gg chi d r*B z)
  let J : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (F d gamma sigma r) z
  let NF : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => F d gamma sigma x.1 x.2)
  let NJ : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => J d gamma sigma x.1 x.2)
  let Lam : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => Real.sqrt (NF d gamma sigma*NJ d gamma sigma)
  let Gam : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma x => x.1^2*F d gamma sigma x.1 x.2
  let M : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => (MeasureTheory.eLpNorm (Gam d gamma sigma) ⊤ mu).toReal
  letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal
   (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
  have C0n : 0≤C0 := hc.2.2.2.1
  have C0one : 1≤C0 := by
   have hh := hc.2.2.2.2.2.1 0 (by norm_num)
   rw [hc.2.1 0 ⟨le_rfl,by norm_num [a]⟩] at hh
   simpa only [abs_one] using hh
  have C0pos : 0<C0 := lt_of_lt_of_le (by norm_num : (0:ℝ)<1) C0one
  have Ipos : 0<I0 := M0.2.2.1
  have Lgn : 0≤Lg := by
   have hl : Real.log b≤0 := Real.log_nonpos (by norm_num [b]) (by norm_num [b])
   dsimp only [Lg]
   apply mul_nonneg (by positivity)
   nlinarith only [hl,sq_nonneg (Real.log b)]
  have CFpos : 0<CF := by dsimp only [CF];positivity
  have CJpos : 0<CJ := by dsimp only [CJ];positivity
  have CLpos : 0<CL := by dsimp only [CL];positivity
  have CFsq : CF^2=C0^2*I0/2+I0*Lg := Real.sq_sqrt (by positivity)
  have CJsq : CJ^2=C0^2*I0/2+3*I0*Lg := Real.sq_sqrt (by positivity)
  have CLsq : CL^2=CF*CJ := Real.sq_sqrt (by positivity)
  have BUD : (∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ, sigma^2=1 →
   MeasureTheory.MemLp (fun x : ℝ×ℝ => F d gamma sigma x.1 x.2) 2 mu ∧
   MeasureTheory.MemLp (fun x : ℝ×ℝ => J d gamma sigma x.1 x.2) 2 mu ∧
   (∫ r : ℝ, (ff chi d r)^2 ∂radial)≤C0^2/(2*d^2) ∧
   (∫ r : ℝ, (gg chi d r)^2 ∂radial)≤Lg ∧
   NF d gamma sigma^2=gamma^2*((I0/d^4)*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧
   NJ d gamma sigma^2=gamma^2*((d^4*I0)*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+3*I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧
   NF d gamma sigma≤|gamma| *CF/d^3 ∧ NJ d gamma sigma≤|gamma| *CJ ∧
   Lam d gamma sigma≤|gamma| *CL*Real.sqrt (1/d^3) ∧
   (∀ r : ℝ, 0≤r → ∀ z : ℝ, |r^2*F d gamma sigma r z|≤2*C0*|gamma|) ∧
   MeasureTheory.MemLp (Gam d gamma sigma) ⊤ mu ∧ M d gamma sigma≤2*C0*|gamma| ∧
   (∀ eps : ℝ, 0<eps → eps≤1 → gamma=eps/(2*C0) → M d gamma sigma≤eps)) := by
    as_aux_lemma =>
      intro d hd hdmax gamma sigma hs
      let f := ff chi d
      let g := gg chi d
      obtain ⟨mf,mg,rf,rg,points⟩ := RAD chi C0 C1 hc d hd hdmax
      have dp (r : ℝ) : 0<r^2+d^2 := by positivity
      have cf : Continuous f := hc.1.continuous.div ((continuous_id.pow 2).add continuous_const) (fun r => (dp r).ne')
      have cg : Continuous g := (hc.1.continuous.mul
       (((continuous_id.pow 2).add continuous_const).log (fun r => (dp r).ne'))).neg.div_const 2
      let Al : ℝ → ℝ := fun z => A (z/ell d)
      let Ad : ℝ → ℝ := fun z => d^4*B (d^4*z)
      let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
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
      have ca : Continuous Al := by dsimp only [Al,A];fun_prop
      have cb : Continuous B := by dsimp only [B];fun_prop
      have ma : MeasureTheory.MemLp A 2 MeasureTheory.volume := by
       simpa only [A,pow_zero,one_mul,neg_one_mul] using PG 1 (by norm_num) 0
      have masq : (∫ z : ℝ,(A z)^2)=I0 := by
       have ex : (fun z : ℝ => (A z)^2)=(fun z => Real.exp (-2*z^2)) := by
        funext z;dsimp only [A];rw [pow_two,← Real.exp_add];congr 1;ring
       rw [ex]
       simpa only [I0,neg_mul] using integral_gaussian (2:ℝ)
      have alfun : Al=(fun z : ℝ => A (d^4*z)) := funext (fun z => congrArg A (he z))
      have mAl : MeasureTheory.MemLp Al 2 MeasureTheory.volume := by
       apply (MeasureTheory.memLp_two_iff_integrable_sq ca.aestronglyMeasurable).2
       rw [alfun]
       exact ma.integrable_sq.comp_mul_left' hd4.ne'
      have alval : (∫ z : ℝ,(Al z)^2)=I0/d^4 := by
       rw [alfun,MeasureTheory.Measure.integral_comp_mul_left (fun z : ℝ => (A z)^2) (d^4)]
       simp only [smul_eq_mul,abs_inv,abs_of_pos hd4]
       rw [masq]
       ring
      have mB : MeasureTheory.MemLp B 2 MeasureTheory.volume :=
       (MeasureTheory.memLp_two_iff_integrable_sq cb.aestronglyMeasurable).2 M0.1.1
      have mH : MeasureTheory.MemLp H 2 MeasureTheory.volume :=
       (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp only [H];fun_prop)).2 M0.2.1.1
      have iad : MeasureTheory.Integrable (fun z : ℝ => (Ad z)^2) := by
       have hh : MeasureTheory.Integrable (fun z : ℝ => (B (d^4*z))^2) := M0.1.1.comp_mul_left' hd4.ne'
       convert hh.const_mul (d^8) using 1
       ext z;dsimp only [Ad];ring
      have mAd : MeasureTheory.MemLp Ad 2 MeasureTheory.volume :=
       (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp only [Ad,B];fun_prop)).2 iad
      have adval : (∫ z : ℝ,(Ad z)^2)=d^4*I0 := by
       have ex : (fun z : ℝ => (Ad z)^2)=(fun z => d^8*(B (d^4*z))^2) := by funext z;dsimp only [Ad];ring
       rw [ex,MeasureTheory.integral_const_mul,MeasureTheory.Measure.integral_comp_mul_left (fun z : ℝ => (B z)^2) (d^4)]
       simp only [smul_eq_mul,abs_inv,abs_of_pos hd4]
       rw [M0.1.2]
       field_simp [hd.ne',hd4.ne'] <;> ring
      have jf (x : ℝ×ℝ) : J d gamma sigma x.1 x.2=gamma*(-f x.1*Ad x.2+sigma*g x.1*H x.2) := by
       have hh := ((da x.2).const_mul (f x.1)).add ((db x.2).const_mul (sigma*g x.1))
       have hx : HasDerivAt (F d gamma sigma x.1)
        (gamma*(f x.1*Ad x.2+sigma*g x.1*(-H x.2))) x.2 := by
        simpa only [F,f,g,Al,Pi.add_apply,mul_assoc] using! hh.const_mul gamma
       dsimp only [J]
       rw [hx.deriv]
       ring
      have oF := ORTH radial f g Al B mf mg mAl mB
       (fun z => by dsimp only [Al,A,B];simp only [neg_div,neg_sq,mul_neg,neg_mul] <;> ring) gamma sigma hs
      have memF : MeasureTheory.MemLp (fun x : ℝ×ℝ => F d gamma sigma x.1 x.2) 2 mu := oF.1
      have fsquare : (NF d gamma sigma)^2=gamma^2*((I0/d^4)*(∫ r : ℝ,(f r)^2 ∂radial)+I0*(∫ r : ℝ,(g r)^2 ∂radial)) := by
       calc
        _ = gamma^2*((∫ r : ℝ,(f r)^2 ∂radial)*(∫ z : ℝ,(Al z)^2)+(∫ r : ℝ,(g r)^2 ∂radial)*(∫ z : ℝ,(B z)^2)) := oF.2
        _ = gamma^2*((∫ r : ℝ,(f r)^2 ∂radial)*(I0/d^4)+(∫ r : ℝ,(g r)^2 ∂radial)*I0) :=
         congrArg₂ (fun u v : ℝ => gamma^2*((∫ r : ℝ,(f r)^2 ∂radial)*u+(∫ r : ℝ,(g r)^2 ∂radial)*v)) alval M0.1.2
        _ = _ := by ring
      have oJ := ORTH radial (fun r => -f r) g Ad H mf.neg mg mAd mH
       (fun z => by dsimp only [Ad,B,H];simp only [neg_sq,mul_neg,neg_mul] <;> ring) gamma sigma hs
      have jfun : (fun x : ℝ×ℝ => J d gamma sigma x.1 x.2)=
       (fun x => gamma*(-f x.1*Ad x.2+sigma*g x.1*H x.2)) := funext jf
      have memJ : MeasureTheory.MemLp (fun x : ℝ×ℝ => J d gamma sigma x.1 x.2) 2 mu := by
       rw [jfun]
       exact oJ.1
      have jsquare : (NJ d gamma sigma)^2=gamma^2*((d^4*I0)*(∫ r : ℝ,(f r)^2 ∂radial)+3*I0*(∫ r : ℝ,(g r)^2 ∂radial)) := by
       change (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => J d gamma sigma x.1 x.2) 2 mu).toReal^2=_
       rw [jfun]
       have hh := oJ.2
       simp only [neg_sq] at hh
       calc
        _ = gamma^2*((∫ r : ℝ,(f r)^2 ∂radial)*(∫ z : ℝ,(Ad z)^2)+(∫ r : ℝ,(g r)^2 ∂radial)*(∫ z : ℝ,(H z)^2)) := hh
        _ = gamma^2*((∫ r : ℝ,(f r)^2 ∂radial)*(d^4*I0)+(∫ r : ℝ,(g r)^2 ∂radial)*(3*I0)) :=
         congrArg₂ (fun u v : ℝ => gamma^2*((∫ r : ℝ,(f r)^2 ∂radial)*u+(∫ r : ℝ,(g r)^2 ∂radial)*v)) adval M0.2.1.2
        _ = _ := by ring
      have d1 : d≤1 := by norm_num [a] at hdmax;linarith only [hdmax]
      have nf0 : 0≤NF d gamma sigma := ENNReal.toReal_nonneg
      have nj0 : 0≤NJ d gamma sigma := ENNReal.toReal_nonneg
      obtain ⟨fnorm,jnorm,lnorm⟩ := ALG I0 C0 Lg CF CJ CL d gamma
       (NF d gamma sigma) (NJ d gamma sigma) (∫ r : ℝ,(f r)^2 ∂radial) (∫ r : ℝ,(g r)^2 ∂radial)
       Ipos C0n Lgn CFpos.le CJpos.le CLpos.le hd d1 nf0 nj0 CFsq CJsq CLsq rf rg fsquare jsquare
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
      have ar : ∀ᵐ x : ℝ×ℝ ∂mu,0≤x.1 := RS
      have cGam : Continuous (Gam d gamma sigma) := by
       change Continuous (fun x : ℝ×ℝ => x.1^2*(gamma*(f x.1*Al x.2+sigma*g x.1*B x.2)))
       have cFst : Continuous (fun x : ℝ×ℝ => x.1) := continuous_fst
       have cSnd : Continuous (fun x : ℝ×ℝ => x.2) := continuous_snd
       have cP : Continuous (fun x : ℝ×ℝ => f x.1*Al x.2) := (cf.comp cFst).mul (ca.comp cSnd)
       have cQ : Continuous (fun x : ℝ×ℝ => sigma*g x.1*B x.2) := ((cg.comp cFst).const_mul sigma).mul (cb.comp cSnd)
       have cMix : Continuous (fun x : ℝ×ℝ => gamma*(f x.1*Al x.2+sigma*g x.1*B x.2)) := by
        simpa only [Pi.add_apply] using! (cP.add cQ).const_mul gamma
       exact (cFst.pow 2).mul cMix
      have ab : ∀ᵐ x : ℝ×ℝ ∂mu,‖Gam d gamma sigma x‖≤2*C0*|gamma| :=
       ar.mono (fun x hx => by simpa only [Gam,Real.norm_eq_abs] using point x.1 hx x.2)
      obtain ⟨mGam,mb⟩ := TOP mu (Gam d gamma sigma) (2*C0*|gamma|) (by positivity)
       (cGam.aestronglyMeasurable (μ:=mu)) ab
      refine ⟨memF,memJ,rf,rg,fsquare,jsquare,fnorm,jnorm,lnorm,point,mGam,mb,?_⟩
      intro eps hp he hgamma
      have geq : 2*C0*|gamma|=eps := by
       rw [hgamma,abs_of_pos (div_pos hp (by positivity : 0<2*C0))]
       field_simp
      exact geq ▸ mb
  refine ⟨BUD,?_⟩
  intro S0 hS0
  let c0 : ℝ := (2*C0)⁻¹
  let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))
  let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))
  have c0p : 0<c0 := by dsimp only [c0];positivity
  have csp : 0≤Cs := le_max_left _ _
  have s01 : 1≤S0 := (le_max_left _ _).trans hS0
  have s0log : Real.log 4≤S0 := (le_max_right _ _).trans hS0
  have kp : 1<K0 := by
   apply Real.one_lt_exp_iff.mpr
   have hh : (3/2:ℝ)*(S0+Cs)≤max ((3/2)*(S0+Cs)) (3*Cs) := le_max_left _ _
   linarith only [hh,s01,csp]
  refine ⟨kp,?_⟩
  intro eps ep e1 K hK sigma hs
  let S : ℝ := (2/3)*Real.log K-Cs
  let d : ℝ := Real.exp (-S)
  let gamma : ℝ := c0*eps
  have kpos : 0<K := lt_of_lt_of_le (lt_trans (by norm_num : (0:ℝ)<1) kp) hK
  have lk := Real.log_le_log (Real.exp_pos (max ((3/2)*(S0+Cs)) (3*Cs))) hK
  rw [Real.log_exp] at lk
  have lk1 := (le_max_left ((3/2:ℝ)*(S0+Cs)) (3*Cs)).trans lk
  have lk2 := (le_max_right ((3/2:ℝ)*(S0+Cs)) (3*Cs)).trans lk
  have sge : S0≤S := by dsimp only [S];linarith only [lk1]
  have slog : (Real.log K)/3≤S := by dsimp only [S];linarith only [lk2]
  have dp : 0<d := Real.exp_pos _
  have da : d≤a := by
   have hh : -S≤ -Real.log 4 := by linarith only [sge,s0log]
   have he := Real.exp_le_exp.mpr hh
   have ex : Real.exp (-Real.log (4:ℝ))=1/4 := by rw [Real.exp_neg,Real.exp_log (by norm_num)];norm_num
   rw [ex] at he
   exact he
  have gp : 0<gamma := mul_pos c0p ep
  obtain ⟨mF,mJ,rf,rg,sf,sj,bF,bJ,bL,pt,mG,bM,cal⟩ := BUD d dp da gamma sigma hs
  have gammaeq : gamma=eps/(2*C0) := by dsimp only [gamma,c0];field_simp <;> ring
  have mb : M d gamma sigma≤eps := cal eps ep e1 gammaeq
  have pow3 (t : ℝ) : (Real.exp t)^3=Real.exp (3*t) := by
   calc
    _ = (Real.exp t*Real.exp t)*Real.exp t := by ring
    _ = Real.exp ((t+t)+t) := by rw [Real.exp_add,Real.exp_add]
    _ = _ := by congr 1;ring
  have prod : d^3*(Real.exp ((3/2)*S))^2=1 := by
   dsimp only [d]
   rw [pow3,pow_two,← Real.exp_add,← Real.exp_add]
   have hx : 3*(-S)+((3/2:ℝ)*S+(3/2)*S)=0 := by ring
   rw [hx,Real.exp_zero]
  have invsq : 1/d^3=(Real.exp ((3/2)*S))^2 := by
   apply (div_eq_iff (pow_ne_zero 3 dp.ne')).mpr
   nlinarith only [prod]
  have sqrtexp : Real.sqrt (1/d^3)=Real.exp ((3/2)*S) := by
   rw [invsq,Real.sqrt_sq_eq_abs,abs_of_pos (Real.exp_pos _)]
  have cgpos : 0<c0*CL := mul_pos c0p CLpos
  have lc : Real.log (c0*CL)≤(3/2)*Cs := by
   have hh : (2/3:ℝ)*Real.log (c0*CL)≤Cs := le_max_right _ _
   linarith only [hh]
  have ec : (c0*CL)/Real.exp ((3/2)*Cs)≤1 := by
   have hh := Real.exp_le_exp.mpr (show Real.log (c0*CL)-(3/2)*Cs≤0 by linarith only [lc])
   rw [Real.exp_sub,Real.exp_log cgpos,Real.exp_zero] at hh
   exact hh
  have se : Real.exp ((3/2)*S)=K/Real.exp ((3/2)*Cs) := by
   have he : (3/2:ℝ)*S=Real.log K-(3/2)*Cs := by dsimp only [S];ring
   rw [he,Real.exp_sub,Real.exp_log kpos]
  have coefficient : (c0*CL)*Real.exp ((3/2)*S)≤K := by
   calc
    _ = (c0*CL)*(K/Real.exp ((3/2)*Cs)) := congrArg (fun t : ℝ => (c0*CL)*t) se
    _ = K*((c0*CL)/Real.exp ((3/2)*Cs)) := by ring
    _ ≤ K*1 := mul_le_mul_of_nonneg_left ec kpos.le
    _ = K := mul_one _
  have lb : Lam d gamma sigma≤eps*K := by
   have hh := mul_le_mul_of_nonneg_left coefficient ep.le
   calc
    _ ≤ |gamma| *CL*Real.sqrt (1/d^3) := bL
    _ = gamma*CL*Real.exp ((3/2)*S) := congrArg₂ (fun α β : ℝ => α*CL*β) (abs_of_pos gp) sqrtexp
    _ = eps*((c0*CL)*Real.exp ((3/2)*S)) := by dsimp only [gamma];ring
    _ ≤ eps*K := hh
  exact ⟨dp,da,sge,slog,mb,lb⟩
  
end BRKWorkspace
