import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let radialIntegral (a d : ℝ) : ℝ := ∫ r in (0:ℝ)..a, r^3/(r^2+d^2)^2
    let primitive (d r : ℝ) : ℝ := (Real.log (r^2+d^2)+d^2/(r^2+d^2))/2
    let remainder (x : ℝ) : ℝ := (Real.log (1+x)+x/(1+x))/2
    have denominator_pos {d : ℝ} (hd : 0 < d) (r : ℝ) : 0 < r^2+d^2 :=
      add_pos_of_nonneg_of_pos (sq_nonneg r) (sq_pos_of_pos hd)
  
    have primitive_derivative {d : ℝ} (hd : 0 < d) (r : ℝ) :
        HasDerivAt (primitive d) (r^3/(r^2+d^2)^2) r := by
      have hp := denominator_pos hd r
      have hq : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
        convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;>
          simp [pow_two, id_eq, two_mul]
      have h := ((hq.log hp.ne').add ((hasDerivAt_const r (d^2)).div hq hp.ne')).div_const 2
      dsimp only [primitive]
      convert h using 1
      field_simp
      ring
  
    have integrand_continuous {d : ℝ} (hd : 0 < d) :
        Continuous (fun r : ℝ => r^3/(r^2+d^2)^2) :=
      (continuous_id.pow 3).div (((continuous_id.pow 2).add continuous_const).pow 2)
        (fun r => pow_ne_zero 2 (denominator_pos hd r).ne')
  
    have integral_endpoints (a d : ℝ) (hd : 0 < d) :
        radialIntegral a d = primitive d a-primitive d 0 := by
      exact intervalIntegral.integral_eq_sub_of_hasDerivAt
        (fun r _ => primitive_derivative hd r) ((integrand_continuous hd).intervalIntegrable 0 a)
  
    have integral_formula (a d : ℝ) (ha : 0 < a) (hd : 0 < d) :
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
      dsimp only [remainder]
      ring
  
    have remainder_bounds {x : ℝ} (hx : 0 ≤ x) :
        0 ≤ remainder x ∧ remainder x ≤ x := by
      have hp : 0 < 1+x := by linarith
      have hl0 : 0 ≤ Real.log (1+x) := Real.log_nonneg (by linarith)
      have hl1 : Real.log (1+x) ≤ x := by
        have h := Real.log_le_sub_one_of_pos hp
        linarith
      have hf0 : 0 ≤ x/(1+x) := div_nonneg hx hp.le
      have hf1 : x/(1+x) ≤ x := (div_le_iff₀ hp).2 (by nlinarith [sq_nonneg x])
      dsimp only [remainder]
      constructor <;> linarith
  
    refine ⟨integral_formula, ?_, ?_⟩
    · intro x hx
      exact remainder_bounds hx
    · intro d hd hda
      have hx0 : 0 ≤ d^2/(1/4:ℝ)^2 := by positivity
      have hx1 : d^2/(1/4:ℝ)^2 ≤ 1 := by
        apply (div_le_iff₀ (by norm_num : (0:ℝ)<(1/4:ℝ)^2)).2
        simpa using (sq_le_sq₀ hd.le (by norm_num : (0:ℝ)≤1/4)).2 hda
      have hr := remainder_bounds hx0
      have he := integral_formula (1/4) d (by norm_num) hd
      have hl : Real.log (1/4:ℝ) = -Real.log 4 := by rw [Real.log_div (by norm_num) (by norm_num),Real.log_one,zero_sub]
      have hl0 : 0 ≤ Real.log (4:ℝ) := Real.log_nonneg (by norm_num)
      change |radialIntegral (1/4) d-(-Real.log d)| ≤ Real.log 4+3/2
      rw [he,hl]
      exact abs_le.mpr ⟨by linarith,by linarith⟩
end BRKWorkspace
