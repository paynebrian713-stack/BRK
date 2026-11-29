import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have hi (b : ℝ) (hb : 0 < b) (n : ℕ) :
      MeasureTheory.Integrable (fun z : ℝ => z^n * Real.exp (-b*z^2)) := by
    simpa only [Real.rpow_natCast] using
      (integrable_rpow_mul_exp_neg_mul_sq (b := b) hb
        (s := (n : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg n)))
  let I (b : ℝ) (n : ℕ) : ℝ := ∫ z : ℝ, z^n * Real.exp (-b*z^2)
  have hr (b : ℝ) (hb : 0 < b) (n : ℕ) :
      2*b * I b (n+2) = ((n+1 : ℕ) : ℝ) * I b n := by
    let f : ℝ → ℝ := fun z => z^(n+1) * Real.exp (-b*z^2)
    let g : ℝ → ℝ := fun z => ((n+1 : ℕ) : ℝ) * (z^n * Real.exp (-b*z^2)) - 2*b * (z^(n+2) * Real.exp (-b*z^2))
    have hd (x : ℝ) : HasDerivAt f (g x) x := by
      have hp := (hasDerivAt_id x).pow (n+1)
      have hq : HasDerivAt (fun z : ℝ => -b*z^2) (-2*b*x) x := by
        convert ((hasDerivAt_id x).pow 2).const_mul (-b) using 1 <;> (try ext z) <;> simp only [Pi.pow_apply, id_eq] <;> ring
      convert hp.mul hq.exp using 1 <;> (try ext z) <;> simp only [f, g, Nat.add_sub_cancel, pow_succ, Pi.mul_apply, Pi.pow_apply, id_eq] <;> ring
    have hg : MeasureTheory.Integrable g := ((hi b hb n).const_mul ((n+1 : ℕ) : ℝ)).sub ((hi b hb (n+2)).const_mul (2*b))
    have hz := MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable hd hg (hi b hb (n+1))
    have he : (∫ z : ℝ, g z) = ((n+1 : ℕ) : ℝ) * I b n - 2*b * I b (n+2) := by
      dsimp [g, I]
      rw [MeasureTheory.integral_sub ((hi b hb n).const_mul _) ((hi b hb (n+2)).const_mul _)]
      rw [MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul]
    linarith
  let D : ℝ → ℝ := fun z => (1/2 : ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
  let V : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
  let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
  let W : ℝ → ℝ := fun z => (2+4*z^2)*Real.exp (-(z^2))
  have hp (z : ℝ) : 0 ≤ D z ∧ |H z| ≤ W z := by
    constructor
    · dsimp [D]
      positivity
    · have ha : |2-4*z^2| ≤ 2+4*z^2 := by
        apply abs_le.mpr
        constructor <;> nlinarith [sq_nonneg z]
      dsimp [H, W]
      rw [abs_mul, abs_of_pos (Real.exp_pos _)]
      exact mul_le_mul_of_nonneg_right ha (le_of_lt (Real.exp_pos _))
  have ht (a c d e : ℝ) :
      MeasureTheory.Integrable (fun z : ℝ => a*(z^0*Real.exp (-2*z^2)) + c*(z^2*Real.exp (-2*z^2)) + d*(z^4*Real.exp (-2*z^2)) + e*(z^6*Real.exp (-2*z^2))) ∧
      (∫ z : ℝ, a*(z^0*Real.exp (-2*z^2)) + c*(z^2*Real.exp (-2*z^2)) + d*(z^4*Real.exp (-2*z^2)) + e*(z^6*Real.exp (-2*z^2))) =
        a*I 2 0+c*I 2 2+d*I 2 4+e*I 2 6 := by
    have h02 : MeasureTheory.Integrable (fun z : ℝ => a*(z^0*Real.exp (-2*z^2)) + c*(z^2*Real.exp (-2*z^2))) :=
      ((hi 2 (by norm_num) 0).const_mul a).add ((hi 2 (by norm_num) 2).const_mul c)
    have h04 : MeasureTheory.Integrable (fun z : ℝ => a*(z^0*Real.exp (-2*z^2)) + c*(z^2*Real.exp (-2*z^2)) + d*(z^4*Real.exp (-2*z^2))) :=
      h02.add ((hi 2 (by norm_num) 4).const_mul d)
    refine ⟨h04.add ((hi 2 (by norm_num) 6).const_mul e), ?_⟩
    rw [MeasureTheory.integral_add h04 ((hi 2 (by norm_num) 6).const_mul e)]
    rw [MeasureTheory.integral_add h02 ((hi 2 (by norm_num) 4).const_mul d)]
    rw [MeasureTheory.integral_add ((hi 2 (by norm_num) 0).const_mul a) ((hi 2 (by norm_num) 2).const_mul c)]
    simp only [MeasureTheory.integral_const_mul, I]
  have h20 : I 2 0 = Real.sqrt (Real.pi/2) := by
    dsimp [I]
    simpa only [pow_zero, one_mul] using integral_gaussian (2 : ℝ)
  have r22 := hr 2 (by norm_num) 0
  have r24 := hr 2 (by norm_num) 2
  have r26 := hr 2 (by norm_num) 4
  norm_num at r22 r24 r26
  have hDV (z : ℝ) : D z*V z = Real.exp (1/2) *
      ((75/2:ℝ)*(z^0*Real.exp (-2*z^2)) + 134*(z^2*Real.exp (-2*z^2)) + 136*(z^4*Real.exp (-2*z^2)) + 32*(z^6*Real.exp (-2*z^2))) := by
    have he : Real.exp (1/4-z^2)*Real.exp (1/4-z^2) =
        Real.exp (1/2)*Real.exp (-2*z^2) := by
      rw [← Real.exp_add, ← Real.exp_add]
      congr 1 <;> ring
    calc
      _ = ((75/2:ℝ)+134*z^2+136*z^4+32*z^6) * (Real.exp (1/4-z^2)*Real.exp (1/4-z^2)) := by
        dsimp [D, V]
        ring
      _ = _ := by rw [he]; ring
  have hDW (z : ℝ) : D z*W z = Real.exp (1/4) *
      (25*(z^0*Real.exp (-2*z^2)) + 106*(z^2*Real.exp (-2*z^2)) + 128*(z^4*Real.exp (-2*z^2)) + 32*(z^6*Real.exp (-2*z^2))) := by
    have he : Real.exp (1/4-z^2)*Real.exp (-(z^2)) =
        Real.exp (1/4)*Real.exp (-2*z^2) := by
      rw [← Real.exp_add, ← Real.exp_add]
      congr 1 <;> ring
    calc
      _ = (25+106*z^2+128*z^4+32*z^6) * (Real.exp (1/4-z^2)*Real.exp (-(z^2))) := by
        dsimp [D, W]
        ring
      _ = _ := by rw [he]; ring
  have sV := ht (75/2:ℝ) 134 136 32
  have sW := ht 25 106 128 32
  have iDV : MeasureTheory.Integrable (fun z : ℝ => D z*V z) := by
    convert sV.1.const_mul (Real.exp (1/2)) using 1
    ext z
    exact hDV z
  have iDW : MeasureTheory.Integrable (fun z : ℝ => D z*W z) := by
    convert sW.1.const_mul (Real.exp (1/4)) using 1
    ext z
    exact hDW z
  have jDV : (∫ z : ℝ, D z*V z) = 104*Real.exp (1/2)*Real.sqrt (Real.pi/2) := by
    calc
      _ = ∫ z : ℝ, Real.exp (1/2) * ((75/2:ℝ)*(z^0*Real.exp (-2*z^2)) + 134*(z^2*Real.exp (-2*z^2)) + 136*(z^4*Real.exp (-2*z^2)) + 32*(z^6*Real.exp (-2*z^2))) := by
        apply MeasureTheory.integral_congr_ae
        filter_upwards [] with z
        exact hDV z
      _ = Real.exp (1/2) * ((75/2:ℝ)*I 2 0+134*I 2 2+136*I 2 4+32*I 2 6) := by
        rw [MeasureTheory.integral_const_mul, sV.2]
      _ = _ := by
        have hsum : (75/2:ℝ)*I 2 0+134*I 2 2+136*I 2 4+32*I 2 6 = 104*I 2 0 := by linarith
        rw [hsum, h20]
        ring
  have jDW : (∫ z : ℝ, D z*W z) = 83*Real.exp (1/4)*Real.sqrt (Real.pi/2) := by
    calc
      _ = ∫ z : ℝ, Real.exp (1/4) * (25*(z^0*Real.exp (-2*z^2)) + 106*(z^2*Real.exp (-2*z^2)) + 128*(z^4*Real.exp (-2*z^2)) + 32*(z^6*Real.exp (-2*z^2))) := by
        apply MeasureTheory.integral_congr_ae
        filter_upwards [] with z
        exact hDW z
      _ = Real.exp (1/4) * (25*I 2 0+106*I 2 2+128*I 2 4+32*I 2 6) := by
        rw [MeasureTheory.integral_const_mul, sW.2]
      _ = _ := by
        have hsum : 25*I 2 0+106*I 2 2+128*I 2 4+32*I 2 6 = 83*I 2 0 := by linarith
        rw [hsum, h20]
        ring
  have hdom (z : ℝ) : D z*|H z| ≤ D z*W z :=
    mul_le_mul_of_nonneg_left (hp z).2 (hp z).1
  have iA : MeasureTheory.Integrable (fun z : ℝ => D z*|H z|) := by
    apply iDW.mono' (by dsimp [D, H]; fun_prop)
    filter_upwards [] with z
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hp z).1 (abs_nonneg _))]
    exact hdom z
  have jA : (∫ z : ℝ, D z*|H z|) ≤ 83*Real.exp (1/4)*Real.sqrt (Real.pi/2) := by
    calc
      _ ≤ ∫ z : ℝ, D z*W z := MeasureTheory.integral_mono iA iDW hdom
      _ = _ := jDW
  have iS : MeasureTheory.Integrable (fun z : ℝ => D z*(V z+|H z|)) := by
    convert iDV.add iA using 1
    ext z
    simp only [Pi.add_apply]
    ring
  refine ⟨hp, ⟨iDV, jDV⟩, ⟨iDW, jDW⟩, ⟨iA, jA⟩, ⟨iS, ?_⟩⟩
  calc
    _ = ∫ z : ℝ, D z*V z+D z*|H z| := by
      apply MeasureTheory.integral_congr_ae
      filter_upwards [] with z
      ring
    _ = (∫ z : ℝ, D z*V z)+(∫ z : ℝ, D z*|H z|) :=
      MeasureTheory.integral_add iDV iA
    _ ≤ 104*Real.exp (1/2)*Real.sqrt (Real.pi/2)+83*Real.exp (1/4)*Real.sqrt (Real.pi/2) :=
      add_le_add (le_of_eq jDV) jA
    _ = _ := by ring
end BRKWorkspace
