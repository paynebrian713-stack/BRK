import Mathlib.Algebra.Order.Chebyshev
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.TangentCone.Real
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

-- The registered task prepends the exact previously checked radial proof.
noncomputable section
open MeasureTheory Set
namespace BRKCutoff

def a : ℝ := 1/4
def b : ℝ := 1/2
structure Hyp (chi : ℝ → ℝ) (C0 C1 : ℝ) : Prop where
  smooth : ContDiff ℝ 1 chi
  inner : ∀ r ∈ Icc 0 a, chi r = 1
  outer : ∀ r, b ≤ r → chi r = 0
  C0_nonneg : 0 ≤ C0
  C1_nonneg : 0 ≤ C1
  bound : ∀ r, 0 ≤ r → |chi r| ≤ C0
  deriv_bound : ∀ r, 0 ≤ r → |deriv chi r| ≤ C1

def f (chi : ℝ → ℝ) (d r : ℝ) : ℝ := chi r/(r^2+d^2)
def g (chi : ℝ → ℝ) (d r : ℝ) : ℝ := -(chi r*Real.log (r^2+d^2))/2
def e (chi : ℝ → ℝ) (d r : ℝ) : ℝ := deriv (g chi d) r+r*f chi d r
def I1 (chi : ℝ → ℝ) (d : ℝ) : ℝ := -(∫ r in (0:ℝ)..b, r^2*f chi d r*deriv (g chi d) r)
def I2 (chi : ℝ → ℝ) (d : ℝ) : ℝ := ∫ r in (0:ℝ)..b, r*(deriv (g chi d) r)^2
def I3 (chi : ℝ → ℝ) (d : ℝ) : ℝ := ∫ r in (0:ℝ)..b, r^3*(f chi d r)^2
def X (chi : ℝ → ℝ) (d : ℝ) : ℝ := ∫ r in a..b, r^2*f chi d r*e chi d r
def Y (chi : ℝ → ℝ) (d : ℝ) : ℝ := ∫ r in a..b, r*(e chi d r)^2
def Z (chi : ℝ → ℝ) (d : ℝ) : ℝ := ∫ r in a..b, r^3*(f chi d r)^2
def L (d : ℝ) : ℝ := -Real.log d+Real.log a-1/2

variable {chi : ℝ → ℝ} {C0 C1 d : ℝ}

theorem g_deriv (h : Hyp chi C0 C1) (hd : 0 < d) (r : ℝ) :
    deriv (g chi d) r = -(deriv chi r*Real.log (r^2+d^2))/2-r*f chi d r := by
  have hp := BRKRemote.denominator_pos hd r
  have hq : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
    convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;>
      simp [pow_two,id_eq,two_mul]
  have hh := (((h.smooth.differentiable_one r).hasDerivAt.mul (hq.log hp.ne')).neg).div_const 2
  have hh' : HasDerivAt (g chi d)
      (-(deriv chi r*Real.log (r^2+d^2))/2-r*f chi d r) r := by
    convert hh using 1
    · funext x
      dsimp [g]
    · dsimp [f]
      field_simp
      ring
  exact hh'.deriv

theorem defect_eq (h : Hyp chi C0 C1) (hd : 0 < d) (r : ℝ) :
    e chi d r = -(deriv chi r*Real.log (r^2+d^2))/2 := by
  rw [e,g_deriv h hd]; ring

theorem deriv_const_closed {q : ℝ → ℝ} {lo hi c r : ℝ} (hlt : lo < hi)
    (hc : ∀ x ∈ Icc lo hi, q x = c) (hr : r ∈ Icc lo hi) : deriv q r = 0 := by
  have hh := (hasDerivWithinAt_const r (Icc lo hi) c).congr_of_mem hc hr
  exact hh.deriv_eq_zero (uniqueDiffOn_Icc hlt r hr)

theorem defect_inner (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : r ∈ Icc 0 a) :
    e chi d r = 0 := by
  rw [defect_eq h hd,deriv_const_closed (by norm_num [a]) h.inner hr]
  ring

theorem defect_outer (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : b ≤ r) :
    e chi d r = 0 := by
  have hz : deriv chi r = 0 := deriv_const_closed (lo:=b) (hi:=r+1) (c:=0)
    (by linarith) (fun x hx => h.outer x hx.1) ⟨hr,by linarith⟩
  rw [defect_eq h hd,hz]; ring

theorem f_cont (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (f chi d) :=
  h.smooth.continuous.div ((continuous_id.pow 2).add continuous_const)
    (fun r => (BRKRemote.denominator_pos hd r).ne')

theorem log_cont (hd : 0 < d) : Continuous (fun r : ℝ => Real.log (r^2+d^2)) :=
  ((continuous_id.pow 2).add continuous_const).log
    (fun r => (BRKRemote.denominator_pos hd r).ne')

theorem e_cont (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (e chi d) := by
  have he : e chi d = fun r => -(deriv chi r*Real.log (r^2+d^2))/2 :=
    funext (defect_eq h hd)
  rw [he]
  exact ((h.smooth.continuous_deriv_one.mul (log_cont hd)).neg).div_const 2

theorem dg_cont (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (deriv (g chi d)) := by
  have he : deriv (g chi d) = fun r => e chi d r-r*f chi d r := by
    funext r; dsimp [e]; ring
  rw [he]
  exact (e_cont h hd).sub (continuous_id.mul (f_cont h hd))

theorem log_bound (hd : 0 < d) (hdmax : d ≤ a) {r : ℝ} (hr : r ∈ Icc a b) :
    |Real.log (r^2+d^2)| ≤ 4 := by
  have hp := BRKRemote.denominator_pos hd r
  have hr0 : 0 ≤ r := by norm_num [a,b] at hr; linarith
  have qlo : (1/16:ℝ) ≤ r^2+d^2 := by
    norm_num [a,b] at hr
    nlinarith [sq_nonneg (r-1/4),sq_nonneg d]
  have qhi : r^2+d^2 ≤ (5/16:ℝ) := by
    have h1 := mul_nonneg (sub_nonneg.mpr hr.2) (show 0 ≤ b+r by norm_num [b]; linarith)
    have h2 := mul_nonneg (sub_nonneg.mpr hdmax) (show 0 ≤ a+d by norm_num [a]; linarith)
    norm_num [a,b] at h1 h2
    nlinarith
  have hlow := Real.log_le_log (by norm_num : (0:ℝ)<1/16) qlo
  have hhigh := Real.log_le_log hp (show r^2+d^2 ≤ 1 by linarith)
  have h16 : Real.log (1/16:ℝ) = -4*Real.log 2 := by
    rw [show (1/16:ℝ)=(2^4)⁻¹ by norm_num,Real.log_inv,Real.log_pow]
    norm_num
  have h2 := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)
  rw [h16] at hlow
  simp only [Real.log_one] at hhigh
  exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem e_bound (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a)
    {r : ℝ} (hr : r ∈ Icc a b) : |e chi d r| ≤ 2*C1 := by
  have hr0 : 0 ≤ r := by norm_num [a,b] at hr; linarith
  rw [defect_eq h hd,abs_div,abs_neg,abs_mul]
  norm_num
  have hh := mul_le_mul (h.deriv_bound r hr0) (log_bound hd hdmax hr)
    (abs_nonneg _) h.C1_nonneg
  linarith

theorem f_bound (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : 0 ≤ r) :
    r^2*|f chi d r| ≤ C0 := by
  have hp := BRKRemote.denominator_pos hd r
  rw [f,abs_div,abs_of_pos hp]
  calc
    r^2*(|chi r|/(r^2+d^2)) = (r^2*|chi r|)/(r^2+d^2) := by ring
    _ ≤ (r^2*C0)/(r^2+d^2) := div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_left (h.bound r hr) (sq_nonneg r)) hp.le
    _ ≤ C0 := (div_le_iff₀ hp).2 (by nlinarith [mul_nonneg h.C0_nonneg (sq_nonneg d)])

theorem x_point (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a)
    {r : ℝ} (hr : r ∈ Icc a b) : |r^2*f chi d r*e chi d r| ≤ 2*C0*C1 := by
  have hr0 : 0 ≤ r := by norm_num [a,b] at hr; linarith
  calc
    |r^2*f chi d r*e chi d r| = (r^2*|f chi d r|)*|e chi d r| := by
      rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg r)]
    _ ≤ C0*(2*C1) := mul_le_mul (f_bound h hd hr0) (e_bound h hd hdmax hr)
      (abs_nonneg _) h.C0_nonneg
    _ = 2*C0*C1 := by ring

theorem y_point (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a)
    {r : ℝ} (hr : r ∈ Icc a b) : 0 ≤ r*(e chi d r)^2 ∧ r*(e chi d r)^2 ≤ 4*C1^2*r := by
  have hr0 : 0 ≤ r := by norm_num [a,b] at hr; linarith
  have hsq := (sq_le_sq₀ (abs_nonneg (e chi d r)) (show 0 ≤ 2*C1 by linarith [h.C1_nonneg])).2
    (e_bound h hd hdmax hr)
  rw [sq_abs] at hsq
  constructor
  · positivity
  · have hh := mul_le_mul_of_nonneg_left hsq hr0
    nlinarith

theorem z_point (h : Hyp chi C0 C1) (hd : 0 < d)
    {r : ℝ} (hr : r ∈ Icc a b) : 0 ≤ r^3*(f chi d r)^2 ∧ r^3*(f chi d r)^2 ≤ 4*C0^2 := by
  have hrp : 0 < r := by norm_num [a,b] at hr; linarith
  have hsq := (sq_le_sq₀ (show 0 ≤ r^2*|f chi d r| by positivity) h.C0_nonneg).2 (f_bound h hd hrp.le)
  have he : r^3*(f chi d r)^2 = (r^2*|f chi d r|)^2/r := by
    rw [mul_pow,sq_abs]; field_simp
  constructor
  · positivity
  · rw [he]
    calc
      (r^2*|f chi d r|)^2/r ≤ C0^2/r := div_le_div_of_nonneg_right hsq hrp.le
      _ ≤ 4*C0^2 := (div_le_iff₀ hrp).2 (by
        have hh := mul_nonneg (sq_nonneg C0) (sub_nonneg.mpr hr.1)
        norm_num [a] at hh
        nlinarith)

theorem cx (h : Hyp chi C0 C1) (hd : 0 < d) :
    Continuous (fun r => r^2*f chi d r*e chi d r) :=
  ((continuous_id.pow 2).mul (f_cont h hd)).mul (e_cont h hd)
theorem cy (h : Hyp chi C0 C1) (hd : 0 < d) :
    Continuous (fun r => r*(e chi d r)^2) := continuous_id.mul ((e_cont h hd).pow 2)
theorem cz (h : Hyp chi C0 C1) (hd : 0 < d) :
    Continuous (fun r => r^3*(f chi d r)^2) := (continuous_id.pow 3).mul ((f_cont h hd).pow 2)

theorem drop_core {u : ℝ → ℝ} (hu : Continuous u) (hz : ∀ r ∈ Icc 0 a, u r=0) :
    (∫ r in (0:ℝ)..b, u r) = ∫ r in a..b, u r := by
  have hi : (∫ r in (0:ℝ)..a, u r)=0 := by
    calc
      (∫ r in (0:ℝ)..a, u r) = ∫ _ in (0:ℝ)..a, (0:ℝ) := by
        apply intervalIntegral.integral_congr
        intro r hr
        exact hz r (by simpa only [uIcc_of_le (by norm_num [a] : (0:ℝ)≤a)] using hr)
      _ = 0 := by simp
  rw [← intervalIntegral.integral_add_adjacent_intervals (hu.intervalIntegrable 0 a)
    (hu.intervalIntegrable a b),hi,zero_add]

theorem integral_r_ab : (∫ r in a..b, r) = (3/32:ℝ) := by
  have hd (x : ℝ) : HasDerivAt (fun r : ℝ => r^2/2) x x := by
    convert ((hasDerivAt_id x).mul (hasDerivAt_id x)).div_const 2 using 1 <;>
      simp [pow_two,id_eq]
  have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hd x)
    (continuous_id.intervalIntegrable a b)
  norm_num [a,b] at hh
  exact hh

theorem X_bound (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a) :
    |X chi d| ≤ (1/2)*C0*C1 := by
  have hh := intervalIntegral.norm_integral_le_of_norm_le_const (a:=a) (b:=b) (C:=2*C0*C1)
    (f:=fun r => r^2*f chi d r*e chi d r) (by
      intro r hr
      rw [uIoc_of_le (by norm_num [a,b] : a≤b)] at hr
      simpa only [Real.norm_eq_abs] using x_point h hd hdmax ⟨hr.1.le,hr.2⟩)
  norm_num [Real.norm_eq_abs,a,b] at hh
  unfold X
  dsimp [a,b]
  nlinarith

theorem Y_bound (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a) :
    0 ≤ Y chi d ∧ Y chi d ≤ (3/8)*C1^2 := by
  have hn := intervalIntegral.integral_nonneg (μ:=volume) (a:=a) (b:=b) (by norm_num [a,b])
    (fun r hr => (y_point h hd hdmax hr).1)
  have hm := intervalIntegral.integral_mono_on (μ:=volume) (a:=a) (b:=b)
    (f:=fun r => r*(e chi d r)^2) (g:=fun r => (4*C1^2)*r)
    (by norm_num [a,b]) ((cy h hd).intervalIntegrable a b)
    ((continuous_const.mul continuous_id).intervalIntegrable a b)
    (fun r hr => (y_point h hd hdmax hr).2)
  rw [intervalIntegral.integral_const_mul,integral_r_ab] at hm
  unfold Y
  constructor <;> nlinarith

theorem Z_bound (h : Hyp chi C0 C1) (hd : 0 < d) :
    0 ≤ Z chi d ∧ Z chi d ≤ C0^2 := by
  have hn := intervalIntegral.integral_nonneg (μ:=volume) (a:=a) (b:=b) (by norm_num [a,b])
    (fun r hr => (z_point h hd hr).1)
  have hm := intervalIntegral.integral_mono_on (μ:=volume) (a:=a) (b:=b)
    (f:=fun r => r^3*(f chi d r)^2) (g:=fun _ => (4*C0^2))
    (by norm_num [a,b]) ((cz h hd).intervalIntegrable a b)
    (continuous_const.intervalIntegrable a b) (fun r hr => (z_point h hd hr).2)
  norm_num [a,b] at hm
  unfold Z
  change 0 ≤ (∫ r in a..b, r^3*(f chi d r)^2) at hn
  dsimp [a,b] at hn ⊢
  constructor <;> nlinarith

theorem X_full (h : Hyp chi C0 C1) (hd : 0 < d) :
    (∫ r in (0:ℝ)..b, r^2*f chi d r*e chi d r) = X chi d := by
  apply drop_core (cx h hd)
  intro r hr
  rw [defect_inner h hd hr,mul_zero]

theorem Y_full (h : Hyp chi C0 C1) (hd : 0 < d) :
    (∫ r in (0:ℝ)..b, r*(e chi d r)^2) = Y chi d := by
  apply drop_core (cy h hd)
  intro r hr
  rw [defect_inner h hd hr]; ring

theorem I1_binding (h : Hyp chi C0 C1) (hd : 0 < d) :
    I1 chi d = I3 chi d-X chi d := by
  calc
    I1 chi d = ∫ r in (0:ℝ)..b, (r^3*(f chi d r)^2-r^2*f chi d r*e chi d r) := by
      unfold I1
      rw [← intervalIntegral.integral_neg]
      apply intervalIntegral.integral_congr
      intro r _
      dsimp [e]
      ring
    _ = I3 chi d-X chi d := by
      rw [intervalIntegral.integral_sub ((cz h hd).intervalIntegrable 0 b)
        ((cx h hd).intervalIntegrable 0 b),X_full h hd]
      rfl

theorem I2_binding (h : Hyp chi C0 C1) (hd : 0 < d) :
    I2 chi d = I3 chi d-2*X chi d+Y chi d := by
  calc
    I2 chi d = ∫ r in (0:ℝ)..b, ((r^3*(f chi d r)^2-2*(r^2*f chi d r*e chi d r))+r*(e chi d r)^2) := by
      unfold I2
      apply intervalIntegral.integral_congr
      intro r _
      dsimp [e]
      ring
    _ = I3 chi d-2*X chi d+Y chi d := by
      rw [intervalIntegral.integral_add (μ:=volume)
        (f:=fun r => r^3*(f chi d r)^2-2*(r^2*f chi d r*e chi d r))
        (g:=fun r => r*(e chi d r)^2)
        (((cz h hd).sub ((cx h hd).const_mul 2)).intervalIntegrable 0 b)
        ((cy h hd).intervalIntegrable 0 b),
        intervalIntegral.integral_sub (μ:=volume) ((cz h hd).intervalIntegrable 0 b)
        (((cx h hd).const_mul 2).intervalIntegrable 0 b),
        intervalIntegral.integral_const_mul,X_full h hd,Y_full h hd]
      rfl

theorem I3_binding (h : Hyp chi C0 C1) (hd : 0 < d) :
    I3 chi d = BRKRemote.radialIntegral a d+Z chi d := by
  unfold I3 Z
  rw [← intervalIntegral.integral_add_adjacent_intervals ((cz h hd).intervalIntegrable 0 a)
    ((cz h hd).intervalIntegrable a b)]
  congr 1
  unfold BRKRemote.radialIntegral
  apply intervalIntegral.integral_congr
  intro r hr
  have hir : r ∈ Icc 0 a := by simpa only [uIcc_of_le (by norm_num [a] : (0:ℝ)≤a)] using hr
  simp [f,h.inner r hir,div_eq_mul_inv]

theorem defect_integral_identity (h : Hyp chi C0 C1) (hd : 0 < d) :
    I2 chi d+I3 chi d-2*I1 chi d=Y chi d := by
  rw [I1_binding h hd,I2_binding h hd]; ring

theorem theorem124 (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a) :
    |I1 chi d-L d| ≤ C0^2+(1/2)*C0*C1+d^2/a^2 ∧
    |I2 chi d-L d| ≤ C0^2+C0*C1+(3/8)*C1^2+d^2/a^2 ∧
    |I3 chi d-L d| ≤ C0^2+d^2/a^2 ∧
    0 ≤ I2 chi d+I3 chi d-2*I1 chi d ∧
    I2 chi d+I3 chi d-2*I1 chi d ≤ (3/8)*C1^2 := by
  have hx := abs_le.mp (X_bound h hd hdmax)
  have hy := Y_bound h hd hdmax
  have hz := Z_bound h hd
  -- These are actual references to the previously compiled integration theorems.
  have hk0 := BRKRemote.remainder_nonneg a d (by norm_num [a]) hd
  have hk1 := BRKRemote.remainder_le a d (by norm_num [a]) hd
  have hi1 := I1_binding h hd
  have hi2 := I2_binding h hd
  have hi3 := I3_binding h hd
  have hei := defect_integral_identity h hd
  have hp : 0 ≤ C0*C1 := mul_nonneg h.C0_nonneg h.C1_nonneg
  have hq : 0 ≤ d^2/a^2 := div_nonneg (sq_nonneg d) (sq_nonneg a)
  dsimp [L]
  refine ⟨abs_le.mpr ⟨?_,?_⟩,abs_le.mpr ⟨?_,?_⟩,abs_le.mpr ⟨?_,?_⟩,?_,?_⟩ <;>
    nlinarith [sq_nonneg C0,sq_nonneg C1]

theorem e_bound_nonnegative (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a)
    {r : ℝ} (hr : 0 ≤ r) : |e chi d r| ≤ 2*C1 := by
  by_cases hi : r ≤ a
  · rw [defect_inner h hd ⟨hr,hi⟩,abs_zero]
    linarith [h.C1_nonneg]
  by_cases ho : b ≤ r
  · rw [defect_outer h hd ho,abs_zero]
    linarith [h.C1_nonneg]
  exact e_bound h hd hdmax ⟨(lt_of_not_ge hi).le,(lt_of_not_ge ho).le⟩

theorem candidate (chi : ℝ → ℝ) (C0 C1 d : ℝ) (h : Hyp chi C0 C1)
    (hd : 0 < d) (hdmax : d ≤ a) :
    (∀ r, deriv (g chi d) r = -(deriv chi r*Real.log (r^2+d^2))/2-r*f chi d r) ∧
    (∀ r, e chi d r = -(deriv chi r*Real.log (r^2+d^2))/2) ∧
    (∀ r ∈ Icc 0 a, e chi d r=0) ∧
    (∀ r, b ≤ r → e chi d r=0) ∧
    (∀ r, 0 ≤ r → |e chi d r| ≤ 2*C1 ∧ r^2*|f chi d r| ≤ C0) ∧
    (I1 chi d=I3 chi d-X chi d ∧ I2 chi d=I3 chi d-2*X chi d+Y chi d ∧
      I3 chi d=BRKRemote.radialIntegral a d+Z chi d ∧ I2 chi d+I3 chi d-2*I1 chi d=Y chi d) ∧
    (|X chi d| ≤ (1/2)*C0*C1 ∧ 0 ≤ Y chi d ∧ Y chi d ≤ (3/8)*C1^2 ∧
      0 ≤ Z chi d ∧ Z chi d ≤ C0^2) ∧
    (|I1 chi d-L d| ≤ C0^2+(1/2)*C0*C1+d^2/a^2 ∧
      |I2 chi d-L d| ≤ C0^2+C0*C1+(3/8)*C1^2+d^2/a^2 ∧
      |I3 chi d-L d| ≤ C0^2+d^2/a^2 ∧
      0 ≤ I2 chi d+I3 chi d-2*I1 chi d ∧ I2 chi d+I3 chi d-2*I1 chi d ≤ (3/8)*C1^2) := by
  exact ⟨g_deriv h hd,defect_eq h hd,(fun _ hr => defect_inner h hd hr),
    (fun _ hr => defect_outer h hd hr),
    (fun _ hr => ⟨e_bound_nonnegative h hd hdmax hr,f_bound h hd hr⟩),
    ⟨I1_binding h hd,I2_binding h hd,I3_binding h hd,defect_integral_identity h hd⟩,
    ⟨X_bound h hd hdmax,(Y_bound h hd hdmax).1,(Y_bound h hd hdmax).2,
      (Z_bound h hd).1,(Z_bound h hd).2⟩,theorem124 h hd hdmax⟩

#print axioms g_deriv
#print axioms defect_eq
#print axioms defect_inner
#print axioms defect_outer
#print axioms X_bound
#print axioms Y_bound
#print axioms Z_bound
#print axioms I1_binding
#print axioms I2_binding
#print axioms I3_binding
#print axioms defect_integral_identity
#print axioms theorem124
#print axioms candidate
end BRKCutoff

noncomputable section
open MeasureTheory Set
open scoped ENNReal InnerProductSpace
namespace BRKProduct

def radial : Measure ℝ :=
  (volume.restrict (Ioi (0 : ℝ))).withDensity (fun r => ENNReal.ofReal r)
def cylindrical : Measure (ℝ × ℝ) := radial.prod volume
instance : SigmaFinite radial := by
  exact SigmaFinite.withDensity_ofReal (μ := volume.restrict (Ioi (0:ℝ))) id

variable {chi : ℝ → ℝ} {C0 C1 d : ℝ}

theorem radial_sq (h : BRKCutoff.Hyp chi C0 C1) (hd : 0 < d) :
    (∫ r, (BRKCutoff.e chi d r)^2 ∂radial) = BRKCutoff.Y chi d := by
  rw [radial, integral_withDensity_eq_integral_toReal_smul
    (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
  have heq : (fun r => (ENNReal.ofReal r).toReal • (BRKCutoff.e chi d r)^2)
      =ᵐ[volume.restrict (Ioi (0:ℝ))] (fun r => r*(BRKCutoff.e chi d r)^2) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
    simp [ENNReal.toReal_ofReal hr.le, smul_eq_mul]
  rw [integral_congr_ae heq]
  rw [BRKCutoff.Y, intervalIntegral.integral_of_le (by norm_num [BRKCutoff.a,BRKCutoff.b])]
  apply setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_Ioi
  · intro r hr
    norm_num [BRKCutoff.a] at hr ⊢
    linarith
  · intro r hr
    have hz : BRKCutoff.e chi d r = 0 := by
      by_cases ha : r ≤ BRKCutoff.a
      · exact BRKCutoff.defect_inner h hd ⟨hr.1.le,ha⟩
      · apply BRKCutoff.defect_outer h hd
        by_contra hb
        exact hr.2 ⟨lt_of_not_ge ha, le_of_lt (lt_of_not_ge hb)⟩
    simp [hz]

theorem radial_integrable_sq (h : BRKCutoff.Hyp chi C0 C1) (hd : 0 < d) :
    Integrable (fun r => (BRKCutoff.e chi d r)^2) radial := by
  rw [radial, integrable_withDensity_iff_integrable_smul'
    (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
  have hc := continuous_id.mul ((BRKCutoff.e_cont h hd).pow 2)
  have hi := hc.integrableOn_Icc (μ := volume)
    (a := BRKCutoff.a) (b := BRKCutoff.b)
  have hind := hi.integrable_indicator measurableSet_Icc
  apply (hind.restrict).congr
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
  by_cases hab : r ∈ Icc BRKCutoff.a BRKCutoff.b
  · simp [hab, ENNReal.toReal_ofReal hr.le, smul_eq_mul]
  · have hz : BRKCutoff.e chi d r = 0 := by
      by_cases ha : r ≤ BRKCutoff.a
      · exact BRKCutoff.defect_inner h hd ⟨hr.le,ha⟩
      · apply BRKCutoff.defect_outer h hd
        by_contra hb
        exact hab ⟨(lt_of_not_ge ha).le, (lt_of_not_ge hb).le⟩
    simp [hab,hz]

theorem radial_memLp (h : BRKCutoff.Hyp chi C0 C1) (hd : 0 < d) :
    MemLp (BRKCutoff.e chi d) 2 radial := by
  exact (memLp_two_iff_integrable_sq (BRKCutoff.e_cont h hd).aestronglyMeasurable).2
    (radial_integrable_sq h hd)

theorem product_memLp {p q : ℝ → ℝ} (hp : MemLp p 2 radial)
    (hq : MemLp q 2 volume) : MemLp (fun x : ℝ × ℝ => p x.1*q x.2) 2 cylindrical := by
  apply (memLp_two_iff_integrable_sq
    ((hp.aestronglyMeasurable.comp_fst).mul (hq.aestronglyMeasurable.comp_snd))).2
  simpa only [Pi.mul_apply, mul_pow] using hp.integrable_sq.mul_prod hq.integrable_sq

theorem product_sq {p q : ℝ → ℝ} :
    (∫ x : ℝ × ℝ, (p x.1*q x.2)^2 ∂cylindrical) =
      (∫ r, (p r)^2 ∂radial)*(∫ z, (q z)^2) := by
  simp only [cylindrical,mul_pow]
  exact integral_prod_mul (fun r => (p r)^2) (fun z => (q z)^2)

theorem norm_sq {α : Type*} [MeasurableSpace α] {μ : Measure α} {f : α → ℝ}
    (hf : MemLp f 2 μ) : ‖hf.toLp f‖^2 = ∫ x, (f x)^2 ∂μ := by
  rw [← real_inner_self_eq_norm_sq, L2.inner_def]
  apply integral_congr_ae
  filter_upwards [hf.coeFn_toLp] with x hx
  simp [hx, Real.norm_eq_abs, sq_abs]

theorem candidate (chi H : ℝ → ℝ) (C0 C1 d : ℝ)
    (h : BRKCutoff.Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ BRKCutoff.a)
    (hH : MemLp H 2 volume) :
    MemLp (fun x : ℝ × ℝ => BRKCutoff.e chi d x.1*H x.2) 2 cylindrical ∧
    (∫ r, (BRKCutoff.e chi d r)^2 ∂radial) = BRKCutoff.Y chi d ∧
    (∫ x : ℝ × ℝ, (BRKCutoff.e chi d x.1*H x.2)^2 ∂cylindrical) =
      BRKCutoff.Y chi d * ‖hH.toLp H‖^2 ∧
    (∫ x : ℝ × ℝ, (BRKCutoff.e chi d x.1*H x.2)^2 ∂cylindrical) ≤
      (3/8:ℝ)*C1^2*‖hH.toLp H‖^2 := by
  have hm := product_memLp (radial_memLp h hd) hH
  have he : (∫ x : ℝ × ℝ, (BRKCutoff.e chi d x.1*H x.2)^2 ∂cylindrical) =
      BRKCutoff.Y chi d * ‖hH.toLp H‖^2 := by
    rw [product_sq, radial_sq h hd, ← norm_sq hH]
  exact ⟨hm,radial_sq h hd,he,he ▸ mul_le_mul_of_nonneg_right
    (BRKCutoff.Y_bound h hd hdmax).2 (sq_nonneg _)⟩

theorem cutoff_norm (chi H : ℝ → ℝ) (C0 C1 d : ℝ)
    (h : BRKCutoff.Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ BRKCutoff.a)
    (hH : MemLp H 2 volume) :
    let hE := product_memLp (radial_memLp h hd) hH
    ‖hE.toLp (fun x : ℝ × ℝ => BRKCutoff.e chi d x.1*H x.2)‖^2 =
      BRKCutoff.Y chi d * ‖hH.toLp H‖^2 ∧
    ‖hE.toLp (fun x : ℝ × ℝ => BRKCutoff.e chi d x.1*H x.2)‖^2 ≤
      (3/8:ℝ)*C1^2*‖hH.toLp H‖^2 := by
  dsimp only
  rw [norm_sq]
  exact (candidate chi H C0 C1 d h hd hdmax hH).2.2

theorem finite_sum_bound (n : ℕ) (p q : Fin n → ℝ → ℝ) (G : ℝ × ℝ → ℝ)
    (hp : ∀ i, MemLp (p i) 2 radial) (hq : ∀ i, MemLp (q i) 2 volume)
    (hp0 : ∀ i r, 0 ≤ p i r) (hq0 : ∀ i z, 0 ≤ q i z)
    (hG : AEStronglyMeasurable G cylindrical)
    (hdom : ∀ᵐ x ∂cylindrical, |G x| ≤ ∑ i, p i x.1*q i x.2) :
    MemLp G 2 cylindrical ∧
    (∫ x, (G x)^2 ∂cylindrical) ≤
      (n:ℝ)*∑ i, ‖(hp i).toLp (p i)‖^2*‖(hq i).toLp (q i)‖^2 := by
  have hi (i : Fin n) : Integrable (fun x : ℝ × ℝ => (p i x.1*q i x.2)^2) cylindrical :=
    (product_memLp (hp i) (hq i)).integrable_sq
  have hs : Integrable (fun x : ℝ × ℝ =>
      (n:ℝ)*∑ i, (p i x.1*q i x.2)^2) cylindrical :=
    (integrable_finsetSum _ (fun i _ => hi i)).const_mul _
  have hle : ∀ᵐ x ∂cylindrical, (G x)^2 ≤ (n:ℝ)*∑ i, (p i x.1*q i x.2)^2 := by
    filter_upwards [hdom] with x hx
    have hnn : 0 ≤ ∑ i, p i x.1*q i x.2 :=
      Finset.sum_nonneg (fun i _ => mul_nonneg (hp0 i _) (hq0 i _))
    have hsq : (G x)^2 ≤ (∑ i, p i x.1*q i x.2)^2 := by
      nlinarith [sq_abs (G x), mul_nonneg (sub_nonneg.mpr hx) (add_nonneg (abs_nonneg (G x)) hnn)]
    exact hsq.trans (by simpa using
      (sq_sum_le_card_mul_sum_sq (s := Finset.univ) (f := fun i : Fin n => p i x.1*q i x.2)))
  have hgi : Integrable (fun x => (G x)^2) cylindrical :=
    hs.mono_nonneg (hG.pow 2) (Filter.Eventually.of_forall (fun x => sq_nonneg (G x))) hle
  refine ⟨(memLp_two_iff_integrable_sq hG).2 hgi, ?_⟩
  calc
    (∫ x, (G x)^2 ∂cylindrical) ≤
        ∫ x : ℝ × ℝ, (n:ℝ)*∑ i, (p i x.1*q i x.2)^2 ∂cylindrical :=
      integral_mono_ae hgi hs hle
    _ = (n:ℝ)*∑ i, ‖(hp i).toLp (p i)‖^2*‖(hq i).toLp (q i)‖^2 := by
      rw [integral_const_mul, integral_finsetSum _ (fun i _ => hi i)]
      congr 1
      apply Finset.sum_congr rfl
      intro i _
      rw [product_sq, norm_sq, norm_sq]

theorem finite_sum_norm (n : ℕ) (p q : Fin n → ℝ → ℝ) (G : ℝ × ℝ → ℝ)
    (hp : ∀ i, MemLp (p i) 2 radial) (hq : ∀ i, MemLp (q i) 2 volume)
    (hp0 : ∀ i r, 0 ≤ p i r) (hq0 : ∀ i z, 0 ≤ q i z)
    (hG : AEStronglyMeasurable G cylindrical)
    (hdom : ∀ᵐ x ∂cylindrical, |G x| ≤ ∑ i, p i x.1*q i x.2) :
    let hm := (finite_sum_bound n p q G hp hq hp0 hq0 hG hdom).1
    ‖hm.toLp G‖^2 ≤
      (n:ℝ)*∑ i, ‖(hp i).toLp (p i)‖^2*‖(hq i).toLp (q i)‖^2 := by
  dsimp only
  rw [norm_sq]
  exact (finite_sum_bound n p q G hp hq hp0 hq0 hG hdom).2

end BRKProduct
#print axioms BRKProduct.radial_sq
#print axioms BRKProduct.radial_integrable_sq
#print axioms BRKProduct.radial_memLp
#print axioms BRKProduct.product_memLp
#print axioms BRKProduct.product_sq
#print axioms BRKProduct.norm_sq
#print axioms BRKProduct.candidate
#print axioms BRKProduct.cutoff_norm
#print axioms BRKProduct.finite_sum_bound
#print axioms BRKProduct.finite_sum_norm
