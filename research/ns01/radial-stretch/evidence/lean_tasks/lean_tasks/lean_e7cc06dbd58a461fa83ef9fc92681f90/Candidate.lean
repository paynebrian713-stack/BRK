import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
set_option maxHeartbeats 1000000
set_option maxRecDepth 256
namespace BRKRemote
theorem candidate (x0 x1 x2 x3 x4 x5 x6 x7 : ℝ) (h0 : ((x4 - x5) ≤ x0)) (h1 : ((x4 - x6) ≤ x1)) (h2 : (x3 = ((x0 + x1) - (((2 : ℝ) / 1) * x2)))) (h3 : (x3 ≤ x7)) (h4 : (((x5 + x6) + x7) ≤ x4)) : (x4 ≤ (((2 : ℝ) / 1) * x2)) := by
  linarith
#print axioms candidate
end BRKRemote
