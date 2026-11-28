import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have hi (n : ℕ) : MeasureTheory.Integrable (fun z : ℝ => z ^ n * Real.exp (-2 * z ^ 2)) := by
    simpa only [Real.rpow_natCast] using
      (integrable_rpow_mul_exp_neg_mul_sq (b := (2 : ℝ)) (by norm_num)
        (s := (n : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg n)))
  have hf : MeasureTheory.Integrable (fun z : ℝ => (z - 4 * z ^ 3) * Real.exp (-2 * z ^ 2)) := by
    convert (hi 1).sub ((hi 3).const_mul 4) using 1 <;> ext z <;> simp only [pow_one] <;> (try ext z) <;> (try simp only [Pi.sub_apply, Pi.add_apply, Pi.pow_apply, id_eq]) <;> ring
  have hd : MeasureTheory.Integrable (fun z : ℝ => (1 - 16 * z ^ 2 + 16 * z ^ 4) * Real.exp (-2 * z ^ 2)) := by
    convert ((hi 0).sub ((hi 2).const_mul 16)).add ((hi 4).const_mul 16) using 1 <;> ext z <;> simp only [pow_zero, one_mul] <;> (try ext z) <;> (try simp only [Pi.sub_apply, Pi.add_apply, Pi.pow_apply, id_eq]) <;> ring
  have hderiv (x : ℝ) : HasDerivAt
      (fun z : ℝ => (z - 4 * z ^ 3) * Real.exp (-2 * z ^ 2))
      ((1 - 16 * x ^ 2 + 16 * x ^ 4) * Real.exp (-2 * x ^ 2)) x := by
    have hp : HasDerivAt (fun z : ℝ => z - 4 * z ^ 3) (1 - 12 * x ^ 2) x := by
      convert (hasDerivAt_id x).sub (((hasDerivAt_id x).pow 3).const_mul 4) using 1 <;> (try ext z) <;> (try simp only [Pi.sub_apply, Pi.add_apply, Pi.pow_apply, id_eq]) <;> ring
    have hq : HasDerivAt (fun z : ℝ => -2 * z ^ 2) (-4 * x) x := by
      convert ((hasDerivAt_id x).pow 2).const_mul (-2) using 1 <;> (try ext z) <;> (try simp only [Pi.sub_apply, Pi.add_apply, Pi.pow_apply, id_eq]) <;> ring
    convert hp.mul hq.exp using 1 <;> (try ext z) <;> (try simp only [Pi.sub_apply, Pi.add_apply, Pi.pow_apply, id_eq]) <;> ring
  have hz := MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable hderiv hd hf
  have he : MeasureTheory.Integrable (fun z : ℝ => Real.exp (-2 * z ^ 2)) := by
    simpa only [pow_zero, one_mul] using hi 0
  have heq : (∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2) =
      3 * Real.sqrt (Real.pi / 2) := by
    calc
      _ = ∫ z : ℝ, 3 * Real.exp (-2 * z ^ 2) +
            (1 - 16 * z ^ 2 + 16 * z ^ 4) * Real.exp (-2 * z ^ 2) := by
        apply MeasureTheory.integral_congr_ae
        filter_upwards [] with z
        rw [mul_pow, pow_two (Real.exp (-(z ^ 2))), ← Real.exp_add]
        rw [show -(z ^ 2) + -(z ^ 2) = -2 * z ^ 2 by ring]
        ring
      _ = 3 * (∫ z : ℝ, Real.exp (-2 * z ^ 2)) + 0 := by
        rw [MeasureTheory.integral_add (he.const_mul 3) hd, MeasureTheory.integral_const_mul, hz]
      _ = 3 * Real.sqrt (Real.pi / 2) := by rw [integral_gaussian]; ring
  exact ⟨heq, by rw [heq]; positivity⟩
end BRKWorkspace
