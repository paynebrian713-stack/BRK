import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
    let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
    let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
    let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
    let Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
    change ∀ d : ℝ, _
    let BV : ℝ → ℝ := fun z => B z*Vs z
    let ZH : ℝ → ℝ := fun z => z^2*H z
    let Gau (b : ℝ) (n : ℕ) : ℝ → ℝ := fun z => z ^ n * Real.exp (-b * z ^ 2)
    have hm (b : ℝ) (hb : 0 < b) (n : ℕ) : MeasureTheory.MemLp (Gau b n) 2 MeasureTheory.volume := by
      apply (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp [Gau]; fun_prop)).2
      have h := integrable_rpow_mul_exp_neg_mul_sq (b := 2*b) (by positivity)
        (s := ((n*2 : ℕ) : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg _))
      have hi : MeasureTheory.Integrable (fun z : ℝ => z ^ (n*2) * Real.exp (-(2*b)*z^2)) := by
        simpa only [Real.rpow_natCast] using h
      convert hi using 1
      ext z
      dsimp [Gau]
      rw [mul_pow, ← pow_mul, pow_two (Real.exp (-b*z^2)), ← Real.exp_add]
      congr 1 <;> ring
    have hD (z : ℝ) : Ds z = Real.exp (1/4) * ((25/2:ℝ)* Gau 1 0 z + 28 * Gau 1 2 z + 8 * Gau 1 4 z) := by
      dsimp [Ds, Gau]
      rw [sub_eq_add_neg, Real.exp_add]
      simp only [pow_zero, one_mul, neg_one_mul]
      ring
    have hV (z : ℝ) : Vs z = Real.exp (1/4) * (3 * Gau 1 0 z + 4 * Gau 1 2 z) := by
      dsimp [Vs, Gau]
      rw [sub_eq_add_neg, Real.exp_add]
      simp only [pow_zero, one_mul, neg_one_mul]
      ring
    have hQ (z : ℝ) : BV z = Real.exp (1/4) * (-6 * Gau 2 1 z - 8 * Gau 2 3 z) := by
      dsimp [BV, Vs, Gau]
      rw [sub_eq_add_neg, Real.exp_add]
      have hx : Real.exp (-2*z^2) = Real.exp (-(z^2))^2 := by
        rw [show -2*z^2 = -(z^2) + -(z^2) by ring, Real.exp_add]
        ring
      rw [hx]
      simp only [pow_one]
      ring
    have hZ (z : ℝ) : ZH z = 2 * Gau 1 2 z - 4 * Gau 1 4 z := by
      dsimp [ZH, Gau]
      simp only [neg_one_mul]
      ring
    have mD : MeasureTheory.MemLp Ds 2 MeasureTheory.volume := by
      convert ((((hm 1 (by norm_num) 0).const_mul (25/2:ℝ)).add
        ((hm 1 (by norm_num) 2).const_mul 28)).add
        ((hm 1 (by norm_num) 4).const_mul 8)).const_mul (Real.exp (1/4)) using 1
      ext z
      simpa only [Pi.add_apply] using hD z
    have mV : MeasureTheory.MemLp Vs 2 MeasureTheory.volume := by
      convert (((hm 1 (by norm_num) 0).const_mul 3).add
        ((hm 1 (by norm_num) 2).const_mul 4)).const_mul (Real.exp (1/4)) using 1
      ext z
      simpa only [Pi.add_apply] using hV z
    have mQ : MeasureTheory.MemLp BV 2 MeasureTheory.volume := by
      convert (((hm 2 (by norm_num) 1).const_mul (-6)).sub
        ((hm 2 (by norm_num) 3).const_mul 8)).const_mul (Real.exp (1/4)) using 1
      ext z
      simpa only [Pi.sub_apply] using hQ z
    have mZ : MeasureTheory.MemLp ZH 2 MeasureTheory.volume := by
      convert ((hm 1 (by norm_num) 2).const_mul 2).sub ((hm 1 (by norm_num) 4).const_mul 4) using 1
      ext z
      simpa only [Pi.sub_apply] using hZ z
  
    have dA (z : ℝ) : HasDerivAt A (B z) z := by
      dsimp only [A,B]
      convert (((hasDerivAt_id z).pow 2).neg).exp using 1 <;> (try ext t) <;> (try simp) <;> ring
    have dB (z : ℝ) : HasDerivAt B (-H z) z := by
      have hp : HasDerivAt (fun t : ℝ => -2*t) (-2) z := by
        convert (hasDerivAt_id z).const_mul (-2) using 1 <;> simp
      have he : HasDerivAt (fun t : ℝ => -(t^2)) (-2*z) z := by
        convert ((hasDerivAt_id z).pow 2).neg using 1 <;> (try ext t) <;> (try simp) <;> ring
      convert hp.mul he.exp using 1 <;> (try ext t) <;> dsimp only [B,H] <;> (try simp) <;> ring
    have aDer : deriv A=B := funext (fun z => (dA z).deriv)
    have bDer : deriv B=fun z => -H z := funext (fun z => (dB z).deriv)
    have mA : MeasureTheory.MemLp A 2 MeasureTheory.volume := by
      simpa only [Gau,A,pow_zero,one_mul,neg_one_mul] using hm 1 (by norm_num) 0
    have mB : MeasureTheory.MemLp B 2 MeasureTheory.volume := by
      convert (hm 1 (by norm_num) 1).const_mul (-2) using 1 <;> ext z <;> simp [B,Gau,pow_one] <;> ring
    have mH : MeasureTheory.MemLp H 2 MeasureTheory.volume := by
      convert ((hm 1 (by norm_num) 0).const_mul 2).sub ((hm 1 (by norm_num) 2).const_mul 4) using 1
      ext z
      simp only [H,Gau,pow_zero,one_mul,neg_one_mul,Pi.sub_apply]
      ring
    have scaled (ell : ℝ) (hell : 0 < ell) :
        let As : ℝ → ℝ := fun z => A (z/ell)
        (∀ z : ℝ, deriv As z=ell⁻¹*B (z/ell)) ∧
        MeasureTheory.MemLp (deriv As) 2 MeasureTheory.volume ∧
        (∫ z : ℝ, (deriv As z)^2)=ell⁻¹*(∫ z : ℝ, (deriv A z)^2) ∧
        (∀ z : ℝ, |As z| ≤ 1 ∧ |As z-1| ≤ z^2/ell^2) := by
      as_aux_lemma =>
        dsimp only
        have hd (z : ℝ) : HasDerivAt (fun t : ℝ => A (t/ell)) (ell⁻¹*B (z/ell)) z := by
          simpa only [Function.comp_def,one_div,mul_comm] using!
            HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := A) (h := fun t : ℝ => t/ell)
              z (dA (z/ell)) ((hasDerivAt_id z).div_const ell)
        have hdf : deriv (fun z : ℝ => A (z/ell))=fun z : ℝ => ell⁻¹*B (z/ell) :=
          funext (fun z => (hd z).deriv)
        have hc : Continuous (fun z : ℝ => ell⁻¹*B (z/ell)) := by dsimp only [B]; fun_prop
        have hi : MeasureTheory.Integrable (fun z : ℝ => (ell⁻¹*B (z/ell))^2) := by
          have h := mB.integrable_sq.comp_mul_left' (inv_ne_zero hell.ne')
          have hh : MeasureTheory.Integrable (fun z : ℝ => (B (z/ell))^2) := by
            simpa only [div_eq_mul_inv,mul_comm] using h
          simpa only [mul_pow] using hh.const_mul (ell⁻¹^2)
        refine ⟨fun z => (hd z).deriv,?_,?_,?_⟩
        · rw [hdf]
          exact (MeasureTheory.memLp_two_iff_integrable_sq hc.aestronglyMeasurable).2 hi
        · rw [hdf]
          simp_rw [mul_pow]
          rw [MeasureTheory.integral_const_mul,MeasureTheory.Measure.integral_comp_div (fun z : ℝ => (B z)^2) ell]
          simp only [abs_of_pos hell,smul_eq_mul,aDer]
          field_simp
        · intro z
          have he : Real.exp (-((z/ell)^2)) ≤ 1 := Real.exp_le_one_iff.mpr (neg_nonpos.mpr (sq_nonneg _))
          have hp := (Real.exp_pos (-((z/ell)^2))).le
          dsimp only [A]
          constructor
          · simpa only [abs_of_nonneg hp] using he
          · rw [abs_of_nonpos (sub_nonpos.mpr he)]
            have ht := Real.add_one_le_exp (-((z/ell)^2))
            simp only [div_pow] at ht ⊢
            linarith
  
    intro d hd hdmax
    let l : ℝ := (d^4)⁻¹
    let Al : ℝ → ℝ := fun z => A (z/l)
    let v : Fin 5 → ℝ → ℝ := ![fun z => (d^2)⁻¹*|deriv Al z|,fun z => |H z|,
      Ds,fun z => z^2*|H z|,fun z => |B z| *Vs z]
    let beta : Fin 5 → ℝ := ![(∫ z : ℝ, (deriv A z)^2),(∫ z : ℝ, (H z)^2),
      (∫ z : ℝ, (Ds z)^2),(∫ z : ℝ, (z^2*H z)^2),(∫ z : ℝ, (B z*Vs z)^2)]
    change ∀ i : Fin 5, (∀ z : ℝ, 0 ≤ v i z) ∧
      MeasureTheory.MemLp (v i) 2 MeasureTheory.volume ∧
      (∫ z : ℝ, (v i z)^2)=beta i ∧ 0 ≤ beta i
    have Vspos (z : ℝ) : 0 ≤ Vs z := by dsimp only [Vs]; positivity
    have Dspos (z : ℝ) : 0 ≤ Ds z := by dsimp only [Ds]; positivity
    have hl : 0 < l := inv_pos.mpr (pow_pos hd 4)
    obtain ⟨AlDer,mAl,AlSq,AlSmall⟩ := scaled l hl
    have mZs : ∀ i : Fin 5, MeasureTheory.MemLp (v i) 2 MeasureTheory.volume := by
      intro i
      fin_cases i
      · simpa only [v,Real.norm_eq_abs] using! mAl.norm.const_mul ((d^2)⁻¹)
      · simpa only [v,Real.norm_eq_abs] using! mH.norm
      · exact mD
      · simpa only [v,ZH,Real.norm_eq_abs,abs_mul,abs_pow,sq_abs] using! mZ.norm
      · have he (z : ℝ) : |BV z|=|B z| *Vs z := by dsimp only [BV]; rw [abs_mul,abs_of_nonneg (Vspos z)]
        simpa only [v,Real.norm_eq_abs,he] using! mQ.norm
    have vpos (i : Fin 5) (z : ℝ) : 0 ≤ v i z := by
      fin_cases i <;> simp [v,Ds,Vs] <;> positivity
    have vBudget (i : Fin 5) : (∫ z : ℝ, (v i z)^2)=beta i := by
      fin_cases i
      · change (∫ z : ℝ, ((d^2)⁻¹*|deriv Al z|)^2)=(∫ z : ℝ, (deriv A z)^2)
        simp only [mul_pow,sq_abs]
        rw [MeasureTheory.integral_const_mul,AlSq]
        dsimp only [l]
        field_simp <;> ring
      · change (∫ z : ℝ, |H z|^2)=_
        simp only [sq_abs]
        rfl
      · rfl
      · change (∫ z : ℝ, (z^2*|H z|)^2)=(∫ z : ℝ, (z^2*H z)^2)
        simp only [mul_pow,sq_abs]
      · change (∫ z : ℝ, (|B z| *Vs z)^2)=(∫ z : ℝ, (B z*Vs z)^2)
        simp only [mul_pow,sq_abs]
    have betaPos (i : Fin 5) : 0 ≤ beta i := by
      fin_cases i <;> simp [beta] <;> exact MeasureTheory.integral_nonneg (fun z => sq_nonneg _)
    intro i
    exact ⟨vpos i,mZs i,vBudget i,betaPos i⟩
end BRKWorkspace
