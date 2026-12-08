import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have energyReal : (∀ v : SchwartzMap (ℝ×ℝ) ℝ,
  let d : (ℝ×ℝ) → SchwartzMap (ℝ×ℝ) ℝ → SchwartzMap (ℝ×ℝ) ℝ := fun a F =>
   SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℝ a (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ F)
  let vr := d (1,0) v
  let vz := d (0,1) v
  let vrr := d (1,0) vr
  let vzz := d (0,1) vz
  let R1 : ℝ×ℝ → ℝ := vr
  let R2 : ℝ×ℝ → ℝ := vrr
  let Z1 : ℝ×ℝ → ℝ := vz
  let Z2 : ℝ×ℝ → ℝ := vzz
  let Q : ℝ×ℝ → ℝ := fun x => if x.1=0 then R2 x else R1 x/x.1
  let HP : ℝ×ℝ → ℝ := fun x => R2 x+3*Q x+Z2 x
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  (∀ z : ℝ,vr (0,z)=0) →
  MeasureTheory.MemLp vrr 2 mu → MeasureTheory.MemLp vzz 2 mu → MeasureTheory.MemLp Q 2 mu →
  let A : ℝ×ℝ → ℝ := fun x => R2 x+Q x+Z2 x
  let QR : ℝ×ℝ → ℝ := fun x => R1 x/x.1
  let V0 : ℝ → ℝ := fun z => Z1 (0,z)
  MeasureTheory.MemLp Q 2 mu ∧ MeasureTheory.MemLp QR 2 mu ∧
  MeasureTheory.MemLp A 2 mu ∧ MeasureTheory.MemLp V0 2 MeasureTheory.volume ∧
  (Q=ᵐ[mu] QR) ∧ MeasureTheory.eLpNorm Q 2 mu=MeasureTheory.eLpNorm QR 2 mu ∧
  MeasureTheory.Integrable (fun x : ℝ×ℝ => (QR x)^2) mu ∧
  MeasureTheory.Integrable (fun x : ℝ×ℝ => (A x)^2) mu ∧
  MeasureTheory.Integrable (fun z : ℝ => (V0 z)^2) MeasureTheory.volume ∧
  (∫ x : ℝ×ℝ,(HP x)^2 ∂mu)=
   (∫ x : ℝ×ℝ,(A x)^2 ∂mu)+8*(∫ x : ℝ×ℝ,(QR x)^2 ∂mu)+2*(∫ z : ℝ,(V0 z)^2) ∧
  8*(MeasureTheory.eLpNorm QR 2 mu).toReal^2≤(MeasureTheory.eLpNorm HP 2 mu).toReal^2 ∧
  (MeasureTheory.eLpNorm QR 2 mu).toReal≤(MeasureTheory.eLpNorm HP 2 mu).toReal/Real.sqrt 8
  ) := by
   as_aux_lemma =>
    intro v
    dsimp only
    let d : (ℝ×ℝ) → SchwartzMap (ℝ×ℝ) ℝ → SchwartzMap (ℝ×ℝ) ℝ := fun a F =>
     SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℝ a (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ F)
    let vr := d (1,0) v
    let vz := d (0,1) v
    let vrr := d (1,0) vr
    let vzz := d (0,1) vz
    let R1 : ℝ×ℝ → ℝ := vr
    let R2 : ℝ×ℝ → ℝ := vrr
    let Z1 : ℝ×ℝ → ℝ := vz
    let Z2 : ℝ×ℝ → ℝ := vzz
    let Q : ℝ×ℝ → ℝ := fun x => if x.1=0 then R2 x else R1 x/x.1
    let HP : ℝ×ℝ → ℝ := fun x => R2 x+3*Q x+Z2 x
    let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
    let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    intro axis nrr nzz nQ
    let Qv : ℝ×ℝ → ℝ := Q
    have vrEq : (vr : ℝ×ℝ → ℝ)=R1 := rfl
    have vzEq : (vz : ℝ×ℝ → ℝ)=Z1 := rfl
    have vrrEq : (vrr : ℝ×ℝ → ℝ)=R2 := rfl
    have vzzEq : (vzz : ℝ×ℝ → ℝ)=Z2 := rfl
    have qEq : Qv=Q := rfl
    have vr0 (z : ℝ) : vr (0,z)=0 := axis z
    have nHP : MeasureTheory.MemLp HP 2 mu := (nrr.add (nQ.const_mul 3)).add nzz
    have nq : MeasureTheory.MemLp Qv 2 mu := nQ
    have rowR (F : SchwartzMap (ℝ×ℝ) ℝ) (r z : ℝ) : HasDerivAt (fun t : ℝ => F (t,z)) (d (1,0) F (r,z)) r :=
     F.differentiableAt.hasFDerivAt.comp_hasDerivAt r ((hasDerivAt_id r).prodMk (hasDerivAt_const r z))
    have rowZ (F : SchwartzMap (ℝ×ℝ) ℝ) (r z : ℝ) : HasDerivAt (fun t : ℝ => F (r,t)) (d (0,1) F (r,z)) z :=
     F.differentiableAt.hasFDerivAt.comp_hasDerivAt z ((hasDerivAt_const z r).prodMk (hasDerivAt_id z))
    have evalSecond (F : SchwartzMap (ℝ×ℝ) ℝ) (a b : ℝ×ℝ) (x : ℝ×ℝ) :
     fderiv ℝ (fun y => fderiv ℝ F y a) x b=fderiv ℝ (fderiv ℝ F) x b a := by
     have cd : DifferentiableAt ℝ (fderiv ℝ F) x := (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ F).differentiableAt
     rw [fderiv_clm_apply cd (differentiableAt_const a)]
     simp
    have mixed (F : SchwartzMap (ℝ×ℝ) ℝ) (x : ℝ×ℝ) : d (0,1) (d (1,0) F) x=d (1,0) (d (0,1) F) x := by
     change fderiv ℝ (fun y => fderiv ℝ F y (1,0)) x (0,1)=fderiv ℝ (fun y => fderiv ℝ F y (0,1)) x (1,0)
     rw [evalSecond,evalSecond]
     exact second_derivative_symmetric_of_eventually_of_real
      (Filter.Eventually.of_forall (fun y => F.hasFDerivAt y))
      ((SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ F).hasFDerivAt x) (0,1) (1,0)
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=m0) id
    have posRad : ∀ᵐ r : ℝ ∂radial,0<r :=
     (MeasureTheory.withDensity_absolutelyContinuous m0 (fun r => ENNReal.ofReal r)).ae_le
      (MeasureTheory.ae_restrict_mem measurableSet_Ioi)
    have posMu : ∀ᵐ x : ℝ×ℝ ∂mu,0<x.1 := by
     apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
     filter_upwards [posRad] with r hr
     exact Filter.Eventually.of_forall (fun _ : ℝ => hr)
    let A : ℝ×ℝ → ℝ := fun x => R2 x+Q x+Z2 x
    let QR : ℝ×ℝ → ℝ := fun x => R1 x/x.1
    let V0 : ℝ → ℝ := fun z => Z1 (0,z)
    let nu : MeasureTheory.Measure (ℝ×ℝ) := m0.prod MeasureTheory.volume
    have aEq : A=(fun x : ℝ×ℝ => vrr x+Qv x+vzz x) := rfl
    have nA : MeasureTheory.MemLp A 2 mu := by rw [aEq];exact (nrr.add nq).add nzz
    have aeQR : Q=ᵐ[mu] QR := by
     filter_upwards [posMu] with x hx
     dsimp only [Q,QR]
     rw [if_neg hx.ne']
    have nQR : MeasureTheory.MemLp QR 2 mu := (MeasureTheory.memLp_congr_ae aeQR).1 nQ
    have normQR : MeasureTheory.eLpNorm Q 2 mu=MeasureTheory.eLpNorm QR 2 mu := MeasureTheory.eLpNorm_congr_ae aeQR
    have posBase : ∀ᵐ x : ℝ×ℝ ∂nu,0<x.1 := by
     apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
     filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
     exact Filter.Eventually.of_forall (fun _ : ℝ => hr)
    have baseDom : nu≤(MeasureTheory.volume : MeasureTheory.Measure (ℝ×ℝ)) := by
     change m0.prod MeasureTheory.volume≤(MeasureTheory.volume : MeasureTheory.Measure ℝ).prod MeasureTheory.volume
     exact MeasureTheory.Measure.prod_mono MeasureTheory.Measure.restrict_le_self le_rfl
    have prodI (F G : SchwartzMap (ℝ×ℝ) ℝ) : MeasureTheory.Integrable (fun x : ℝ×ℝ => F x*G x) nu :=
     (SchwartzMap.pairing (ContinuousLinearMap.mul ℝ ℝ) F G).integrable.mono_measure baseDom
    have sliceR (z : ℝ) : (fun r : ℝ => (r,z)).HasTemperateGrowth := by
     have hh := (ContinuousLinearMap.inl ℝ ℝ ℝ).hasTemperateGrowth.add (Function.HasTemperateGrowth.const (E:=ℝ) ((0:ℝ),z))
     have he : ((ContinuousLinearMap.inl ℝ ℝ ℝ : ℝ → ℝ×ℝ)+(fun _ : ℝ => ((0:ℝ),z)))=(fun r : ℝ => (r,z)) := by funext r;simp
     rw [he] at hh;exact hh
    have sliceZ (r : ℝ) : (fun z : ℝ => (r,z)).HasTemperateGrowth := by
     have hh := (Function.HasTemperateGrowth.const (E:=ℝ) (r,(0:ℝ))).add (ContinuousLinearMap.inr ℝ ℝ ℝ).hasTemperateGrowth
     have he : ((fun _ : ℝ => (r,(0:ℝ)))+(ContinuousLinearMap.inr ℝ ℝ ℝ : ℝ → ℝ×ℝ))=(fun z : ℝ => (r,z)) := by funext z;simp
     rw [he] at hh;exact hh
    have boundR (z : ℝ) : ∃ (k : ℕ) (C : ℝ),∀ r : ℝ,‖r‖≤C*(1+‖(r,z)‖)^k := by
     refine ⟨1,1,?_⟩;intro r;simp only [one_mul,pow_one,Prod.norm_def]
     exact (le_max_left ‖r‖ ‖z‖).trans (by linarith)
    have boundZ (r : ℝ) : ∃ (k : ℕ) (C : ℝ),∀ z : ℝ,‖z‖≤C*(1+‖(r,z)‖)^k := by
     refine ⟨1,1,?_⟩;intro z;simp only [one_mul,pow_one,Prod.norm_def]
     exact (le_max_right ‖r‖ ‖z‖).trans (by linarith)
    let slR : SchwartzMap (ℝ×ℝ) ℝ → ℝ → SchwartzMap ℝ ℝ := fun F z => SchwartzMap.compCLM ℝ (sliceR z) (boundR z) F
    let slZ : SchwartzMap (ℝ×ℝ) ℝ → ℝ → SchwartzMap ℝ ℝ := fun F r => SchwartzMap.compCLM ℝ (sliceZ r) (boundZ r) F
    have rD (F : SchwartzMap (ℝ×ℝ) ℝ) (z r : ℝ) : deriv (slR F z) r=d (1,0) F (r,z) := (rowR F r z).deriv
    have zD (F : SchwartzMap (ℝ×ℝ) ℝ) (r z : ℝ) : deriv (slZ F r) z=d (0,1) F (r,z) := (rowZ F r z).deriv
    have rFTC (F : SchwartzMap (ℝ×ℝ) ℝ) (z : ℝ) :
     (∫ r in Set.Ioi (0:ℝ),F (r,z)*d (1,0) F (r,z))= -(F (0,z))^2/2 := by
     let f : SchwartzMap ℝ ℝ := slR F z
     let fp : SchwartzMap ℝ ℝ := SchwartzMap.derivCLM ℝ ℝ f
     have feq (r : ℝ) : f r=F (r,z) := rfl
     have fdeq (r : ℝ) : deriv f r=d (1,0) F (r,z) := rD F z r
     have ip : MeasureTheory.Integrable (fun r : ℝ => f r*deriv f r) :=
      (SchwartzMap.pairing (ContinuousLinearMap.mul ℝ ℝ) f fp).integrable
     have hd (r : ℝ) : HasDerivAt (fun t : ℝ => (f t)^2/2) (f r*deriv f r) r := by
      convert! ((f.hasDerivAt r).pow 2).div_const 2 using 1 <;> norm_num <;> ring
     have lim : Filter.Tendsto (fun r : ℝ => (f r)^2/2) Filter.atTop (nhds 0) := by
      have hh := ((f.tendsto_cocompact.mono_left atTop_le_cocompact).pow 2).div_const 2
      simpa only [zero_pow (by norm_num : (2:ℕ)≠0),zero_div] using hh
     have h := MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto' (a:=(0:ℝ)) (fun r _ => hd r) ip.integrableOn lim
     calc
      _=(∫ r in Set.Ioi (0:ℝ),f r*deriv f r) := by
       apply MeasureTheory.integral_congr_ae
       exact Filter.Eventually.of_forall (fun r => by
        dsimp only
        rw [feq,fdeq])
      _= -(F (0,z))^2/2 := by
       rw [feq] at h
       simpa only [zero_sub,neg_div] using h
    have axisF : (slZ vz 0 : ℝ → ℝ)=V0 := by
     funext z
     exact congrFun vzEq (0,z)
    have nV0 : MeasureTheory.MemLp V0 2 MeasureTheory.volume := by rw [←axisF];exact (slZ vz 0).memLp 2 MeasureTheory.volume
    have pR := prodI vr vrr
    have pZ := prodI vr vzz
    have pM := prodI vz (d (1,0) vz)
    have crossR : (∫ x : ℝ×ℝ,vr x*vrr x ∂nu)=0 := by
     rw [MeasureTheory.integral_prod_symm _ pR]
     apply MeasureTheory.integral_eq_zero_of_ae
     exact Filter.Eventually.of_forall (fun z => by
      change (∫ r in Set.Ioi (0:ℝ),vr (r,z)*vrr (r,z))=0
      have h := rFTC vr z
      change (∫ r in Set.Ioi (0:ℝ),vr (r,z)*vrr (r,z))= -(vr (0,z))^2/2 at h
      simpa only [vr0,zero_pow (by norm_num : (2:ℕ)≠0),neg_zero,zero_div] using h)
    have zIBP (r : ℝ) : (∫ z : ℝ,vr (r,z)*vzz (r,z))= -(∫ z : ℝ,vz (r,z)*d (1,0) vz (r,z)) := by
     let f : SchwartzMap ℝ ℝ := slZ vr r
     let g : SchwartzMap ℝ ℝ := slZ vz r
     have feq (z : ℝ) : f z=vr (r,z) := rfl
     have geq (z : ℝ) : g z=vz (r,z) := rfl
     have df (z : ℝ) : deriv f z=d (1,0) vz (r,z) := (zD vr r z).trans (mixed v (r,z))
     have dg (z : ℝ) : deriv g z=vzz (r,z) := zD vz r z
     calc
      _=(∫ z : ℝ,f z*deriv g z) := by
       apply MeasureTheory.integral_congr_ae
       exact Filter.Eventually.of_forall (fun z => by dsimp only;rw [feq,dg])
      _= -(∫ z : ℝ,deriv f z*g z) := SchwartzMap.integral_mul_deriv_eq_neg_deriv_mul f g
      _=_ := congrArg Neg.neg (MeasureTheory.integral_congr_ae (Filter.Eventually.of_forall (fun z => by dsimp only;rw [df,geq];ring)))
    have crossZ : (∫ x : ℝ×ℝ,vr x*vzz x ∂nu)=(1/2:ℝ)*(∫ z : ℝ,(V0 z)^2) := by
     let cr : ℝ×ℝ → ℝ := fun x => vr x*vzz x
     let cm : ℝ×ℝ → ℝ := fun x => vz x*d (1,0) vz x
     have iz : MeasureTheory.Integrable cr (m0.prod (MeasureTheory.volume : MeasureTheory.Measure ℝ)) := pZ
     have im : MeasureTheory.Integrable cm (m0.prod (MeasureTheory.volume : MeasureTheory.Measure ℝ)) := pM
     have fz : (∫ x : ℝ×ℝ,cr x ∂nu)=(∫ r : ℝ,(∫ z : ℝ,cr (r,z)) ∂m0) :=
      MeasureTheory.integral_prod (μ:=m0) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ)) cr iz
     have fm : (∫ x : ℝ×ℝ,cm x ∂nu)=(∫ r : ℝ,(∫ z : ℝ,cm (r,z)) ∂m0) :=
      MeasureTheory.integral_prod (μ:=m0) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ)) cm im
     have fs : (∫ x : ℝ×ℝ,cm x ∂nu)=(∫ z : ℝ,(∫ r : ℝ,cm (r,z) ∂m0)) :=
      MeasureTheory.integral_prod_symm (μ:=m0) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ)) cm im
     have er (r : ℝ) : (∫ z : ℝ,cr (r,z))= -(∫ z : ℝ,cm (r,z)) := zIBP r
     have rows : (∫ r : ℝ,(∫ z : ℝ,cr (r,z)) ∂m0)= -(∫ r : ℝ,(∫ z : ℝ,cm (r,z)) ∂m0) := by
      have eq : (fun r : ℝ => ∫ z : ℝ,cr (r,z))= -(fun r : ℝ => ∫ z : ℝ,cm (r,z)) := funext er
      have h := congrArg (fun F : ℝ → ℝ => ∫ r : ℝ,F r ∂m0) eq
      change (∫ r : ℝ,(∫ z : ℝ,cr (r,z)) ∂m0)=(∫ r : ℝ,-(∫ z : ℝ,cm (r,z)) ∂m0) at h
      exact h.trans (MeasureTheory.integral_neg (μ:=m0) (fun r : ℝ => ∫ z : ℝ,cm (r,z)))
     have ez (z : ℝ) : (∫ r : ℝ,cm (r,z) ∂m0)=(-1/2:ℝ)*(V0 z)^2 := by
      have h := rFTC vz z
      change (∫ r : ℝ,cm (r,z) ∂m0)= -(vz (0,z))^2/2 at h
      have zv : vz (0,z)=V0 z := congrFun vzEq (0,z)
      rw [zv] at h
      linarith only [h]
     have columns : (∫ z : ℝ,(∫ r : ℝ,cm (r,z) ∂m0))=(-1/2:ℝ)*(∫ z : ℝ,(V0 z)^2) := by
      have eq : (fun z : ℝ => ∫ r : ℝ,cm (r,z) ∂m0)=(fun z : ℝ => (-1/2:ℝ)*(V0 z)^2) := funext ez
      have h := congrArg (fun F : ℝ → ℝ => ∫ z : ℝ,F z) eq
      exact h.trans (MeasureTheory.integral_const_mul (-1/2:ℝ) (fun z : ℝ => (V0 z)^2))
     change (∫ x : ℝ×ℝ,cr x ∂nu)=(1/2:ℝ)*(∫ z : ℝ,(V0 z)^2)
     linarith only [fz,fm,fs,rows,columns]
    have weightEq (F : ℝ×ℝ → ℝ) :
     (fun x : ℝ×ℝ => (ENNReal.ofReal x.1).toReal • (F x)^2)=ᵐ[nu] (fun x => x.1*(F x)^2) := by
     filter_upwards [posBase] with x hx
     rw [ENNReal.toReal_ofReal hx.le,smul_eq_mul]
    have wInt (F : ℝ×ℝ → ℝ) (hf : MeasureTheory.MemLp F 2 mu) : MeasureTheory.Integrable (fun x : ℝ×ℝ => x.1*(F x)^2) nu := by
     have h := hf.integrable_sq
     change MeasureTheory.Integrable (fun x : ℝ×ℝ => (F x)^2) ((m0.withDensity (fun r : ℝ => ENNReal.ofReal r)).prod MeasureTheory.volume) at h
     rw [MeasureTheory.prod_withDensity_left (μ:=m0) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ)) (f:=fun r : ℝ => ENNReal.ofReal r) (by fun_prop)] at h
     rw [MeasureTheory.integrable_withDensity_iff_integrable_smul' (μ:=nu) (f:=fun x : ℝ×ℝ => ENNReal.ofReal x.1) (by fun_prop) (Filter.Eventually.of_forall (fun x : ℝ×ℝ => ENNReal.ofReal_lt_top))] at h
     exact h.congr (weightEq F)
    have wEq (F : ℝ×ℝ → ℝ) : (∫ x : ℝ×ℝ,(F x)^2 ∂mu)=(∫ x : ℝ×ℝ,x.1*(F x)^2 ∂nu) := by
     change (∫ x : ℝ×ℝ,(F x)^2 ∂((m0.withDensity (fun r : ℝ => ENNReal.ofReal r)).prod MeasureTheory.volume))=_
     rw [MeasureTheory.prod_withDensity_left (μ:=m0) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ)) (f:=fun r : ℝ => ENNReal.ofReal r) (by fun_prop)]
     rw [integral_withDensity_eq_integral_toReal_smul (μ:=nu) (by fun_prop) (Filter.Eventually.of_forall (fun x : ℝ×ℝ => ENNReal.ofReal_lt_top))]
     exact MeasureTheory.integral_congr_ae (weightEq F)
    have pointEnergy (x : ℝ×ℝ) (hx : 0<x.1) :
     x.1*(HP x)^2=x.1*(A x)^2+8*(x.1*(Q x)^2)+4*(vr x*vrr x)+4*(vr x*vzz x) := by
     have alg (r p a b : ℝ) (hr : r≠0) :
      r*(a+3*(p/r)+b)^2=r*(a+p/r+b)^2+8*(r*(p/r)^2)+4*(p*a)+4*(p*b) := by
      field_simp [hr] <;> ring
     simpa only [HP,A,Q,R1,R2,Z2,if_neg hx.ne'] using alg x.1 (vr x) (vrr x) (vzz x) hx.ne'
    have iQ := nQ.integrable_sq
    have iQR := nQR.integrable_sq
    have iA := nA.integrable_sq
    have iV0 := nV0.integrable_sq
    have wA := wInt A nA
    have wQ := wInt Q nQ
    have energy0 : (∫ x : ℝ×ℝ,(HP x)^2 ∂mu)=
     (∫ x : ℝ×ℝ,(A x)^2 ∂mu)+8*(∫ x : ℝ×ℝ,(Q x)^2 ∂mu)+2*(∫ z : ℝ,(V0 z)^2) := by
     rw [wEq HP,wEq A,wEq Q]
     calc
      _=(∫ x : ℝ×ℝ,x.1*(A x)^2+8*(x.1*(Q x)^2)+4*(vr x*vrr x)+4*(vr x*vzz x) ∂nu) := by
       apply MeasureTheory.integral_congr_ae
       filter_upwards [posBase] with x hx
       exact pointEnergy x hx
      _=(∫ x : ℝ×ℝ,x.1*(A x)^2 ∂nu)+8*(∫ x : ℝ×ℝ,x.1*(Q x)^2 ∂nu)+4*(∫ x : ℝ×ℝ,vr x*vrr x ∂nu)+4*(∫ x : ℝ×ℝ,vr x*vzz x ∂nu) := by
       have s1 := MeasureTheory.integral_add ((wA.add (wQ.const_mul 8)).add (pR.const_mul 4)) (pZ.const_mul 4)
       have s2 := MeasureTheory.integral_add (wA.add (wQ.const_mul 8)) (pR.const_mul 4)
       have s3 := MeasureTheory.integral_add wA (wQ.const_mul 8)
       simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul] at s1 s2 s3
       rw [s1,s2,s3,MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul]
      _=_ := by rw [crossR,crossZ];ring
    have qInts : (∫ x : ℝ×ℝ,(Q x)^2 ∂mu)=(∫ x : ℝ×ℝ,(QR x)^2 ∂mu) :=
     MeasureTheory.integral_congr_ae (aeQR.fun_comp (fun y : ℝ => y^2))
    have energy : (∫ x : ℝ×ℝ,(HP x)^2 ∂mu)=
     (∫ x : ℝ×ℝ,(A x)^2 ∂mu)+8*(∫ x : ℝ×ℝ,(QR x)^2 ∂mu)+2*(∫ z : ℝ,(V0 z)^2) := by
     rw [←qInts];exact energy0
    have normSq (F : ℝ×ℝ → ℝ) (hf : MeasureTheory.MemLp F 2 mu) :
     (MeasureTheory.eLpNorm F 2 mu).toReal^2=(∫ x : ℝ×ℝ,(F x)^2 ∂mu) := by
     rw [←MeasureTheory.Lp.norm_toLp F hf]
     calc
      ‖hf.toLp F‖^2=inner ℝ (hf.toLp F) (hf.toLp F) := (real_inner_self_eq_norm_sq _).symm
      _=_ := by
       rw [MeasureTheory.L2.inner_def]
       apply MeasureTheory.integral_congr_ae
       filter_upwards [hf.coeFn_toLp] with x hx
       simp [hx,real_inner_self_eq_norm_sq,Real.norm_eq_abs]
    have sq8 : 8*(MeasureTheory.eLpNorm QR 2 mu).toReal^2≤(MeasureTheory.eLpNorm HP 2 mu).toReal^2 := by
     rw [normSq QR nQR,normSq HP nHP,energy]
     have hA : 0≤(∫ x : ℝ×ℝ,(A x)^2 ∂mu) := MeasureTheory.integral_nonneg (fun x => sq_nonneg _)
     have hV : 0≤(∫ z : ℝ,(V0 z)^2) := MeasureTheory.integral_nonneg (fun z => sq_nonneg _)
     nlinarith only [hA,hV]
    have sqrt8 : (MeasureTheory.eLpNorm QR 2 mu).toReal≤(MeasureTheory.eLpNorm HP 2 mu).toReal/Real.sqrt 8 := by
     have h8 : 0<Real.sqrt (8:ℝ) := Real.sqrt_pos.2 (by norm_num)
     apply (le_div_iff₀ h8).2
     apply (sq_le_sq₀ (mul_nonneg ENNReal.toReal_nonneg h8.le) ENNReal.toReal_nonneg).1
     rw [mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ)≤8)]
     nlinarith only [sq8]
    exact ⟨nQ,nQR,nA,nV0,aeQR,normQR,iQR,iA,iV0,energy,sq8,sqrt8⟩
  have quotient : (∀ G : SchwartzMap (ℝ×ℝ) ℝ,(∀ z : ℝ,G (0,z)=0) →
  let P : ℝ×ℝ → ℝ := fun x => fderiv ℝ G x (1,0)
  let Q : ℝ×ℝ → ℝ := fun x => if x.1=0 then P x else G x/(x.1:ℝ)
  ContDiff ℝ (↑(⊤:ℕ∞)) Q ∧
  (∀ r z : ℝ,Q (r,z)=∫ t in Set.Icc (0:ℝ) 1,P (t*r,z)) ∧
  (∀ z : ℝ,Q (0,z)=P (0,z)) ∧
  (∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖Q x‖≤C)
  ) := by
   as_aux_lemma =>
    classical
    intro G ha
    dsimp only
    let P : SchwartzMap (ℝ×ℝ) ℝ :=
     SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℝ (1,0) (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ G)
    let Q : ℝ×ℝ → ℝ := fun x => if x.1=0 then P x else G x/(x.1:ℝ)
    let I : ℝ×ℝ → ℝ := fun x => ∫ t in Set.Icc (0:ℝ) 1,P (t*x.1,x.2)
    have drow (r z : ℝ) : HasDerivAt (fun s : ℝ => G (s,z)) (P (r,z)) r := by
     have hp : HasDerivAt (fun s : ℝ => (s,z)) (1,0) r := (hasDerivAt_id r).prodMk (hasDerivAt_const r z)
     exact G.differentiableAt.hasFDerivAt.comp_hasDerivAt r hp
    have qi (r z : ℝ) : Q (r,z)=I (r,z) := by
     by_cases hr : r=0
     · subst r
       simp [Q,I]
     · have hi : r • I (r,z)=G (r,z) := by
        have hh := intervalIntegral.integral_unitInterval_deriv_eq_sub (𝕜:=ℝ)
         (f:=fun s : ℝ => G (s,z)) (f':=fun s : ℝ => P (s,z)) (z₀:=0) (z₁:=r)
         (by fun_prop)
         (fun t ht => by simpa only [zero_add,smul_eq_mul] using drow (t*r) z)
        rw [intervalIntegral.integral_of_le (by norm_num : (0:ℝ)≤1),←MeasureTheory.integral_Icc_eq_integral_Ioc] at hh
        simpa only [zero_add,smul_eq_mul,ha,sub_zero,add_zero] using hh
       have hc : r*I (r,z)=G (r,z) := by simpa only [smul_eq_mul] using hi
       have rn : r≠0 := hr
       dsimp only [Q]
       rw [if_neg hr]
       exact (div_eq_iff rn).2 (by simpa only [mul_comm] using hc.symm)
    have he : Q=I := funext (fun x => qi x.1 x.2)
    have smoothI : ContDiff ℝ (↑(⊤:ℕ∞)) I := by
     have sm : ContDiff ℝ (↑(⊤:ℕ∞)) (Function.uncurry (fun (x : ℝ×ℝ) (t : ℝ) => P (t*x.1,x.2))) := by
      apply (P.smooth ⊤).comp
      fun_prop
     exact ContDiff.parametric_integral (μ:=MeasureTheory.volume) (k:=Set.Icc (0:ℝ) 1)
      isCompact_Icc (by exact Set.Subset.rfl) (by simp) sm
    have rapid (k : ℕ) : ∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖Q x‖≤C := by
     let A : ℝ := 2^k*(Finset.Iic (k,0)).sup (fun m => SchwartzMap.seminorm ℝ m.1 m.2) P
     let C : ℝ := |A|+1
     have cp : 0≤C := by positivity
     have hp (x : ℝ×ℝ) : (1+‖x‖)^k*‖P x‖≤C := by
      have hh : (1+‖x‖)^k*‖P x‖≤A := by
       simpa only [A,norm_iteratedFDeriv_zero] using
        SchwartzMap.one_add_le_sup_seminorm_apply (𝕜:=ℝ) (m:=(k,0)) (k:=k) (n:=0) le_rfl le_rfl P x
      exact hh.trans ((le_abs_self A).trans (by dsimp only [C];linarith))
     obtain ⟨B,bp,hb⟩ := G.decay k 0
     have hb' (x : ℝ×ℝ) : ‖x‖^k*‖G x‖≤B := by simpa only [norm_iteratedFDeriv_zero] using hb x
     refine ⟨C+B,by linarith,?_⟩
     intro x
     by_cases hs : ‖x.1‖≤1
     · have hf (t : ℝ) : ‖x‖^k*‖P (t*x.1,x.2)‖≤C := by
        have hn : ‖x‖≤1+‖(t*x.1,x.2)‖ := by
         rw [Prod.norm_def]
         apply max_le
         · exact hs.trans (by have := norm_nonneg (t*x.1,x.2);linarith)
         · exact (le_max_right ‖t*x.1‖ ‖x.2‖).trans (by simp [Prod.norm_def])
        exact (by gcongr : ‖x‖^k*‖P (t*x.1,x.2)‖≤(1+‖(t*x.1,x.2)‖)^k*‖P (t*x.1,x.2)‖).trans (hp _)
       have hh := MeasureTheory.norm_setIntegral_le_of_norm_le_const
        (μ:=MeasureTheory.volume) (s:=Set.Icc (0:ℝ) 1)
        (f:=fun t : ℝ => (‖x‖^k) • P (t*x.1,x.2)) (C:=C) (by simp)
        (fun t ht => by simpa only [norm_smul,norm_pow,norm_norm] using hf t)
       have hq : ‖x‖^k*‖Q x‖≤C := by
        rw [he]
        rw [MeasureTheory.integral_smul] at hh
        have hh' : ‖(‖x‖^k) • I x‖≤C := by simpa [I,MeasureTheory.measureReal_def] using hh
        simpa only [norm_smul,norm_pow,norm_norm] using hh'
       exact hq.trans (by linarith)
     · have hn : 1<‖x.1‖ := lt_of_not_ge hs
       have hr : x.1≠0 := by intro h;rw [h,norm_zero] at hn;linarith
       have hq : ‖Q x‖≤‖G x‖ := by
        dsimp only [Q]
        rw [if_neg hr,norm_div]
        exact div_le_self (norm_nonneg _) hn.le
       exact (mul_le_mul_of_nonneg_left hq (by positivity)).trans ((hb' x).trans (by linarith))
    refine ⟨?_,?_,?_,rapid⟩
    · change ContDiff ℝ (↑(⊤:ℕ∞)) Q
      rw [he];exact smoothI
    · exact qi
    · intro z;simp only [Q,ite_true]
  have fullB : (let Vec : Type := (ℝ×ℝ)×ℝ
  ∀ u : Vec → Vec,
  (∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) →
  (∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
   (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,
     (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2)) →
  let g : ℝ×ℝ → ℝ := fun x => (u ((x.1,0),x.2)).1.1
  let P : ℝ×ℝ → ℝ := fun x => deriv (fun r : ℝ => g (r,x.2)) x.1
  let U : ℝ×ℝ → ℝ := fun x => if x.1=0 then P x else g x/x.1
  ∃ f v : SchwartzMap (ℝ×ℝ) ℝ,
  (∀ x : ℝ×ℝ,f x=g x) ∧ (∀ x : ℝ×ℝ,v x=U x) ∧
  (∀ r z : ℝ,U (r,z)=fderiv ℝ (fun x : Vec => (u x).1.2) ((r,0),z) ((0,1),0)) ∧
  (∀ r z : ℝ,g (-r,z)= -g (r,z)) ∧ (∀ z : ℝ,g (0,z)=0) ∧
  ContDiff ℝ (↑(⊤:ℕ∞)) U ∧
  (∀ r z : ℝ,U (r,z)=∫ t in Set.Icc (0:ℝ) 1,P (t*r,z)) ∧
  (∀ z : ℝ,U (0,z)=deriv (fun r : ℝ => g (r,z)) 0) ∧
  (∀ r z : ℝ,U (-r,z)=U (r,z)) ∧
  (∀ z : ℝ,fderiv ℝ U (0,z) (1,0)=0) ∧
  (∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖U x‖≤C) ∧
  (∀ k n : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖iteratedFDeriv ℝ n U x‖≤C)
  ) := by
   as_aux_lemma =>
    dsimp only
    intro u hs rot
    try dsimp only
    let Vec : Type := (ℝ×ℝ)×ℝ
    let g : ℝ×ℝ → ℝ := fun x => (u ((x.1,0),x.2)).1.1
    let P : ℝ×ℝ → ℝ := fun x => deriv (fun r : ℝ => g (r,x.2)) x.1
    let U : ℝ×ℝ → ℝ := fun x => if x.1=0 then P x else g x/x.1
    obtain ⟨su,hu⟩ := hs
    let L : (ℝ×ℝ) →L[ℝ] Vec :=
     ((ContinuousLinearMap.fst ℝ ℝ ℝ).prod (0 : (ℝ×ℝ) →L[ℝ] ℝ)).prod
     (ContinuousLinearMap.snd ℝ ℝ ℝ)
    have lnorm (x : ℝ×ℝ) : ‖L x‖=‖x‖ := by
     change max (max ‖x.1‖ ‖(0:ℝ)‖) ‖x.2‖=max ‖x.1‖ ‖x.2‖
     rw [norm_zero,max_eq_left (norm_nonneg _)]
    have growth : ∃ (k : ℕ) (C : ℝ),∀ x : ℝ×ℝ,‖x‖≤C*(1+‖L x‖)^k := by
     refine ⟨1,1,?_⟩
     intro x
     rw [lnorm]
     simp only [pow_one,one_mul]
     linarith
    let first : Vec →L[ℝ] ℝ := (ContinuousLinearMap.fst ℝ ℝ ℝ).comp
     (ContinuousLinearMap.fst ℝ (ℝ×ℝ) ℝ)
    let f : SchwartzMap (ℝ×ℝ) ℝ := SchwartzMap.postcompCLM first
     (SchwartzMap.compCLM ℝ L.hasTemperateGrowth growth su)
    have feq (x : ℝ×ℝ) : f x=g x := by
     change (su ((x.1,0),x.2)).1.1=(u ((x.1,0),x.2)).1.1
     rw [hu]
    have odd (r z : ℝ) : g (-r,z)= -g (r,z) := by
     have h := congrArg (fun x : Vec => x.1.1) (rot r 0 z Real.pi)
     simpa [g,Real.cos_pi,Real.sin_pi] using h
    have zero (z : ℝ) : g (0,z)=0 := by
     have h := odd 0 z
     simp only [neg_zero] at h
     linarith
    have fzero (z : ℝ) : f (0,z)=0 := (feq _).trans (zero z)
    have derivEq (x : ℝ×ℝ) : fderiv ℝ f x (1,0)=P x := by
     have row : (fun r : ℝ => f (r,x.2))=(fun r : ℝ => g (r,x.2)) :=
      funext (fun r => feq (r,x.2))
     have hp : HasDerivAt (fun r : ℝ => (r,x.2)) (1,0) x.1 :=
      (hasDerivAt_id x.1).prodMk (hasDerivAt_const x.1 x.2)
     have hd := f.differentiableAt.hasFDerivAt.comp_hasDerivAt x.1 hp
     exact hd.deriv.symm.trans (congrArg (fun h : ℝ → ℝ => deriv h x.1) row)
    let Q : ℝ×ℝ → ℝ := fun x => if x.1=0 then fderiv ℝ f x (1,0) else f x/x.1
    have uq : U=Q := by
     funext x
     dsimp only [U,Q]
     rw [derivEq,feq]
    obtain ⟨smoothQ,qint,qaxis,rapidQ⟩ := quotient f fzero
    have smoothU : ContDiff ℝ (↑(⊤:ℕ∞)) U := by rw [uq];exact smoothQ
    have integralU (r z : ℝ) : U (r,z)=∫ t in Set.Icc (0:ℝ) 1,P (t*r,z) := by
     rw [uq]
     change Q (r,z)=_
     exact (qint r z).trans (MeasureTheory.integral_congr_ae
      (Filter.Eventually.of_forall (fun t => derivEq (t*r,z))))
    have axisU (z : ℝ) : U (0,z)=deriv (fun r : ℝ => g (r,z)) 0 := by
     simp only [U,ite_true,P]
    have evenU (r z : ℝ) : U (-r,z)=U (r,z) := by
     by_cases hr : r=0
     · subst r;rw [neg_zero]
     · simp only [U,if_neg hr,if_neg (neg_ne_zero.mpr hr),odd]
       field_simp [hr]
    have axisDeriv (z : ℝ) : fderiv ℝ U (0,z) (1,0)=0 := by
     let A : ℝ := fderiv ℝ U (0,z) (1,0)
     have hp : HasDerivAt (fun r : ℝ => (r,z)) (1,0) 0 :=
      (hasDerivAt_id 0).prodMk (hasDerivAt_const 0 z)
     have hd : HasDerivAt (fun r : ℝ => U (r,z)) A 0 :=
      (smoothU.differentiable (by simp)).differentiableAt.hasFDerivAt.comp_hasDerivAt 0 hp
     have hn : deriv (fun r : ℝ => U (-r,z)) 0= -A := by
      have hh := hd.scomp_of_eq (0:ℝ) (hasDerivAt_id (0:ℝ)).neg (by simp)
      convert! hh.deriv using 1 <;> try simp only [Function.comp_apply,neg_one_smul] <;> try rfl
     have ef : (fun r : ℝ => U (-r,z))=(fun r : ℝ => U (r,z)) := funext (fun r => evenU r z)
     have eq : -A=A := hn.symm.trans ((congrArg (fun h : ℝ → ℝ => deriv h 0) ef).trans hd.deriv)
     change A=0
     linarith
    have rapidU : ∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖U x‖≤C := by
     rw [uq]
     exact rapidQ
    let second : Vec →L[ℝ] ℝ := (ContinuousLinearMap.snd ℝ ℝ ℝ).comp
     (ContinuousLinearMap.fst ℝ (ℝ×ℝ) ℝ)
    let s2 : SchwartzMap Vec ℝ := SchwartzMap.postcompCLM second su
    let ey : Vec := ((0,1),0)
    let dy : SchwartzMap Vec ℝ := SchwartzMap.evalCLM ℝ Vec ℝ ey (SchwartzMap.fderivCLM ℝ Vec ℝ s2)
    let v : SchwartzMap (ℝ×ℝ) ℝ := SchwartzMap.compCLM ℝ L.hasTemperateGrowth growth dy
    let G2 : Vec → ℝ := fun x => (u x).1.2
    have es2 : (s2 : Vec → ℝ)=G2 := by
     funext x
     change (su x).1.2=(u x).1.2
     rw [hu]
    have readv (x : ℝ×ℝ) : v x=fderiv ℝ G2 ((x.1,0),x.2) ey := by
     change fderiv ℝ s2 ((x.1,0),x.2) ey=_
     rw [es2]
    have angular (r z : ℝ) : r*v (r,z)=g (r,z) := by
     have hp : HasDerivAt (fun t : ℝ => ((r*Real.cos t,r*Real.sin t),z)) (((0,r),0) : Vec) 0 := by
      convert (((Real.hasDerivAt_cos (0:ℝ)).const_mul r).prodMk
       ((Real.hasDerivAt_sin (0:ℝ)).const_mul r)).prodMk (hasDerivAt_const (0:ℝ) z) using 1 <;> simp
     have tangent : (((0,r),0) : Vec)=r • ey := by
      change (((0:ℝ),r),0)=((r*0,r*1),r*0)
      simp
     have dc : fderiv ℝ s2 ((r,0),z) ((0,r),0)=r*v (r,z) := by
      rw [tangent,map_smul]
      rfl
     have chain := s2.differentiableAt.hasFDerivAt.comp_hasDerivAt 0 hp
     have dl : deriv (fun t : ℝ => s2 ((r*Real.cos t,r*Real.sin t),z)) 0=r*v (r,z) := by
      convert! chain.deriv using 1 <;> try simp only [Real.cos_zero,Real.sin_zero,mul_one,mul_zero,dc,Function.comp_apply] <;> try rfl
     have dr : HasDerivAt (fun t : ℝ => g (r,z)*Real.sin t+G2 ((r,0),z)*Real.cos t) (g (r,z)) 0 := by
      convert ((Real.hasDerivAt_sin (0:ℝ)).const_mul (g (r,z))).add
       ((Real.hasDerivAt_cos (0:ℝ)).const_mul (G2 ((r,0),z))) using 1 <;> simp
     have ef : (fun t : ℝ => s2 ((r*Real.cos t,r*Real.sin t),z))=
       (fun t : ℝ => g (r,z)*Real.sin t+G2 ((r,0),z)*Real.cos t) := by
      funext t
      change (su ((r*Real.cos t,r*Real.sin t),z)).1.2=_
      rw [hu]
      have h := congrArg (fun x : Vec => x.1.2) (rot r 0 z t)
      simpa [g,G2] using h
     exact dl.symm.trans ((congrArg (fun h : ℝ → ℝ => deriv h 0) ef).trans dr.deriv)
    have off (r z : ℝ) (hr : r≠0) : v (r,z)=U (r,z) := by
     dsimp only [U]
     rw [if_neg hr]
     apply (eq_div_iff hr).2
     simpa only [mul_comm] using angular r z
    have veq (x : ℝ×ℝ) : v x=U x := by
     by_cases hr : x.1=0
     · obtain ⟨r,z⟩ := x
       change r=0 at hr
       subst r
       have cv : Continuous (fun r : ℝ => v (r,z)) := v.continuous.comp (continuous_id.prodMk continuous_const)
       have cu : Continuous (fun r : ℝ => U (r,z)) := smoothU.continuous.comp (continuous_id.prodMk continuous_const)
       have ev : (fun r : ℝ => v (r,z))=ᶠ[nhdsWithin (0:ℝ) (Set.Ioi 0)] (fun r : ℝ => U (r,z)) := by
        filter_upwards [self_mem_nhdsWithin] with r h
        exact off r z (ne_of_gt h)
       exact tendsto_nhds_unique cv.continuousAt.continuousWithinAt
        (cu.continuousAt.continuousWithinAt.congr' ev.symm)
     · exact off x.1 x.2 hr
    have transverse (r z : ℝ) : U (r,z)=fderiv ℝ (fun x : Vec => (u x).1.2) ((r,0),z) ((0,1),0) :=
     (veq (r,z)).symm.trans (readv (r,z))
    have allDecay (k n : ℕ) : ∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖iteratedFDeriv ℝ n U x‖≤C := by
     obtain ⟨C,hC,h⟩ := v.decay k n
     refine ⟨C,hC.le,?_⟩
     rw [←show (v : ℝ×ℝ → ℝ)=U from funext veq]
     exact h
    exact ⟨f,v,feq,veq,transverse,odd,zero,smoothU,integralU,axisU,evenU,axisDeriv,rapidU,allDecay⟩
    
    
    
  have fullW : (∀ g : ℝ×ℝ → ℝ,Continuous g →
  (∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖g x‖≤C) →
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  MeasureTheory.MemLp g 2 mu
  ) := by
   as_aux_lemma =>
    intro g c rr
    dsimp only
    let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
    let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    change MeasureTheory.MemLp g 2 mu
    let n : ℕ := (MeasureTheory.volume : MeasureTheory.Measure ℝ).integrablePower
    let wz : ℝ → ℝ := fun z => (1+‖z‖)^(-(n:ℝ))
    have iz : MeasureTheory.Integrable wz := MeasureTheory.Measure.integrable_pow_neg_integrablePower MeasureTheory.volume
    have iprod : MeasureTheory.Integrable (fun x : ℝ×ℝ => wz x.1*wz x.2) := by
     change MeasureTheory.Integrable (fun x : ℝ×ℝ => wz x.1*wz x.2) ((MeasureTheory.volume : MeasureTheory.Measure ℝ).prod MeasureTheory.volume)
     exact iz.mul_prod iz
    let v : ℝ×ℝ → ℝ := fun x => (1+‖x‖)^(-((2*n:ℕ):ℝ))
    have mv : Measurable v := by fun_prop
    have hv (x : ℝ×ℝ) : ‖v x‖≤wz x.1*wz x.2 := by
     rw [Real.norm_of_nonneg (by dsimp only [v];positivity)]
     have hn1 : 1+‖x.1‖≤1+‖x‖ := by simp only [Prod.norm_def];gcongr;exact le_max_left _ _
     have hn2 : 1+‖x.2‖≤1+‖x‖ := by simp only [Prod.norm_def];gcongr;exact le_max_right _ _
     have hp : (1+‖x.1‖)^n*(1+‖x.2‖)^n≤(1+‖x‖)^(2*n) := by
      calc
       _≤(1+‖x‖)^n*(1+‖x‖)^n := by gcongr
       _=(1+‖x‖)^(2*n) := by rw [←pow_add];congr 1;omega
     dsimp only [v,wz]
     rw [Real.rpow_neg (by positivity),Real.rpow_natCast,
      Real.rpow_neg (by positivity),Real.rpow_natCast,
      Real.rpow_neg (by positivity),Real.rpow_natCast,←mul_inv]
     exact (inv_le_inv₀ (by positivity) (by positivity)).2 hp
    have iv : MeasureTheory.Integrable v := iprod.mono' mv.aestronglyMeasurable (Filter.Eventually.of_forall hv)
    letI : MeasureTheory.Measure.HasTemperateGrowth (MeasureTheory.volume : MeasureTheory.Measure (ℝ×ℝ)) := ⟨⟨2*n,iv⟩⟩
    let N : ℕ := (MeasureTheory.volume : MeasureTheory.Measure (ℝ×ℝ)).integrablePower
    obtain ⟨C0,p0,b0⟩ := rr 0
    obtain ⟨C1,p1,b1⟩ := rr 1
    obtain ⟨CN,pN,bN⟩ := rr (N+1)
    have b0' (x : ℝ×ℝ) : ‖g x‖≤C0 := by simpa only [pow_zero,one_mul] using b0 x
    have b1' (x : ℝ×ℝ) : ‖x‖*‖g x‖≤C1 := by simpa only [pow_one] using b1 x
    let f : ℝ×ℝ → ℝ := fun x => max x.1 0*‖g x‖^2
    have cf : Continuous f := by fun_prop
    have hn (x : ℝ×ℝ) : max x.1 0≤‖x‖ := by
     rw [Prod.norm_def]
     exact max_le ((le_abs_self x.1).trans (le_max_left _ _)) (by positivity)
    have hf (x : ℝ×ℝ) : ‖f x‖≤C1*C0 := by
     rw [Real.norm_of_nonneg (by dsimp only [f];positivity)]
     calc
      _≤‖x‖*‖g x‖^2 := mul_le_mul_of_nonneg_right (hn x) (sq_nonneg _)
      _=(‖x‖*‖g x‖)*‖g x‖ := by ring
      _≤C1*C0 := mul_le_mul (b1' x) (b0' x) (norm_nonneg _) p1
    have hfN (x : ℝ×ℝ) : ‖x‖^(0+N)*‖f x‖≤CN*C0 := by
     rw [Real.norm_of_nonneg (by dsimp only [f];positivity)]
     change ‖x‖^(0+N)*(max x.1 0*‖g x‖^2)≤CN*C0
     calc
      _≤‖x‖^N*(‖x‖*‖g x‖^2) := by simp only [zero_add];gcongr;exact hn x
      _=(‖x‖^(N+1)*‖g x‖)*‖g x‖ := by rw [pow_succ];ring
      _≤CN*C0 := mul_le_mul (bN x) (b0' x) (norm_nonneg _) pN
    have iff0 : MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖f x‖) := by
     simpa only [pow_zero,one_mul] using integrable_of_le_of_pow_mul_le (μ:=(MeasureTheory.volume : MeasureTheory.Measure (ℝ×ℝ))) (f:=f) (k:=0) hf hfN cf.aestronglyMeasurable
    have iff1 : MeasureTheory.Integrable f := iff0.congr (Filter.Eventually.of_forall (fun x => Real.norm_of_nonneg (by dsimp only [f];positivity)))
    have ml : m0.prod MeasureTheory.volume≤(MeasureTheory.volume : MeasureTheory.Measure (ℝ×ℝ)) := by
     change m0.prod MeasureTheory.volume≤(MeasureTheory.volume : MeasureTheory.Measure ℝ).prod MeasureTheory.volume
     exact MeasureTheory.Measure.prod_mono MeasureTheory.Measure.restrict_le_self le_rfl
    have iw : MeasureTheory.Integrable f (m0.prod MeasureTheory.volume) := iff1.mono_measure ml
    apply (MeasureTheory.memLp_two_iff_integrable_sq_norm (μ:=mu) c.measurable.aestronglyMeasurable).2
    change MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖g x‖^2) ((m0.withDensity (fun r : ℝ => ENNReal.ofReal r)).prod MeasureTheory.volume)
    rw [MeasureTheory.prod_withDensity_left (μ:=m0) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ)) (f:=fun r : ℝ => ENNReal.ofReal r) (by fun_prop)]
    rw [MeasureTheory.integrable_withDensity_iff_integrable_smul' (μ:=m0.prod MeasureTheory.volume) (f:=fun x : ℝ×ℝ => ENNReal.ofReal x.1) (by fun_prop) (Filter.Eventually.of_forall (fun x : ℝ×ℝ => ENNReal.ofReal_lt_top))]
    apply iw.congr
    exact Filter.Eventually.of_forall (fun x => by
     have he : (ENNReal.ofReal x.1).toReal=max x.1 0 := by
      by_cases hp : 0≤x.1
      · rw [ENNReal.toReal_ofReal hp,max_eq_left hp]
      · rw [ENNReal.ofReal_of_nonpos (le_of_not_ge hp),ENNReal.toReal_zero,max_eq_right (le_of_not_ge hp)]
     simp only [f,he,smul_eq_mul])
  try dsimp only
  intro u hs rot div
  try dsimp only
  let Vec : Type := (ℝ×ℝ)×ℝ
  let g : ℝ×ℝ → ℝ := fun x => (u ((x.1,0),x.2)).1.1
  let U : ℝ×ℝ → ℝ := fun x => if x.1=0 then deriv (fun r : ℝ => g (r,x.2)) 0 else g x/x.1
  let R1 : ℝ×ℝ → ℝ := fun x => fderiv ℝ U x (1,0)
  let R2 : ℝ×ℝ → ℝ := fun x => fderiv ℝ R1 x (1,0)
  let Z1 : ℝ×ℝ → ℝ := fun x => fderiv ℝ U x (0,1)
  let Z2 : ℝ×ℝ → ℝ := fun x => fderiv ℝ Z1 x (0,1)
  let Q : ℝ×ℝ → ℝ := fun x => if x.1=0 then R2 x else R1 x/x.1
  let HP : ℝ×ℝ → ℝ := fun x => R2 x+3*Q x+Z2 x
  let OP : ℝ×ℝ → ℝ := fun x => if x.1=0 then 0 else
   (deriv (fun z : ℝ => (u ((x.1,0),z)).1.1) x.2-
    deriv (fun r : ℝ => (u ((r,0),x.2)).2) x.1)/x.1
  let OPz : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => OP (x.1,z)) x.2
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  obtain ⟨f,v,feq,veqB,transB,odd,zero,smoothUB,uint,uaxis,ueven,axisB,rapidU,decayU⟩ := fullB u hs rot
  let UB : ℝ×ℝ → ℝ := fun x => if x.1=0 then deriv (fun r : ℝ => g (r,x.2)) x.1 else g x/x.1
  have ubeq : UB=U := by
   funext x
   dsimp only [UB,U]
   split_ifs with hx
   · rw [hx]
   · rfl
  have veq (x : ℝ×ℝ) : v x=U x := (veqB x).trans (congrFun ubeq x)
  have transverse (r z : ℝ) : U (r,z)=fderiv ℝ (fun x : Vec => (u x).1.2) ((r,0),z) ((0,1),0) :=
   (congrFun ubeq (r,z)).symm.trans (transB r z)
  have vf : (v : ℝ×ℝ → ℝ)=U := funext veq
  have axisR (z : ℝ) : R1 (0,z)=0 := by
   change fderiv ℝ U (0,z) (1,0)=0
   rw [←ubeq]
   exact axisB z
  let d : (ℝ×ℝ) → SchwartzMap (ℝ×ℝ) ℝ → SchwartzMap (ℝ×ℝ) ℝ := fun a F =>
   SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℝ a (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ F)
  let vr := d (1,0) v
  let vz := d (0,1) v
  let vrr := d (1,0) vr
  let vzz := d (0,1) vz
  have vrEq : (vr : ℝ×ℝ → ℝ)=R1 := by
   funext x
   change fderiv ℝ v x (1,0)=R1 x
   rw [vf]
  have vzEq : (vz : ℝ×ℝ → ℝ)=Z1 := by
   funext x
   change fderiv ℝ v x (0,1)=Z1 x
   rw [vf]
  have vrrEq : (vrr : ℝ×ℝ → ℝ)=R2 := by
   funext x
   change fderiv ℝ vr x (1,0)=R2 x
   rw [vrEq]
  have vzzEq : (vzz : ℝ×ℝ → ℝ)=Z2 := by
   funext x
   change fderiv ℝ vz x (0,1)=Z2 x
   rw [vzEq]
  have rowR (F : SchwartzMap (ℝ×ℝ) ℝ) (r z : ℝ) : HasDerivAt (fun t : ℝ => F (t,z)) (d (1,0) F (r,z)) r :=
   F.differentiableAt.hasFDerivAt.comp_hasDerivAt r ((hasDerivAt_id r).prodMk (hasDerivAt_const r z))
  have rowZ (F : SchwartzMap (ℝ×ℝ) ℝ) (r z : ℝ) : HasDerivAt (fun t : ℝ => F (r,t)) (d (0,1) F (r,z)) z :=
   F.differentiableAt.hasFDerivAt.comp_hasDerivAt z ((hasDerivAt_const z r).prodMk (hasDerivAt_id z))
  obtain ⟨su,hu⟩ := hs
  let L : (ℝ×ℝ) →L[ℝ] Vec :=
   ((ContinuousLinearMap.fst ℝ ℝ ℝ).prod (0 : (ℝ×ℝ) →L[ℝ] ℝ)).prod (ContinuousLinearMap.snd ℝ ℝ ℝ)
  have lnorm (x : ℝ×ℝ) : ‖L x‖=‖x‖ := by
   change max (max ‖x.1‖ ‖(0:ℝ)‖) ‖x.2‖=max ‖x.1‖ ‖x.2‖
   rw [norm_zero,max_eq_left (norm_nonneg _)]
  have growth : ∃ (k : ℕ) (C : ℝ),∀ x : ℝ×ℝ,‖x‖≤C*(1+‖L x‖)^k := by
   refine ⟨1,1,?_⟩
   intro x
   rw [lnorm]
   simp only [pow_one,one_mul]
   linarith
  let h : SchwartzMap (ℝ×ℝ) ℝ := SchwartzMap.postcompCLM (ContinuousLinearMap.snd ℝ (ℝ×ℝ) ℝ)
   (SchwartzMap.compCLM ℝ L.hasTemperateGrowth growth su)
  have heq (r z : ℝ) : h (r,z)=(u ((r,0),z)).2 := by
   change (su ((r,0),z)).2=(u ((r,0),z)).2
   rw [hu]
  let hrS := d (1,0) h
  let hzS := d (0,1) h
  let hrzS := d (0,1) hrS
  let hzrS := d (1,0) hzS
  let second : Vec →L[ℝ] ℝ := (ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ×ℝ) ℝ)
  let s2 : SchwartzMap Vec ℝ := SchwartzMap.postcompCLM second su
  have s2eq : (s2 : Vec → ℝ)=(fun x : Vec => (u x).1.2) := by
   funext x
   change (su x).1.2=(u x).1.2
   rw [hu]
  have dy (r z : ℝ) : deriv (fun t : ℝ => (u ((r,t),z)).1.2) 0=U (r,z) := by
   have hd : HasDerivAt (fun t : ℝ => s2 ((r,t),z)) (fderiv ℝ s2 ((r,0),z) ((0,1),0)) 0 :=
    s2.differentiableAt.hasFDerivAt.comp_hasDerivAt 0
     (((hasDerivAt_const (0:ℝ) r).prodMk (hasDerivAt_id (0:ℝ))).prodMk (hasDerivAt_const (0:ℝ) z))
   have ef : (fun t : ℝ => s2 ((r,t),z))=(fun t : ℝ => (u ((r,t),z)).1.2) := by
    funext t;exact congrFun s2eq ((r,t),z)
   calc
    _=deriv (fun t : ℝ => s2 ((r,t),z)) 0 := congrArg (fun F : ℝ → ℝ => deriv F 0) ef.symm
    _=fderiv ℝ s2 ((r,0),z) ((0,1),0) := hd.deriv
    _=fderiv ℝ (fun x : Vec => (u x).1.2) ((r,0),z) ((0,1),0) := by rw [s2eq]
    _=U (r,z) := (transverse r z).symm
  have gm (r z : ℝ) : f (r,z)=r*v (r,z) := by
   rw [feq,veq]
   by_cases hr : r=0
   · subst r;rw [zero,zero_mul]
   · dsimp only [U]
     rw [if_neg hr]
     field_simp [hr]
     rfl
  have gder (r z : ℝ) : d (1,0) f (r,z)=v (r,z)+r*vr (r,z) := by
   have ef : (fun t : ℝ => f (t,z))=(fun t : ℝ => t*v (t,z)) := funext (fun t => gm t z)
   have hd : HasDerivAt (fun t : ℝ => t*v (t,z)) (v (r,z)+r*vr (r,z)) r := by
    convert! (hasDerivAt_id r).mul (rowR v r z) using 1 <;> simp only [one_mul,id_eq,vr]
   calc
    _=deriv (fun t : ℝ => f (t,z)) r := (rowR f r z).deriv.symm
    _=deriv (fun t : ℝ => t*v (t,z)) r := congrArg (fun F : ℝ → ℝ => deriv F r) ef
    _=_ := hd.deriv
  have hzEq (r z : ℝ) : hzS (r,z)= -2*v (r,z)-r*vr (r,z) := by
   have dv := div r 0 z
   have fg : (fun t : ℝ => (u ((t,0),z)).1.1)=(fun t : ℝ => f (t,z)) := funext (fun t => (feq (t,z)).symm)
   have hh : (fun t : ℝ => (u ((r,0),t)).2)=(fun t : ℝ => h (r,t)) := funext (fun t => (heq r t).symm)
   rw [fg,hh,(rowR f r z).deriv,(rowZ h r z).deriv,dy,gder,←veq (r,z)] at dv
   change v (r,z)+r*vr (r,z)+v (r,z)+hzS (r,z)=0 at dv
   linarith
  have cyl (r z : ℝ) : deriv (fun t : ℝ => (u ((r,0),t)).2) z= -2*U (r,z)-r*R1 (r,z) := by
   rw [show (fun t : ℝ => (u ((r,0),t)).2)=(fun t => h (r,t)) from funext (fun t => (heq r t).symm)]
   rw [(rowZ h r z).deriv]
   change hzS (r,z)=_
   rw [hzEq,veq,show vr (r,z)=R1 (r,z) from congrFun vrEq (r,z)]
  have hzrEq (r z : ℝ) : hzrS (r,z)= -3*vr (r,z)-r*vrr (r,z) := by
   have ef : (fun t : ℝ => hzS (t,z))=(fun t : ℝ => -2*v (t,z)-t*vr (t,z)) := funext (fun t => hzEq t z)
   have hd : HasDerivAt (fun t : ℝ => -2*v (t,z)-t*vr (t,z)) (-3*vr (r,z)-r*vrr (r,z)) r := by
    convert! ((rowR v r z).const_mul (-2)).sub ((hasDerivAt_id r).mul (rowR vr r z)) using 1 <;> simp only [one_mul,id_eq,vr,vrr] <;> ring
   calc
    _=deriv (fun t : ℝ => hzS (t,z)) r := (rowR hzS r z).deriv.symm
    _=deriv (fun t : ℝ => -2*v (t,z)-t*vr (t,z)) r := congrArg (fun F : ℝ → ℝ => deriv F r) ef
    _=_ := hd.deriv
  have evalSecond (F : SchwartzMap (ℝ×ℝ) ℝ) (a b : ℝ×ℝ) (x : ℝ×ℝ) :
   fderiv ℝ (fun y => fderiv ℝ F y a) x b=fderiv ℝ (fderiv ℝ F) x b a := by
   have cd : DifferentiableAt ℝ (fderiv ℝ F) x := (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ F).differentiableAt
   rw [fderiv_clm_apply cd (differentiableAt_const a)]
   simp
  have mixed (F : SchwartzMap (ℝ×ℝ) ℝ) (x : ℝ×ℝ) : d (0,1) (d (1,0) F) x=d (1,0) (d (0,1) F) x := by
   change fderiv ℝ (fun y => fderiv ℝ F y (1,0)) x (0,1)=fderiv ℝ (fun y => fderiv ℝ F y (0,1)) x (1,0)
   rw [evalSecond,evalSecond]
   exact second_derivative_symmetric_of_eventually_of_real
    (Filter.Eventually.of_forall (fun y => F.hasFDerivAt y))
    ((SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ F).hasFDerivAt x) (0,1) (1,0)
  have hrzEq (r z : ℝ) : hrzS (r,z)= -3*vr (r,z)-r*vrr (r,z) := (mixed h (r,z)).trans (hzrEq r z)
  have gz (r z : ℝ) : d (0,1) f (r,z)=r*vz (r,z) := by
   have ef : (fun t : ℝ => f (r,t))=(fun t : ℝ => r*v (r,t)) := funext (fun t => gm r t)
   have hd : HasDerivAt (fun t : ℝ => r*v (r,t)) (r*vz (r,z)) z := (rowZ v r z).const_mul r
   calc
    _=deriv (fun t : ℝ => f (r,t)) z := (rowZ f r z).deriv.symm
    _=deriv (fun t : ℝ => r*v (r,t)) z := congrArg (fun F : ℝ → ℝ => deriv F z) ef
    _=_ := hd.deriv
  have opEq (r z : ℝ) (hr : r≠0) : OP (r,z)=vz (r,z)-hrS (r,z)/r := by
   have fg : (fun t : ℝ => (u ((r,0),t)).1.1)=(fun t : ℝ => f (r,t)) := funext (fun t => (feq (r,t)).symm)
   have hh : (fun t : ℝ => (u ((t,0),z)).2)=(fun t : ℝ => h (t,z)) := funext (fun t => (heq t z).symm)
   dsimp only [OP]
   rw [if_neg hr,fg,hh,(rowZ f r z).deriv,(rowR h r z).deriv,gz]
   change (r*vz (r,z)-hrS (r,z))/r=_
   field_simp [hr]
  have opzEq (r z : ℝ) (hr : r≠0) : OPz (r,z)=vzz (r,z)-hrzS (r,z)/r := by
   have ef : (fun t : ℝ => OP (r,t))=(fun t : ℝ => vz (r,t)-hrS (r,t)/r) := funext (fun t => opEq r t hr)
   have hd : HasDerivAt (fun t : ℝ => vz (r,t)-hrS (r,t)/r) (vzz (r,z)-hrzS (r,z)/r) z :=
    (rowZ vz r z).sub ((rowZ hrS r z).div_const r)
   change deriv (fun t : ℝ => OP (r,t)) z=_
   rw [ef]
   exact hd.deriv
  have off (r : ℝ) (hr : 0<r) (z : ℝ) : HP (r,z)=OPz (r,z) := by
   rw [opzEq r z hr.ne',hrzEq]
   dsimp only [HP,Q]
   rw [if_neg hr.ne',←congrFun vrEq (r,z),←congrFun vrrEq (r,z),←congrFun vzzEq (r,z)]
   field_simp [hr.ne'] <;> ring
  have axHP (z : ℝ) : HP (0,z)=4*R2 (0,z)+Z2 (0,z) := by
   simp only [HP,Q,ite_true]
   ring
  have vr0 (z : ℝ) : vr (0,z)=0 := (congrFun vrEq (0,z)).trans (axisR z)
  obtain ⟨smoothQ,intQ,axQ,rapidQ⟩ := quotient vr vr0
  let Qv : ℝ×ℝ → ℝ := fun x => if x.1=0 then fderiv ℝ vr x (1,0) else vr x/x.1
  have qEq : Qv=Q := by
   funext x
   change (if x.1=0 then vrr x else vr x/x.1)=_
   rw [congrFun vrrEq x,congrFun vrEq x]
  have hpEq : HP=(fun x : ℝ×ℝ => vrr x+3*Qv x+vzz x) := by
   funext x
   dsimp only [HP]
   rw [←congrFun vrrEq x,←congrFun vzzEq x,←qEq]
  have smoothHP : ContDiff ℝ (↑(⊤:ℕ∞)) HP := by
   rw [hpEq]
   exact ((vrr.smooth ⊤).add (contDiff_const.mul smoothQ)).add (vzz.smooth ⊤)
  have measHP : Measurable HP := smoothHP.continuous.measurable
  have rapid (F : SchwartzMap (ℝ×ℝ) ℝ) : ∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖F x‖≤C := by
   intro k
   obtain ⟨C,hC,h⟩ := F.decay k 0
   exact ⟨C,hC.le,fun x => by simpa only [norm_iteratedFDeriv_zero] using h x⟩
  have nrr : MeasureTheory.MemLp vrr 2 mu := fullW vrr vrr.continuous (rapid vrr)
  have nzz : MeasureTheory.MemLp vzz 2 mu := fullW vzz vzz.continuous (rapid vzz)
  have nq : MeasureTheory.MemLp Qv 2 mu := fullW Qv smoothQ.continuous rapidQ
  have nHP : MeasureTheory.MemLp HP 2 mu := by
   rw [hpEq]
   exact (nrr.add (nq.const_mul 3)).add nzz
  letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=m0) id
  have posRad : ∀ᵐ r : ℝ ∂radial,0<r :=
   (MeasureTheory.withDensity_absolutelyContinuous m0 (fun r => ENNReal.ofReal r)).ae_le
    (MeasureTheory.ae_restrict_mem measurableSet_Ioi)
  have posMu : ∀ᵐ x : ℝ×ℝ ∂mu,0<x.1 := by
   apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
   filter_upwards [posRad] with r hr
   exact Filter.Eventually.of_forall (fun _ : ℝ => hr)
  have aeHP : HP=ᵐ[mu] OPz := by
   filter_upwards [posMu] with x hx
   exact off x.1 hx x.2
  have nO : MeasureTheory.MemLp OPz 2 mu := (MeasureTheory.memLp_congr_ae aeHP).1 nHP
  have iHP : MeasureTheory.Integrable (fun x : ℝ×ℝ => (HP x)^2) mu := nHP.integrable_sq
  have iO : MeasureTheory.Integrable (fun x : ℝ×ℝ => (OPz x)^2) mu := nO.integrable_sq
  have ints : (∫ x : ℝ×ℝ,(HP x)^2 ∂mu)=(∫ x : ℝ×ℝ,(OPz x)^2 ∂mu) :=
   MeasureTheory.integral_congr_ae (aeHP.fun_comp (fun y : ℝ => y^2))
  have norms : MeasureTheory.eLpNorm HP 2 mu=MeasureTheory.eLpNorm OPz 2 mu := MeasureTheory.eLpNorm_congr_ae aeHP
  let A : ℝ×ℝ → ℝ := fun x => R2 x+Q x+Z2 x
  let QR : ℝ×ℝ → ℝ := fun x => R1 x/x.1
  let V0 : ℝ → ℝ := fun z => Z1 (0,z)
  let AG : ℝ×ℝ → ℝ := fun x => vrr x+Qv x+vzz x
  let QRG : ℝ×ℝ → ℝ := fun x => vr x/x.1
  let V0G : ℝ → ℝ := fun z => vz (0,z)
  let HG : ℝ×ℝ → ℝ := fun x => vrr x+3*Qv x+vzz x
  have aa : AG=A := by
   funext x
   dsimp only [AG,A]
   rw [congrFun vrrEq x,congrFun vzzEq x,qEq]
  have qq : QRG=QR := by funext x;dsimp only [QRG,QR];rw [congrFun vrEq x]
  have zz0 : V0G=V0 := by funext z;exact congrFun vzEq (0,z)
  have hh : HG=HP := hpEq.symm
  have all := energyReal v vr0 nrr nzz nq
  change MeasureTheory.MemLp Qv 2 mu ∧ MeasureTheory.MemLp QRG 2 mu ∧
   MeasureTheory.MemLp AG 2 mu ∧ MeasureTheory.MemLp V0G 2 MeasureTheory.volume ∧
   (Qv=ᵐ[mu] QRG) ∧ MeasureTheory.eLpNorm Qv 2 mu=MeasureTheory.eLpNorm QRG 2 mu ∧
   MeasureTheory.Integrable (fun x : ℝ×ℝ => (QRG x)^2) mu ∧
   MeasureTheory.Integrable (fun x : ℝ×ℝ => (AG x)^2) mu ∧
   MeasureTheory.Integrable (fun z : ℝ => (V0G z)^2) MeasureTheory.volume ∧
   (∫ x : ℝ×ℝ,(HG x)^2 ∂mu)=(∫ x : ℝ×ℝ,(AG x)^2 ∂mu)+8*(∫ x : ℝ×ℝ,(QRG x)^2 ∂mu)+2*(∫ z : ℝ,(V0G z)^2) ∧
   8*(MeasureTheory.eLpNorm QRG 2 mu).toReal^2≤(MeasureTheory.eLpNorm HG 2 mu).toReal^2 ∧
   (MeasureTheory.eLpNorm QRG 2 mu).toReal≤(MeasureTheory.eLpNorm HG 2 mu).toReal/Real.sqrt 8 at all
  rw [qEq,aa,qq,zz0,hh] at all
  obtain ⟨nQ,nQR,nA,nV0,aeQR,normQR,iQR,iA,iV0,energyG,sq8G,sqrt8G⟩ := all
  have energy : (∫ x : ℝ×ℝ,(OPz x)^2 ∂mu)=
   (∫ x : ℝ×ℝ,(A x)^2 ∂mu)+8*(∫ x : ℝ×ℝ,(QR x)^2 ∂mu)+2*(∫ z : ℝ,(V0 z)^2) := ints.symm.trans energyG
  have sq8 : 8*(MeasureTheory.eLpNorm QR 2 mu).toReal^2≤(MeasureTheory.eLpNorm OPz 2 mu).toReal^2 := by
   rw [←norms];exact sq8G
  have sqrt8 : (MeasureTheory.eLpNorm QR 2 mu).toReal≤(MeasureTheory.eLpNorm OPz 2 mu).toReal/Real.sqrt 8 := by
   rw [←norms];exact sqrt8G
  exact ⟨v,veq,axisR,cyl,off,axHP,smoothHP,measHP,aeHP,nHP,nO,iHP,iO,ints,norms,nQ,nQR,nA,nV0,aeQR,normQR,iQR,iA,iV0,energy,sq8,sqrt8⟩
end BRKWorkspace
