import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let a : ℝ := 1/4
    let b : ℝ := 1/2
    let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
      ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
      0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
    let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
    let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    let Lg (C0 : ℝ) : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
    change ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
     (MeasureTheory.MemLp (ff chi d) 2 radial ∧
     (∫ r : ℝ, (ff chi d r)^2 ∂radial) ≤ C0^2/(2*d^2)) ∧
     (MeasureTheory.MemLp (gg chi d) 2 radial ∧
     (∫ r : ℝ, (gg chi d r)^2 ∂radial) ≤ Lg C0) ∧
     (∀ r : ℝ, 0 ≤ r → r^2*|ff chi d r| ≤ C0 ∧ r^2*|gg chi d r| ≤ C0)
    have denpos {d : ℝ} (hd : 0 < d) (r : ℝ) : 0 < r^2+d^2 := by positivity
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
    have cc_f_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (ff chi d) :=
      h.1.continuous.div ((continuous_id.pow 2).add continuous_const)
        (fun r => (denpos hd r).ne')
  
    have cc_log_cont {d : ℝ} (hd : 0 < d) : Continuous (fun r : ℝ => Real.log (r^2+d^2)) :=
      ((continuous_id.pow 2).add continuous_const).log
        (fun r => (denpos hd r).ne')
  
    have cc_f_bound {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : 0 ≤ r) :
        r^2*|ff chi d r| ≤ C0 := by
      have hp := denpos hd r
      dsimp only [ff]
      rw [abs_div,abs_of_pos hp]
      calc
        r^2*(|chi r|/(r^2+d^2)) = (r^2*|chi r|)/(r^2+d^2) := by ring
        _ ≤ (r^2*C0)/(r^2+d^2) := div_le_div_of_nonneg_right
          (mul_le_mul_of_nonneg_left (h.2.2.2.2.2.1 r hr) (sq_nonneg r)) hp.le
        _ ≤ C0 := (div_le_iff₀ hp).2 (by nlinarith [mul_nonneg h.2.2.2.1 (sq_nonneg d)])
  
    have bb_f_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : ff chi d r = 0 := by simp [ff,h.2.2.1 r hr]
  
    have bb_g_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (gg chi d) :=
      (h.1.continuous.mul (cc_log_cont hd)).neg.div_const 2
  
    have bb_g_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : gg chi d r = 0 := by simp [gg,h.2.2.1 r hr]
  
    have bb_compact_memLp  {p : ℝ → ℝ} (hc : Continuous p) (hz : ∀ r, b ≤ r → p r=0) :
        MeasureTheory.MemLp p 2 radial := by
      apply (MeasureTheory.memLp_two_iff_integrable_sq hc.aestronglyMeasurable).2
      dsimp only [radial]
      rw [MeasureTheory.integrable_withDensity_iff_integrable_smul'
        (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
      have hi := (continuous_id.mul (hc.pow 2)).integrableOn_Icc (μ:=MeasureTheory.volume) (a:=0) (b:=b)
      have hind := hi.integrable_indicator measurableSet_Icc
      apply hind.restrict.congr
      filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
      by_cases hab : r ∈ Set.Icc 0 b
      · simp [hab,ENNReal.toReal_ofReal hr.le,smul_eq_mul]
      · have hr0 : 0 ≤ r := hr.le
        have hb : b ≤ r := by by_contra hh; exact hab ⟨hr0,le_of_lt (lt_of_not_ge hh)⟩
        simp [hab,hz r hb]
  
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
  
    have bb_compact_bound  {p v : ℝ → ℝ} (hp : Continuous p) (hv : Continuous v)
        (hz : ∀ r, b ≤ r → p r=0) (hle : ∀ r ∈ Set.Icc 0 b, r*(p r)^2 ≤ v r) :
        (∫ r, (p r)^2 ∂radial) ≤ ∫ r in (0:ℝ)..b, v r := by
      rw [bb_compact_sq hz]
      exact intervalIntegral.integral_mono_on (by norm_num [b])
        ((continuous_id.mul (hp.pow 2)).intervalIntegrable 0 b) (hv.intervalIntegrable 0 b) hle
  
    have bb_log_weighted {d : ℝ} (hd : 0 < d) (hdmax : d ≤ a) {r : ℝ} (hr : 0 < r) (hb : r ≤ b) :
        r*|Real.log (r^2+d^2)| ≤ 2 := by
      have hp := denpos hd r
      have qhi : r^2+d^2 ≤ 1 := by
        norm_num [a] at hdmax
        norm_num [b] at hb
        nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hb),mul_nonneg hd.le (sub_nonneg.mpr hdmax)]
      have hneg := Real.log_nonpos hp.le qhi
      have hlow := Real.log_le_log (sq_pos_of_pos hr) (le_add_of_nonneg_right (sq_nonneg d))
      rw [Real.log_pow] at hlow
      have hinv := Real.log_le_sub_one_of_pos (inv_pos.mpr hr)
      rw [Real.log_inv] at hinv
      have hm := mul_le_mul_of_nonneg_left hinv hr.le
      have hi : r*r⁻¹ = 1 := mul_inv_cancel₀ hr.ne'
      rw [abs_of_nonpos hneg]
      norm_num at hlow
      nlinarith [mul_le_mul_of_nonneg_left hlow hr.le]
  
    have bb_g_abs_le_inv {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a)
        {r : ℝ} (hr : 0 < r) (hb : r ≤ b) : |gg chi d r| ≤ C0/r := by
      have hl : |Real.log (r^2+d^2)| ≤ 2/r := (le_div_iff₀ hr).2 (by simpa [mul_comm] using bb_log_weighted hd hdmax hr hb)
      calc
        |gg chi d r| = |chi r| * |Real.log (r^2+d^2)|/2 := by simp [gg,abs_div,abs_mul]
        _ ≤ C0*(2/r)/2 := div_le_div_of_nonneg_right
          (mul_le_mul (h.2.2.2.2.2.1 r hr.le) hl (abs_nonneg _) h.2.2.2.1) (by norm_num)
        _ = C0/r := by ring
  
    intro chi C0 C1 h d hd hdmax
    have cf := cc_f_cont h hd
    have cg := bb_g_cont h hd
    have zf (r : ℝ) (hr : b ≤ r) : ff chi d r=0 := bb_f_outer h hr
    have zg (r : ℝ) (hr : b ≤ r) : gg chi d r=0 := bb_g_outer h hr
    have mf := bb_compact_memLp cf zf
    have mg := bb_compact_memLp cg zg
    have chiSq {r : ℝ} (hr : 0 ≤ r) : (chi r)^2 ≤ C0^2 := by
      simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg (chi r)) h.2.2.2.1).2 (h.2.2.2.2.2.1 r hr)
    have hq (r : ℝ) : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
      convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;> simp [pow_two,id_eq,two_mul]
    let kf : ℝ → ℝ := fun r => r/(r^2+d^2)^2
    let pf : ℝ → ℝ := fun r => -(1/2:ℝ)/(r^2+d^2)
    have ckf : Continuous kf := continuous_id.div (((continuous_id.pow 2).add continuous_const).pow 2) (fun r => pow_ne_zero 2 (denpos hd r).ne')
    have dpf (r : ℝ) : HasDerivAt pf (kf r) r := by
      have hh := (hasDerivAt_const r (-(1/2:ℝ))).div (hq r) (denpos hd r).ne'
      convert hh using 1
      dsimp only [pf,kf]
      field_simp [(denpos hd r).ne'] <;> ring
    have kfVal : (∫ r in (0:ℝ)..b, kf r)=(1/2:ℝ)/d^2-(1/2:ℝ)/(b^2+d^2) := by
      have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => dpf r) (ckf.intervalIntegrable 0 b)
      convert hh using 1 <;> simp only [pf,zero_pow,zero_add] <;> ring
    have fBound : (∫ r : ℝ, (ff chi d r)^2 ∂radial) ≤ C0^2/(2*d^2) := by
      have hh := bb_compact_bound (v:=fun r => C0^2*kf r) cf (continuous_const.mul ckf) zf (fun r hr => by
        have hr0 := hr.1
        have hm := mul_le_mul_of_nonneg_right (chiSq hr.1) (show 0 ≤ r/(r^2+d^2)^2 by positivity)
        convert hm using 1 <;> dsimp only [ff,kf] <;> field_simp [(denpos hd r).ne'] <;> ring)
      rw [intervalIntegral.integral_const_mul,kfVal] at hh
      have hp : 0 ≤ (1/2:ℝ)/(b^2+d^2) := by positivity
      have hm := mul_le_mul_of_nonneg_left (show (1/2:ℝ)/d^2-(1/2:ℝ)/(b^2+d^2) ≤ (1/2:ℝ)/d^2 by linarith) (sq_nonneg C0)
      have he : C0^2*((1/2:ℝ)/d^2)=C0^2/(2*d^2) := by ring
      rw [he] at hm
      exact hh.trans hm
    let P : ℝ → ℝ := fun x => x*((Real.log x)^2-2*Real.log x+2)
    let kg : ℝ → ℝ := fun r => r*(Real.log (r^2+d^2))^2/4
    let pg : ℝ → ℝ := fun r => P (r^2+d^2)/8
    have ckg : Continuous kg := ((continuous_id.mul ((cc_log_cont hd).pow 2))).div_const 4
    have dpg (r : ℝ) : HasDerivAt pg (kg r) r := by
      have hl := (hq r).log (denpos hd r).ne'
      have hh := ((hq r).mul (((hl.pow 2).sub (hl.const_mul 2)).add_const 2)).div_const 8
      convert hh using 1
      dsimp only [P,pg,kg]
      norm_num only [Pi.mul_apply,Pi.sub_apply,Pi.pow_apply]
      field_simp [(denpos hd r).ne'] <;> ring
    have kgVal : (∫ r in (0:ℝ)..b, kg r)=(P (b^2+d^2)-P (d^2))/8 := by
      have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => dpg r) (ckg.intervalIntegrable 0 b)
      convert hh using 1 <;> simp only [pg,zero_pow,zero_add] <;> ring
    have logPolyMono {u v : ℝ} (huv : u ≤ v) (hv : v ≤ 0) : v^2-2*v+2 ≤ u^2-2*u+2 := by
      have hh := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr huv) (show v+u-2 ≤ 0 by linarith)
      nlinarith only [hh]
    have bpos : 0 < b := by norm_num [b]
    have qhi : b^2+d^2 ≤ 1 := by
      norm_num [a] at hdmax
      norm_num [b]
      nlinarith [mul_nonneg hd.le (sub_nonneg.mpr hdmax)]
    have hlogq : Real.log (b^2+d^2) ≤ 0 := Real.log_nonpos (denpos hd b).le qhi
    have hx := logPolyMono (Real.log_le_log (sq_pos_of_pos bpos) (le_add_of_nonneg_right (sq_nonneg d))) hlogq
    have hy := logPolyMono (Real.log_le_log (sq_pos_of_pos hd) (le_add_of_nonneg_left (sq_nonneg b))) hlogq
    have hsub : P (b^2+d^2)-P (d^2) ≤ P (b^2) := by
      have h1 := mul_le_mul_of_nonneg_left hx (sq_nonneg b)
      have h2 := mul_le_mul_of_nonneg_left hy (sq_nonneg d)
      dsimp only [P]
      nlinarith only [h1,h2]
    have kgBound : (∫ r in (0:ℝ)..b, kg r) ≤ (b^2/2)*((Real.log b)^2-Real.log b+1/2) := by
      rw [kgVal]
      have hh := div_le_div_of_nonneg_right hsub (by norm_num : (0:ℝ)≤8)
      have he : P (b^2)/8=(b^2/2)*((Real.log b)^2-Real.log b+1/2) := by
        dsimp only [P]
        rw [Real.log_pow]
        norm_num
        ring
      rw [he] at hh
      exact hh
    have gBound : (∫ r : ℝ, (gg chi d r)^2 ∂radial) ≤ Lg C0 := by
      have hh := bb_compact_bound (v:=fun r => C0^2*kg r) cg (continuous_const.mul ckg) zg (fun r hr => by
        have hr0 := hr.1
        have hm := mul_le_mul_of_nonneg_right (chiSq hr.1) (show 0 ≤ r*(Real.log (r^2+d^2))^2/4 by positivity)
        convert hm using 1 <;> dsimp only [gg,kg] <;> ring)
      rw [intervalIntegral.integral_const_mul] at hh
      have hm := mul_le_mul_of_nonneg_left kgBound (sq_nonneg C0)
      have he : C0^2*((b^2/2)*((Real.log b)^2-Real.log b+1/2))=Lg C0 := by dsimp only [Lg]; ring
      rw [he] at hm
      exact hh.trans hm
    refine ⟨⟨mf,fBound⟩,⟨mg,gBound⟩,?_⟩
    intro r hr
    refine ⟨cc_f_bound h hd hr,?_⟩
    by_cases hz : r=0
    · simpa [hz] using h.2.2.2.1
    by_cases hb : b ≤ r
    · rw [zg r hb,abs_zero,mul_zero]
      exact h.2.2.2.1
    have hp : 0 < r := lt_of_le_of_ne hr (Ne.symm hz)
    have hbr : r ≤ b := le_of_lt (lt_of_not_ge hb)
    have hg := bb_g_abs_le_inv h hd hdmax hp hbr
    have hm := mul_le_mul_of_nonneg_left hg (sq_nonneg r)
    have he : r^2*(C0/r)=C0*r := by field_simp
    rw [he] at hm
    have hr1 : r ≤ 1 := by norm_num [b] at hbr; linarith
    exact hm.trans (by nlinarith only [mul_le_mul_of_nonneg_left hr1 h.2.2.2.1])
end BRKWorkspace
