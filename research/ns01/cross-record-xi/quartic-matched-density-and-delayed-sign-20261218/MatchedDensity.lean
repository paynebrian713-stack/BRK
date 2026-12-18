import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace NS01

noncomputable def excessEntropy (x : ℝ) : ℝ := (x ^ 2 - 1) / 2 - Real.log x

theorem excessEntropy_deriv {x : ℝ} (hx : 0 < x) :
    HasDerivAt excessEntropy (x - x⁻¹) x := by
  convert (((((hasDerivAt_id x).pow 2).sub_const 1).div_const 2).sub
    (Real.hasDerivAt_log hx.ne')) using 1
  · rfl
  · simp

/-- In units of the cutoff, the reaction matches the source and the original
    quadratic excess is controlled from both sides. -/
theorem excessEntropy_bounds {x : ℝ} (hx : 1 ≤ x) :
    x * (x - x⁻¹) = x ^ 2 - 1 ∧
    (x - 1) ^ 2 / 2 ≤ excessEntropy x ∧ excessEntropy x ≤ (x - 1) ^ 2 := by
  have hx0 : 0 < x := lt_of_lt_of_le zero_lt_one hx
  refine ⟨by simp [mul_sub, pow_two, hx0.ne'], ?_, ?_⟩
  · unfold excessEntropy
    linarith [Real.log_le_sub_one_of_pos hx0, (by ring :
      (x - 1) ^ 2 / 2 + (x - 1) = (x ^ 2 - 1) / 2)]
  · let gap : ℝ → ℝ := fun z => (z - 1) ^ 2 - excessEntropy z
    have hd (z : ℝ) (hz : 1 ≤ z) :
        HasDerivAt gap (2 * (z - 1) - (z - z⁻¹)) z := by
      convert ((((hasDerivAt_id z).sub_const 1).pow 2).sub
        (excessEntropy_deriv (lt_of_lt_of_le zero_lt_one hz))) using 1
      · rfl
      · simp
    have hm : MonotoneOn gap (Set.Ici 1) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici _)
      · exact fun z hz => (hd z hz).continuousAt.continuousWithinAt
      · exact fun z hz => (hd z (interior_subset hz)).differentiableAt.differentiableWithinAt
      · intro z hz
        have hz1 : 1 ≤ z := interior_subset hz
        have hz0 : 0 < z := lt_of_lt_of_le zero_lt_one hz1
        rw [(hd z hz1).deriv]
        calc
          0 ≤ (z - 1) ^ 2 / z := div_nonneg (sq_nonneg _) hz0.le
          _ = _ := by field_simp; ring
    have h := hm (Set.mem_Ici.mpr (le_refl 1)) (Set.mem_Ici.mpr hx) hx
    have h1 : gap 1 = 0 := by norm_num [gap, excessEntropy]
    rw [h1] at h
    exact sub_nonneg.mp h

/-- The change from the physical radial weights to their geometric mean leaves
    a nonnegative radial coefficient multiplying the signed axial correlation. -/
theorem radial_weight_split (r s : ℝ) :
    r ^ 2 + s ^ 2 = 2 * r * s + (r - s) ^ 2 := by ring

end NS01
