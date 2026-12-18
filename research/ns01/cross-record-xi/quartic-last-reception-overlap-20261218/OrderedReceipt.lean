import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.Ring

open MeasureTheory

namespace NS01

/-- The continuous-density version of the ordered pair formula on a block.
    The integral starting at l includes receipts earlier than u. -/
theorem ordered_receipt_square (f : ℝ → ℝ) (hf : Continuous f) (l u e : ℝ) :
    2 * (∫ w in u..e, f w * (∫ x in l..w, f x)) =
      (∫ x in l..e, f x) ^ 2 - (∫ x in l..u, f x) ^ 2 := by
  let G : ℝ → ℝ := fun w => ∫ x in l..w, f x
  have hG (x : ℝ) : HasDerivAt G (f x) x :=
    intervalIntegral.integral_hasDerivAt_right (hf.intervalIntegrable l x)
      hf.stronglyMeasurable.stronglyMeasurableAtFilter hf.continuousAt
  have hc : Continuous G := continuous_iff_continuousAt.mpr fun x => (hG x).continuousAt
  have hs (x : ℝ) : HasDerivAt (fun w => G w * G w) (2 * (f x * G x)) x := by
    convert (hG x).mul (hG x) using 1
    ring
  have hi := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a := u) (b := e) (fun x _ => hs x)
    ((continuous_const.mul (hf.mul hc)).intervalIntegrable u e)
  rw [intervalIntegral.integral_const_mul] at hi
  simpa only [G, pow_two] using hi

end NS01
