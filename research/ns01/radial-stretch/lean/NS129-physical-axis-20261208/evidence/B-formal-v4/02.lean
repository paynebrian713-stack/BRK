import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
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
  intro u hs rot
  dsimp only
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
  
  
end BRKWorkspace
