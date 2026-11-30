import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    change ∀ p v : Fin 5 → ℝ → ℝ, _
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
    have pr_product_memLp  {p q : ℝ → ℝ} (hp : MeasureTheory.MemLp p 2 radial)
        (hq : MeasureTheory.MemLp q 2 MeasureTheory.volume) : MeasureTheory.MemLp (fun x : ℝ × ℝ => p x.1*q x.2) 2 mu := by
      apply (MeasureTheory.memLp_two_iff_integrable_sq
        ((hp.aestronglyMeasurable.comp_fst).mul (hq.aestronglyMeasurable.comp_snd))).2
      simpa only [Pi.mul_apply, mul_pow] using hp.integrable_sq.mul_prod hq.integrable_sq
  
    have pr_product_sq  {p q : ℝ → ℝ} :
        (∫ x : ℝ × ℝ, (p x.1*q x.2)^2 ∂mu) =
          (∫ r, (p r)^2 ∂radial)*(∫ z, (q z)^2) := by
      simp only [mu,mul_pow]
      exact MeasureTheory.integral_prod_mul (fun r => (p r)^2) (fun z => (q z)^2)
  
    have pr_norm_sq  {α : Type} [MeasurableSpace α] {μ : MeasureTheory.Measure α} {ff : α → ℝ}
        (hf : MeasureTheory.MemLp ff 2 μ) : ‖hf.toLp ff‖^2 = ∫ x, (ff x)^2 ∂μ := by
      rw [← real_inner_self_eq_norm_sq, MeasureTheory.L2.inner_def]
      apply MeasureTheory.integral_congr_ae
      filter_upwards [hf.coeFn_toLp] with x hx
      simp [hx, Real.norm_eq_abs, sq_abs]
  
    have pr_finite_sum_bound (p q : Fin 5 → ℝ → ℝ) (G : ℝ × ℝ → ℝ)
        (hp : ∀ i, MeasureTheory.MemLp (p i) 2 radial) (hq : ∀ i, MeasureTheory.MemLp (q i) 2 MeasureTheory.volume)
        (hp0 : ∀ i r, 0 ≤ p i r) (hq0 : ∀ i z, 0 ≤ q i z)
        (hG : MeasureTheory.AEStronglyMeasurable G mu)
        (hdom : ∀ᵐ x ∂mu, |G x| ≤ ∑ i, p i x.1*q i x.2) :
        MeasureTheory.MemLp G 2 mu ∧
        (∫ x, (G x)^2 ∂mu) ≤
          (5:ℝ)*∑ i, (∫ r : ℝ, (p i r)^2 ∂radial)*(∫ z : ℝ, (q i z)^2) := by
      have hfive (a b c d e : ℝ) : (a+b+c+d+e)^2 ≤ 5*(a^2+b^2+c^2+d^2+e^2) := by
        nlinarith only [sq_nonneg (a-b),sq_nonneg (a-c),sq_nonneg (a-d),sq_nonneg (a-e),
          sq_nonneg (b-c),sq_nonneg (b-d),sq_nonneg (b-e),sq_nonneg (c-d),sq_nonneg (c-e),sq_nonneg (d-e)]
      have hfin (t : Fin 5 → ℝ) : (∑ i, t i)^2 ≤ 5*∑ i, (t i)^2 := by
        simpa [Fin.sum_univ_succ,add_assoc]
          using hfive (t 0) (t 1) (t 2) (t 3) (t 4)
      have hi (i : Fin 5) : MeasureTheory.Integrable (fun x : ℝ × ℝ => (p i x.1*q i x.2)^2) mu :=
        (pr_product_memLp (hp i) (hq i)).integrable_sq
      have hs : MeasureTheory.Integrable (fun x : ℝ × ℝ =>
          (5:ℝ)*∑ i, (p i x.1*q i x.2)^2) mu :=
        (MeasureTheory.integrable_finsetSum _ (fun i _ => hi i)).const_mul _
      have hle : ∀ᵐ x ∂mu, (G x)^2 ≤ (5:ℝ)*∑ i, (p i x.1*q i x.2)^2 := by
        filter_upwards [hdom] with x hx
        have hnn : 0 ≤ ∑ i, p i x.1*q i x.2 :=
          Finset.sum_nonneg (fun i _ => mul_nonneg (hp0 i _) (hq0 i _))
        have hsq : (G x)^2 ≤ (∑ i, p i x.1*q i x.2)^2 := by
          simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg _) hnn).2 hx
        exact hsq.trans (hfin (fun i => p i x.1*q i x.2))
      have hgi : MeasureTheory.Integrable (fun x => (G x)^2) mu :=
        hs.mono_nonneg (hG.pow 2) (Filter.Eventually.of_forall (fun x => sq_nonneg (G x))) hle
      refine ⟨(MeasureTheory.memLp_two_iff_integrable_sq hG).2 hgi, ?_⟩
      calc
        (∫ x, (G x)^2 ∂mu) ≤
            ∫ x : ℝ × ℝ, (5:ℝ)*∑ i, (p i x.1*q i x.2)^2 ∂mu :=
          MeasureTheory.integral_mono_ae hgi hs hle
        _ = (5:ℝ)*∑ i, (∫ r : ℝ, (p i r)^2 ∂radial)*(∫ z : ℝ, (q i z)^2) := by
          rw [MeasureTheory.integral_const_mul, MeasureTheory.integral_finsetSum _ (fun i _ => hi i)]
          congr 1
          apply Finset.sum_congr rfl
          intro i _
          rw [pr_product_sq]
  
    intro p v G alpha beta mP mZs ppos vpos Gmeas domAE pBudget vBudget betaPos gamma R rawEq
    let C : ℝ := 5*∑ i : Fin 5, alpha i*beta i
    change ∃ mG : MeasureTheory.MemLp G 2 mu, ∃ mR : MeasureTheory.MemLp R 2 mu,
      (∫ x : ℝ×ℝ, (G x)^2 ∂mu) ≤ C ∧ ‖mG.toLp G‖^2 ≤ C ∧ ‖mR.toLp R‖^2 ≤ gamma^2*C
  
    obtain ⟨mG,boundG⟩ := pr_finite_sum_bound p v G mP mZs ppos vpos Gmeas domAE
    have boundC : (5:ℝ)*(∑ i : Fin 5,
        (∫ r : ℝ, (p i r)^2 ∂radial)*(∫ z : ℝ, (v i z)^2)) ≤ C := by
      calc
        _ = (5:ℝ)*(∑ i : Fin 5, (∫ r : ℝ, (p i r)^2 ∂radial)*beta i) := by simp only [vBudget]
        _ ≤ (5:ℝ)*(∑ i : Fin 5, alpha i*beta i) := mul_le_mul_of_nonneg_left
          (Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_right (pBudget i) (betaPos i))) (by norm_num)
        _ = C := rfl
    have bG : (∫ x : ℝ×ℝ, (G x)^2 ∂mu) ≤ C := boundG.trans boundC
    have hR : R=(fun x => gamma*G x) := funext rawEq
    have mR : MeasureTheory.MemLp R 2 mu := by
      rw [hR]
      exact mG.const_mul gamma
    refine ⟨mG,mR,bG,?_,?_⟩
    · rw [pr_norm_sq mG]
      exact bG
    · rw [pr_norm_sq mR]
      simp_rw [rawEq,mul_pow]
      rw [MeasureTheory.integral_const_mul]
      exact mul_le_mul_of_nonneg_left bG (sq_nonneg gamma)
end BRKWorkspace
