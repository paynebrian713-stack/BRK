import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro JETS ENV PHYS
  let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
  let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
  let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
   iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z
  change ∀ rho : ℝ → ℝ, _
  intro rho hrho heven hinner houter
  let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
  let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
  let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
  let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
  let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
  let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
  let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
  let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
  let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
  let A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let phys : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 phys).toReal
  let Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2
  let AA : (ℝ×ℝ) → ℝ := Function.uncurry A3
  let CC : (ℝ×ℝ) → ℝ := fun x => p x.1 x.2/x.1
  let Tr : ℝ := ∫ z : ℝ, (q 0 z)^2
  change ((fun x : ℝ×ℝ => L5 U x.1 x.2)=ᵐ[phys] Oz) ∧ _
  obtain ⟨cu,cp,cq,cpr,cpz,cqr,cqz,hpR,hpZ,hqR,hqZ,mixed,axis,support,link⟩ :=
   JETS rho hrho heven hinner houter
  obtain ⟨C,hC,nonneg,mem,bounds⟩ := ENV rho hrho heven hinner houter
  let W : ℝ → ℝ := fun z => 2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))
  have cert := PHYS p q 2 W (by norm_num) nonneg mem
   cp.continuous cq.continuous cpr.continuous cpz.continuous cqr.continuous cqz.continuous
   hpR hpZ hqR hqZ mixed axis support bounds
  obtain ⟨iFL,iFA,iFC,iTrace,energy,aPos,cPos,tPos,bound,mLL,mAA,mCC,llsq,aasq,ccsq,normEnergy,normBudget,normBound⟩ := cert
  let LL : (ℝ×ℝ) → ℝ := fun x => pr x.1 x.2+3*p x.1 x.2/x.1+qz x.1 x.2
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let nu : MeasureTheory.Measure (ℝ×ℝ) := m0.prod MeasureTheory.volume
  have aeNu : ∀ᵐ x : ℝ×ℝ ∂nu, 0<x.1 := by
   have ar : ∀ᵐ r : ℝ ∂m0, 0<r := MeasureTheory.ae_restrict_mem measurableSet_Ioi
   apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (μ:=m0) (ν:=MeasureTheory.volume)
    (p:=fun x : ℝ×ℝ => 0<x.1) (isOpen_lt continuous_const continuous_fst).measurableSet).2
   filter_upwards [ar] with r hr
   exact Filter.Eventually.of_forall (fun _ : ℝ => hr)
  have physEq : phys=nu.withDensity (fun x : ℝ×ℝ => ENNReal.ofReal x.1) := by
   exact MeasureTheory.prod_withDensity_left (by fun_prop : Measurable (fun r : ℝ => ENNReal.ofReal r))
  have aePhys : ∀ᵐ x : ℝ×ℝ ∂phys, 0<x.1 := by
   rw [physEq,MeasureTheory.ae_withDensity_iff (by fun_prop : Measurable (fun x : ℝ×ℝ => ENNReal.ofReal x.1))]
   filter_upwards [aeNu] with x hx
   exact fun _ => hx
  have D2 (f : ℝ → ℝ) : iteratedDeriv 2 f=deriv (deriv f) := by
   rw [show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one]
  have LLeq (r z : ℝ) : LL (r,z)=L5 U r z := by
   dsimp only [LL,L5,pr,p,q,qz]
   rw [D2,D2]
   ring
  have same : LL=ᵐ[phys] Oz := by
   filter_upwards [aePhys] with x hx
   exact (LLeq x.1 x.2).trans (link x.1 x.2 hx)
  have rawSame : (fun x : ℝ×ℝ => L5 U x.1 x.2)=ᵐ[phys] Oz := by
   filter_upwards [aePhys] with x hx
   exact link x.1 x.2 hx
  have mOz : MeasureTheory.MemLp Oz 2 phys := (MeasureTheory.memLp_congr_ae same).mp mLL
  have norms : n2 LL=n2 Oz := congrArg ENNReal.toReal (MeasureTheory.eLpNorm_congr_ae same)
  have normEnergy' : n2 Oz^2=n2 AA^2+8*n2 CC^2+2*Tr := by
   rw [← norms]
   exact normEnergy
  have normBudget' : 8*n2 CC^2≤n2 Oz^2 := by
   rw [← norms]
   exact normBudget
  have normBound' : n2 CC≤n2 Oz/Real.sqrt 8 := by
   rw [← norms]
   exact normBound
  exact ⟨rawSame,mOz,mAA,mCC,iTrace,tPos,normEnergy',normBudget',normBound'⟩
end BRKWorkspace
