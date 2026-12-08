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
  have physicalF : (let Vec : Type := (ℝ×ℝ)×ℝ
  ∀ u : Vec → Vec,
  (∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) →
  (∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
   (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,
     (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2)) →
  let F : ℝ×ℝ → ℝ := fun x => if x.1=0 then
   (deriv (fun t : ℝ => (u ((t,0),x.2)).1.2) 0-deriv (fun t : ℝ => (u ((0,t),x.2)).1.1) 0)/2
   else (u ((x.1,0),x.2)).1.2/x.1
  ∃ f : SchwartzMap (ℝ×ℝ) ℝ,∀ x : ℝ×ℝ,f x=F x
  ) := by
   as_aux_lemma =>
    try dsimp only
    intro u hs rot
    try dsimp only
    let Vec : Type := (ℝ×ℝ)×ℝ
    let F : ℝ×ℝ → ℝ := fun x => if x.1=0 then
     (deriv (fun t : ℝ => (u ((t,0),x.2)).1.2) 0-deriv (fun t : ℝ => (u ((0,t),x.2)).1.1) 0)/2
     else (u ((x.1,0),x.2)).1.2/x.1
    obtain ⟨su,hu⟩ := hs
    let L : (ℝ×ℝ) →L[ℝ] Vec :=
     ((ContinuousLinearMap.fst ℝ ℝ ℝ).prod (0 : (ℝ×ℝ) →L[ℝ] ℝ)).prod (ContinuousLinearMap.snd ℝ ℝ ℝ)
    have lnorm (x : ℝ×ℝ) : ‖L x‖=‖x‖ := by
     change max (max ‖x.1‖ ‖(0:ℝ)‖) ‖x.2‖=max ‖x.1‖ ‖x.2‖
     rw [norm_zero,max_eq_left (norm_nonneg _)]
    have growth : ∃ (k : ℕ) (C : ℝ),∀ x : ℝ×ℝ,‖x‖≤C*(1+‖L x‖)^k := by
     refine ⟨1,1,?_⟩;intro x;rw [lnorm];simp only [pow_one,one_mul];linarith
    let first : Vec →L[ℝ] ℝ := (ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ×ℝ) ℝ)
    let s1 : SchwartzMap Vec ℝ := SchwartzMap.postcompCLM first su
    let ey : Vec := ((0,1),0)
    let dy : SchwartzMap Vec ℝ := SchwartzMap.evalCLM ℝ Vec ℝ ey (SchwartzMap.fderivCLM ℝ Vec ℝ s1)
    let b : SchwartzMap (ℝ×ℝ) ℝ := SchwartzMap.compCLM ℝ L.hasTemperateGrowth growth dy
    let f : SchwartzMap (ℝ×ℝ) ℝ := -b
    have eq1 (x : Vec) : s1 x=(u x).1.1 := by change (su x).1.1=(u x).1.1;rw [hu]
    have bEq (r z : ℝ) : b (r,z)=fderiv ℝ s1 ((r,0),z) ey := rfl
    have fEq (r z : ℝ) : f (r,z)= -fderiv ℝ s1 ((r,0),z) ey := rfl
    have angular (r z : ℝ) : r*f (r,z)=(u ((r,0),z)).1.2 := by
     have hp : HasDerivAt (fun t : ℝ => ((r*Real.cos t,r*Real.sin t),z)) (((0,r),0) : Vec) 0 := by
      convert (((Real.hasDerivAt_cos (0:ℝ)).const_mul r).prodMk
       ((Real.hasDerivAt_sin (0:ℝ)).const_mul r)).prodMk (hasDerivAt_const (0:ℝ) z) using 1 <;> simp
     have tangent : (((0,r),0) : Vec)=r • ey := by
      change (((0:ℝ),r),0)=((r*0,r*1),r*0);simp
     have dc : fderiv ℝ s1 ((r,0),z) ((0,r),0)= -(r*f (r,z)) := by
      rw [tangent,map_smul,fEq]
      change r*fderiv ℝ s1 ((r,0),z) ey= -(r* -fderiv ℝ s1 ((r,0),z) ey)
      ring
     have chain := s1.differentiableAt.hasFDerivAt.comp_hasDerivAt 0 hp
     have dl : deriv (fun t : ℝ => s1 ((r*Real.cos t,r*Real.sin t),z)) 0= -(r*f (r,z)) := by
      convert! chain.deriv using 1 <;> try simp only [Real.cos_zero,Real.sin_zero,mul_one,mul_zero,dc,Function.comp_apply] <;> try rfl
     have dr : HasDerivAt (fun t : ℝ => (u ((r,0),z)).1.1*Real.cos t-(u ((r,0),z)).1.2*Real.sin t) (-(u ((r,0),z)).1.2) 0 := by
      convert ((Real.hasDerivAt_cos (0:ℝ)).const_mul ((u ((r,0),z)).1.1)).sub
       ((Real.hasDerivAt_sin (0:ℝ)).const_mul ((u ((r,0),z)).1.2)) using 1 <;> simp
     have ef : (fun t : ℝ => s1 ((r*Real.cos t,r*Real.sin t),z))=
      (fun t : ℝ => (u ((r,0),z)).1.1*Real.cos t-(u ((r,0),z)).1.2*Real.sin t) := by
      funext t;rw [eq1]
      have h := congrArg (fun x : Vec => x.1.1) (rot r 0 z t)
      simpa only [zero_mul,sub_zero,add_zero] using h
     have e := dl.symm.trans ((congrArg (fun h : ℝ → ℝ => deriv h 0) ef).trans dr.deriv)
     linarith only [e]
    have axisY (z : ℝ) : deriv (fun t : ℝ => (u ((0,t),z)).1.1) 0= -f (0,z) := by
     have hp : HasDerivAt (fun t : ℝ => ((0,t),z)) ey 0 :=
      ((hasDerivAt_const (0:ℝ) 0).prodMk (hasDerivAt_id (0:ℝ))).prodMk (hasDerivAt_const (0:ℝ) z)
     have hd := s1.differentiableAt.hasFDerivAt.comp_hasDerivAt 0 hp
     have ef : (fun t : ℝ => s1 ((0,t),z))=(fun t : ℝ => (u ((0,t),z)).1.1) := funext (fun t => eq1 ((0,t),z))
     have ee : deriv (fun t : ℝ => (u ((0,t),z)).1.1) 0=fderiv ℝ s1 ((0,0),z) ey :=
      (congrArg (fun h : ℝ → ℝ => deriv h 0) ef).symm.trans hd.deriv
     rw [ee,fEq];ring
    have axisXY (z : ℝ) : deriv (fun t : ℝ => (u ((0,t),z)).1.1) 0= -deriv (fun t : ℝ => (u ((t,0),z)).1.2) 0 := by
     have ef : (fun t : ℝ => (u ((0,t),z)).1.1)=(fun t : ℝ => -(u ((t,0),z)).1.2) := by
      funext t
      have h := congrArg (fun x : Vec => x.1.1) (rot t 0 z (Real.pi/2))
      simpa only [Real.cos_pi_div_two,Real.sin_pi_div_two,mul_zero,zero_mul,mul_one,sub_zero,add_zero,zero_sub] using h
     have h := congrArg (fun g : ℝ → ℝ => deriv g 0) ef
     simpa only [deriv_neg] using h
    refine ⟨f,?_⟩
    intro x
    obtain ⟨r,z⟩ := x
    by_cases hr : r=0
    · subst r
      dsimp only [F]
      rw [if_pos rfl]
      have a := axisY z
      have b := axisXY z
      linarith only [a,b]
    · dsimp only [F]
      rw [if_neg hr]
      apply (eq_div_iff hr).2
      simpa only [mul_comm] using angular r z
  all_goals sorry
end BRKWorkspace
