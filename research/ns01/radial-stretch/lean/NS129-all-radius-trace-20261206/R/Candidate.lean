import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro v axis k
  let p : ℝ → ℝ := deriv v
  let a : ℝ → ℝ := deriv p
  let G : ℝ → ℝ := fun r => p r/r
  let A : ℝ → ℝ := fun r => a r+G r-k^2*v r
  let L : ℝ → ℝ := fun r => a r+3*G r-k^2*v r
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
  let n2 : (ℝ → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 radial).toReal
  let vp : SchwartzMap ℝ ℝ := SchwartzMap.derivCLM ℝ ℝ v
  let va : SchwartzMap ℝ ℝ := SchwartzMap.derivCLM ℝ ℝ vp
  have vpv (r : ℝ) : vp r=p r := rfl
  have vav (r : ℝ) : va r=a r := rfl
  have pv0 : p 0=0 := axis
  have cp : Continuous p := vp.continuous
  have ca : Continuous a := va.continuous
  have mg : Measurable G := cp.measurable.div measurable_id
  have ma : Measurable A := (ca.measurable.add mg).sub (v.continuous.measurable.const_mul _)
  have ml : Measurable L := (ca.measurable.add (mg.const_mul _)).sub (v.continuous.measurable.const_mul _)
  have aePos : ∀ᵐ r : ℝ ∂m0,0<r := MeasureTheory.ae_restrict_mem measurableSet_Ioi
  have prodS (f g : SchwartzMap ℝ ℝ) : MeasureTheory.Integrable (fun r : ℝ => f r*g r) :=
   (SchwartzMap.pairing (ContinuousLinearMap.mul ℝ ℝ) f g).integrable
  have wSq (f : SchwartzMap ℝ ℝ) : MeasureTheory.Integrable (fun r : ℝ => r*(f r)^2) m0 := by
   let ff := SchwartzMap.pairing (ContinuousLinearMap.mul ℝ ℝ) f f
   let wf := SchwartzMap.smulLeftCLM ℝ (fun r : ℝ => r) ff
   have hid : (fun r : ℝ => r).HasTemperateGrowth := by fun_prop
   have he (r : ℝ) : wf r=r*(f r)^2 := by
    simp only [wf,SchwartzMap.smulLeftCLM_apply_apply hid,smul_eq_mul]
    change r*(f r*f r)=r*(f r)^2
    ring
   exact (wf.integrable.congr (Filter.Eventually.of_forall he)).restrict
  let K : ℝ := SchwartzMap.seminorm ℝ 0 0 va
  have K0 : 0≤K := apply_nonneg _ _
  have ab (r : ℝ) : |a r|≤K := va.norm_le_seminorm ℝ r
  have ratio (r : ℝ) (hr : 0<r) : |G r|≤K := by
   have hv : p r=∫ s in (0:ℝ)..r,a s := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
     (fun s _ => show HasDerivAt p (a s) s from vp.hasDerivAt s) (ca.intervalIntegrable 0 r),pv0]
    ring
   have hb := intervalIntegral.norm_integral_le_of_norm_le_const
    (a:=(0:ℝ)) (b:=r) (C:=K) (f:=a) (fun s _ => by simpa only [Real.norm_eq_abs] using ab s)
   have hp : |p r|≤K*r := by
    rw [hv]
    simpa only [Real.norm_eq_abs,sub_zero,abs_of_pos hr] using hb
   rw [show G r=p r/r by rfl,abs_div,abs_of_pos hr]
   exact (div_le_iff₀ hr).2 hp
  have gInt : MeasureTheory.Integrable (fun r : ℝ => r*(G r)^2) m0 := by
   have mh : Measurable (fun r : ℝ => r*(G r)^2) := measurable_id.mul (mg.pow_const 2)
   have small : MeasureTheory.IntegrableOn (fun r : ℝ => r*(G r)^2) (Set.Ioc (0:ℝ) 1) := by
    have ic : MeasureTheory.IntegrableOn (fun _ : ℝ => K^2) (Set.Ioc (0:ℝ) 1) :=
     ((continuous_const : Continuous (fun _ : ℝ => K^2)).integrableOn_Icc).mono_set Set.Ioc_subset_Icc_self
    apply ic.mono' mh.aestronglyMeasurable
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with r hr
    rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg hr.1.le (sq_nonneg _))]
    have gs : (G r)^2≤K^2 := by
     simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg (G r)) K0).2 (ratio r hr.1)
    exact (mul_le_mul hr.2 gs (sq_nonneg _) (by norm_num : (0:ℝ)≤1)).trans_eq (one_mul _)
   have tail : MeasureTheory.IntegrableOn (fun r : ℝ => r*(G r)^2) (Set.Ioi (1:ℝ)) := by
    have ip : MeasureTheory.IntegrableOn (fun r : ℝ => (p r)^2) (Set.Ioi (1:ℝ)) := by
     simpa only [vpv,pow_two] using (prodS vp vp).integrableOn
    apply ip.mono' mh.aestronglyMeasurable
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
    have rp : 0<r := lt_trans (by norm_num : (0:ℝ)<1) hr
    rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg rp.le (sq_nonneg _))]
    calc
     r*(G r)^2=(p r)^2/r := by dsimp only [G];field_simp [rp.ne'] <;> ring
     _≤(p r)^2 := (div_le_iff₀ rp).2 (by simpa only [mul_one] using mul_le_mul_of_nonneg_left (show (1:ℝ)≤r from hr.le) (sq_nonneg (p r)))
   have se : Set.Ioc (0:ℝ) 1 ∪ Set.Ioi (1:ℝ)=Set.Ioi (0:ℝ) := by
    ext r
    simp only [Set.mem_union,Set.mem_Ioc,Set.mem_Ioi]
    constructor
    · rintro (h|h) <;> linarith
    · intro hr
      by_cases hh : r≤1
      · exact Or.inl ⟨hr,hh⟩
      · exact Or.inr (lt_of_not_ge hh)
   change MeasureTheory.IntegrableOn (fun r : ℝ => r*(G r)^2) (Set.Ioi (0:ℝ))
   simpa only [se] using small.union tail
  have weightEq (f : ℝ → ℝ) : (fun r : ℝ => (ENNReal.ofReal r).toReal • (f r)^2)=ᵐ[m0] (fun r => r*(f r)^2) := by
   filter_upwards [aePos] with r hr
   rw [ENNReal.toReal_ofReal hr.le,smul_eq_mul]
  have toPhys (f : ℝ → ℝ) (mf : Measurable f) (hi : MeasureTheory.Integrable (fun r : ℝ => r*(f r)^2) m0) : MeasureTheory.MemLp f 2 radial := by
   apply (MeasureTheory.memLp_two_iff_integrable_sq mf.aestronglyMeasurable).2
   rw [MeasureTheory.integrable_withDensity_iff_integrable_smul' (by fun_prop) (Filter.Eventually.of_forall (fun r : ℝ => ENNReal.ofReal_lt_top))]
   exact hi.congr (weightEq f).symm
  have toWeight (f : ℝ → ℝ) (hf : MeasureTheory.MemLp f 2 radial) : MeasureTheory.Integrable (fun r : ℝ => r*(f r)^2) m0 := by
   have hh := hf.integrable_sq
   rw [MeasureTheory.integrable_withDensity_iff_integrable_smul' (by fun_prop) (Filter.Eventually.of_forall (fun r : ℝ => ENNReal.ofReal_lt_top))] at hh
   exact hh.congr (weightEq f)
  have nv : MeasureTheory.MemLp (fun r : ℝ => v r) 2 radial := toPhys _ v.continuous.measurable (wSq v)
  have na : MeasureTheory.MemLp a 2 radial := toPhys a ca.measurable (wSq va)
  have ng : MeasureTheory.MemLp G 2 radial := toPhys G mg gInt
  have nA : MeasureTheory.MemLp A 2 radial := (na.add ng).sub (nv.const_mul (k^2))
  have nL : MeasureTheory.MemLp L 2 radial := (na.add (ng.const_mul 3)).sub (nv.const_mul (k^2))
  have iA := toWeight A nA
  have iL := toWeight L nL
  have normW (f : ℝ → ℝ) (hf : MeasureTheory.MemLp f 2 radial) : n2 f^2=∫ r in Set.Ioi (0:ℝ),r*(f r)^2 := by
   change (MeasureTheory.eLpNorm f 2 radial).toReal^2=_
   rw [←MeasureTheory.Lp.norm_toLp f hf]
   calc
    ‖hf.toLp f‖^2=inner ℝ (hf.toLp f) (hf.toLp f) := (real_inner_self_eq_norm_sq _).symm
    _=∫ r : ℝ,(f r)^2 ∂radial := by
     rw [MeasureTheory.L2.inner_def]
     apply MeasureTheory.integral_congr_ae
     filter_upwards [hf.coeFn_toLp] with r hr
     simp [real_inner_self_eq_norm_sq,Real.norm_eq_abs,hr]
    _=_ := by
     rw [integral_withDensity_eq_integral_toReal_smul (by fun_prop) (Filter.Eventually.of_forall (fun r : ℝ => ENNReal.ofReal_lt_top))]
     exact MeasureTheory.integral_congr_ae (weightEq f)
  let H : ℝ → ℝ := fun r => (p r)^2-k^2*(v r)^2
  let D : ℝ → ℝ := fun r => 2*p r*a r-2*k^2*v r*p r
  have hd (r : ℝ) : HasDerivAt H (D r) r := by
   have hp : HasDerivAt p (a r) r := vp.hasDerivAt r
   have hv : HasDerivAt (fun x : ℝ => v x) (p r) r := v.hasDerivAt r
   convert (hp.pow 2).sub ((hv.pow 2).const_mul (k^2)) using 1
   <;> dsimp only [H,D] <;> norm_num <;> ring
  have iD : MeasureTheory.IntegrableOn D (Set.Ioi (0:ℝ)) := by
   convert (((prodS vp va).const_mul 2).sub ((prodS v vp).const_mul (2*k^2))).integrableOn (s:=Set.Ioi (0:ℝ)) using 1
   ext r
   change 2*p r*a r-2*k^2*v r*p r=2*(p r*a r)-(2*k^2)*(v r*p r)
   ring
  have vpLim : Filter.Tendsto p Filter.atTop (nhds 0) := vp.tendsto_cocompact.mono_left atTop_le_cocompact
  have vLim : Filter.Tendsto (fun r : ℝ => v r) Filter.atTop (nhds 0) := v.tendsto_cocompact.mono_left atTop_le_cocompact
  have hLim : Filter.Tendsto H Filter.atTop (nhds 0) := by
   convert (vpLim.pow 2).sub ((vLim.pow 2).const_mul (k^2)) using 1 <;> simp [H]
  have ftc : (∫ r in Set.Ioi (0:ℝ),D r)=k^2*(v 0)^2 := by
   have hh := MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto' (fun r _ => hd r) iD hLim
   simpa only [H,pv0,zero_pow (by norm_num : (2:ℕ)≠0),zero_sub,sub_zero,neg_neg] using hh
  have point (r : ℝ) (hr : 0<r) : r*(L r)^2=r*(A r)^2+8*(r*(G r)^2)+2*D r := by
   dsimp only [L,A,G,D]
   field_simp [hr.ne']
   <;> ring
  have energy : (∫ r in Set.Ioi (0:ℝ),r*(L r)^2)=(∫ r in Set.Ioi (0:ℝ),r*(A r)^2)+8*(∫ r in Set.Ioi (0:ℝ),r*(G r)^2)+2*k^2*(v 0)^2 := by
   calc
    _=∫ r in Set.Ioi (0:ℝ),r*(A r)^2+8*(r*(G r)^2)+2*D r := by
     apply MeasureTheory.integral_congr_ae
     filter_upwards [aePos] with r hr
     exact point r hr
    _=_ := by
     change (∫ r : ℝ,r*(A r)^2+8*(r*(G r)^2)+2*D r ∂m0)=(∫ r : ℝ,r*(A r)^2 ∂m0)+8*(∫ r : ℝ,r*(G r)^2 ∂m0)+2*k^2*(v 0)^2
     have split1 : (∫ r : ℝ,r*(A r)^2+8*(r*(G r)^2)+2*D r ∂m0)=(∫ r : ℝ,r*(A r)^2+8*(r*(G r)^2) ∂m0)+(∫ r : ℝ,2*D r ∂m0) := by
      simpa only [Pi.add_apply] using MeasureTheory.integral_add (iA.add (gInt.const_mul 8)) (iD.const_mul 2)
     have split2 : (∫ r : ℝ,r*(A r)^2+8*(r*(G r)^2) ∂m0)=(∫ r : ℝ,r*(A r)^2 ∂m0)+(∫ r : ℝ,8*(r*(G r)^2) ∂m0) := by
      simpa only [Pi.add_apply] using MeasureTheory.integral_add iA (gInt.const_mul 8)
     rw [split1,split2,MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul,show (∫ r : ℝ,D r ∂m0)=k^2*(v 0)^2 from ftc]
     ring
  have normEnergy : n2 L^2=n2 A^2+8*n2 G^2+2*k^2*(v 0)^2 := by rw [normW L nL,normW A nA,normW G ng];exact energy
  have b8 : 8*n2 G^2≤n2 L^2 := by nlinarith [sq_nonneg (n2 A),sq_nonneg (k*v 0)]
  have b2 : 2*k^2*(v 0)^2≤n2 L^2 := by nlinarith [sq_nonneg (n2 A),sq_nonneg (n2 G)]
  have root8 : (Real.sqrt (8:ℝ))^2=8 := Real.sq_sqrt (by norm_num)
  have root2 : (Real.sqrt (2:ℝ))^2=2 := Real.sq_sqrt (by norm_num)
  have h8 : 0<Real.sqrt (8:ℝ) := Real.sqrt_pos.2 (by norm_num)
  have h2 : 0<Real.sqrt (2:ℝ) := Real.sqrt_pos.2 (by norm_num)
  have nb8 : n2 G≤n2 L/Real.sqrt 8 := by
   apply (le_div_iff₀ h8).2
   apply (sq_le_sq₀ (mul_nonneg ENNReal.toReal_nonneg h8.le) ENNReal.toReal_nonneg).1
   nlinarith only [b8,root8]
  have nb2 : |k*v 0|≤n2 L/Real.sqrt 2 := by
   apply (le_div_iff₀ h2).2
   apply (sq_le_sq₀ (mul_nonneg (abs_nonneg _) h2.le) ENNReal.toReal_nonneg).1
   rw [mul_pow,sq_abs,mul_pow,root2]
   nlinarith only [b2]
  have prodR (f g : SchwartzMap ℝ ℝ) : MeasureTheory.Integrable (fun r : ℝ => r*f r*g r) := by
   let fg := SchwartzMap.pairing (ContinuousLinearMap.mul ℝ ℝ) f g
   let rfg := SchwartzMap.smulLeftCLM ℝ (fun r : ℝ => r) fg
   have hid : (fun r : ℝ => r).HasTemperateGrowth := by fun_prop
   have he (r : ℝ) : rfg r=r*f r*g r := by
    simp only [rfg,SchwartzMap.smulLeftCLM_apply_apply hid,smul_eq_mul]
    change r*(f r*g r)=r*f r*g r
    ring
   exact rfg.integrable.congr (Filter.Eventually.of_forall he)
  let Q : ℝ → ℝ := fun r => (p r)^2-2*k^2*r*v r*p r
  let B : ℝ → ℝ := fun r => 2*p r*a r-2*k^2*(v r*p r+r*(p r)^2+r*v r*a r)
  have qd (r : ℝ) : HasDerivAt Q (B r) r := by
   have hp : HasDerivAt p (a r) r := vp.hasDerivAt r
   have hv : HasDerivAt (fun x : ℝ => v x) (p r) r := v.hasDerivAt r
   convert (hp.pow 2).sub ((((hasDerivAt_id r).mul hv).mul hp).const_mul (2*k^2)) using 1
   · funext z
     change (p z)^2-2*k^2*z*v z*p z=(p z)^2-(2*k^2)*((z*v z)*p z)
     ring
   · change 2*p r*a r-2*k^2*(v r*p r+r*(p r)^2+r*v r*a r)=
      2*(p r)^(2-1)*a r-(2*k^2)*((1*v r+r*p r)*p r+(r*v r)*a r)
     ring
  have iB : MeasureTheory.IntegrableOn B (Set.Ioi (0:ℝ)) := by
   convert (((prodS vp va).const_mul 2).sub ((((prodS v vp).add (prodR vp vp)).add (prodR v va)).const_mul (2*k^2))).integrableOn (s:=Set.Ioi (0:ℝ)) using 1
   ext r
   change 2*p r*a r-2*k^2*(v r*p r+r*(p r)^2+r*v r*a r)=2*(p r*a r)-(2*k^2)*((v r*p r+r*p r*p r)+r*v r*a r)
   ring
  let vps : SchwartzMap ℝ ℝ := SchwartzMap.pairing (ContinuousLinearMap.mul ℝ ℝ) v vp
  let rvps : SchwartzMap ℝ ℝ := SchwartzMap.smulLeftCLM ℝ (fun r : ℝ => r) vps
  have rvpsEq (r : ℝ) : rvps r=r*v r*p r := by
   have hid : (fun r : ℝ => r).HasTemperateGrowth := by fun_prop
   simp only [rvps,SchwartzMap.smulLeftCLM_apply_apply hid,smul_eq_mul]
   change r*(v r*p r)=r*v r*p r
   ring
  have rvpsFun : (rvps : ℝ → ℝ)=(fun r : ℝ => r*v r*p r) := funext rvpsEq
  have rvpsLim : Filter.Tendsto (fun r : ℝ => r*v r*p r) Filter.atTop (nhds 0) := by
   have hh := rvps.tendsto_cocompact.mono_left atTop_le_cocompact
   rw [rvpsFun] at hh
   exact hh
  have qLim : Filter.Tendsto Q Filter.atTop (nhds 0) := by
   convert (vpLim.pow 2).sub (rvpsLim.const_mul (2*k^2)) using 1
   · funext r
     dsimp only [Q]
     ring
   · norm_num
  have bFTC : (∫ r in Set.Ioi (0:ℝ),B r)=0 := by
   have hh := MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto' (fun r _ => qd r) iB qLim
   simpa [Q,pv0] using hh
  have ipw : MeasureTheory.Integrable (fun r : ℝ => r*(p r)^2) m0 := wSq vp
  have iaw : MeasureTheory.Integrable (fun r : ℝ => r*(a r)^2) m0 := wSq va
  have ivw : MeasureTheory.Integrable (fun r : ℝ => r*(v r)^2) m0 := wSq v
  have aPoint (r : ℝ) (hr : 0<r) : r*(A r)^2=r*(a r)^2+r*(G r)^2+2*k^2*(r*(p r)^2)+k^4*(r*(v r)^2)+B r := by
   dsimp only [A,G,B]
   field_simp [hr.ne']
   <;> ring
  have expandA : (∫ r in Set.Ioi (0:ℝ),r*(A r)^2)=
   (∫ r in Set.Ioi (0:ℝ),r*(a r)^2)+(∫ r in Set.Ioi (0:ℝ),r*(G r)^2)+
   2*k^2*(∫ r in Set.Ioi (0:ℝ),r*(p r)^2)+k^4*(∫ r in Set.Ioi (0:ℝ),r*(v r)^2) := by
   calc
    _=∫ r in Set.Ioi (0:ℝ),r*(a r)^2+r*(G r)^2+2*k^2*(r*(p r)^2)+k^4*(r*(v r)^2)+B r := by
     apply MeasureTheory.integral_congr_ae
     filter_upwards [aePos] with r hr
     exact aPoint r hr
    _=_ := by
     change (∫ r : ℝ,r*(a r)^2+r*(G r)^2+2*k^2*(r*(p r)^2)+k^4*(r*(v r)^2)+B r ∂m0)=_
     have s1 : (∫ r : ℝ,r*(a r)^2+r*(G r)^2+2*k^2*(r*(p r)^2)+k^4*(r*(v r)^2)+B r ∂m0)=
      (∫ r : ℝ,r*(a r)^2+r*(G r)^2+2*k^2*(r*(p r)^2)+k^4*(r*(v r)^2) ∂m0)+(∫ r : ℝ,B r ∂m0) := by
      simpa only [Pi.add_apply] using MeasureTheory.integral_add (((iaw.add gInt).add (ipw.const_mul (2*k^2))).add (ivw.const_mul (k^4))) iB
     have s2 : (∫ r : ℝ,r*(a r)^2+r*(G r)^2+2*k^2*(r*(p r)^2)+k^4*(r*(v r)^2) ∂m0)=
      (∫ r : ℝ,r*(a r)^2+r*(G r)^2+2*k^2*(r*(p r)^2) ∂m0)+(∫ r : ℝ,k^4*(r*(v r)^2) ∂m0) := by
      simpa only [Pi.add_apply] using MeasureTheory.integral_add ((iaw.add gInt).add (ipw.const_mul (2*k^2))) (ivw.const_mul (k^4))
     have s3 : (∫ r : ℝ,r*(a r)^2+r*(G r)^2+2*k^2*(r*(p r)^2) ∂m0)=
      (∫ r : ℝ,r*(a r)^2+r*(G r)^2 ∂m0)+(∫ r : ℝ,2*k^2*(r*(p r)^2) ∂m0) := by
      simpa only [Pi.add_apply] using MeasureTheory.integral_add (iaw.add gInt) (ipw.const_mul (2*k^2))
     have s4 : (∫ r : ℝ,r*(a r)^2+r*(G r)^2 ∂m0)=
      (∫ r : ℝ,r*(a r)^2 ∂m0)+(∫ r : ℝ,r*(G r)^2 ∂m0) := by
      simpa only [Pi.add_apply] using MeasureTheory.integral_add iaw gInt
     rw [s1,s2,s3,s4,MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul,
      show (∫ r : ℝ,B r ∂m0)=0 from bFTC]
     ring
  have weightedNonneg (f : ℝ → ℝ) : 0≤∫ r : ℝ,r*(f r)^2 ∂m0 := by
   apply MeasureTheory.integral_nonneg_of_ae
   filter_upwards [aePos] with r hr
   exact mul_nonneg hr.le (sq_nonneg _)
  have coercive : 9*(∫ r in Set.Ioi (0:ℝ),r*(G r)^2)+k^4*(∫ r in Set.Ioi (0:ℝ),r*(v r)^2)≤n2 L^2 := by
   rw [normW L nL]
   have hpNN : 0≤2*k^2*(∫ r in Set.Ioi (0:ℝ),r*(p r)^2) := mul_nonneg (by positivity) (weightedNonneg p)
   have axisNN : 0≤2*k^2*(v 0)^2 := by positivity
   nlinarith only [energy,expandA,weightedNonneg a,hpNN,axisNN]
  have trace : ∀ x : ℝ,0≤x → 3*k^2*(v x)^2≤n2 L^2 ∧
   |k*v x|≤n2 L/Real.sqrt 3 ∧ |k*v x|≤n2 L/Real.sqrt 2 := by
   intro x hx
   let t : ℝ → ℝ := fun s => -6*k^2*v s*p s
   let q : ℝ → ℝ := fun s => k^4*(s*(v s)^2)+9*(s*(G s)^2)
   have it : MeasureTheory.Integrable t := by
    convert (prodS v vp).const_mul (-6*k^2) using 1
    ext s
    change -6*k^2*v s*p s=(-6*k^2)*(v s*p s)
    ring
   have iq : MeasureTheory.Integrable q m0 := (ivw.const_mul (k^4)).add (gInt.const_mul 9)
   have sub : Set.Ioi x ⊆ Set.Ioi (0:ℝ) := fun s hs => lt_of_le_of_lt hx hs
   have iqOn : MeasureTheory.IntegrableOn q (Set.Ioi (0:ℝ)) := iq
   have iqTail : MeasureTheory.IntegrableOn q (Set.Ioi x) := iqOn.mono_set sub
   have td (s : ℝ) : HasDerivAt (fun z : ℝ => -3*k^2*(v z)^2) (t s) s := by
    have hv : HasDerivAt (fun z : ℝ => v z) (p s) s := v.hasDerivAt s
    convert (hv.pow 2).const_mul (-3*k^2) using 1
    <;> dsimp only [t] <;> norm_num <;> ring
   have tLim : Filter.Tendsto (fun z : ℝ => -3*k^2*(v z)^2) Filter.atTop (nhds 0) := by
    convert (vLim.pow 2).const_mul (-3*k^2) using 1
    <;> norm_num
   have tFTC : (∫ s in Set.Ioi x,t s)=3*k^2*(v x)^2 := by
    have itt : MeasureTheory.IntegrableOn t (Set.Ioi x) := it.integrableOn
    have hh := MeasureTheory.integral_Ioi_of_hasDerivAt_of_tendsto' (a:=x) (fun s _ => td s) itt tLim
    convert hh using 1 <;> ring
   have pointBound (s : ℝ) (hs : 0<s) : t s≤q s := by
    have nn := sq_nonneg (k^2*s*v s+3*p s)
    have eq : s*(q s-t s)=(k^2*s*v s+3*p s)^2 := by
     dsimp only [q,t,G]
     field_simp [hs.ne']
     <;> ring
    have hpos : 0≤s*(q s-t s) := by rw [eq];exact nn
    exact sub_nonneg.1 ((mul_nonneg_iff_of_pos_left hs).1 hpos)
   have qNN : ∀ᵐ s : ℝ ∂m0,0≤q s := by
    filter_upwards [aePos] with s hs
    dsimp only [q]
    positivity
   have tailBound : (∫ s in Set.Ioi x,t s)≤∫ s in Set.Ioi x,q s := by
    apply MeasureTheory.integral_mono_ae it.integrableOn iqTail
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with s hs
    exact pointBound s (lt_of_le_of_lt hx hs)
   have tailToFull : (∫ s in Set.Ioi x,q s)≤∫ s in Set.Ioi (0:ℝ),q s :=
    MeasureTheory.setIntegral_mono_set iq qNN (Filter.Eventually.of_forall sub)
   have qIntegral : (∫ s in Set.Ioi (0:ℝ),q s)=k^4*(∫ s in Set.Ioi (0:ℝ),s*(v s)^2)+9*(∫ s in Set.Ioi (0:ℝ),s*(G s)^2) := by
    have hh : (∫ s : ℝ,k^4*(s*(v s)^2)+9*(s*(G s)^2) ∂m0)=(∫ s : ℝ,k^4*(s*(v s)^2) ∂m0)+(∫ s : ℝ,9*(s*(G s)^2) ∂m0) := by
     simpa only [Pi.add_apply] using MeasureTheory.integral_add (ivw.const_mul (k^4)) (gInt.const_mul 9)
    change (∫ s : ℝ,k^4*(s*(v s)^2)+9*(s*(G s)^2) ∂m0)=_
    rw [hh,MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul]
   have sq3 : 3*k^2*(v x)^2≤n2 L^2 := by
    rw [tFTC] at tailBound
    rw [qIntegral] at tailToFull
    linarith
   have root3 : (Real.sqrt (3:ℝ))^2=3 := Real.sq_sqrt (by norm_num)
   have h3 : 0<Real.sqrt (3:ℝ) := Real.sqrt_pos.2 (by norm_num)
   have bound3 : |k*v x|≤n2 L/Real.sqrt 3 := by
    apply (le_div_iff₀ h3).2
    apply (sq_le_sq₀ (mul_nonneg (abs_nonneg _) h3.le) ENNReal.toReal_nonneg).1
    rw [mul_pow,sq_abs,mul_pow,root3]
    nlinarith only [sq3]
   have sq2 : 2*k^2*(v x)^2≤n2 L^2 := by nlinarith only [sq3,sq_nonneg (k*v x)]
   have bound2 : |k*v x|≤n2 L/Real.sqrt 2 := by
    apply (le_div_iff₀ h2).2
    apply (sq_le_sq₀ (mul_nonneg (abs_nonneg _) h2.le) ENNReal.toReal_nonneg).1
    rw [mul_pow,sq_abs,mul_pow,root2]
    nlinarith only [sq2]
   exact ⟨sq3,bound3,bound2⟩
  exact ⟨⟨iL,iA,gInt,nL,nA,ng,energy,normEnergy,b8,nb8,b2,nb2⟩,expandA,trace⟩
end BRKWorkspace
