import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

noncomputable section
namespace BRKRadialEnvelope

-- Conditional arithmetic only: the Bessel integral estimates are proved in the
-- accompanying analytic document, not assumed to be formalized by this file.
theorem near_region (x A B : ℝ) (hx : 0 ≤ x) (hx1 : x ≤ 1)
    (hA : A ≤ (2/3 : ℝ)*x^2) (hB : B ≤ 11) : A+B ≤ 24 := by
  nlinarith [mul_nonneg hx (sub_nonneg.mpr hx1)]

theorem far_region (x A B : ℝ) (hx : 0 < x)
    (hA : A ≤ (21/2 : ℝ)/x) (hB : B ≤ (45/4 : ℝ)/x) :
    A+B ≤ 24/x := by
  have h := one_div_pos.mpr hx
  simp only [div_eq_mul_inv] at *
  nlinarith

theorem combine_regions (x F : ℝ) (hx : 0 < x)
    (hnear : x ≤ 1 → F ≤ 24) (hfar : 1 ≤ x → F ≤ 24/x) :
    F ≤ 24 * min 1 (1/x) := by
  by_cases h : x ≤ 1
  · have hi : (1 : ℝ) ≤ 1/x := (le_div_iff₀ hx).2 (by simpa using h)
    rw [min_eq_left hi, mul_one]
    exact hnear h
  · have hx1 : 1 ≤ x := le_of_lt (lt_of_not_ge h)
    have hi : 1/x ≤ (1 : ℝ) := (div_le_iff₀ hx).2 (by simpa using hx1)
    rw [min_eq_right hi]
    simpa [div_eq_mul_inv] using hfar hx1

theorem evaluation_bound (v N H k x : ℝ) (hH : 0 ≤ H)
    (hcs : v^2 ≤ N*H) (hN : N ≤ k^2*(24*min 1 (1/x))) :
    v^2 ≤ 24*k^2*min 1 (1/x)*H := by
  have h := mul_le_mul_of_nonneg_right hN hH
  nlinarith

#print axioms near_region
#print axioms far_region
#print axioms combine_regions
#print axioms evaluation_bound
end BRKRadialEnvelope
