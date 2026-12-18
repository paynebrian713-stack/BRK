import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.Ring

open MeasureTheory

namespace NS01

/-- Integrating the full dissipation rate gives exactly the fall in its integrating factor. -/
theorem dissipation_integral (a : ℝ → ℝ) (ha : Continuous a) (l d e : ℝ) :
    (∫ t in d..e, a t * Real.exp (-(∫ r in l..t, a r))) =
      Real.exp (-(∫ r in l..d, a r)) - Real.exp (-(∫ r in l..e, a r)) := by
  let A : ℝ → ℝ := fun t => ∫ r in l..t, a r
  have hA (t : ℝ) : HasDerivAt A (a t) t :=
    intervalIntegral.integral_hasDerivAt_right (ha.intervalIntegrable l t)
      ha.stronglyMeasurable.stronglyMeasurableAtFilter ha.continuousAt
  have hc : Continuous A := continuous_iff_continuousAt.mpr fun t => (hA t).continuousAt
  have hd (t : ℝ) :
      HasDerivAt (fun x => -Real.exp (-A x)) (a t * Real.exp (-A t)) t := by
    convert (hA t).neg.exp.neg using 1
    simp only [Pi.neg_apply]
    ring
  have hi := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a := d) (b := e) (fun t _ => hd t) ((ha.mul hc.neg.rexp).intervalIntegrable d e)
  calc
    _ = -Real.exp (-A e) - -Real.exp (-A d) := hi
    _ = _ := by dsimp [A]; ring

/-- An integrable marked share may select arbitrarily many disjoint time intervals. -/
theorem marked_dissipation_le (a g : ℝ → ℝ) (ha : Continuous a) (l d e : ℝ)
    (hde : d ≤ e) (hg : IntervalIntegrable
      (fun t => g t * Real.exp (-(∫ r in l..t, a r))) volume d e)
    (hga : ∀ t ∈ Set.Icc d e, g t ≤ a t) :
    (∫ t in d..e, g t * Real.exp (-(∫ r in l..t, a r))) ≤ Real.exp (-(∫ r in l..d, a r)) := by
  have hc : Continuous (fun t : ℝ => ∫ r in l..t, a r) :=
    continuous_iff_continuousAt.mpr fun t =>
      (intervalIntegral.integral_hasDerivAt_right (ha.intervalIntegrable l t)
        ha.stronglyMeasurable.stronglyMeasurableAtFilter ha.continuousAt).continuousAt
  calc
    _ ≤ ∫ t in d..e, a t * Real.exp (-(∫ r in l..t, a r)) :=
      intervalIntegral.integral_mono_on hde hg ((ha.mul hc.neg.rexp).intervalIntegrable d e)
        (fun t ht => mul_le_mul_of_nonneg_right (hga t ht) (Real.exp_pos _).le)
    _ = _ := dissipation_integral a ha l d e
    _ ≤ _ := sub_le_self _ (Real.exp_pos _).le

end NS01
