import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
    let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
    let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
    let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
    let Yc : (ℝ × ℝ) × ℝ → ℝ := fun p => Y (R p.1.1 p.1.2) p.2
    change (∀ a b z : ℝ, Y (R a b) z =
     (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,
     q (t*(a*Real.cos θ+b*Real.sin θ)) z))) ∧
    ContDiff ℝ N Yc ∧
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
      b3 ((0,0),z) = 2*Real.exp (-(z^2))))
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
    have qez (s z : ℝ) : q s (-z) = q s z := by
      simp only [qreal, neg_sq, mul_neg, Real.cos_neg]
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
        change ∀ Y : ℝ → ℝ → ℝ, ContDiff ℝ N (Function.uncurry Y) →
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
          b3 ((0,0),z) = 2*Real.exp (-(z^2))))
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
        change ContDiff ℝ N yc ∧ ContDiff ℝ N (fun p => ((b1 p,b2 p),b3 p)) ∧
          (∀ a b z : ℝ, 0 < R a b →
           b1 ((a,b),z) = -a*deriv (y (R a b)) z ∧
           b2 ((a,b),z) = -b*deriv (y (R a b)) z ∧
           b3 ((a,b),z) = 2*y (R a b) z+(R a b)*deriv (fun r : ℝ => y r z) (R a b)) ∧
          (∀ z : ℝ, yc ((0,0),z) = Real.exp (-(z^2)) ∧
           b1 ((0,0),z) = 0 ∧ b2 ((0,0),z) = 0 ∧ b3 ((0,0),z) = 2*Real.exp (-(z^2)))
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
          dsimp only [b3]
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
    refine ⟨rep,cYc,?_⟩
    exact cutoff_lift Y cy cYc y0
end BRKWorkspace
