import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  set_option linter.unusedSimpArgs false in
    set_option linter.unnecessarySimpa false in
      as_aux_lemma =>
        let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
        let F : ℝ → ℝ → ℝ := fun s z => iteratedDeriv 2 (q s) z
        let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
        let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
        let D : ℝ → ℝ := fun z => (1/2 : ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
        let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
        let V : ℝ → ℝ → ℝ := fun r z => -iteratedDeriv 2 (Y r) z
        change (∀ θ : ℝ, 0 ≤ (2/Real.pi)*(Real.sin θ)^2) ∧
        (∫ θ in (0:ℝ)..Real.pi, (2/Real.pi)*(Real.sin θ)^2) = 1 ∧
        (∀ r z : ℝ, iteratedDeriv 2 (Y r) z = (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*F (r*Real.cos θ) z)) ∧
        (∀ r z : ℝ, 0 ≤ r → r ≤ (1/2:ℝ) →
         |V r z-H z| ≤ r^2*D z ∧ |V r z| ≤ Vs z)
        let E : ℂ → ℂ := fun w => Complex.exp (w^2)
        let P1 : ℂ → ℂ := fun w => 2*w*E w
        let P2 : ℂ → ℂ := fun w => (2+4*w^2)*E w
        let P3 : ℂ → ℂ := fun w => (12*w+8*w^3)*E w
        let P4 : ℂ → ℂ := fun w => (12+48*w^2+16*w^4)*E w
        have d0 (w : ℂ) : HasDerivAt E (P1 w) w := by
          as_aux_lemma =>
            convert ((hasDerivAt_id w).mul (hasDerivAt_id w)).cexp using 1 <;> (try ext x) <;>
              simp only [E, P1, Pi.pow_apply, Pi.mul_apply, id_eq, pow_two] <;> ring
        have d1 (w : ℂ) : HasDerivAt P1 (P2 w) w := by
          as_aux_lemma =>
            convert ((hasDerivAt_id w).const_mul (2:ℂ)).mul (d0 w) using 1 <;>
              (try ext x) <;> simp only [P1, P2, E, Pi.mul_apply, id_eq] <;> ring
        have d2 (w : ℂ) : HasDerivAt P2 (P3 w) w := by
          as_aux_lemma =>
            convert (((hasDerivAt_id w).mul (hasDerivAt_id w)).const_mul (4:ℂ)).const_add 2 |>.mul (d0 w) using 1 <;>
              (try ext x) <;> simp only [P1, P2, P3, E, Pi.mul_apply, Pi.add_apply, Pi.pow_apply, id_eq] <;> ring
        have d3 (w : ℂ) : HasDerivAt P3 (P4 w) w := by
          as_aux_lemma =>
            convert (((hasDerivAt_id w).const_mul (12:ℂ)).add
              ((((hasDerivAt_id w).mul (hasDerivAt_id w)).mul (hasDerivAt_id w)).const_mul (8:ℂ))).mul (d0 w) using 1 <;>
              (try ext x) <;> simp only [P1, P3, P4, E, Pi.mul_apply, Pi.add_apply, Pi.pow_apply, id_eq] <;> ring
        have dz0 (s z : ℝ) : HasDerivAt (q s)
            ((P1 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re) z := by
          as_aux_lemma =>
            simpa only [q, E, one_mul, mul_one, Function.comp_def, id_eq, Pi.neg_apply] using
              (((d0 _).comp (z:ℂ) (((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ))).real_of_complex)
        have dz1 (s z : ℝ) : HasDerivAt
            (fun t : ℝ => (P1 ((s:ℂ)+(t:ℂ)*Complex.I)*Complex.I).re)
            ((-P2 ((s:ℂ)+(z:ℂ)*Complex.I)).re) z := by
          as_aux_lemma =>
            simpa only [one_mul, mul_one, mul_assoc, Complex.I_mul_I, mul_neg_one, Function.comp_def, id_eq, Pi.neg_apply] using
              ((((d1 _).comp (z:ℂ) (((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ))).mul_const Complex.I).real_of_complex)
        have hq1 (s : ℝ) : deriv (q s) =
            fun z : ℝ => (P1 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re :=
          funext (fun z => (dz0 s z).deriv)
        have hF (s z : ℝ) : F s z = (-P2 ((s:ℂ)+(z:ℂ)*Complex.I)).re := by
          as_aux_lemma =>
            dsimp [F]
            rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one, hq1]
            exact (dz1 s z).deriv
        have ds0 (s z : ℝ) : HasDerivAt
            (fun t : ℝ => (-P2 ((t:ℂ)+(z:ℂ)*Complex.I)).re)
            ((-P3 ((s:ℂ)+(z:ℂ)*Complex.I)).re) s := by
          as_aux_lemma =>
            simpa only [one_mul, mul_one, Function.comp_def, id_eq, Pi.neg_apply] using
              (((d2 _).comp (s:ℂ) ((hasDerivAt_id (s:ℂ)).add_const ((z:ℂ)*Complex.I))).neg.real_of_complex)
        have ds1 (s z : ℝ) : HasDerivAt
            (fun t : ℝ => (-P3 ((t:ℂ)+(z:ℂ)*Complex.I)).re)
            ((-P4 ((s:ℂ)+(z:ℂ)*Complex.I)).re) s := by
          as_aux_lemma =>
            simpa only [one_mul, mul_one, Function.comp_def, id_eq, Pi.neg_apply] using
              (((d3 _).comp (s:ℂ) ((hasDerivAt_id (s:ℂ)).add_const ((z:ℂ)*Complex.I))).neg.real_of_complex)
        have dsF (s z : ℝ) : HasDerivAt (fun t : ℝ => F t z)
            ((-P3 ((s:ℂ)+(z:ℂ)*Complex.I)).re) s := by
          as_aux_lemma =>
            have hh : (fun t : ℝ => F t z) = fun t : ℝ => (-P2 ((t:ℂ)+(z:ℂ)*Complex.I)).re :=
              funext (fun t => hF t z)
            rw [hh]
            exact ds0 s z
        have hFr (z : ℝ) : deriv (fun t : ℝ => F t z) =
            fun s : ℝ => (-P3 ((s:ℂ)+(z:ℂ)*Complex.I)).re :=
          funext (fun s => (dsF s z).deriv)
        have hF2 (s z : ℝ) : iteratedDeriv 2 (fun t : ℝ => F t z) s =
            (-P4 ((s:ℂ)+(z:ℂ)*Complex.I)).re := by
          as_aux_lemma =>
            rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one, hFr]
            exact (ds1 s z).deriv
        have e0 (z : ℝ) : E ((0:ℂ)+(z:ℂ)*Complex.I) = (Real.exp (-(z^2)):ℂ) := by
          as_aux_lemma =>
            dsimp [E]
            rw [show ((0:ℂ)+(z:ℂ)*Complex.I)^2 = ((-(z^2):ℝ):ℂ) by
              simp only [zero_add, mul_pow, Complex.I_sq, Complex.ofReal_neg, Complex.ofReal_pow]
              ring]
            exact (Complex.ofReal_exp _).symm
        have e0r (z : ℝ) : (E ((z:ℂ)*Complex.I)).re = Real.exp (-(z^2)) := by
          as_aux_lemma =>
            simpa only [zero_add, Complex.ofReal_re] using congrArg Complex.re (e0 z)
        have e0i (z : ℝ) : (E ((z:ℂ)*Complex.I)).im = 0 := by
          as_aux_lemma =>
            simpa only [zero_add, Complex.ofReal_im] using congrArg Complex.im (e0 z)
        have center (z : ℝ) : F 0 z = -H z ∧ deriv (fun s : ℝ => F s z) 0 = 0 := by
          as_aux_lemma =>
            constructor
            · rw [hF]
              dsimp [P2]
              simp [H, pow_two, Complex.mul_re, Complex.mul_im, e0r, e0i] <;> ring
            · rw [hFr]
              dsimp [P3]
              simp [pow_succ, Complex.mul_re, Complex.mul_im, e0r, e0i] <;> ring
        have bounds (s z : ℝ) (hs : |s| ≤ (1/2:ℝ)) :
            |F s z| ≤ Vs z ∧ |iteratedDeriv 2 (fun t : ℝ => F t z) s| ≤ 2*D z := by
          as_aux_lemma =>
            let w : ℂ := (s:ℂ)+(z:ℂ)*Complex.I
            have hs2 : s^2 ≤ (1/4:ℝ) := by
              have hh := abs_le.mp hs
              nlinarith [mul_nonneg (sub_nonneg.mpr hh.1) (sub_nonneg.mpr hh.2)]
            have hn : ‖w‖^2 = s^2+z^2 := by
              simp [w, Complex.sq_norm, Complex.normSq_apply] <;> ring
            have hn4 : ‖w‖^4 = (s^2+z^2)^2 := by
              rw [show ‖w‖^4 = (‖w‖^2)^2 by ring, hn]
            have hre : (w^2).re = s^2-z^2 := by
              simp [w, pow_two, Complex.mul_re, Complex.mul_im] <;> ring
            have he : ‖E w‖ ≤ Real.exp (1/4-z^2) := by
              dsimp [E]
              rw [Complex.norm_exp, hre]
              apply Real.exp_le_exp.mpr
              linarith only [hs2]
            have hp2 : ‖(2:ℂ)+4*w^2‖ ≤ 2+4*(1/4+z^2) := by
              calc
                _ ≤ ‖(2:ℂ)‖+‖4*w^2‖ := norm_add_le _ _
                _ = 2+4*‖w‖^2 := by norm_num [norm_mul, norm_pow]
                _ ≤ _ := by rw [hn]; linarith only [hs2]
            have hp4 : ‖(12:ℂ)+48*w^2+16*w^4‖ ≤ 12+48*(1/4+z^2)+16*(1/4+z^2)^2 := by
              have hpoly : ‖(12:ℂ)+48*w^2+16*w^4‖ ≤ 12+48*‖w‖^2+16*‖w‖^4 := by
                have ha := norm_add_le ((12:ℂ)+48*w^2) ((16:ℂ)*w^4)
                have hb := norm_add_le (12:ℂ) ((48:ℂ)*w^2)
                simp only [norm_mul, norm_pow, Complex.norm_ofNat] at ha hb
                linarith only [ha, hb]
              calc
                _ ≤ 12+48*‖w‖^2+16*‖w‖^4 := hpoly
                _ ≤ _ := by
                  rw [hn4, hn]
                  have hsq := mul_self_le_mul_self (by positivity : 0 ≤ s^2+z^2)
                    (show s^2+z^2 ≤ 1/4+z^2 by linarith only [hs2])
                  nlinarith only [hs2, hsq]
            constructor
            · rw [hF]
              calc
                _ ≤ ‖-P2 w‖ := Complex.abs_re_le_norm _
                _ = ‖(2:ℂ)+4*w^2‖*‖E w‖ := by rw [norm_neg]; exact norm_mul _ _
                _ ≤ (2+4*(1/4+z^2))*Real.exp (1/4-z^2) :=
                  mul_le_mul hp2 he (norm_nonneg _) (by positivity)
                _ = _ := by dsimp [Vs]; ring
            · rw [hF2]
              calc
                _ ≤ ‖-P4 w‖ := Complex.abs_re_le_norm _
                _ = ‖(12:ℂ)+48*w^2+16*w^4‖*‖E w‖ := by rw [norm_neg]; exact norm_mul _ _
                _ ≤ (12+48*(1/4+z^2)+16*(1/4+z^2)^2)*Real.exp (1/4-z^2) :=
                  mul_le_mul hp4 he (norm_nonneg _) (by positivity)
                _ = _ := by dsimp [D]; ring
        have kern : (∀ z : ℝ, F 0 z = -H z ∧ deriv (fun s : ℝ => F s z) 0 = 0) ∧
          (∀ s z : ℝ, |s| ≤ (1/2 : ℝ) →
            |F s z| ≤ Vs z ∧ |iteratedDeriv 2 (fun t : ℝ => F t z) s| ≤ 2*D z ∧
            |F s z-F 0 z| ≤ s^2*D z) := by
          as_aux_lemma =>
            refine ⟨center, ?_⟩
            intro s z hs
            have hb := bounds s z hs
            refine ⟨hb.1, hb.2, ?_⟩
            let G : ℝ → ℝ := fun t => (-P3 (((s*t:ℝ):ℂ)+(z:ℂ)*Complex.I)).re * s
            let GP : ℝ → ℝ := fun t => (-P4 (((s*t:ℝ):ℂ)+(z:ℂ)*Complex.I)).re * s^2
            let R : ℝ → ℝ := fun t => F (s*t) z-F 0 z
            let B : ℝ → ℝ := fun t => D z*s^2*t^2
            have hdG (t : ℝ) : HasDerivAt G (GP t) t := by
              as_aux_lemma =>
                convert ((ds1 (s*t) z).comp t ((hasDerivAt_id t).const_mul s)).mul_const s using 1 <;>
                  (try ext x) <;> simp only [G, GP, Pi.mul_apply, id_eq, Function.comp_def] <;> ring
            have hdR (t : ℝ) : HasDerivAt R (G t) t := by
              as_aux_lemma =>
                simpa only [R, G, mul_one, Pi.mul_apply, id_eq, Function.comp_def] using
                  ((dsF (s*t) z).comp t ((hasDerivAt_id t).const_mul s)).sub_const (F 0 z)
            have hdB (t : ℝ) : HasDerivAt B (2*D z*s^2*t) t := by
              as_aux_lemma =>
                convert ((hasDerivAt_id t).mul (hasDerivAt_id t)).const_mul (D z*s^2) using 1 <;>
                  (try ext x) <;> simp only [B, Pi.pow_apply, Pi.mul_apply, id_eq, pow_two] <;> ring
            have hGP : ∀ t ∈ Set.Ico (0:ℝ) 1, ‖GP t‖ ≤ 2*D z*s^2 := by
              as_aux_lemma =>
                intro t ht
                have hh : |s*t| ≤ (1/2:ℝ) := by
                  rw [abs_mul, abs_of_nonneg ht.1]
                  exact (mul_le_of_le_one_right (abs_nonneg s) ht.2.le).trans hs
                have h := (bounds (s*t) z hh).2
                rw [hF2] at h
                simp only [GP, Real.norm_eq_abs, abs_mul, abs_of_nonneg (sq_nonneg s)]
                exact mul_le_mul_of_nonneg_right h (sq_nonneg s)
            have hG0 : G 0 = 0 := by
              as_aux_lemma =>
                have hz := (center z).2
                rw [hFr] at hz
                simpa only [G, mul_zero, hz, zero_mul] using congrArg (fun x : ℝ => x*s) hz
            have hG : ∀ t ∈ Set.Icc (0:ℝ) 1, ‖G t‖ ≤ (2*D z*s^2)*t := by
              as_aux_lemma =>
                have hm := norm_image_sub_le_of_norm_deriv_le_segment' (f := G) (a := 0) (b := 1)
                  (fun t _ => (hdG t).hasDerivWithinAt) hGP
                intro t ht
                simpa only [hG0, sub_zero] using hm t ht
            have hfin := image_norm_le_of_norm_deriv_right_le_deriv_boundary
              (f := R) (a := 0) (b := 1) (B := B)
              (fun t _ => (hdR t).continuousAt.continuousWithinAt)
              (fun t _ => (hdR t).hasDerivWithinAt)
              (by simp [R, B])
              hdB
              (fun t ht => hG t ⟨ht.1, ht.2.le⟩)
              (x := 1) (by constructor <;> norm_num)
            simpa [R, B, mul_comm] using hfin
        let w : ℝ → ℝ := fun θ => (2/Real.pi)*(Real.sin θ)^2
        have cw : Continuous w := by dsimp [w]; fun_prop
        have wp (θ : ℝ) : 0 ≤ w θ := by dsimp [w]; positivity
        have mass : (∫ θ in (0:ℝ)..Real.pi, w θ) = 1 := by
          dsimp [w]
          rw [intervalIntegral.integral_const_mul, integral_sin_sq]
          simp only [Real.sin_zero, Real.cos_zero, Real.sin_pi, Real.cos_pi, zero_mul, mul_zero, sub_zero, zero_sub, neg_zero, zero_add]
          field_simp [Real.pi_ne_zero]
        have under_integral (f g : ℝ → ℝ → ℝ)
            (hf : ContDiff ℝ 1 (Function.uncurry f))
            (hfg : ∀ x θ : ℝ, HasDerivAt (fun t => f t θ) (g x θ) x)
            (x : ℝ) :
            HasDerivAt (fun t => ∫ θ in (0:ℝ)..Real.pi, f t θ)
              (∫ θ in (0:ℝ)..Real.pi, g x θ) x := by
          as_aux_lemma =>
            have hd := intervalIntegral.hasFDerivAt_integral_of_contDiffOn
              (μ := MeasureTheory.volume) (f := f) (u := Set.univ)
              (a := 0) (b := Real.pi) (x₀ := x) Filter.univ_mem hf.contDiffOn
            have he : (fun θ => fderiv ℝ (fun t => f t θ) x) =
                fun θ => g x θ • (1 : ℝ →L[ℝ] ℝ) := by
              funext θ
              ext t
              simp only [fderiv_eq_deriv_mul, (hfg x θ).deriv,
                ContinuousLinearMap.smul_apply, ContinuousLinearMap.one_apply, smul_eq_mul]
            rw [he, intervalIntegral.integral_smul_const] at hd
            simpa using hd.hasDerivAt
        let Q1 : ℝ → ℝ → ℝ → ℝ := fun r z θ =>
          (Real.sin θ)^2 * (P1 (((r*Real.cos θ:ℝ):ℂ)+(z:ℂ)*Complex.I)*Complex.I).re
        have smoothC (r : ℝ) : ContDiff ℝ 1
            (fun p : ℝ × ℝ => ((r*Real.cos p.2:ℝ):ℂ)+(p.1:ℂ)*Complex.I) := by
          have hs : ContDiff ℝ 1 (fun p : ℝ × ℝ => r*Real.cos p.2) := by fun_prop
          have hz : ContDiff ℝ 1 (fun p : ℝ × ℝ => p.1) := contDiff_fst
          have hi : ContDiff ℝ 1 (fun _ : ℝ × ℝ => Complex.I) := contDiff_const
          simpa only [Function.comp_def, Complex.ofRealCLM_apply] using
            (Complex.ofRealCLM.contDiff.comp hs).add ((Complex.ofRealCLM.contDiff.comp hz).mul hi)
        have smooth0 (r : ℝ) : ContDiff ℝ 1
            (Function.uncurry (fun z θ : ℝ => (Real.sin θ)^2*q (r*Real.cos θ) z)) := by
          have hs : ContDiff ℝ 1 (fun p : ℝ × ℝ => (Real.sin p.2)^2) := by fun_prop
          have he : ContDiff ℝ 1 E := by dsimp [E]; fun_prop
          simpa only [Function.uncurry, Function.comp_def, q, E, Complex.reCLM_apply] using!
            hs.mul (Complex.reCLM.contDiff.comp (he.comp (smoothC r)))
        have smooth1 (r : ℝ) : ContDiff ℝ 1 (Function.uncurry (Q1 r)) := by
          have hs : ContDiff ℝ 1 (fun p : ℝ × ℝ => (Real.sin p.2)^2) := by fun_prop
          have hp : ContDiff ℝ 1 P1 := by dsimp [P1, E]; fun_prop
          have hi : ContDiff ℝ 1 (fun _ : ℝ × ℝ => Complex.I) := contDiff_const
          have hg := (hp.comp (smoothC r)).mul hi
          simpa only [Function.uncurry, Function.comp_def, Q1, Complex.reCLM_apply] using!
            hs.mul (Complex.reCLM.contDiff.comp hg)
        have yd1 (r z : ℝ) : HasDerivAt (Y r)
            ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, Q1 r z θ)) z := by
          have h := under_integral
            (fun z θ : ℝ => (Real.sin θ)^2*q (r*Real.cos θ) z)
            (Q1 r) (smooth0 r)
            (fun z θ => by simpa only [Q1] using (dz0 (r*Real.cos θ) z).const_mul ((Real.sin θ)^2)) z
          simpa only [Y] using h.const_mul (2/Real.pi)
        have yd2 (r z : ℝ) : HasDerivAt
            (fun t => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, Q1 r t θ))
            ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*F (r*Real.cos θ) z)) z := by
          have h := under_integral (Q1 r)
            (fun z θ : ℝ => (Real.sin θ)^2*F (r*Real.cos θ) z) (smooth1 r)
            (fun z θ => by simpa only [Q1, hF] using (dz1 (r*Real.cos θ) z).const_mul ((Real.sin θ)^2)) z
          exact h.const_mul (2/Real.pi)
        have yd (r : ℝ) : deriv (Y r) =
            fun z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, Q1 r z θ) :=
          funext (fun z => (yd1 r z).deriv)
        have commute (r z : ℝ) : iteratedDeriv 2 (Y r) z =
            (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*F (r*Real.cos θ) z) := by
          rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one, yd]
          exact (yd2 r z).deriv
        have cF (r z : ℝ) : Continuous (fun θ => F (r*Real.cos θ) z) := by
          simp_rw [hF]
          dsimp [P2, E]
          fun_prop
        have rep (r z : ℝ) : V r z =
            ∫ θ in (0:ℝ)..Real.pi, w θ*(-F (r*Real.cos θ) z) := by
          dsimp [V]
          rw [commute]
          simp only [w, mul_assoc, mul_neg, intervalIntegral.integral_const_mul,
            intervalIntegral.integral_neg]
        have avg_bound (a : ℝ → ℝ) (C : ℝ) (ha : ∀ θ, |a θ| ≤ C) :
            |∫ θ in (0:ℝ)..Real.pi, w θ*a θ| ≤ C := by
          have h := intervalIntegral.norm_integral_le_of_norm_le
            (μ := MeasureTheory.volume) (f := fun θ => w θ*a θ) (g := fun θ => w θ*C) Real.pi_pos.le
            (Filter.Eventually.of_forall (fun θ _ => by
              simp only [Real.norm_eq_abs, abs_mul, abs_of_nonneg (wp θ)]
              exact mul_le_mul_of_nonneg_left (ha θ) (wp θ)))
            ((cw.mul continuous_const).intervalIntegrable 0 Real.pi)
          simpa only [Real.norm_eq_abs, intervalIntegral.integral_mul_const, mass, one_mul] using h
        refine ⟨wp, mass, commute, ?_⟩
        intro r z hr hb
        have hc (θ : ℝ) : |r*Real.cos θ| ≤ r := by
          rw [abs_mul, abs_of_nonneg hr]
          exact mul_le_of_le_one_right hr (Real.abs_cos_le_one θ)
        have hs (θ : ℝ) : |r*Real.cos θ| ≤ (1/2:ℝ) := (hc θ).trans hb
        have hh (θ : ℝ) := kern.2 (r*Real.cos θ) z (hs θ)
        constructor
        · have heq : V r z-H z =
              ∫ θ in (0:ℝ)..Real.pi, w θ*((-F (r*Real.cos θ) z)-H z) := by
            simp_rw [mul_sub]
            rw [intervalIntegral.integral_sub (μ := MeasureTheory.volume)
              (f := fun θ : ℝ => w θ*(-F (r*Real.cos θ) z))
              (g := fun θ : ℝ => w θ*H z)
              ((cw.mul (cF r z).neg).intervalIntegrable 0 Real.pi)
              ((cw.mul continuous_const).intervalIntegrable 0 Real.pi),
              intervalIntegral.integral_mul_const, mass, one_mul, ← rep]
          rw [heq]
          apply avg_bound
          intro θ
          have he : |(-F (r*Real.cos θ) z)-H z| =
              |F (r*Real.cos θ) z-F 0 z| := by
            rw [(kern.1 z).1]
            convert abs_neg (F (r*Real.cos θ) z+H z) using 1 <;> ring
          rw [he]
          have hsq : (r*Real.cos θ)^2 ≤ r^2 := by
            have h := (sq_le_sq₀ (abs_nonneg (r*Real.cos θ)) hr).2 (hc θ)
            simpa only [sq_abs] using h
          exact (hh θ).2.2.trans
            (mul_le_mul_of_nonneg_right hsq (by dsimp [D]; positivity))
        · rw [rep]
          apply avg_bound
          intro θ
          simpa only [abs_neg] using (hh θ).1
end BRKWorkspace
