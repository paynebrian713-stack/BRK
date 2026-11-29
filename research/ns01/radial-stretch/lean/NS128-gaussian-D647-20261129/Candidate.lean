import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have hi (n : ℕ) : MeasureTheory.Integrable (fun z : ℝ => z ^ n * Real.exp (-2 * z ^ 2)) := by
    simpa only [Real.rpow_natCast] using
      (integrable_rpow_mul_exp_neg_mul_sq (b := (2 : ℝ)) (by norm_num)
        (s := (n : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg n)))
  let I (n : ℕ) : ℝ := ∫ z : ℝ, z^n * Real.exp (-2*z^2)
  have hr (n : ℕ) : 4 * I (n+2) = ((n+1 : ℕ) : ℝ) * I n := by
    let f : ℝ → ℝ := fun z => z^(n+1) * Real.exp (-2*z^2)
    let g : ℝ → ℝ := fun z => ((n+1 : ℕ) : ℝ) * (z^n * Real.exp (-2*z^2)) - 4 * (z^(n+2) * Real.exp (-2*z^2))
    have hd (x : ℝ) : HasDerivAt f (g x) x := by
      have hp := (hasDerivAt_id x).pow (n+1)
      have hq : HasDerivAt (fun z : ℝ => -2*z^2) (-4*x) x := by
        convert ((hasDerivAt_id x).pow 2).const_mul (-2) using 1 <;> (try ext z) <;> simp only [Pi.pow_apply, id_eq] <;> ring
      convert hp.mul hq.exp using 1 <;> (try ext z) <;> simp only [f, g, Nat.add_sub_cancel, pow_succ, Pi.mul_apply, Pi.pow_apply, id_eq] <;> ring
    have hg : MeasureTheory.Integrable g := ((hi n).const_mul ((n+1 : ℕ) : ℝ)).sub ((hi (n+2)).const_mul 4)
    have hz := MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable hd hg (hi (n+1))
    have he : (∫ z : ℝ, g z) = ((n+1 : ℕ) : ℝ) * I n - 4 * I (n+2) := by
      dsimp [g, I]
      rw [MeasureTheory.integral_sub ((hi n).const_mul _) ((hi (n+2)).const_mul _)]
      rw [MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul]
    linarith
  refine ⟨hr, ?_⟩
  have h0 : I 0 = Real.sqrt (Real.pi/2) := by
    dsimp [I]
    simpa only [pow_zero, one_mul] using integral_gaussian (2 : ℝ)
  have h2 := hr 0
  have h4 := hr 2
  have h6 := hr 4
  have h8 := hr 6
  norm_num at h2 h4 h6 h8
  have hs : MeasureTheory.Integrable (fun z : ℝ => (625/4:ℝ)*(z^0*Real.exp (-2*z^2)) + 700*(z^2*Real.exp (-2*z^2)) + 984*(z^4*Real.exp (-2*z^2)) + 448*(z^6*Real.exp (-2*z^2)) + 64*(z^8*Real.exp (-2*z^2))) :=
    ((((hi 0).const_mul (625/4:ℝ)).add ((hi 2).const_mul 700)).add ((hi 4).const_mul 984)).add ((hi 6).const_mul 448) |>.add ((hi 8).const_mul 64)
  have hex (z : ℝ) :
      ((1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2))^2 =
      Real.exp (1/2) * ((625/4:ℝ)*(z^0*Real.exp (-2*z^2)) + 700*(z^2*Real.exp (-2*z^2)) + 984*(z^4*Real.exp (-2*z^2)) + 448*(z^6*Real.exp (-2*z^2)) + 64*(z^8*Real.exp (-2*z^2))) := by
    rw [mul_pow, mul_pow, pow_two (Real.exp (1/4-z^2)), ← Real.exp_add]
    rw [show (1/4-z^2)+(1/4-z^2) = (1/2:ℝ)+(-2*z^2) by ring, Real.exp_add]
    ring
  calc
    _ = ∫ z : ℝ, Real.exp (1/2) * ((625/4:ℝ)*(z^0*Real.exp (-2*z^2)) + 700*(z^2*Real.exp (-2*z^2)) + 984*(z^4*Real.exp (-2*z^2)) + 448*(z^6*Real.exp (-2*z^2)) + 64*(z^8*Real.exp (-2*z^2))) := by
      apply MeasureTheory.integral_congr_ae
      filter_upwards [] with z
      exact hex z
    _ = Real.exp (1/2) * ((625/4:ℝ)*I 0 + 700*I 2 + 984*I 4 + 448*I 6 + 64*I 8) := by
      rw [MeasureTheory.integral_const_mul]
      have h02 : MeasureTheory.Integrable (fun z : ℝ => (625/4:ℝ)*(z^0*Real.exp (-2*z^2)) + 700*(z^2*Real.exp (-2*z^2))) := ((hi 0).const_mul _).add ((hi 2).const_mul _)
      have h04 : MeasureTheory.Integrable (fun z : ℝ => (625/4:ℝ)*(z^0*Real.exp (-2*z^2)) + 700*(z^2*Real.exp (-2*z^2)) + 984*(z^4*Real.exp (-2*z^2))) := h02.add ((hi 4).const_mul _)
      have h06 : MeasureTheory.Integrable (fun z : ℝ => (625/4:ℝ)*(z^0*Real.exp (-2*z^2)) + 700*(z^2*Real.exp (-2*z^2)) + 984*(z^4*Real.exp (-2*z^2)) + 448*(z^6*Real.exp (-2*z^2))) := h04.add ((hi 6).const_mul _)
      rw [MeasureTheory.integral_add h06 ((hi 8).const_mul _)]
      rw [MeasureTheory.integral_add h04 ((hi 6).const_mul _)]
      rw [MeasureTheory.integral_add h02 ((hi 4).const_mul _)]
      rw [MeasureTheory.integral_add ((hi 0).const_mul _) ((hi 2).const_mul _)]
      simp only [MeasureTheory.integral_const_mul, I]
    _ = _ := by
      have hsum : (625/4:ℝ)*I 0 + 700*I 2 + 984*I 4 + 448*I 6 + 64*I 8 = 647 * I 0 := by linarith
      rw [hsum, h0]
      ring
end BRKWorkspace
