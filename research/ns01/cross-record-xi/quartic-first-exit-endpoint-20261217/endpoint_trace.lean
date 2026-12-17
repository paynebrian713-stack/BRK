import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace BRKEndpointTrace

theorem increment_bound : ∀ (u g : ℝ → ℝ) (a b : ℝ), a ≤ b → Continuous g → (∀ x : ℝ, HasDerivAt u (g x) x) → (u b - u a) ^ 2 ≤ (b - a) * intervalIntegral (fun x => (g x) ^ 2) a b MeasureTheory.volume := by
  intro u g a b hab hg hder
  rcases hab.eq_or_lt with heq | hlt
  · subst b
    simp
  let L : ℝ := b - a
  let d : ℝ := u b - u a
  have hL : 0 < L := sub_pos.mpr hlt
  have hi : intervalIntegral g a b MeasureTheory.volume = d :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun x _ => hder x) (hg.intervalIntegrable a b)
  have c1 : Continuous (fun x : ℝ => L ^ 2 * (g x) ^ 2) :=
    continuous_const.mul (hg.pow 2)
  have c2 : Continuous (fun x : ℝ => (2 * L * d) * g x) :=
    continuous_const.mul hg
  have hn : 0 ≤ intervalIntegral
      (fun x : ℝ => L ^ 2 * (g x) ^ 2 - (2 * L * d) * g x + d ^ 2)
      a b MeasureTheory.volume :=
    intervalIntegral.integral_nonneg_of_forall hlt.le
      (fun x => by nlinarith only [sq_nonneg (L * g x - d)])
  have c12 : Continuous (fun x : ℝ => L ^ 2 * (g x) ^ 2 - (2 * L * d) * g x) := c1.sub c2
  have c3 : Continuous (fun _ : ℝ => d ^ 2) := continuous_const
  rw [intervalIntegral.integral_add (c12.intervalIntegrable a b) (c3.intervalIntegrable a b),
    intervalIntegral.integral_sub (c1.intervalIntegrable a b) (c2.intervalIntegrable a b),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const, smul_eq_mul, hi] at hn
  change 0 ≤ L ^ 2 * intervalIntegral (fun x => (g x) ^ 2) a b MeasureTheory.volume -
      2 * L * d * d + L * d ^ 2 at hn
  change d ^ 2 ≤ L * intervalIntegral (fun x => (g x) ^ 2) a b MeasureTheory.volume
  by_contra! hc
  have hbad := mul_neg_of_pos_of_neg hL (sub_neg.mpr hc)
  nlinarith only [hn, hbad]

end BRKEndpointTrace
