import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Linarith

noncomputable section
namespace BRKJointLocation

-- The exact polynomial occurring in the analytic Gaussian overlap formula.
theorem overlap_polynomial_identity (L : ℝ) :
    4*L^4-4*L^2+11 = (2*L^2-1)^2+10 := by ring

theorem overlap_polynomial_positive (L : ℝ) :
    0 < 4*L^4-4*L^2+11 := by
  rw [overlap_polynomial_identity]
  nlinarith [sq_nonneg (2*L^2-1)]

-- This applies to exact recovery only; it does not forbid upper bounds.
theorem no_exact_recovery {X A V : Type*} (projection : X → A)
    (response : X → V) (x y : X) (hprojection : projection x = projection y)
    (hresponse : response x ≠ response y) :
    ¬ ∃ recover : A → V, ∀ q, recover (projection q) = response q := by
  rintro ⟨recover, hrecover⟩
  apply hresponse
  calc
    response x = recover (projection x) := (hrecover x).symm
    _ = recover (projection y) := congrArg recover hprojection
    _ = response y := hrecover y

theorem signed_zero_precludes_positive_lower_bound (T Q c : ℝ)
    (hT : T = 0) (hQ : 0 < Q) (hc : 0 < c) : ¬ c*Q ≤ |T| := by
  subst T
  simp only [abs_zero]
  exact not_le.mpr (mul_pos hc hQ)

#print axioms overlap_polynomial_identity
#print axioms overlap_polynomial_positive
#print axioms no_exact_recovery
#print axioms signed_zero_precludes_positive_lower_bound
end BRKJointLocation
