import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
    have R0 : (let K (a d : ℝ) : ℝ := ∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2
  let R (x : ℝ) : ℝ := (Real.log (1+x)+x/(1+x))/2
  (∀ a d : ℝ, 0 < a → 0 < d →
   K a d = Real.log a-Real.log d-1/2+R (d^2/a^2)) ∧
  (∀ x : ℝ, 0 ≤ x → 0 ≤ R x ∧ R x ≤ x) ∧
  (∀ d : ℝ, 0 < d → d ≤ (1/4:ℝ) →
   |K (1/4) d-(-Real.log d)| ≤ Real.log 4+3/2)) := by
      as_aux_lemma =>
        let radialIntegral (a d : ℝ) : ℝ := ∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2
        let primitive (d r : ℝ) : ℝ := (Real.log (r^2+d^2)+d^2/(r^2+d^2))/2
        let remainder (x : ℝ) : ℝ := (Real.log (1+x)+x/(1+x))/2
        have denominator_pos {d : ℝ} (hd : 0 < d) (r : ℝ) : 0 < r^2+d^2 :=
          add_pos_of_nonneg_of_pos (sq_nonneg r) (sq_pos_of_pos hd)
      
        have primitive_derivative {d : ℝ} (hd : 0 < d) (r : ℝ) :
            HasDerivAt (primitive d) (r^3/(r^2+d^2)^2) r := by
          have hp := denominator_pos hd r
          have hq : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
            convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;>
              simp [pow_two, id_eq, two_mul]
          have h := ((hq.log hp.ne').add ((hasDerivAt_const r (d^2)).div hq hp.ne')).div_const 2
          dsimp only [primitive]
          convert h using 1
          field_simp
          ring
      
        have integrand_continuous {d : ℝ} (hd : 0 < d) :
            Continuous (fun r : ℝ => r^3/(r^2+d^2)^2) :=
          (continuous_id.pow 3).div (((continuous_id.pow 2).add continuous_const).pow 2)
            (fun r => pow_ne_zero 2 (denominator_pos hd r).ne')
      
        have integral_endpoints (a d : ℝ) (hd : 0 < d) :
            radialIntegral a d = primitive d a-primitive d 0 := by
          exact intervalIntegral.integral_eq_sub_of_hasDerivAt
            (fun r _ => primitive_derivative hd r) ((integrand_continuous hd).intervalIntegrable 0 a)
      
        have integral_formula (a d : ℝ) (ha : 0 < a) (hd : 0 < d) :
            radialIntegral a d = Real.log a-Real.log d-1/2+remainder (d^2/a^2) := by
          have ha2 : a^2 ≠ 0 := pow_ne_zero 2 ha.ne'
          have hd2 : d^2 ≠ 0 := pow_ne_zero 2 hd.ne'
          have hx : 0 ≤ d^2/a^2 := div_nonneg (sq_nonneg d) (sq_nonneg a)
          have hx1 : 0 < 1+d^2/a^2 := by linarith
          have hfactor : a^2+d^2 = a^2*(1+d^2/a^2) := by field_simp
          have hlog : Real.log (a^2+d^2) = 2*Real.log a+Real.log (1+d^2/a^2) := by
            rw [hfactor, Real.log_mul ha2 hx1.ne', Real.log_pow]
            norm_num
          have hfrac : d^2/(a^2+d^2) = (d^2/a^2)/(1+d^2/a^2) := by
            field_simp
          have hzero : primitive d 0 = (2*Real.log d+1)/2 := by
            simp [primitive,hd2,Real.log_pow]
          rw [integral_endpoints a d hd,hzero]
          simp only [primitive]
          rw [hlog,hfrac]
          dsimp only [remainder]
          ring
      
        have remainder_bounds {x : ℝ} (hx : 0 ≤ x) :
            0 ≤ remainder x ∧ remainder x ≤ x := by
          have hp : 0 < 1+x := by linarith
          have hl0 : 0 ≤ Real.log (1+x) := Real.log_nonneg (by linarith)
          have hl1 : Real.log (1+x) ≤ x := by
            have h := Real.log_le_sub_one_of_pos hp
            linarith
          have hf0 : 0 ≤ x/(1+x) := div_nonneg hx hp.le
          have hf1 : x/(1+x) ≤ x := (div_le_iff₀ hp).2 (by nlinarith [sq_nonneg x])
          dsimp only [remainder]
          constructor <;> linarith
      
        refine ⟨integral_formula, ?_, ?_⟩
        · intro x hx
          exact remainder_bounds hx
        · intro d hd hda
          have hx0 : 0 ≤ d^2/(1/4:ℝ)^2 := by positivity
          have hx1 : d^2/(1/4:ℝ)^2 ≤ 1 := by
            apply (div_le_iff₀ (by norm_num : (0:ℝ)<(1/4:ℝ)^2)).2
            simpa using (sq_le_sq₀ hd.le (by norm_num : (0:ℝ)≤1/4)).2 hda
          have hr := remainder_bounds hx0
          have he := integral_formula (1/4) d (by norm_num) hd
          have hl : Real.log (1/4:ℝ) = -Real.log 4 := by rw [Real.log_div (by norm_num) (by norm_num),Real.log_one,zero_sub]
          have hl0 : 0 ≤ Real.log (4:ℝ) := Real.log_nonneg (by norm_num)
          change |radialIntegral (1/4) d-(-Real.log d)| ≤ Real.log 4+3/2
          rw [he,hl]
          exact abs_le.mpr ⟨by linarith,by linarith⟩
    let a : ℝ := 1/4
    let b : ℝ := 1/2
    let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
     ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
     0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
    let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
    let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    change ∀ chi : ℝ → ℝ, _
    have denpos {d : ℝ} (hd : 0 < d) (r : ℝ) : 0 < r^2+d^2 := by positivity
    have cc_deriv_const_closed  {q : ℝ → ℝ} {lo hi c r : ℝ} (hlt : lo < hi)
        (hc : ∀ x ∈ Set.Icc lo hi, q x = c) (hr : r ∈ Set.Icc lo hi) : deriv q r = 0 := by
      have hh := (hasDerivWithinAt_const r (Set.Icc lo hi) c).congr_of_mem hc hr
      exact hh.deriv_eq_zero (uniqueDiffOn_Icc hlt r hr)
    have bb_chi_deriv_inner {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : r ∈ Set.Icc 0 a) : deriv chi r = 0 :=
      cc_deriv_const_closed (by norm_num [a]) h.2.1 hr
    have bb_chi_deriv_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : deriv chi r = 0 :=
      cc_deriv_const_closed (lo:=b) (hi:=r+1) (c:=0) (by linarith)
        (fun x hx => h.2.2.1 x hx.1) ⟨hr,by linarith⟩
    have cc_f_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (ff chi d) :=
      h.1.continuous.div ((continuous_id.pow 2).add continuous_const)
        (fun r => (denpos hd r).ne')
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
    have cc_log_cont {d : ℝ} (hd : 0 < d) : Continuous (fun r : ℝ => Real.log (r^2+d^2)) :=
      ((continuous_id.pow 2).add continuous_const).log
        (fun r => (denpos hd r).ne')
    have bb_g_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (gg chi d) :=
      (h.1.continuous.mul (cc_log_cont hd)).neg.div_const 2
    have bb_g_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : gg chi d r = 0 := by simp [gg,h.2.2.1 r hr]
    have dg_cont {chi : ℝ → ℝ} {C0 C1 d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (deriv (gg chi d)) := by
      have he := funext (cc_g_deriv h hd)
      rw [he]
      exact (((h.1.continuous_deriv_one.mul (cc_log_cont hd)).neg.div_const 2).sub
        (continuous_id.mul (cc_f_cont h hd)))
    have dg_outer {chi : ℝ → ℝ} {C0 C1 d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : b ≤ r) : deriv (gg chi d) r=0 := by
      rw [cc_g_deriv h hd r,bb_chi_deriv_outer h hr,bb_f_outer h hr]
      ring
    have kernel_cont {d : ℝ} (hd : 0 < d) : Continuous (fun r : ℝ => r^3/(r^2+d^2)^2) :=
      (continuous_id.pow 3).div (((continuous_id.pow 2).add continuous_const).pow 2)
        (fun r => pow_ne_zero 2 (denpos hd r).ne')
    have log_tail {d : ℝ} (hd : 0 < d) (hdmax : d ≤ a) {r : ℝ} (hr : r ∈ Set.Icc a b) :
        |Real.log (r^2+d^2)| ≤ 2*Real.log 4 := by
      have hp:=denpos hd r
      have hlo : (1/4:ℝ)^2 ≤ r^2+d^2 := by norm_num [a,b] at hr hdmax; nlinarith
      have hhi : r^2+d^2 ≤ 1 := by norm_num [a,b] at hr hdmax; nlinarith
      have hl := Real.log_le_log (by norm_num : (0:ℝ)<(1/4:ℝ)^2) hlo
      have hlog : Real.log ((1/4:ℝ)^2) = -2*Real.log 4 := by
        rw [Real.log_pow,Real.log_div (by norm_num) (by norm_num),Real.log_one]; ring
      rw [hlog] at hl
      have hu := Real.log_nonpos hp.le hhi
      rw [abs_of_nonpos hu]
      linarith
    have inv_tail {d : ℝ} (hd : 0 < d) {r : ℝ} (hr : r ∈ Set.Icc a b) :
        r/(r^2+d^2) ≤ 4 := by
      apply (div_le_iff₀ (denpos hd r)).2
      norm_num [a,b] at hr
      nlinarith [sq_nonneg (r-1/4)]
    have dg_tail {chi : ℝ → ℝ} {C0 C1 d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a)
        {r : ℝ} (hr : r ∈ Set.Icc a b) : |deriv (gg chi d) r| ≤ C1*Real.log 4+4*C0 := by
      have hr0 : 0 ≤ r := by norm_num [a] at hr; linarith [hr.1]
      have hlog:=log_tail hd hdmax hr
      have hder:=h.2.2.2.2.2.2 r hr0
      have hchi:=h.2.2.2.2.2.1 r hr0
      have hc0:=h.2.2.2.1
      have hc1:=h.2.2.2.2.1
      have hfirst : |-(deriv chi r*Real.log (r^2+d^2))/2| ≤ C1*Real.log 4 := by
        rw [abs_div,abs_neg,abs_mul]
        norm_num
        have hm := mul_le_mul hder hlog (abs_nonneg _) hc1
        linarith
      have hsecond : |r*ff chi d r| ≤ 4*C0 := by
        dsimp only [ff]
        rw [abs_mul,abs_of_nonneg hr0,abs_div,abs_of_pos (denpos hd r)]
        calc
          r*(|chi r|/(r^2+d^2)) = (r/(r^2+d^2))*|chi r| := by ring
          _ ≤ 4*C0 := mul_le_mul (inv_tail hd hr) hchi (abs_nonneg _) (by norm_num)
      rw [cc_g_deriv h hd r]
      have ht : |-(deriv chi r*Real.log (r^2+d^2))/2-r*ff chi d r| ≤
          |-(deriv chi r*Real.log (r^2+d^2))/2|+|r*ff chi d r| := by
        simpa only [sub_eq_add_neg,abs_neg] using abs_add_le
          (-(deriv chi r*Real.log (r^2+d^2))/2) (-(r*ff chi d r))
      exact ht.trans (by linarith)
    have inverse_integral : (∫ r in a..b, (1:ℝ)/r) = Real.log 2 := by
      have hd (r : ℝ) (hr : r ∈ Set.uIcc a b) : HasDerivAt Real.log (1/r) r := by
        have hn : r ≠ 0 := by norm_num [a,b] at hr; linarith [hr.1]
        simpa only [one_div] using Real.hasDerivAt_log hn
      have hc : ContinuousOn (fun r : ℝ => 1/r) (Set.uIcc a b) := by
        apply continuousOn_const.div continuousOn_id
        intro r hr
        change r ≠ 0
        norm_num [a,b] at hr
        linarith [hr.1]
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hc.intervalIntegrable]
      norm_num [a,b,Real.log_div,Real.log_pow]
      have hl : Real.log (4:ℝ)=2*Real.log 2 := by rw [show (4:ℝ)=2^2 by norm_num,Real.log_pow]; norm_num
      linarith
    intro chi C0 C1 h d hd hdmax
    let I2 := ∫ r : ℝ, (deriv (gg chi d) r)^2 ∂radial
    let I3 := ∫ r : ℝ, (r*ff chi d r)^2 ∂radial
    let K := ∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2
    let T2 := ∫ r in a..b, r*(deriv (gg chi d) r)^2
    let T3 := ∫ r in a..b, r*(r*ff chi d r)^2
    have cdg:=dg_cont h hd
    have crf:=continuous_id.mul (cc_f_cont h hd)
    have hmem2:=bb_compact_memLp cdg (fun r hr => dg_outer h hd hr)
    have hmem3:=bb_compact_memLp crf (fun r hr => by simp [bb_f_outer h hr])
    have core2 (r : ℝ) (hr : r ∈ Set.Icc 0 a) : r*(deriv (gg chi d) r)^2=r^3/(r^2+d^2)^2 := by
      rw [cc_g_deriv h hd r,bb_chi_deriv_inner h hr]
      simp only [ff,h.2.1 r hr,zero_mul,neg_zero,zero_div,zero_sub]
      field_simp [(denpos hd r).ne']
    have core3 (r : ℝ) (hr : r ∈ Set.Icc 0 a) : r*(r*ff chi d r)^2=r^3/(r^2+d^2)^2 := by
      simp only [ff,h.2.1 r hr]
      field_simp [(denpos hd r).ne']
    have split2 : I2=K+T2 := by
      dsimp only [I2,K,T2]
      rw [bb_compact_sq (fun r hr => dg_outer h hd hr)]
      rw [← intervalIntegral.integral_add_adjacent_intervals (f:=fun r : ℝ => r*(deriv (gg chi d) r)^2)
        ((continuous_id.mul (cdg.pow 2)).intervalIntegrable 0 a)
        ((continuous_id.mul (cdg.pow 2)).intervalIntegrable a b)]
      congr 1
      apply intervalIntegral.integral_congr
      intro r hr
      apply core2 r
      simpa only [Set.uIcc_of_le (by norm_num [a] : (0:ℝ)≤a)] using hr
    have split3 : I3=K+T3 := by
      dsimp only [I3,K,T3]
      rw [bb_compact_sq (fun r hr => by simp [bb_f_outer h hr])]
      rw [← intervalIntegral.integral_add_adjacent_intervals (f:=fun r : ℝ => r*(r*ff chi d r)^2)
        ((continuous_id.mul (crf.pow 2)).intervalIntegrable 0 a)
        ((continuous_id.mul (crf.pow 2)).intervalIntegrable a b)]
      congr 1
      apply intervalIntegral.integral_congr
      intro r hr
      apply core3 r
      simpa only [Set.uIcc_of_le (by norm_num [a] : (0:ℝ)≤a)] using hr
    have t20 : 0 ≤ T2 := intervalIntegral.integral_nonneg (by norm_num [a,b]) (fun r hr =>
      mul_nonneg (show 0 ≤ r by norm_num [a,b] at hr; linarith [hr.1]) (sq_nonneg _))
    have t30 : 0 ≤ T3 := intervalIntegral.integral_nonneg (by norm_num [a,b]) (fun r hr =>
      mul_nonneg (show 0 ≤ r by norm_num [a,b] at hr; linarith [hr.1]) (sq_nonneg _))
    have t2up : T2 ≤ (3/32:ℝ)*(C1*Real.log 4+4*C0)^2 := by
      have hnon : 0 ≤ C1*Real.log 4+4*C0 := by
        exact add_nonneg (mul_nonneg h.2.2.2.2.1 (Real.log_nonneg (by norm_num))) (mul_nonneg (by norm_num) h.2.2.2.1)
      have hh := intervalIntegral.integral_mono_on (μ:=MeasureTheory.volume) (a:=a) (b:=b)
        (f:=fun r => r*(deriv (gg chi d) r)^2) (g:=fun r => r*(C1*Real.log 4+4*C0)^2)
        (by norm_num [a,b]) ((continuous_id.mul (cdg.pow 2)).intervalIntegrable a b)
        ((continuous_id.mul continuous_const).intervalIntegrable a b) (fun r hr => by
          have hh := (sq_le_sq₀ (abs_nonneg _) hnon).2 (dg_tail h hd hdmax hr)
          rw [sq_abs] at hh
          exact mul_le_mul_of_nonneg_left hh (by norm_num [a,b] at hr; linarith [hr.1]))
      rw [intervalIntegral.integral_mul_const,show (∫ r in a..b, r)=(3/32:ℝ) by norm_num [a,b]] at hh
      exact hh
    have t3up : T3 ≤ C0^2*Real.log 2 := by
      have hc : ContinuousOn (fun r : ℝ => C0^2/r) (Set.uIcc a b) := by
        apply continuousOn_const.div continuousOn_id
        intro r hr
        change r ≠ 0
        norm_num [a,b] at hr
        linarith [hr.1]
      have hh := intervalIntegral.integral_mono_on (μ:=MeasureTheory.volume) (a:=a) (b:=b)
        (f:=fun r => r*(r*ff chi d r)^2) (g:=fun r => C0^2/r)
        (by norm_num [a,b]) ((continuous_id.mul (crf.pow 2)).intervalIntegrable a b)
        hc.intervalIntegrable (fun r hr => by
          have hrp : 0 < r := by norm_num [a,b] at hr; linarith [hr.1]
          have hp:=denpos hd r
          have hsq : (chi r)^2 ≤ C0^2 := by
            simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg _) h.2.2.2.1).2 (h.2.2.2.2.2.1 r hrp.le)
          have hrat : r^4 ≤ (r^2+d^2)^2 := by nlinarith [sq_nonneg (r^2),mul_nonneg (sq_nonneg r) (sq_nonneg d)]
          have hm := mul_le_mul_of_nonneg_left hrat (sq_nonneg C0)
          dsimp only [ff]
          apply (le_div_iff₀ hrp).2
          field_simp [hp.ne']
          nlinarith [mul_le_mul_of_nonneg_left hsq (show 0 ≤ r^4 by positivity)])
      have he : (fun r : ℝ => C0^2/r)=(fun r => C0^2*(1/r)) := by funext r; ring
      rw [he,intervalIntegral.integral_const_mul,inverse_integral] at hh
      exact hh
    have hk := R0.2.2 d hd hdmax
    change |K-(-Real.log d)| ≤ Real.log 4+3/2 at hk
    have hk' := abs_le.mp hk
    refine ⟨⟨hmem2,?_⟩,hmem3,?_⟩
    · change |I2-(-Real.log d)| ≤ _
      rw [split2]
      apply abs_le.mpr
      constructor <;> nlinarith only [hk'.1,hk'.2,t20,t2up,sq_nonneg (C1*Real.log 4+4*C0)]
    · change |I3-(-Real.log d)| ≤ _
      rw [split3]
      apply abs_le.mpr
      constructor <;> nlinarith only [hk'.1,hk'.2,t30,t3up,mul_nonneg (sq_nonneg C0) (Real.log_nonneg (by norm_num : (1:ℝ)≤2))]
end BRKWorkspace
