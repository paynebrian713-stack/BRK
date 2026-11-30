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
  
    have bb_df_integral_budget {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) :
        d^4*(∫ r, (deriv (ff chi d) r)^2 ∂radial) ≤ 2*C0^2+(3/16:ℝ)*C1^2 := by
      have twoSq (u v : ℝ) : (u-v)^2 ≤ 2*u^2+2*v^2 := by
        nlinarith only [sq_nonneg (u+v)]
      have point (R D C X Z K : ℝ) (hR : 0 ≤ R) (hD : 0 ≤ D)
          (hv : R*Z^2 ≤ 4*C^2*K) :
          D*(R*(X-Z)^2) ≤ 2*(D*(R*X^2))+(8*C^2*D)*K := by
        have h1 := mul_le_mul_of_nonneg_left (twoSq X Z) (mul_nonneg hD hR)
        have h2 := mul_le_mul_of_nonneg_left hv (show 0 ≤ 2*D by positivity)
        linear_combination h1+h2
      have q := (continuous_id.pow 2).add (continuous_const (y:=d^2))
      have cu := h.1.continuous_deriv_one.div q (fun r => (denpos hd r).ne')
      have cv : Continuous (fun r => 2*r*chi r/(r^2+d^2)^2) :=
        ((continuous_const.mul continuous_id).mul h.1.continuous).div (q.pow 2)
          (fun r => pow_ne_zero 2 (denpos hd r).ne')
      have hh := intervalIntegral.integral_mono_on (μ:=MeasureTheory.volume) (a:=(0:ℝ)) (b:=b)
        (f:=fun r => d^4*(r*(deriv (ff chi d) r)^2))
        (g:=fun r => 2*(d^4*(r*(deriv chi r/(r^2+d^2))^2)) + (8*C0^2*d^4)*(r/(r^2+d^2)^3))
        (by norm_num [b])
        ((continuous_const.mul (continuous_id.mul ((bb_df_cont h hd).pow 2))).intervalIntegrable 0 b)
        (((continuous_const.mul (continuous_const.mul (continuous_id.mul (cu.pow 2)))).add
          (continuous_const.mul (bb_rational_kernel_cont hd))).intervalIntegrable 0 b)
        (fun r hr => by
          have hr0 : 0 ≤ r := hr.1
          rw [bb_f_deriv h hd r]
          exact point r (d^4) C0 (deriv chi r/(r^2+d^2)) (2*r*chi r/(r^2+d^2)^2)
            (r/(r^2+d^2)^3) hr0 (by positivity) (bb_derivative_v_point h hd hr0))
      rw [intervalIntegral.integral_const_mul] at hh
      have ui : IntervalIntegrable (fun r => 2*(d^4*(r*(deriv chi r/(r^2+d^2))^2))) MeasureTheory.volume 0 b :=
        (continuous_const.mul (continuous_const.mul (continuous_id.mul (cu.pow 2)))).intervalIntegrable 0 b
      have vi : IntervalIntegrable (fun r => (8*C0^2*d^4)*(r/(r^2+d^2)^3)) MeasureTheory.volume 0 b :=
        (continuous_const.mul (bb_rational_kernel_cont hd)).intervalIntegrable 0 b
      rw [intervalIntegral.integral_add ui vi] at hh
      rw [← bb_compact_sq (fun r hr => bb_df_outer h hd hr)] at hh
      have hu := bb_derivative_u_budget h hd
      simp only [intervalIntegral.integral_const_mul] at hh hu
      have hv := mul_le_mul_of_nonneg_left (bb_rational_kernel_budget hd) (show 0 ≤ 8*C0^2 by positivity)
      linear_combination hh + 2*hu + hv
  
    have bb_df_budget {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : DFGoal chi C0 C1 d := by
      have hp := bb_compact_memLp (bb_df_cont h hd) (fun r hr => bb_df_outer h hd hr)
      refine ⟨hp, ?_⟩
      exact bb_df_integral_budget h hd
  
  
    intro chi C0 C1 h d hd hdmax
    exact bb_df_budget h hd
end BRKWorkspace
