import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  let A : ℝ → ℝ := fun x => Real.exp (-(x ^ 2))
  let B : ℝ → ℝ := fun x => -2 * x * Real.exp (-(x ^ 2))
  let C : ℝ → ℝ := fun x => (4 * x ^ 2 - 2) * Real.exp (-(x ^ 2))
  have h1 (x : ℝ) : HasDerivAt A (B x) x := by
    dsimp [A, B]
    convert (((hasDerivAt_id x).pow 2).neg).exp using 1 <;> (try ext y) <;> (try simp) <;> ring
  have h2 (x : ℝ) : HasDerivAt B (C x) x := by
    have hp : HasDerivAt (fun y : ℝ => -2 * y) (-2) x := by
      convert (hasDerivAt_id x).const_mul (-2) using 1 <;> simp
    have hq : HasDerivAt (fun y : ℝ => -(y ^ 2)) (-2 * x) x := by
      convert ((hasDerivAt_id x).pow 2).neg using 1 <;> (try ext y) <;> (try simp) <;> ring
    dsimp [B, C]
    convert hp.mul hq.exp using 1 <;> (try ext y) <;> (try simp) <;> ring
  have d1 : deriv A = B := funext (fun x => (h1 x).deriv)
  have d2 : deriv B = C := funext (fun x => (h2 x).deriv)
  have hm (k : ℕ) : MeasureTheory.MemLp (fun z : ℝ => z ^ k * Real.exp (-(z ^ 2))) 2 MeasureTheory.volume := by
    apply (MeasureTheory.memLp_two_iff_integrable_sq (by fun_prop)).2
    have h := integrable_rpow_mul_exp_neg_mul_sq (b := (2 : ℝ)) (by norm_num)
      (s := ((k * 2 : ℕ) : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg _))
    have hi : MeasureTheory.Integrable (fun z : ℝ => z ^ (k * 2) * Real.exp (-2 * z ^ 2)) := by
      simpa only [Real.rpow_natCast] using h
    convert hi using 1
    ext z
    rw [mul_pow, ← pow_mul, pow_two (Real.exp (-(z ^ 2))), ← Real.exp_add]
    congr 1 <;> ring
  have hA : MeasureTheory.MemLp A 2 MeasureTheory.volume := by
    simpa only [pow_zero, one_mul] using hm 0
  have hB : MeasureTheory.MemLp B 2 MeasureTheory.volume := by
    convert (hm 1).const_mul (-2) using 1 <;> ext z <;> simp [B, pow_one] <;> ring
  have hC : MeasureTheory.MemLp C 2 MeasureTheory.volume := by
    convert ((hm 2).const_mul 4).sub (hA.const_mul 2) using 1 <;> ext z <;> simp [C, A] <;> ring
  intro l hl n hn
  have hb : MeasureTheory.MemLp (iteratedDeriv n A) 2 MeasureTheory.volume := by
    interval_cases n
    · simpa only [iteratedDeriv_zero] using hA
    · simpa only [iteratedDeriv_one, d1] using hB
    · simpa only [show (2 : ℕ) = 1 + 1 by rfl, iteratedDeriv_succ, iteratedDeriv_zero, iteratedDeriv_one, d1, d2] using hC
  have hc : ContDiff ℝ n A := by dsimp [A]; fun_prop
  have hd : iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2))) =
      (fun x : ℝ => (l⁻¹) ^ n * iteratedDeriv n A (x / l)) := by
    simpa only [A, div_eq_mul_inv, mul_comm] using (iteratedDeriv_comp_const_mul hc l⁻¹)
  have hi : MeasureTheory.Integrable (fun z : ℝ => (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2))) z) ^ 2) := by
    rw [hd]
    simp_rw [mul_pow]
    have ht := hb.integrable_sq.comp_mul_left' (inv_ne_zero hl.ne')
    have ht' : MeasureTheory.Integrable (fun x : ℝ => (iteratedDeriv n A (x / l)) ^ 2) := by
      simpa only [div_eq_mul_inv, mul_comm] using ht
    exact ht'.const_mul _
  have hmeas : MeasureTheory.AEStronglyMeasurable (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2)))) MeasureTheory.volume := by
    rw [hd]
    apply Continuous.aestronglyMeasurable
    have hcontA : Continuous (iteratedDeriv n A) := ContDiff.continuous_iteratedDeriv' n hc
    exact continuous_const.mul (hcontA.comp (by fun_prop))
  refine ⟨(MeasureTheory.memLp_two_iff_integrable_sq hmeas).2 hi, hi, ?_⟩
  rw [hd]
  simp_rw [mul_pow]
  rw [MeasureTheory.integral_const_mul]
  rw [MeasureTheory.Measure.integral_comp_div (fun z : ℝ => (iteratedDeriv n A z) ^ 2) l]
  simp only [abs_of_pos hl, smul_eq_mul, inv_pow, div_eq_mul_inv, A]
  ring
end BRKWorkspace
