import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
    as_aux_lemma =>
      let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
      let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
      let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
      let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
       iteratedDeriv 2 (fun t : ℝ => f t z) r +
       (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z
      change ∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
      (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
      (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
      let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
      let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
      let D : ℝ × ℝ → ℝ := fun p => deriv (Ω p.1) p.2
      let W : ℝ × ℝ → ℝ := fun p => if 0 < p.1 then p.1*(D p)^2 else 0
      ContinuousOn D {p : ℝ × ℝ | 0 < p.1} ∧
      (∀ r z : ℝ, 0 < r → (r < 1 ∨ 2 < r) → D (r,z) = 0) ∧
      (∃ C : ℝ, 0 ≤ C ∧ ∀ r z : ℝ, 1 ≤ r → r ≤ 2 →
       |D (r,z)| ≤ C*(1+z^2)*Real.exp (4-z^2)) ∧
      MeasureTheory.Integrable W (MeasureTheory.volume.prod MeasureTheory.volume) ∧
      0 < ∫ p : ℝ × ℝ, W p ∂(MeasureTheory.volume.prod MeasureTheory.volume)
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
      have mass2 : (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2) = (1/4:ℝ) := by
        rw [integral_sin_sq_mul_cos_sq]
        have hs : Real.sin (4*Real.pi) = 0 := by
          rw [show 4*Real.pi = (Real.pi+Real.pi)+(Real.pi+Real.pi) by ring]
          norm_num [Real.sin_add, Real.cos_add]
        rw [hs]
        simp only [mul_zero, Real.sin_zero, sub_zero]
        field_simp [Real.pi_ne_zero]
        ring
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
      have under (f g : ℝ → ℝ → ℝ)
          (hf : ContDiff ℝ 1 (Function.uncurry f))
          (hfg : ∀ x θ : ℝ, HasDerivAt (fun t => f t θ) (g x θ) x)
          (x : ℝ) : HasDerivAt (fun t => ∫ θ in (0:ℝ)..Real.pi, f t θ)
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
          simpa using! hd.hasDerivAt
      have hm (r c : ℝ) : HasDerivAt (fun t : ℝ => t*c) c r := by
        convert (hasDerivAt_id r).mul_const c using 1 <;> (try ext t) <;>
          (try simp only [id_eq]) <;> ring
      have sQ : ContDiff ℝ 1 (fun p : ℝ × ℝ => Real.exp (p.1^2-p.2^2)*Real.cos (2*p.1*p.2)) := by
        as_aux_lemma => fun_prop
      have sS : ContDiff ℝ 1 (fun p : ℝ × ℝ => Real.exp (p.1^2-p.2^2)*(2*p.1*Real.cos (2*p.1*p.2)-2*p.2*Real.sin (2*p.1*p.2))) := by
        as_aux_lemma => fun_prop
      have sZ : ContDiff ℝ 1 (fun p : ℝ × ℝ => Real.exp (p.1^2-p.2^2)*(-2*p.2*Real.cos (2*p.1*p.2)-2*p.1*Real.sin (2*p.1*p.2))) := by
        as_aux_lemma => fun_prop
      have angleR (z : ℝ) : ContDiff ℝ 1 (fun p : ℝ × ℝ => (p.1*Real.cos p.2,z)) := by
        as_aux_lemma => fun_prop
      have angleZ (r : ℝ) : ContDiff ℝ 1 (fun p : ℝ × ℝ => (r*Real.cos p.2,p.1)) := by
        as_aux_lemma => fun_prop
      have radialCalc (f g : ℝ → ℝ → ℝ) (w : ℝ → ℝ)
          (hf : ContDiff ℝ 1 (Function.uncurry f)) (hw : ContDiff ℝ 1 w)
          (hfg : ∀ s z : ℝ, HasDerivAt (fun t : ℝ => f t z) (g s z) s)
          (r z : ℝ) : HasDerivAt
          (fun t : ℝ => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, w θ*f (t*Real.cos θ) z))
          ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, w θ*Real.cos θ*g (r*Real.cos θ) z)) r := by
        as_aux_lemma =>
          have hc : ContDiff ℝ 1 (Function.uncurry (fun r θ : ℝ => w θ*f (r*Real.cos θ) z)) := by
            simpa only [Function.uncurry, Function.comp_def] using!
              (hw.comp contDiff_snd).mul (hf.comp (angleR z))
          have hd := under (fun r θ : ℝ => w θ*f (r*Real.cos θ) z)
            (fun r θ : ℝ => w θ*Real.cos θ*g (r*Real.cos θ) z) hc
            (fun r θ => by
              have hh : HasDerivAt (fun t : ℝ => w θ*f (t*Real.cos θ) z)
                  (w θ*(g (r*Real.cos θ) z*Real.cos θ)) r := by
                have hc : HasDerivAt (fun t : ℝ => f (t*Real.cos θ) z)
                    (g (r*Real.cos θ) z*Real.cos θ) r := by
                  simpa only [Function.comp_def] using!
                    HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ)
                      (h₂ := fun t : ℝ => f t z) (h := fun t : ℝ => t*Real.cos θ)
                      r (hfg (r*Real.cos θ) z) (hm r (Real.cos θ))
                exact hc.const_mul (w θ)
              exact hh.congr_deriv (by ring)) r
          exact hd.const_mul (2/Real.pi)
      have axialCalc (f g : ℝ → ℝ → ℝ) (w : ℝ → ℝ)
          (hf : ContDiff ℝ 1 (Function.uncurry f)) (hw : ContDiff ℝ 1 w)
          (hfg : ∀ s z : ℝ, HasDerivAt (f s) (g s z) z)
          (r z : ℝ) : HasDerivAt
          (fun t : ℝ => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, w θ*f (r*Real.cos θ) t))
          ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, w θ*g (r*Real.cos θ) z)) z := by
        as_aux_lemma =>
          have hc : ContDiff ℝ 1 (Function.uncurry (fun z θ : ℝ => w θ*f (r*Real.cos θ) z)) := by
            simpa only [Function.uncurry, Function.comp_def] using!
              (hw.comp contDiff_snd).mul (hf.comp (angleZ r))
          have hh := under (fun z θ : ℝ => w θ*f (r*Real.cos θ) z)
            (fun z θ : ℝ => w θ*g (r*Real.cos θ) z) hc
            (fun z θ => (hfg (r*Real.cos θ) z).const_mul (w θ)) z
          exact hh.const_mul (2/Real.pi)
      have smoothQ : ContDiff ℝ 1 (Function.uncurry q) := by
        have hq : Function.uncurry q = (fun p : ℝ × ℝ => Real.exp (p.1^2-p.2^2)*Real.cos (2*p.1*p.2)) := by
          funext p
          exact qreal p.1 p.2
        rw [hq]
        exact sQ
      have smoothS : ContDiff ℝ 1 (Function.uncurry S) := by
        simpa only [Function.uncurry, S] using! sS
      have smoothW0 : ContDiff ℝ 1 (fun θ : ℝ => (Real.sin θ)^2) := by
        as_aux_lemma => fun_prop
      have smoothW1 : ContDiff ℝ 1 (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ) := by
        as_aux_lemma => fun_prop
      let I : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z)
      have dy (r z : ℝ) : HasDerivAt (fun t : ℝ => Y t z) (I r z) r := by
        simpa only [Y, I] using! radialCalc q S (fun θ : ℝ => (Real.sin θ)^2) smoothQ smoothW0 dq r z
      have yr (z : ℝ) : deriv (fun t : ℝ => Y t z) = fun r => I r z :=
        funext (fun r => (dy r z).deriv)
      have dI (r z : ℝ) : HasDerivAt (fun t : ℝ => I t z)
          ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z)) r := by
        simpa only [I, pow_two, mul_assoc] using! radialCalc S T (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ) smoothS smoothW1 dS r z
      let Z : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*(-2*z*Real.cos (2*s*z)-2*s*Real.sin (2*s*z))
      have smoothZ : ContDiff ℝ 1 (Function.uncurry Z) := by
        simpa only [Function.uncurry, Z] using! sZ
      have dez (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.exp (s^2-t^2)) (-2*z*Real.exp (s^2-z^2)) z := by
        have hp : HasDerivAt (fun t : ℝ => s^2-t^2) (-2*z) z := by
          convert ((hasDerivAt_id z).pow 2).const_sub (s^2) using 1 <;>
            (try ext t) <;> (try simp only [Pi.pow_apply, id_eq]) <;> ring
        convert hp.exp using 1 <;> ring
      have haz (s z : ℝ) : HasDerivAt (fun t : ℝ => 2*s*t) (2*s) z := by
        convert (hasDerivAt_id z).const_mul (2*s) using 1 <;>
          (try ext t) <;> (try simp only [id_eq]) <;> ring
      have dcz (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.cos (2*s*t)) (-Real.sin (2*s*z)*(2*s)) z :=
        (haz s z).cos
      have dsz (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.sin (2*s*t)) (Real.cos (2*s*z)*(2*s)) z :=
        (haz s z).sin
      have dqz (s z : ℝ) : HasDerivAt (q s) (Z s z) z := by
        have heq : q s = fun t : ℝ => Real.exp (s^2-t^2)*Real.cos (2*s*t) := funext (qreal s)
        rw [heq]
        convert (dez s z).mul (dcz s z) using 1 <;> dsimp [Z] <;> ring
      have dZ (s z : ℝ) : HasDerivAt (Z s) (-T s z) z := by
        have hb := (((hasDerivAt_id z).const_mul (-2)).mul (dcz s z)).sub ((dsz s z).const_mul (2*s))
        convert (dez s z).mul hb using 1 <;> (try ext t) <;> dsimp [Z, T] <;> ring
      let J : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Z (r*Real.cos θ) z)
      let R2 : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z)
      let Z2 : ℝ → ℝ → ℝ := fun r z => -(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*T (r*Real.cos θ) z)
      have dzY (r z : ℝ) : HasDerivAt (Y r) (J r z) z := by
        simpa only [Y, J] using! axialCalc q Z (fun θ : ℝ => (Real.sin θ)^2) smoothQ smoothW0 dqz r z
      have yz (r : ℝ) : deriv (Y r) = J r := funext (fun z => (dzY r z).deriv)
      have dJ (r z : ℝ) : HasDerivAt (J r) (Z2 r z) z := by
        simpa only [J, Z2, mul_neg, intervalIntegral.integral_neg, neg_mul] using!
          axialCalc Z (fun s z : ℝ => -T s z) (fun θ : ℝ => (Real.sin θ)^2) smoothZ smoothW0 dZ r z
      have yrr (r z : ℝ) : iteratedDeriv 2 (fun t : ℝ => Y t z) r = R2 r z := by
        rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one, yr]
        exact (dI r z).deriv
      have yzz (r z : ℝ) : iteratedDeriv 2 (Y r) z = Z2 r z := by
        rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one, yz]
        exact (dJ r z).deriv
      have cS (r z : ℝ) : Continuous (fun θ : ℝ => S (r*Real.cos θ) z) := by dsimp [S]; fun_prop
      have cT (r z : ℝ) : Continuous (fun θ : ℝ => T (r*Real.cos θ) z) := by dsimp [T]; fun_prop
      have angularCalc (f g : ℝ → ℝ) (df : ∀ s : ℝ, HasDerivAt f (g s) s)
          (cf : Continuous f) (cg : Continuous g) (r : ℝ) :
          r*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^4*g (r*Real.cos θ)) =
          3*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ)) := by
        as_aux_lemma =>
          let G : ℝ → ℝ := fun θ => (Real.sin θ)^3*f (r*Real.cos θ)
          let Gp : ℝ → ℝ := fun θ => 3*((Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ))-r*((Real.sin θ)^4*g (r*Real.cos θ))
          have hd (θ : ℝ) : HasDerivAt G (Gp θ) θ := by
            have ht : HasDerivAt (fun t : ℝ => r*Real.cos t) (r*(-Real.sin θ)) θ :=
              (Real.hasDerivAt_cos θ).const_mul r
            have hc : HasDerivAt (fun t : ℝ => f (r*Real.cos t))
                (g (r*Real.cos θ)*(r*(-Real.sin θ))) θ := by
              simpa only [Function.comp_def] using!
                HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := f) (h := fun t : ℝ => r*Real.cos t)
                  θ (df (r*Real.cos θ)) ht
            have hh := ((Real.hasDerivAt_sin θ).pow 3).mul hc
            apply hh.congr_deriv
            dsimp only [Gp, Pi.pow_apply]
            ring
          have ci1 : IntervalIntegrable (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ)) MeasureTheory.volume 0 Real.pi := by
            apply Continuous.intervalIntegrable
            exact ((Real.continuous_sin.pow 2).mul Real.continuous_cos).mul (cf.comp (continuous_const.mul Real.continuous_cos))
          have ci4 : IntervalIntegrable (fun θ : ℝ => (Real.sin θ)^4*g (r*Real.cos θ)) MeasureTheory.volume 0 Real.pi := by
            exact ((Real.continuous_sin.pow 4).mul (cg.comp (continuous_const.mul Real.continuous_cos))).intervalIntegrable _ _
          have hgp : IntervalIntegrable Gp MeasureTheory.volume 0 Real.pi := (ci1.const_mul 3).sub (ci4.const_mul r)
          have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun θ _ => hd θ) hgp
          have he : G Real.pi-G 0 = 0 := by simp [G]
          rw [he] at hh
          change (∫ θ in (0:ℝ)..Real.pi, 3*((Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ))-r*((Real.sin θ)^4*g (r*Real.cos θ))) = 0 at hh
          rw [intervalIntegral.integral_sub (ci1.const_mul _) (ci4.const_mul _),
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at hh
          linarith
      have angular (r z : ℝ) :
          r*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^4*T (r*Real.cos θ) z) =
          3*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z) := by
        exact angularCalc (fun s : ℝ => S s z) (fun s : ℝ => T s z) (fun s => dS s z)
          (by dsimp [S]; fun_prop) (by dsimp [T]; fun_prop) r
      have harmonic (r z : ℝ) (hr : 0 < r) : L5 Y r z = 0 := by
        have ci2 : IntervalIntegrable (fun θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z) MeasureTheory.volume 0 Real.pi :=
          (((Real.continuous_sin.pow 2).mul (Real.continuous_cos.pow 2)).mul (cT r z)).intervalIntegrable _ _
        have ci0 : IntervalIntegrable (fun θ : ℝ => (Real.sin θ)^2*T (r*Real.cos θ) z) MeasureTheory.volume 0 Real.pi :=
          ((Real.continuous_sin.pow 2).mul (cT r z)).intervalIntegrable _ _
        have hp (θ : ℝ) :
            (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z-(Real.sin θ)^2*T (r*Real.cos θ) z = -((Real.sin θ)^4*T (r*Real.cos θ) z) := by
          have hc : (Real.cos θ)^2 = 1-(Real.sin θ)^2 := by nlinarith [Real.sin_sq_add_cos_sq θ]
          rw [hc]
          ring
        have he :
            (∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z)-
            (∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*T (r*Real.cos θ) z) =
            -(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^4*T (r*Real.cos θ) z) := by
          rw [← intervalIntegral.integral_sub ci2 ci0]
          simp_rw [hp]
          exact intervalIntegral.integral_neg
        have he2 : R2 r z+Z2 r z = -(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^4*T (r*Real.cos θ) z) := by
          dsimp [R2, Z2]
          calc
            _ = (2/Real.pi)*((∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z)-(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*T (r*Real.cos θ) z)) := by ring
            _ = _ := by rw [he]; ring
        have hi4 : (∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^4*T (r*Real.cos θ) z) =
            (3/r)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z) := by
          have hh := angular r z
          calc
            _ = (3*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z))/r :=
              (eq_div_iff (ne_of_gt hr)).2 (by nlinarith only [hh])
            _ = _ := by ring
        dsimp [L5]
        rw [yrr, yzz, (dy r z).deriv]
        calc
          _ = (R2 r z+Z2 r z)+(3/r)*I r z := by ring
          _ = _ := by rw [he2, hi4]; dsimp [I]; ring
      have lower (r : ℝ) (hr : 0 ≤ r) : r/2 ≤ deriv (fun t : ℝ => Y t 0) r := by
        have rep : I r 0 = (2*r)*((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
            (Real.sin θ)^2*(Real.cos θ)^2*Real.exp ((r*Real.cos θ)^2))) := by
          have hf (θ : ℝ) : (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) 0 =
              (2*r)*((Real.sin θ)^2*(Real.cos θ)^2*Real.exp ((r*Real.cos θ)^2)) := by
            simp only [S, zero_pow, sub_zero, mul_zero, Real.cos_zero, Real.sin_zero, mul_one]
            ring
          dsimp [I]
          simp_rw [hf]
          rw [intervalIntegral.integral_const_mul]
          ring
        have cb : Continuous (fun θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^2) := by fun_prop
        have ce : Continuous (fun θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^2*Real.exp ((r*Real.cos θ)^2)) := by fun_prop
        have hh := intervalIntegral.integral_mono_on (μ := MeasureTheory.volume) (le_of_lt Real.pi_pos) (cb.intervalIntegrable _ _) (ce.intervalIntegrable _ _)
          (fun θ _ => by
            have he : (1:ℝ) ≤ Real.exp ((r*Real.cos θ)^2) := by
              simpa only [Real.exp_zero] using (Real.exp_le_exp.mpr (sq_nonneg (r*Real.cos θ)))
            simpa only [mul_one] using mul_le_mul_of_nonneg_left he (mul_nonneg (sq_nonneg (Real.sin θ)) (sq_nonneg (Real.cos θ))))
        have havg := mul_le_mul_of_nonneg_left hh (le_of_lt (div_pos (by norm_num : (0:ℝ)<2) Real.pi_pos))
        rw [mass2] at havg
        rw [(dy r 0).deriv, rep]
        calc
          r/2 = (2*r)*(1/4:ℝ) := by ring
          _ ≤ _ := mul_le_mul_of_nonneg_left havg (by positivity)
      have doubleProduct (f g h : ℝ → ℝ)
          (df : ∀ t : ℝ, HasDerivAt f (g t) t)
          (dg : ∀ t : ℝ, HasDerivAt g (h t) t)
          (ρ : ℝ → ℝ) (hρ : ContDiff ℝ 2 ρ) (r : ℝ) :
          iteratedDeriv 2 (fun t : ℝ => ρ t*f t) r =
          deriv (deriv ρ) r*f r+2*deriv ρ r*g r+ρ r*h r := by
        as_aux_lemma =>
          have hd : Differentiable ℝ ρ := hρ.differentiable (by norm_num)
          have hdd : Differentiable ℝ (deriv ρ) := hρ.differentiable_deriv_two
          have hp1 (t : ℝ) : HasDerivAt (fun x : ℝ => ρ x*f x)
              (deriv ρ t*f t+ρ t*g t) t := (hd t).hasDerivAt.mul (df t)
          have hp2 : HasDerivAt (fun t : ℝ => deriv ρ t*f t+ρ t*g t)
              (deriv (deriv ρ) r*f r+2*deriv ρ r*g r+ρ r*h r) r := by
            convert ((hdd r).hasDerivAt.mul (df r)).add ((hd r).hasDerivAt.mul (dg r)) using 1 <;>
              (try ext t) <;> (try dsimp only [Pi.mul_apply, Pi.add_apply]) <;> ring
          rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one,
            show deriv (fun t : ℝ => ρ t*f t) = fun t => deriv ρ t*f t+ρ t*g t from funext (fun t => (hp1 t).deriv)]
          exact hp2.deriv
      have product (ρ : ℝ → ℝ) (hρ : ContDiff ℝ 2 ρ) (r z : ℝ) (hr : 0 < r) :
          L5 (fun t w : ℝ => ρ t*Y t w) r z =
          (deriv (deriv ρ) r+(3/r)*deriv ρ r)*Y r z+
          2*deriv ρ r*deriv (fun t : ℝ => Y t z) r := by
        have hd : Differentiable ℝ ρ := hρ.differentiable (by norm_num)
        have hdd : Differentiable ℝ (deriv ρ) := hρ.differentiable_deriv_two
        have hp1 (t : ℝ) : HasDerivAt (fun x : ℝ => ρ x*Y x z)
            (deriv ρ t*Y t z+ρ t*I t z) t := (hd t).hasDerivAt.mul (dy t z)
        have prr : iteratedDeriv 2 (fun t : ℝ => ρ t*Y t z) r =
            deriv (deriv ρ) r*Y r z+2*deriv ρ r*I r z+ρ r*R2 r z :=
          doubleProduct (fun t : ℝ => Y t z) (fun t : ℝ => I t z) (fun t : ℝ => R2 t z)
            (fun t => dy t z) (fun t => dI t z) ρ hρ r
        have pzz : iteratedDeriv 2 (fun t : ℝ => ρ r*Y r t) z = ρ r*Z2 r z := by
          rw [iteratedDeriv_const_mul_field, yzz]
        have hh : R2 r z+(3/r)*I r z+Z2 r z = 0 := by
          simpa only [L5, yrr, yzz, (dy r z).deriv] using harmonic r z hr
        dsimp only [L5]
        rw [prr, pzz, (hp1 r).deriv, (dy r z).deriv]
        calc
          _ = ρ r*(R2 r z+(3/r)*I r z+Z2 r z)+
            (deriv (deriv ρ) r+(3/r)*deriv ρ r)*Y r z+2*deriv ρ r*I r z := by ring
          _ = _ := by rw [hh]; ring
      have critical (ρ : ℝ → ℝ) (hρ : ContDiff ℝ 2 ρ) (h0 : ρ 0 = 1)
          (hout : ∀ r : ℝ, 2 ≤ r → ρ r = 0) :
          ∃ r : ℝ, 0 < r ∧ r < 3 ∧ deriv ρ r < 0 ∧
          r*deriv (deriv ρ) r+3*deriv ρ r = 0 := by
        have hd : Differentiable ℝ ρ := hρ.differentiable (by norm_num)
        have hdd : Differentiable ℝ (deriv ρ) := hρ.differentiable_deriv_two
        have h3 : ρ 3 = 0 := hout 3 (by norm_num)
        have hloc : ρ =ᶠ[nhds 3] (fun _ : ℝ => 0) := by
          apply Metric.eventually_nhds_iff.mpr
          refine ⟨(1/2:ℝ), by norm_num, ?_⟩
          intro r hr
          have hh : |r-3| < (1/2:ℝ) := by simpa [Real.dist_eq] using hr
          exact hout r (by have ha := (abs_lt.mp hh).1; linarith)
        have d3 : deriv ρ 3 = 0 := by
          rw [hloc.deriv_eq]
          exact deriv_const 3 0
        let F : ℝ → ℝ := fun r => r^3*deriv ρ r
        have cF : Continuous F := (continuous_id.pow 3).mul (hρ.continuous_deriv (by norm_num))
        obtain ⟨s, hs, hds⟩ := exists_deriv_eq_slope ρ (show (0:ℝ)<3 by norm_num)
          hd.continuous.continuousOn hd.differentiableOn
        rw [h3, h0] at hds
        norm_num at hds
        have fsneg : F s < 0 := by
          dsimp [F]
          rw [hds]
          exact mul_neg_of_pos_of_neg (pow_pos hs.1 3) (by norm_num)
        obtain ⟨r, hr, hmin⟩ := isCompact_Icc.exists_isMinOn
          (show (Set.Icc (0:ℝ) 3).Nonempty from ⟨0, by constructor <;> norm_num⟩) cF.continuousOn
        have frneg : F r < 0 := lt_of_le_of_lt (hmin (Set.Ioo_subset_Icc_self hs)) fsneg
        have hr0 : r ≠ 0 := by
          intro hh
          rw [hh] at frneg
          simpa [F] using frneg
        have hr3 : r ≠ 3 := by
          intro hh
          rw [hh] at frneg
          simpa [F, d3] using frneg
        have hrpos : 0 < r := lt_of_le_of_ne hr.1 (Ne.symm hr0)
        have hrlt : r < 3 := lt_of_le_of_ne hr.2 hr3
        have hlocal : IsLocalMin F r := hmin.isLocalMin (Icc_mem_nhds hrpos hrlt)
        have dF : HasDerivAt F (3*r^2*deriv ρ r+r^3*deriv (deriv ρ) r) r := by
          convert (((hasDerivAt_id r).mul (hasDerivAt_id r)).mul (hasDerivAt_id r)).mul (hdd r).hasDerivAt using 1 <;> (try ext t) <;> dsimp [F] <;> ring
        have hz := hlocal.hasDerivAt_eq_zero dF
        have hp : r^2*(r*deriv (deriv ρ) r+3*deriv ρ r) = 0 := by
          calc
            _ = 3*r^2*deriv ρ r+r^3*deriv (deriv ρ) r := by ring
            _ = 0 := hz
        have hcrit : r*deriv (deriv ρ) r+3*deriv ρ r = 0 :=
          (mul_eq_zero.mp hp).resolve_left (pow_ne_zero 2 hr0)
        have drneg : deriv ρ r < 0 := by
          by_contra hn
          have hp0 := mul_nonneg (pow_nonneg hrpos.le 3) (le_of_not_gt hn)
          exact (not_le_of_gt frneg) hp0
        exact ⟨r, hrpos, hrlt, drneg, hcrit⟩
      have annular : ∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
          (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
          (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
          let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
          let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
          ∃ r : ℝ, 1 ≤ r ∧ r ≤ 2 ∧ deriv ρ r < 0 ∧
          r*deriv (deriv ρ) r+3*deriv ρ r = 0 ∧
          Ω r 0 = -2*deriv ρ r*deriv (fun t : ℝ => Y t 0) r ∧
          -r*deriv ρ r ≤ Ω r 0 ∧ 0 < Ω r 0 := by
        intro ρ hρ heven hinner houter
        let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
        let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
        change ∃ r : ℝ, 1 ≤ r ∧ r ≤ 2 ∧ deriv ρ r < 0 ∧
          r*deriv (deriv ρ) r+3*deriv ρ r = 0 ∧
          Ω r 0 = -2*deriv ρ r*deriv (fun t : ℝ => Y t 0) r ∧
          -r*deriv ρ r ≤ Ω r 0 ∧ 0 < Ω r 0
        have hρ2 : ContDiff ℝ 2 ρ := hρ.of_le (by simp [N])
        have hout (t : ℝ) (ht : 2 ≤ t) : ρ t = 0 := houter t (le_trans ht (le_abs_self t))
        obtain ⟨r, hr, hr3, hneg, hc⟩ := critical ρ hρ2 (hinner 0 (by norm_num)) hout
        have flat (a c : ℝ) (heq : ρ =ᶠ[nhds a] (fun _ : ℝ => c)) : deriv ρ a = 0 := by
          rw [heq.deriv_eq]
          exact deriv_const a c
        have hr1 : 1 ≤ r := by
          by_contra hn
          have ht : r < 1 := lt_of_not_ge hn
          have heq : ρ =ᶠ[nhds r] (fun _ : ℝ => 1) := by
            apply Metric.eventually_nhds_iff.mpr
            refine ⟨(1-r)/2, by linarith, ?_⟩
            intro t hdist
            have ha : |t-r| < (1-r)/2 := by simpa [Real.dist_eq] using hdist
            have hb : |t| ≤ |t-r|+r := by
              have hh := abs_add_le (t-r) r
              simpa only [sub_add_cancel, abs_of_pos hr] using hh
            exact hinner t (by linarith)
          have hz := flat r 1 heq
          linarith
        have hr2 : r ≤ 2 := by
          by_contra hn
          have ht : 2 < r := lt_of_not_ge hn
          have heq : ρ =ᶠ[nhds r] (fun _ : ℝ => 0) := by
            apply Metric.eventually_nhds_iff.mpr
            refine ⟨(r-2)/2, by linarith, ?_⟩
            intro t hdist
            have ha : |t-r| < (r-2)/2 := by simpa [Real.dist_eq] using hdist
            exact hout t (by have hh := (abs_lt.mp ha).1; linarith)
          have hz := flat r 0 heq
          linarith
        have hcoeff : deriv (deriv ρ) r+(3/r)*deriv ρ r = 0 := by
          calc
            _ = (r*deriv (deriv ρ) r+3*deriv ρ r)/r := by field_simp [ne_of_gt hr] <;> ring
            _ = 0 := by rw [hc, zero_div]
        have heq : Ω r 0 = -2*deriv ρ r*deriv (fun t : ℝ => Y t 0) r := by
          dsimp only [Ω, y]
          rw [product ρ hρ2 r 0 hr, hcoeff]
          ring
        have hbound : -r*deriv ρ r ≤ Ω r 0 := by
          rw [heq]
          have hh := mul_le_mul_of_nonneg_left (lower r hr.le) (show 0 ≤ -2*deriv ρ r by linarith)
          nlinarith only [hh]
        have hpos : 0 < -r*deriv ρ r := by
          simpa only [mul_neg, neg_mul] using mul_pos hr (neg_pos.mpr hneg)
        exact ⟨r, hr1, hr2, hneg, hc, heq, hbound, lt_of_lt_of_le hpos hbound⟩
      have avgConst (f : ℝ → ℝ) (M : ℝ) (h : ∀ θ : ℝ, |f θ| ≤ M) :
          |(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, f θ)| ≤ 2*M := by
        as_aux_lemma =>
          have hi := intervalIntegral.norm_integral_le_of_norm_le_const
            (a := (0:ℝ)) (b := Real.pi) (f := f) (C := M)
            (fun θ _ => by simpa only [Real.norm_eq_abs] using h θ)
          have hi' : |∫ θ in (0:ℝ)..Real.pi, f θ| ≤ M*Real.pi := by
            simpa only [Real.norm_eq_abs, sub_zero, abs_of_pos Real.pi_pos] using hi
          rw [abs_mul, abs_of_pos (div_pos (by norm_num : (0:ℝ)<2) Real.pi_pos)]
          calc
            _ ≤ (2/Real.pi)*(M*Real.pi) := mul_le_mul_of_nonneg_left hi' (by positivity)
            _ = 2*M := by field_simp [Real.pi_ne_zero]
      have trigSq (θ : ℝ) : (Real.sin θ)^2 ≤ 1 ∧ (Real.cos θ)^2 ≤ 1 := by
        constructor <;> nlinarith [Real.sin_sq_add_cos_sq θ, sq_nonneg (Real.sin θ), sq_nonneg (Real.cos θ)]
      have rcBound (r θ : ℝ) : |r*Real.cos θ| ≤ |r| := by
        rw [abs_mul]
        have hc := Real.abs_cos_le_one θ
        nlinarith [abs_nonneg r]
      have qBound (s r z : ℝ) (hs : |s| ≤ |r|) : |q s z| ≤ Real.exp (r^2-z^2) := by
        rw [qreal, abs_mul, abs_of_pos (Real.exp_pos _)]
        have he : Real.exp (s^2-z^2) ≤ Real.exp (r^2-z^2) :=
          Real.exp_le_exp.mpr (sub_le_sub_right (sq_le_sq.mpr hs) _)
        calc
          _ ≤ Real.exp (s^2-z^2)*1 := mul_le_mul_of_nonneg_left (Real.abs_cos_le_one _) (le_of_lt (Real.exp_pos _))
          _ ≤ Real.exp (r^2-z^2) := by simpa only [mul_one] using he
      have SBound (s r z : ℝ) (hs : |s| ≤ |r|) :
          |S s z| ≤ 2*(|r|+|z|)*Real.exp (r^2-z^2) := by
        have ha : |2*s*Real.cos (2*s*z)| ≤ 2*|s| := by
          rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2)]
          nlinarith [Real.abs_cos_le_one (2*s*z), abs_nonneg s]
        have hb : |2*z*Real.sin (2*s*z)| ≤ 2*|z| := by
          rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2)]
          nlinarith [Real.abs_sin_le_one (2*s*z), abs_nonneg z]
        have hab : |2*s*Real.cos (2*s*z)-2*z*Real.sin (2*s*z)| ≤ 2*(|r|+|z|) := by
          have hh := norm_sub_le (2*s*Real.cos (2*s*z)) (2*z*Real.sin (2*s*z))
          simp only [Real.norm_eq_abs] at hh
          linarith
        have he : Real.exp (s^2-z^2) ≤ Real.exp (r^2-z^2) :=
          Real.exp_le_exp.mpr (sub_le_sub_right (sq_le_sq.mpr hs) _)
        dsimp only [S]
        rw [abs_mul, abs_of_pos (Real.exp_pos _)]
        calc
          _ ≤ Real.exp (r^2-z^2)*(2*(|r|+|z|)) :=
            mul_le_mul he hab (abs_nonneg _) (le_of_lt (Real.exp_pos _))
          _ = _ := by ring
      have YBound (r z : ℝ) : |Y r z| ≤ 2*Real.exp (r^2-z^2) := by
        apply avgConst
        intro θ
        rw [abs_mul, abs_of_nonneg (sq_nonneg _)]
        calc
          _ ≤ 1*Real.exp (r^2-z^2) :=
            mul_le_mul (trigSq θ).1 (qBound (r*Real.cos θ) r z (rcBound r θ))
              (abs_nonneg _) (by norm_num)
          _ = _ := one_mul _
      have IBound (r z : ℝ) : |I r z| ≤ 4*(|r|+|z|)*Real.exp (r^2-z^2) := by
        have hw (θ : ℝ) : |(Real.sin θ)^2*Real.cos θ| ≤ 1 := by
          rw [abs_mul, abs_of_nonneg (sq_nonneg _)]
          calc
            _ ≤ 1*1 := mul_le_mul (trigSq θ).1 (Real.abs_cos_le_one θ) (abs_nonneg _) (by norm_num)
            _ = _ := by norm_num
        have hh := avgConst (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z)
          (2*(|r|+|z|)*Real.exp (r^2-z^2)) (fun θ => by
            rw [abs_mul]
            calc
              _ ≤ 1*(2*(|r|+|z|)*Real.exp (r^2-z^2)) :=
                mul_le_mul (hw θ) (SBound (r*Real.cos θ) r z (rcBound r θ)) (abs_nonneg _) (by norm_num)
              _ = _ := one_mul _)
        dsimp only [I]
        convert hh using 1 <;> ring
      have expDom (r z : ℝ) (hz : 1 ≤ z) : Real.exp (r^2-z^2) ≤ Real.exp (r^2)*Real.exp (-z) := by
        rw [← Real.exp_add]
        apply Real.exp_le_exp.mpr
        nlinarith
      have decay (r : ℝ) : Filter.Tendsto (Y r) Filter.atTop (nhds (0:ℝ)) ∧
          Filter.Tendsto (I r) Filter.atTop (nhds (0:ℝ)) := by
        have he := Real.tendsto_exp_neg_atTop_nhds_zero
        have hze : Filter.Tendsto (fun z : ℝ => z*Real.exp (-z)) Filter.atTop (nhds (0:ℝ)) := by
          simpa only [pow_one] using Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1
        have hy : Filter.Tendsto (fun z : ℝ => 2*Real.exp (r^2)*Real.exp (-z)) Filter.atTop (nhds (0:ℝ)) := by
          simpa only [mul_zero] using he.const_mul (2*Real.exp (r^2))
        have hi : Filter.Tendsto (fun z : ℝ => 4*Real.exp (r^2)*(|r| * Real.exp (-z)+z*Real.exp (-z))) Filter.atTop (nhds (0:ℝ)) := by
          simpa only [mul_zero, zero_add] using ((he.const_mul |r|).add hze).const_mul (4*Real.exp (r^2))
        constructor
        · apply squeeze_zero_norm' _ hy
          filter_upwards [Filter.eventually_ge_atTop (1:ℝ)] with z hz
          rw [Real.norm_eq_abs]
          calc
            _ ≤ 2*Real.exp (r^2-z^2) := YBound r z
            _ ≤ 2*(Real.exp (r^2)*Real.exp (-z)) := mul_le_mul_of_nonneg_left (expDom r z hz) (by norm_num)
            _ = _ := by ring
        · apply squeeze_zero_norm' _ hi
          filter_upwards [Filter.eventually_ge_atTop (1:ℝ)] with z hz
          have hz0 : 0 ≤ z := by linarith
          rw [Real.norm_eq_abs]
          calc
            _ ≤ 4*(|r|+|z|)*Real.exp (r^2-z^2) := IBound r z
            _ ≤ 4*(|r|+z)*(Real.exp (r^2)*Real.exp (-z)) := by
              rw [abs_of_nonneg hz0]
              exact mul_le_mul_of_nonneg_left (expDom r z hz) (by positivity)
            _ = _ := by ring
      let Q : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*((4*z^2-4*s^2-2)*Real.sin (2*s*z)-8*s*z*Real.cos (2*s*z))
      have dSz (s z : ℝ) : HasDerivAt (S s) (Q s z) z := by
        have hb := ((dcz s z).const_mul (2*s)).sub (((hasDerivAt_id z).const_mul 2).mul (dsz s z))
        convert (dez s z).mul hb using 1 <;> (try ext t) <;> dsimp [S, Q] <;> ring
      let K : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*Q (r*Real.cos θ) z)
      have dIz (r z : ℝ) : HasDerivAt (I r) (K r z) z := by
        simpa only [I, K] using! axialCalc S Q (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ) smoothS smoothW1 dSz r z
      have omegaEq (ρ : ℝ → ℝ) (hρ : ContDiff ℝ 2 ρ) (r : ℝ) (hr : 0 < r) :
          (fun z : ℝ => -L5 (fun t w : ℝ => ρ t*Y t w) r z) =
          (fun z : ℝ => -((deriv (deriv ρ) r+(3/r)*deriv ρ r)*Y r z+2*deriv ρ r*I r z)) := by
        funext z
        rw [product ρ hρ r z hr, (dy r z).deriv]
      have omegaDeriv (ρ : ℝ → ℝ) (hρ : ContDiff ℝ 2 ρ) (r z : ℝ) (hr : 0 < r) :
          HasDerivAt (fun w : ℝ => -L5 (fun t v : ℝ => ρ t*Y t v) r w)
            (-((deriv (deriv ρ) r+(3/r)*deriv ρ r)*J r z+2*deriv ρ r*K r z)) z := by
        rw [omegaEq ρ hρ r hr]
        exact (((dzY r z).const_mul (deriv (deriv ρ) r+(3/r)*deriv ρ r)).add
          ((dIz r z).const_mul (2*deriv ρ r))).neg
      have omegaDecay (ρ : ℝ → ℝ) (hρ : ContDiff ℝ 2 ρ) (r : ℝ) (hr : 0 < r) :
          Filter.Tendsto (fun z : ℝ => -L5 (fun t w : ℝ => ρ t*Y t w) r z) Filter.atTop (nhds (0:ℝ)) := by
        rw [omegaEq ρ hρ r hr]
        simpa only [mul_zero, zero_add, neg_zero] using!
          (((decay r).1.const_mul (deriv (deriv ρ) r+(3/r)*deriv ρ r)).add
            ((decay r).2.const_mul (2*deriv ρ r))).neg
      have negative : ∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
          (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) → (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
          let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
          let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
          ∃ r z : ℝ, 0 < r ∧ deriv (Ω r) z < 0 := by
        intro ρ hρ heven hinner houter
        let Ω : ℝ → ℝ → ℝ := fun r z => -L5 (fun t w : ℝ => ρ t*Y t w) r z
        have hρ2 : ContDiff ℝ 2 ρ := hρ.of_le (by simp [N])
        obtain ⟨r, hr1, hr2, hneg, hcrit, hidentity, hbound, hpos⟩ := annular ρ hρ heven hinner houter
        have hr : 0 < r := lt_of_lt_of_le (by norm_num : (0:ℝ)<1) hr1
        have hd : Differentiable ℝ (Ω r) := fun z => (omegaDeriv ρ hρ2 r z hr).differentiableAt
        have he : ∀ᶠ Z : ℝ in Filter.atTop, Ω r Z < Ω r 0/2 :=
          (omegaDecay ρ hρ2 r hr).eventually (gt_mem_nhds (by linarith : (0:ℝ) < Ω r 0/2))
        obtain ⟨Z, hsmall, hZ⟩ := (he.and (Filter.eventually_gt_atTop (0:ℝ))).exists
        obtain ⟨z, hz, hslope⟩ := exists_deriv_eq_slope (Ω r) hZ hd.continuous.continuousOn hd.differentiableOn
        rw [sub_zero] at hslope
        refine ⟨r, z, hr, ?_⟩
        rw [hslope]
        exact div_neg_of_neg_of_pos (by linarith) hZ
      have cJ : Continuous (Function.uncurry J) := by
        have hf : ContDiff ℝ 0 (fun x : (ℝ × ℝ) × ℝ => (Real.sin x.2)^2*Z (x.1.1*Real.cos x.2) x.1.2) := by
          dsimp only [Z]
          fun_prop
        have hc := hf.parametric_intervalIntegral (μ := MeasureTheory.volume) (a := 0) (b := Real.pi)
        simpa only [Function.uncurry, J] using! hc.continuous.const_mul (2/Real.pi)
      have cK : Continuous (Function.uncurry K) := by
        have hf : ContDiff ℝ 0 (fun x : (ℝ × ℝ) × ℝ => (Real.sin x.2)^2*Real.cos x.2*Q (x.1.1*Real.cos x.2) x.1.2) := by
          dsimp only [Q]
          fun_prop
        have hc := hf.parametric_intervalIntegral (μ := MeasureTheory.volume) (a := 0) (b := Real.pi)
        simpa only [Function.uncurry, K] using! hc.continuous.const_mul (2/Real.pi)
      have physicalLift (F : ℝ × ℝ → ℝ) (g : ℝ → ℝ) (C : ℝ)
          (hC : 0 ≤ C) (hg : ∀ z : ℝ, 0 < g z)
          (hgInt : MeasureTheory.Integrable (fun z : ℝ => (g z)^2) MeasureTheory.volume)
          (cF : ContinuousOn F {p : ℝ × ℝ | 0 < p.1})
          (hzero : ∀ r z : ℝ, 0 < r → (r < 1 ∨ 2 < r) → F (r,z) = 0)
          (hbound : ∀ r z : ℝ, 1 ≤ r → r ≤ 2 → |F (r,z)| ≤ C*g z)
          (hpoint : ∃ r z : ℝ, 0 < r ∧ F (r,z) < 0) :
          let W : ℝ × ℝ → ℝ := fun p => if 0 < p.1 then p.1*(F p)^2 else 0
          MeasureTheory.Integrable W (MeasureTheory.volume.prod MeasureTheory.volume) ∧
          0 < ∫ p : ℝ × ℝ, W p ∂(MeasureTheory.volume.prod MeasureTheory.volume) := by
        as_aux_lemma =>
          let W : ℝ × ℝ → ℝ := fun p => if 0 < p.1 then p.1*(F p)^2 else 0
          change MeasureTheory.Integrable W (MeasureTheory.volume.prod MeasureTheory.volume) ∧
            0 < ∫ p : ℝ × ℝ, W p ∂(MeasureTheory.volume.prod MeasureTheory.volume)
          have Wnonneg (p : ℝ × ℝ) : 0 ≤ W p := by
            dsimp only [W]
            split_ifs with hp
            · exact mul_nonneg hp.le (sq_nonneg _)
            · exact le_rfl
          have cW : Continuous W := by
            apply continuous_iff_continuousAt.mpr
            intro p
            by_cases hp : 0 < p.1
            · have hc : ContinuousAt F p := (cF p hp).continuousAt ((isOpen_lt continuous_const continuous_fst).mem_nhds hp)
              apply (continuous_fst.continuousAt.mul (hc.pow 2)).congr_of_eventuallyEq
              filter_upwards [continuous_fst.continuousAt.eventually (lt_mem_nhds hp)] with t ht
              simp only [W, if_pos ht, Pi.mul_apply, Pi.pow_apply]
            · apply (continuousAt_const (y := (0:ℝ))).congr_of_eventuallyEq
              have hp1 : p.1 < 1 := by linarith
              filter_upwards [continuous_fst.continuousAt.eventually (gt_mem_nhds hp1)] with t ht
              by_cases hpos : 0 < t.1
              · simp only [W, if_pos hpos, hzero t.1 t.2 hpos (Or.inl ht), zero_pow, mul_zero] <;> norm_num
              · simp only [W, if_neg hpos]
          let bfun : ℝ → ℝ := Set.indicator (Set.Icc (1:ℝ) 2) (fun _ => 2*C^2)
          have bInt : MeasureTheory.Integrable bfun MeasureTheory.volume := by
            apply (MeasureTheory.integrable_indicator_iff measurableSet_Icc).2
            exact MeasureTheory.integrableOn_const (isCompact_Icc.measure_ne_top)
          have boundInt : MeasureTheory.Integrable (fun p : ℝ × ℝ => bfun p.1*(g p.2)^2)
              (MeasureTheory.volume.prod MeasureTheory.volume) := bInt.mul_prod hgInt
          have wbound (p : ℝ × ℝ) : ‖W p‖ ≤ bfun p.1*(g p.2)^2 := by
            rw [Real.norm_of_nonneg (Wnonneg p)]
            by_cases hp : 0 < p.1
            · by_cases hm : p.1 ∈ Set.Icc (1:ℝ) 2
              · have hd : |F p| ≤ C*g p.2 := by
                  exact hbound p.1 p.2 hm.1 hm.2
                have hs : (F p)^2 ≤ C^2*(g p.2)^2 := by
                  have hh := (sq_le_sq₀ (abs_nonneg (F p)) (mul_nonneg hC (hg p.2).le)).2 hd
                  simpa only [sq_abs, mul_pow] using hh
                dsimp only [W, bfun]
                rw [if_pos hp, Set.indicator_of_mem hm]
                calc
                  _ ≤ 2*(C^2*(g p.2)^2) := mul_le_mul hm.2 hs (sq_nonneg _) (by norm_num)
                  _ = _ := by ring
              · have houtside : p.1 < 1 ∨ 2 < p.1 := by
                  by_cases h1 : 1 ≤ p.1
                  · right
                    exact lt_of_not_ge (fun h2 => hm ⟨h1,h2⟩)
                  · exact Or.inl (lt_of_not_ge h1)
                have hd : F p = 0 := hzero p.1 p.2 hp houtside
                simp only [W, if_pos hp, hd, zero_pow, mul_zero, bfun, Set.indicator_of_notMem hm, zero_mul] <;> norm_num
            · have hm : p.1 ∉ Set.Icc (1:ℝ) 2 := by intro h; have := h.1; linarith
              simp only [W, if_neg hp, bfun, Set.indicator_of_notMem hm, zero_mul] <;> norm_num
          have wInt : MeasureTheory.Integrable W (MeasureTheory.volume.prod MeasureTheory.volume) :=
            boundInt.mono' cW.aestronglyMeasurable (Filter.Eventually.of_forall wbound)
          have wPositive : 0 < ∫ p : ℝ × ℝ, W p ∂(MeasureTheory.volume.prod MeasureTheory.volume) := by
            obtain ⟨r,z,hr,hd⟩ := hpoint
            have hp : 0 < W (r,z) := by
              dsimp only [W]
              rw [if_pos hr]
              apply mul_pos hr
              exact sq_pos_of_ne_zero (ne_of_lt hd)
            exact MeasureTheory.integral_pos_of_integrable_nonneg_ne_zero cW wInt Wnonneg (ne_of_gt hp)
          exact ⟨wInt,wPositive⟩
      let G : ℝ → ℝ := fun z => (1+z^2)*Real.exp (4-z^2)
      have Gpos (z : ℝ) : 0 < G z := mul_pos (by positivity) (Real.exp_pos _)
      have smallsq (s : ℝ) (hs : |s| ≤ 2) : s^2 ≤ 4 := by
        have hh : s^2 ≤ (2:ℝ)^2 := sq_le_sq.mpr (by simpa only [abs_of_pos (by norm_num : (0:ℝ)<2)] using hs)
        norm_num at hh ⊢
        exact hh
      have absz (z : ℝ) : 2*|z| ≤ 1+z^2 := by nlinarith only [sq_nonneg (|z|-1), sq_abs z]
      have Zbound (s z : ℝ) (hs : |s| ≤ 2) : |Z s z| ≤ 6*G z := by
        have h1 : |(-2*z)*Real.cos (2*s*z)| ≤ 2*|z| := by
          rw [abs_mul, abs_mul]
          norm_num
          nlinarith only [Real.abs_cos_le_one (2*s*z), abs_nonneg z]
        have h2 : |2*s*Real.sin (2*s*z)| ≤ 2*|s| := by
          rw [abs_mul, abs_mul]
          norm_num
          nlinarith only [Real.abs_sin_le_one (2*s*z), abs_nonneg s]
        have hh : |(-2*z)*Real.cos (2*s*z)-2*s*Real.sin (2*s*z)| ≤ 6*(1+z^2) := by
          have ht := norm_sub_le ((-2*z)*Real.cos (2*s*z)) (2*s*Real.sin (2*s*z))
          simp only [Real.norm_eq_abs] at ht
          nlinarith only [h1,h2,ht,hs,absz z,sq_nonneg z]
        have he : Real.exp (s^2-z^2) ≤ Real.exp (4-z^2) := Real.exp_le_exp.mpr (by linarith only [smallsq s hs])
        dsimp only [Z]
        rw [abs_mul, abs_of_pos (Real.exp_pos _)]
        calc
          _ ≤ Real.exp (4-z^2)*(6*(1+z^2)) := mul_le_mul he hh (abs_nonneg _) (le_of_lt (Real.exp_pos _))
          _ = _ := by dsimp only [G]; ring
      have Qbound (s z : ℝ) (hs : |s| ≤ 2) : |Q s z| ≤ 26*G z := by
        have hc : |4*z^2-4*s^2-2| ≤ 4*z^2+4*s^2+2 := by
          apply abs_le.mpr
          constructor <;> nlinarith only [sq_nonneg s, sq_nonneg z]
        have h1 : |(4*z^2-4*s^2-2)*Real.sin (2*s*z)| ≤ 4*z^2+4*s^2+2 := by
          rw [abs_mul]
          calc
            _ ≤ |4*z^2-4*s^2-2| * 1 := mul_le_mul_of_nonneg_left (Real.abs_sin_le_one _) (abs_nonneg _)
            _ ≤ _ := by simpa only [mul_one] using hc
        have h2 : |8*s*z*Real.cos (2*s*z)| ≤ 16*|z| := by
          rw [abs_mul, abs_mul, abs_mul]
          norm_num
          calc
            _ ≤ 8*|s| * |z| := mul_le_of_le_one_right (by positivity) (Real.abs_cos_le_one _)
            _ ≤ _ := by nlinarith only [hs,abs_nonneg z]
        have hh : |(4*z^2-4*s^2-2)*Real.sin (2*s*z)-8*s*z*Real.cos (2*s*z)| ≤ 26*(1+z^2) := by
          have ht := norm_sub_le ((4*z^2-4*s^2-2)*Real.sin (2*s*z)) (8*s*z*Real.cos (2*s*z))
          simp only [Real.norm_eq_abs] at ht
          nlinarith only [ht,h1,h2,smallsq s hs,absz z,sq_nonneg z]
        have he : Real.exp (s^2-z^2) ≤ Real.exp (4-z^2) := Real.exp_le_exp.mpr (by linarith only [smallsq s hs])
        dsimp only [Q]
        rw [abs_mul, abs_of_pos (Real.exp_pos _)]
        calc
          _ ≤ Real.exp (4-z^2)*(26*(1+z^2)) := mul_le_mul he hh (abs_nonneg _) (le_of_lt (Real.exp_pos _))
          _ = _ := by dsimp only [G]; ring
      have Jbound (r z : ℝ) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) : |J r z| ≤ 12*G z := by
        have hs (θ : ℝ) : |r*Real.cos θ| ≤ 2 := by
          have hh := rcBound r θ
          rw [abs_of_nonneg (by linarith : 0 ≤ r)] at hh
          linarith
        have hh := avgConst (fun θ : ℝ => (Real.sin θ)^2*Z (r*Real.cos θ) z) (6*G z)
          (fun θ => by
            rw [abs_mul, abs_of_nonneg (sq_nonneg _)]
            calc
              _ ≤ 1*(6*G z) := mul_le_mul (trigSq θ).1 (Zbound _ _ (hs θ)) (abs_nonneg _) (by norm_num)
              _ = _ := one_mul _)
        dsimp only [J]
        calc
          _ ≤ 2*(6*G z) := hh
          _ = _ := by ring
      have Kbound (r z : ℝ) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) : |K r z| ≤ 52*G z := by
        have hs (θ : ℝ) : |r*Real.cos θ| ≤ 2 := by
          have hh := rcBound r θ
          rw [abs_of_nonneg (by linarith : 0 ≤ r)] at hh
          linarith
        have hw (θ : ℝ) : |(Real.sin θ)^2*Real.cos θ| ≤ 1 := by
          rw [abs_mul, abs_of_nonneg (sq_nonneg _)]
          calc
            _ ≤ 1*1 := mul_le_mul (trigSq θ).1 (Real.abs_cos_le_one θ) (abs_nonneg _) (by norm_num)
            _ = _ := by norm_num
        have hh := avgConst (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ*Q (r*Real.cos θ) z) (26*G z)
          (fun θ => by
            rw [abs_mul]
            calc
              _ ≤ 1*(26*G z) := mul_le_mul (hw θ) (Qbound _ _ (hs θ)) (abs_nonneg _) (by norm_num)
              _ = _ := one_mul _)
        dsimp only [K]
        calc
          _ ≤ 2*(26*G z) := hh
          _ = _ := by ring
      have gInt : MeasureTheory.Integrable (fun z : ℝ => (G z)^2) MeasureTheory.volume := by
        have hn (n : ℕ) : MeasureTheory.Integrable (fun z : ℝ => z^n*Real.exp (-(2:ℝ)*z^2)) MeasureTheory.volume := by
          simpa only [Real.rpow_natCast] using
            (integrable_rpow_mul_exp_neg_mul_sq (b := (2:ℝ)) (s := (n:ℝ)) (by norm_num) (lt_of_lt_of_le (by norm_num : (-1:ℝ)<0) (Nat.cast_nonneg n)))
        have h0 := hn 0
        have h2 := hn 2
        have h4 := hn 4
        have hh := ((h0.add (h2.const_mul 2)).add h4).const_mul (Real.exp 8)
        have heq : (fun z : ℝ => (G z)^2) = fun z : ℝ => Real.exp 8*
            ((z^0*Real.exp (-(2:ℝ)*z^2)+2*(z^2*Real.exp (-(2:ℝ)*z^2)))+z^4*Real.exp (-(2:ℝ)*z^2)) := by
          funext z
          dsimp only [G]
          have he : (Real.exp (4-z^2))^2 = Real.exp 8*Real.exp (-(2:ℝ)*z^2) := by
            rw [← Real.exp_nat_mul, ← Real.exp_add]
            congr 1
            ring
          rw [mul_pow, he]
          ring
        rw [heq]
        exact hh
      have gdef : G = (fun z : ℝ => (1+z^2)*Real.exp (4-z^2)) := rfl
      have hN2 : (2 : WithTop ℕ∞) ≤ N := by simp [N]
      as_aux_lemma =>
        intro ρ hρ heven hinner houter
        let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
        let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
        let D : ℝ × ℝ → ℝ := fun p => deriv (Ω p.1) p.2
        let W : ℝ × ℝ → ℝ := fun p => if 0 < p.1 then p.1*(D p)^2 else 0
        change ContinuousOn D {p : ℝ × ℝ | 0 < p.1} ∧
          (∀ r z : ℝ, 0 < r → (r < 1 ∨ 2 < r) → D (r,z) = 0) ∧
          (∃ C : ℝ, 0 ≤ C ∧ ∀ r z : ℝ, 1 ≤ r → r ≤ 2 → |D (r,z)| ≤ C*(1+z^2)*Real.exp (4-z^2)) ∧
          MeasureTheory.Integrable W (MeasureTheory.volume.prod MeasureTheory.volume) ∧
          0 < ∫ p : ℝ × ℝ, W p ∂(MeasureTheory.volume.prod MeasureTheory.volume)
        have hρ2 : ContDiff ℝ 2 ρ := hρ.of_le hN2
        have c1 : Continuous (deriv ρ) := hρ2.continuous_deriv (by norm_num)
        have c2 : Continuous (deriv (deriv ρ)) := (hρ2.deriv' (n := 1)).continuous_deriv_one
        have deq (r z : ℝ) (hr : 0 < r) : D (r,z) =
            -((deriv (deriv ρ) r+(3/r)*deriv ρ r)*J r z+2*deriv ρ r*K r z) :=
          (omegaDeriv ρ hρ2 r z hr).deriv
        have cD : ContinuousOn D {p : ℝ × ℝ | 0 < p.1} := by
          have ca : Continuous (fun p : ℝ × ℝ => deriv ρ p.1) := c1.comp continuous_fst
          have cb : Continuous (fun p : ℝ × ℝ => deriv (deriv ρ) p.1) := c2.comp continuous_fst
          have cc : ContinuousOn (fun p : ℝ × ℝ => (3:ℝ)/p.1) {p : ℝ × ℝ | 0 < p.1} :=
            continuousOn_const.div continuous_fst.continuousOn (fun p hp => ne_of_gt hp)
          have hh := (((cb.continuousOn.add (cc.mul ca.continuousOn)).mul cJ.continuousOn).add
            ((ca.continuousOn.const_mul 2).mul cK.continuousOn)).neg
          apply hh.congr
          intro p hp
          exact deq p.1 p.2 hp
        have flat (r c : ℝ) (h : ρ =ᶠ[nhds r] (fun _ : ℝ => c)) : deriv ρ r = 0 ∧ deriv (deriv ρ) r = 0 := by
          constructor
          · rw [h.deriv_eq]
            exact deriv_const r c
          · rw [h.deriv.deriv_eq]
            simp
        have cutoffZero (r z : ℝ) (hr : 0 < r) (houtside : r < 1 ∨ 2 < r) : D (r,z) = 0 := by
          have hh : deriv ρ r = 0 ∧ deriv (deriv ρ) r = 0 := by
            rcases houtside with hin | hout
            · apply flat r 1
              apply Metric.eventually_nhds_iff.mpr
              refine ⟨(1-r)/2, by linarith, ?_⟩
              intro t ht
              have ha : |t-r| < (1-r)/2 := by simpa [Real.dist_eq] using ht
              have hb : |t| ≤ |t-r|+r := by simpa only [sub_add_cancel, abs_of_pos hr] using abs_add_le (t-r) r
              exact hinner t (by linarith)
            · apply flat r 0
              apply Metric.eventually_nhds_iff.mpr
              refine ⟨(r-2)/2, by linarith, ?_⟩
              intro t ht
              have ha : |t-r| < (r-2)/2 := by simpa [Real.dist_eq] using ht
              apply houter
              have hb := le_abs_self t
              have hc := (abs_lt.mp ha).1
              linarith
          rw [deq r z hr, hh.1, hh.2]
          ring
        obtain ⟨A, hA⟩ := (isCompact_Icc : IsCompact (Set.Icc (1:ℝ) 2)).exists_bound_of_continuousOn c1.continuousOn
        obtain ⟨B, hB⟩ := (isCompact_Icc : IsCompact (Set.Icc (1:ℝ) 2)).exists_bound_of_continuousOn c2.continuousOn
        have hA0 : 0 ≤ A := le_trans (norm_nonneg _) (hA 1 (by constructor <;> norm_num))
        have hB0 : 0 ≤ B := le_trans (norm_nonneg _) (hB 1 (by constructor <;> norm_num))
        let C : ℝ := 12*B+140*A
        have hC : 0 ≤ C := by dsimp only [C]; positivity
        have envelope (r z : ℝ) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) : |D (r,z)| ≤ C*(1+z^2)*Real.exp (4-z^2) := by
          have hr : 0 < r := by linarith
          have ha : |deriv ρ r| ≤ A := by simpa only [Real.norm_eq_abs] using hA r ⟨hr1,hr2⟩
          have hb : |deriv (deriv ρ) r| ≤ B := by simpa only [Real.norm_eq_abs] using hB r ⟨hr1,hr2⟩
          have hdiv : 3/r ≤ (3:ℝ) := (div_le_iff₀ hr).2 (by linarith only [hr1])
          have hcoef : |deriv (deriv ρ) r+(3/r)*deriv ρ r| ≤ B+3*A := by
            have ht := norm_add_le (deriv (deriv ρ) r) ((3/r)*deriv ρ r)
            simp only [Real.norm_eq_abs, abs_mul, abs_of_pos (div_pos (by norm_num : (0:ℝ)<3) hr)] at ht
            have hm := mul_le_mul hdiv ha (abs_nonneg _) (by norm_num : (0:ℝ)≤3)
            linarith only [ht,hb,hm]
          rw [deq r z hr, abs_neg]
          calc
            _ ≤ |deriv (deriv ρ) r+(3/r)*deriv ρ r| * |J r z|+(2*|deriv ρ r|)*|K r z| := by
              simpa only [Real.norm_eq_abs, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2)] using
                norm_add_le ((deriv (deriv ρ) r+(3/r)*deriv ρ r)*J r z) (2*deriv ρ r*K r z)
            _ ≤ (B+3*A)*(12*G z)+(2*A)*(52*G z) :=
              add_le_add (mul_le_mul hcoef (Jbound r z hr1 hr2) (abs_nonneg _) (by positivity))
                (mul_le_mul (mul_le_mul_of_nonneg_left ha (by norm_num : (0:ℝ)≤2))
                  (Kbound r z hr1 hr2) (abs_nonneg _) (by positivity))
            _ = _ := by rw [gdef]; dsimp only [C]; ring
        have hboundActual (r z : ℝ) (hr1 : 1 ≤ r) (hr2 : r ≤ 2) : |D (r,z)| ≤ C*G z := by
          calc
            _ ≤ C*(1+z^2)*Real.exp (4-z^2) := envelope r z hr1 hr2
            _ = _ := by rw [gdef]; ring
        obtain ⟨wInt,wPositive⟩ := physicalLift D G C hC Gpos gInt cD cutoffZero hboundActual
          (negative ρ hρ heven hinner houter)
        exact ⟨cD, cutoffZero, ⟨C,hC,envelope⟩,wInt,wPositive⟩
end BRKWorkspace
