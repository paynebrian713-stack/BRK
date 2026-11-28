import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option maxHeartbeats 1000000
noncomputable section
open MeasureTheory
namespace BRKRemote

def radialIntegral (a d : ℝ) : ℝ :=
  ∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2

def primitive (d r : ℝ) : ℝ :=
  (Real.log (r^2+d^2)+d^2/(r^2+d^2))/2

def remainder (x : ℝ) : ℝ :=
  (Real.log (1+x)+x/(1+x))/2

theorem denominator_pos {d : ℝ} (hd : 0 < d) (r : ℝ) : 0 < r^2+d^2 :=
  add_pos_of_nonneg_of_pos (sq_nonneg r) (sq_pos_of_pos hd)

theorem primitive_derivative {d : ℝ} (hd : 0 < d) (r : ℝ) :
    HasDerivAt (primitive d) (r^3/(r^2+d^2)^2) r := by
  have hp := denominator_pos hd r
  have hq : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
    convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;>
      simp [pow_two, id_eq, two_mul]
  have h := ((hq.log hp.ne').add ((hasDerivAt_const r (d^2)).div hq hp.ne')).div_const 2
  unfold primitive
  convert h using 1
  field_simp
  ring

theorem integrand_continuous {d : ℝ} (hd : 0 < d) :
    Continuous (fun r : ℝ => r^3/(r^2+d^2)^2) :=
  (continuous_id.pow 3).div (((continuous_id.pow 2).add continuous_const).pow 2)
    (fun r => pow_ne_zero 2 (denominator_pos hd r).ne')

theorem integral_endpoints (a d : ℝ) (hd : 0 < d) :
    radialIntegral a d = primitive d a-primitive d 0 := by
  exact intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun r _ => primitive_derivative hd r) ((integrand_continuous hd).intervalIntegrable 0 a)

theorem integral_formula (a d : ℝ) (ha : 0 < a) (hd : 0 < d) :
    radialIntegral a d = Real.log a-Real.log d-1/2+remainder (d^2/a^2) := by
  have ha2 : a^2 ≠ 0 := pow_ne_zero 2 ha.ne'
  have hd2 : d^2 ≠ 0 := pow_ne_zero 2 hd.ne'
  have hx : 0 ≤ d^2/a^2 := div_nonneg (sq_nonneg d) (sq_nonneg a)
  have hx1 : 0 < 1+d^2/a^2 := by linarith
  have hfactor : a^2+d^2 = a^2*(1+d^2/a^2) := by field_simp
  have hlog : Real.log (a^2+d^2) = 2*Real.log a+Real.log (1+d^2/a^2) := by
    rw [hfactor, Real.log_mul ha2 hx1.ne', Real.log_pow]
    norm_num
  have hfrac : d^2/(a^2+d^2) = (d^2/a^2)/(1+d^2/a^2) := by
    field_simp
  have hzero : primitive d 0 = (2*Real.log d+1)/2 := by
    simp [primitive,hd2,Real.log_pow]
  rw [integral_endpoints a d hd,hzero]
  simp only [primitive]
  rw [hlog,hfrac]
  unfold remainder
  ring

theorem remainder_bounds {x : ℝ} (hx : 0 ≤ x) :
    0 ≤ remainder x ∧ remainder x ≤ x := by
  have hp : 0 < 1+x := by linarith
  have hl0 : 0 ≤ Real.log (1+x) := Real.log_nonneg (by linarith)
  have hl1 : Real.log (1+x) ≤ x := by
    have h := Real.log_le_sub_one_of_pos hp
    linarith
  have hf0 : 0 ≤ x/(1+x) := div_nonneg hx hp.le
  have hf1 : x/(1+x) ≤ x := (div_le_iff₀ hp).2 (by nlinarith [sq_nonneg x])
  unfold remainder
  constructor <;> linarith

theorem remainder_nonneg (a d : ℝ) (ha : 0 < a) (hd : 0 < d) :
    0 ≤ radialIntegral a d+Real.log d-Real.log a+1/2 := by
  have h := (remainder_bounds (div_nonneg (sq_nonneg d) (sq_nonneg a))).1
  rw [integral_formula a d ha hd]
  linarith

theorem remainder_le (a d : ℝ) (ha : 0 < a) (hd : 0 < d) :
    radialIntegral a d+Real.log d-Real.log a+1/2 ≤ d^2/a^2 := by
  have h := (remainder_bounds (div_nonneg (sq_nonneg d) (sq_nonneg a))).2
  rw [integral_formula a d ha hd]
  linarith

theorem candidate (a d : ℝ) (ha : 0 < a) (hd : 0 < d) :
    ((∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2) =
      Real.log a-Real.log d-1/2+(Real.log (1+d^2/a^2)+(d^2/a^2)/(1+d^2/a^2))/2) ∧
    (0 ≤ (∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2)+Real.log d-Real.log a+1/2) ∧
    ((∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2)+Real.log d-Real.log a+1/2 ≤ d^2/a^2) := by
  exact ⟨integral_formula a d ha hd, remainder_nonneg a d ha hd, remainder_le a d ha hd⟩

#print axioms primitive_derivative
#print axioms integral_endpoints
#print axioms integral_formula
#print axioms remainder_nonneg
#print axioms remainder_le
#print axioms candidate
end BRKRemote
