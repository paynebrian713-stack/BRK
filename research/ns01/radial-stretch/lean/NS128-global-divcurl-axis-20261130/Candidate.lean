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
    let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
    let Yc : (ℝ × ℝ) × ℝ → ℝ := fun p => Y (R p.1.1 p.1.2) p.2
    change ∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
    (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
    (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
    let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
    let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
    let Ωc : (ℝ × ℝ) × ℝ → ℝ := fun p =>
     if 0 < R p.1.1 p.1.2 then Ω (R p.1.1 p.1.2) p.2 else 0
    let b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z
    let b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z
    let b3 : ℝ → ℝ → ℝ → ℝ := fun a b z =>
     2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)
    ContDiff ℝ N (fun p : (ℝ × ℝ) × ℝ =>
     ((b1 p.1.1 p.1.2 p.2,b2 p.1.1 p.1.2 p.2),b3 p.1.1 p.1.2 p.2)) ∧
    ContDiff ℝ N Ωc ∧
    (∀ a b z : ℝ,
     deriv (fun t : ℝ => b1 t b z) a+deriv (fun t : ℝ => b2 a t z) b+deriv (b3 a b) z = 0 ∧
     deriv (fun t : ℝ => b3 a t z) b-deriv (b2 a b) z = -b*Ωc ((a,b),z) ∧
     deriv (b1 a b) z-deriv (fun t : ℝ => b3 t b z) a = a*Ωc ((a,b),z) ∧
     deriv (fun t : ℝ => b2 t b z) a-deriv (fun t : ℝ => b1 a t z) b = 0) ∧
    (∀ p : (ℝ × ℝ) × ℝ, R p.1.1 p.1.2 < 1 ∨ 2 < R p.1.1 p.1.2 → Ωc p = 0) ∧
    (∀ a b z : ℝ, 0 < R a b → Ωc ((a,b),z) = Ω (R a b) z) ∧
    (∀ z : ℝ, Ωc ((0,0),z) = 0)
  
    have radial : ∀ f : ℝ → ℝ, ContDiff ℝ 1 f → ∀ r : ℝ,
        (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*f (r*Real.cos θ)) =
        (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,
          f ((r*t)*Real.cos θ))) := by
      as_aux_lemma =>
        intro f hf
        let Z : ℝ → ℝ := fun r => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
          (Real.sin θ)^2*f (r*Real.cos θ))
        let I : ℝ → ℝ := fun r => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
          (Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ))
        let K : ℝ → ℝ := fun r => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
          f (r*Real.cos θ))
        have cf : Continuous f := hf.continuous
        have cdf : Continuous (deriv f) := hf.continuous_deriv_one
        have df (x : ℝ) : HasDerivAt f (deriv f x) x :=
          (hf.differentiable (by norm_num) x).hasDerivAt
        have hm (x c : ℝ) : HasDerivAt (fun t : ℝ => t*c) c x := by
          convert (hasDerivAt_id x).mul_const c using 1 <;>
            (try ext t) <;> (try simp only [id_eq]) <;> ring
        have dZ (r : ℝ) : HasDerivAt Z (I r) r := by
          have hc : ContDiff ℝ 1 (Function.uncurry (fun r θ : ℝ =>
              (Real.sin θ)^2*f (r*Real.cos θ))) := by
            try dsimp only [Function.uncurry]
            fun_prop
          have dh (r θ : ℝ) : HasDerivAt (fun t : ℝ => (Real.sin θ)^2*f (t*Real.cos θ))
              ((Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) r := by
            have hd := HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := f)
              (h := fun t : ℝ => t*Real.cos θ) r (df (r*Real.cos θ)) (hm r (Real.cos θ))
            convert hd.const_mul ((Real.sin θ)^2) using 1 <;> (try ext t) <;>
              (try simp only [Function.comp_def, Pi.mul_apply, id_eq]) <;> ring
          have hd := intervalIntegral.hasFDerivAt_integral_of_contDiffOn
            (μ := MeasureTheory.volume) (f := fun r θ : ℝ => (Real.sin θ)^2*f (r*Real.cos θ))
            (u := Set.univ) (a := 0) (b := Real.pi) (x₀ := r) Filter.univ_mem hc.contDiffOn
          have he : (fun θ => fderiv ℝ (fun t : ℝ => (Real.sin θ)^2*f (t*Real.cos θ)) r) =
              fun θ => ((Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) • (1 : ℝ →L[ℝ] ℝ) := by
            funext θ
            ext v
            simp only [fderiv_eq_deriv_mul, (dh r θ).deriv,
              ContinuousLinearMap.smul_apply, ContinuousLinearMap.one_apply, smul_eq_mul]
          rw [he, intervalIntegral.integral_smul_const] at hd
          have hh : HasDerivAt (fun r : ℝ => ∫ θ in (0:ℝ)..Real.pi,
              (Real.sin θ)^2*f (r*Real.cos θ))
              (∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) r := by
            simpa using hd.hasDerivAt
          exact hh.const_mul (2/Real.pi)
        have euler (r : ℝ) : 2*Z r+r*I r = K r := by
          let A : ℝ → ℝ := fun θ => f (r*Real.cos θ)
          let B : ℝ → ℝ := fun θ => (Real.sin θ)^2*f (r*Real.cos θ)
          let C : ℝ → ℝ := fun θ => (Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)
          have cA : Continuous A := by dsimp [A]; fun_prop
          have cB : Continuous B := by dsimp [B]; fun_prop
          have cC : Continuous C := by dsimp [C]; fun_prop
          have hd (θ : ℝ) : HasDerivAt (fun s : ℝ => Real.sin s*Real.cos s*f (r*Real.cos s))
              (((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
                r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) θ := by
            have hg : HasDerivAt (fun s : ℝ => r*Real.cos s) (-r*Real.sin θ) θ := by
              convert (Real.hasDerivAt_cos θ).const_mul r using 1 <;> ring
            have hq := HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := f)
              (h := fun s : ℝ => r*Real.cos s) θ (df (r*Real.cos θ)) hg
            convert (((Real.hasDerivAt_sin θ).mul (Real.hasDerivAt_cos θ)).mul hq) using 1 <;>
              (try ext t) <;> (try simp only [Function.comp_def, Pi.mul_apply, id_eq]) <;> ring
          have hp (θ : ℝ) : ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
              r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ) = A θ-2*B θ-r*C θ := by
            dsimp [A,B,C]
            rw [show (Real.cos θ)^2=1-(Real.sin θ)^2 by nlinarith [Real.sin_sq_add_cos_sq θ]]
            ring
          have cD : Continuous (fun θ => ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
              r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) := by fun_prop
          have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun θ _ => hd θ)
            (a := (0:ℝ)) (b := Real.pi) (cD.intervalIntegrable 0 Real.pi)
          have h0 : (∫ θ in (0:ℝ)..Real.pi,
              ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
              r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) = 0 := by
            simpa only [Real.sin_pi, Real.sin_zero, zero_mul, sub_self] using hh
          have he : (∫ θ in (0:ℝ)..Real.pi,
              ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
              r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) =
              (∫ θ in (0:ℝ)..Real.pi, A θ)-2*(∫ θ in (0:ℝ)..Real.pi, B θ)-
              r*(∫ θ in (0:ℝ)..Real.pi, C θ) := by
            calc
              _ = ∫ θ in (0:ℝ)..Real.pi, A θ-2*B θ-r*C θ :=
                intervalIntegral.integral_congr (fun θ _ => hp θ)
              _ = _ := by
                rw [intervalIntegral.integral_sub
                  ((cA.intervalIntegrable 0 Real.pi).sub ((cB.intervalIntegrable 0 Real.pi).const_mul 2))
                  ((cC.intervalIntegrable 0 Real.pi).const_mul r),
                  intervalIntegral.integral_sub (cA.intervalIntegrable 0 Real.pi)
                    ((cB.intervalIntegrable 0 Real.pi).const_mul 2),
                  intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
          rw [he] at h0
          dsimp [Z,I,K]
          dsimp [A,B,C] at h0
          linear_combination -(2/Real.pi)*h0
        have cK : Continuous K := by
          have hc : ContDiff ℝ 1 (fun p : ℝ × ℝ => f (p.1*Real.cos p.2)) := by fun_prop
          exact ((contDiff_const : ContDiff ℝ 1 (fun _ : ℝ => (2/Real.pi))).mul
            (hc.parametric_intervalIntegral (μ := MeasureTheory.volume) (a := (0:ℝ))
              (b := Real.pi))).continuous
        intro r
        have hd (t : ℝ) : HasDerivAt (fun s : ℝ => s^2*Z (r*s)) (t*K (r*t)) t := by
          have hr : HasDerivAt (fun s : ℝ => r*s) r t := by
            convert (hasDerivAt_id t).const_mul r using 1 <;> (try ext s) <;>
              (try simp only [id_eq]) <;> ring
          have hz := HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := Z)
            (h := fun s : ℝ => r*s) t (dZ (r*t)) hr
          have hh : HasDerivAt (fun s : ℝ => s^2*Z (r*s))
              (2*t*Z (r*t)+t^2*(I (r*t)*r)) t := by
            convert ((hasDerivAt_id t).pow 2).mul hz using 1 <;>
              (try ext s) <;> (try simp only [Function.comp_def, Pi.mul_apply, Pi.pow_apply, id_eq]) <;> ring
          have he : 2*t*Z (r*t)+t^2*(I (r*t)*r) = t*K (r*t) := by
            calc
              _ = t*(2*Z (r*t)+(r*t)*I (r*t)) := by ring
              _ = _ := by rw [euler]
          rwa [he] at hh
        have hc : Continuous (fun t : ℝ => t*K (r*t)) := by fun_prop
        have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hd t)
          (a := (0:ℝ)) (b := 1) (hc.intervalIntegrable 0 1)
        simp only [one_pow, mul_one, one_mul, zero_pow (by norm_num : (2:ℕ) ≠ 0), zero_mul,
          sub_zero] at hh
        dsimp [K] at hh
        have he : (∫ t in (0:ℝ)..1, t*((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
            f ((r*t)*Real.cos θ)))) =
            (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,
              f ((r*t)*Real.cos θ))) := by
          rw [← intervalIntegral.integral_const_mul]
          apply intervalIntegral.integral_congr
          intro t _
          ring
        rw [he] at hh
        exact hh.symm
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
    have averaging_smooth :
        let n : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
        ∀ f : ℝ × ℝ → ℝ, ContDiff ℝ n f →
        ContDiff ℝ n (fun p : (ℝ × ℝ) × ℝ =>
          (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,
            f (t*(p.1.1*Real.cos θ+p.1.2*Real.sin θ),p.2)))) := by
      as_aux_lemma =>
        dsimp only
        intro f hf
        have hm : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞)
            (fun p : (((ℝ × ℝ) × ℝ) × ℝ) × ℝ =>
              (p.1.2*(p.1.1.1.1*Real.cos p.2+p.1.1.1.2*Real.sin p.2),p.1.1.2)) := by
          fun_prop
        have hc := hf.comp hm
        have hi : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞)
            (fun p : ((ℝ × ℝ) × ℝ) × ℝ =>
              ∫ θ in (0:ℝ)..Real.pi,
              f (p.2*(p.1.1.1*Real.cos θ+p.1.1.2*Real.sin θ),p.1.2)) :=
          hc.parametric_intervalIntegral (μ := MeasureTheory.volume) (a := (0:ℝ)) (b := Real.pi)
        have ht : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞)
            (fun p : ((ℝ × ℝ) × ℝ) × ℝ => p.2) := contDiff_snd
        have ho := (ht.mul hi).parametric_intervalIntegral
          (μ := MeasureTheory.volume) (a := (0:ℝ)) (b := (1:ℝ))
        simpa only using!
          (contDiff_const : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞)
            (fun _ : (ℝ × ℝ) × ℝ => (2/Real.pi))).mul ho
    have rotation : ∀ f : ℝ → ℝ, Function.Even f → ∀ a b t : ℝ,
        (∫ θ in (0:ℝ)..Real.pi, f (t*(a*Real.cos θ+b*Real.sin θ))) =
        ∫ θ in (0:ℝ)..Real.pi, f ((Real.sqrt (a^2+b^2)*t)*Real.cos θ) := by
      as_aux_lemma =>
        intro f heven a b t
        let c : ℂ := ⟨a,b⟩
        let r : ℝ := Real.sqrt (a^2+b^2)
        let φ : ℝ := Complex.arg c
        have hn : ‖c‖ = r := by simp [c,r,Complex.norm_def,Complex.normSq_apply,pow_two]
        have ha : r*Real.cos φ = a := by
          rw [← hn]
          exact Complex.norm_mul_cos_arg c
        have hb : r*Real.sin φ = b := by
          rw [← hn]
          exact Complex.norm_mul_sin_arg c
        let g : ℝ → ℝ := fun θ => f ((r*t)*Real.cos θ)
        have hg : Function.Periodic g Real.pi := by
          intro θ
          dsimp [g]
          rw [Real.cos_add_pi, mul_neg, heven]
        have hs : (∫ θ in (0:ℝ)..Real.pi, g (θ-φ)) =
            ∫ θ in (0:ℝ)..Real.pi, g θ := by
          rw [intervalIntegral.integral_comp_sub_right]
          simpa only [zero_sub, zero_add, add_zero, sub_eq_add_neg, add_comm] using
            hg.intervalIntegral_add_eq (-φ) 0
        calc
          _ = ∫ θ in (0:ℝ)..Real.pi, g (θ-φ) := by
            apply intervalIntegral.integral_congr
            intro θ _
            apply congrArg f
            try dsimp [g]
            rw [Real.cos_sub, ← ha, ← hb]
            ring
          _ = _ := hs
    have representation : ∀ f : ℝ → ℝ, ContDiff ℝ 1 f → Function.Even f → ∀ a b : ℝ,
        (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
          (Real.sin θ)^2*f (Real.sqrt (a^2+b^2)*Real.cos θ)) =
        (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,
          f (t*(a*Real.cos θ+b*Real.sin θ)))) := by
      as_aux_lemma =>
        intro f hf he a b
        have hh := radial f hf (Real.sqrt (a^2+b^2))
        apply hh.trans
        apply congrArg (fun x : ℝ => (2/Real.pi)*x)
        apply intervalIntegral.integral_congr
        intro t _
        apply congrArg (fun x : ℝ => t*x)
        exact (rotation f he a b t).symm
    have slicing_smooth :
        let n : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
        ∀ f : ℝ × ℝ → ℝ, ContDiff ℝ n f → ∀ z : ℝ,
          ContDiff ℝ 1 (fun s : ℝ => f (s,z)) := by
      as_aux_lemma =>
        dsimp only
        intro f hf z
        have hc : ContDiff ℝ 1 f := hf.of_le (by simp)
        have hl : ContDiff ℝ 1 (fun s : ℝ => (s,z)) := by fun_prop
        exact hc.comp hl
    have cqreal : ContDiff ℝ N (fun p : ℝ × ℝ =>
        Real.exp (p.1^2-p.2^2)*Real.cos (2*p.1*p.2)) := by
      dsimp [N]
      fun_prop
    have cq : ContDiff ℝ N (Function.uncurry q) := by
      have heq : Function.uncurry q = (fun p : ℝ × ℝ =>
          Real.exp (p.1^2-p.2^2)*Real.cos (2*p.1*p.2)) := by
        funext p
        exact qreal p.1 p.2
      rw [heq]
      exact cqreal
    let G : (ℝ × ℝ) × ℝ → ℝ := fun p =>
      (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,
        q (t*(p.1.1*Real.cos θ+p.1.2*Real.sin θ)) p.2))
    have rep (a b z : ℝ) : Y (R a b) z = G ((a,b),z) := by
      have hf : ContDiff ℝ 1 (fun s : ℝ => q s z) :=
        slicing_smooth (Function.uncurry q) cq z
      have hh := representation (fun s => q s z) hf (fun s => qe s z) a b
      exact hh
    have cG : ContDiff ℝ N G := by
      simpa only [G,Function.uncurry] using! averaging_smooth (Function.uncurry q) cq
    have hYc : Yc = G := by
      funext p
      exact rep p.1.1 p.1.2 p.2
    have cYc : ContDiff ℝ N Yc := by rw [hYc]; exact cG
    have smooth_velocity :
        let n : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
        ∀ f : (ℝ × ℝ) × ℝ → ℝ, ContDiff ℝ n f →
        ContDiff ℝ n (fun p : (ℝ × ℝ) × ℝ =>
          ((-p.1.1*deriv (fun z : ℝ => f (p.1,z)) p.2,
            -p.1.2*deriv (fun z : ℝ => f (p.1,z)) p.2),
           2*f p+p.1.1*deriv (fun a : ℝ => f ((a,p.1.2),p.2)) p.1.1+
            p.1.2*deriv (fun b : ℝ => f ((p.1.1,b),p.2)) p.1.2)) := by
      as_aux_lemma =>
        dsimp only
        intro f hf
        have hdf : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) (fderiv ℝ f) :=
          (contDiff_infty_iff_fderiv.mp hf).2
        let ea : (ℝ × ℝ) × ℝ := ((1,0),0)
        let eb : (ℝ × ℝ) × ℝ := ((0,1),0)
        let ez : (ℝ × ℝ) × ℝ := ((0,0),1)
        have directional (v : (ℝ × ℝ) × ℝ) :
            ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) (fun p => fderiv ℝ f p v) :=
          hdf.clm_apply contDiff_const
        have za (p : (ℝ × ℝ) × ℝ) :
            deriv (fun z : ℝ => f (p.1,z)) p.2 = fderiv ℝ f p ez := by
          have hl : HasDerivAt (fun z : ℝ => (p.1,z)) ez p.2 := by
            simpa [ez] using! (hasDerivAt_const p.2 p.1).prodMk (hasDerivAt_id p.2)
          have hh := (hf.differentiable (by simp) p).hasFDerivAt.comp_hasDerivAt p.2 hl
          simpa only [Function.comp_def] using! hh.deriv
        have aa (p : (ℝ × ℝ) × ℝ) :
            deriv (fun a : ℝ => f ((a,p.1.2),p.2)) p.1.1 = fderiv ℝ f p ea := by
          have hl : HasDerivAt (fun a : ℝ => ((a,p.1.2),p.2)) ea p.1.1 := by
            simpa [ea] using ((hasDerivAt_id p.1.1).prodMk
              (hasDerivAt_const p.1.1 p.1.2)).prodMk (hasDerivAt_const p.1.1 p.2)
          have hh := (hf.differentiable (by simp) p).hasFDerivAt.comp_hasDerivAt p.1.1 hl
          simpa only [Function.comp_def] using! hh.deriv
        have ba (p : (ℝ × ℝ) × ℝ) :
            deriv (fun b : ℝ => f ((p.1.1,b),p.2)) p.1.2 = fderiv ℝ f p eb := by
          have hl : HasDerivAt (fun b : ℝ => ((p.1.1,b),p.2)) eb p.1.2 := by
            simpa [eb] using ((hasDerivAt_const p.1.2 p.1.1).prodMk
              (hasDerivAt_id p.1.2)).prodMk (hasDerivAt_const p.1.2 p.2)
          have hh := (hf.differentiable (by simp) p).hasFDerivAt.comp_hasDerivAt p.1.2 hl
          simpa only [Function.comp_def] using! hh.deriv
        simp only [za,aa,ba]
        have sa := directional ea
        have sb := directional eb
        have sz := directional ez
        fun_prop
    have cutoff_lift : let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
    let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
    ∀ Y : ℝ → ℝ → ℝ, ContDiff ℝ N (Function.uncurry Y) →
    ContDiff ℝ N (fun p : (ℝ × ℝ) × ℝ => Y (R p.1.1 p.1.2) p.2) →
    (∀ z : ℝ, Y 0 z = Real.exp (-(z^2))) →
    (∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
     (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
     (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
     let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
     let yc : (ℝ × ℝ) × ℝ → ℝ := fun p => y (R p.1.1 p.1.2) p.2
     let b1 : (ℝ × ℝ) × ℝ → ℝ := fun p =>
      -p.1.1*deriv (fun z : ℝ => yc (p.1,z)) p.2
     let b2 : (ℝ × ℝ) × ℝ → ℝ := fun p =>
      -p.1.2*deriv (fun z : ℝ => yc (p.1,z)) p.2
     let b3 : (ℝ × ℝ) × ℝ → ℝ := fun p =>
      2*yc p+p.1.1*deriv (fun a : ℝ => yc ((a,p.1.2),p.2)) p.1.1+
      p.1.2*deriv (fun b : ℝ => yc ((p.1.1,b),p.2)) p.1.2
     ContDiff ℝ N yc ∧
     ContDiff ℝ N (fun p => ((b1 p,b2 p),b3 p)) ∧
     (∀ a b z : ℝ, 0 < R a b →
      b1 ((a,b),z) = -a*deriv (y (R a b)) z ∧
      b2 ((a,b),z) = -b*deriv (y (R a b)) z ∧
      b3 ((a,b),z) = 2*y (R a b) z+
       (R a b)*deriv (fun r : ℝ => y r z) (R a b)) ∧
     (∀ z : ℝ, yc ((0,0),z) = Real.exp (-(z^2)) ∧
      b1 ((0,0),z) = 0 ∧ b2 ((0,0),z) = 0 ∧
      b3 ((0,0),z) = 2*Real.exp (-(z^2)))) := by
      as_aux_lemma =>
        let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
        let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
        dsimp only
        intro Y cy cYc y0
        let Yc : (ℝ × ℝ) × ℝ → ℝ := fun p => Y (R p.1.1 p.1.2) p.2
        intro ρ hρ heven hinner houter
        let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
        let yc : (ℝ × ℝ) × ℝ → ℝ := fun p => y (R p.1.1 p.1.2) p.2
        let b1 : (ℝ × ℝ) × ℝ → ℝ := fun p => -p.1.1*deriv (fun z : ℝ => yc (p.1,z)) p.2
        let b2 : (ℝ × ℝ) × ℝ → ℝ := fun p => -p.1.2*deriv (fun z : ℝ => yc (p.1,z)) p.2
        let b3 : (ℝ × ℝ) × ℝ → ℝ := fun p =>
          2*yc p+p.1.1*deriv (fun a : ℝ => yc ((a,p.1.2),p.2)) p.1.1+
          p.1.2*deriv (fun b : ℝ => yc ((p.1.1,b),p.2)) p.1.2
        have cyc : ContDiff ℝ N yc := by
          rw [contDiff_iff_contDiffAt]
          intro p
          have cr : Continuous (fun v : (ℝ × ℝ) × ℝ => R v.1.1 v.1.2) := by
            dsimp [R]
            fun_prop
          by_cases hr : R p.1.1 p.1.2 = 0
          · have hh : ∀ᶠ v : (ℝ × ℝ) × ℝ in nhds p, R v.1.1 v.1.2 < 1 :=
              cr.continuousAt.eventually_lt continuousAt_const (by rw [hr]; norm_num)
            have heq : yc =ᶠ[nhds p] Yc := by
              filter_upwards [hh] with v hv
              have ha : |R v.1.1 v.1.2| ≤ 1 := by
                rw [abs_of_nonneg (Real.sqrt_nonneg _)]
                exact hv.le
              simp only [yc,y,hinner _ ha,one_mul,Yc]
            exact cYc.contDiffAt.congr_of_eventuallyEq heq
          · have hs : p.1.1^2+p.1.2^2 ≠ 0 := by
              intro h
              apply hr
              simp [R,h]
            have hc : ContDiffAt ℝ N (fun v : (ℝ × ℝ) × ℝ => R v.1.1 v.1.2) p := by
              dsimp [R]
              exact (show ContDiffAt ℝ N (fun v : (ℝ × ℝ) × ℝ => v.1.1^2+v.1.2^2) p
                by fun_prop).sqrt hs
            exact (hρ.contDiffAt.comp p hc).mul cYc.contDiffAt
        have cv : ContDiff ℝ N (fun p => ((b1 p,b2 p),b3 p)) := smooth_velocity yc cyc
        have cρ : ContDiff ℝ N (fun p : ℝ × ℝ => ρ p.1) := hρ.comp contDiff_fst
        have cycut : ContDiff ℝ N (Function.uncurry y) := by simpa [y] using! cρ.mul cy
        have dr (r z : ℝ) : HasDerivAt (fun t : ℝ => y t z)
            (deriv (fun t : ℝ => y t z) r) r := by
          have hc : ContDiff ℝ N (fun t : ℝ => y t z) :=
            cycut.comp (contDiff_id.prodMk (contDiff_const (c := z)))
          exact (hc.differentiable (by simp [N]) r).hasDerivAt
        refine ⟨cyc,cv,?_,?_⟩
        · intro a b z hr
          refine ⟨rfl,rfl,?_⟩
          let r : ℝ := R a b
          have hr0 : r ≠ 0 := ne_of_gt hr
          have hs : r^2 = a^2+b^2 := Real.sq_sqrt (add_nonneg (sq_nonneg a) (sq_nonneg b))
          have hs0 : a^2+b^2 ≠ 0 := by
            intro h
            apply hr0
            simp [r,R,h]
          have dRa : HasDerivAt (fun t : ℝ => R t b) (a/r) a := by
            have hp : HasDerivAt (fun t : ℝ => t^2+b^2) (2*a) a := by
              convert (((hasDerivAt_id a).pow 2).add_const (b^2)) using 1 <;>
                (try ext t) <;> (try simp only [Pi.pow_apply,id_eq]) <;> ring
            have hd : HasDerivAt (fun t : ℝ => Real.sqrt (t^2+b^2)) ((1/(2*r))*(2*a)) a := by
              simpa only [Function.comp_def] using!
                HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := Real.sqrt)
                  (h := fun t : ℝ => t^2+b^2) a (Real.hasDerivAt_sqrt hs0) hp
            have he : (1/(2*r))*(2*a) = a/r := by field_simp
            rwa [he] at hd
          have dRb : HasDerivAt (fun t : ℝ => R a t) (b/r) b := by
            have hp : HasDerivAt (fun t : ℝ => a^2+t^2) (2*b) b := by
              convert (((hasDerivAt_id b).pow 2).const_add (a^2)) using 1 <;>
                (try ext t) <;> (try simp only [Pi.pow_apply,id_eq]) <;> ring
            have hd : HasDerivAt (fun t : ℝ => Real.sqrt (a^2+t^2)) ((1/(2*r))*(2*b)) b := by
              simpa only [Function.comp_def] using!
                HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := Real.sqrt)
                  (h := fun t : ℝ => a^2+t^2) b (Real.hasDerivAt_sqrt hs0) hp
            have he : (1/(2*r))*(2*b) = b/r := by field_simp
            rwa [he] at hd
          let v : ℝ := deriv (fun s : ℝ => y s z) r
          have dx : deriv (fun t : ℝ => yc ((t,b),z)) a = v*(a/r) := by
            have hd : HasDerivAt (fun t : ℝ => y (R t b) z) (v*(a/r)) a := by
              simpa only [Function.comp_def] using!
                HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s : ℝ => y s z)
                  (h := fun t : ℝ => R t b) a (dr r z) dRa
            exact hd.deriv
          have dy : deriv (fun t : ℝ => yc ((a,t),z)) b = v*(b/r) := by
            have hd : HasDerivAt (fun t : ℝ => y (R a t) z) (v*(b/r)) b := by
              simpa only [Function.comp_def] using!
                HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s : ℝ => y s z)
                  (h := fun t : ℝ => R a t) b (dr r z) dRb
            exact hd.deriv
          try dsimp only [b3]
          rw [dx,dy]
          change 2*y r z+a*(v*(a/r))+b*(v*(b/r)) = 2*y r z+r*v
          field_simp
          nlinarith [congrArg (fun s : ℝ => s*v) hs]
        · intro z
          simp [yc,y,b1,b2,b3,R,hinner 0 (by norm_num),y0]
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
    have mass : (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2) = 1 := by
      rw [integral_sin_sq]
      simp only [Real.sin_zero, Real.cos_zero, Real.sin_pi, Real.cos_pi, zero_mul, mul_zero,
        sub_zero, zero_sub, neg_zero, zero_add]
      field_simp [Real.pi_ne_zero]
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
  
    have general : ∀ y : ℝ → ℝ → ℝ, ContDiff ℝ 2 (Function.uncurry y) →
    let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
     iteratedDeriv 2 (fun t : ℝ => f t z) r +
     (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z
    let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
    (let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
     let b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z
     let b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z
     let b3 : ℝ → ℝ → ℝ → ℝ := fun a b z =>
      2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)
     ∀ a b z : ℝ, 0 < R a b →
     deriv (fun t : ℝ => b1 t b z) a+deriv (fun t : ℝ => b2 a t z) b+deriv (b3 a b) z = 0 ∧
     deriv (fun t : ℝ => b3 a t z) b-deriv (b2 a b) z = -b*Ω (R a b) z ∧
     deriv (b1 a b) z-deriv (fun t : ℝ => b3 t b z) a = a*Ω (R a b) z ∧
     deriv (fun t : ℝ => b2 t b z) a-deriv (fun t : ℝ => b1 a t z) b = 0) := by
      as_aux_lemma =>
        intro y hy
        let F : ℝ × ℝ → ℝ := Function.uncurry y
        let e1 : ℝ × ℝ := (1,0)
        let e2 : ℝ × ℝ := (0,1)
        let A : ℝ → ℝ → ℝ := fun r z => fderiv ℝ F (r,z) e1
        let B : ℝ → ℝ → ℝ := fun r z => fderiv ℝ F (r,z) e2
        let H : (ℝ × ℝ) → (ℝ × ℝ) → (ℝ × ℝ) → ℝ :=
          fun p v w => fderiv ℝ (fderiv ℝ F) p v w
        have hf : ContDiff ℝ 2 F := hy
        have hdf : ContDiff ℝ 1 (fderiv ℝ F) :=
          (contDiff_succ_iff_fderiv.mp (show ContDiff ℝ (1+1) F from hf)).2.2
        have first (γ : ℝ → ℝ × ℝ) (t : ℝ) (v : ℝ × ℝ)
            (hγ : HasDerivAt γ v t) :
            HasDerivAt (fun s => F (γ s)) (fderiv ℝ F (γ t) v) t := by
          simpa only [Function.comp_def] using!
            ((hf.differentiable (by norm_num)) (γ t)).hasFDerivAt.comp_hasDerivAt t hγ
        have second (γ : ℝ → ℝ × ℝ) (t : ℝ) (v w : ℝ × ℝ)
            (hγ : HasDerivAt γ v t) :
            HasDerivAt (fun s => fderiv ℝ F (γ s) w) (H (γ t) v w) t := by
          have hh := ((hdf.differentiable (by norm_num)) (γ t)).hasFDerivAt.comp_hasDerivAt t hγ
          simpa only [Function.comp_def, ContinuousLinearMap.map_zero, add_zero, H] using!
            hh.clm_apply (hasDerivAt_const t w)
        have lineR (r z : ℝ) : HasDerivAt (fun t : ℝ => (t,z)) e1 r := by
          simpa [e1] using (hasDerivAt_id r).prodMk (hasDerivAt_const r z)
        have lineZ (r z : ℝ) : HasDerivAt (fun t : ℝ => (r,t)) e2 z := by
          simpa [e2] using (hasDerivAt_const z r).prodMk (hasDerivAt_id z)
        have dyR (r z : ℝ) : HasDerivAt (fun t => y t z) (A r z) r :=
          first _ r e1 (lineR r z)
        have dyZ (r z : ℝ) : HasDerivAt (y r) (B r z) z :=
          first _ z e2 (lineZ r z)
        have dAR (r z : ℝ) : HasDerivAt (fun t => A t z) (H (r,z) e1 e1) r :=
          second _ r e1 e1 (lineR r z)
        have dAZ (r z : ℝ) : HasDerivAt (A r) (H (r,z) e2 e1) z :=
          second _ z e2 e1 (lineZ r z)
        have dBR (r z : ℝ) : HasDerivAt (fun t => B t z) (H (r,z) e1 e2) r :=
          second _ r e1 e2 (lineR r z)
        have dBZ (r z : ℝ) : HasDerivAt (B r) (H (r,z) e2 e2) z :=
          second _ z e2 e2 (lineZ r z)
        have mixed (r z : ℝ) : H (r,z) e1 e2 = H (r,z) e2 e1 := by
          exact (hf.contDiffAt.isSymmSndFDerivAt (by simp [minSmoothness, show IsRCLikeNormedField ℝ from inferInstance])) e1 e2
        have yr (r z : ℝ) : deriv (fun t => y t z) r = A r z := (dyR r z).deriv
        have yz (r z : ℝ) : deriv (y r) z = B r z := (dyZ r z).deriv
        have yrr (r z : ℝ) : iteratedDeriv 2 (fun t => y t z) r = H (r,z) e1 e1 := by
          rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one]
          rw [show deriv (fun t => y t z) = (fun t => A t z) from funext (fun t => yr t z)]
          exact (dAR r z).deriv
        have yzz (r z : ℝ) : iteratedDeriv 2 (y r) z = H (r,z) e2 e2 := by
          rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one]
          rw [show deriv (y r) = B r from funext (yz r)]
          exact (dBZ r z).deriv
        dsimp only
        simp only [yr, yz, yrr, yzz]
        intro a b z hr
        let r : ℝ := Real.sqrt (a^2+b^2)
        have hr0 : r ≠ 0 := ne_of_gt hr
        have hs : r^2 = a^2+b^2 := Real.sq_sqrt (add_nonneg (sq_nonneg a) (sq_nonneg b))
        have hs0 : a^2+b^2 ≠ 0 := by
          intro h
          have : r = 0 := by simpa [r,h]
          exact hr0 this
        have dRa : HasDerivAt (fun t : ℝ => Real.sqrt (t^2+b^2)) (a/r) a := by
          have hp : HasDerivAt (fun t : ℝ => t^2+b^2) (2*a) a := by
            convert (((hasDerivAt_id a).pow 2).add_const (b^2)) using 1 <;>
              (try ext t) <;> (try simp only [Pi.pow_apply, id_eq]) <;> ring
          have hd : HasDerivAt (fun t : ℝ => Real.sqrt (t^2+b^2)) ((1/(2*r))*(2*a)) a := by
            simpa only [Function.comp_def] using!
              HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := Real.sqrt)
                (h := fun t : ℝ => t^2+b^2) a (Real.hasDerivAt_sqrt hs0) hp
          have he : (1/(2*r))*(2*a) = a/r := by
            field_simp
          rwa [he] at hd
        have dRb : HasDerivAt (fun t : ℝ => Real.sqrt (a^2+t^2)) (b/r) b := by
          have hp : HasDerivAt (fun t : ℝ => a^2+t^2) (2*b) b := by
            convert (((hasDerivAt_id b).pow 2).const_add (a^2)) using 1 <;>
              (try ext t) <;> (try simp only [Pi.pow_apply, id_eq]) <;> ring
          have hd : HasDerivAt (fun t : ℝ => Real.sqrt (a^2+t^2)) ((1/(2*r))*(2*b)) b := by
            simpa only [Function.comp_def] using!
              HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := Real.sqrt)
                (h := fun t : ℝ => a^2+t^2) b (Real.hasDerivAt_sqrt hs0) hp
          have he : (1/(2*r))*(2*b) = b/r := by
            field_simp
          rwa [he] at hd
        have daY : HasDerivAt (fun t : ℝ => y (Real.sqrt (t^2+b^2)) z) (A r z*(a/r)) a := by
          simpa only [Function.comp_def] using!
            HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s => y s z)
              (h := fun t : ℝ => Real.sqrt (t^2+b^2)) a (dyR r z) dRa
        have dbY : HasDerivAt (fun t : ℝ => y (Real.sqrt (a^2+t^2)) z) (A r z*(b/r)) b := by
          simpa only [Function.comp_def] using!
            HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s => y s z)
              (h := fun t : ℝ => Real.sqrt (a^2+t^2)) b (dyR r z) dRb
        have daA : HasDerivAt (fun t : ℝ => A (Real.sqrt (t^2+b^2)) z) (H (r,z) e1 e1*(a/r)) a := by
          simpa only [Function.comp_def] using!
            HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s => A s z)
              (h := fun t : ℝ => Real.sqrt (t^2+b^2)) a (dAR r z) dRa
        have dbA : HasDerivAt (fun t : ℝ => A (Real.sqrt (a^2+t^2)) z) (H (r,z) e1 e1*(b/r)) b := by
          simpa only [Function.comp_def] using!
            HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s => A s z)
              (h := fun t : ℝ => Real.sqrt (a^2+t^2)) b (dAR r z) dRb
        have daB : HasDerivAt (fun t : ℝ => B (Real.sqrt (t^2+b^2)) z) (H (r,z) e1 e2*(a/r)) a := by
          simpa only [Function.comp_def] using!
            HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s => B s z)
              (h := fun t : ℝ => Real.sqrt (t^2+b^2)) a (dBR r z) dRa
        have dbB : HasDerivAt (fun t : ℝ => B (Real.sqrt (a^2+t^2)) z) (H (r,z) e1 e2*(b/r)) b := by
          simpa only [Function.comp_def] using!
            HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s => B s z)
              (h := fun t : ℝ => Real.sqrt (a^2+t^2)) b (dBR r z) dRb
        have dx1 : deriv (fun t : ℝ => -t*B (Real.sqrt (t^2+b^2)) z) a =
            -B r z-a*H (r,z) e1 e2*(a/r) := by
          apply HasDerivAt.deriv
          convert (((hasDerivAt_id a).neg).mul daB) using 1 <;> (try ext t) <;>
            (try simp only [Pi.neg_apply, Pi.mul_apply, Pi.add_apply, id_eq]) <;> ring
        have dy2 : deriv (fun t : ℝ => -t*B (Real.sqrt (a^2+t^2)) z) b =
            -B r z-b*H (r,z) e1 e2*(b/r) := by
          apply HasDerivAt.deriv
          convert (((hasDerivAt_id b).neg).mul dbB) using 1 <;> (try ext t) <;>
            (try simp only [Pi.neg_apply, Pi.mul_apply, Pi.add_apply, id_eq]) <;> ring
        have dz3 : deriv (fun t : ℝ => 2*y r t+r*A r t) z =
            2*B r z+r*H (r,z) e2 e1 :=
          (((dyZ r z).const_mul 2).add ((dAZ r z).const_mul r)).deriv
        have dy3 : deriv (fun t : ℝ => 2*y (Real.sqrt (a^2+t^2)) z+
            Real.sqrt (a^2+t^2)*A (Real.sqrt (a^2+t^2)) z) b =
            (3*A r z+r*H (r,z) e1 e1)*(b/r) := by
          convert ((dbY.const_mul 2).add (dRb.mul dbA)).deriv using 1 <;> (try { congr 1; funext t }) <;>
            (try simp only [Pi.neg_apply, Pi.mul_apply, Pi.add_apply, id_eq]) <;> ring
        have dx3 : deriv (fun t : ℝ => 2*y (Real.sqrt (t^2+b^2)) z+
            Real.sqrt (t^2+b^2)*A (Real.sqrt (t^2+b^2)) z) a =
            (3*A r z+r*H (r,z) e1 e1)*(a/r) := by
          convert ((daY.const_mul 2).add (dRa.mul daA)).deriv using 1 <;> (try { congr 1; funext t }) <;>
            (try simp only [Pi.neg_apply, Pi.mul_apply, Pi.add_apply, id_eq]) <;> ring
        have dz1 : deriv (fun t : ℝ => -a*B r t) z = -a*H (r,z) e2 e2 :=
          ((dBZ r z).const_mul (-a)).deriv
        have dz2 : deriv (fun t : ℝ => -b*B r t) z = -b*H (r,z) e2 e2 :=
          ((dBZ r z).const_mul (-b)).deriv
        have dx2 : deriv (fun t : ℝ => -b*B (Real.sqrt (t^2+b^2)) z) a =
            -b*(H (r,z) e1 e2*(a/r)) := (daB.const_mul (-b)).deriv
        have dy1 : deriv (fun t : ℝ => -a*B (Real.sqrt (a^2+t^2)) z) b =
            -a*(H (r,z) e1 e2*(b/r)) := (dbB.const_mul (-a)).deriv
        rw [dx1, dy2, dz3, dy3, dz2, dz1, dx3, dx2, dy1]
        change (-B r z-a*H (r,z) e1 e2*(a/r))+
            (-B r z-b*H (r,z) e1 e2*(b/r))+(2*B r z+r*H (r,z) e2 e1) = 0 ∧ _
        rw [mixed]
        constructor
        · field_simp
          nlinarith [congrArg (fun t : ℝ => t*H (r,z) e2 e1) hs]
        constructor
        · change (3*A r z+r*H (r,z) e1 e1)*(b/r)-(-b*H (r,z) e2 e2) =
            -b*(-(H (r,z) e1 e1+(3/r)*A r z+H (r,z) e2 e2))
          field_simp
          ring
        constructor
        · change -a*H (r,z) e2 e2-(3*A r z+r*H (r,z) e1 e1)*(a/r) =
            a*(-(H (r,z) e1 e1+(3/r)*A r z+H (r,z) e2 e2))
          field_simp
          ring
        · field_simp
          ring
  
    have partial3 : let n : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
        ∀ f : (ℝ × ℝ) × ℝ → ℝ, ContDiff ℝ n f →
        ContDiff ℝ n (fun p : (ℝ × ℝ) × ℝ => deriv (fun a => f ((a,p.1.2),p.2)) p.1.1) ∧
        ContDiff ℝ n (fun p : (ℝ × ℝ) × ℝ => deriv (fun b => f ((p.1.1,b),p.2)) p.1.2) ∧
        ContDiff ℝ n (fun p : (ℝ × ℝ) × ℝ => deriv (fun z => f (p.1,z)) p.2) := by
      as_aux_lemma =>
        dsimp only
        intro f hf
        have hd := (contDiff_infty_iff_fderiv.mp hf).2
        have along (v : (ℝ × ℝ) × ℝ) : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞)
            (fun p => fderiv ℝ f p v) := hd.clm_apply contDiff_const
        have line (p : (ℝ × ℝ) × ℝ) (γ : ℝ → (ℝ × ℝ) × ℝ)
            (t : ℝ) (v : (ℝ × ℝ) × ℝ) (hγ : HasDerivAt γ v t) (he : γ t = p) :
            deriv (fun s => f (γ s)) t = fderiv ℝ f p v := by
          have hh := (hf.differentiable (by simp) (γ t)).hasFDerivAt.comp_hasDerivAt t hγ
          simpa only [Function.comp_def,he] using! hh.deriv
        have ha (p : (ℝ × ℝ) × ℝ) : deriv (fun a => f ((a,p.1.2),p.2)) p.1.1 =
            fderiv ℝ f p ((1,0),0) := line p _ _ _
              (by simpa using! ((hasDerivAt_id p.1.1).prodMk (hasDerivAt_const p.1.1 p.1.2)).prodMk (hasDerivAt_const p.1.1 p.2)) rfl
        have hb (p : (ℝ × ℝ) × ℝ) : deriv (fun b => f ((p.1.1,b),p.2)) p.1.2 =
            fderiv ℝ f p ((0,1),0) := line p _ _ _
              (by simpa using! ((hasDerivAt_const p.1.2 p.1.1).prodMk (hasDerivAt_id p.1.2)).prodMk (hasDerivAt_const p.1.2 p.2)) rfl
        have hz (p : (ℝ × ℝ) × ℝ) : deriv (fun z => f (p.1,z)) p.2 =
            fderiv ℝ f p ((0,0),1) := line p _ _ _
              (by simpa using! (hasDerivAt_const p.2 p.1).prodMk (hasDerivAt_id p.2)) rfl
        simp only [ha,hb,hz]
        exact ⟨along _,along _,along _⟩
    have radial_partial : let n : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
        ∀ f : ℝ × ℝ → ℝ, ContDiff ℝ n f →
        ContDiff ℝ n (fun p : ℝ × ℝ => deriv (fun r => f (r,p.2)) p.1) := by
      as_aux_lemma =>
        dsimp only
        intro f hf
        have hd := (contDiff_infty_iff_fderiv.mp hf).2
        have he (p : ℝ × ℝ) : deriv (fun r => f (r,p.2)) p.1 = fderiv ℝ f p (1,0) := by
          have hl : HasDerivAt (fun r : ℝ => (r,p.2)) (1,0) p.1 := by
            simpa using! (hasDerivAt_id p.1).prodMk (hasDerivAt_const p.1 p.2)
          have hh := (hf.differentiable (by simp) p).hasFDerivAt.comp_hasDerivAt p.1 hl
          simpa only [Function.comp_def] using! hh.deriv
        simp only [he]
        exact hd.clm_apply contDiff_const
  
    have omega_extension : let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
        let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
        ∀ Y : ℝ → ℝ → ℝ, ContDiff ℝ N (Function.uncurry Y) →
        ∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ →
        (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) → (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
        ∀ Ω : ℝ → ℝ → ℝ,
        (∀ r z : ℝ, 0 < r → Ω r z =
          -((deriv (deriv ρ) r+(3/r)*deriv ρ r)*Y r z+
            2*deriv ρ r*deriv (fun t : ℝ => Y t z) r)) →
        let Ωc : (ℝ × ℝ) × ℝ → ℝ := fun p =>
          if 0 < R p.1.1 p.1.2 then Ω (R p.1.1 p.1.2) p.2 else 0
        ContDiff ℝ N Ωc ∧
        (∀ p : (ℝ × ℝ) × ℝ, R p.1.1 p.1.2 < 1 ∨ 2 < R p.1.1 p.1.2 → Ωc p = 0) := by
      as_aux_lemma =>
        dsimp only
        intro Y cY ρ cρ hi ho Ω hΩ
        let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
        let Ωc : (ℝ × ℝ) × ℝ → ℝ := fun p =>
          if 0 < R p.1.1 p.1.2 then Ω (R p.1.1 p.1.2) p.2 else 0
        change ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) Ωc ∧ _
        have flat (r c : ℝ) (h : ρ =ᶠ[nhds r] (fun _ : ℝ => c)) : deriv ρ r = 0 ∧ deriv (deriv ρ) r = 0 := by
          constructor
          · rw [h.deriv_eq]; exact deriv_const r c
          · rw [h.deriv.deriv_eq]; simp
        have ozero (r z : ℝ) (hr : 0 < r) (hout : r < 1 ∨ 2 < r) : Ω r z = 0 := by
          have hh : deriv ρ r = 0 ∧ deriv (deriv ρ) r = 0 := by
            rcases hout with hin | hout
            · apply flat r 1
              filter_upwards [continuous_abs.continuousAt.eventually_lt continuousAt_const
                (show |r| < 1 by rwa [abs_of_pos hr])] with t ht
              exact hi t ht.le
            · apply flat r 0
              filter_upwards [continuousAt_const.eventually_lt continuousAt_id hout] with t ht
              exact ho t (le_trans (le_of_lt ht) (le_abs_self t))
          rw [hΩ r z hr,hh.1,hh.2]
          ring
        have zero (p : (ℝ × ℝ) × ℝ) (hp : R p.1.1 p.1.2 < 1 ∨ 2 < R p.1.1 p.1.2) : Ωc p = 0 := by
          dsimp only [Ωc]
          split_ifs with hr
          · exact ozero _ _ hr hp
          · rfl
        have cp : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) (deriv ρ) := by
          apply ContDiff.deriv'
          simpa using cρ
        have cpp : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) (deriv (deriv ρ)) := by
          apply ContDiff.deriv'
          simpa using cp
        have cYr := radial_partial (Function.uncurry Y) cY
        have cR : Continuous (fun p : (ℝ × ℝ) × ℝ => R p.1.1 p.1.2) := by dsimp [R]; fun_prop
        refine ⟨?_,zero⟩
        rw [contDiff_iff_contDiffAt]
        intro p
        by_cases hr : 0 < R p.1.1 p.1.2
        · have hs : p.1.1^2+p.1.2^2 ≠ 0 := by
            intro h; simpa [R,h] using hr
          have cr : ContDiffAt ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞)
              (fun v : (ℝ × ℝ) × ℝ => R v.1.1 v.1.2) p := by
            exact (show ContDiffAt ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞)
              (fun v : (ℝ × ℝ) × ℝ => v.1.1^2+v.1.2^2) p by fun_prop).sqrt hs
          have cz : ContDiffAt ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞)
              (fun v : (ℝ × ℝ) × ℝ => (R v.1.1 v.1.2,v.2)) p := cr.prodMk (by fun_prop)
          have cexpr := ((((cpp.contDiffAt.comp p cr).add
            (((contDiffAt_const (c := (3:ℝ))).div cr (ne_of_gt hr)).mul
              (cp.contDiffAt.comp p cr))).mul (cY.contDiffAt.comp p cz)).add
            (((contDiffAt_const (c := (2:ℝ))).mul (cp.contDiffAt.comp p cr)).mul (cYr.contDiffAt.comp p cz))).neg
          apply cexpr.congr_of_eventuallyEq
          filter_upwards [cR.continuousAt.eventually (lt_mem_nhds hr)] with v hv
          exact (if_pos hv).trans (hΩ _ _ hv)
        · have hr0 : R p.1.1 p.1.2 = 0 := le_antisymm (le_of_not_gt hr) (Real.sqrt_nonneg _)
          apply (contDiffAt_const (c := (0:ℝ))).congr_of_eventuallyEq
          filter_upwards [cR.continuousAt.eventually_lt continuousAt_const
            (show R p.1.1 p.1.2 < 1 by rw [hr0]; norm_num)] with v hv
          exact zero v (Or.inl hv)
  
    have dense_zero (f : (ℝ × ℝ) × ℝ → ℝ) (cf : Continuous f)
        (hf : ∀ a b z : ℝ, 0 < Real.sqrt (a^2+b^2) → f ((a,b),z) = 0) : ∀ p, f p = 0 := by
      as_aux_lemma =>
        intro p
        have cγ : Continuous (fun a : ℝ => ((a,p.1.2),p.2)) := by fun_prop
        have he := Continuous.ext_on (dense_compl_singleton (0:ℝ)) (cf.comp cγ)
          (continuous_const (y := (0:ℝ))) (fun a ha => by
            have ha0 : a ≠ 0 := by simpa using ha
            exact hf a p.1.2 p.2 (Real.sqrt_pos.2
              (lt_of_lt_of_le (sq_pos_of_ne_zero ha0) (le_add_of_nonneg_right (sq_nonneg p.1.2)))))
        exact congrFun he p.1.1
    have global_glue : let n : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
        ∀ b1 b2 b3 : ℝ → ℝ → ℝ → ℝ,
        ∀ Ωc : (ℝ × ℝ) × ℝ → ℝ,
        ContDiff ℝ n (fun p : (ℝ × ℝ) × ℝ => ((b1 p.1.1 p.1.2 p.2,b2 p.1.1 p.1.2 p.2),b3 p.1.1 p.1.2 p.2)) →
        Continuous Ωc →
        (∀ a b z : ℝ, 0 < Real.sqrt (a^2+b^2) →
          deriv (fun t => b1 t b z) a+deriv (fun t => b2 a t z) b+deriv (b3 a b) z = 0 ∧
          deriv (fun t => b3 a t z) b-deriv (b2 a b) z = -b*Ωc ((a,b),z) ∧
          deriv (b1 a b) z-deriv (fun t => b3 t b z) a = a*Ωc ((a,b),z) ∧
          deriv (fun t => b2 t b z) a-deriv (fun t => b1 a t z) b = 0) →
        ∀ a b z : ℝ,
          deriv (fun t => b1 t b z) a+deriv (fun t => b2 a t z) b+deriv (b3 a b) z = 0 ∧
          deriv (fun t => b3 a t z) b-deriv (b2 a b) z = -b*Ωc ((a,b),z) ∧
          deriv (b1 a b) z-deriv (fun t => b3 t b z) a = a*Ωc ((a,b),z) ∧
          deriv (fun t => b2 t b z) a-deriv (fun t => b1 a t z) b = 0 := by
      as_aux_lemma =>
        dsimp only
        intro b1 b2 b3 Ωc cB cΩ ho
        have c1 := contDiff_fst.comp (contDiff_fst.comp cB)
        have c2 := contDiff_snd.comp (contDiff_fst.comp cB)
        have c3 := contDiff_snd.comp cB
        obtain ⟨d1a,d1b,d1z⟩ := partial3 _ c1
        obtain ⟨d2a,d2b,d2z⟩ := partial3 _ c2
        obtain ⟨d3a,d3b,d3z⟩ := partial3 _ c3
        have h0 := dense_zero _ ((d1a.continuous.add d2b.continuous).add d3z.continuous)
          (fun a b z hr => (ho a b z hr).1)
        have h1 := dense_zero _ ((d3b.continuous.sub d2z.continuous).add
          ((continuous_snd.comp continuous_fst).mul cΩ))
          (fun a b z hr => by
            change deriv (fun t => b3 a t z) b-deriv (b2 a b) z+b*Ωc ((a,b),z) = 0
            linarith only [(ho a b z hr).2.1])
        have h2 := dense_zero _ ((d1z.continuous.sub d3a.continuous).sub
          ((continuous_fst.comp continuous_fst).mul cΩ))
          (fun a b z hr => by
            change deriv (b1 a b) z-deriv (fun t => b3 t b z) a-a*Ωc ((a,b),z) = 0
            linarith only [(ho a b z hr).2.2.1])
        have h3 := dense_zero _ (d2a.continuous.sub d1b.continuous)
          (fun a b z hr => (ho a b z hr).2.2.2)
        intro a b z
        refine ⟨h0 ((a,b),z),?_,?_,h3 ((a,b),z)⟩
        · have hh := h1 ((a,b),z)
          dsimp only [Pi.add_apply,Pi.sub_apply,Pi.mul_apply,Function.comp_def] at hh
          linarith only [hh]
        · have hh := h2 ((a,b),z)
          dsimp only [Pi.add_apply,Pi.sub_apply,Pi.mul_apply,Function.comp_def] at hh
          linarith only [hh]
  
    dsimp only [Yc] at cYc
    generalize hYoriginal : Y = F at cy cYc y0 product ⊢
  
    intro ρ hρ heven hinner houter
    let y : ℝ → ℝ → ℝ := fun r z => ρ r*F r z
    let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
    let Ωc : (ℝ × ℝ) × ℝ → ℝ := fun p => if 0 < R p.1.1 p.1.2 then Ω (R p.1.1 p.1.2) p.2 else 0
    let b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z
    let b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z
    let b3 : ℝ → ℝ → ℝ → ℝ := fun a b z => 2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)
    have hρ2 : ContDiff ℝ 2 ρ := hρ.of_le (by simp [N])
    have cycut : ContDiff ℝ 2 (Function.uncurry y) := by
      simpa only [y,Function.uncurry] using!
        (hρ2.comp contDiff_fst).mul (cy.of_le (by simp [N]))
    have hlift := cutoff_lift F cy cYc y0 ρ hρ heven hinner houter
    have heq : (fun p : (ℝ × ℝ) × ℝ => ((b1 p.1.1 p.1.2 p.2,b2 p.1.1 p.1.2 p.2),b3 p.1.1 p.1.2 p.2)) =
        (fun p : (ℝ × ℝ) × ℝ =>
          ((-p.1.1*deriv (fun z => y (R p.1.1 p.1.2) z) p.2,
            -p.1.2*deriv (fun z => y (R p.1.1 p.1.2) z) p.2),
           2*y (R p.1.1 p.1.2) p.2+
            p.1.1*deriv (fun a => y (R a p.1.2) p.2) p.1.1+
            p.1.2*deriv (fun b => y (R p.1.1 b) p.2) p.1.2)) := by
      funext p
      refine Prod.ext (by rfl) ?_
      by_cases hr : 0 < R p.1.1 p.1.2
      · exact (hlift.2.2.1 p.1.1 p.1.2 p.2 hr).2.2.symm
      · have hz : R p.1.1 p.1.2 = 0 := le_antisymm (le_of_not_gt hr) (Real.sqrt_nonneg _)
        have hs := Real.sq_sqrt (add_nonneg (sq_nonneg p.1.1) (sq_nonneg p.1.2))
        change (R p.1.1 p.1.2)^2 = p.1.1^2+p.1.2^2 at hs
        rw [hz] at hs
        have ha : p.1.1 = 0 := by nlinarith only [hs,sq_nonneg p.1.2,sq_nonneg p.1.1]
        have hb : p.1.2 = 0 := by nlinarith only [hs,sq_nonneg p.1.2,sq_nonneg p.1.1]
        simp [b3,hz,ha,hb,R]
    have cB : ContDiff ℝ N (fun p : (ℝ × ℝ) × ℝ =>
        ((b1 p.1.1 p.1.2 p.2,b2 p.1.1 p.1.2 p.2),b3 p.1.1 p.1.2 p.2)) := by
      rw [heq]
      exact hlift.2.1
    have formula (r z : ℝ) (hr : 0 < r) : Ω r z =
        -((deriv (deriv ρ) r+(3/r)*deriv ρ r)*F r z+
          2*deriv ρ r*deriv (fun t : ℝ => F t z) r) := by
      exact congrArg Neg.neg (product ρ hρ2 r z hr)
    have hΩ := omega_extension F cy ρ hρ hinner houter Ω formula
    have off (a b z : ℝ) (hr : 0 < R a b) := general y cycut a b z hr
    refine ⟨cB,hΩ.1,?_,hΩ.2,?_,?_⟩
    · apply global_glue b1 b2 b3 Ωc cB hΩ.1.continuous
      intro a b z hr
      simpa only [Ωc,R,if_pos hr] using! off a b z hr
    · intro a b z hr
      exact if_pos hr
    · intro z
      simp [Ωc,R]
end BRKWorkspace
