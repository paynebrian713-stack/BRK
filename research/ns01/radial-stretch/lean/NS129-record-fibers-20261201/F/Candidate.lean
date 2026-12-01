import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let phase : ℝ → ℝ → ℂ := fun k z => Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)
    let FT : (ℝ → ℝ) → ℝ → ℂ := fun f k =>
     (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, phase k z*(f z:ℂ))
    change ∀ f : ℝ → ℝ, MeasureTheory.Integrable f MeasureTheory.volume →
    (∀ k : ℝ, FT (fun z => f (-z)) k=FT f (-k) ∧
     FT (fun z => f (-z)) k=(starRingEnd ℂ) (FT f k) ∧
     ‖FT (fun z => f (-z)) k‖=‖FT f k‖) ∧
    (∀ L k : ℝ, FT (fun z => f (z-L)) k=phase k L*FT f k ∧
     ‖FT (fun z => f (z-L)) k‖=‖FT f k‖)
    have phaseN (k z : ℝ) : phase k (-z)=(starRingEnd ℂ) (phase k z) := by
      dsimp only [phase]
      rw [← Complex.exp_conj]
      apply congrArg Complex.exp
      simp only [map_mul,map_neg,Complex.conj_ofReal,Complex.conj_I,Complex.ofReal_neg,Complex.ofReal_mul]
      ring
    have phaseAdd (k z L : ℝ) : phase k (z+L)=phase k L*phase k z := by
      dsimp only [phase]
      rw [← Complex.exp_add]
      apply congrArg Complex.exp
      push_cast
      ring
    have phaseNorm (k z : ℝ) : ‖phase k z‖=1 := by
      exact Complex.norm_exp_ofReal_mul_I (-k*z)
    intro f hf
    have phaseFreq (k z : ℝ) : phase k (-z)=phase (-k) z := by
      dsimp only [phase]
      apply congrArg Complex.exp
      push_cast
      ring
    have reflection (k : ℝ) : FT (fun z => f (-z)) k=FT f (-k) := by
      dsimp only [FT]
      apply congrArg (fun v : ℂ => (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*v)
      calc
        _ = ∫ z : ℝ, phase k (-z)*(f z:ℂ) := by
          simpa only [neg_neg] using (MeasureTheory.integral_neg_eq_self (fun z : ℝ => phase k z*(f (-z):ℂ)) MeasureTheory.volume).symm
        _ = _ := by
          apply MeasureTheory.integral_congr_ae
          filter_upwards [] with z
          rw [phaseFreq]
    have conjugate (k : ℝ) : FT (fun z => f (-z)) k=(starRingEnd ℂ) (FT f k) := by
      dsimp only [FT]
      calc
        _ = (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, phase k (-z)*(f z:ℂ)) := by
          apply congrArg (fun v : ℂ => (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*v)
          simpa only [neg_neg] using (MeasureTheory.integral_neg_eq_self (fun z : ℝ => phase k z*(f (-z):ℂ)) MeasureTheory.volume).symm
        _ = (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, (starRingEnd ℂ) (phase k z*(f z:ℂ))) := by
          apply congrArg (fun v : ℂ => (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*v)
          apply MeasureTheory.integral_congr_ae
          filter_upwards [] with z
          rw [phaseN,map_mul,Complex.conj_ofReal]
        _ = (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*((starRingEnd ℂ) (∫ z : ℝ, phase k z*(f z:ℂ))) := by rw [integral_conj]
        _ = _ := by rw [map_mul,Complex.conj_ofReal]
    have translation (L k : ℝ) : FT (fun z => f (z-L)) k=phase k L*FT f k := by
      have hi := MeasureTheory.integral_add_right_eq_self (μ := MeasureTheory.volume) (fun z : ℝ => phase k z*(f (z-L):ℂ)) L
      have he : (fun z : ℝ => phase k (z+L)*(f ((z+L)-L):ℂ))=(fun z => phase k L*(phase k z*(f z:ℂ))) := by
        funext z
        rw [add_sub_cancel_right,phaseAdd]
        ring
      rw [he,MeasureTheory.integral_const_mul] at hi
      dsimp only [FT]
      rw [← hi]
      ring
    refine ⟨?_,?_⟩
    · intro k
      refine ⟨reflection k,conjugate k,?_⟩
      rw [conjugate]
      exact Complex.norm_conj _
    · intro L k
      refine ⟨translation L k,?_⟩
      rw [translation,norm_mul,phaseNorm,one_mul]
end BRKWorkspace
