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
    let ee : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => deriv (gg chi d) r+r*ff chi d r
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    let r3f (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r^3 * ff chi d r
    let rf (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * ff chi d r
    let rg (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * gg chi d r
  
    let DFGoal (chi : ℝ → ℝ) (C0 C1 d : ℝ) : Prop :=
      ∃ hp : MeasureTheory.MemLp (deriv (ff chi d)) 2 radial,
        d^4 * (∫ r : ℝ, ((deriv (ff chi d)) r)^2 ∂radial) ≤ 2*C0^2 + (3/16:ℝ)*C1^2
    let EGoal (chi : ℝ → ℝ) (C1 d : ℝ) : Prop :=
      ∃ hp : MeasureTheory.MemLp (ee chi d) 2 radial,
        (∫ r : ℝ, ((ee chi d) r)^2 ∂radial) ≤ (3/8:ℝ)*C1^2
    let R3FGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
      ∃ hp : MeasureTheory.MemLp (r3f chi d) 2 radial,
        (∫ r : ℝ, ((r3f chi d) r)^2 ∂radial) ≤ C0^2/64
    let RFGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
      ∃ hp : MeasureTheory.MemLp (rf chi d) 2 radial,
        d^16 * (∫ r : ℝ, ((rf chi d) r)^2 ∂radial) ≤ C0^2/64
    let RGGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
      ∃ hp : MeasureTheory.MemLp (rg chi d) 2 radial,
        (∫ r : ℝ, ((rg chi d) r)^2 ∂radial) ≤ C0^2/8
  
    change ∀ chi : ℝ → ℝ, _
    have denpos {d : ℝ} (hd : 0 < d) (r : ℝ) : 0 < r^2+d^2 := by positivity
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
  
    have cc_g_deriv {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (r : ℝ) :
        deriv (gg chi d) r = -(deriv chi r*Real.log (r^2+d^2))/2-r*ff chi d r := by
      have hp := denpos hd r
      have hq : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
        convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;>
          simp [pow_two,id_eq,two_mul]
      have hh := (((h.1.differentiable_one r).hasDerivAt.mul (hq.log hp.ne')).neg).div_const 2
      have hh' : HasDerivAt (gg chi d)
          (-(deriv chi r*Real.log (r^2+d^2))/2-r*ff chi d r) r := by
        apply hh.congr_deriv
        dsimp only [ff]
        field_simp
        ring
      exact hh'.deriv
  
    have cc_defect_eq {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (r : ℝ) :
        ee chi d r = -(deriv chi r*Real.log (r^2+d^2))/2 := by
      dsimp only [ee]
      rw [cc_g_deriv h hd]; ring
  
    have cc_deriv_const_closed  {q : ℝ → ℝ} {lo hi c r : ℝ} (hlt : lo < hi)
        (hc : ∀ x ∈ Set.Icc lo hi, q x = c) (hr : r ∈ Set.Icc lo hi) : deriv q r = 0 := by
      have hh := (hasDerivWithinAt_const r (Set.Icc lo hi) c).congr_of_mem hc hr
      exact hh.deriv_eq_zero (uniqueDiffOn_Icc hlt r hr)
  
    have cc_defect_inner {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : r ∈ Set.Icc 0 a) :
        ee chi d r = 0 := by
      rw [cc_defect_eq h hd,cc_deriv_const_closed (by norm_num [a]) h.2.1 hr]
      ring
  
    have cc_defect_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : b ≤ r) :
        ee chi d r = 0 := by
      have hz : deriv chi r = 0 := cc_deriv_const_closed (lo:=b) (hi:=r+1) (c:=0)
        (by linarith) (fun x hx => h.2.2.1 x hx.1) ⟨hr,by linarith⟩
      rw [cc_defect_eq h hd,hz]; ring
  
    have cc_f_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (ff chi d) :=
      h.1.continuous.div ((continuous_id.pow 2).add continuous_const)
        (fun r => (denpos hd r).ne')
  
    have cc_log_cont {d : ℝ} (hd : 0 < d) : Continuous (fun r : ℝ => Real.log (r^2+d^2)) :=
      ((continuous_id.pow 2).add continuous_const).log
        (fun r => (denpos hd r).ne')
  
    have cc_e_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (ee chi d) := by
      have he : ee chi d = fun r => -(deriv chi r*Real.log (r^2+d^2))/2 :=
        funext (cc_defect_eq h hd)
      rw [he]
      exact ((h.1.continuous_deriv_one.mul (cc_log_cont hd)).neg).div_const 2
  
    have cc_dg_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (deriv (gg chi d)) := by
      have he : deriv (gg chi d) = fun r => ee chi d r-r*ff chi d r := by
        funext r; dsimp [ee]; ring
      rw [he]
      exact (cc_e_cont h hd).sub (continuous_id.mul (cc_f_cont h hd))
  
    have cc_log_bound {d : ℝ} (hd : 0 < d) (hdmax : d ≤ a) {r : ℝ} (hr : r ∈ Set.Icc a b) :
        |Real.log (r^2+d^2)| ≤ 4 := by
      have hp := denpos hd r
      have hr0 : 0 ≤ r := by norm_num [a,b] at hr; linarith
      have qlo : (1/16:ℝ) ≤ r^2+d^2 := by
        norm_num [a,b] at hr
        nlinarith [sq_nonneg (r-1/4),sq_nonneg d]
      have qhi : r^2+d^2 ≤ (5/16:ℝ) := by
        have h1 := mul_nonneg (sub_nonneg.mpr hr.2) (show 0 ≤ b+r by norm_num [b]; linarith)
        have h2 := mul_nonneg (sub_nonneg.mpr hdmax) (show 0 ≤ a+d by norm_num [a]; linarith)
        norm_num [a,b] at h1 h2
        nlinarith
      have hlow := Real.log_le_log (by norm_num : (0:ℝ)<1/16) qlo
      have hhigh := Real.log_le_log hp (show r^2+d^2 ≤ 1 by linarith)
      have h16 : Real.log (1/16:ℝ) = -4*Real.log 2 := by
        rw [show (1/16:ℝ)=(2^4)⁻¹ by norm_num,Real.log_inv,Real.log_pow]
        norm_num
      have h2 := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)
      rw [h16] at hlow
      simp only [Real.log_one] at hhigh
      exact abs_le.mpr ⟨by linarith,by linarith⟩
  
    have cc_e_bound {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a)
        {r : ℝ} (hr : r ∈ Set.Icc a b) : |ee chi d r| ≤ 2*C1 := by
      have hr0 : 0 ≤ r := by norm_num [a,b] at hr; linarith
      rw [cc_defect_eq h hd,abs_div,abs_neg,abs_mul]
      norm_num
      have hh := mul_le_mul (h.2.2.2.2.2.2 r hr0) (cc_log_bound hd hdmax hr)
        (abs_nonneg _) h.2.2.2.2.1
      linarith
  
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
  
    have cc_drop_core  {u : ℝ → ℝ} (hu : Continuous u) (hz : ∀ r ∈ Set.Icc 0 a, u r=0) :
        (∫ r in (0:ℝ)..b, u r) = ∫ r in a..b, u r := by
      have hi : (∫ r in (0:ℝ)..a, u r)=0 := by
        calc
          (∫ r in (0:ℝ)..a, u r) = ∫ _ in (0:ℝ)..a, (0:ℝ) := by
            apply intervalIntegral.integral_congr
            intro r hr
            exact hz r (by simpa only [Set.uIcc_of_le (by norm_num [a] : (0:ℝ)≤a)] using hr)
          _ = 0 := by simp
      rw [← intervalIntegral.integral_add_adjacent_intervals (hu.intervalIntegrable 0 a)
        (hu.intervalIntegrable a b),hi,zero_add]
  
    have cc_integral_r_ab : (∫ r in a..b, r) = (3/32:ℝ) := by norm_num [a,b]
  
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
  
    have bb_integral_r  : (∫ r in (0:ℝ)..b, r) = (1/8:ℝ) := by norm_num [b]
  
    have bb_integral_r3  : (∫ r in (0:ℝ)..b, r^3) = (1/64:ℝ) := by norm_num [b]
  
    have bb_compact_bound  {p v : ℝ → ℝ} (hp : Continuous p) (hv : Continuous v)
        (hz : ∀ r, b ≤ r → p r=0) (hle : ∀ r ∈ Set.Icc 0 b, r*(p r)^2 ≤ v r) :
        (∫ r, (p r)^2 ∂radial) ≤ ∫ r in (0:ℝ)..b, v r := by
      rw [bb_compact_sq hz]
      exact intervalIntegral.integral_mono_on (by norm_num [b])
        ((continuous_id.mul (hp.pow 2)).intervalIntegrable 0 b) (hv.intervalIntegrable 0 b) hle
  
    have bb_r3f_point {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : 0 ≤ r) :
        (r3f chi d r)^2 ≤ C0^2*r^2 := by
      have hsq : chi r ^ 2 ≤ C0^2 := by
        simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg (chi r)) h.2.2.2.1).2 (h.2.2.2.2.2.1 r hr)
      have hf := cc_f_bound h hd hr
      have hsf : (r^2*|ff chi d r|)^2 ≤ C0^2 :=
        (sq_le_sq₀ (by positivity) h.2.2.2.1).2 hf
      have hm := mul_le_mul_of_nonneg_left hsf (sq_nonneg r)
      simp only [mul_pow,sq_abs] at hm
      dsimp [r3f]
      convert hm using 1 <;> ring
  
    have bb_scaled_div_sq {d : ℝ} (hd : 0 < d) (r z : ℝ) :
        d^4*(z/(r^2+d^2))^2 ≤ z^2 := by
      have hp := denpos hd r
      have hq : d^4 ≤ (r^2+d^2)^2 := by nlinarith only [sq_nonneg (r^2),mul_nonneg (sq_nonneg r) (sq_nonneg d)]
      rw [div_pow,← mul_div_assoc]
      apply (div_le_iff₀ (sq_pos_of_pos hp)).2
      simpa only [mul_comm] using mul_le_mul_of_nonneg_left hq (sq_nonneg z)
  
    have bb_rf_scaled_point {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : 0 ≤ r) :
        d^4*(rf chi d r)^2 ≤ C0^2*r^2 := by
      have hsq : chi r ^ 2 ≤ C0^2 := by
        simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg (chi r)) h.2.2.2.1).2 (h.2.2.2.2.2.1 r hr)
      have hh := mul_le_mul_of_nonneg_left (bb_scaled_div_sq hd r (chi r)) (sq_nonneg r)
      have hm := mul_le_mul_of_nonneg_left hsq (sq_nonneg r)
      dsimp [rf,ff]
      convert hh.trans hm using 1 <;> ring
  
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
  
    have bb_rg_point {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a)
        {r : ℝ} (hr : r ∈ Set.Icc 0 b) : (rg chi d r)^2 ≤ C0^2 := by
      by_cases hz : r=0
      · simp [rg,hz]; positivity
      have hp : 0 < r := lt_of_le_of_ne hr.1 (Ne.symm hz)
      have hm := mul_le_mul_of_nonneg_left (bb_g_abs_le_inv h hd hdmax hp hr.2) hp.le
      have he : r*(C0/r)=C0 := by field_simp
      rw [he] at hm
      have hs := (sq_le_sq₀ (show 0 ≤ r*|gg chi d r| by positivity) h.2.2.2.1).2 hm
      simpa only [rg,mul_pow,sq_abs] using hs
  
    have bb_r3f_budget {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : R3FGoal chi C0 d := by
      have hc : Continuous (r3f chi d) := (continuous_id.pow 3).mul (cc_f_cont h hd)
      have hz (r : ℝ) (hr : b ≤ r) : r3f chi d r = 0 := by simp [r3f,bb_f_outer h hr]
      have hp := bb_compact_memLp hc hz
      refine ⟨hp, ?_⟩
      have hh := bb_compact_bound (v:=fun r => C0^2*r^3) hc ((continuous_const.mul (continuous_id.pow 3))) hz (fun r hr => by
        have hm := mul_le_mul_of_nonneg_left (bb_r3f_point h hd hr.1) hr.1
        nlinarith only [hm])
      rw [intervalIntegral.integral_const_mul,bb_integral_r3] at hh
      simpa [div_eq_mul_inv] using hh
  
    have bb_rf_budget {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a) : RFGoal chi C0 d := by
      have hc : Continuous (rf chi d) := continuous_id.mul (cc_f_cont h hd)
      have hz (r : ℝ) (hr : b ≤ r) : rf chi d r = 0 := by simp [rf,bb_f_outer h hr]
      have hp := bb_compact_memLp hc hz
      refine ⟨hp, ?_⟩
      rw [bb_compact_sq hz]
      have hh := intervalIntegral.integral_mono_on (μ:=MeasureTheory.volume) (a:=(0:ℝ)) (b:=b)
        (f:=fun r => d^4*(r*(rf chi d r)^2)) (g:=fun r => C0^2*r^3) (by norm_num [b])
        ((continuous_const.mul (continuous_id.mul (hc.pow 2))).intervalIntegrable 0 b)
        ((continuous_const.mul (continuous_id.pow 3)).intervalIntegrable 0 b) (fun r hr => by
          have hm := mul_le_mul_of_nonneg_left (bb_rf_scaled_point h hd hr.1) hr.1
          nlinarith only [hm])
      rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,bb_integral_r3] at hh
      have hd1 : d ≤ 1 := by norm_num [a] at hdmax; linarith
      have h12 : d^12 ≤ 1 := pow_le_one₀ hd.le hd1
      have hm := mul_le_mul_of_nonneg_left hh (show 0 ≤ d^12 by positivity)
      have hc0 := mul_le_mul_of_nonneg_right h12 (show 0 ≤ C0^2*(1/64:ℝ) by positivity)
      convert hm.trans hc0 using 1 <;> ring
  
    have bb_rg_budget {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a) : RGGoal chi C0 d := by
      have hc : Continuous (rg chi d) := continuous_id.mul (bb_g_cont h hd)
      have hz (r : ℝ) (hr : b ≤ r) : rg chi d r = 0 := by simp [rg,bb_g_outer h hr]
      have hp := bb_compact_memLp hc hz
      refine ⟨hp, ?_⟩
      have hh := bb_compact_bound (v:=fun r => C0^2*r) hc (continuous_const.mul continuous_id) hz (fun r hr => by
        have hm := mul_le_mul_of_nonneg_left (bb_rg_point h hd hdmax hr) hr.1
        nlinarith only [hm])
      rw [intervalIntegral.integral_const_mul,bb_integral_r] at hh
      simpa [div_eq_mul_inv] using hh
  
  
    have bb_e_budget {chi : ℝ → ℝ} {C0 C1 d : ℝ} (h : Hyp chi C0 C1)
        (hd : 0 < d) (hdmax : d ≤ a) : EGoal chi C1 d := by
      have hc := cc_e_cont h hd
      have hz (r : ℝ) (hr : b ≤ r) : ee chi d r=0 := cc_defect_outer h hd hr
      have hp := bb_compact_memLp hc hz
      refine ⟨hp,?_⟩
      rw [bb_compact_sq hz]
      rw [cc_drop_core (u := fun r : ℝ => r*(ee chi d r)^2)
        (continuous_id.mul (hc.pow 2)) (fun r hr => by rw [cc_defect_inner h hd hr]; ring)]
      have hi := intervalIntegral.integral_mono_on (μ := MeasureTheory.volume) (a := a) (b := b)
        (f := fun r => r*(ee chi d r)^2) (g := fun r => (4*C1^2)*r) (by norm_num [a,b])
        ((continuous_id.mul (hc.pow 2)).intervalIntegrable a b)
        ((continuous_const.mul continuous_id).intervalIntegrable a b) (fun r hr => by
          have hr0 : 0 ≤ r := by norm_num [a] at hr; linarith
          have hs := (sq_le_sq₀ (abs_nonneg _)
            (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) h.2.2.2.2.1)).2 (cc_e_bound h hd hdmax hr)
          rw [sq_abs] at hs
          nlinarith only [mul_le_mul_of_nonneg_left hs hr0])
      rw [intervalIntegral.integral_const_mul,cc_integral_r_ab] at hi
      nlinarith only [hi]
  
    intro chi C0 C1 h d hd hdmax
    exact ⟨bb_e_budget h hd hdmax,bb_r3f_budget h hd,bb_rf_budget h hd hdmax,bb_rg_budget h hd hdmax⟩
end BRKWorkspace
