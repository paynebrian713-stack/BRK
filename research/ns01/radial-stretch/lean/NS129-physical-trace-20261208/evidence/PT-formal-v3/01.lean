import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have fullC : (let Vec : Type := (ℝ×ℝ)×ℝ
  ∀ u : Vec → Vec,
  (∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) →
  (∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
   (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,
     (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2)) →
  (∀ a b z : ℝ,deriv (fun t : ℝ => (u ((t,b),z)).1.1) a+
   deriv (fun t : ℝ => (u ((a,t),z)).1.2) b+deriv (fun t : ℝ => (u ((a,b),t)).2) z=0) →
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
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  ∃ v : SchwartzMap (ℝ×ℝ) ℝ,
  (∀ x : ℝ×ℝ,v x=U x) ∧ (∀ z : ℝ,R1 (0,z)=0) ∧
  (∀ r z : ℝ,deriv (fun z : ℝ => (u ((r,0),z)).2) z= -2*U (r,z)-r*R1 (r,z)) ∧
  (∀ r : ℝ,0<r → ∀ z : ℝ,HP (r,z)=OPz (r,z)) ∧
  (∀ z : ℝ,HP (0,z)=4*R2 (0,z)+Z2 (0,z)) ∧
  ContDiff ℝ (↑(⊤:ℕ∞)) HP ∧ Measurable HP ∧
  (HP=ᵐ[mu] OPz) ∧ MeasureTheory.MemLp HP 2 mu ∧ MeasureTheory.MemLp OPz 2 mu ∧
  MeasureTheory.Integrable (fun x : ℝ×ℝ => (HP x)^2) mu ∧
  MeasureTheory.Integrable (fun x : ℝ×ℝ => (OPz x)^2) mu ∧
  (∫ x : ℝ×ℝ,(HP x)^2 ∂mu)=(∫ x : ℝ×ℝ,(OPz x)^2 ∂mu) ∧
  MeasureTheory.eLpNorm HP 2 mu=MeasureTheory.eLpNorm OPz 2 mu
  ) := by
   as_aux_lemma =>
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
    dsimp only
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
    exact ⟨v,veq,axisR,cyl,off,axHP,smoothHP,measHP,aeHP,nHP,nO,iHP,iO,ints,norms⟩
  classical
  try dsimp only
  intro u hs rot div
  dsimp only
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
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  obtain ⟨v,veq,axisR,cyl,off,axHP,smoothHP,measHP,aeHP,nHP,nOP,iHP,iOP,ints,norms⟩ := fullC u hs rot div
  have vf : (v : ℝ×ℝ → ℝ)=U := funext veq
  let c : ℝ →L[ℝ] ℂ := Complex.ofRealCLM
  let vc : SchwartzMap (ℝ×ℝ) ℂ := SchwartzMap.postcompCLM c v
  have vceq (x : ℝ×ℝ) : vc x=(U x:ℂ) := congrArg Complex.ofReal (veq x)
  have vcf : (vc : ℝ×ℝ → ℂ)=(fun x : ℝ×ℝ => (U x:ℂ)) := funext vceq
  have castD (F : ℝ×ℝ → ℝ) (hf : Differentiable ℝ F) (x a : ℝ×ℝ) :
   fderiv ℝ (fun y : ℝ×ℝ => (F y:ℂ)) x a=(fderiv ℝ F x a:ℂ) := by
   change fderiv ℝ (c ∘ F) x a=c (fderiv ℝ F x a)
   rw [c.fderiv_comp_left (hf x)]
   rfl
  have du : Differentiable ℝ U := by rw [←vf];exact fun x => v.differentiableAt
  have cd (x a : ℝ×ℝ) : fderiv ℝ vc x a=(fderiv ℝ U x a:ℂ) := by rw [vcf];exact castD U du x a
  let CR1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ vc x (1,0)
  let CR2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ CR1 x (1,0)
  let CZ1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ vc x (0,1)
  let CZ2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ CZ1 x (0,1)
  let CQ : ℝ×ℝ → ℂ := fun x => if x.1=0 then CR2 x else CR1 x/(x.1:ℂ)
  let HC : ℝ×ℝ → ℂ := fun x => CR2 x+3*CQ x+CZ2 x
  let V : ℝ → ℝ → ℝ := fun r z => deriv (fun w : ℝ => U (r,w)) z
  let nz : (ℝ → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 MeasureTheory.volume).toReal
  let nO : ℝ := (MeasureTheory.eLpNorm OPz 2 mu).toReal
  let d : (ℝ×ℝ) → SchwartzMap (ℝ×ℝ) ℝ → SchwartzMap (ℝ×ℝ) ℝ := fun a F =>
   SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℝ a (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℝ F)
  have realD (a x : ℝ×ℝ) : d a v x=fderiv ℝ U x a := by change fderiv ℝ v x a=_;rw [vf]
  have dR : Differentiable ℝ R1 := by
   have ef : (d (1,0) v : ℝ×ℝ → ℝ)=R1 := funext (realD (1,0))
   rw [←ef];exact fun x => (d (1,0) v).differentiableAt
  have dZ : Differentiable ℝ Z1 := by
   have ef : (d (0,1) v : ℝ×ℝ → ℝ)=Z1 := funext (realD (0,1))
   rw [←ef];exact fun x => (d (0,1) v).differentiableAt
  have cr (x : ℝ×ℝ) : CR1 x=(R1 x:ℂ) := cd x (1,0)
  have cz (x : ℝ×ℝ) : CZ1 x=(Z1 x:ℂ) := cd x (0,1)
  have crr (x : ℝ×ℝ) : CR2 x=(R2 x:ℂ) := by
   change fderiv ℝ CR1 x (1,0)=_
   rw [show CR1=(fun y : ℝ×ℝ => (R1 y:ℂ)) from funext cr]
   exact castD R1 dR x (1,0)
  have czz (x : ℝ×ℝ) : CZ2 x=(Z2 x:ℂ) := by
   change fderiv ℝ CZ1 x (0,1)=_
   rw [show CZ1=(fun y : ℝ×ℝ => (Z1 y:ℂ)) from funext cz]
   exact castD Z1 dZ x (0,1)
  have ca (z : ℝ) : CR1 (0,z)=0 := by
   rw [cr]
   exact (congrArg Complex.ofReal (show R1 (0,z)=0 from axisR z)).trans Complex.ofReal_zero
  have hc (x : ℝ×ℝ) : HC x=(HP x:ℂ) := by
   dsimp only [HC,HP,CQ,Q]
   rw [crr,cr,czz]
   split_ifs <;> push_cast <;> ring
  have hcae : HC=ᵐ[mu] (fun x : ℝ×ℝ => (OPz x:ℂ)) := by
   filter_upwards [aeHP] with x hx
   rw [hc]
   exact congrArg Complex.ofReal (show HP x=OPz x from hx)
  have castLp {alpha : Type} [MeasurableSpace alpha] (nu : MeasureTheory.Measure alpha)
   (F : alpha → ℝ) (hf : MeasureTheory.MemLp F 2 nu) :
   MeasureTheory.MemLp (fun x : alpha => (F x:ℂ)) 2 nu ∧
   MeasureTheory.eLpNorm (fun x : alpha => (F x:ℂ)) 2 nu=MeasureTheory.eLpNorm F 2 nu := by
   have ac : MeasureTheory.AEStronglyMeasurable (fun x : alpha => (F x:ℂ)) nu :=
    c.continuous.comp_aestronglyMeasurable hf.aestronglyMeasurable
   have en : MeasureTheory.eLpNorm (fun x : alpha => (F x:ℂ)) 2 nu=MeasureTheory.eLpNorm F 2 nu :=
    MeasureTheory.eLpNorm_congr_norm_ae ac hf.aestronglyMeasurable
     (Filter.Eventually.of_forall (fun x => Complex.norm_real (F x)))
   refine ⟨?_,en⟩
   change MeasureTheory.eLpNorm (fun x : alpha => (F x:ℂ)) 2 nu<⊤
   rw [en];exact hf.eLpNorm_lt_top
  obtain ⟨mcp,ncp⟩ := castLp mu HP nHP
  have hcf : HC=(fun x : ℝ×ℝ => (HP x:ℂ)) := funext hc
  have mHC : MeasureTheory.MemLp HC 2 mu := by rw [hcf];exact mcp
  have hn : MeasureTheory.eLpNorm HC 2 mu=MeasureTheory.eLpNorm OPz 2 mu := by rw [hcf,ncp,norms]
  have rowZ (r z : ℝ) : V r z=Z1 (r,z) := by
   have hd : HasDerivAt (fun w : ℝ => v (r,w)) (fderiv ℝ v (r,z) (0,1)) z :=
    v.differentiableAt.hasFDerivAt.comp_hasDerivAt z ((hasDerivAt_const z r).prodMk (hasDerivAt_id z))
   change deriv (fun w : ℝ => U (r,w)) z=fderiv ℝ U (r,z) (0,1)
   rw [←vf];exact hd.deriv
  have sliceGrowth (r : ℝ) : (fun z : ℝ => (r,z)).HasTemperateGrowth := by
   have hh := (Function.HasTemperateGrowth.const (E:=ℝ) (r,(0:ℝ))).add (ContinuousLinearMap.inr ℝ ℝ ℝ).hasTemperateGrowth
   have he : ((fun _ : ℝ => (r,(0:ℝ)))+(ContinuousLinearMap.inr ℝ ℝ ℝ : ℝ → ℝ×ℝ))=(fun z : ℝ => (r,z)) := by funext z;simp
   rw [he] at hh;exact hh
  have sliceBound (r : ℝ) : ∃ (k : ℕ) (C : ℝ),∀ z : ℝ,‖z‖≤C*(1+‖(r,z)‖)^k := by
   refine ⟨1,1,?_⟩;intro z;simp only [one_mul,pow_one,Prod.norm_def]
   exact (le_max_right ‖r‖ ‖z‖).trans (by linarith)
  let rows : ℝ → SchwartzMap ℝ ℝ := fun r => SchwartzMap.compCLM ℝ (sliceGrowth r) (sliceBound r) (d (0,1) v)
  have rEq (r : ℝ) : (rows r : ℝ → ℝ)=V r := by
   funext z
   exact (realD (0,1) (r,z)).trans (rowZ r z).symm
  have memV (r : ℝ) : MeasureTheory.MemLp (V r) 2 MeasureTheory.volume := by
   rw [←rEq];exact (rows r).memLp 2 MeasureTheory.volume
  have cv (r z : ℝ) : CZ1 (r,z)=(V r z:ℂ) := (cz (r,z)).trans (congrArg Complex.ofReal (rowZ r z).symm)
  have rowN (r : ℝ) : MeasureTheory.eLpNorm (fun z : ℝ => CZ1 (r,z)) 2 MeasureTheory.volume=MeasureTheory.eLpNorm (V r) 2 MeasureTheory.volume := by
   rw [show (fun z : ℝ => CZ1 (r,z))=(fun z : ℝ => (V r z:ℂ)) from funext (cv r)]
   exact (castLp MeasureTheory.volume (V r) (memV r)).2
  refine ⟨vc,vceq,cd,ca,fun x => ⟨cr x,crr x,cz x,czz x⟩,hc,hcae,mHC,nOP,hn,?_,?_⟩
  · intro z
    change HC (0,z)=((4*R2 (0,z)+Z2 (0,z):ℝ):ℂ)
    rw [hc]
    exact congrArg Complex.ofReal (show HP (0,z)=4*R2 (0,z)+Z2 (0,z) from axHP z)
  · intro r;exact ⟨memV r,fun z => ⟨rowZ r z,cv r z⟩,rowN r⟩
end BRKWorkspace
