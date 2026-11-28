import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

noncomputable section
namespace BRKMovingBand

-- An actual scalar Young inequality; Fourier and PDE bridges are not defined here.
theorem young_payment (B X Y d : ℝ) (hd : 0 < d) :
    B*X*Y ≤ d*Y^2 + B^2*X^2/(4*d) := by
  apply (sub_le_iff_le_add').mp
  apply (le_div_iff₀ (by linarith : 0 < 4*d)).2
  nlinarith [sq_nonneg (2*d*Y-B*X)]

theorem moving_split (M L H B K X Y d : ℝ)
    (hsplit : M = L+H) (hL : L ≤ K*B*X^2) (hH : H ≤ d*Y^2) :
    M ≤ d*Y^2+(K*B)*X^2 := by linarith

theorem absorption_composition (T a M dJ dO B X Y : ℝ)
    (hdJ : 0 < dJ)
    (hfirst : T ≤ dJ*a^2+6*M/dJ)
    (hM : M ≤ dO*Y^2+B^2*X^2/(4*dO)) :
    T ≤ dJ*a^2+(6*dO/dJ)*Y^2+(3/(2*dJ*dO))*B^2*X^2 := by
  have h := mul_le_mul_of_nonneg_left hM
    (show 0 ≤ (6 : ℝ)/dJ from (div_pos (by norm_num) hdJ).le)
  have hid : (6/dJ)*(dO*Y^2+B^2*X^2/(4*dO)) =
      (6*dO/dJ)*Y^2+(3/(2*dJ*dO))*B^2*X^2 := by
    simp only [div_eq_mul_inv, mul_inv_rev]
    ring
  rw [hid] at h
  have hfirst' : T ≤ dJ*a^2+(6/dJ)*M := by simpa [div_eq_mul_inv, mul_comm, mul_left_comm, mul_assoc] using hfirst
  linarith

-- Exact rates for the explicit measurable envelope countermodel, not an NS solution.
theorem countermodel_residual (d N : ℝ) :
    3*d*N^2-d*((7/3 : ℝ)*N^2) = (2/3 : ℝ)*d*N^2 := by ring

theorem positive_residual (d N : ℝ) (hd : 0 < d) (hN : 0 < N) :
    0 < (2/3 : ℝ)*d*N := by
  exact mul_pos (mul_pos (by norm_num) hd) hN

#print axioms young_payment
#print axioms moving_split
#print axioms absorption_composition
#print axioms countermodel_residual
#print axioms positive_residual
end BRKMovingBand
