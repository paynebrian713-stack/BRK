import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
set_option maxHeartbeats 1000000
set_option maxRecDepth 256
namespace BRKRemote
theorem candidate (x0 x1 x2 x3 x4 : ℝ) (h0 : (x3 = (((x0 ^ 2) + (x1 ^ 2)) - (((2 : ℝ) / 1) * x2)))) (h1 : (x3 ≤ x4)) : ((((2 : ℝ) / 1) * (x0 * x1)) ≤ ((((2 : ℝ) / 1) * x2) + x4)) := by
  nlinarith [sq_nonneg (x0 - x1)]
#print axioms candidate
end BRKRemote
