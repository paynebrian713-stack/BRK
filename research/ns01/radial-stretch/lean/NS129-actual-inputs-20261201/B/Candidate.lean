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
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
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
    have cJ : Continuous (Function.uncurry J) := by
      have hf : ContDiff ℝ 0 (fun x : (ℝ × ℝ) × ℝ => (Real.sin x.2)^2*Z (x.1.1*Real.cos x.2) x.1.2) := by
        dsimp only [Z]
        fun_prop
      have hc := hf.parametric_intervalIntegral (μ := MeasureTheory.volume) (a := 0) (b := Real.pi)
      simpa only [Function.uncurry, J] using! hc.continuous.const_mul (2/Real.pi)
    have cY : Continuous (Function.uncurry Y) := by
     have hf : ContDiff ℝ 0 (fun x : (ℝ×ℝ)×ℝ => (Real.sin x.2)^2*q (x.1.1*Real.cos x.2) x.1.2) := by
      simp_rw [qreal]
      fun_prop
     have hc := hf.parametric_intervalIntegral (μ:=MeasureTheory.volume) (a:=0) (b:=Real.pi)
     simpa only [Function.uncurry,Y] using! hc.continuous.const_mul (2/Real.pi)
    have cI : Continuous (Function.uncurry I) := by
     have hf : ContDiff ℝ 0 (fun x : (ℝ×ℝ)×ℝ => (Real.sin x.2)^2*Real.cos x.2*S (x.1.1*Real.cos x.2) x.1.2) := by
      dsimp only [S]
      fun_prop
     have hc := hf.parametric_intervalIntegral (μ:=MeasureTheory.volume) (a:=0) (b:=Real.pi)
     simpa only [Function.uncurry,I] using! hc.continuous.const_mul (2/Real.pi)
    let G : ℝ → ℝ := fun z => (1+z^2)*Real.exp (4-z^2)
    have Gpos (z : ℝ) : 0 ≤ G z := by dsimp only [G]; positivity
    have Ysmall (r z : ℝ) (hr : 0 ≤ r) (hb : r ≤ 2) : |Y r z| ≤ 2*G z := by
     have he : Real.exp (r^2-z^2) ≤ Real.exp (4-z^2) := Real.exp_le_exp.mpr (by nlinarith only [sq_nonneg (r-2),mul_nonneg hr (sub_nonneg.mpr hb)])
     calc
      _ ≤ 2*Real.exp (r^2-z^2) := YBound r z
      _ ≤ 2*Real.exp (4-z^2) := mul_le_mul_of_nonneg_left he (by norm_num)
      _ ≤ _ := by dsimp only [G]; nlinarith only [mul_nonneg (sq_nonneg z) (Real.exp_pos (4-z^2)).le]
    have IJsmall (K : ℝ → ℝ → ℝ) (hK : ∀ r z, |K r z| ≤ 4*(|r|+|z|)*Real.exp (r^2-z^2)) (r z : ℝ) (hr : 0 ≤ r) (hb : r ≤ 2) :
     |K r z| ≤ 12*G z := by
     have he : Real.exp (r^2-z^2) ≤ Real.exp (4-z^2) := Real.exp_le_exp.mpr (by nlinarith only [mul_nonneg hr (sub_nonneg.mpr hb)])
     have hz : |z| ≤ 1+z^2 := by nlinarith only [sq_nonneg (|z|-1),sq_abs z]
     have hp : 4*(|r|+|z|) ≤ 12*(1+z^2) := by rw [abs_of_nonneg hr]; linarith only [hb,hz,sq_nonneg z]
     calc
      _ ≤ 4*(|r|+|z|)*Real.exp (r^2-z^2) := hK r z
      _ ≤ 12*(1+z^2)*Real.exp (4-z^2) := mul_le_mul hp he (Real.exp_pos _).le (by positivity)
      _ = _ := by dsimp only [G]; ring
    have ZBound (s r z : ℝ) (hs : |s| ≤ |r|) : |Z s z| ≤ 2*(|r|+|z|)*Real.exp (r^2-z^2) := by
     dsimp only [Z]
     rw [abs_mul,abs_of_pos (Real.exp_pos _)]
     have he : Real.exp (s^2-z^2) ≤ Real.exp (r^2-z^2) := Real.exp_le_exp.mpr (by nlinarith only [(sq_le_sq).2 hs])
     have hp : |-2*z*Real.cos (2*s*z)-2*s*Real.sin (2*s*z)| ≤ 2*(|r|+|z|) := by
      calc
       _ ≤ |-2*z*Real.cos (2*s*z)|+|2*s*Real.sin (2*s*z)| := abs_sub _ _
       _ ≤ 2*|z|+2*|s| := by
        simp only [abs_mul,abs_neg,abs_of_pos (by norm_num : (0:ℝ)<2)]
        exact add_le_add
         (by simpa only [mul_one] using mul_le_mul_of_nonneg_left (Real.abs_cos_le_one (2*s*z)) (mul_nonneg (by norm_num : (0:ℝ)≤2) (abs_nonneg z)))
         (by simpa only [mul_one] using mul_le_mul_of_nonneg_left (Real.abs_sin_le_one (2*s*z)) (mul_nonneg (by norm_num : (0:ℝ)≤2) (abs_nonneg s)))
       _ ≤ _ := by linarith only [hs]
     calc
      _ ≤ Real.exp (r^2-z^2)*(2*(|r|+|z|)) := mul_le_mul he hp (abs_nonneg _) (Real.exp_pos _).le
      _ = _ := by ring
    have JBound (r z : ℝ) : |J r z| ≤ 4*(|r|+|z|)*Real.exp (r^2-z^2) := by
     have hh := avgConst (fun t : ℝ => (Real.sin t)^2*Z (r*Real.cos t) z) (2*(|r|+|z|)*Real.exp (r^2-z^2))
      (fun t => by
       rw [abs_mul,abs_of_nonneg (sq_nonneg _)]
       exact (mul_le_mul (trigSq t).1 (ZBound _ r z (rcBound r t)) (abs_nonneg _) (by positivity)).trans_eq (one_mul _))
     dsimp only [J]
     calc
      _ ≤ 2*(2*(|r|+|z|)*Real.exp (r^2-z^2)) := hh
      _ = _ := by ring
    have mG : MeasureTheory.MemLp G 2 MeasureTheory.volume := by
     apply (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp only [G]; fun_prop)).2
     have hn (n : ℕ) : MeasureTheory.Integrable (fun z : ℝ => z^n*Real.exp (-(2:ℝ)*z^2)) := by
      simpa only [Real.rpow_natCast] using integrable_rpow_mul_exp_neg_mul_sq (b:=(2:ℝ)) (by norm_num) (s:=(n:ℝ)) (by have h := Nat.cast_nonneg (α:=ℝ) n; linarith)
     have hi := (((hn 0).add ((hn 2).const_mul 2)).add (hn 4)).const_mul (Real.exp 8)
     convert hi using 1
     ext z
     dsimp only [G]
     simp only [Pi.add_apply,pow_zero,one_mul]
     have he : (Real.exp (4-z^2))^2=Real.exp 8*Real.exp (-(2:ℝ)*z^2) := by
      rw [pow_two,← Real.exp_add,← Real.exp_add]
      apply congrArg Real.exp
      ring
     rw [mul_pow,he]
     ring
    intro rho hrho heven hinner houter
    let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
    let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
    let br : ℝ → ℝ → ℝ := fun r z => r*U r z
    let bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r
    change MeasureTheory.MemLp (fun x : ℝ×ℝ => br x.1 x.2) 2 mu ∧
    MeasureTheory.MemLp (fun x : ℝ×ℝ => bz x.1 x.2) 2 mu ∧
    MeasureTheory.Integrable (fun x : ℝ×ℝ => (br x.1 x.2)^2+(bz x.1 x.2)^2) mu
    have hrho1 : ContDiff ℝ 1 rho := hrho.of_le (by simp [N])
    have cdR : Continuous (deriv rho) := hrho1.continuous_deriv_one
    have rhozero (r : ℝ) (hr : (2:ℝ) ≤ r) : rho r=0 := houter r (by rw [abs_of_nonneg (by linarith)]; exact hr)
    have drhozero (r : ℝ) (hr : (2:ℝ) ≤ r) : deriv rho r=0 := by
     have hc : ∀ x ∈ Set.Icc (2:ℝ) (r+1), rho x=(0:ℝ) := fun x hx => rhozero x hx.1
     have hh := (hasDerivWithinAt_const r (Set.Icc (2:ℝ) (r+1)) (0:ℝ)).congr_of_mem hc ⟨hr,by linarith⟩
     exact hh.deriv_eq_zero (uniqueDiffOn_Icc (by linarith : (2:ℝ)<r+1) r ⟨hr,by linarith⟩)
    have compactLp (p : ℝ → ℝ) (hc : Continuous p) (hz : ∀ r, (2:ℝ) ≤ r → p r=0) :
     MeasureTheory.MemLp p 2 radial := by
     apply (MeasureTheory.memLp_two_iff_integrable_sq hc.aestronglyMeasurable).2
     dsimp only [radial]
     rw [MeasureTheory.integrable_withDensity_iff_integrable_smul'
       (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
     have hi := (continuous_id.mul (hc.pow 2)).integrableOn_Icc (μ:=MeasureTheory.volume) (a:=0) (b:=2)
     have hind := hi.integrable_indicator measurableSet_Icc
     apply hind.restrict.congr
     filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
     by_cases hab : r ∈ Set.Icc (0:ℝ) 2
     · simp [hab,ENNReal.toReal_ofReal hr.le,smul_eq_mul]
     · have hb : (2:ℝ) ≤ r := by by_contra hh; exact hab ⟨hr.le,le_of_lt (lt_of_not_ge hh)⟩
       simp [hab,hz r hb]
    let p0 : ℝ → ℝ := fun r => |r*rho r|
    let p1 : ℝ → ℝ := fun r => |2*rho r+r*deriv rho r|
    have mp0 : MeasureTheory.MemLp p0 2 radial := compactLp _ (continuous_id.mul hrho.continuous).abs
     (fun r hr => by dsimp only [p0]; rw [rhozero r hr]; simp)
    have mp1 : MeasureTheory.MemLp p1 2 radial := compactLp _ ((hrho.continuous.const_mul 2).add (continuous_id.mul cdR)).abs
     (fun r hr => by dsimp only [p1]; rw [rhozero r hr,drhozero r hr]; simp)
    have brEq (r z : ℝ) : br r z= -(r*rho r)*J r z := by
     have hy : deriv (y r) z=rho r*J r z := by
      dsimp only [y]
      exact ((dzY r z).const_mul (rho r)).deriv
     dsimp only [br,U]
     rw [hy]
     ring
    have bzEq (r z : ℝ) : bz r z=(2*rho r+r*deriv rho r)*Y r z+(r*rho r)*I r z := by
     have hy : deriv (fun t : ℝ => y t z) r=deriv rho r*Y r z+rho r*I r z :=
      ((hrho1.differentiable_one r).hasDerivAt.mul (dy r z)).deriv
     dsimp only [bz,y]
     rw [hy]
     ring
    have cbr : Continuous (fun x : ℝ×ℝ => br x.1 x.2) := by
     have he : (fun x : ℝ×ℝ => br x.1 x.2)=(fun x => -(x.1*rho x.1)*J x.1 x.2) := funext (fun x => brEq x.1 x.2)
     rw [he]
     exact ((continuous_fst.mul (hrho.continuous.comp continuous_fst)).neg).mul cJ
    have cbz : Continuous (fun x : ℝ×ℝ => bz x.1 x.2) := by
     have he : (fun x : ℝ×ℝ => bz x.1 x.2)=(fun x => (2*rho x.1+x.1*deriv rho x.1)*Y x.1 x.2+(x.1*rho x.1)*I x.1 x.2) := funext (fun x => bzEq x.1 x.2)
     rw [he]
     exact ((((hrho.continuous.comp continuous_fst).const_mul 2).add (continuous_fst.mul (cdR.comp continuous_fst))).mul cY).add
      ((continuous_fst.mul (hrho.continuous.comp continuous_fst)).mul cI)
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
    have productLp (p q : ℝ → ℝ) (hp : MeasureTheory.MemLp p 2 radial) (hq : MeasureTheory.MemLp q 2 MeasureTheory.volume) :
     MeasureTheory.MemLp (fun x : ℝ×ℝ => p x.1*q x.2) 2 mu := by
     apply (MeasureTheory.memLp_two_iff_integrable_sq
      ((hp.aestronglyMeasurable.comp_fst).mul (hq.aestronglyMeasurable.comp_snd))).2
     simpa only [Pi.mul_apply,mul_pow] using hp.integrable_sq.mul_prod hq.integrable_sq
    have rPos : ∀ᵐ r ∂radial, 0 < r := by
     dsimp only [radial]
     rw [MeasureTheory.ae_withDensity_iff (by fun_prop)]
     filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
     exact fun _ => hr
    have prodPos : ∀ᵐ x ∂mu, 0 < x.1 := by
     apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
     filter_upwards [rPos] with r hr
     exact Filter.Eventually.of_forall (fun z : ℝ => hr)
    have mbr : MeasureTheory.MemLp (fun x : ℝ×ℝ => br x.1 x.2) 2 mu := by
     apply ((productLp p0 G mp0 mG).const_mul 12).mono' cbr.aestronglyMeasurable
     filter_upwards [prodPos] with x hx
     rw [Real.norm_eq_abs,brEq,abs_mul,abs_neg]
     by_cases hb : x.1 ≤ 2
     · have hh := mul_le_mul_of_nonneg_left (IJsmall J JBound x.1 x.2 hx.le hb) (abs_nonneg (x.1*rho x.1))
       change |x.1*rho x.1| *|J x.1 x.2| ≤ _
       dsimp only [p0]
       nlinarith only [hh]
     · simp [p0,rhozero x.1 (le_of_not_ge hb)]
    have mbz : MeasureTheory.MemLp (fun x : ℝ×ℝ => bz x.1 x.2) 2 mu := by
     apply (((productLp p1 G mp1 mG).const_mul 2).add ((productLp p0 G mp0 mG).const_mul 12)).mono' cbz.aestronglyMeasurable
     filter_upwards [prodPos] with x hx
     rw [Real.norm_eq_abs,bzEq]
     by_cases hb : x.1 ≤ 2
     · calc
        _ ≤ |(2*rho x.1+x.1*deriv rho x.1)*Y x.1 x.2|+|(x.1*rho x.1)*I x.1 x.2| := abs_add_le _ _
        _ ≤ |2*rho x.1+x.1*deriv rho x.1| *(2*G x.2)+|x.1*rho x.1| *(12*G x.2) := by
         have h1 := mul_le_mul_of_nonneg_left (Ysmall x.1 x.2 hx.le hb) (abs_nonneg (2*rho x.1+x.1*deriv rho x.1))
         have h2 := mul_le_mul_of_nonneg_left (IJsmall I IBound x.1 x.2 hx.le hb) (abs_nonneg (x.1*rho x.1))
         simpa only [abs_mul] using add_le_add h1 h2
        _ = _ := by dsimp only [p0,p1,Pi.add_apply]; ring
     · simp [p0,p1,rhozero x.1 (le_of_not_ge hb),drhozero x.1 (le_of_not_ge hb)]
    exact ⟨mbr,mbz,mbr.integrable_sq.add mbz.integrable_sq⟩
end BRKWorkspace
