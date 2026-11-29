import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  set_option linter.unusedSimpArgs false in
    set_option linter.unnecessarySimpa false in
      as_aux_lemma =>
        let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
        let B : ℝ → ℝ → ℝ := fun s z => deriv (q s) z
        let Q : ℝ → ℝ → ℝ := fun s z => deriv (fun t : ℝ => B t z) s
        let R : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(12*(1+z^2)+8*(1+z^2)^3)
        let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
        let U : ℝ → ℝ → ℝ := fun r z => -deriv (Y r) z
        change (∀ s z : ℝ, deriv (fun t : ℝ => deriv (fun x : ℝ => q x t) s) z = Q s z) ∧
        (∀ z : ℝ, Q 0 z = 0) ∧
        (∀ s z : ℝ, |s| ≤ (1/2:ℝ) →
         |deriv (fun t : ℝ => Q t z) s| ≤ R z ∧ |Q s z| ≤ |s| *R z) ∧
        (∀ r z : ℝ, deriv (fun t : ℝ => U t z) r =
         -((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*Q (r*Real.cos θ) z))) ∧
        (∀ r z : ℝ, 0 ≤ r → r ≤ (1/2:ℝ) → |deriv (fun t : ℝ => U t z) r| ≤ r*R z)
        let E : ℂ → ℂ := fun w => Complex.exp (w^2)
        let P1 : ℂ → ℂ := fun w => 2*w*E w
        let P2 : ℂ → ℂ := fun w => (2+4*w^2)*E w
        let P3 : ℂ → ℂ := fun w => (12*w+8*w^3)*E w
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
        have dz0 (s z : ℝ) : HasDerivAt (q s)
            ((P1 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re) z := by
          as_aux_lemma =>
            simpa only [q, E, one_mul, mul_one, Function.comp_def, id_eq, Pi.neg_apply] using
              (((d0 _).comp (z:ℂ) (((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ))).real_of_complex)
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
        have hB (s z : ℝ) : B s z =
            (P1 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re := (dz0 s z).deriv
        have dB (s z : ℝ) : HasDerivAt (fun t : ℝ => B t z)
            (P2 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re s := by
          as_aux_lemma =>
            have he : (fun t : ℝ => B t z) =
                fun t : ℝ => (P1 ((t:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re := funext (fun t => hB t z)
            rw [he]
            simpa only [one_mul, mul_one, Function.comp_def, id_eq] using
              ((((d1 _).comp (s:ℂ) ((hasDerivAt_id (s:ℂ)).add_const ((z:ℂ)*Complex.I))).mul_const Complex.I).real_of_complex)
        have hQ (s z : ℝ) : Q s z =
            (P2 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re := (dB s z).deriv
        have dQ (s z : ℝ) : HasDerivAt (fun t : ℝ => Q t z)
            (P3 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re s := by
          as_aux_lemma =>
            have he : (fun t : ℝ => Q t z) =
                fun t : ℝ => (P2 ((t:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re := funext (fun t => hQ t z)
            rw [he]
            simpa only [one_mul, mul_one, Function.comp_def, id_eq] using
              ((((d2 _).comp (s:ℂ) ((hasDerivAt_id (s:ℂ)).add_const ((z:ℂ)*Complex.I))).mul_const Complex.I).real_of_complex)
        have dqs (s z : ℝ) : HasDerivAt (fun t : ℝ => q t z)
            (P1 ((s:ℂ)+(z:ℂ)*Complex.I)).re s := by
          simpa only [q, E, one_mul, mul_one, Function.comp_def, id_eq] using
            (((d0 _).comp (s:ℂ) ((hasDerivAt_id (s:ℂ)).add_const ((z:ℂ)*Complex.I))).real_of_complex)
        have mixed_order (s z : ℝ) :
            deriv (fun t : ℝ => deriv (fun x : ℝ => q x t) s) z = Q s z := by
          as_aux_lemma =>
            have he : (fun t : ℝ => deriv (fun x : ℝ => q x t) s) =
                fun t : ℝ => (P1 ((s:ℂ)+(t:ℂ)*Complex.I)).re := funext (fun t => (dqs s t).deriv)
            rw [he, hQ]
            have hd : HasDerivAt (fun t : ℝ => (P1 ((s:ℂ)+(t:ℂ)*Complex.I)).re)
                (P2 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re z := by
              simpa only [one_mul, mul_one, Function.comp_def, id_eq] using
                (((d1 _).comp (z:ℂ) (((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ))).real_of_complex)
            exact hd.deriv
        have center (z : ℝ) : Q 0 z = 0 := by
          rw [hQ]
          dsimp [P2]
          simp [pow_two, Complex.mul_re, Complex.mul_im, e0r, e0i] <;> ring
        have Rp (z : ℝ) : 0 ≤ R z := by dsimp [R]; positivity
        have third_bound (s z : ℝ) (hs : |s| ≤ (1/2:ℝ)) :
            |(P3 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re| ≤ R z := by
          as_aux_lemma =>
            let w : ℂ := (s:ℂ)+(z:ℂ)*Complex.I
            have hs2 : s^2 ≤ (1/4:ℝ) := by
              have hh := abs_le.mp hs
              nlinarith [mul_nonneg (sub_nonneg.mpr hh.1) (sub_nonneg.mpr hh.2)]
            have hn2 : ‖w‖^2 = s^2+z^2 := by
              simp [w, Complex.sq_norm, Complex.normSq_apply] <;> ring
            have hn : ‖w‖ ≤ 1+z^2 := by
              apply (sq_le_sq₀ (norm_nonneg _) (by positivity : 0 ≤ 1+z^2)).1
              rw [hn2]
              nlinarith [sq_nonneg z, sq_nonneg (z^2)]
            have hn3 : ‖w‖^3 ≤ (1+z^2)^3 := pow_le_pow_left₀ (norm_nonneg _) hn 3
            have hre : (w^2).re = s^2-z^2 := by
              simp [w, pow_two, Complex.mul_re, Complex.mul_im] <;> ring
            have he : ‖E w‖ ≤ Real.exp (1/4-z^2) := by
              dsimp [E]
              rw [Complex.norm_exp, hre]
              exact Real.exp_le_exp.mpr (by linarith only [hs2])
            have hp : ‖(12:ℂ)*w+8*w^3‖ ≤ 12*(1+z^2)+8*(1+z^2)^3 := by
              calc
                _ ≤ ‖(12:ℂ)*w‖+‖(8:ℂ)*w^3‖ := norm_add_le _ _
                _ = 12*‖w‖+8*‖w‖^3 := by norm_num [norm_mul, norm_pow]
                _ ≤ _ := by linarith only [hn, hn3]
            calc
              _ ≤ ‖P3 w*Complex.I‖ := Complex.abs_re_le_norm _
              _ = ‖(12:ℂ)*w+8*w^3‖*‖E w‖ := by
                simp only [P3, norm_mul, Complex.norm_I, mul_one]
              _ ≤ (12*(1+z^2)+8*(1+z^2)^3)*Real.exp (1/4-z^2) :=
                mul_le_mul hp he (norm_nonneg _) (by positivity)
              _ = _ := by dsimp [R]; ring
        have q_bounds (s z : ℝ) (hs : |s| ≤ (1/2:ℝ)) :
            |deriv (fun t : ℝ => Q t z) s| ≤ R z ∧ |Q s z| ≤ |s| *R z := by
          as_aux_lemma =>
            refine ⟨by rw [(dQ s z).deriv]; exact third_bound s z hs, ?_⟩
            have hd (t : ℝ) : HasDerivAt (fun t : ℝ => Q (s*t) z)
                ((P3 (((s*t:ℝ):ℂ)+(z:ℂ)*Complex.I)*Complex.I).re*s) t := by
              simpa only [mul_one, Function.comp_def, id_eq] using
                (dQ (s*t) z).comp t ((hasDerivAt_id t).const_mul s)
            have hb : ∀ t ∈ Set.Ico (0:ℝ) 1,
                ‖(P3 (((s*t:ℝ):ℂ)+(z:ℂ)*Complex.I)*Complex.I).re*s‖ ≤ |s| *R z := by
              intro t ht
              have hh : |s*t| ≤ (1/2:ℝ) := by
                rw [abs_mul, abs_of_nonneg ht.1]
                exact (mul_le_of_le_one_right (abs_nonneg s) ht.2.le).trans hs
              simpa only [Real.norm_eq_abs, abs_mul, mul_comm] using
                mul_le_mul_of_nonneg_right (third_bound (s*t) z hh) (abs_nonneg s)
            have h := norm_image_sub_le_of_norm_deriv_le_segment'
              (f := fun t : ℝ => Q (s*t) z) (a := 0) (b := 1)
              (fun t _ => (hd t).hasDerivWithinAt) hb
            simpa only [Real.norm_eq_abs, mul_one, mul_zero, center, sub_zero] using
              h 1 (by constructor <;> norm_num)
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
        have avg_bound (a : ℝ → ℝ) (C : ℝ) (ha : ∀ θ, |a θ| ≤ C) :
            |∫ θ in (0:ℝ)..Real.pi, w θ*a θ| ≤ C := by
          have h := intervalIntegral.norm_integral_le_of_norm_le
            (μ := MeasureTheory.volume) (f := fun θ => w θ*a θ) (g := fun θ => w θ*C) Real.pi_pos.le
            (Filter.Eventually.of_forall (fun θ _ => by
              simp only [Real.norm_eq_abs, abs_mul, abs_of_nonneg (wp θ)]
              exact mul_le_mul_of_nonneg_left (ha θ) (wp θ)))
            ((cw.mul continuous_const).intervalIntegrable 0 Real.pi)
          simpa only [Real.norm_eq_abs, intervalIntegral.integral_mul_const, mass, one_mul] using h
        have yd (r z : ℝ) : HasDerivAt (Y r)
            ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*B (r*Real.cos θ) z)) z := by
          have h := under_integral
            (fun z θ : ℝ => (Real.sin θ)^2*q (r*Real.cos θ) z)
            (fun z θ : ℝ => (Real.sin θ)^2*B (r*Real.cos θ) z) (smooth0 r)
            (fun z θ => by simpa only [hB] using (dz0 (r*Real.cos θ) z).const_mul ((Real.sin θ)^2)) z
          simpa only [Y] using h.const_mul (2/Real.pi)
        have Urep (r z : ℝ) : U r z =
            -((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*B (r*Real.cos θ) z)) := by
          dsimp [U]
          rw [(yd r z).deriv]
        have smoothB (z : ℝ) : ContDiff ℝ 1
            (Function.uncurry (fun r θ : ℝ => (Real.sin θ)^2*B (r*Real.cos θ) z)) := by
          have hs : ContDiff ℝ 1 (fun p : ℝ × ℝ => (Real.sin p.2)^2) := by fun_prop
          have hr : ContDiff ℝ 1 (fun p : ℝ × ℝ => p.1*Real.cos p.2) := by fun_prop
          have hw : ContDiff ℝ 1
              (fun p : ℝ × ℝ => ((p.1*Real.cos p.2:ℝ):ℂ)+(z:ℂ)*Complex.I) := by
            simpa only [Function.comp_def, Complex.ofRealCLM_apply] using!
              (Complex.ofRealCLM.contDiff.comp hr).add
                (show ContDiff ℝ 1 (fun _ : ℝ × ℝ => (z:ℂ)*Complex.I) from contDiff_const)
          have hp : ContDiff ℝ 1 P1 := by dsimp [P1, E]; fun_prop
          have hi : ContDiff ℝ 1 (fun _ : ℝ × ℝ => Complex.I) := contDiff_const
          have hg := (hp.comp hw).mul hi
          simpa only [Function.uncurry, Function.comp_def, hB, Complex.reCLM_apply] using!
            hs.mul (Complex.reCLM.contDiff.comp hg)
        have dU (r z : ℝ) : HasDerivAt (fun t : ℝ => U t z)
            (-((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*Q (r*Real.cos θ) z))) r := by
          as_aux_lemma =>
            have h := under_integral
              (fun r θ : ℝ => (Real.sin θ)^2*B (r*Real.cos θ) z)
              (fun r θ : ℝ => (Real.sin θ)^2*Real.cos θ*Q (r*Real.cos θ) z) (smoothB z)
              (fun r θ => by
                simpa only [hQ, one_mul, mul_one, Function.comp_def, id_eq, Pi.mul_apply, mul_comm, mul_left_comm, mul_assoc] using
                  ((dB (r*Real.cos θ) z).comp r ((hasDerivAt_id r).mul_const (Real.cos θ))).const_mul ((Real.sin θ)^2)) r
            have he : (fun t : ℝ => U t z) =
                fun t => -((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*B (t*Real.cos θ) z)) :=
              funext (fun t => Urep t z)
            rw [he]
            exact (h.const_mul (2/Real.pi)).neg
        have rep (r z : ℝ) : deriv (fun t : ℝ => U t z) r =
            -(∫ θ in (0:ℝ)..Real.pi, w θ*(Real.cos θ*Q (r*Real.cos θ) z)) := by
          rw [(dU r z).deriv]
          simp only [w, mul_assoc, intervalIntegral.integral_const_mul]
        refine ⟨mixed_order, center, q_bounds, (fun r z => (dU r z).deriv), ?_⟩
        intro r z hr hb
        rw [rep, abs_neg]
        apply avg_bound
        intro θ
        have hc : |r*Real.cos θ| ≤ r := by
          rw [abs_mul, abs_of_nonneg hr]
          exact mul_le_of_le_one_right hr (Real.abs_cos_le_one θ)
        have hq := (q_bounds (r*Real.cos θ) z (hc.trans hb)).2
        have hq' : |Q (r*Real.cos θ) z| ≤ r*R z :=
          hq.trans (mul_le_mul_of_nonneg_right hc (Rp z))
        rw [abs_mul]
        calc
          _ ≤ 1*(r*R z) := mul_le_mul (Real.abs_cos_le_one θ) hq' (abs_nonneg _) (by norm_num)
          _ = _ := one_mul _
end BRKWorkspace
