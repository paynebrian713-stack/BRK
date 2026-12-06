import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro fullF fullC U H q
  dsimp only
  let omega : ℝ → ℝ := fun xi => 2*Real.pi*xi
  let fh : ℝ → SchwartzMap ℝ ℂ := fun r => SchwartzMap.fourierTransformCLM ℂ (H r)
  let L : ℝ → ℝ → ℂ := fun xi r => deriv (deriv (q xi)) r+3*(deriv (q xi) r/(r:ℂ))-((omega xi)^2:ℂ)*q xi r
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let HP : ℝ×ℝ → ℂ := fun x => H x.1 x.2
  let HS : ℝ×ℝ → ℂ := fun x => fh x.1 x.2
  let V : ℝ → ℝ → ℂ := fun r z => deriv (U r) z
  let n2 : (ℝ×ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 mu).toReal
  let nz : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal
  intro qEq qAxis opEq measP measS memP
  have pos0 : ∀ᵐ r : ℝ ∂m0,0<r := MeasureTheory.ae_restrict_mem measurableSet_Ioi
  have pos : ∀ᵐ r : ℝ ∂radial,0<r :=
   (MeasureTheory.withDensity_absolutelyContinuous m0 (fun r => ENNReal.ofReal r)).ae_le pos0
  have normSq {alpha : Type} [MeasurableSpace alpha] (nu : MeasureTheory.Measure alpha)
   (g : alpha → ℂ) (hg : MeasureTheory.MemLp g 2 nu) :
   (MeasureTheory.eLpNorm g 2 nu).toReal^2=∫ x : alpha,‖g x‖^2 ∂nu := by
   rw [←MeasureTheory.Lp.norm_toLp g hg]
   calc
    ‖hg.toLp g‖^2=inner ℝ (hg.toLp g) (hg.toLp g) := (real_inner_self_eq_norm_sq _).symm
    _=_ := by
     rw [MeasureTheory.L2.inner_def]
     apply MeasureTheory.integral_congr_ae
     filter_upwards [hg.coeFn_toLp] with x hx
     simp only [hx,real_inner_self_eq_norm_sq]
  have iP : MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HP x‖^2) mu :=
   (MeasureTheory.memLp_two_iff_integrable_sq_norm measP.aestronglyMeasurable).1 memP
  have iMarg : MeasureTheory.Integrable (fun r : ℝ => ∫ z : ℝ,‖H r z‖^2) radial :=
   iP.integral_prod_left
  have rowEq (r : ℝ) : (∫ xi : ℝ,‖fh r xi‖^2)=(∫ z : ℝ,‖H r z‖^2) := by
   obtain ⟨_,_,_,_,_,_,eq,_,_⟩ := fullF (H r)
   exact eq
  have rowSpecInt (r : ℝ) : MeasureTheory.Integrable (fun xi : ℝ => ‖fh r xi‖^2) :=
   (MeasureTheory.memLp_two_iff_integrable_sq_norm (fh r).continuous.aestronglyMeasurable).1 ((fh r).memLp 2)
  have measSq : Measurable (fun x : ℝ×ℝ => ‖HS x‖^2) := measS.norm.pow_const 2
  have iS : MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HS x‖^2) mu := by
   apply (MeasureTheory.integrable_prod_iff measSq.aestronglyMeasurable).2
   constructor
   · exact Filter.Eventually.of_forall rowSpecInt
   · have outer : MeasureTheory.Integrable (fun r : ℝ => ∫ xi : ℝ,‖fh r xi‖^2) radial :=
      iMarg.congr (Filter.Eventually.of_forall (fun r => (rowEq r).symm))
     change MeasureTheory.Integrable (fun r : ℝ => ∫ xi : ℝ,‖‖fh r xi‖^2‖) radial
     simpa only [Real.norm_eq_abs,abs_sq] using outer
  have memS : MeasureTheory.MemLp HS 2 mu :=
   (MeasureTheory.memLp_two_iff_integrable_sq_norm measS.aestronglyMeasurable).2 iS
  have prodEq : (∫ x : ℝ×ℝ,‖HS x‖^2 ∂mu)=(∫ x : ℝ×ℝ,‖HP x‖^2 ∂mu) := by
   rw [MeasureTheory.integral_prod _ iS,MeasureTheory.integral_prod _ iP]
   exact MeasureTheory.integral_congr_ae (Filter.Eventually.of_forall rowEq)
  have normEq : n2 HS=n2 HP := by
   have hh : n2 HS^2=n2 HP^2 := by
    change (MeasureTheory.eLpNorm HS 2 mu).toReal^2=(MeasureTheory.eLpNorm HP 2 mu).toReal^2
    rw [normSq mu HS memS,normSq mu HP memP]
    exact prodEq
   have hnS : 0≤n2 HS := ENNReal.toReal_nonneg
   have hnP : 0≤n2 HP := ENNReal.toReal_nonneg
   nlinarith only [hh,hnS,hnP]
  have trace : ∀ r : ℝ,0≤r → MeasureTheory.MemLp (V r) 2 MeasureTheory.volume ∧
   3*nz (V r)^2≤n2 HP^2 ∧
   nz (V r)≤n2 HP/Real.sqrt 3 ∧ nz (V r)≤n2 HP/Real.sqrt 2 := by
   intro r hr
   let pR : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ (U r)
   let phR : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ pR
   obtain ⟨point,mM,iM,iph,ep,em,ef,nm,nf⟩ := fullF (U r)
   have memV : MeasureTheory.MemLp (V r) 2 MeasureTheory.volume := by
    have eqV : V r=(pR : ℝ → ℂ) := by
     funext z
     rfl
    rw [eqV]
    exact pR.memLp 2 MeasureTheory.volume
   have per (xi : ℝ) : 3*‖phR xi‖^2≤∫ s : ℝ,‖fh s xi‖^2 ∂radial := by
    obtain ⟨basic,tr⟩ := fullC (q xi) (qAxis xi) (omega xi)
    obtain ⟨_,_,_,ml,_,_,_,_,_,_,_,_⟩ := basic
    have mLc : MeasureTheory.MemLp (L xi) 2 radial := ml
    have hs := (tr r hr).1
    change 3*(omega xi)^2*‖q xi r‖^2≤(MeasureTheory.eLpNorm (L xi) 2 radial).toReal^2 at hs
    have same : L xi=ᵐ[radial] (fun s : ℝ => fh s xi) := by
     filter_upwards [pos] with s hsp
     exact (opEq s hsp xi).symm
    have normEL : (MeasureTheory.eLpNorm (L xi) 2 radial).toReal^2=∫ s : ℝ,‖fh s xi‖^2 ∂radial := by
     rw [normSq radial (L xi) mLc]
     apply MeasureTheory.integral_congr_ae
     filter_upwards [same] with s he
     rw [he]
    rw [normEL] at hs
    have pn : ‖phR xi‖^2=(omega xi)^2*‖q xi r‖^2 := by
     rw [show phR xi=Complex.I*(((omega xi:ℝ):ℂ)*SchwartzMap.fourierTransformCLM ℂ (U r) xi) from point xi]
     rw [←qEq r xi]
     simp [norm_mul,mul_pow,Complex.norm_real,Real.norm_eq_abs,sq_abs]
    rw [pn]
    nlinarith only [hs]
   have iX : MeasureTheory.Integrable (fun xi : ℝ => ∫ s : ℝ,‖fh s xi‖^2 ∂radial) :=
    iS.integral_prod_right
   have tot : (∫ xi : ℝ,(∫ s : ℝ,‖fh s xi‖^2 ∂radial))=n2 HP^2 := by
    calc
     _=∫ x : ℝ×ℝ,‖HS x‖^2 ∂mu := (MeasureTheory.integral_prod_symm _ iS).symm
     _=∫ x : ℝ×ℝ,‖HP x‖^2 ∂mu := prodEq
     _=_ := (normSq mu HP memP).symm
   have combined : 3*(∫ xi : ℝ,‖phR xi‖^2)≤n2 HP^2 := by
    have hh := MeasureTheory.integral_mono_ae (iph.const_mul 3) iX (Filter.Eventually.of_forall per)
    rw [MeasureTheory.integral_const_mul,tot] at hh
    exact hh
   have sq3 : 3*nz (V r)^2≤n2 HP^2 := by
    change 3*(MeasureTheory.eLpNorm (V r) 2 MeasureTheory.volume).toReal^2≤_
    rw [normSq MeasureTheory.volume (V r) memV]
    rw [←ep]
    exact combined
   have hnV : 0≤nz (V r) := ENNReal.toReal_nonneg
   have hnH : 0≤n2 HP := ENNReal.toReal_nonneg
   have root3 : (Real.sqrt (3:ℝ))^2=3 := Real.sq_sqrt (by norm_num)
   have root2 : (Real.sqrt (2:ℝ))^2=2 := Real.sq_sqrt (by norm_num)
   have h3 : 0<Real.sqrt (3:ℝ) := Real.sqrt_pos.2 (by norm_num)
   have h2 : 0<Real.sqrt (2:ℝ) := Real.sqrt_pos.2 (by norm_num)
   have b3 : nz (V r)≤n2 HP/Real.sqrt 3 := by
    apply (le_div_iff₀ h3).2
    apply (sq_le_sq₀ (mul_nonneg hnV h3.le) hnH).1
    rw [mul_pow,root3]
    nlinarith only [sq3]
   have sq2 : 2*nz (V r)^2≤n2 HP^2 := by nlinarith only [sq3,sq_nonneg (nz (V r))]
   have b2 : nz (V r)≤n2 HP/Real.sqrt 2 := by
    apply (le_div_iff₀ h2).2
    apply (sq_le_sq₀ (mul_nonneg hnV h2.le) hnH).1
    rw [mul_pow,root2]
    nlinarith only [sq2]
   exact ⟨memV,sq3,b3,b2⟩
  exact ⟨iS,memS,prodEq,normEq,trace⟩
end BRKWorkspace
