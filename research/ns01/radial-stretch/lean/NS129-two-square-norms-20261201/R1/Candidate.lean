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
    let rf (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r*ff chi d r
    let r2f (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r^2*ff chi d r
    change ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
     (MeasureTheory.MemLp (rf chi d) 2 radial ∧
     d^4*(∫ r : ℝ, (rf chi d r)^2 ∂radial) ≤ C0^2/64 ∧
     d^8*(∫ r : ℝ, (rf chi d r)^2 ∂radial) ≤ C0^2/64) ∧
     (MeasureTheory.MemLp (r2f chi d) 2 radial ∧
     (∫ r : ℝ, (r2f chi d r)^2 ∂radial) ≤ C0^2/8)
    have denpos {d : ℝ} (hd : 0 < d) (r : ℝ) : 0 < r^2+d^2 := by positivity
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
    have cc_f_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (ff chi d) :=
      h.1.continuous.div ((continuous_id.pow 2).add continuous_const)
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
  
    intro chi C0 C1 h d hd hdmax
    have hc : Continuous (rf chi d) := continuous_id.mul (cc_f_cont h hd)
    have hz (r : ℝ) (hr : b ≤ r) : rf chi d r = 0 := by simp [rf,bb_f_outer h hr]
    have hp := bb_compact_memLp hc hz
    have h4 : d^4*(∫ r : ℝ, (rf chi d r)^2 ∂radial) ≤ C0^2/64 := by
      rw [bb_compact_sq hz]
      have hh := intervalIntegral.integral_mono_on (μ:=MeasureTheory.volume) (a:=(0:ℝ)) (b:=b)
        (f:=fun r => d^4*(r*(rf chi d r)^2)) (g:=fun r => C0^2*r^3) (by norm_num [b])
        ((continuous_const.mul (continuous_id.mul (hc.pow 2))).intervalIntegrable 0 b)
        ((continuous_const.mul (continuous_id.pow 3)).intervalIntegrable 0 b) (fun r hr => by
          have hm := mul_le_mul_of_nonneg_left (bb_rf_scaled_point h hd hr.1) hr.1
          nlinarith only [hm])
      rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,bb_integral_r3] at hh
      simpa [div_eq_mul_inv] using hh
    have hd1 : d ≤ 1 := by norm_num [a] at hdmax; linarith
    have hd4 : d^4 ≤ 1 := pow_le_one₀ hd.le hd1
    have h8 : d^8*(∫ r : ℝ, (rf chi d r)^2 ∂radial) ≤ C0^2/64 := by
      have hm := mul_le_mul_of_nonneg_left h4 (show 0 ≤ d^4 by positivity)
      have hn := mul_le_mul_of_nonneg_right hd4 (show 0 ≤ C0^2/64 by positivity)
      convert hm.trans hn using 1 <;> ring
    have hc2 : Continuous (r2f chi d) := (continuous_id.pow 2).mul (cc_f_cont h hd)
    have hz2 (r : ℝ) (hr : b ≤ r) : r2f chi d r=0 := by simp [r2f,bb_f_outer h hr]
    have hp2 := bb_compact_memLp hc2 hz2
    have h2 : (∫ r : ℝ, (r2f chi d r)^2 ∂radial) ≤ C0^2/8 := by
      have hh := bb_compact_bound (v:=fun r => C0^2*r) hc2 (continuous_const.mul continuous_id) hz2 (fun r hr => by
        have hf := cc_f_bound h hd hr.1
        have hs := (sq_le_sq₀ (show 0 ≤ r^2*|ff chi d r| by positivity) h.2.2.2.1).2 hf
        have hm := mul_le_mul_of_nonneg_left hs hr.1
        simpa only [r2f,mul_pow,sq_abs,mul_comm] using hm)
      rw [intervalIntegral.integral_const_mul,bb_integral_r] at hh
      simpa [div_eq_mul_inv] using hh
    exact ⟨⟨hp,h4,h8⟩,hp2,h2⟩
end BRKWorkspace
