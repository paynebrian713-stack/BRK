import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro l hl n
  have hc : ContDiff ℝ n (fun x : ℝ => Real.exp (-(x ^ 2))) := by fun_prop
  have hd : iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2))) =
      (fun x : ℝ => (l⁻¹) ^ n * iteratedDeriv n (fun y : ℝ => Real.exp (-(y ^ 2))) (x / l)) := by
    simpa only [div_eq_mul_inv, mul_comm] using (iteratedDeriv_comp_const_mul hc l⁻¹)
  rw [hd]
  simp_rw [mul_pow]
  rw [MeasureTheory.integral_const_mul]
  rw [MeasureTheory.Measure.integral_comp_div (fun z : ℝ => (iteratedDeriv n (fun y : ℝ => Real.exp (-(y ^ 2))) z) ^ 2) l]
  simp only [abs_of_pos hl, smul_eq_mul, inv_pow, div_eq_mul_inv]
  ring
end BRKWorkspace
