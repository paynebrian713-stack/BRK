import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro U
  dsimp only
  let D : SchwartzMap (ℝ×ℝ) ℂ → SchwartzMap (ℝ×ℝ) ℂ := fun G =>
    SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℂ (1,0) (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℂ G)
  let T : SchwartzMap (ℝ×ℝ) ℂ → ℝ → ℝ → ℂ := fun G xi r =>
    ∫ z : ℝ,Real.fourierChar (-inner ℝ z xi) • G (r,z)
  let N : ℕ := (MeasureTheory.volume : MeasureTheory.Measure ℝ).integrablePower
  let w : ℝ → ℝ := fun z => (1+‖z‖)^(-(N:ℝ))
  have iw : MeasureTheory.Integrable w := MeasureTheory.Measure.integrable_pow_neg_integrablePower MeasureTheory.volume
  have bound (G : SchwartzMap (ℝ×ℝ) ℂ) (k : ℕ) :
   ∃ C : ℝ,0≤C ∧ ∀ r z : ℝ,‖r‖^k*‖G (r,z)‖≤C*w z := by
   let C : ℝ := 2^(k+N)*(Finset.Iic (k+N,0)).sup (fun m => SchwartzMap.seminorm ℝ m.1 m.2) G
   have h (r z : ℝ) : (1+‖(r,z)‖)^(k+N)*‖G (r,z)‖≤C := by
    simpa only [C,norm_iteratedFDeriv_zero] using
     SchwartzMap.one_add_le_sup_seminorm_apply (𝕜:=ℝ) (m:=(k+N,0)) (k:=k+N) (n:=0) le_rfl le_rfl G (r,z)
   have cpos : 0≤C := (by positivity : 0≤(1+‖((0:ℝ),(0:ℝ))‖)^(k+N)*‖G (0,0)‖).trans (h 0 0)
   refine ⟨C,cpos,?_⟩
   intro r z
   have hr : ‖r‖≤1+‖(r,z)‖ := by
    exact (le_max_left ‖r‖ ‖z‖).trans (by simp [Prod.norm_def])
   have hz : 1+‖z‖≤1+‖(r,z)‖ := by simp only [Prod.norm_def];gcongr;exact le_max_right _ _
   have hp : (‖r‖^k*‖G (r,z)‖)*(1+‖z‖)^N≤C := by
    calc
     _ = (‖r‖^k*(1+‖z‖)^N)*‖G (r,z)‖ := by ring
     _ ≤ ((1+‖(r,z)‖)^k*(1+‖(r,z)‖)^N)*‖G (r,z)‖ := by gcongr
     _ = (1+‖(r,z)‖)^(k+N)*‖G (r,z)‖ := by rw [pow_add]
     _ ≤ C := h r z
   dsimp only [w]
   rw [Real.rpow_neg (by positivity),Real.rpow_natCast,←div_eq_mul_inv,le_div_iff₀ (by positivity)]
   exact hp
  have kernelCont (G : SchwartzMap (ℝ×ℝ) ℂ) (xi r : ℝ) :
   Continuous (fun z : ℝ => Real.fourierChar (-inner ℝ z xi) • G (r,z)) := by fun_prop
  have irow (G : SchwartzMap (ℝ×ℝ) ℂ) (xi r : ℝ) :
   MeasureTheory.Integrable (fun z : ℝ => Real.fourierChar (-inner ℝ z xi) • G (r,z)) := by
   obtain ⟨C,hC,h⟩ := bound G 0
   apply (iw.const_mul C).mono' (kernelCont G xi r).aestronglyMeasurable
   exact Filter.Eventually.of_forall (fun z => by simpa only [pow_zero,one_mul,Circle.norm_smul] using h r z)
  have drow (G : SchwartzMap (ℝ×ℝ) ℂ) (r z : ℝ) :
   HasDerivAt (fun s : ℝ => G (s,z)) (D G (r,z)) r := by
   have hp : HasDerivAt (fun s : ℝ => (s,z)) (1,0) r := (hasDerivAt_id r).prodMk (hasDerivAt_const r z)
   exact G.differentiableAt.hasFDerivAt.comp_hasDerivAt r hp
  have dT (G : SchwartzMap (ℝ×ℝ) ℂ) (xi r : ℝ) :
   HasDerivAt (T G xi) (T (D G) xi r) r := by
   obtain ⟨C,hC,h⟩ := bound (D G) 0
   have hd := hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (s:=Set.univ) (F:=fun s z : ℝ => Real.fourierChar (-inner ℝ z xi) • G (s,z))
    (F':=fun s z : ℝ => Real.fourierChar (-inner ℝ z xi) • D G (s,z))
    (bound:=fun z => C*w z) (x₀:=r) Filter.univ_mem
    (Filter.Eventually.of_forall fun s => (kernelCont G xi s).aestronglyMeasurable)
    (irow G xi r) (kernelCont (D G) xi r).aestronglyMeasurable
    (Filter.Eventually.of_forall fun z => by intro s hs;simpa only [Circle.norm_smul,pow_zero,one_mul] using h s z)
    (iw.const_mul C)
    (Filter.Eventually.of_forall fun z => by
     intro s hs
     have hh := (drow G s z).const_smul (Real.fourierChar (-inner ℝ z xi) : ℂ)
     change HasDerivAt (fun x : ℝ => (Real.fourierChar (-inner ℝ z xi):ℂ)*G (x,z))
      ((Real.fourierChar (-inner ℝ z xi):ℂ)*D G (s,z)) s at hh
     simpa only [Circle.smul_def,smul_eq_mul] using hh)
   exact hd.2
  have it (G : SchwartzMap (ℝ×ℝ) ℂ) (xi : ℝ) (n : ℕ) :
   iteratedDeriv n (T G xi)=T ((D^[n]) G) xi := by
   induction n with
   | zero => rfl
   | succ n ih =>
    rw [iteratedDeriv_succ,ih,Function.iterate_succ_apply']
    exact funext (fun r => (dT ((D^[n]) G) xi r).deriv)
  have smoothT (G : SchwartzMap (ℝ×ℝ) ℂ) (xi : ℝ) : ContDiff ℝ (↑(⊤:ℕ∞)) (T G xi) := by
   apply contDiff_of_differentiable_iteratedDeriv
   intro n hn
   rw [it]
   exact fun r => (dT ((D^[n]) G) xi r).differentiableAt
  have decayT (G : SchwartzMap (ℝ×ℝ) ℂ) (xi : ℝ) (k n : ℕ) :
   ∃ C : ℝ,∀ r : ℝ,‖r‖^k*‖iteratedFDeriv ℝ n (T G xi) r‖≤C := by
   obtain ⟨C,hC,h⟩ := bound ((D^[n]) G) k
   refine ⟨C*(∫ z : ℝ,w z),?_⟩
   intro r
   rw [norm_iteratedFDeriv_eq_norm_iteratedDeriv,it]
   have hi : MeasureTheory.Integrable (fun z : ℝ => ‖r‖^k*‖((D^[n]) G) (r,z)‖) := by
    have hh := (irow ((D^[n]) G) xi r).norm.const_mul (‖r‖^k)
    simpa only [Circle.norm_smul] using hh
   calc
    _ ≤ ‖r‖^k*(∫ z : ℝ,‖((D^[n]) G) (r,z)‖) := by
     gcongr
     exact (MeasureTheory.norm_integral_le_integral_norm _).trans_eq (by simp only [Circle.norm_smul])
    _ = ∫ z : ℝ,‖r‖^k*‖((D^[n]) G) (r,z)‖ := (MeasureTheory.integral_const_mul _ _).symm
    _ ≤ ∫ z : ℝ,C*w z := MeasureTheory.integral_mono hi (iw.const_mul C) (h r)
    _ = _ := MeasureTheory.integral_const_mul _ _
  let q : ℝ → SchwartzMap ℝ ℂ := fun xi => ⟨T U xi,smoothT U xi,decayT U xi⟩
  have sliceGrowth (r : ℝ) : (fun z : ℝ => (r,z)).HasTemperateGrowth := by
   have h := (Function.HasTemperateGrowth.const (E:=ℝ) (r,(0:ℝ))).add
    (ContinuousLinearMap.inr ℝ ℝ ℝ).hasTemperateGrowth
   have he : ((fun _ : ℝ => (r,(0:ℝ)))+(ContinuousLinearMap.inr ℝ ℝ ℝ : ℝ → ℝ×ℝ))=(fun z : ℝ => (r,z)) := by
    funext z
    simp
   rw [he] at h
   exact h
  have sliceBound (r : ℝ) : ∃ (k : ℕ) (C : ℝ),∀ z : ℝ,‖z‖≤C*(1+‖(r,z)‖)^k := by
   refine ⟨1,1,?_⟩
   intro z
   simp only [one_mul,pow_one,Prod.norm_def]
   exact (le_max_right ‖r‖ ‖z‖).trans (by linarith)
  let rows : ℝ → SchwartzMap ℝ ℂ := fun r => SchwartzMap.compCLM ℝ (sliceGrowth r) (sliceBound r) U
  have qr (xi r : ℝ) : deriv (q xi) r=T (D U) xi r := (dT U xi r).deriv
  have qrr (xi r : ℝ) : deriv (deriv (q xi)) r=T (D (D U)) xi r := by
   have he : deriv (q xi)=T (D U) xi := funext (qr xi)
   rw [he]
   exact (dT (D U) xi r).deriv
  refine ⟨rows,q,?_,?_,?_,?_,?_⟩
  · intro r z;rfl
  · intro r xi
    simp only [q,T,SchwartzMap.fourierTransformCLM_apply,SchwartzMap.fourier_coe,Real.fourier_eq]
    rfl
  · intro xi r;exact qr xi r
  · intro xi r;exact qrr xi r
  · intro ha xi
    rw [qr]
    change (∫ z : ℝ,Real.fourierChar (-inner ℝ z xi) • fderiv ℝ U (0,z) (1,0))=0
    simp only [ha,smul_zero,MeasureTheory.integral_zero]
end BRKWorkspace
