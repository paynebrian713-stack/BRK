import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have componentD : (let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
  let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
  let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
  let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
  (∀ rho : ℝ → ℝ,
   let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
   let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
   let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
   ∀ r z : ℝ, y r (-z)=y r z ∧ U r (-z)= -U r z ∧
   V r (-z)=V r z ∧ deriv (fun t : ℝ => U t (-z)) r= -deriv (fun t : ℝ => U t z) r) ∧
  (∀ F : ℝ → ℝ → ℝ,
   (∀ r z : ℝ, J (fun r z => F r (-z)) r z= -J F r (-z) ∧
   jr (fun r z => F r (-z)) r z= -jr F r (-z) ∧
   jz (fun r z => F r (-z)) r z=jz F r (-z)) ∧
   (∀ L r z : ℝ, J (fun r z => F r (z-L)) r z=J F r (z-L) ∧
   jr (fun r z => F r (z-L)) r z=jr F r (z-L) ∧
   jz (fun r z => F r (z-L)) r z=jz F r (z-L)) ∧
   (∀ r : ℝ, Set.range (fun z : ℝ => |r^2*F r (-z)|)=Set.range (fun z : ℝ => |r^2*F r z|)) ∧
   (∀ L r : ℝ, Set.range (fun z : ℝ => |r^2*F r (z-L)|)=Set.range (fun z : ℝ => |r^2*F r z|)))
  ) := by
    as_aux_lemma =>
      let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
      let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
      let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
      let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
      let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
      change (∀ rho : ℝ → ℝ,
       let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
       let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
       let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
       ∀ r z : ℝ, y r (-z)=y r z ∧ U r (-z)= -U r z ∧
       V r (-z)=V r z ∧ deriv (fun t : ℝ => U t (-z)) r= -deriv (fun t : ℝ => U t z) r) ∧
      (∀ F : ℝ → ℝ → ℝ,
       (∀ r z : ℝ, J (fun r z => F r (-z)) r z= -J F r (-z) ∧
       jr (fun r z => F r (-z)) r z= -jr F r (-z) ∧
       jz (fun r z => F r (-z)) r z=jz F r (-z)) ∧
       (∀ L r z : ℝ, J (fun r z => F r (z-L)) r z=J F r (z-L) ∧
       jr (fun r z => F r (z-L)) r z=jr F r (z-L) ∧
       jz (fun r z => F r (z-L)) r z=jz F r (z-L)) ∧
       (∀ r : ℝ, Set.range (fun z : ℝ => |r^2*F r (-z)|)=Set.range (fun z : ℝ => |r^2*F r z|)) ∧
       (∀ L r : ℝ, Set.range (fun z : ℝ => |r^2*F r (z-L)|)=Set.range (fun z : ℝ => |r^2*F r z|)))
      have qeven (s z : ℝ) : q s (-z)=q s z := by
        dsimp only [q]
        have hw : (((s:ℂ)+((-z:ℝ):ℂ)*Complex.I)^2)=(starRingEnd ℂ) (((s:ℂ)+(z:ℂ)*Complex.I)^2) := by
          simp only [map_pow,map_add,map_mul,Complex.conj_ofReal,Complex.conj_I,Complex.ofReal_neg]
          ring
        rw [hw,Complex.exp_conj]
        simp only [Complex.conj_re]
      have yeven (r z : ℝ) : Y r (-z)=Y r z := by
        dsimp only [Y]
        apply congrArg (fun v : ℝ => (2/Real.pi)*v)
        apply intervalIntegral.integral_congr
        intro theta _
        change (Real.sin theta)^2*q (r*Real.cos theta) (-z)=(Real.sin theta)^2*q (r*Real.cos theta) z
        rw [qeven]
      have evenDeriv (f : ℝ → ℝ) (hf : ∀ z, f (-z)=f z) (z : ℝ) : deriv f (-z)= -deriv f z := by
        have he : (fun z => f (-z))=f := funext hf
        have hh := deriv_comp_neg (f:=f) (x:=z)
        rw [he] at hh
        linarith only [hh]
      have oddDeriv (f : ℝ → ℝ) (hf : ∀ z, f (-z)= -f z) (z : ℝ) : deriv f (-z)=deriv f z := by
        have he : (fun z => f (-z))=(fun z => -f z) := funext hf
        have hh := deriv_comp_neg (f:=f) (x:=z)
        rw [he] at hh
        change deriv (-f) z = -deriv f (-z) at hh
        rw [deriv.neg] at hh
        linarith only [hh]
      refine ⟨?_,?_⟩
      · intro rho
        dsimp only
        let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
        let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
        let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
        change ∀ r z : ℝ, y r (-z)=y r z ∧ U r (-z)= -U r z ∧ V r (-z)=V r z ∧ _
        have hy (r z : ℝ) : y r (-z)=y r z := by dsimp only [y]; rw [yeven]
        have hu (r z : ℝ) : U r (-z)= -U r z := by
          dsimp only [U]
          rw [evenDeriv (y r) (hy r) z]
          all_goals ring
        intro r z
        refine ⟨hy r z,hu r z,oddDeriv (U r) (hu r) z,?_⟩
        have he : (fun t : ℝ => U t (-z))=(fun t => -U t z) := funext (fun t => hu t z)
        rw [he]
        change deriv (-(fun t : ℝ => U t z)) r = _
        exact deriv.neg
      · intro F
        have hR (r z : ℝ) : J (fun r z => F r (-z)) r z= -J F r (-z) := by
          dsimp only [J]
          rw [deriv_comp_neg]
          all_goals ring
        have hS (L r z : ℝ) : J (fun r z => F r (z-L)) r z=J F r (z-L) := by
          dsimp only [J]
          rw [deriv_comp_sub_const]
        refine ⟨?_,?_,?_,?_⟩
        · intro r z
          refine ⟨hR r z,?_,?_⟩
          · have he : (fun t : ℝ => J (fun r z => F r (-z)) t z)=(fun t => -J F t (-z)) := funext (fun t => hR t z)
            dsimp only [jr]
            rw [he]
            change deriv (-(fun t : ℝ => J F t (-z))) r = _
            exact deriv.neg
          · have he : J (fun r z => F r (-z)) r=(fun z => -J F r (-z)) := funext (hR r)
            dsimp only [jz]
            rw [he]
            change deriv (-(fun t : ℝ => J F r (-t))) z = _
            rw [deriv.neg,deriv_comp_neg]
            ring
        · intro L r z
          refine ⟨hS L r z,?_,?_⟩
          · have he : (fun t : ℝ => J (fun r z => F r (z-L)) t z)=(fun t => J F t (z-L)) := funext (fun t => hS L t z)
            dsimp only [jr]
            rw [he]
          · have he : J (fun r z => F r (z-L)) r=(fun z => J F r (z-L)) := funext (hS L r)
            dsimp only [jz]
            rw [he,deriv_comp_sub_const]
        · intro r
          ext v
          constructor
          · rintro ⟨z,hz⟩
            exact ⟨-z,hz⟩
          · rintro ⟨z,hz⟩
            refine ⟨-z,?_⟩
            simpa only [neg_neg] using hz
        · intro L r
          ext v
          constructor
          · rintro ⟨z,hz⟩
            exact ⟨z-L,hz⟩
          · rintro ⟨z,hz⟩
            refine ⟨z+L,?_⟩
            simpa only [add_sub_cancel_right] using hz
  have componentF : (let phase : ℝ → ℝ → ℂ := fun k z => Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)
  let FT : (ℝ → ℝ) → ℝ → ℂ := fun f k =>
   (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, phase k z*(f z:ℂ))
  ∀ f : ℝ → ℝ, MeasureTheory.Integrable f MeasureTheory.volume →
  (∀ k : ℝ, FT (fun z => f (-z)) k=FT f (-k) ∧
   FT (fun z => f (-z)) k=(starRingEnd ℂ) (FT f k) ∧
   ‖FT (fun z => f (-z)) k‖=‖FT f k‖) ∧
  (∀ L k : ℝ, FT (fun z => f (z-L)) k=phase k L*FT f k ∧
   ‖FT (fun z => f (z-L)) k‖=‖FT f k‖)
  ) := by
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
  have componentI : (let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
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
  (∀ f : (ℝ×ℝ) → ℝ,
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
  ) := by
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
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
  let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
  let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
  let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
  let R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)
  let Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)
  let n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal
  let FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>
   (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))
  let W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))
  let M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal
  let lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))
  let Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>
   MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧
   MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧
   MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧
   MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧
   MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧
   MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧
   (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)
  change ∀ rho : ℝ → ℝ, _
  intro rho
  let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
  let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
  let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
  let P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r
  let br : ℝ → ℝ → ℝ := fun r z => r*U r z
  let bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r
  let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else
   -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+
     (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)
  let Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z
  let velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]
  let energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu
  let M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)
  let M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3
  let N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>
   ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]
  let Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×
   ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)
  let Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>
   (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)
  let T : (ℝ → ℝ → ℝ) → ℝ := fun F =>
   ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
  let Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>
   ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
  let RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)
  let PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)
  let D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz
  let C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F
  let Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>
   (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧
   (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧
   M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F
  change MeasureTheory.MemLp (fun x : ℝ×ℝ => br x.1 x.2) 2 mu →
  MeasureTheory.MemLp (fun x : ℝ×ℝ => bz x.1 x.2) 2 mu →
  ∀ F : ℝ → ℝ → ℝ, Valid F → ∀ L : ℝ,
  Valid (Tau L F) ∧
  MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3, (velocity (Tau L F) x.1 x.2 i)^2) mu ∧
  energy (Tau L F)=energy F ∧ N (Tau L F)=N F ∧ Pi (Tau L F)=Pi F ∧
  (∀ eps K : ℝ, D eps (Tau L F)=D eps F ∧ (Budget eps K (Tau L F) ↔ Budget eps K F)) ∧
  T (Tau L F)=(∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 (x.2+L)-jr F x.1 x.2*V x.1 (x.2+L)) ∂mu) ∧
  (∀ radius : ℝ, Q radius (Tau L F)=(∫ x : ℝ×ℝ, if x.1<radius then ((x.1*F x.1 x.2)*V x.1 (x.2+L))^2 else 0 ∂mu))
  
  intro hbr hbz F hValid L
  rcases hValid with ⟨hf,hJ,hjr,hjz,hsw,hgam,hL1⟩
  let SN : (ℝ×ℝ) → (ℝ×ℝ) := fun x => (x.1,x.2-L)
  let Se : (ℝ×ℝ) ≃ᵐ (ℝ×ℝ) := (MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.addRight (-L))
  letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
  have mpS : MeasureTheory.MeasurePreserving Se mu mu :=
   (MeasureTheory.MeasurePreserving.id radial).prod (MeasureTheory.measurePreserving_add_right MeasureTheory.volume (-L))
  have se (x : ℝ×ℝ) : Se x=SN x := by simp only [Se,SN,sub_eq_add_neg];rfl
  have iso (p : ENNReal) (g : (ℝ×ℝ) → ℝ) (hg : MeasureTheory.MemLp g p mu) :
   MeasureTheory.MemLp (fun x => g (SN x)) p mu ∧
   MeasureTheory.eLpNorm (fun x => g (SN x)) p mu=MeasureTheory.eLpNorm g p mu := by
   constructor
   · simpa only [Function.comp_def,se] using hg.comp_measurePreserving mpS
   · simpa only [Function.comp_def,se] using MeasureTheory.eLpNorm_comp_measurePreserving (p:=p) hg.aestronglyMeasurable mpS
  have normS (g : ℝ → ℝ → ℝ) (hg : MeasureTheory.MemLp (fun x : ℝ×ℝ => g x.1 x.2) 2 mu) :
   n2 (Tau L g)=n2 g := congrArg ENNReal.toReal (iso 2 (fun x => g x.1 x.2) hg).2
  have Jpoint (r z : ℝ) : J (Tau L F) r z=J F r (z-L) := ((componentD.2 F).2.1 L r z).1
  have jrpoint (r z : ℝ) : jr (Tau L F) r z=jr F r (z-L) := ((componentD.2 F).2.1 L r z).2.1
  have jzpoint (r z : ℝ) : jz (Tau L F) r z=jz F r (z-L) := ((componentD.2 F).2.1 L r z).2.2
  have Jeq : J (Tau L F)=Tau L (J F) := by funext r z;exact Jpoint r z
  have jreq : jr (Tau L F)=Tau L (jr F) := by funext r z;exact jrpoint r z
  have jzeq : jz (Tau L F)=Tau L (jz F) := by funext r z;exact jzpoint r z
  have hnormJ : n2 (J (Tau L F))=n2 (J F) := by rw [Jeq];exact normS (J F) hJ
  have hnormjr : n2 (jr (Tau L F))=n2 (jr F) := by rw [jreq];exact normS (jr F) hjr
  have hnormjz : n2 (jz (Tau L F))=n2 (jz F) := by rw [jzeq];exact normS (jz F) hjz
  have hnormF : n2 (Tau L F)=n2 F := normS F hf
  have hM : M (Tau L F)=M F := congrArg ENNReal.toReal (iso ⊤ (fun x => x.1^2*F x.1 x.2) hgam).2
  have hlam : lam (Tau L F)=lam F := by dsimp only [lam];rw [hnormF,hnormJ]
  have hswS : MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*Tau L F x.1 x.2) 2 mu := (iso 2 (fun x => x.1*F x.1 x.2) hsw).1
  have hvalidS : Valid (Tau L F) := by
   refine ⟨(iso 2 (fun x => F x.1 x.2) hf).1,?_,?_,?_,hswS,(iso ⊤ (fun x => x.1^2*F x.1 x.2) hgam).1,?_⟩
   · rw [Jeq];exact (iso 2 (fun x => J F x.1 x.2) hJ).1
   · rw [jreq];exact (iso 2 (fun x => jr F x.1 x.2) hjr).1
   · rw [jzeq];exact (iso 2 (fun x => jz F x.1 x.2) hjz).1
   · intro r
     have hx : MeasureTheory.MeasurePreserving (MeasurableEquiv.addRight (-L)) MeasureTheory.volume MeasureTheory.volume :=
      MeasureTheory.measurePreserving_add_right MeasureTheory.volume (-L)
     have hi := (hx.integrable_comp_emb (MeasurableEquiv.addRight (-L)).measurableEmbedding).2 (hL1 r)
     change MeasureTheory.Integrable (fun z : ℝ => F r (z+(-L))) MeasureTheory.volume at hi
     simpa only [Tau,sub_eq_add_neg] using hi
  have energyPoint (G : ℝ → ℝ → ℝ) (x : ℝ×ℝ) :
   (∑ i : Fin 3,(velocity G x.1 x.2 i)^2)=((br x.1 x.2)^2+(bz x.1 x.2)^2)+(x.1*G x.1 x.2)^2 := by
   simp only [velocity,Fin.sum_univ_succ,Matrix.cons_val_zero,Matrix.cons_val_succ,Fin.sum_univ_zero]
   ring
  have energyInt (G : ℝ → ℝ → ℝ) (hG : MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*G x.1 x.2) 2 mu) :
   MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity G x.1 x.2 i)^2) mu :=
   ((hbr.integrable_sq.add hbz.integrable_sq).add hG.integrable_sq).congr (Filter.Eventually.of_forall (fun x => (energyPoint G x).symm))
  have energySplit (G : ℝ → ℝ → ℝ) (hG : MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*G x.1 x.2) 2 mu) :
   energy G=(∫ x : ℝ×ℝ,(br x.1 x.2)^2+(bz x.1 x.2)^2 ∂mu)+(∫ x : ℝ×ℝ,(x.1*G x.1 x.2)^2 ∂mu) := by
   dsimp only [energy]
   rw [show (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity G x.1 x.2 i)^2)=
    (fun x : ℝ×ℝ => ((br x.1 x.2)^2+(bz x.1 x.2)^2)+(x.1*G x.1 x.2)^2) from funext (energyPoint G)]
   exact MeasureTheory.integral_add (hbr.integrable_sq.add hbz.integrable_sq) hG.integrable_sq
  have hEnergy : energy (Tau L F)=energy F := by
   rw [energySplit (Tau L F) hswS,energySplit F hsw]
   apply congrArg (fun a : ℝ => (∫ x : ℝ×ℝ,(br x.1 x.2)^2+(bz x.1 x.2)^2 ∂mu)+a)
   exact ((componentI.1 (fun x : ℝ×ℝ => (x.1*F x.1 x.2)^2)).2 L)
  have hM1 : M1 (Tau L F)=M1 F := by dsimp only [M1];rw [hM,hEnergy]
  have hM0 : M0 (Tau L F)=M0 F := by dsimp only [M0];rw [hnormJ,hM1]
  have hN : N (Tau L F)=N F := by dsimp only [N];rw [hEnergy,hM,hM0,hM1,hlam,hnormjr,hnormjz]
  have hW : W (Tau L F)=W F := by
   funext r
   exact congrArg sSup ((componentD.2 F).2.2.2 L r)
  have hHat : (fun r : {r : ℝ // 0≤r} => fun k : ℝ => ‖FT (Tau L F) r.val k‖)=
   (fun r : {r : ℝ // 0≤r} => fun k : ℝ => ‖FT F r.val k‖) := by
   funext r k
   exact ((componentF (F r.val) (hL1 r.val)).2 L k).2
  have hPi : Pi (Tau L F)=Pi F := by dsimp only [Pi];rw [hW,hHat,hN]
  have hD (eps : ℝ) : D eps (Tau L F)=D eps F := by dsimp only [D];rw [hnormjr,hnormjz]
  have hBudget (eps K : ℝ) : Budget eps K (Tau L F) ↔ Budget eps K F := by
   dsimp only [Budget]
   rw [hM,hlam,hD]
   have hs : (∀ r z : ℝ,(1/2:ℝ)<r → Tau L F r z=0) ↔ (∀ r z : ℝ,(1/2:ℝ)<r → F r z=0) := by
    constructor
    · intro h r z hr
      simpa only [Tau,add_sub_cancel_right] using h r (z+L) hr
    · intro h r z hr
      exact h r (z-L) hr
   rw [hs]
  have intShift (G : (ℝ×ℝ) → ℝ) (t : ℝ) :
   (∫ x : ℝ×ℝ,G (x.1,x.2+t) ∂mu)=(∫ x : ℝ×ℝ,G x ∂mu) := by
   have hh := (componentI.1 G).2 (-t)
   change (∫ x : ℝ×ℝ,G (x.1,x.2-(-t)) ∂mu)=(∫ x : ℝ×ℝ,G x ∂mu) at hh
   simpa only [sub_neg_eq_add] using hh
  refine ⟨hvalidS,energyInt (Tau L F) hswS,hEnergy,hN,hPi,(fun eps K => ⟨hD eps,hBudget eps K⟩),?_,?_⟩
  · dsimp only [T]
    calc
     _ = ∫ x : ℝ×ℝ,(x.1*Tau L F x.1 (x.2+L))*(jz (Tau L F) x.1 (x.2+L)*P x.1 (x.2+L)-jr (Tau L F) x.1 (x.2+L)*V x.1 (x.2+L)) ∂mu :=
      (intShift (fun x : ℝ×ℝ => (x.1*Tau L F x.1 x.2)*(jz (Tau L F) x.1 x.2*P x.1 x.2-jr (Tau L F) x.1 x.2*V x.1 x.2)) L).symm
     _ = _ := by
      apply MeasureTheory.integral_congr_ae
      filter_upwards [] with x
      rw [jzpoint,jrpoint]
      simp only [Tau,add_sub_cancel_right]
  · intro radius
    dsimp only [Q]
    calc
     _ = ∫ x : ℝ×ℝ,if x.1<radius then ((x.1*Tau L F x.1 (x.2+L))*V x.1 (x.2+L))^2 else 0 ∂mu :=
      (intShift (fun x : ℝ×ℝ => if x.1<radius then ((x.1*Tau L F x.1 x.2)*V x.1 x.2)^2 else 0) L).symm
     _ = _ := by
      apply MeasureTheory.integral_congr_ae
      filter_upwards [] with x
      simp only [Tau,add_sub_cancel_right]
end BRKWorkspace
