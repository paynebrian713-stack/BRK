import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro n
  apply (MeasureTheory.memLp_two_iff_integrable_sq (by fun_prop)).2
  have h := integrable_rpow_mul_exp_neg_mul_sq (b := (2 : ℝ)) (by norm_num) (s := ((n * 2 : ℕ) : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg _))
  have h' : MeasureTheory.Integrable (fun z : ℝ => z ^ (n * 2) * Real.exp (-2 * z ^ 2)) := by
    simpa only [Real.rpow_natCast] using h
  convert h' using 1
  ext z
  rw [mul_pow, ← pow_mul, pow_two (Real.exp (-(z ^ 2))), ← Real.exp_add]
  congr 1 <;> ring
end BRKWorkspace
