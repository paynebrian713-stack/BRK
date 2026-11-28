import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

noncomputable section
open MeasureTheory
namespace BRKNSBudget

-- a,b represent the square roots of H_R,Z_R after an external analytic bridge.
theorem slice_budget (B a b D : ℝ)
    (hB : B ≤ 2*a*b) (hD : a^2+b^2 ≤ D) : B ≤ D := by
  nlinarith [sq_nonneg (a-b)]

-- No NS solution, Sobolev embedding, or cylindrical gradient is defined here.
theorem independent_time_budget {X : Type*} [MeasurableSpace X]
    (mu : Measure X) (B D : X → ℝ) (nu E : ℝ) (hnu : 0 < nu)
    (hB : Integrable B mu) (hD : Integrable D mu)
    (hBD : ∀ᵐ t ∂mu, B t ≤ D t)
    (henergy : nu*(∫ t, D t ∂mu) ≤ E) :
    (∫ t, B t ∂mu) ≤ E/nu := by
  apply (le_div_iff₀ hnu).2
  have h := mul_le_mul_of_nonneg_left (integral_mono_ae hB hD hBD) hnu.le
  linarith

theorem fixed_frequency_density (s r K : ℝ) (hs : 0 < s)
    (hr : 0 < r) (hK : s ≤ K) :
    s^2 * min 1 (1/(s*r)) ≤ K/r := by
  have h1 := mul_le_mul_of_nonneg_left (min_le_right (1 : ℝ) (1/(s*r))) (sq_nonneg s)
  have hid : s^2*(1/(s*r)) = s/r := by
    field_simp
  rw [hid] at h1
  exact h1.trans (div_le_div_of_nonneg_right hK hr.le)

#print axioms slice_budget
#print axioms independent_time_budget
#print axioms fixed_frequency_density
end BRKNSBudget
