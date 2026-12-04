import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro p q
  let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
  let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
  let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
  let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
  let A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z
  let L5 : ℝ → ℝ → ℝ := fun r z => pr r z+3*p r z/r+qz r z
  let RF : ℝ → ℝ → ℝ := fun r z => (p r z)^2-(q r z)^2
  let ZF : ℝ → ℝ → ℝ := fun r z => p r z*q r z
  change Continuous (Function.uncurry p) → _
  intro cp cq cpr cpz cqr cqz hpR hpZ hqR hqZ hc
  change ∀ r z : ℝ, pz r z=qr r z at hc
  let KR : ℝ → ℝ → ℝ := fun r z => 2*p r z*pr r z-2*q r z*qr r z
  let KZ : ℝ → ℝ → ℝ := fun r z => pz r z*q r z+p r z*qz r z
  have cKR : Continuous (Function.uncurry KR) :=
   ((cp.const_mul 2).mul cpr).sub ((cq.const_mul 2).mul cqr)
  have cKZ : Continuous (Function.uncurry KZ) := (cpz.mul cq).add (cp.mul cqz)
  have dr (r z : ℝ) : HasDerivAt (fun s : ℝ => RF s z) (KR r z) r := by
   convert ((hpR r z).hasDerivAt.pow 2).sub ((hqR r z).hasDerivAt.pow 2) using 1
   <;> (try ext s) <;> dsimp only [RF,KR,pr,qr] <;> norm_num <;> ring
  have dz (r z : ℝ) : HasDerivAt (ZF r) (KZ r z) z := by
   simpa only [ZF,KZ,pz,qz] using! (hpZ r z).hasDerivAt.mul (hqZ r z).hasDerivAt
  have point (r z : ℝ) (hr : r≠0) :
   r*(L5 r z)^2-r*(A3 r z)^2-8*(p r z)^2/r=2*KR r z+4*KZ r z := by
   dsimp only [L5,A3,KR,KZ]
   rw [hc r z]
   field_simp [hr]
   <;> ring
  refine ⟨?_,?_⟩
  · intro r z hr
    rw [(dr r z).deriv,(dz r z).deriv]
    exact point r z hr
  · intro a R ell ha hAR hl
    let mr : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc a R)
    let mz : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc (-ell) ell)
    let μ : MeasureTheory.Measure (ℝ×ℝ) := mr.prod mz
    have hll : -ell≤ell := by linarith only [hl]
    have intRect (w : (ℝ×ℝ) → ℝ) (hw : Continuous w) : MeasureTheory.Integrable w μ := by
      dsimp only [μ,mr,mz]
      rw [MeasureTheory.Measure.prod_restrict,← MeasureTheory.Measure.volume_eq_prod]
      apply (hw.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set
      intro x hx
      exact ⟨Set.Ioc_subset_Icc_self hx.1,Set.Ioc_subset_Icc_self hx.2⟩
    have iKR : MeasureTheory.Integrable (Function.uncurry KR) μ := intRect _ cKR
    have iKZ : MeasureTheory.Integrable (Function.uncurry KZ) μ := intRect _ cKZ
    have ir (z : ℝ) : IntervalIntegrable (fun r : ℝ => KR r z) MeasureTheory.volume a R :=
      (cKR.comp (continuous_id.prodMk continuous_const)).intervalIntegrable a R
    have iz (r : ℝ) : IntervalIntegrable (fun z : ℝ => KZ r z) MeasureTheory.volume (-ell) ell :=
      (cKZ.comp (continuous_const.prodMk continuous_id)).intervalIntegrable (-ell) ell
    have vR (z : ℝ) : (∫ r in a..R, KR r z)=RF R z-RF a z :=
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => dr r z) (ir z)
    have vZ (r : ℝ) : (∫ z in (-ell)..ell, KZ r z)=ZF r ell-ZF r (-ell) :=
      intervalIntegral.integral_eq_sub_of_hasDerivAt (fun z _ => dz r z) (iz r)
    have rEval : (∫ x : ℝ×ℝ, KR x.1 x.2 ∂μ)=(∫ z in (-ell)..ell, RF R z-RF a z) := by
      change (∫ x : ℝ×ℝ, Function.uncurry KR x ∂(mr.prod mz))=_
      rw [MeasureTheory.integral_prod_symm _ iKR]
      simp only [intervalIntegral.integral_of_le hAR] at vR
      change (∫ z in Set.Ioc (-ell) ell, ∫ r in Set.Ioc a R, KR r z)=_
      rw [intervalIntegral.integral_of_le hll]
      apply MeasureTheory.setIntegral_congr_fun measurableSet_Ioc
      intro z hz
      exact vR z
    have zEval : (∫ x : ℝ×ℝ, KZ x.1 x.2 ∂μ)=(∫ r in a..R, ZF r ell-ZF r (-ell)) := by
      change (∫ x : ℝ×ℝ, Function.uncurry KZ x ∂(mr.prod mz))=_
      rw [MeasureTheory.integral_prod _ iKZ]
      simp only [intervalIntegral.integral_of_le hll] at vZ
      change (∫ r in Set.Ioc a R, ∫ z in Set.Ioc (-ell) ell, KZ r z)=_
      rw [intervalIntegral.integral_of_le hAR]
      apply MeasureTheory.setIntegral_congr_fun measurableSet_Ioc
      intro r hr
      exact vZ r
    have aePos : ∀ᵐ x : ℝ×ℝ ∂μ,0<x.1 := by
      have ar : ∀ᵐ r : ℝ ∂mr,0<r :=
        (MeasureTheory.ae_restrict_mem (μ:=MeasureTheory.volume) (s:=Set.Ioc a R) measurableSet_Ioc).mono
         (fun r hr => lt_trans ha hr.1)
      have aa : ∀ᵐ r : ℝ ∂mr,∀ᵐ z : ℝ ∂mz,0<r :=
        ar.mono (fun r hr => Filter.Eventually.of_forall (fun z : ℝ => hr))
      exact (MeasureTheory.Measure.ae_prod_iff_ae_ae (μ:=mr) (ν:=mz)
       (p:=fun x : ℝ×ℝ => 0<x.1) (measurableSet_lt measurable_const measurable_fst)).mpr aa
    have same :
      (fun x : ℝ×ℝ => x.1*(L5 x.1 x.2)^2-x.1*(A3 x.1 x.2)^2-8*(p x.1 x.2)^2/x.1)
      =ᵐ[μ] (fun x => 2*KR x.1 x.2+4*KZ x.1 x.2) := by
      filter_upwards [aePos] with x hx
      exact point x.1 x.2 hx.ne'
    calc
      _ = (∫ x : ℝ×ℝ, 2*KR x.1 x.2+4*KZ x.1 x.2 ∂μ) := MeasureTheory.integral_congr_ae same
      _ = 2*(∫ x : ℝ×ℝ, KR x.1 x.2 ∂μ)+4*(∫ x : ℝ×ℝ, KZ x.1 x.2 ∂μ) := by
        calc
          _ = (∫ x : ℝ×ℝ, 2*KR x.1 x.2 ∂μ)+(∫ x : ℝ×ℝ, 4*KZ x.1 x.2 ∂μ) := by
            simpa only [Function.uncurry] using! MeasureTheory.integral_add (iKR.const_mul 2) (iKZ.const_mul 4)
          _ = _ := by rw [MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul]
      _ = _ := congrArg₂ (fun u v : ℝ => 2*u+4*v) rEval zEval
end BRKWorkspace
