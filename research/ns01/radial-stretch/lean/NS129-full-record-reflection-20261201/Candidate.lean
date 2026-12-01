import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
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
    ∀ F : ℝ → ℝ → ℝ, Valid F →
    Valid (R F) ∧ energy (R F)=energy F ∧ N (R F)=N F ∧
    Pi (R F)=Pi F ∧ PiQ (R F)=PiQ F ∧ T (R F)= -T F ∧
    (∀ eps K : ℝ, D eps (R F)=D eps F ∧ C eps (R F)= -C eps F ∧
     (Budget eps K (R F) ↔ Budget eps K F)) ∧
    (∀ eps : ℝ, ∀ G : Rec → ℝ,
     |C eps F| ≤ max (|C eps F-G (Pi F)|) (|C eps (R F)-G (Pi (R F))|)) ∧
    (∀ eps : ℝ, ∀ G : RecQ → ℝ,
     |C eps F| ≤ max (|C eps F-G (PiQ F)|) (|C eps (R F)-G (PiQ (R F))|))
    intro hbr hbz F hValid
    rcases hValid with ⟨hf,hJ,hjr,hjz,hsw,hgam,hL1⟩
    let RN : (ℝ×ℝ) → (ℝ×ℝ) := fun x => (x.1,-x.2)
    let Ne : (ℝ×ℝ) ≃ᵐ (ℝ×ℝ) := (MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.neg ℝ)
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
    have mpN : MeasureTheory.MeasurePreserving Ne mu mu :=
     (MeasureTheory.MeasurePreserving.id radial).prod (MeasureTheory.Measure.measurePreserving_neg MeasureTheory.volume)
    have ne (x : ℝ×ℝ) : Ne x=RN x := rfl
    have iso (p : ENNReal) (g : (ℝ×ℝ) → ℝ) (hg : MeasureTheory.MemLp g p mu) :
     MeasureTheory.MemLp (fun x => g (RN x)) p mu ∧
     MeasureTheory.eLpNorm (fun x => g (RN x)) p mu=MeasureTheory.eLpNorm g p mu := by
     constructor
     · simpa only [Function.comp_def,ne] using hg.comp_measurePreserving mpN
     · simpa only [Function.comp_def,ne] using MeasureTheory.eLpNorm_comp_measurePreserving (p:=p) hg.aestronglyMeasurable mpN
    have normR (g : ℝ → ℝ → ℝ) (hg : MeasureTheory.MemLp (fun x : ℝ×ℝ => g x.1 x.2) 2 mu) :
     n2 (R g)=n2 g := by
     exact congrArg ENNReal.toReal (iso 2 (fun x => g x.1 x.2) hg).2
    have normNeg (g : ℝ → ℝ → ℝ) : n2 (fun r z => -g r z)=n2 g := by
     dsimp only [n2]
     change (MeasureTheory.eLpNorm (-(fun x : ℝ×ℝ => g x.1 x.2)) 2 mu).toReal=_
     rw [MeasureTheory.eLpNorm_neg]
    have Jpoint (r z : ℝ) : J (R F) r z= -J F r (-z) := ((componentD.2 F).1 r z).1
    have jrpoint (r z : ℝ) : jr (R F) r z= -jr F r (-z) := ((componentD.2 F).1 r z).2.1
    have jzpoint (r z : ℝ) : jz (R F) r z=jz F r (-z) := ((componentD.2 F).1 r z).2.2
    have Jeq : J (R F)=(fun r z => -J F r (-z)) := by funext r z; exact Jpoint r z
    have jreq : jr (R F)=(fun r z => -jr F r (-z)) := by funext r z; exact jrpoint r z
    have jzeq : jz (R F)=R (jz F) := by funext r z; exact jzpoint r z
    have hnormJ : n2 (J (R F))=n2 (J F) := by
     rw [Jeq]
     exact (normNeg (R (J F))).trans (normR (J F) hJ)
    have hnormjr : n2 (jr (R F))=n2 (jr F) := by
     rw [jreq]
     exact (normNeg (R (jr F))).trans (normR (jr F) hjr)
    have hnormjz : n2 (jz (R F))=n2 (jz F) := by rw [jzeq]; exact normR (jz F) hjz
    have hnormF : n2 (R F)=n2 F := normR F hf
    have hM : M (R F)=M F := congrArg ENNReal.toReal (iso ⊤ (fun x => x.1^2*F x.1 x.2) hgam).2
    have hlam : lam (R F)=lam F := by dsimp only [lam]; rw [hnormF,hnormJ]
    have hswR : MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*R F x.1 x.2) 2 mu := (iso 2 (fun x => x.1*F x.1 x.2) hsw).1
    have hvalidR : Valid (R F) := by
     refine ⟨(iso 2 (fun x => F x.1 x.2) hf).1,?_,?_,?_,hswR,(iso ⊤ (fun x => x.1^2*F x.1 x.2) hgam).1,?_⟩
     · have he : (fun x : ℝ×ℝ => J (R F) x.1 x.2)=-(fun x : ℝ×ℝ => J F x.1 (-x.2)) := by funext x; exact Jpoint x.1 x.2
       rw [he]; exact (iso 2 (fun x => J F x.1 x.2) hJ).1.neg
     · have he : (fun x : ℝ×ℝ => jr (R F) x.1 x.2)=-(fun x : ℝ×ℝ => jr F x.1 (-x.2)) := by funext x; exact jrpoint x.1 x.2
       rw [he]; exact (iso 2 (fun x => jr F x.1 x.2) hjr).1.neg
     · rw [jzeq]; exact (iso 2 (fun x => jz F x.1 x.2) hjz).1
     · intro r
       have hx : MeasureTheory.MeasurePreserving (MeasurableEquiv.neg ℝ) MeasureTheory.volume MeasureTheory.volume :=
         MeasureTheory.Measure.measurePreserving_neg MeasureTheory.volume
       exact (hx.integrable_comp_emb (MeasurableEquiv.neg ℝ).measurableEmbedding).2 (hL1 r)
    have energySplit (G : ℝ → ℝ → ℝ) (hG : MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*G x.1 x.2) 2 mu) :
     energy G=(∫ x : ℝ×ℝ, (br x.1 x.2)^2+(bz x.1 x.2)^2 ∂mu)+
     (∫ x : ℝ×ℝ, (x.1*G x.1 x.2)^2 ∂mu) := by
     dsimp only [energy]
     calc
      _ = ∫ x : ℝ×ℝ, ((br x.1 x.2)^2+(bz x.1 x.2)^2)+(x.1*G x.1 x.2)^2 ∂mu := by
       apply MeasureTheory.integral_congr_ae
       filter_upwards [] with x
       simp only [velocity,Fin.sum_univ_succ,Matrix.cons_val_zero,Matrix.cons_val_succ,Fin.sum_univ_zero]
       ring
      _ = _ := MeasureTheory.integral_add (hbr.integrable_sq.add hbz.integrable_sq) hG.integrable_sq
    have hEnergy : energy (R F)=energy F := by
     rw [energySplit (R F) hswR,energySplit F hsw]
     apply congrArg (fun a : ℝ => (∫ x : ℝ×ℝ, (br x.1 x.2)^2+(bz x.1 x.2)^2 ∂mu)+a)
     exact (componentI.1 (fun x : ℝ×ℝ => (x.1*F x.1 x.2)^2)).1
    have hM1 : M1 (R F)=M1 F := by dsimp only [M1]; rw [hM,hEnergy]
    have hM0 : M0 (R F)=M0 F := by dsimp only [M0]; rw [hnormJ,hM1]
    have hN : N (R F)=N F := by dsimp only [N]; rw [hEnergy,hM,hM0,hM1,hlam,hnormjr,hnormjz]
    have hW : W (R F)=W F := by
     funext r
     exact congrArg sSup ((componentD.2 F).2.2.1 r)
    have hHat : (fun r : {r : ℝ // 0 ≤ r} => fun k : ℝ => ‖FT (R F) r.val k‖)=
     (fun r : {r : ℝ // 0 ≤ r} => fun k : ℝ => ‖FT F r.val k‖) := by
     funext r k
     exact ((componentF (F r.val) (hL1 r.val)).1 k).2.2
    have hPi : Pi (R F)=Pi F := by
     dsimp only [Pi]
     rw [hW,hHat,hN]
    have hP (r z : ℝ) : P r (-z)= -P r z := (componentD.1 rho r z).2.2.2
    have hV (r z : ℝ) : V r (-z)=V r z := (componentD.1 rho r z).2.2.1
    have hT : T (R F)= -T F := (componentI.2.2 F P V hP hV).1
    have hQ (radius : ℝ) : Q radius (R F)=Q radius F := (componentI.2.2 F P V hP hV).2 radius
    have hPiQ : PiQ (R F)=PiQ F := by
     dsimp only [PiQ]
     rw [hPi]
     exact congrArg (fun a => (Pi F,a)) (funext (fun radius => hQ radius.val))
    have hD (eps : ℝ) : D eps (R F)=D eps F := by dsimp only [D]; rw [hnormjr,hnormjz]
    have hC (eps : ℝ) : C eps (R F)= -C eps F := by
     dsimp only [C]
     rw [hT,hD,neg_div]
    have hBudget (eps K : ℝ) : Budget eps K (R F) ↔ Budget eps K F := by
     dsimp only [Budget]
     rw [hM,hlam,hD]
     have hs : (∀ r z : ℝ, (1/2:ℝ)<r → R F r z=0) ↔ (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) := by
      constructor
      · intro h r z hr
        simpa only [R,neg_neg] using h r (-z) hr
      · intro h r z hr
        exact h r (-z) hr
     rw [hs]
    have pairBound (a b t : ℝ) (hb : b= -a) : |a| ≤ max |a-t| |b-t| := by
     have ht : |a-b| ≤ |a-t|+|b-t| := by
      calc
       _ = |(a-t)-(b-t)| := by apply congrArg abs; ring
       _ ≤ _ := abs_sub _ _
     have hm1 := le_max_left |a-t| |b-t|
     have hm2 := le_max_right |a-t| |b-t|
     have he : |a-b|=2*|a| := by rw [hb,sub_neg_eq_add,← two_mul,abs_mul]; norm_num
     rw [he] at ht
     linarith only [ht,hm1,hm2]
    refine ⟨hvalidR,hEnergy,hN,hPi,hPiQ,hT,?_,?_,?_⟩
    · intro eps K
      exact ⟨hD eps,hC eps,hBudget eps K⟩
    · intro eps G
      rw [hPi]
      exact pairBound (C eps F) (C eps (R F)) (G (Pi F)) (hC eps)
    · intro eps G
      rw [hPiQ]
      exact pairBound (C eps F) (C eps (R F)) (G (PiQ F)) (hC eps)
end BRKWorkspace
