import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  let D : ℝ → ℝ := fun z => (1 / 2 : ℝ) * Real.exp (1 / 4 - z ^ 2) * (12 + 48 * (1 / 4 + z ^ 2) + 16 * (1 / 4 + z ^ 2) ^ 2)
  let V : ℝ → ℝ := fun z => Real.exp (1 / 4 - z ^ 2) * (2 + 4 * (1 / 4 + z ^ 2))
  let Q : ℝ → ℝ := fun z => (-2 * z * Real.exp (-(z ^ 2))) * V z
  let Z : ℝ → ℝ := fun z => z ^ 2 * ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2)))
  let E (b : ℝ) (n : ℕ) : ℝ → ℝ := fun z => z ^ n * Real.exp (-b * z ^ 2)
  have hm (b : ℝ) (hb : 0 < b) (n : ℕ) : MeasureTheory.MemLp (E b n) 2 MeasureTheory.volume := by
    apply (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp [E]; fun_prop)).2
    have h := integrable_rpow_mul_exp_neg_mul_sq (b := 2*b) (by positivity)
      (s := ((n*2 : ℕ) : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg _))
    have hi : MeasureTheory.Integrable (fun z : ℝ => z ^ (n*2) * Real.exp (-(2*b)*z^2)) := by
      simpa only [Real.rpow_natCast] using h
    convert hi using 1
    ext z
    dsimp [E]
    rw [mul_pow, ← pow_mul, pow_two (Real.exp (-b*z^2)), ← Real.exp_add]
    congr 1 <;> ring
  have hD (z : ℝ) : D z = Real.exp (1/4) * ((25/2:ℝ)* E 1 0 z + 28 * E 1 2 z + 8 * E 1 4 z) := by
    dsimp [D, E]
    rw [sub_eq_add_neg, Real.exp_add]
    simp only [pow_zero, one_mul, neg_one_mul]
    ring
  have hV (z : ℝ) : V z = Real.exp (1/4) * (3 * E 1 0 z + 4 * E 1 2 z) := by
    dsimp [V, E]
    rw [sub_eq_add_neg, Real.exp_add]
    simp only [pow_zero, one_mul, neg_one_mul]
    ring
  have hQ (z : ℝ) : Q z = Real.exp (1/4) * (-6 * E 2 1 z - 8 * E 2 3 z) := by
    dsimp [Q, V, E]
    rw [sub_eq_add_neg, Real.exp_add]
    have hx : Real.exp (-2*z^2) = Real.exp (-(z^2))^2 := by
      rw [show -2*z^2 = -(z^2) + -(z^2) by ring, Real.exp_add]
      ring
    rw [hx]
    simp only [pow_one]
    ring
  have hZ (z : ℝ) : Z z = 2 * E 1 2 z - 4 * E 1 4 z := by
    dsimp [Z, E]
    simp only [neg_one_mul]
    ring
  have mD : MeasureTheory.MemLp D 2 MeasureTheory.volume := by
    convert ((((hm 1 (by norm_num) 0).const_mul (25/2:ℝ)).add
      ((hm 1 (by norm_num) 2).const_mul 28)).add
      ((hm 1 (by norm_num) 4).const_mul 8)).const_mul (Real.exp (1/4)) using 1
    ext z
    simpa only [Pi.add_apply] using hD z
  have mV : MeasureTheory.MemLp V 2 MeasureTheory.volume := by
    convert (((hm 1 (by norm_num) 0).const_mul 3).add
      ((hm 1 (by norm_num) 2).const_mul 4)).const_mul (Real.exp (1/4)) using 1
    ext z
    simpa only [Pi.add_apply] using hV z
  have mQ : MeasureTheory.MemLp Q 2 MeasureTheory.volume := by
    convert (((hm 2 (by norm_num) 1).const_mul (-6)).sub
      ((hm 2 (by norm_num) 3).const_mul 8)).const_mul (Real.exp (1/4)) using 1
    ext z
    simpa only [Pi.sub_apply] using hQ z
  have mZ : MeasureTheory.MemLp Z 2 MeasureTheory.volume := by
    convert ((hm 1 (by norm_num) 2).const_mul 2).sub ((hm 1 (by norm_num) 4).const_mul 4) using 1
    ext z
    simpa only [Pi.sub_apply] using hZ z
  change MeasureTheory.MemLp D 2 MeasureTheory.volume ∧ MeasureTheory.MemLp V 2 MeasureTheory.volume ∧ MeasureTheory.MemLp Q 2 MeasureTheory.volume ∧ MeasureTheory.MemLp Z 2 MeasureTheory.volume ∧ _
  refine ⟨mD, mV, mQ, mZ, ?_⟩
  have hp : ∀ a b c : ℝ, (a+b+c)^2 ≤ 3*(a^2+b^2+c^2) := by
    intro a b c
    nlinarith [sq_nonneg (a-b), sq_nonneg (b-c), sq_nonneg (a-c)]
  have hi0 := (hm 1 (by norm_num) 0).integrable_sq
  have hi2 := (hm 1 (by norm_num) 2).integrable_sq
  have hi4 := (hm 1 (by norm_num) 4).integrable_sq
  have hir : MeasureTheory.Integrable (fun z : ℝ => 3 * Real.exp (1/4)^2 * ((25/2:ℝ)^2 * (E 1 0 z)^2 + 28^2 * (E 1 2 z)^2 + 8^2 * (E 1 4 z)^2)) :=
    (((hi0.const_mul ((25/2:ℝ)^2)).add (hi2.const_mul (28^2:ℝ))).add (hi4.const_mul (8^2:ℝ))).const_mul _
  calc
    _ ≤ ∫ z : ℝ, 3 * Real.exp (1/4)^2 * ((25/2:ℝ)^2 * (E 1 0 z)^2 + 28^2 * (E 1 2 z)^2 + 8^2 * (E 1 4 z)^2) := by
      apply MeasureTheory.integral_mono mD.integrable_sq hir
      intro z
      dsimp only
      rw [hD, mul_pow]
      have hh := mul_le_mul_of_nonneg_left (hp ((25/2:ℝ)*E 1 0 z) (28*E 1 2 z) (8*E 1 4 z)) (sq_nonneg (Real.exp (1/4)))
      nlinarith
    _ = _ := by
      rw [MeasureTheory.integral_const_mul]
      have hi02 : MeasureTheory.Integrable (fun z : ℝ => (25/2:ℝ)^2 * (E 1 0 z)^2 + 28^2 * (E 1 2 z)^2) := (hi0.const_mul ((25/2:ℝ)^2)).add (hi2.const_mul (28^2:ℝ))
      rw [MeasureTheory.integral_add hi02 (hi4.const_mul (8^2:ℝ))]
      rw [MeasureTheory.integral_add (hi0.const_mul ((25/2:ℝ)^2)) (hi2.const_mul (28^2:ℝ))]
      simp only [MeasureTheory.integral_const_mul, E, pow_zero, one_mul, neg_one_mul]
end BRKWorkspace
