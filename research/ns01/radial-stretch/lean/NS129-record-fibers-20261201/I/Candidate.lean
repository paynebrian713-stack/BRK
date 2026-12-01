import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    let RN : (ℝ×ℝ) → (ℝ×ℝ) := fun x => (x.1,-x.2)
    let SN : ℝ → (ℝ×ℝ) → (ℝ×ℝ) := fun L x => (x.1,x.2-L)
    let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
    let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
    let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
    let T : (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → ℝ := fun F P V =>
     ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
    let Q : ℝ → (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → ℝ := fun R F V =>
     ∫ x : ℝ×ℝ, (if x.1<R then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
    change (∀ f : (ℝ×ℝ) → ℝ,
     (∫ x : ℝ×ℝ, f (RN x) ∂mu)=(∫ x : ℝ×ℝ, f x ∂mu) ∧
     (∀ L : ℝ, (∫ x : ℝ×ℝ, f (SN L x) ∂mu)=(∫ x : ℝ×ℝ, f x ∂mu))) ∧
    (∀ f : (ℝ×ℝ) → ℝ, MeasureTheory.MemLp f 2 mu →
     MeasureTheory.MemLp (fun x => f (RN x)) 2 mu ∧
     MeasureTheory.eLpNorm (fun x => f (RN x)) 2 mu=MeasureTheory.eLpNorm f 2 mu ∧
     (∀ L : ℝ, MeasureTheory.MemLp (fun x => f (SN L x)) 2 mu ∧
     MeasureTheory.eLpNorm (fun x => f (SN L x)) 2 mu=MeasureTheory.eLpNorm f 2 mu)) ∧
    (∀ F P V : ℝ → ℝ → ℝ,
     (∀ r z : ℝ, P r (-z)= -P r z) → (∀ r z : ℝ, V r (-z)=V r z) →
     T (fun r z => F r (-z)) P V= -T F P V ∧
     (∀ R : ℝ, Q R (fun r z => F r (-z)) V=Q R F V))
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
    let Ne : (ℝ×ℝ) ≃ᵐ (ℝ×ℝ) := (MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.neg ℝ)
    let Se (L : ℝ) : (ℝ×ℝ) ≃ᵐ (ℝ×ℝ) := (MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.addRight (-L))
    have mpN : MeasureTheory.MeasurePreserving Ne mu mu := by
      exact (MeasureTheory.MeasurePreserving.id radial).prod (MeasureTheory.Measure.measurePreserving_neg MeasureTheory.volume)
    have mpS (L : ℝ) : MeasureTheory.MeasurePreserving (Se L) mu mu := by
      exact (MeasureTheory.MeasurePreserving.id radial).prod (MeasureTheory.measurePreserving_add_right MeasureTheory.volume (-L))
    have ne (x : ℝ×ℝ) : Ne x=RN x := rfl
    have se (L : ℝ) (x : ℝ×ℝ) : Se L x=SN L x := by simp only [Se,SN,sub_eq_add_neg]; rfl
    have intN (f : (ℝ×ℝ) → ℝ) : (∫ x : ℝ×ℝ, f (RN x) ∂mu)=(∫ x : ℝ×ℝ, f x ∂mu) := by
      simpa only [ne] using mpN.integral_comp' f
    have intS (L : ℝ) (f : (ℝ×ℝ) → ℝ) : (∫ x : ℝ×ℝ, f (SN L x) ∂mu)=(∫ x : ℝ×ℝ, f x ∂mu) := by
      simpa only [se] using (mpS L).integral_comp' f
    refine ⟨fun f => ⟨intN f,fun L => intS L f⟩,?_,?_⟩
    · intro f hf
      have mn := hf.comp_measurePreserving mpN
      have en := MeasureTheory.eLpNorm_comp_measurePreserving (p := (2:ENNReal)) hf.aestronglyMeasurable mpN
      refine ⟨?_,?_,?_⟩
      · simpa only [Function.comp_def,ne] using mn
      · simpa only [Function.comp_def,ne] using en
      · intro L
        have ms := hf.comp_measurePreserving (mpS L)
        have es := MeasureTheory.eLpNorm_comp_measurePreserving (p := (2:ENNReal)) hf.aestronglyMeasurable (mpS L)
        constructor
        · simpa only [Function.comp_def,se] using ms
        · simpa only [Function.comp_def,se] using es
    · intro F P V hP hV
      have hJ (r z : ℝ) : J (fun r z => F r (-z)) r z= -J F r (-z) := by
        dsimp only [J]
        rw [deriv_comp_neg]
        all_goals ring
      have hjr (r z : ℝ) : jr (fun r z => F r (-z)) r z= -jr F r (-z) := by
        have he : (fun t : ℝ => J (fun r z => F r (-z)) t z)=(fun t => -J F t (-z)) := funext (fun t => hJ t z)
        dsimp only [jr]
        rw [he]
        change deriv (-(fun t : ℝ => J F t (-z))) r = _
        exact deriv.neg
      have hjz (r z : ℝ) : jz (fun r z => F r (-z)) r z=jz F r (-z) := by
        have he : J (fun r z => F r (-z)) r=(fun z => -J F r (-z)) := funext (hJ r)
        dsimp only [jz]
        rw [he]
        change deriv (-(fun t : ℝ => J F r (-t))) z = _
        rw [deriv.neg,deriv_comp_neg]
        ring
      constructor
      · dsimp only [T]
        calc
          _ = ∫ x : ℝ×ℝ, -((x.1*F x.1 (-x.2))*(jz F x.1 (-x.2)*P x.1 (-x.2)-jr F x.1 (-x.2)*V x.1 (-x.2))) ∂mu := by
            apply MeasureTheory.integral_congr_ae
            filter_upwards [] with x
            rw [hjr,hjz,hP,hV]
            ring
          _ = -(∫ x : ℝ×ℝ, (x.1*F x.1 (-x.2))*(jz F x.1 (-x.2)*P x.1 (-x.2)-jr F x.1 (-x.2)*V x.1 (-x.2)) ∂mu) := MeasureTheory.integral_neg _
          _ = _ := by
            congr 1
            exact intN (fun x => (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2))
      · intro R
        dsimp only [Q]
        calc
          _ = ∫ x : ℝ×ℝ, (if x.1<R then ((x.1*F x.1 (-x.2))*V x.1 (-x.2))^2 else 0) ∂mu := by
            apply MeasureTheory.integral_congr_ae
            filter_upwards [] with x
            rw [hV]
          _ = _ := intN (fun x => if x.1<R then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0)
end BRKWorkspace
