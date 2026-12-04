import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have B3 (a b c w : ℝ) (hw : 0≤w) (ha : |a|≤w) (hb : |b|≤w) (hc : |c|≤w) : |a+b+c|≤3*w := by
   calc
    _ ≤ |a+b|+|c| := abs_add_le (a+b) c
    _ ≤ (|a|+|b|)+|c| := add_le_add (abs_add_le a b) (le_refl |c|)
    _ ≤ (w+w)+w := add_le_add (add_le_add ha hb) hc
    _ = _ := by ring
  have B5 (a b c w : ℝ) (hw : 0≤w) (ha : |a|≤w) (hb : |b|≤w) (hc : |c|≤w) : |a+3*b+c|≤5*w := by
   have hb3 : |3*b|≤3*w := by
    rw [abs_mul,show |(3:ℝ)|=3 by norm_num]
    exact mul_le_mul_of_nonneg_left hb (by norm_num : (0:ℝ)≤3)
   calc
    _ ≤ |a+3*b|+|c| := abs_add_le (a+3*b) c
    _ ≤ (|a|+|3*b|)+|c| := add_le_add (abs_add_le a (3*b)) (le_refl |c|)
    _ ≤ (w+3*w)+w := add_le_add (add_le_add ha hb3) hc
    _ = _ := by ring
  have BD (a b w : ℝ) (ha : |a|≤w) (hb : |b|≤w) : |2*a-2*b|≤4*w := by
   calc
    _ ≤ |2*a|+|2*b| := by simpa only [sub_eq_add_neg,abs_neg] using abs_add_le (2*a) (-(2*b))
    _ = 2*|a|+2*|b| := by simp only [abs_mul,show |(2:ℝ)|=2 by norm_num]
    _ ≤ 2*w+2*w := add_le_add (mul_le_mul_of_nonneg_left ha (by norm_num : (0:ℝ)≤2)) (mul_le_mul_of_nonneg_left hb (by norm_num : (0:ℝ)≤2))
    _ = _ := by ring
  have BA (a b w : ℝ) (ha : |a|≤w) (hb : |b|≤w) : |a+b|≤2*w := by
   calc
    _ ≤ |a|+|b| := abs_add_le _ _
    _ ≤ w+w := add_le_add ha hb
    _ = _ := by ring
  have D3 (a b : ℝ) : 3*a/b=3*(a/b) := by ring
  intro p q
  let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
  let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
  let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
  let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
  change ∀ R : ℝ, ∀ W : ℝ → ℝ, _
  intro R W hR W0 mW cp cq cpr cpz cqr cqz hpR hpZ hqR hqZ hc hp0 cut env
  change ∀ r z : ℝ, pz r z=qr r z at hc
  change ∀ r z : ℝ, R≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0 at cut
  change ∀ r ∈ Set.Icc 0 R, ∀ z : ℝ, |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧ |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z at env
  let A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z
  let L5 : ℝ → ℝ → ℝ := fun r z => pr r z+3*p r z/r+qz r z
  let FL : (ℝ×ℝ) → ℝ := fun x => x.1*(L5 x.1 x.2)^2
  let FA : (ℝ×ℝ) → ℝ := fun x => x.1*(A3 x.1 x.2)^2
  let FC : (ℝ×ℝ) → ℝ := fun x => (p x.1 x.2)^2/x.1
  let mr : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc 0 R)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := mr.prod MeasureTheory.volume
  let Lsq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FL (r,z)
  let Asq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FA (r,z)
  let Csq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FC (r,z)
  let Tr : ℝ := ∫ z : ℝ, (q 0 z)^2
  change MeasureTheory.Integrable FL mu ∧ _
  let KR : ℝ → ℝ → ℝ := fun r z => 2*p r z*pr r z-2*q r z*qr r z
  let KZ : ℝ → ℝ → ℝ := fun r z => pz r z*q r z+p r z*qz r z
  have cKR : Continuous (Function.uncurry KR) := ((cp.const_mul 2).mul cpr).sub ((cq.const_mul 2).mul cqr)
  have cKZ : Continuous (Function.uncurry KZ) := (cpz.mul cq).add (cp.mul cqz)
  have dr (r z : ℝ) : HasDerivAt (fun s : ℝ => (p s z)^2-(q s z)^2) (KR r z) r := by
   convert ((hpR r z).hasDerivAt.pow 2).sub ((hqR r z).hasDerivAt.pow 2) using 1
   <;> (try ext s) <;> (try dsimp only [KR,pr,qr]) <;> norm_num <;> ring
  have dz (r z : ℝ) : HasDerivAt (fun s : ℝ => p r s*q r s) (KZ r z) z := by
   simpa only [KZ,pz,qz] using! (hpZ r z).hasDerivAt.mul (hqZ r z).hasDerivAt
  have point (r z : ℝ) (hr : r≠0) :
   FL (r,z)-FA (r,z)-8*FC (r,z)=2*KR r z+4*KZ r z := by
   dsimp only [FL,FA,FC,L5,A3,KR,KZ]
   rw [hc r z]
   field_simp [hr]
   <;> ring
  have aeR : ∀ᵐ x : ℝ×ℝ ∂mu,x.1∈Set.Ioc (0:ℝ) R := by
   have ar : ∀ᵐ r : ℝ ∂mr,r∈Set.Ioc (0:ℝ) R :=
    MeasureTheory.ae_restrict_mem (μ:=MeasureTheory.volume) (s:=Set.Ioc (0:ℝ) R) measurableSet_Ioc
   have aa : ∀ᵐ r : ℝ ∂mr,∀ᵐ z : ℝ ∂MeasureTheory.volume,r∈Set.Ioc (0:ℝ) R :=
    ar.mono (fun r hr => Filter.Eventually.of_forall (fun z : ℝ => hr))
   exact (MeasureTheory.Measure.ae_prod_iff_ae_ae (μ:=mr) (ν:=MeasureTheory.volume)
    (p:=fun x : ℝ×ℝ => x.1∈Set.Ioc (0:ℝ) R) (measurableSet_Ioc.preimage measurable_fst)).mpr aa
  have DOM (f : (ℝ×ℝ) → ℝ) (mf : Measurable f) (C : ℝ) (hC : 0≤C)
   (hb : ∀ r ∈ Set.Ioc (0:ℝ) R, ∀ z : ℝ, |f (r,z)|≤C*(W z)^2) : MeasureTheory.Integrable f mu := by
   have ir : MeasureTheory.Integrable (fun r : ℝ => C) mr := by
    change MeasureTheory.IntegrableOn (fun r : ℝ => C) (Set.Ioc (0:ℝ) R)
    exact ((continuous_const : Continuous (fun r : ℝ => C)).integrableOn_Icc (a:=(0:ℝ)) (b:=R)).mono_set Set.Ioc_subset_Icc_self
   have ig : MeasureTheory.Integrable (fun x : ℝ×ℝ => C*(W x.2)^2) mu :=
    ir.mul_prod mW.integrable_sq
   apply ig.mono' mf.aestronglyMeasurable
   filter_upwards [aeR] with x hx
   simpa only [Real.norm_eq_abs] using hb x.1 hx x.2
  have AX (f : ℝ → ℝ) (mf : Measurable f) (C : ℝ) (hC : 0≤C)
   (hb : ∀ z : ℝ, |f z|≤C*(W z)^2) : MeasureTheory.Integrable f := by
   apply (mW.integrable_sq.const_mul C).mono' mf.aestronglyMeasurable
   filter_upwards [] with z
   simpa only [Real.norm_eq_abs] using hb z
  have SQB (a b : ℝ) (hb : 0≤b) (hab : |a|≤b) : a^2≤b^2 := by
   simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg a) hb).mpr hab
  have MB (z a b : ℝ) (ha : |a|≤W z) (hb : |b|≤W z) : |a*b|≤(W z)^2 := by
   rw [abs_mul]
   calc
    _ ≤ W z*W z := mul_le_mul ha hb (abs_nonneg b) (W0 z)
    _ = _ := by ring
  have ratio (r : ℝ) (hr : r∈Set.Ioc (0:ℝ) R) (z : ℝ) : |p r z/r|≤W z := by
   have cv : Continuous (fun s : ℝ => pr s z) := cpr.comp (continuous_id.prodMk continuous_const)
   have val : p r z=(∫ s in (0:ℝ)..r, pr s z) := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
     (fun s _ => show HasDerivAt (fun t : ℝ => p t z) (pr s z) s from (hpR s z).hasDerivAt)
     (cv.intervalIntegrable 0 r),hp0]
    ring
   have hi := intervalIntegral.norm_integral_le_of_norm_le_const
    (a:=(0:ℝ)) (b:=r) (C:=W z) (f:=fun s : ℝ => pr s z) (fun s hs => by
     rw [Set.uIoc_of_le hr.1.le] at hs
     simpa only [Real.norm_eq_abs] using (env s ⟨hs.1.le,hs.2.trans hr.2⟩ z).2.2.1)
   have hb : |p r z|≤W z*r := by
    rw [val]
    simpa only [Real.norm_eq_abs,sub_zero,abs_of_pos hr.1] using hi
   rw [abs_div,abs_of_pos hr.1]
   exact (div_le_iff₀ hr.1).mpr hb
  have absA (r : ℝ) (hr : r∈Set.Ioc (0:ℝ) R) (z : ℝ) : |A3 r z|≤5*W z := by
   have hh := env r ⟨hr.1.le,hr.2⟩ z
   have hb := B3 (pr r z) (p r z/r) (qz r z) (W z) (W0 z) hh.2.2.1 (ratio r hr z) hh.2.2.2.2.2
   exact hb.trans (mul_le_mul_of_nonneg_right (by norm_num : (3:ℝ)≤5) (W0 z))
  have absL (r : ℝ) (hr : r∈Set.Ioc (0:ℝ) R) (z : ℝ) : |L5 r z|≤5*W z := by
   have hh := env r ⟨hr.1.le,hr.2⟩ z
   change |pr r z+3*p r z/r+qz r z|≤5*W z
   rw [D3 (p r z) r]
   exact B5 (pr r z) (p r z/r) (qz r z) (W z) (W0 z) hh.2.2.1 (ratio r hr z) hh.2.2.2.2.2
  have ISQ (f : ℝ → ℝ → ℝ) (mf : Measurable (Function.uncurry f))
   (hb : ∀ r ∈ Set.Ioc (0:ℝ) R, ∀ z : ℝ, |f r z|≤5*W z) :
   MeasureTheory.Integrable (fun x : ℝ×ℝ => x.1*(f x.1 x.2)^2) mu := by
   apply DOM _ (measurable_fst.mul (mf.pow_const 2)) (25*R) (by positivity)
   intro r hr z
   have hs := SQB (f r z) (5*W z) (mul_nonneg (by norm_num : (0:ℝ)≤5) (W0 z)) (hb r hr z)
   change |r*(f r z)^2|≤(25*R)*(W z)^2
   rw [abs_of_nonneg (mul_nonneg hr.1.le (sq_nonneg _))]
   calc
    _ ≤ r*(5*W z)^2 := mul_le_mul_of_nonneg_left hs hr.1.le
    _ ≤ R*(5*W z)^2 := mul_le_mul_of_nonneg_right hr.2 (sq_nonneg _)
    _ = _ := by ring
  have ml : Measurable (Function.uncurry L5) :=
   (cpr.measurable.add ((cp.measurable.const_mul 3).div measurable_fst)).add cqz.measurable
  have ma : Measurable (Function.uncurry A3) :=
   (cpr.measurable.add (cp.measurable.div measurable_fst)).add cqz.measurable
  have iFL : MeasureTheory.Integrable FL mu := ISQ L5 ml absL
  have iFA : MeasureTheory.Integrable FA mu := ISQ A3 ma absA
  have iFC : MeasureTheory.Integrable FC mu := by
   apply DOM _ ((cp.measurable.pow_const 2).div measurable_fst) R hR.le
   intro r hr z
   have hs := SQB (p r z/r) (W z) (W0 z) (ratio r hr z)
   have he : (p r z)^2/r=r*(p r z/r)^2 := by field_simp <;> ring
   change |(p r z)^2/r|≤R*(W z)^2
   rw [he,abs_of_nonneg (mul_nonneg hr.1.le (sq_nonneg _))]
   exact (mul_le_mul_of_nonneg_left hs hr.1.le).trans
    (mul_le_mul_of_nonneg_right hr.2 (sq_nonneg _))
  have bKR (r : ℝ) (hr : r∈Set.Icc (0:ℝ) R) (z : ℝ) : |KR r z|≤4*(W z)^2 := by
   have hh := env r hr z
   have a := MB z (p r z) (pr r z) hh.1 hh.2.2.1
   have b := MB z (q r z) (qr r z) hh.2.1 hh.2.2.2.2.1
   simpa only [KR,mul_assoc] using BD (p r z*pr r z) (q r z*qr r z) ((W z)^2) a b
  have bKZ (r : ℝ) (hr : r∈Set.Icc (0:ℝ) R) (z : ℝ) : |KZ r z|≤2*(W z)^2 := by
   have hh := env r hr z
   exact BA (pz r z*q r z) (p r z*qz r z) ((W z)^2)
    (MB z (pz r z) (q r z) hh.2.2.2.1 hh.2.1)
    (MB z (p r z) (qz r z) hh.1 hh.2.2.2.2.2)
  have iKR : MeasureTheory.Integrable (Function.uncurry KR) mu :=
   DOM _ cKR.measurable 4 (by norm_num) (fun r hr z => bKR r ⟨hr.1.le,hr.2⟩ z)
  have iKZ : MeasureTheory.Integrable (Function.uncurry KZ) mu :=
   DOM _ cKZ.measurable 2 (by norm_num) (fun r hr z => bKZ r ⟨hr.1.le,hr.2⟩ z)
  have iTrace : MeasureTheory.Integrable (fun z : ℝ => (q 0 z)^2) := by
   apply AX _ ((cq.comp (continuous_const.prodMk continuous_id)).measurable.pow_const 2) 1 (by norm_num)
   intro z
   change |(q 0 z)^2|≤1*(W z)^2
   have hh := SQB (q 0 z) (W z) (W0 z) (env 0 ⟨le_refl _,hR.le⟩ z).2.1
   simpa only [abs_of_nonneg (sq_nonneg (q 0 z)),one_mul] using hh
  have axialZero (r : ℝ) (hr : r∈Set.Icc (0:ℝ) R) : (∫ z : ℝ, KZ r z)=0 := by
   have ipq : MeasureTheory.Integrable (fun z : ℝ => p r z*q r z) := by
    apply AX _ (((cp.comp (continuous_const.prodMk continuous_id)).mul
      (cq.comp (continuous_const.prodMk continuous_id))).measurable) 1 (by norm_num)
    intro z
    change |p r z*q r z|≤1*(W z)^2
    simpa only [one_mul] using MB z (p r z) (q r z) (env r hr z).1 (env r hr z).2.1
   have ik : MeasureTheory.Integrable (fun z : ℝ => KZ r z) :=
    AX _ (cKZ.comp (continuous_const.prodMk continuous_id)).measurable 2 (by norm_num) (bKZ r hr)
   exact MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable (dz r) ik ipq
  have rEval : (∫ x : ℝ×ℝ, KR x.1 x.2 ∂mu)=Tr := by
   change (∫ x : ℝ×ℝ, Function.uncurry KR x ∂(mr.prod MeasureTheory.volume))=_
   rw [MeasureTheory.integral_prod_symm _ iKR]
   apply MeasureTheory.integral_congr_ae
   filter_upwards [] with z
   change (∫ r in Set.Ioc (0:ℝ) R, KR r z)=(q 0 z)^2
   rw [← intervalIntegral.integral_of_le hR.le]
   rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => dr r z)
    ((cKR.comp (continuous_id.prodMk continuous_const)).intervalIntegrable 0 R)]
   rw [(cut R z (le_refl _)).1,(cut R z (le_refl _)).2.1,hp0]
   ring
  have zEval : (∫ x : ℝ×ℝ, KZ x.1 x.2 ∂mu)=0 := by
   change (∫ x : ℝ×ℝ, Function.uncurry KZ x ∂(mr.prod MeasureTheory.volume))=_
   rw [MeasureTheory.integral_prod _ iKZ]
   change (∫ r in Set.Ioc (0:ℝ) R, ∫ z : ℝ, KZ r z)=0
   calc
    _ = (∫ r in Set.Ioc (0:ℝ) R, (0:ℝ)) := by
     apply MeasureTheory.setIntegral_congr_fun measurableSet_Ioc
     intro r hr
     exact axialZero r ⟨hr.1.le,hr.2⟩
    _ = 0 := by simp
  have cutIntegral (h : ℝ → ℝ) (hz : ∀ r : ℝ, R≤r → h r=0) :
   (∫ r in Set.Ioi (0:ℝ),h r)=(∫ r in Set.Ioc (0:ℝ) R,h r) := by
   apply MeasureTheory.setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_Ioi
   · intro r hr;exact hr.1
   · intro r hr
     have hh : R≤r := by by_contra hn;exact hr.2 ⟨hr.1,le_of_lt (lt_of_not_ge hn)⟩
     exact hz r hh
  have lift (f : (ℝ×ℝ) → ℝ) (fi : MeasureTheory.Integrable f mu)
   (hz : ∀ r z : ℝ, R≤r → f (r,z)=0) :
   (∫ x : ℝ×ℝ,f x ∂mu)=(∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ),f (r,z)) := by
   change (∫ x : ℝ×ℝ,f x ∂(mr.prod MeasureTheory.volume))=_
   rw [MeasureTheory.integral_prod_symm _ fi]
   apply MeasureTheory.integral_congr_ae
   filter_upwards [] with z
   exact (cutIntegral (fun r => f (r,z)) (fun r hr => hz r z hr)).symm
  have cl (r z : ℝ) (hr : R≤r) : L5 r z=0 := by
   dsimp only [L5]
   rw [(cut r z hr).1,(cut r z hr).2.2.1,(cut r z hr).2.2.2.2.2]
   simp
  have ca (r z : ℝ) (hr : R≤r) : A3 r z=0 := by
   dsimp only [A3]
   rw [(cut r z hr).1,(cut r z hr).2.2.1,(cut r z hr).2.2.2.2.2]
   simp
  have vL : (∫ x : ℝ×ℝ,FL x ∂mu)=Lsq :=
   lift FL iFL (fun r z hr => by dsimp only [FL];rw [cl r z hr];simp)
  have vA : (∫ x : ℝ×ℝ,FA x ∂mu)=Asq :=
   lift FA iFA (fun r z hr => by dsimp only [FA];rw [ca r z hr];simp)
  have vC : (∫ x : ℝ×ℝ,FC x ∂mu)=Csq :=
   lift FC iFC (fun r z hr => by dsimp only [FC];rw [(cut r z hr).1];simp)
  have same : (fun x : ℝ×ℝ => FL x-FA x-8*FC x)=ᵐ[mu]
   (fun x => 2*KR x.1 x.2+4*KZ x.1 x.2) := by
   filter_upwards [aeR] with x hx
   exact point x.1 x.2 hx.1.ne'
  have left : (∫ x : ℝ×ℝ,FL x-FA x-8*FC x ∂mu)=
   (∫ x : ℝ×ℝ,FL x ∂mu)-(∫ x : ℝ×ℝ,FA x ∂mu)-8*(∫ x : ℝ×ℝ,FC x ∂mu) := by
   have h1 := MeasureTheory.integral_sub (iFL.sub iFA) (iFC.const_mul 8)
   have h2 := MeasureTheory.integral_sub iFL iFA
   simp only [Pi.sub_apply] at h1 h2
   rw [h1,h2,MeasureTheory.integral_const_mul]
  have right : (∫ x : ℝ×ℝ,2*KR x.1 x.2+4*KZ x.1 x.2 ∂mu)=
   2*(∫ x : ℝ×ℝ,KR x.1 x.2 ∂mu)+4*(∫ x : ℝ×ℝ,KZ x.1 x.2 ∂mu) := by
   calc
    _ = (∫ x : ℝ×ℝ,2*KR x.1 x.2 ∂mu)+(∫ x : ℝ×ℝ,4*KZ x.1 x.2 ∂mu) := by
     simpa only [Function.uncurry] using! MeasureTheory.integral_add (iKR.const_mul 2) (iKZ.const_mul 4)
    _ = _ := by rw [MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul]
  have energy : Lsq=Asq+8*Csq+2*Tr := by
   have hh := MeasureTheory.integral_congr_ae same
   rw [left,right,rEval,zEval,vL,vA,vC] at hh
   simp only [mul_zero,add_zero] at hh
   have h1 := sub_eq_iff_eq_add.mp hh
   have h2 := sub_eq_iff_eq_add.mp h1
   exact h2.trans (by ac_rfl)
  have aPos : 0≤Asq := by
   rw [← vA]
   apply MeasureTheory.integral_nonneg_of_ae
   filter_upwards [aeR] with x hx
   exact mul_nonneg hx.1.le (sq_nonneg _)
  have cPos : 0≤Csq := by
   rw [← vC]
   apply MeasureTheory.integral_nonneg_of_ae
   filter_upwards [aeR] with x hx
   exact div_nonneg (sq_nonneg _) hx.1.le
  have tPos : 0≤Tr := MeasureTheory.integral_nonneg (fun z => sq_nonneg (q 0 z))
  have bound : 8*Csq≤Lsq := by
   rw [energy]
   exact (le_add_of_nonneg_left aPos).trans (le_add_of_nonneg_right (mul_nonneg (by norm_num : (0:ℝ)≤2) tPos))
  refine ⟨iFL,iFA,iFC,iTrace,energy,aPos,cPos,tPos,bound,?_⟩
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let phys : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 phys).toReal
  let LL : (ℝ×ℝ) → ℝ := Function.uncurry L5
  let AA : (ℝ×ℝ) → ℝ := Function.uncurry A3
  let CC : (ℝ×ℝ) → ℝ := fun x => p x.1 x.2/x.1
  change MeasureTheory.MemLp LL 2 phys ∧ _
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let nu : MeasureTheory.Measure (ℝ×ℝ) := m0.prod MeasureTheory.volume
  let flat : MeasureTheory.Measure (ℝ×ℝ) := MeasureTheory.volume.prod MeasureTheory.volume
  have aeNu : ∀ᵐ x : ℝ×ℝ ∂nu, 0<x.1 := by
   have ar : ∀ᵐ r : ℝ ∂m0, 0<r := MeasureTheory.ae_restrict_mem measurableSet_Ioi
   apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (μ:=m0) (ν:=MeasureTheory.volume)
    (p:=fun x : ℝ×ℝ => 0<x.1) (isOpen_lt continuous_const continuous_fst).measurableSet).2
   filter_upwards [ar] with r hr
   exact Filter.Eventually.of_forall (fun _ : ℝ => hr)
  have physEq : phys=nu.withDensity (fun x : ℝ×ℝ => ENNReal.ofReal x.1) := by
   exact MeasureTheory.prod_withDensity_left (by fun_prop : Measurable (fun r : ℝ => ENNReal.ofReal r))
  have fullInt (F : (ℝ×ℝ) → ℝ) (hF : MeasureTheory.Integrable F mu)
   (hz : ∀ r z : ℝ, R≤r → F (r,z)=0) : MeasureTheory.Integrable F nu := by
   let S : Set (ℝ×ℝ) := (Set.Ioc (0:ℝ) R) ×ˢ Set.univ
   have hs : MeasurableSet S := measurableSet_Ioc.prod MeasurableSet.univ
   have hS : MeasureTheory.IntegrableOn F S flat := by
    change MeasureTheory.Integrable F (flat.restrict S)
    dsimp only [flat,S]
    rw [← MeasureTheory.Measure.restrict_prod_eq_prod_univ]
    exact hF
   have hi := hS.integrable_indicator hs
   have hi0 : MeasureTheory.Integrable (S.indicator F) nu := by
    dsimp only [nu,m0]
    rw [MeasureTheory.Measure.restrict_prod_eq_prod_univ]
    exact hi.restrict
   apply hi0.congr
   filter_upwards [aeNu] with x hx
   by_cases hr : x.1≤R
   · exact Set.indicator_of_mem (show x∈S from ⟨⟨hx,hr⟩,Set.mem_univ _⟩) F
   · rw [Set.indicator_of_notMem (show x∉S from fun hh => hr hh.1.2)]
     exact (hz x.1 x.2 (le_of_not_ge hr)).symm
  have NORM (f : (ℝ×ℝ) → ℝ) (mf : Measurable f) (hf : MeasureTheory.MemLp f 2 phys) :
   n2 f^2=(∫ x : ℝ×ℝ, (f x)^2 ∂phys) := by
   change (MeasureTheory.eLpNorm f 2 phys).toReal^2=_
   rw [← MeasureTheory.Lp.norm_toLp f hf]
   calc
    ‖hf.toLp f‖^2=inner ℝ (hf.toLp f) (hf.toLp f) := (real_inner_self_eq_norm_sq _).symm
    _ = _ := by
     rw [MeasureTheory.L2.inner_def]
     apply MeasureTheory.integral_congr_ae
     filter_upwards [hf.coeFn_toLp] with x hx
     simp [real_inner_self_eq_norm_sq,Real.norm_eq_abs,hx]
  have PHYS (f F : (ℝ×ℝ) → ℝ) (mf : Measurable f) (hi : MeasureTheory.Integrable F mu)
   (hz : ∀ r z : ℝ, R≤r → F (r,z)=0)
   (he : ∀ r z : ℝ, 0<r → F (r,z)=r*(f (r,z))^2) :
   MeasureTheory.MemLp f 2 phys ∧ n2 f^2=(∫ z : ℝ,∫ r in Set.Ioi (0:ℝ),F (r,z)) := by
   have ih : MeasureTheory.Integrable F nu := fullInt F hi hz
   have eqw : (fun x : ℝ×ℝ => (ENNReal.ofReal x.1).toReal • (f x)^2)=ᵐ[nu] F := by
    filter_upwards [aeNu] with x hx
    rw [ENNReal.toReal_ofReal hx.le,smul_eq_mul]
    exact (he x.1 x.2 hx).symm
   have isq : MeasureTheory.Integrable (fun x : ℝ×ℝ => (f x)^2) phys := by
    rw [physEq,MeasureTheory.integrable_withDensity_iff_integrable_smul'
     (by fun_prop) (Filter.Eventually.of_forall (fun x : ℝ×ℝ => ENNReal.ofReal_lt_top))]
    exact ih.congr eqw.symm
   have hf : MeasureTheory.MemLp f 2 phys := (MeasureTheory.memLp_two_iff_integrable_sq mf.aestronglyMeasurable).2 isq
   refine ⟨hf,?_⟩
   rw [NORM f mf hf,physEq,integral_withDensity_eq_integral_toReal_smul
    (by fun_prop) (Filter.Eventually.of_forall (fun x : ℝ×ℝ => ENNReal.ofReal_lt_top)),MeasureTheory.integral_congr_ae eqw]
   exact MeasureTheory.integral_prod_symm F ih
  have lc : MeasureTheory.MemLp LL 2 phys ∧ n2 LL^2=Lsq :=
   PHYS LL FL ml iFL (fun r z hr => by dsimp only [FL];rw [cl r z hr];simp) (fun r z _ => rfl)
  have ac : MeasureTheory.MemLp AA 2 phys ∧ n2 AA^2=Asq :=
   PHYS AA FA ma iFA (fun r z hr => by dsimp only [FA];rw [ca r z hr];simp) (fun r z _ => rfl)
  have cc : MeasureTheory.MemLp CC 2 phys ∧ n2 CC^2=Csq :=
   PHYS CC FC (cp.measurable.div measurable_fst) iFC
    (fun r z hr => by dsimp only [FC];rw [(cut r z hr).1];simp)
    (fun r z hr => by dsimp only [FC,CC];field_simp [hr.ne'])
  have normEnergy : n2 LL^2=n2 AA^2+8*n2 CC^2+2*Tr := by
   rw [lc.2,ac.2,cc.2]
   exact energy
  have normBudget : 8*n2 CC^2≤n2 LL^2 := by
   rw [lc.2,cc.2]
   exact bound
  have root8 : (Real.sqrt (8:ℝ))^2=8 := Real.sq_sqrt (by norm_num)
  have sqrt8pos : 0<Real.sqrt (8:ℝ) := Real.sqrt_pos.2 (by norm_num)
  have sqbound : (n2 CC*Real.sqrt (8:ℝ))^2≤n2 LL^2 := by
   nlinarith only [normBudget,root8]
  have mulbound : n2 CC*Real.sqrt (8:ℝ)≤n2 LL :=
   (sq_le_sq₀ (mul_nonneg ENNReal.toReal_nonneg sqrt8pos.le) ENNReal.toReal_nonneg).mp sqbound
  have normBound : n2 CC≤n2 LL/Real.sqrt (8:ℝ) := (le_div_iff₀ sqrt8pos).mpr mulbound
  exact ⟨lc.1,ac.1,cc.1,lc.2,ac.2,cc.2,normEnergy,normBudget,normBound⟩
end BRKWorkspace
