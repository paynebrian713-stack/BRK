import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have weightedL2 : (∀ g : ℝ×ℝ → ℝ,Continuous g →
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
  have envelopeCore : (∀ sf : SchwartzMap (ℝ×ℝ) ℝ,
  let F : ℝ×ℝ → ℝ := sf
  let J : ℝ×ℝ → ℝ := fun x => -deriv (fun z : ℝ => F (x.1,z)) x.2
  let Gamma : ℝ×ℝ → ℝ := fun x => x.1^2*F x
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let W : ℝ → ℝ := fun r => sSup (Set.range (fun z : ℝ => |r^2*F (r,z)|))
  let M : ℝ := (MeasureTheory.eLpNorm Gamma ⊤ mu).toReal
  let nF : ℝ := (MeasureTheory.eLpNorm F 2 mu).toReal
  let nJ : ℝ := (MeasureTheory.eLpNorm J 2 mu).toReal
  let lam : ℝ := Real.sqrt (nF*nJ)
  ∀ eps K : ℝ,0<eps → eps≤1 → 1<K → M≤eps → lam≤eps*K →
  MeasureTheory.MemLp F 2 mu ∧ MeasureTheory.MemLp J 2 mu ∧ MeasureTheory.MemLp Gamma ⊤ mu ∧
  (∀ r : ℝ,BddAbove (Set.range (fun z : ℝ => |r^2*F (r,z)|))) ∧
  LowerSemicontinuous W ∧ Measurable W ∧ (∀ r : ℝ,0≤W r) ∧ W 0=0 ∧
  (∀ r z : ℝ,|r^2*F (r,z)|≤W r) ∧ (∀ᵐ r : ℝ ∂m0,W r≤M) ∧
  MeasureTheory.Integrable (fun r : ℝ => W r^2/r^3) m0 ∧
  (∫ r : ℝ,W r^2/r^3 ∂m0)≤2*nF*nJ ∧
  (∫ r : ℝ,W r^2/r^3 ∂m0)≤2*lam^2 ∧
  MeasureTheory.IntegrableOn (fun r : ℝ => W r^2/r) (Set.Ioc (0:ℝ) 1) ∧
  (∫ r in Set.Ioc (0:ℝ) 1,W r^2/r)≤eps^2*(2+Real.log K)
  ) := by
   as_aux_lemma =>
    intro sf
    dsimp only
    let F : ℝ×ℝ → ℝ := sf
    let J : ℝ×ℝ → ℝ := fun x => -deriv (fun z : ℝ => F (x.1,z)) x.2
    let Gamma : ℝ×ℝ → ℝ := fun x => x.1^2*F x
    let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
    let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    let W : ℝ → ℝ := fun r => sSup (Set.range (fun z : ℝ => |r^2*F (r,z)|))
    let M : ℝ := (MeasureTheory.eLpNorm Gamma ⊤ mu).toReal
    let nF : ℝ := (MeasureTheory.eLpNorm F 2 mu).toReal
    let nJ : ℝ := (MeasureTheory.eLpNorm J 2 mu).toReal
    let lam : ℝ := Real.sqrt (nF*nJ)
    intro eps K heps heps1 hK hM hLam
    let dz : SchwartzMap (ℝ×ℝ) ℝ := SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℝ (0,1) (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ sf)
    have rowD (r z : ℝ) : deriv (fun w : ℝ => F (r,w)) z=dz (r,z) := by
     have hd : HasDerivAt (fun w : ℝ => sf (r,w)) (fderiv ℝ sf (r,z) (0,1)) z :=
      sf.differentiableAt.hasFDerivAt.comp_hasDerivAt z ((hasDerivAt_const z r).prodMk (hasDerivAt_id z))
     exact hd.deriv
    have jEq : J=(fun x : ℝ×ℝ => -dz x) := by funext x;exact congrArg Neg.neg (rowD x.1 x.2)
    have cF : Continuous F := sf.continuous
    have cJ : Continuous J := by rw [jEq];exact dz.continuous.neg
    have rapid (f : SchwartzMap (ℝ×ℝ) ℝ) : ∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖f x‖≤C := by
     intro k;obtain ⟨C,hC,h⟩ := f.decay k 0
     exact ⟨C,hC.le,fun x => by simpa only [norm_iteratedFDeriv_zero] using h x⟩
    have hF : MeasureTheory.MemLp F 2 mu := weightedL2 sf sf.continuous (rapid sf)
    have hdz : MeasureTheory.MemLp dz 2 mu := weightedL2 dz dz.continuous (rapid dz)
    have hJ : MeasureTheory.MemLp J 2 mu := by rw [jEq];exact hdz.neg
    have hgrowth : (fun x : ℝ×ℝ => x.1^2).HasTemperateGrowth :=
     (ContinuousLinearMap.fst ℝ ℝ ℝ).hasTemperateGrowth.pow 2
    let gs : SchwartzMap (ℝ×ℝ) ℝ := SchwartzMap.smulLeftCLM ℝ (fun x : ℝ×ℝ => x.1^2) sf
    have gsEq (x : ℝ×ℝ) : gs x=Gamma x := by
     simp only [gs,SchwartzMap.smulLeftCLM_apply_apply hgrowth,smul_eq_mul];rfl
    have gfn : (gs : ℝ×ℝ → ℝ)=Gamma := funext gsEq
    have cG : Continuous Gamma := by rw [←gfn];exact gs.continuous
    have hG : MeasureTheory.MemLp Gamma ⊤ mu := by rw [←gfn];exact gs.memLp_top mu
    let C : ℝ := SchwartzMap.seminorm ℝ 0 0 gs
    have boundG (r z : ℝ) : |r^2*F (r,z)|≤C := by
     have h := SchwartzMap.norm_le_seminorm ℝ gs (r,z)
     simpa only [gsEq,Real.norm_eq_abs] using h
    have bdd (r : ℝ) : BddAbove (Set.range (fun z : ℝ => |r^2*F (r,z)|)) := by
     refine ⟨C,?_⟩;rintro y ⟨z,rfl⟩;exact boundG r z
    have lower : LowerSemicontinuous W := by
     change LowerSemicontinuous (fun r : ℝ => ⨆ z : ℝ,|r^2*F (r,z)|)
     apply lowerSemicontinuous_ciSup bdd
     intro z
     have c : Continuous (fun r : ℝ => |r^2*F (r,z)|) := by fun_prop
     exact c.lowerSemicontinuous
    have measW : Measurable W := lower.measurable
    have pointW (r z : ℝ) : |r^2*F (r,z)|≤W r := le_csSup (bdd r) (Set.mem_range_self z)
    have nonnegW (r : ℝ) : 0≤W r := (abs_nonneg _).trans (pointW r 0)
    have zeroW : W 0=0 := by simp [W]
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=m0) id
    have pos0 : ∀ᵐ r : ℝ ∂m0,0<r := MeasureTheory.ae_restrict_mem measurableSet_Ioi
    have posRad : ∀ᵐ r : ℝ ∂radial,0<r := (MeasureTheory.withDensity_absolutelyContinuous m0 (fun r => ENNReal.ofReal r)).ae_le pos0
    have gAE : ∀ᵐ x : ℝ×ℝ ∂mu,|Gamma x|≤M := by
     filter_upwards [MeasureTheory.ae_le_eLpNormEssSup (f:=Gamma) (μ:=mu)] with x hx
     have hn : ‖Gamma x‖ₑ≤MeasureTheory.eLpNorm Gamma ⊤ mu := by
      rw [MeasureTheory.eLpNorm_exponent_top hG.aestronglyMeasurable];exact hx
     have hh := ENNReal.toReal_mono hG.eLpNorm_ne_top hn
     simpa [M,Real.norm_eq_abs] using hh
    have rowsAE : ∀ᵐ r : ℝ ∂radial,∀ᵐ z : ℝ,|Gamma (r,z)|≤M :=
     (MeasureTheory.Measure.ae_prod_iff_ae_ae (isClosed_le cG.abs continuous_const).measurableSet).1 gAE
    have capRad : ∀ᵐ r : ℝ ∂radial,W r≤M := by
     filter_upwards [rowsAE] with r hr
     have c : Continuous (fun z : ℝ => |Gamma (r,z)|) := (cG.comp (continuous_const.prodMk continuous_id)).abs
     have closed : IsClosed {z : ℝ | |Gamma (r,z)|≤M} := isClosed_le c continuous_const
     have dense : Dense {z : ℝ | |Gamma (r,z)|≤M} := MeasureTheory.Measure.dense_of_ae hr
     have all : {z : ℝ | |Gamma (r,z)|≤M}=Set.univ := closed.closure_eq.symm.trans dense.closure_eq
     apply csSup_le (Set.range_nonempty _)
     rintro y ⟨z,rfl⟩
     have hz : z ∈ {z : ℝ | |Gamma (r,z)|≤M} := by rw [all];trivial
     exact hz
    have capM : ∀ᵐ r : ℝ ∂m0,W r≤M := by
     have hh : ∀ᵐ r : ℝ ∂m0,ENNReal.ofReal r≠0 → W r≤M :=
      (MeasureTheory.ae_withDensity_iff (μ:=m0) (f:=fun r : ℝ => ENNReal.ofReal r) (by fun_prop)).1 capRad
     filter_upwards [hh,pos0] with r hr hp
     exact hr (ENNReal.ofReal_pos.mpr hp).ne'
    let P : ℝ×ℝ → ℝ := fun x => ‖F x‖*‖J x‖
    have cP : Continuous P := cF.norm.mul cJ.norm
    have pNN (x : ℝ×ℝ) : 0≤P x := mul_nonneg (norm_nonneg _) (norm_nonneg _)
    have iP : MeasureTheory.Integrable P mu := by
     have dom := ((hF.norm.integrable_sq).add hJ.norm.integrable_sq).const_mul (1/2:ℝ)
     apply dom.mono' cP.aestronglyMeasurable
     exact Filter.Eventually.of_forall (fun x => by
      rw [Real.norm_of_nonneg (pNN x)]
      change ‖F x‖*‖J x‖≤(1/2:ℝ)*(‖F x‖^2+‖J x‖^2)
      nlinarith only [sq_nonneg (‖F x‖-‖J x‖)])
    let fLp := hF.norm.toLp (fun x : ℝ×ℝ => ‖F x‖)
    let jLp := hJ.norm.toLp (fun x : ℝ×ℝ => ‖J x‖)
    have enF : MeasureTheory.eLpNorm (fun x : ℝ×ℝ => ‖F x‖) 2 mu=MeasureTheory.eLpNorm F 2 mu :=
     MeasureTheory.eLpNorm_congr_norm_ae cF.norm.aestronglyMeasurable cF.aestronglyMeasurable (Filter.Eventually.of_forall (fun x => norm_norm (F x)))
    have enJ : MeasureTheory.eLpNorm (fun x : ℝ×ℝ => ‖J x‖) 2 mu=MeasureTheory.eLpNorm J 2 mu :=
     MeasureTheory.eLpNorm_congr_norm_ae cJ.norm.aestronglyMeasurable cJ.aestronglyMeasurable (Filter.Eventually.of_forall (fun x => norm_norm (J x)))
    have nfLp : ‖fLp‖=nF := by
     change ‖hF.norm.toLp (fun x : ℝ×ℝ => ‖F x‖)‖=nF
     rw [MeasureTheory.Lp.norm_toLp,enF]
    have njLp : ‖jLp‖=nJ := by
     change ‖hJ.norm.toLp (fun x : ℝ×ℝ => ‖J x‖)‖=nJ
     rw [MeasureTheory.Lp.norm_toLp,enJ]
    have innerP : inner ℝ fLp jLp=(∫ x : ℝ×ℝ,P x ∂mu) := by
     rw [MeasureTheory.L2.inner_def]
     apply MeasureTheory.integral_congr_ae
     filter_upwards [hF.norm.coeFn_toLp,hJ.norm.coeFn_toLp] with x hx hy
     change jLp x*fLp x=P x
     change fLp x=‖F x‖ at hx
     change jLp x=‖J x‖ at hy
     rw [hx,hy]
     exact mul_comm _ _
    have prodBound : (∫ x : ℝ×ℝ,P x ∂mu)≤nF*nJ := by
     rw [←innerP,←nfLp,←njLp]
     exact real_inner_le_norm _ _
    have sliceGrowth (r : ℝ) : (fun z : ℝ => (r,z)).HasTemperateGrowth := by
     have hh := (Function.HasTemperateGrowth.const (E:=ℝ) (r,(0:ℝ))).add (ContinuousLinearMap.inr ℝ ℝ ℝ).hasTemperateGrowth
     have he : ((fun _ : ℝ => (r,(0:ℝ)))+(ContinuousLinearMap.inr ℝ ℝ ℝ : ℝ → ℝ×ℝ))=(fun z : ℝ => (r,z)) := by funext z;simp
     rw [he] at hh;exact hh
    have sliceBound (r : ℝ) : ∃ (k : ℕ) (C : ℝ),∀ z : ℝ,‖z‖≤C*(1+‖(r,z)‖)^k := by
     refine ⟨1,1,?_⟩;intro z;simp only [one_mul,pow_one,Prod.norm_def]
     exact (le_max_right ‖r‖ ‖z‖).trans (by linarith)
    let rows : ℝ → SchwartzMap ℝ ℝ := fun r => SchwartzMap.compCLM ℝ (sliceGrowth r) (sliceBound r) sf
    have rowEq (r z : ℝ) : rows r z=F (r,z) := rfl
    have rowFn (r : ℝ) : (rows r : ℝ → ℝ)=(fun z : ℝ => F (r,z)) := funext (rowEq r)
    have rowDer (r z : ℝ) : deriv (rows r) z= -J (r,z) := by rw [rowFn];simp only [J,neg_neg]
    let B : ℝ → ℝ := fun r => 2*(∫ z : ℝ,P (r,z))
    have bNN (r : ℝ) : 0≤B r := mul_nonneg (by norm_num) (MeasureTheory.integral_nonneg (fun z => pNN (r,z)))
    have pointFTC (r z : ℝ) : |F (r,z)|^2≤B r := by
     let f : SchwartzMap ℝ ℝ := rows r
     let fp : SchwartzMap ℝ ℝ := SchwartzMap.derivCLM ℝ ℝ f
     have ip : MeasureTheory.Integrable (fun w : ℝ => f w*deriv f w) :=
      (SchwartzMap.pairing (ContinuousLinearMap.mul ℝ ℝ) f fp).integrable
     have hd (w : ℝ) : HasDerivAt (fun t : ℝ => (f t)^2/2) (f w*deriv f w) w := by
      convert! ((f.hasDerivAt w).pow 2).div_const 2 using 1 <;> norm_num <;> ring
     have lim : Filter.Tendsto (fun w : ℝ => (f w)^2/2) Filter.atTop (nhds 0) := by
      have hh := ((f.tendsto_cocompact.mono_left atTop_le_cocompact).pow 2).div_const 2
      simpa only [zero_pow (by norm_num : (2:ℕ)≠0),zero_div] using hh
     have ft : (∫ w in Set.Ioi z,f w*deriv f w)= -(f z)^2/2 := by
      have hh := MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto' (a:=z) (fun w _ => hd w) ip.integrableOn lim
      simpa only [zero_sub,neg_div] using hh
     have hn : ‖∫ w in Set.Ioi z,f w*deriv f w‖≤∫ w in Set.Ioi z,‖f w*deriv f w‖ := MeasureTheory.norm_integral_le_integral_norm _
     have normLeft : ‖-(f z)^2/2‖=(f z)^2/2 := by
      rw [Real.norm_eq_abs,abs_of_nonpos (by nlinarith only [sq_nonneg (f z)])];ring
     rw [ft,normLeft] at hn
     have tail : (∫ w in Set.Ioi z,‖f w*deriv f w‖)≤(∫ w : ℝ,‖f w*deriv f w‖) := by
      have hh : (∫ w in Set.Ioi z,‖f w*deriv f w‖)≤(∫ w in Set.univ,‖f w*deriv f w‖) :=
       MeasureTheory.setIntegral_mono_set (by simpa only [MeasureTheory.IntegrableOn,MeasureTheory.Measure.restrict_univ] using ip.norm)
        (Filter.Eventually.of_forall (fun w => norm_nonneg _)) (Filter.Eventually.of_forall (fun w _ => Set.mem_univ w))
      simpa only [MeasureTheory.Measure.restrict_univ] using hh
     have eqP : (∫ w : ℝ,‖f w*deriv f w‖)=(∫ w : ℝ,P (r,w)) := by
      apply MeasureTheory.integral_congr_ae
      exact Filter.Eventually.of_forall (fun w => by
       change ‖rows r w*deriv (rows r) w‖=P (r,w)
       rw [norm_mul,rowDer,norm_neg,rowEq])
     rw [eqP] at tail
     change |F (r,z)|^2≤2*(∫ w : ℝ,P (r,w))
     rw [sq_abs,←rowEq r z]
     change (f z)^2≤2*(∫ w : ℝ,P (r,w))
     linarith only [hn,tail]
    have Wsq (r : ℝ) : W r^2≤r^4*B r := by
     have hz (z : ℝ) : |F (r,z)|≤Real.sqrt (B r) := by
      apply (sq_le_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).1
      rw [Real.sq_sqrt (bNN r)]
      exact pointFTC r z
     have wb : W r≤r^2*Real.sqrt (B r) := by
      apply csSup_le (Set.range_nonempty _)
      rintro y ⟨z,rfl⟩
      change |r^2*F (r,z)|≤r^2*Real.sqrt (B r)
      rw [abs_mul,abs_of_nonneg (sq_nonneg r)]
      exact mul_le_mul_of_nonneg_left (hz z) (sq_nonneg r)
     have h := (sq_le_sq₀ (nonnegW r) (mul_nonneg (sq_nonneg r) (Real.sqrt_nonneg _))).2 wb
     rw [mul_pow,Real.sq_sqrt (bNN r)] at h
     convert! h using 1 <;> ring
    let gR : ℝ → ℝ := fun r => W r^2/r^4
    let g0 : ℝ → ℝ := fun r => W r^2/r^3
    have mgR : Measurable gR := by dsimp only [gR];fun_prop
    have gRNN (r : ℝ) : 0≤gR r := div_nonneg (sq_nonneg _) (by positivity)
    have domR (r : ℝ) (hr : 0<r) : gR r≤B r := by
     apply (div_le_iff₀ (pow_pos hr 4)).2
     simpa only [mul_comm] using Wsq r
    have iB : MeasureTheory.Integrable B radial := (iP.integral_prod_left).const_mul 2
    have igR : MeasureTheory.Integrable gR radial := iB.mono' mgR.aestronglyMeasurable (by
     filter_upwards [posRad] with r hr
     rw [Real.norm_of_nonneg (gRNN r)]
     exact domR r hr)
    have bR : (∫ r : ℝ,gR r ∂radial)≤(∫ r : ℝ,B r ∂radial) := MeasureTheory.integral_mono_ae igR iB (by
     filter_upwards [posRad] with r hr;exact domR r hr)
    have pEq : (∫ x : ℝ×ℝ,P x ∂mu)=(∫ r : ℝ,(∫ z : ℝ,P (r,z)) ∂radial) :=
     MeasureTheory.integral_prod (μ:=radial) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ)) P iP
    have bEq : (∫ r : ℝ,B r ∂radial)=2*(∫ x : ℝ×ℝ,P x ∂mu) := by
     change (∫ r : ℝ,2*(∫ z : ℝ,P (r,z)) ∂radial)=_
     rw [MeasureTheory.integral_const_mul,←pEq]
    have rbound : (∫ r : ℝ,gR r ∂radial)≤2*nF*nJ := by rw [bEq] at bR;nlinarith only [bR,prodBound]
    have weightEq : (fun r : ℝ => (ENNReal.ofReal r).toReal • gR r)=ᵐ[m0] g0 := by
     filter_upwards [pos0] with r hr
     rw [ENNReal.toReal_ofReal hr.le,smul_eq_mul]
     dsimp only [gR,g0]
     field_simp [hr.ne'] <;> ring
    have ig0 : MeasureTheory.Integrable g0 m0 := by
     have hh := igR
     rw [MeasureTheory.integrable_withDensity_iff_integrable_smul' (μ:=m0) (f:=fun r : ℝ => ENNReal.ofReal r) (by fun_prop) (Filter.Eventually.of_forall (fun r : ℝ => ENNReal.ofReal_lt_top))] at hh
     exact hh.congr weightEq
    have integrals : (∫ r : ℝ,gR r ∂radial)=(∫ r : ℝ,g0 r ∂m0) := by
     rw [integral_withDensity_eq_integral_toReal_smul (μ:=m0) (by fun_prop) (Filter.Eventually.of_forall (fun r : ℝ => ENNReal.ofReal_lt_top))]
     exact MeasureTheory.integral_congr_ae weightEq
    have global : (∫ r : ℝ,g0 r ∂m0)≤2*nF*nJ := by rw [←integrals];exact rbound
    have lamSq : lam^2=nF*nJ := Real.sq_sqrt (mul_nonneg ENNReal.toReal_nonneg ENNReal.toReal_nonneg)
    have globalLam : (∫ r : ℝ,g0 r ∂m0)≤2*lam^2 := by rw [lamSq];nlinarith only [global]
    let a : ℝ := 1/K
    let h : ℝ → ℝ := fun r => W r^2/r
    have Kpos : 0<K := lt_trans zero_lt_one hK
    have apos : 0<a := by dsimp only [a];positivity
    have alt : a<1 := (div_lt_one Kpos).2 hK
    have mh : Measurable h := by dsimp only [h];fun_prop
    have g0pos (r : ℝ) (hr : 0<r) : 0≤g0 r := div_nonneg (sq_nonneg _) (pow_pos hr 3).le
    have hpos (r : ℝ) (hr : 0<r) : 0≤h r := div_nonneg (sq_nonneg _) hr.le
    have lowSub : Set.Ioc (0:ℝ) a ⊆ Set.Ioi (0:ℝ) := fun r hr => hr.1
    have highSub : Set.Ioc a (1:ℝ) ⊆ Set.Ioi (0:ℝ) := fun r hr => apos.trans hr.1
    have g0On : MeasureTheory.IntegrableOn g0 (Set.Ioi (0:ℝ)) := ig0
    have gLow : MeasureTheory.IntegrableOn g0 (Set.Ioc (0:ℝ) a) := g0On.mono_set lowSub
    have lowDom (r : ℝ) (hr : r ∈ Set.Ioc (0:ℝ) a) : h r≤a^2*g0 r := by
     have eq : h r=r^2*g0 r := by dsimp only [h,g0];field_simp [hr.1.ne'] <;> ring
     rw [eq]
     apply mul_le_mul_of_nonneg_right _ (g0pos r hr.1)
     exact (sq_le_sq₀ hr.1.le apos.le).2 hr.2
    have iLow : MeasureTheory.IntegrableOn h (Set.Ioc (0:ℝ) a) := (gLow.const_mul (a^2)).mono' mh.aestronglyMeasurable (by
     filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with r hr
     rw [Real.norm_of_nonneg (hpos r hr.1)]
     exact lowDom r hr)
    have lowBound : (∫ r in Set.Ioc (0:ℝ) a,h r)≤a^2*(∫ r : ℝ,g0 r ∂m0) := by
     have hh : (∫ r in Set.Ioc (0:ℝ) a,h r)≤(∫ r in Set.Ioc (0:ℝ) a,a^2*g0 r) :=
      MeasureTheory.integral_mono_ae iLow (gLow.const_mul (a^2)) (by
       filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with r hr;exact lowDom r hr)
     rw [MeasureTheory.integral_const_mul] at hh
     have hs : (∫ r in Set.Ioc (0:ℝ) a,g0 r)≤(∫ r : ℝ,g0 r ∂m0) :=
      MeasureTheory.setIntegral_mono_set ig0 (by filter_upwards [pos0] with r hr;exact g0pos r hr) (Filter.Eventually.of_forall lowSub)
     exact hh.trans (mul_le_mul_of_nonneg_left hs (sq_nonneg a))
    have invHigh : MeasureTheory.IntegrableOn (fun r : ℝ => r⁻¹) (Set.Ioc a (1:ℝ)) := by
     have c : ContinuousOn (fun r : ℝ => r⁻¹) (Set.Icc a (1:ℝ)) := continuousOn_id.inv₀ (fun r hr => (apos.trans_le hr.1).ne')
     exact c.integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self
    have capHigh : ∀ᵐ r : ℝ ∂MeasureTheory.volume.restrict (Set.Ioc a (1:ℝ)),W r≤eps := by
     filter_upwards [MeasureTheory.ae_restrict_of_ae_restrict_of_subset highSub capM] with r hr
     exact hr.trans hM
    have highDom : ∀ᵐ r : ℝ ∂MeasureTheory.volume.restrict (Set.Ioc a (1:ℝ)),h r≤eps^2*r⁻¹ := by
     filter_upwards [capHigh,MeasureTheory.ae_restrict_mem measurableSet_Ioc] with r hc hr
     have rwSq : W r^2≤eps^2 := (sq_le_sq₀ (nonnegW r) heps.le).2 hc
     have rr : 0<r := apos.trans hr.1
     change W r^2/r≤eps^2*r⁻¹
     simpa only [div_eq_mul_inv] using div_le_div_of_nonneg_right rwSq rr.le
    have iHigh : MeasureTheory.IntegrableOn h (Set.Ioc a (1:ℝ)) := (invHigh.const_mul (eps^2)).mono' mh.aestronglyMeasurable (by
     filter_upwards [highDom,MeasureTheory.ae_restrict_mem measurableSet_Ioc] with r hd hr
     rw [Real.norm_of_nonneg (hpos r (apos.trans hr.1))]
     exact hd)
    have invEq : (∫ r in Set.Ioc a (1:ℝ),r⁻¹)=Real.log K := by
     have hh := integral_inv_of_pos apos (by norm_num : (0:ℝ)<1)
     rw [intervalIntegral.integral_of_le alt.le] at hh
     simpa only [a,one_div,inv_inv] using hh
    have highBound : (∫ r in Set.Ioc a (1:ℝ),h r)≤eps^2*Real.log K := by
     have hh := MeasureTheory.integral_mono_ae iHigh (invHigh.const_mul (eps^2)) highDom
     rw [MeasureTheory.integral_const_mul,invEq] at hh
     exact hh
    have disjoint : Disjoint (Set.Ioc (0:ℝ) a) (Set.Ioc a (1:ℝ)) := Set.disjoint_left.mpr (fun r hl hh => not_lt_of_ge hl.2 hh.1)
    have union : Set.Ioc (0:ℝ) a ∪ Set.Ioc a (1:ℝ)=Set.Ioc (0:ℝ) 1 := by
     ext r
     simp only [Set.mem_union,Set.mem_Ioc]
     constructor
     · rintro (hr|hr)
       · exact ⟨hr.1,hr.2.trans alt.le⟩
       · exact ⟨apos.trans hr.1,hr.2⟩
     · intro hr
       by_cases ha : r≤a
       · exact Or.inl ⟨hr.1,ha⟩
       · exact Or.inr ⟨lt_of_not_ge ha,hr.2⟩
    have iWhole : MeasureTheory.IntegrableOn h (Set.Ioc (0:ℝ) 1) := by rw [←union];exact iLow.union iHigh
    have split : (∫ r in Set.Ioc (0:ℝ) 1,h r)=(∫ r in Set.Ioc (0:ℝ) a,h r)+(∫ r in Set.Ioc a (1:ℝ),h r) := by
     rw [←union]
     exact MeasureTheory.setIntegral_union disjoint measurableSet_Ioc iLow iHigh
    have lamN : 0≤lam := Real.sqrt_nonneg _
    have scale : a*lam≤eps := by
     have hh : lam/K≤eps := (div_le_iff₀ Kpos).2 hLam
     simpa only [a,one_div,div_eq_mul_inv,mul_comm,mul_one] using hh
    have scaleSq : a^2*lam^2≤eps^2 := by
     have hh := (sq_le_sq₀ (mul_nonneg apos.le lamN) heps.le).2 scale
     simpa only [mul_pow] using hh
    have lowCost : (∫ r in Set.Ioc (0:ℝ) a,h r)≤2*eps^2 := by
     have hh := mul_le_mul_of_nonneg_left globalLam (sq_nonneg a)
     nlinarith only [lowBound,hh,scaleSq]
    have logBound : (∫ r in Set.Ioc (0:ℝ) 1,h r)≤eps^2*(2+Real.log K) := by
     rw [split]
     nlinarith only [lowCost,highBound]
    exact ⟨hF,hJ,hG,bdd,lower,measW,nonnegW,zeroW,pointW,capM,ig0,global,globalLam,iWhole,logBound⟩
  intro sf su
  dsimp only
  let F : ℝ×ℝ → ℝ := sf
  let U : ℝ×ℝ → ℝ := su
  let J : ℝ×ℝ → ℝ := fun x => -deriv (fun z : ℝ => F (x.1,z)) x.2
  let Jr : ℝ×ℝ → ℝ := fun x => deriv (fun r : ℝ => J (r,x.2)) x.1
  let Jz : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => J (x.1,z)) x.2
  let Ur : ℝ×ℝ → ℝ := fun x => deriv (fun r : ℝ => U (r,x.2)) x.1
  let V : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => U (x.1,z)) x.2
  let q : ℝ×ℝ → ℝ := fun x => Ur x/x.1
  let Gamma : ℝ×ℝ → ℝ := fun x => x.1^2*F x
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let W : ℝ → ℝ := fun r => sSup (Set.range (fun z : ℝ => |r^2*F (r,z)|))
  let M : ℝ := (MeasureTheory.eLpNorm Gamma ⊤ mu).toReal
  let n2 : (ℝ×ℝ → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 mu).toReal
  let lam : ℝ := Real.sqrt (n2 F*n2 J)
  let p1 : ℝ×ℝ → ℝ := fun x => x.1*F x*Ur x
  let p2 : ℝ×ℝ → ℝ := fun x => x.1*F x*V x
  let T1 : ℝ := ∫ x : ℝ×ℝ,p1 x*Jz x ∂mu
  let T2 : ℝ := ∫ x : ℝ×ℝ,p2 x*Jr x ∂mu
  let T : ℝ := ∫ x : ℝ×ℝ,x.1*F x*(Jz x*Ur x-Jr x*V x) ∂mu
  intro eps K O c heps heps1 hK hO hc hsupp hM hLam hq bq ht
  obtain ⟨hF,hJ,hG,bdd,lower,mW,nonW,zeroW,pointW,capM,ig0,bglobal,bglobalLam,iW,bW⟩ :=
   envelopeCore sf eps K heps heps1 hK hM hLam
  let partR : SchwartzMap (ℝ×ℝ) ℝ → SchwartzMap (ℝ×ℝ) ℝ := fun f =>
   SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℝ (1,0) (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ f)
  let partZ : SchwartzMap (ℝ×ℝ) ℝ → SchwartzMap (ℝ×ℝ) ℝ := fun f =>
   SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℝ (0,1) (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ f)
  have rDer (f : SchwartzMap (ℝ×ℝ) ℝ) (r z : ℝ) :
   deriv (fun t : ℝ => f (t,z)) r=partR f (r,z) := by
   have hd : HasDerivAt (fun t : ℝ => f (t,z)) (fderiv ℝ f (r,z) (1,0)) r :=
    f.differentiableAt.hasFDerivAt.comp_hasDerivAt r ((hasDerivAt_id r).prodMk (hasDerivAt_const r z))
   exact hd.deriv
  have zDer (f : SchwartzMap (ℝ×ℝ) ℝ) (r z : ℝ) :
   deriv (fun t : ℝ => f (r,t)) z=partZ f (r,z) := by
   have hd : HasDerivAt (fun t : ℝ => f (r,t)) (fderiv ℝ f (r,z) (0,1)) z :=
    f.differentiableAt.hasFDerivAt.comp_hasDerivAt z ((hasDerivAt_const z r).prodMk (hasDerivAt_id z))
   exact hd.deriv
  let js : SchwartzMap (ℝ×ℝ) ℝ := -partZ sf
  have jfn : (js : ℝ×ℝ → ℝ)=J := by
   funext x
   change -partZ sf (x.1,x.2)= -deriv (fun z : ℝ => sf (x.1,z)) x.2
   rw [zDer]
  have jrfn : (partR js : ℝ×ℝ → ℝ)=Jr := by
   funext x
   change partR js (x.1,x.2)=deriv (fun r : ℝ => J (r,x.2)) x.1
   rw [←jfn];exact (rDer js x.1 x.2).symm
  have jzfn : (partZ js : ℝ×ℝ → ℝ)=Jz := by
   funext x
   change partZ js (x.1,x.2)=deriv (fun z : ℝ => J (x.1,z)) x.2
   rw [←jfn];exact (zDer js x.1 x.2).symm
  have urfn : (partR su : ℝ×ℝ → ℝ)=Ur := by
   funext x;exact (rDer su x.1 x.2).symm
  have vfn : (partZ su : ℝ×ℝ → ℝ)=V := by
   funext x;exact (zDer su x.1 x.2).symm
  have rapid (f : SchwartzMap (ℝ×ℝ) ℝ) : ∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖f x‖≤C := by
   intro k;obtain ⟨C,hC,h⟩ := f.decay k 0
   exact ⟨C,hC.le,fun x => by simpa only [norm_iteratedFDeriv_zero] using h x⟩
  have wL2 (f : SchwartzMap (ℝ×ℝ) ℝ) : MeasureTheory.MemLp f 2 mu :=
   weightedL2 f f.continuous (rapid f)
  have hJr : MeasureTheory.MemLp Jr 2 mu := by rw [←jrfn];exact wL2 (partR js)
  have hJz : MeasureTheory.MemLp Jz 2 mu := by rw [←jzfn];exact wL2 (partZ js)
  have growR : (fun x : ℝ×ℝ => x.1).HasTemperateGrowth := (ContinuousLinearMap.fst ℝ ℝ ℝ).hasTemperateGrowth
  let rf : SchwartzMap (ℝ×ℝ) ℝ := SchwartzMap.smulLeftCLM ℝ (fun x : ℝ×ℝ => x.1) sf
  have rfEq (x : ℝ×ℝ) : rf x=x.1*F x := by
   simp only [rf,SchwartzMap.smulLeftCLM_apply_apply growR,smul_eq_mul];rfl
  let s1 : SchwartzMap (ℝ×ℝ) ℝ := SchwartzMap.pairing (ContinuousLinearMap.mul ℝ ℝ) rf (partR su)
  let s2 : SchwartzMap (ℝ×ℝ) ℝ := SchwartzMap.pairing (ContinuousLinearMap.mul ℝ ℝ) rf (partZ su)
  have s1fn : (s1 : ℝ×ℝ → ℝ)=p1 := by
   funext x
   change rf x*partR su x=x.1*F x*Ur x
   rw [rfEq];rw [←urfn]
  have s2fn : (s2 : ℝ×ℝ → ℝ)=p2 := by
   funext x
   change rf x*partZ su x=x.1*F x*V x
   rw [rfEq];rw [←vfn]
  have h1 : MeasureTheory.MemLp p1 2 mu := by rw [←s1fn];exact wL2 s1
  have h2 : MeasureTheory.MemLp p2 2 mu := by rw [←s2fn];exact wL2 s2
  have normSq {α : Type} [MeasurableSpace α] (ν : MeasureTheory.Measure α) (f : α → ℝ)
   (hf : MeasureTheory.MemLp f 2 ν) :
   (MeasureTheory.eLpNorm f 2 ν).toReal^2=(∫ x : α,(f x)^2 ∂ν) := by
   rw [←MeasureTheory.Lp.norm_toLp f hf]
   calc
    ‖hf.toLp f‖^2=inner ℝ (hf.toLp f) (hf.toLp f) := (real_inner_self_eq_norm_sq _).symm
    _=_ := by
     rw [MeasureTheory.L2.inner_def]
     apply MeasureTheory.integral_congr_ae
     filter_upwards [hf.coeFn_toLp] with x hx
     simp [hx,real_inner_self_eq_norm_sq,Real.norm_eq_abs]
  have nNN (f : ℝ×ℝ → ℝ) : 0≤n2 f := ENNReal.toReal_nonneg
  have cs (a b : ℝ×ℝ → ℝ) (ha : MeasureTheory.MemLp a 2 mu) (hb : MeasureTheory.MemLp b 2 mu) :
   MeasureTheory.Integrable (fun x => a x*b x) mu ∧
   |∫ x : ℝ×ℝ,a x*b x ∂mu|≤n2 a*n2 b := by
   have ip : MeasureTheory.Integrable (fun x => a x*b x) mu := by
    have dom := (ha.integrable_sq.add hb.integrable_sq).const_mul (1/2:ℝ)
    apply dom.mono' (ha.aestronglyMeasurable.mul hb.aestronglyMeasurable)
    exact Filter.Eventually.of_forall (fun x => by
     change |a x*b x|≤(1/2:ℝ)*(a x^2+b x^2)
     rw [abs_mul]
     nlinarith only [sq_nonneg (|a x|-|b x|),sq_abs (a x),sq_abs (b x)])
   let aa := ha.toLp a
   let bb := hb.toLp b
   have ie : inner ℝ aa bb=(∫ x : ℝ×ℝ,a x*b x ∂mu) := by
    rw [MeasureTheory.L2.inner_def]
    apply MeasureTheory.integral_congr_ae
    filter_upwards [ha.coeFn_toLp,hb.coeFn_toLp] with x hx hy
    change bb x*aa x=a x*b x
    change aa x=a x at hx
    change bb x=b x at hy
    rw [hx,hy];ring
   have na : ‖aa‖=n2 a := MeasureTheory.Lp.norm_toLp a ha
   have nb : ‖bb‖=n2 b := MeasureTheory.Lp.norm_toLp b hb
   refine ⟨ip,?_⟩
   rw [←ie,←na,←nb,←Real.norm_eq_abs]
   exact norm_inner_le_norm _ _
  have gAE : ∀ᵐ x : ℝ×ℝ ∂mu,|Gamma x|≤eps := by
   filter_upwards [MeasureTheory.ae_le_eLpNormEssSup (f:=Gamma) (μ:=mu)] with x hx
   have hn : ‖Gamma x‖ₑ≤MeasureTheory.eLpNorm Gamma ⊤ mu := by
    rw [MeasureTheory.eLpNorm_exponent_top hG.aestronglyMeasurable];exact hx
   have hh := ENNReal.toReal_mono hG.eLpNorm_ne_top hn
   have hh' : |Gamma x|≤M := by simpa [M,Real.norm_eq_abs] using hh
   exact hh'.trans hM
  have p1eq (x : ℝ×ℝ) : p1 x=Gamma x*q x := by
   dsimp only [p1,Gamma,q]
   by_cases hr : x.1=0
   · simp [hr]
   · field_simp [hr] <;> ring
  have firstSq : (∫ x : ℝ×ℝ,p1 x^2 ∂mu)≤eps^2*(∫ x : ℝ×ℝ,q x^2 ∂mu) := by
   have hh := MeasureTheory.integral_mono_ae h1.integrable_sq (hq.integrable_sq.const_mul (eps^2)) (by
    filter_upwards [gAE] with x hx
    rw [p1eq,mul_pow]
    have hs : Gamma x^2≤eps^2 := by
     have hh := (sq_le_sq₀ (abs_nonneg (Gamma x)) heps.le).2 hx
     simpa only [sq_abs] using hh
    exact mul_le_mul_of_nonneg_right hs (sq_nonneg (q x)))
   simpa only [MeasureTheory.integral_const_mul] using hh
  have firstNorm : n2 p1≤eps*n2 q := by
   apply (sq_le_sq₀ (nNN p1) (mul_nonneg heps.le (nNN q))).1
   rw [mul_pow,normSq mu p1 h1,normSq mu q hq]
   exact firstSq
  have b1 : n2 p1≤eps*O/Real.sqrt 8 := by
   have hh := firstNorm.trans (mul_le_mul_of_nonneg_left bq heps.le)
   simpa only [mul_div_assoc] using hh
  letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=m0) id
  have pos0 : ∀ᵐ r : ℝ ∂m0,0<r := MeasureTheory.ae_restrict_mem measurableSet_Ioi
  have sliceGrowth (r : ℝ) : (fun z : ℝ => (r,z)).HasTemperateGrowth := by
   have hh := (Function.HasTemperateGrowth.const (E:=ℝ) (r,(0:ℝ))).add (ContinuousLinearMap.inr ℝ ℝ ℝ).hasTemperateGrowth
   have he : ((fun _ : ℝ => (r,(0:ℝ)))+(ContinuousLinearMap.inr ℝ ℝ ℝ : ℝ → ℝ×ℝ))=(fun z : ℝ => (r,z)) := by funext z;simp
   rw [he] at hh;exact hh
  have sliceBound (r : ℝ) : ∃ (k : ℕ) (C : ℝ),∀ z : ℝ,‖z‖≤C*(1+‖(r,z)‖)^k := by
   refine ⟨1,1,?_⟩;intro z;simp only [one_mul,pow_one,Prod.norm_def]
   exact (le_max_right ‖r‖ ‖z‖).trans (by linarith)
  have row2 (r : ℝ) : MeasureTheory.MemLp (fun z : ℝ => p2 (r,z)) 2 MeasureTheory.volume := by
   let f : SchwartzMap ℝ ℝ := SchwartzMap.compCLM ℝ (sliceGrowth r) (sliceBound r) s2
   have he : (f : ℝ → ℝ)=(fun z : ℝ => p2 (r,z)) := by funext z;change s2 (r,z)=p2 (r,z);rw [s2fn]
   rw [←he];exact f.memLp 2 MeasureTheory.volume
  let S : ℝ → ℝ := fun r => ∫ z : ℝ,p2 (r,z)^2
  let G : ℝ → ℝ := fun r => r*S r
  have iS : MeasureTheory.Integrable S radial := h2.integrable_sq.integral_prod_left
  have gEq : (fun r : ℝ => (ENNReal.ofReal r).toReal • S r)=ᵐ[m0] G := by
   filter_upwards [pos0] with r hr
   rw [ENNReal.toReal_ofReal hr.le,smul_eq_mul]
  have iG : MeasureTheory.Integrable G m0 := by
   have hh := iS
   rw [MeasureTheory.integrable_withDensity_iff_integrable_smul' (μ:=m0) (f:=fun r : ℝ => ENNReal.ofReal r) (by fun_prop) (Filter.Eventually.of_forall (fun r : ℝ => ENNReal.ofReal_lt_top))] at hh
   exact hh.congr gEq
  have p2Integral : (∫ x : ℝ×ℝ,p2 x^2 ∂mu)=(∫ r : ℝ,G r ∂m0) := by
   have pe : (∫ x : ℝ×ℝ,p2 x^2 ∂mu)=(∫ r : ℝ,S r ∂radial) :=
    MeasureTheory.integral_prod (μ:=radial) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ)) (fun x => p2 x^2) h2.integrable_sq
   rw [pe,integral_withDensity_eq_integral_toReal_smul (μ:=m0) (by fun_prop) (Filter.Eventually.of_forall (fun r : ℝ => ENNReal.ofReal_lt_top))]
   exact MeasureTheory.integral_congr_ae gEq
  have vanishG (r : ℝ) (hr : 1<r) : G r=0 := by
   have hz (z : ℝ) : p2 (r,z)=0 := by
    change r*F (r,z)*V (r,z)=0
    have hf0 : F (r,z)=0 := hsupp (r,z) (by linarith)
    rw [hf0];ring
   simp only [G,S,hz,zero_pow (by norm_num : (2:ℕ)≠0),MeasureTheory.integral_zero,mul_zero]
  have lowSub : Set.Ioc (0:ℝ) 1 ⊆ Set.Ioi (0:ℝ) := fun r hr => hr.1
  have restrictEq : m0.restrict (Set.Ioc (0:ℝ) 1)=MeasureTheory.volume.restrict (Set.Ioc (0:ℝ) 1) := by
   change (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).restrict (Set.Ioc (0:ℝ) 1)=_
   rw [MeasureTheory.Measure.restrict_restrict measurableSet_Ioc,Set.inter_eq_left.mpr lowSub]
  have iGOn : MeasureTheory.IntegrableOn G (Set.Ioi (0:ℝ)) := iG
  have iCut : MeasureTheory.IntegrableOn G (Set.Ioc (0:ℝ) 1) := iGOn.mono_set lowSub
  have cutEq : (∫ r : ℝ,G r ∂m0)=(∫ r in Set.Ioc (0:ℝ) 1,G r) := by
   have hh : G=ᵐ[m0] (Set.Ioc (0:ℝ) 1).indicator G := by
    filter_upwards [pos0] with r hr
    by_cases hh : r≤1
    · rw [Set.indicator_of_mem (show r∈Set.Ioc (0:ℝ) 1 from ⟨hr,hh⟩)]
    · rw [Set.indicator_of_notMem (show r∉Set.Ioc (0:ℝ) 1 from fun h => hh h.2),vanishG r (lt_of_not_ge hh)]
   rw [MeasureTheory.integral_congr_ae hh,MeasureTheory.integral_indicator measurableSet_Ioc,restrictEq]
  have gBound (r : ℝ) (hr : r∈Set.Ioc (0:ℝ) 1) : G r≤(c*O)^2*(W r^2/r) := by
   obtain ⟨hv,bv⟩ := ht r hr.1
   have rowSq : (∫ z : ℝ,V (r,z)^2)≤(c*O)^2 := by
    have hh := (sq_le_sq₀ ENNReal.toReal_nonneg (mul_nonneg hc hO)).2 bv
    rw [normSq MeasureTheory.volume (fun z : ℝ => V (r,z)) hv] at hh
    exact hh
   have point (z : ℝ) : r*p2 (r,z)^2≤(W r^2/r)*V (r,z)^2 := by
    have sqG : (r^2*F (r,z))^2≤W r^2 := by
     have hh := (sq_le_sq₀ (abs_nonneg _) (nonW r)).2 (pointW r z)
     simpa only [sq_abs] using hh
    calc
     r*p2 (r,z)^2=(r^2*F (r,z))^2*(V (r,z)^2/r) := by dsimp only [p2];field_simp [hr.1.ne'] <;> ring
     _≤W r^2*(V (r,z)^2/r) := mul_le_mul_of_nonneg_right sqG (div_nonneg (sq_nonneg _) hr.1.le)
     _=(W r^2/r)*V (r,z)^2 := by ring
   have hh := MeasureTheory.integral_mono ((row2 r).integrable_sq.const_mul r)
    (hv.integrable_sq.const_mul (W r^2/r)) point
   rw [MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul] at hh
   have more := mul_le_mul_of_nonneg_left rowSq (div_nonneg (sq_nonneg (W r)) hr.1.le)
   change r*S r≤_
   exact hh.trans (by nlinarith only [more])
  have totalSq : (∫ x : ℝ×ℝ,p2 x^2 ∂mu)≤(c*O)^2*eps^2*(2+Real.log K) := by
   have hh := MeasureTheory.integral_mono_ae iCut (iW.const_mul ((c*O)^2)) (by
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with r hr
    exact gBound r hr)
   rw [MeasureTheory.integral_const_mul] at hh
   rw [p2Integral,cutEq]
   have hh' := mul_le_mul_of_nonneg_left bW (sq_nonneg (c*O))
   exact hh.trans (by nlinarith only [hh'])
  have lpos : 0≤2+Real.log K := by have h := Real.log_nonneg (le_of_lt hK);linarith
  have b2 : n2 p2≤eps*c*O*Real.sqrt (2+Real.log K) := by
   apply (sq_le_sq₀ (nNN p2) (by positivity)).1
   rw [mul_pow,mul_pow,mul_pow,Real.sq_sqrt lpos,normSq mu p2 h2]
   nlinarith only [totalSq]
  obtain ⟨i1,bt1⟩ := cs p1 Jz h1 hJz
  obtain ⟨i2,bt2⟩ := cs p2 Jr h2 hJr
  have intFn : (fun x : ℝ×ℝ => x.1*F x*(Jz x*Ur x-Jr x*V x))=
   (fun x : ℝ×ℝ => p1 x*Jz x-p2 x*Jr x) := by funext x;dsimp only [p1,p2];ring
  have iT : MeasureTheory.Integrable (fun x : ℝ×ℝ => x.1*F x*(Jz x*Ur x-Jr x*V x)) mu := by
   rw [intFn];exact i1.sub i2
  have splitT : T=T1-T2 := by
   change (∫ x : ℝ×ℝ,x.1*F x*(Jz x*Ur x-Jr x*V x) ∂mu)=_
   rw [intFn,MeasureTheory.integral_sub i1 i2]
  have bT1 : |T1|≤eps*O/Real.sqrt 8*n2 Jz := bt1.trans (mul_le_mul_of_nonneg_right b1 (nNN Jz))
  have bT2 : |T2|≤eps*c*O*Real.sqrt (2+Real.log K)*n2 Jr := bt2.trans (mul_le_mul_of_nonneg_right b2 (nNN Jr))
  have bT : |T|≤eps*O*(n2 Jz/Real.sqrt 8+c*Real.sqrt (2+Real.log K)*n2 Jr) := by
   rw [splitT]
   have hh : |T1-T2|≤|T1|+|T2| := by simpa only [sub_zero,zero_sub,abs_neg] using abs_sub_le T1 0 T2
   calc
    |T1-T2|≤|T1|+|T2| := hh
    _≤eps*O/Real.sqrt 8*n2 Jz+eps*c*O*Real.sqrt (2+Real.log K)*n2 Jr := add_le_add bT1 bT2
    _=_ := by ring
  have old : c=1/Real.sqrt 2 → |T|≤eps*(Real.sqrt ((2+Real.log K)/2)*n2 Jr+n2 Jz/Real.sqrt 8)*O := by
   intro ce
   have se : Real.sqrt ((2+Real.log K)/2)=Real.sqrt (2+Real.log K)/Real.sqrt 2 := Real.sqrt_div lpos _
   rw [se]
   rw [ce] at bT
   convert! bT using 1 <;> ring
  exact ⟨hF,hJ,hJr,hJz,hG,mW,iW,bW,h1,h2,b1,b2,i1,i2,iT,splitT,bT1,bT2,bT,old⟩
end BRKWorkspace
