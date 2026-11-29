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
    let ur : ℝ → ℝ → ℝ := fun r z => -r*deriv (y r) z
    let uz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r
    ContDiff ℝ 2 (Function.uncurry y) ∧
    (∀ r z : ℝ, 0 < r →
     deriv (fun t : ℝ => ur t z) r+ur r z/r+deriv (uz r) z = 0 ∧
     deriv (ur r) z-deriv (fun t : ℝ => uz t z) r = r*Ω r z ∧
     ur r z/r = -deriv (y r) z ∧
     deriv (fun w : ℝ => ur r w/r) z = -iteratedDeriv 2 (y r) z) ∧
    (let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
     let b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z
     let b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z
     let b3 : ℝ → ℝ → ℝ → ℝ := fun a b z =>
      2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)
     ∀ a b z : ℝ, 0 < R a b →
     deriv (fun t : ℝ => b1 t b z) a+deriv (fun t : ℝ => b2 a t z) b+deriv (b3 a b) z = 0 ∧
     deriv (fun t : ℝ => b3 a t z) b-deriv (b2 a b) z = -b*Ω (R a b) z ∧
     deriv (b1 a b) z-deriv (fun t : ℝ => b3 t b z) a = a*Ω (R a b) z ∧
     deriv (fun t : ℝ => b2 t b z) a-deriv (fun t : ℝ => b1 a t z) b = 0)
    have general : ∀ y : ℝ → ℝ → ℝ, ContDiff ℝ 2 (Function.uncurry y) →
    let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
     iteratedDeriv 2 (fun t : ℝ => f t z) r +
     (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z
    let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
    let ur : ℝ → ℝ → ℝ := fun r z => -r*deriv (y r) z
    let uz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r
    ContDiff ℝ 2 (Function.uncurry y) ∧
    (∀ r z : ℝ, 0 < r →
     deriv (fun t : ℝ => ur t z) r+ur r z/r+deriv (uz r) z = 0 ∧
     deriv (ur r) z-deriv (fun t : ℝ => uz t z) r = r*Ω r z ∧
     ur r z/r = -deriv (y r) z ∧
     deriv (fun w : ℝ => ur r w/r) z = -iteratedDeriv 2 (y r) z) ∧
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
        refine ⟨hy, ?_, ?_⟩
        · intro r z hr
          have hr0 := ne_of_gt hr
          have drur : deriv (fun t : ℝ => -t*B t z) r = -B r z-r*H (r,z) e1 e2 := by
            apply HasDerivAt.deriv
            convert (((hasDerivAt_id r).neg).mul (dBR r z)) using 1 <;> (try ext t) <;>
              (try simp only [Pi.neg_apply, Pi.mul_apply, Pi.add_apply, id_eq]) <;> ring
          have dzur : deriv (fun t : ℝ => -r*B r t) z = -r*H (r,z) e2 e2 :=
            ((dBZ r z).const_mul (-r)).deriv
          have druz : deriv (fun t : ℝ => 2*y t z+t*A t z) r = 3*A r z+r*H (r,z) e1 e1 := by
            apply HasDerivAt.deriv
            convert (((dyR r z).const_mul 2).add ((hasDerivAt_id r).mul (dAR r z))) using 1 <;> (try ext t) <;>
              (try simp only [Pi.neg_apply, Pi.mul_apply, Pi.add_apply, id_eq]) <;> ring
          have dzuz : deriv (fun t : ℝ => 2*y r t+r*A r t) z = 2*B r z+r*H (r,z) e2 e1 :=
            (((dyZ r z).const_mul 2).add ((dAZ r z).const_mul r)).deriv
          have dzU : deriv (fun t : ℝ => -r*B r t/r) z = -H (r,z) e2 e2 := by
            convert (((dBZ r z).const_mul (-r)).div_const r).deriv using 1
            field_simp
          rw [drur, dzur, druz, dzuz, dzU, mixed]
          constructor
          · field_simp
            ring
          constructor
          · field_simp
            ring
          constructor
          · field_simp
          · rfl
        · intro a b z hr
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
    have cfull : ContDiff ℝ 2 (fun p : (ℝ × ℝ) × ℝ =>
        (Real.sin p.2)^2*Real.exp ((p.1.1*Real.cos p.2)^2-p.1.2^2)*Real.cos (2*(p.1.1*Real.cos p.2)*p.1.2)) := by
      fun_prop
    have cy : ContDiff ℝ 2 (Function.uncurry Y) := by
      have ci : ContDiff ℝ 2 (fun x : ℝ × ℝ =>
          ∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.exp ((x.1*Real.cos θ)^2-x.2^2)*Real.cos (2*(x.1*Real.cos θ)*x.2)) :=
        cfull.parametric_intervalIntegral (μ := MeasureTheory.volume) (a := (0:ℝ)) (b := Real.pi)
      simpa only [Function.uncurry, Y, qreal, mul_assoc] using!
        (contDiff_const : ContDiff ℝ 2 (fun _ : ℝ × ℝ => (2/Real.pi))).mul ci
    intro ρ hρ heven hinner houter
    have hρ2 : ContDiff ℝ 2 ρ := hρ.of_le (by simp [N])
    have cρ : ContDiff ℝ 2 (fun p : ℝ × ℝ => ρ p.1) := hρ2.comp contDiff_fst
    have hc : ContDiff ℝ 2 (Function.uncurry (fun r z : ℝ => ρ r*Y r z)) := by
      simpa only [Function.uncurry] using! cρ.mul cy
    exact general (fun r z : ℝ => ρ r*Y r z) hc
end BRKWorkspace
