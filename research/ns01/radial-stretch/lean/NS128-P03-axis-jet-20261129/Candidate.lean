import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
    as_aux_lemma =>
      let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
      let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
      let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
      let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
      change ContDiff ℝ N (Function.uncurry Y) ∧
        (∀ r z : ℝ, Y (-r) z = Y r z ∧ Y r (-z) = Y r z) ∧
        (∀ z : ℝ, Y 0 z = Real.exp (-(z^2)) ∧
         HasDerivAt (fun r : ℝ => Y r z) 0 0 ∧
         HasDerivAt (fun r : ℝ => deriv (fun t : ℝ => Y t z) r) (H z/4) 0) ∧
        (∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
         (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
         (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
         let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
         ContDiff ℝ N (Function.uncurry y) ∧
         (∀ r z : ℝ, y (-r) z = y r z ∧ y r (-z) = y r z) ∧
         (∀ r z : ℝ, 2 ≤ |r| → y r z = 0) ∧
         (∀ z : ℝ,
          y 0 z = Real.exp (-(z^2)) ∧
          deriv (y 0) z = -2*z*Real.exp (-(z^2)) ∧
          iteratedDeriv 2 (y 0) z = -H z ∧
          deriv (fun r : ℝ => y r z) 0 = 0 ∧
          HasDerivAt (fun r : ℝ => deriv (fun t : ℝ => y t z) r) (H z/4) 0 ∧
          Filter.Tendsto (fun r : ℝ => deriv (fun t : ℝ => y t z) r / r)
           (nhdsWithin 0 ({0}ᶜ : Set ℝ)) (nhds (H z/4)) ∧
          iteratedDeriv 2 (y 0) z + 4*deriv (fun r : ℝ => deriv (fun t : ℝ => y t z) r) 0 = 0) ∧
         deriv (y 0) 1 ≠ 0)
      have qreal (s z : ℝ) : q s z = Real.exp (s^2-z^2)*Real.cos (2*s*z) := by
        have hr : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).re = s^2-z^2 := by
          simp only [pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
            Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
          ring
        have hi : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).im = 2*s*z := by
          simp only [pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
            Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
          ring
        dsimp [q]
        rw [Complex.exp_re, hr, hi]
      have q0 (z : ℝ) : q 0 z = Real.exp (-(z^2)) := by
        rw [qreal]
        simp
      have qe (s z : ℝ) : q (-s) z = q s z := by
        simp only [qreal, neg_sq, mul_neg, neg_mul, Real.cos_neg]
      have qez (s z : ℝ) : q s (-z) = q s z := by
        simp only [qreal, neg_sq, mul_neg, Real.cos_neg]
      have cfull : ContDiff ℝ N (fun p : (ℝ × ℝ) × ℝ =>
          (Real.sin p.2)^2*Real.exp ((p.1.1*Real.cos p.2)^2-p.1.2^2)*Real.cos (2*(p.1.1*Real.cos p.2)*p.1.2)) := by
        dsimp [N]
        fun_prop
      have cy : ContDiff ℝ N (Function.uncurry Y) := by
        have ci : ContDiff ℝ N (fun x : ℝ × ℝ =>
            ∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.exp ((x.1*Real.cos θ)^2-x.2^2)*Real.cos (2*(x.1*Real.cos θ)*x.2)) :=
          cfull.parametric_intervalIntegral (μ := MeasureTheory.volume) (a := (0:ℝ)) (b := Real.pi)
        simpa only [Function.uncurry, Y, qreal, mul_assoc] using!
          (contDiff_const : ContDiff ℝ N (fun _ : ℝ × ℝ => (2/Real.pi))).mul ci
      have ye (r z : ℝ) : Y (-r) z = Y r z ∧ Y r (-z) = Y r z := by
        constructor
        · dsimp [Y]
          simp_rw [neg_mul, qe]
        · dsimp [Y]
          simp_rw [qez]
      have mass : (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2) = 1 := by
        rw [integral_sin_sq]
        simp only [Real.sin_zero, Real.cos_zero, Real.sin_pi, Real.cos_pi, zero_mul, mul_zero, sub_zero, zero_sub, neg_zero, zero_add]
        field_simp [Real.pi_ne_zero]
      have mass2 : (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2) = (1/4:ℝ) := by
        rw [integral_sin_sq_mul_cos_sq]
        have hs : Real.sin (4*Real.pi) = 0 := by
          rw [show 4*Real.pi = (Real.pi+Real.pi)+(Real.pi+Real.pi) by ring]
          norm_num [Real.sin_add, Real.cos_add]
        rw [hs]
        simp only [mul_zero, Real.sin_zero, sub_zero]
        field_simp [Real.pi_ne_zero]
        ring
      have y0 (z : ℝ) : Y 0 z = Real.exp (-(z^2)) := by
        dsimp [Y]
        simp_rw [zero_mul, q0]
        rw [intervalIntegral.integral_mul_const, ← mul_assoc, mass, one_mul]
      let S : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*(2*s*Real.cos (2*s*z)-2*z*Real.sin (2*s*z))
      let T : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*((2+4*s^2-4*z^2)*Real.cos (2*s*z)-8*s*z*Real.sin (2*s*z))
      have de (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.exp (t^2-z^2)) (2*s*Real.exp (s^2-z^2)) s := by
        have hp : HasDerivAt (fun t : ℝ => t^2-z^2) (2*s) s := by
          convert ((hasDerivAt_id s).pow 2).sub_const (z^2) using 1 <;>
            (try ext t) <;> (try simp only [Pi.pow_apply, Pi.neg_apply, id_eq]) <;> ring
        convert hp.exp using 1 <;> ring
      have ha (s z : ℝ) : HasDerivAt (fun t : ℝ => 2*t*z) (2*z) s := by
        convert ((hasDerivAt_id s).const_mul 2).mul_const z using 1 <;>
          (try ext t) <;> (try simp only [id_eq]) <;> ring
      have dc (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.cos (2*t*z)) (-Real.sin (2*s*z)*(2*z)) s :=
        (ha s z).cos
      have ds (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.sin (2*t*z)) (Real.cos (2*s*z)*(2*z)) s :=
        (ha s z).sin
      have dq (s z : ℝ) : HasDerivAt (fun t : ℝ => q t z) (S s z) s := by
        simp_rw [qreal]
        convert (de s z).mul (dc s z) using 1 <;> dsimp [S] <;> ring
      have dS (s z : ℝ) : HasDerivAt (fun t : ℝ => S t z) (T s z) s := by
        have hb := (((hasDerivAt_id s).const_mul 2).mul (dc s z)).sub ((ds s z).const_mul (2*z))
        convert (de s z).mul hb using 1 <;> (try ext t) <;> dsimp [S, T] <;> ring
      have S0 (z : ℝ) : S 0 z = 0 := by simp [S]
      have T0 (z : ℝ) : T 0 z = H z := by simp [T, H, mul_comm]
      have under (f g : ℝ → ℝ → ℝ)
          (hf : ContDiff ℝ 1 (Function.uncurry f))
          (hfg : ∀ x θ : ℝ, HasDerivAt (fun t => f t θ) (g x θ) x)
          (x : ℝ) : HasDerivAt (fun t => ∫ θ in (0:ℝ)..Real.pi, f t θ)
            (∫ θ in (0:ℝ)..Real.pi, g x θ) x := by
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
      have hm (r c : ℝ) : HasDerivAt (fun t : ℝ => t*c) c r := by
        convert (hasDerivAt_id r).mul_const c using 1 <;> (try ext t) <;>
          (try simp only [id_eq]) <;> ring
      let I : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z)
      have dy (r z : ℝ) : HasDerivAt (fun t : ℝ => Y t z) (I r z) r := by
        have hc : ContDiff ℝ 1 (Function.uncurry (fun r θ : ℝ => (Real.sin θ)^2*q (r*Real.cos θ) z)) := by
          try dsimp only [Function.uncurry]
          simp_rw [qreal]
          fun_prop
        have hd := under (fun r θ : ℝ => (Real.sin θ)^2*q (r*Real.cos θ) z)
          (fun r θ : ℝ => (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z) hc
          (fun r θ => by
            convert ((dq (r*Real.cos θ) z).comp r (hm r (Real.cos θ))).const_mul ((Real.sin θ)^2) using 1 <;> (try ext t) <;> (try simp only [Function.comp_def, id_eq]) <;> ring) r
        simpa only [Y, I] using hd.const_mul (2/Real.pi)
      have yr (z : ℝ) : (fun r : ℝ => deriv (fun t : ℝ => Y t z) r) = fun r => I r z :=
        funext (fun r => (dy r z).deriv)
      have dI (r z : ℝ) : HasDerivAt (fun t : ℝ => I t z)
          ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z)) r := by
        have hc : ContDiff ℝ 1 (Function.uncurry (fun r θ : ℝ => (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z)) := by
          try dsimp [Function.uncurry, S]
          fun_prop
        have hd := under (fun r θ : ℝ => (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z)
          (fun r θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z) hc
          (fun r θ => by
            convert ((dS (r*Real.cos θ) z).comp r (hm r (Real.cos θ))).const_mul ((Real.sin θ)^2*Real.cos θ) using 1 <;> (try ext t) <;> (try dsimp only [Function.comp_def]) <;> ring) r
        exact hd.const_mul (2/Real.pi)
      have axis1 (z : ℝ) : HasDerivAt (fun r : ℝ => Y r z) 0 0 := by
        simpa only [I, zero_mul, S0, mul_zero, intervalIntegral.integral_zero] using dy 0 z
      have axis2 (z : ℝ) : HasDerivAt (fun r : ℝ => deriv (fun t : ℝ => Y t z) r) (H z/4) 0 := by
        rw [yr]
        have hh := dI 0 z
        simp only [zero_mul, T0] at hh
        rw [intervalIntegral.integral_mul_const, ← mul_assoc, mass2] at hh
        convert hh using 1 <;> ring
      have da (z : ℝ) : HasDerivAt (fun t : ℝ => Real.exp (-(t^2))) (-2*z*Real.exp (-(z^2))) z := by
        have hp : HasDerivAt (fun t : ℝ => -(t^2)) (-2*z) z := by
          convert ((hasDerivAt_id z).pow 2).neg using 1 <;> (try ext t) <;>
            (try simp only [Pi.pow_apply, Pi.neg_apply, id_eq]) <;> ring
        convert hp.exp using 1 <;> ring
      have db (z : ℝ) : HasDerivAt (fun t : ℝ => -2*t*Real.exp (-(t^2))) (-H z) z := by
        convert ((hasDerivAt_id z).const_mul (-2)).mul (da z) using 1 <;> (try ext t) <;> dsimp [H] <;> ring
      refine ⟨cy, ye, (fun z => ⟨y0 z, axis1 z, axis2 z⟩), ?_⟩
      intro ρ hρ heven hinner houter
      let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
      change ContDiff ℝ N (Function.uncurry y) ∧ _
      have cρ : ContDiff ℝ N (fun p : ℝ × ℝ => ρ p.1) := hρ.comp contDiff_fst
      have cycut : ContDiff ℝ N (Function.uncurry y) := by simpa using! cρ.mul cy
      have ycut0 : y 0 = fun z : ℝ => Real.exp (-(z^2)) := by
        funext z
        simp only [y, hinner 0 (by norm_num), one_mul, y0]
      have dzcut (z : ℝ) : deriv (y 0) z = -2*z*Real.exp (-(z^2)) := by
        rw [ycut0]
        exact (da z).deriv
      have dzzcut (z : ℝ) : iteratedDeriv 2 (y 0) z = -H z := by
        rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one]
        have hh : deriv (y 0) = fun z : ℝ => -2*z*Real.exp (-(z^2)) := funext dzcut
        rw [hh]
        exact (db z).deriv
      refine ⟨cycut, ?_, ?_, ?_, ?_⟩
      · intro r z
        constructor
        · simp only [y, heven r, (ye r z).1]
        · simp only [y, (ye r z).2]
      · intro r z hr
        simp only [y, houter r hr, zero_mul]
      · intro z
        have hloc : (fun r : ℝ => y r z) =ᶠ[nhds 0] (fun r : ℝ => Y r z) := by
          apply Metric.eventually_nhds_iff.mpr
          refine ⟨1, by norm_num, ?_⟩
          intro r hr
          have ha : |r| < 1 := by simpa [Real.dist_eq] using hr
          simp only [y, hinner r ha.le, one_mul]
        have h1 : HasDerivAt (fun r : ℝ => y r z) 0 0 := (axis1 z).congr_of_eventuallyEq hloc
        have h2 : HasDerivAt (fun r : ℝ => deriv (fun t : ℝ => y t z) r) (H z/4) 0 :=
          (axis2 z).congr_of_eventuallyEq hloc.deriv
        refine ⟨congrFun ycut0 z, dzcut z, dzzcut z, h1.deriv, h2, ?_, ?_⟩
        · have ht := h2.tendsto_slope_zero
          simpa only [zero_add, h1.deriv, sub_zero, smul_eq_mul, div_eq_mul_inv, mul_comm] using ht
        · rw [dzzcut, h2.deriv]
          ring
      · rw [dzcut]
        exact ne_of_lt (mul_neg_of_neg_of_pos (by norm_num : (-2:ℝ)*1 < 0) (Real.exp_pos _))
end BRKWorkspace
