import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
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
end BRKWorkspace
