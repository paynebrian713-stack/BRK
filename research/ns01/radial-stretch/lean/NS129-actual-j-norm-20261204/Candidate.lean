import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
    set_option linter.unusedSimpArgs false in
      set_option linter.unnecessarySimpa false in
        have R2 : (let a : ℝ := 1/4
      let b : ℝ := 1/2
      let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
       ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
       0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
      let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
      let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
      let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
      ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
       (MeasureTheory.MemLp (deriv (gg chi d)) 2 radial ∧
       |(∫ r : ℝ, (deriv (gg chi d) r)^2 ∂radial)-(-Real.log d)| ≤
        Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2)) := by
          as_aux_lemma =>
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
            have dg_cont {chi : ℝ → ℝ} {C0 C1 d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (deriv (gg chi d)) := by
              have he := funext (cc_g_deriv h hd)
              rw [he]
              exact (((h.1.continuous_deriv_one.mul (cc_log_cont hd)).neg.div_const 2).sub
                (continuous_id.mul (cc_f_cont h hd)))
            have dg_outer {chi : ℝ → ℝ} {C0 C1 d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : b ≤ r) : deriv (gg chi d) r=0 := by
              rw [cc_g_deriv h hd r,bb_chi_deriv_outer h hr,bb_f_outer h hr]
              ring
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
            intro chi C0 C1 h d hd hdmax
            let I2 := ∫ r : ℝ, (deriv (gg chi d) r)^2 ∂radial
            let K := ∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2
            let T2 := ∫ r in a..b, r*(deriv (gg chi d) r)^2
            have cdg:=dg_cont h hd
            have hmem2:=bb_compact_memLp cdg (fun r hr => dg_outer h hd hr)
            have core2 (r : ℝ) (hr : r ∈ Set.Icc 0 a) : r*(deriv (gg chi d) r)^2=r^3/(r^2+d^2)^2 := by
              rw [cc_g_deriv h hd r,bb_chi_deriv_inner h hr]
              simp only [ff,h.2.1 r hr,zero_mul,neg_zero,zero_div,zero_sub]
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
            have t20 : 0 ≤ T2 := intervalIntegral.integral_nonneg (by norm_num [a,b]) (fun r hr =>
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
            have hk := R0.2.2 d hd hdmax
            change |K-(-Real.log d)| ≤ Real.log 4+3/2 at hk
            have hk' := abs_le.mp hk
            refine ⟨hmem2,?_⟩
            change |I2-(-Real.log d)| ≤ _
            rw [split2]
            apply abs_le.mpr
            constructor <;> nlinarith only [hk'.1,hk'.2,t20,t2up,sq_nonneg (C1*Real.log 4+4*C0)]
        have D1 : (let a : ℝ := 1/4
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
      
      ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
      DFGoal chi C0 C1 d) := by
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
          
            have cc_deriv_const_closed  {q : ℝ → ℝ} {lo hi c r : ℝ} (hlt : lo < hi)
                (hc : ∀ x ∈ Set.Icc lo hi, q x = c) (hr : r ∈ Set.Icc lo hi) : deriv q r = 0 := by
              have hh := (hasDerivWithinAt_const r (Set.Icc lo hi) c).congr_of_mem hc hr
              exact hh.deriv_eq_zero (uniqueDiffOn_Icc hlt r hr)
          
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
          
            have bb_f_deriv {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (r : ℝ) :
                deriv (ff chi d) r = deriv chi r/(r^2+d^2) - 2*r*chi r/(r^2+d^2)^2 := by
              have hp := denpos hd r
              have hq : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
                convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;>
                  simp [pow_two,id_eq,two_mul]
              have hh := (h.1.differentiable_one r).hasDerivAt.div hq hp.ne'
              have hh' : HasDerivAt (ff chi d)
                  (deriv chi r/(r^2+d^2) - 2*r*chi r/(r^2+d^2)^2) r := by
                apply hh.congr_deriv
                field_simp
              exact hh'.deriv
          
            have bb_chi_deriv_inner {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : r ∈ Set.Icc 0 a) : deriv chi r = 0 :=
              cc_deriv_const_closed (by norm_num [a]) h.2.1 hr
          
            have bb_chi_deriv_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : deriv chi r = 0 :=
              cc_deriv_const_closed (lo:=b) (hi:=r+1) (c:=0) (by linarith)
                (fun x hx => h.2.2.1 x hx.1) ⟨hr,by linarith⟩
          
            have bb_df_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (deriv (ff chi d)) := by
              have he : deriv (ff chi d) = fun r => deriv chi r/(r^2+d^2) - 2*r*chi r/(r^2+d^2)^2 :=
                funext (bb_f_deriv h hd)
              rw [he]
              have q := (continuous_id.pow 2).add (continuous_const (y:=d^2))
              exact (h.1.continuous_deriv_one.div q (fun r => (denpos hd r).ne')).sub
                (((continuous_const.mul continuous_id).mul h.1.continuous).div (q.pow 2)
                  (fun r => pow_ne_zero 2 (denpos hd r).ne'))
          
            have bb_f_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : ff chi d r = 0 := by simp [ff,h.2.2.1 r hr]
          
            have bb_df_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : b ≤ r) : deriv (ff chi d) r = 0 := by
              rw [bb_f_deriv h hd r,bb_chi_deriv_outer h hr,h.2.2.1 r hr]; ring
          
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
          
            have bb_scaled_div_sq {d : ℝ} (hd : 0 < d) (r z : ℝ) :
                d^4*(z/(r^2+d^2))^2 ≤ z^2 := by
              have hp := denpos hd r
              have hq : d^4 ≤ (r^2+d^2)^2 := by nlinarith only [sq_nonneg (r^2),mul_nonneg (sq_nonneg r) (sq_nonneg d)]
              rw [div_pow,← mul_div_assoc]
              apply (div_le_iff₀ (sq_pos_of_pos hp)).2
              simpa only [mul_comm] using mul_le_mul_of_nonneg_left hq (sq_nonneg z)
          
            have bb_rational_kernel_deriv {d : ℝ} (hd : 0 < d) (r : ℝ) :
                HasDerivAt (fun x : ℝ => -(1/4:ℝ)/(x^2+d^2)^2) (r/(r^2+d^2)^3) r := by
              have hp := denpos hd r
              have hq : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
                convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;> simp [pow_two,id_eq,two_mul]
              have hh := (hasDerivAt_const r (-(1/4:ℝ))).div (hq.pow 2) (pow_ne_zero 2 hp.ne')
              convert hh using 1
              dsimp only [Pi.pow_apply]
              norm_num
              field_simp
              ring
          
            have bb_rational_kernel_cont {d : ℝ} (hd : 0 < d) : Continuous (fun r : ℝ => r/(r^2+d^2)^3) :=
              continuous_id.div (((continuous_id.pow 2).add continuous_const).pow 3)
                (fun r => pow_ne_zero 3 (denpos hd r).ne')
          
            have bb_rational_kernel_budget {d : ℝ} (hd : 0 < d) :
                d^4*(∫ r in (0:ℝ)..b, r/(r^2+d^2)^3) ≤ (1/4:ℝ) := by
              have he := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => bb_rational_kernel_deriv hd r)
                ((bb_rational_kernel_cont hd).intervalIntegrable 0 b)
              have hp := denpos hd b
              have heq : d^4*(∫ r in (0:ℝ)..b, r/(r^2+d^2)^3) =
                  (1/4:ℝ)-d^4/(4*(b^2+d^2)^2) := by
                rw [he]
                simp only [zero_pow (by decide : 2≠0),zero_add]
                field_simp
                ring
              rw [heq]
              have hn : 0 ≤ d^4/(4*(b^2+d^2)^2) := by positivity
              linarith
          
            have bb_derivative_u_budget {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) :
                (∫ r in (0:ℝ)..b, d^4*(r*(deriv chi r/(r^2+d^2))^2)) ≤ (3/32:ℝ)*C1^2 := by
              have q := (continuous_id.pow 2).add (continuous_const (y:=d^2))
              have hc : Continuous (fun r => d^4*(r*(deriv chi r/(r^2+d^2))^2)) :=
                continuous_const.mul (continuous_id.mul ((h.1.continuous_deriv_one.div q
                  (fun r => (denpos hd r).ne')).pow 2))
              rw [cc_drop_core hc (fun r hr => by simp [bb_chi_deriv_inner h hr])]
              have hh := intervalIntegral.integral_mono_on (μ:=MeasureTheory.volume) (a:=a) (b:=b)
                (f:=fun r => d^4*(r*(deriv chi r/(r^2+d^2))^2)) (g:=fun r => C1^2*r)
                (by norm_num [a,b]) (hc.intervalIntegrable a b)
                ((continuous_const.mul continuous_id).intervalIntegrable a b) (fun r hr => by
                  have hr0 : 0 ≤ r := by norm_num [a] at hr; linarith
                  have hsq : (deriv chi r)^2 ≤ C1^2 := by
                    simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg _) h.2.2.2.2.1).2 (h.2.2.2.2.2.2 r hr0)
                  have hscaled := mul_le_mul_of_nonneg_left ((bb_scaled_div_sq hd r (deriv chi r)).trans hsq) hr0
                  nlinarith only [hscaled])
              have hR : (∫ r in a..b, C1^2*r) = (3/32:ℝ)*C1^2 := by
                rw [intervalIntegral.integral_const_mul,cc_integral_r_ab]
                ring
              rw [hR] at hh
              exact hh
          
            have bb_derivative_v_point {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : 0 ≤ r) :
                r*(2*r*chi r/(r^2+d^2)^2)^2 ≤ 4*C0^2*(r/(r^2+d^2)^3) := by
              have hp := denpos hd r
              have hsq : (chi r)^2 ≤ C0^2 := by
                simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg _) h.2.2.2.1).2 (h.2.2.2.2.2.1 r hr)
              have hm := mul_le_mul_of_nonneg_left hsq (sq_nonneg r)
              have hprod : r^2*(chi r)^2 ≤ C0^2*(r^2+d^2) := by nlinarith only [hm,mul_nonneg (sq_nonneg C0) (sq_nonneg d)]
              calc
                r*(2*r*chi r/(r^2+d^2)^2)^2 = 4*r*(r^2*(chi r)^2)/(r^2+d^2)^4 := by
                  simp only [div_pow,mul_pow,← pow_mul]; ring
                _ ≤ 4*r*(C0^2*(r^2+d^2))/(r^2+d^2)^4 :=
                  div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hprod (by positivity)) (by positivity)
                _ = 4*C0^2*(r/(r^2+d^2)^3) := by field_simp
          
            have weighted_assembly (d C0 C1 : ℝ) (p u k : ℝ → ℝ)
                (hiP : IntervalIntegrable (fun r : ℝ => d^4*(r*(p r)^2)) MeasureTheory.volume 0 b)
                (hiU : IntervalIntegrable (fun r : ℝ => d^4*(r*(u r)^2)) MeasureTheory.volume 0 b)
                (hiK : IntervalIntegrable k MeasureTheory.volume 0 b)
                (hpoint : ∀ r ∈ Set.Icc 0 b,
                  d^4*(r*(p r)^2) ≤ 2*(d^4*(r*(u r)^2))+(8*C0^2*d^4)*k r)
                (hu : (∫ r in (0:ℝ)..b, d^4*(r*(u r)^2)) ≤ (3/32:ℝ)*C1^2)
                (hk : d^4*(∫ r in (0:ℝ)..b, k r) ≤ (1/4:ℝ)) :
                (∫ r in (0:ℝ)..b, d^4*(r*(p r)^2)) ≤ 2*C0^2+(3/16:ℝ)*C1^2 := by
              have ui : IntervalIntegrable (fun r : ℝ => 2*(d^4*(r*(u r)^2))) MeasureTheory.volume 0 b := hiU.const_mul 2
              have ki : IntervalIntegrable (fun r : ℝ => (8*C0^2*d^4)*k r) MeasureTheory.volume 0 b := hiK.const_mul _
              have hb : (0:ℝ)≤b := by norm_num [b]
              have hup : MeasureTheory.Integrable
                  (fun r : ℝ => 2*(d^4*(r*(u r)^2))+(8*C0^2*d^4)*k r)
                  (MeasureTheory.volume.restrict (Set.Ioc (0:ℝ) b)) := by
                apply ((hiU.1.const_mul 2).add (hiK.1.const_mul (8*C0^2*d^4))).congr
                filter_upwards [] with r
                rfl
              have hle : ∀ᵐ r : ℝ ∂(MeasureTheory.volume.restrict (Set.Ioc (0:ℝ) b)),
                  d^4*(r*(p r)^2) ≤ 2*(d^4*(r*(u r)^2))+(8*C0^2*d^4)*k r := by
                filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with r hr
                exact hpoint r ⟨hr.1.le,hr.2⟩
              have hh : (∫ r in (0:ℝ)..b, d^4*(r*(p r)^2)) ≤
                  (∫ r in (0:ℝ)..b, 2*(d^4*(r*(u r)^2))+(8*C0^2*d^4)*k r) := by
                rw [intervalIntegral.integral_of_le hb,intervalIntegral.integral_of_le hb]
                exact MeasureTheory.integral_mono_ae hiP.1 hup hle
              have heU : (∫ r in (0:ℝ)..b, 2*(d^4*(r*(u r)^2))) =
                  2*(∫ r in (0:ℝ)..b, d^4*(r*(u r)^2)) := by
                rw [intervalIntegral.integral_const_mul]
              have heK : (∫ r in (0:ℝ)..b, (8*C0^2*d^4)*k r) =
                  (8*C0^2*d^4)*(∫ r in (0:ℝ)..b, k r) := by
                rw [intervalIntegral.integral_const_mul]
              have hright : (∫ r in (0:ℝ)..b, 2*(d^4*(r*(u r)^2))+(8*C0^2*d^4)*k r) =
                  2*(∫ r in (0:ℝ)..b, d^4*(r*(u r)^2))+(8*C0^2*d^4)*(∫ r in (0:ℝ)..b, k r) := by
                rw [intervalIntegral.integral_add ui ki,heU,heK]
              rw [hright] at hh
              have hu2 := mul_le_mul_of_nonneg_left hu (by norm_num : (0:ℝ)≤2)
              have hk2 := mul_le_mul_of_nonneg_left hk (show 0≤8*C0^2 by positivity)
              have hk' : (8*C0^2*d^4)*(∫ r in (0:ℝ)..b, k r) ≤ (8*C0^2)*(1/4:ℝ) := by
                convert hk2 using 1 <;> ring
              calc
                (∫ r in (0:ℝ)..b, d^4*(r*(p r)^2)) ≤
                    2*(∫ r in (0:ℝ)..b, d^4*(r*(u r)^2))+(8*C0^2*d^4)*(∫ r in (0:ℝ)..b, k r) := hh
                _ ≤ 2*((3/32:ℝ)*C1^2)+(8*C0^2)*(1/4:ℝ) := add_le_add hu2 hk'
                _ = 2*C0^2+(3/16:ℝ)*C1^2 := by ring
            have bb_df_integral_budget {chi : ℝ → ℝ} {C0 C1 d : ℝ} (h : Hyp chi C0 C1) (hd : 0<d) :
                d^4*(∫ r : ℝ, (deriv (ff chi d) r)^2 ∂radial) ≤ 2*C0^2+(3/16:ℝ)*C1^2 := by
              generalize he : deriv (ff chi d) = p
              have cp : Continuous p := by rw [← he]; exact bb_df_cont h hd
              have zp (r : ℝ) (hr : b≤r) : p r=0 := by rw [← he]; exact bb_df_outer h hd hr
              have ep (r : ℝ) : p r=deriv chi r/(r^2+d^2)-2*r*chi r/(r^2+d^2)^2 := by
                rw [← he]
                exact bb_f_deriv h hd r
              have twoSq (X Z : ℝ) : (X-Z)^2 ≤ 2*X^2+2*Z^2 := by
                linear_combination sq_nonneg (X+Z)
              have point (R D C X Z K : ℝ) (hR : 0≤R) (hD : 0≤D)
                  (hv : R*Z^2 ≤ 4*C^2*K) :
                  D*(R*(X-Z)^2) ≤ 2*(D*(R*X^2))+(8*C^2*D)*K := by
                have h1 := mul_le_mul_of_nonneg_left (twoSq X Z) (mul_nonneg hD hR)
                have h2 := mul_le_mul_of_nonneg_left hv (show 0≤2*D by positivity)
                calc
                  D*(R*(X-Z)^2) ≤ D*R*(2*X^2+2*Z^2) := by convert h1 using 1 <;> ring
                  _ = 2*(D*(R*X^2))+(2*D)*(R*Z^2) := by ring
                  _ ≤ 2*(D*(R*X^2))+(2*D)*(4*C^2*K) := add_le_add le_rfl h2
                  _ = 2*(D*(R*X^2))+(8*C^2*D)*K := by ring
              let u : ℝ → ℝ := fun r => deriv chi r/(r^2+d^2)
              let k : ℝ → ℝ := fun r => r/(r^2+d^2)^3
              have cu : Continuous u := h.1.continuous_deriv_one.div
                ((continuous_id.pow 2).add continuous_const) (fun r => (denpos hd r).ne')
              have ck : Continuous k := bb_rational_kernel_cont hd
              have qint (w : ℝ → ℝ) (cw : Continuous w) :
                  IntervalIntegrable (fun r : ℝ => d^4*(r*(w r)^2)) MeasureTheory.volume 0 b :=
                (continuous_const.mul (continuous_id.mul (cw.pow 2))).intervalIntegrable 0 b
              have pbound (r : ℝ) (hr : r∈Set.Icc 0 b) :
                  d^4*(r*(p r)^2) ≤ 2*(d^4*(r*(u r)^2))+(8*C0^2*d^4)*k r := by
                change d^4*(r*(p r)^2) ≤ 2*(d^4*(r*(deriv chi r/(r^2+d^2))^2))+(8*C0^2*d^4)*(r/(r^2+d^2)^3)
                have heq := congrArg (fun t : ℝ => d^4*(r*t^2)) (ep r)
                calc
                  d^4*(r*(p r)^2) = d^4*(r*(deriv chi r/(r^2+d^2)-2*r*chi r/(r^2+d^2)^2)^2) := heq
                  _ ≤ 2*(d^4*(r*(deriv chi r/(r^2+d^2))^2))+(8*C0^2*d^4)*(r/(r^2+d^2)^3) :=
                    point r (d^4) C0 (deriv chi r/(r^2+d^2)) (2*r*chi r/(r^2+d^2)^2)
                      (r/(r^2+d^2)^3) hr.1 (by positivity) (bb_derivative_v_point h hd hr.1)
              have hu : (∫ r in (0:ℝ)..b, d^4*(r*(u r)^2)) ≤ (3/32:ℝ)*C1^2 := bb_derivative_u_budget h hd
              have hk : d^4*(∫ r in (0:ℝ)..b, k r) ≤ (1/4:ℝ) := bb_rational_kernel_budget hd
              have ip : (∫ r : ℝ, (p r)^2 ∂radial)=(∫ r in (0:ℝ)..b, r*(p r)^2) := bb_compact_sq zp
              calc
                d^4*(∫ r : ℝ, (p r)^2 ∂radial) = ∫ r in (0:ℝ)..b, d^4*(r*(p r)^2) := by
                  rw [ip,intervalIntegral.integral_const_mul]
                _ ≤ 2*C0^2+(3/16:ℝ)*C1^2 :=
                  weighted_assembly d C0 C1 p u k (qint p cp) (qint u cu) (ck.intervalIntegrable 0 b) pbound hu hk
            have bb_df_budget {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : DFGoal chi C0 C1 d := by
              have hp := bb_compact_memLp (bb_df_cont h hd) (fun r hr => bb_df_outer h hd hr)
              refine ⟨hp, ?_⟩
              exact bb_df_integral_budget h hd
          
          
            intro chi C0 C1 h d hd hdmax
            exact bb_df_budget h hd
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
        let a : ℝ := 1/4
        let b : ℝ := 1/2
        let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
         ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
         0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
        let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
        let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
        let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
        let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
        let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
        let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
        let I0 : ℝ := Real.sqrt (Real.pi/2)
        let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
        change ∀ chi : ℝ → ℝ, _
        intro chi C0 C1 hc d hd hdmax gamma sigma hs
        let ell : ℝ := (d^4)⁻¹
        let Al : ℝ → ℝ := fun z => A (z/ell)
        let F : ℝ → ℝ → ℝ := fun r z => gamma*(ff chi d r*Al z+sigma*gg chi d r*B z)
        let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
        let jr : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1
        let E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2
        let Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2
        let Cj : ℝ := Bf*I0+3*I0*E2
        letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal
          (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
        let Ad : ℝ → ℝ := fun z => d^4*B (d^4*z)
        have hd4 : 0 < d^4 := by positivity
        have he (z : ℝ) : z/ell=d^4*z := by dsimp only [ell]; field_simp <;> ring
        have da (z : ℝ) : HasDerivAt Al (Ad z) z := by
          have hq : HasDerivAt (fun t : ℝ => -(d^4*t)^2) (-2*d^8*z) z := by
            convert (((hasDerivAt_id z).const_mul (d^4)).pow 2).neg using 1 <;> (try ext t) <;> (try simp only [id_eq,Pi.pow_apply,Pi.mul_apply,Pi.neg_apply]) <;> ring
          have hae : Al=(fun t : ℝ => Real.exp (-(d^4*t)^2)) := by funext t; simp only [Al,A,he]
          rw [hae]
          convert hq.exp using 1 <;> dsimp only [Ad,B] <;> ring
        have db (z : ℝ) : HasDerivAt B (-H z) z := by
          have hp : HasDerivAt (fun t : ℝ => -2*t) (-2) z := by
            convert (hasDerivAt_id z).const_mul (-2) using 1 <;> simp
          have he' : HasDerivAt (fun t : ℝ => -(t^2)) (-2*z) z := by
            convert ((hasDerivAt_id z).pow 2).neg using 1 <;> (try ext t) <;> (try simp only [Pi.pow_apply,Pi.mul_apply,Pi.neg_apply,id_eq]) <;> ring
          convert hp.mul he'.exp using 1 <;> (try ext t) <;> dsimp only [B,H] <;> (try simp) <;> ring
        have den (r : ℝ) : 0 < r^2+d^2 := by positivity
        have df (r : ℝ) : DifferentiableAt ℝ (ff chi d) r :=
          (hc.1.differentiable_one r).div (by fun_prop) (den r).ne'
        have dg (r : ℝ) : DifferentiableAt ℝ (gg chi d) r :=
          (((hc.1.differentiable_one r).mul ((by fun_prop : DifferentiableAt ℝ (fun t : ℝ => t^2+d^2) r).log (den r).ne')).neg).div_const 2
        have jf (r z : ℝ) : J r z=gamma*(-ff chi d r*Ad z+sigma*gg chi d r*H z) := by
          have h:=((da z).const_mul (ff chi d r)).add ((db z).const_mul (sigma*gg chi d r))
          have hf : HasDerivAt (F r) (gamma*(ff chi d r*Ad z+sigma*gg chi d r*(-H z))) z := by
            convert h.const_mul gamma using 1
          dsimp only [J]
          rw [hf.deriv]
          ring
        have jform (x : ℝ×ℝ) : jr x=gamma*(-deriv (ff chi d) x.1*Ad x.2+sigma*deriv (gg chi d) x.1*H x.2) := by
          have hJ : (fun t : ℝ => J t x.2)=(fun t => gamma*(-ff chi d t*Ad x.2+sigma*gg chi d t*H x.2)) := by
            funext t
            exact jf t x.2
          dsimp only [jr]
          rw [hJ]
          have hh:=((((df x.1).hasDerivAt.neg.mul_const (Ad x.2)).add
            (((dg x.1).hasDerivAt.const_mul sigma).mul_const (H x.2))).const_mul gamma).deriv
          convert hh using 1 <;> ring
        have mB : MeasureTheory.MemLp B 2 MeasureTheory.volume :=
          (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp [B]; fun_prop)).2 M0.1.1
        have mH : MeasureTheory.MemLp H 2 MeasureTheory.volume :=
          (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp [H]; fun_prop)).2 M0.2.1.1
        have ia : MeasureTheory.Integrable (fun z : ℝ => (Ad z)^2) := by
          have h : MeasureTheory.Integrable (fun z : ℝ => (B (d^4*z))^2) :=
            M0.1.1.comp_mul_left' hd4.ne'
          convert h.const_mul (d^8) using 1
          ext z
          dsimp only [Ad]
          ring
        have mAd : MeasureTheory.MemLp Ad 2 MeasureTheory.volume :=
          (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp [Ad,B]; fun_prop)).2 ia
        have aval : (∫ z : ℝ, (Ad z)^2)=d^4*I0 := by
          have heq : (fun z : ℝ => (Ad z)^2)=(fun z => d^8*((B (d^4*z))^2)) := by funext z; dsimp only [Ad]; ring
          rw [heq,MeasureTheory.integral_const_mul,MeasureTheory.Measure.integral_comp_mul_left (fun t : ℝ => (B t)^2) (d^4)]
          simp only [smul_eq_mul,abs_inv,abs_of_pos hd4]
          rw [M0.1.2]
          field_simp [hd.ne',hd4.ne'] <;> ring
        have hval : (∫ z : ℝ, (H z)^2)=3*I0 := M0.2.1.2
        have ri := R2 chi C0 C1 hc d hd hdmax
        obtain ⟨mdf,bdf⟩ := D1 chi C0 C1 hc d hd hdmax
        have productMem {p q : ℝ → ℝ} (hp : MeasureTheory.MemLp p 2 radial)
            (hq : MeasureTheory.MemLp q 2 MeasureTheory.volume) :
            MeasureTheory.MemLp (fun x : ℝ×ℝ => p x.1*q x.2) 2 mu := by
          apply (MeasureTheory.memLp_two_iff_integrable_sq (hp.aestronglyMeasurable.comp_fst.mul hq.aestronglyMeasurable.comp_snd)).2
          simpa only [Pi.mul_apply,mul_pow] using hp.integrable_sq.mul_prod hq.integrable_sq
        let u : (ℝ×ℝ) → ℝ := fun x => deriv (ff chi d) x.1*Ad x.2
        let v : (ℝ×ℝ) → ℝ := fun x => deriv (gg chi d) x.1*H x.2
        have mu' : MeasureTheory.MemLp u 2 mu := productMem mdf mAd
        have mv' : MeasureTheory.MemLp v 2 mu := productMem ri.1 mH
        have juv (x : ℝ×ℝ) : jr x=gamma*(-u x+sigma*v x) := by
          rw [jform]
          dsimp only [u,v]
          ring
        have mj : MeasureTheory.MemLp jr 2 mu := by
          have h : MeasureTheory.MemLp (fun x => gamma*(-u x+sigma*v x)) 2 mu :=
            (mu'.neg.add (mv'.const_mul sigma)).const_mul gamma
          exact (MeasureTheory.memLp_congr_ae (Filter.Eventually.of_forall juv)).mpr h
        have ucross : (∫ x : ℝ×ℝ, u x*v x ∂mu)=0 := by
          let Ne : (ℝ×ℝ) ≃ᵐ (ℝ×ℝ) := (MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.neg ℝ)
          have mp : MeasureTheory.MeasurePreserving Ne mu mu :=
            (MeasureTheory.MeasurePreserving.id radial).prod (MeasureTheory.Measure.measurePreserving_neg MeasureTheory.volume)
          have ne (x : ℝ×ℝ) : Ne x=(x.1,-x.2) := rfl
          have hi := mp.integral_comp' (fun x : ℝ×ℝ => u x*v x)
          have ho : (fun x : ℝ×ℝ => u (Ne x)*v (Ne x))=(fun x => -(u x*v x)) := by
            funext x
            simp only [ne,u,v,Ad]
            dsimp only [B,H]
            simp only [neg_sq,mul_neg,neg_mul] <;> ring
          rw [ho,MeasureTheory.integral_neg] at hi
          linarith
        have uval : (∫ x : ℝ×ℝ, (u x)^2 ∂mu)=(∫ r : ℝ, (deriv (ff chi d) r)^2 ∂radial)*(d^4*I0) := by
          have heq : (fun x : ℝ×ℝ => (u x)^2)=(fun x => (deriv (ff chi d) x.1)^2*(Ad x.2)^2) := by funext x; dsimp only [u]; ring
          rw [heq]
          dsimp only [mu]
          rw [MeasureTheory.integral_prod_mul (fun r : ℝ => (deriv (ff chi d) r)^2) (fun z : ℝ => (Ad z)^2),aval]
        have vval : (∫ x : ℝ×ℝ, (v x)^2 ∂mu)=(∫ r : ℝ, (deriv (gg chi d) r)^2 ∂radial)*(3*I0) := by
          have heq : (fun x : ℝ×ℝ => (v x)^2)=(fun x => (deriv (gg chi d) x.1)^2*(H x.2)^2) := by funext x; dsimp only [v]; ring
          rw [heq]
          dsimp only [mu]
          rw [MeasureTheory.integral_prod_mul (fun r : ℝ => (deriv (gg chi d) r)^2) (fun z : ℝ => (H z)^2),hval]
        have square : (∫ x : ℝ×ℝ, (jr x)^2 ∂mu)=gamma^2*((∫ x : ℝ×ℝ, (u x)^2 ∂mu)+(∫ x : ℝ×ℝ, (v x)^2 ∂mu)) := by
          have heq : (fun x : ℝ×ℝ => (jr x)^2)=(fun x => gamma^2*((u x)^2+(v x)^2)-2*gamma^2*sigma*(u x*v x)) := by
            funext x
            rw [juv]
            linear_combination gamma^2*(v x)^2*hs
          have isum : MeasureTheory.Integrable (fun x : ℝ×ℝ => (u x)^2+(v x)^2) mu := by
            apply (mu'.integrable_sq.add mv'.integrable_sq).congr
            filter_upwards [] with x
            rfl
          have ivals : (∫ x : ℝ×ℝ, (u x)^2+(v x)^2 ∂mu)=
              (∫ x : ℝ×ℝ, (u x)^2 ∂mu)+(∫ x : ℝ×ℝ, (v x)^2 ∂mu) := by
            simpa only [Pi.add_apply] using MeasureTheory.integral_add mu'.integrable_sq mv'.integrable_sq
          have icross := mu'.integrable_mul mv'
          calc
            (∫ x : ℝ×ℝ, (jr x)^2 ∂mu) = ∫ x : ℝ×ℝ, gamma^2*((u x)^2+(v x)^2)-2*gamma^2*sigma*(u x*v x) ∂mu := by rw [heq]
            _ = (∫ x : ℝ×ℝ, gamma^2*((u x)^2+(v x)^2) ∂mu)-
                (∫ x : ℝ×ℝ, (2*gamma^2*sigma)*(u x*v x) ∂mu) := by
              simpa only [Pi.sub_apply,Pi.mul_apply] using MeasureTheory.integral_sub (isum.const_mul (gamma^2)) (icross.const_mul (2*gamma^2*sigma))
            _ = _ := by
              rw [MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul,ivals,ucross]
              ring
        have normint : (MeasureTheory.eLpNorm jr 2 mu).toReal^2=(∫ x : ℝ×ℝ, (jr x)^2 ∂mu) := by
          rw [← MeasureTheory.Lp.norm_toLp jr mj]
          calc
            ‖mj.toLp jr‖^2=inner ℝ (mj.toLp jr) (mj.toLp jr) := (real_inner_self_eq_norm_sq _).symm
            _ = _ := by
              rw [MeasureTheory.L2.inner_def]
              apply MeasureTheory.integral_congr_ae
              filter_upwards [mj.coeFn_toLp] with x hx
              simp [real_inner_self_eq_norm_sq,Real.norm_eq_abs,hx]
        have mainbound : |(MeasureTheory.eLpNorm jr 2 mu).toReal^2-gamma^2*(3*I0)*(-Real.log d)| ≤ gamma^2*Cj := by
          rw [normint,square,uval,vval]
          have nonnegDF : 0 ≤ d^4*(∫ r : ℝ, (deriv (ff chi d) r)^2 ∂radial) :=
            mul_nonneg hd4.le (MeasureTheory.integral_nonneg (fun r => sq_nonneg _))
          have hb := mul_le_mul_of_nonneg_right bdf M0.2.2.1.le
          have h0 := mul_nonneg nonnegDF M0.2.2.1.le
          have hr := abs_le.mp ri.2
          have hmpos : 0 ≤ 3*I0 := M0.2.2.2.le
          have hrl:=mul_le_mul_of_nonneg_right hr.1 hmpos
          have hru:=mul_le_mul_of_nonneg_right hr.2 hmpos
          have hg2:=sq_nonneg gamma
          have hh : |(∫ r : ℝ, (deriv (ff chi d) r)^2 ∂radial)*(d^4*I0)+(∫ r : ℝ, (deriv (gg chi d) r)^2 ∂radial)*(3*I0)-(3*I0)*(-Real.log d)| ≤ Cj := by
            apply abs_le.mpr
            dsimp only [Cj,Bf,E2]
            constructor <;> linarith only [hb,h0,hrl,hru]
          have heq : gamma^2*((∫ r : ℝ, (deriv (ff chi d) r)^2 ∂radial)*(d^4*I0)+(∫ r : ℝ, (deriv (gg chi d) r)^2 ∂radial)*(3*I0))-gamma^2*(3*I0)*(-Real.log d)=
            gamma^2*((∫ r : ℝ, (deriv (ff chi d) r)^2 ∂radial)*(d^4*I0)+(∫ r : ℝ, (deriv (gg chi d) r)^2 ∂radial)*(3*I0)-(3*I0)*(-Real.log d)) := by ring
          rw [heq,abs_mul,abs_of_nonneg hg2]
          exact mul_le_mul_of_nonneg_left hh hg2
        refine ⟨mj,mainbound,?_⟩
        intro hg hS
        have hS1 : (1:ℝ) ≤ -Real.log d := (le_max_left _ _).trans hS
        have hSC : 2*Cj ≤ (3*I0)*(-Real.log d) := by
          have hh := (le_max_right (1:ℝ) (2*Cj/(3*I0))).trans hS
          have hmp : 0 < 3*I0 := M0.2.2.2
          simpa only [mul_comm] using (div_le_iff₀ hmp).1 hh
        have hpos : 0 < gamma^2*(3*I0)*(-Real.log d) := mul_pos (mul_pos (sq_pos_of_ne_zero hg) M0.2.2.2) (by linarith)
        have hb := (abs_le.mp mainbound).1
        have hh := mul_le_mul_of_nonneg_left hSC (sq_nonneg gamma)
        have hsquare : 0 < (MeasureTheory.eLpNorm jr 2 mu).toReal^2 := by linarith only [hpos,hb,hh]
        exact lt_of_le_of_ne ENNReal.toReal_nonneg (by intro he; rw [← he] at hsquare; norm_num at hsquare)
end BRKWorkspace
