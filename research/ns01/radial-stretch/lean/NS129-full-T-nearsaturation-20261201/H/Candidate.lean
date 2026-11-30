import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    intro E instN instI x y sigma m S Cj Ch CR CT e hsigma hm hCj hCh hCR hCT hj hh hR he
    dsimp only
    intro hS
    have hS1 : 1 ≤ S := (le_trans (le_max_left 1 (Real.log 4)) (le_max_left _ _)).trans hS
    have hSN : 2*max Cj Ch/m ≤ S := (le_trans (le_max_left _ _) (le_max_right _ _)).trans hS
    have hST : (Cj+Ch+CR+2*CT)/m ≤ S := (le_trans (le_max_right _ _) (le_max_right _ _)).trans hS
    have hN : 2*max Cj Ch ≤ m*S := by simpa only [mul_comm] using (div_le_iff₀ hm).1 hSN
    have hT : Cj+Ch+CR+2*CT ≤ m*S := by simpa only [mul_comm] using (div_le_iff₀ hm).1 hST
    have hms : 0 < m*S := mul_pos hm (lt_of_lt_of_le (by norm_num : (0:ℝ)<1) hS1)
    have hj0 := (abs_le.mp hj).1
    have hj1 := (abs_le.mp hj).2
    have hh0 := (abs_le.mp hh).1
    have hh1 := (abs_le.mp hh).2
    have he' : |sigma*e| ≤ CT := by
      rcases hsigma with h|h <;> simp only [h,one_mul,neg_mul,one_mul,abs_neg] <;> exact he
    have he0 := (abs_le.mp he').1
    have he1 := (abs_le.mp he').2
    have hpol : ‖x+sigma • y‖^2=‖x‖^2+‖y‖^2+2*sigma*inner ℝ x y := by
      rcases hsigma with h|h <;> simp [h,norm_add_sq_real] <;> ring
    have hR0 : 0 ≤ ‖x+sigma • y‖^2 := sq_nonneg _
    have hfull : |sigma*(e-inner ℝ x y)-m*S| ≤ (Cj+Ch+CR)/2+CT := by
      apply abs_le.mpr
      constructor <;> nlinarith only [hj0,hj1,hh0,hh1,hpol,hR,hR0,he0,he1,hCR]
    have hx2 : m*S/2 ≤ ‖x‖^2 := by nlinarith only [hj0,hN,le_max_left Cj Ch]
    have hy2 : m*S/2 ≤ ‖y‖^2 := by nlinarith only [hh0,hN,le_max_right Cj Ch]
    have hx : 0 < ‖x‖ := by nlinarith only [hx2,norm_nonneg x,hms]
    have hy : 0 < ‖y‖ := by nlinarith only [hy2,norm_nonneg y,hms]
    have hsign : m*S/2 ≤ sigma*(e-inner ℝ x y) := by nlinarith only [hj0,hh0,hpol,hR,he0,hT]
    have productLower (a b p : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hp : 0 ≤ p)
        (hpa : p ≤ a^2) (hpb : p ≤ b^2) : p ≤ a*b := by
      apply (sq_le_sq₀ hp (mul_nonneg ha hb)).1
      calc
        p^2 = p*p := by ring
        _ ≤ a^2*b^2 := mul_le_mul hpa hpb hp (sq_nonneg a)
        _ = (a*b)^2 := by ring
    have hprod : m*S/2 ≤ ‖x‖*‖y‖ := productLower _ _ _ (norm_nonneg x) (norm_nonneg y) (by positivity) hx2 hy2
    have hp : 0 < ‖x‖*‖y‖ := mul_pos hx hy
    have hP : ‖x‖*‖y‖-CR/2 ≤ -sigma*inner ℝ x y := by
      nlinarith only [hpol,hR,sq_nonneg (‖x‖-‖y‖)]
    have hAbs : -sigma*inner ℝ x y ≤ |inner ℝ x y| := by
      rcases hsigma with h|h
      · simpa only [h,neg_mul,one_mul] using neg_le_abs (inner ℝ x y)
      · simpa only [h,neg_neg,one_mul] using le_abs_self (inner ℝ x y)
    have hCmp : CR/2 ≤ (CR/(m*S))*(‖x‖*‖y‖) := by
      rw [div_mul_eq_mul_div]
      apply (le_div_iff₀ hms).2
      have hm := mul_le_mul_of_nonneg_left hprod hCR
      convert hm using 1 <;> ring
    have hlo : 1-CR/(m*S) ≤ |inner ℝ x y|/(‖x‖*‖y‖) := by
      apply (le_div_iff₀ hp).2
      nlinarith only [hP,hAbs,hCmp]
    have hhi : |inner ℝ x y|/(‖x‖*‖y‖) ≤ 1 := by
      apply (div_le_iff₀ hp).2
      simpa only [one_mul] using abs_real_inner_le_norm x y
    refine ⟨hfull,hx2,hy2,hx,hy,hsign,⟨hlo,hhi⟩,?_⟩
    intro eta heta hEtaS
    have heq : CR/(m*S) ≤ eta := by
      apply (div_le_iff₀ hms).2
      have ht := (div_le_iff₀ (mul_pos hm heta)).1 hEtaS
      convert ht using 1 <;> ring
    linarith only [hlo,heq]
end BRKWorkspace
