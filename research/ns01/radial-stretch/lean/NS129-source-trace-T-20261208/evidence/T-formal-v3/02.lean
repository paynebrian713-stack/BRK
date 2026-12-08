import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have fullS : (∀ U : SchwartzMap (ℝ×ℝ) ℂ,(∀ z : ℝ,fderiv ℝ U (0,z) (1,0)=0) →
  let R1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (1,0)
  let R2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ R1 x (1,0)
  let Z1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (0,1)
  let Z2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ Z1 x (0,1)
  let Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then R2 x else R1 x/(x.1:ℂ)
  let HP : ℝ×ℝ → ℂ := fun x => R2 x+3*Q x+Z2 x
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  ∃ H : ℝ → SchwartzMap ℝ ℂ,
  let HS : ℝ×ℝ → ℂ := fun x => SchwartzMap.fourierTransformCLM ℂ (H x.1) x.2
  let n2 : (ℝ×ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 mu).toReal
  (∀ r z : ℝ,H r z=HP (r,z)) ∧
  ContDiff ℝ (↑(⊤:ℕ∞)) HP ∧ Measurable HP ∧
  MeasureTheory.MemLp HP 2 mu ∧ MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HP x‖^2) mu ∧
  Continuous HS ∧ Measurable HS ∧ MeasureTheory.MemLp HS 2 mu ∧
  MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HS x‖^2) mu ∧
  (∫ x : ℝ×ℝ,‖HS x‖^2 ∂mu)=(∫ x : ℝ×ℝ,‖HP x‖^2 ∂mu) ∧ n2 HS=n2 HP ∧
  (∀ z : ℝ,HP (0,z)=4*R2 (0,z)+Z2 (0,z)) ∧
  (∀ r : ℝ,0<r → ∀ z : ℝ,HP (r,z)=R2 (r,z)+3*(R1 (r,z)/(r:ℂ))+Z2 (r,z)) ∧
  (∀ r z : ℝ,Z2 (r,z)=deriv (deriv (fun w : ℝ => U (r,w))) z)
  ) := by
   as_aux_lemma =>
    have fullW : (∀ g : ℝ×ℝ → ℂ,Continuous g →
    (∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖g x‖≤C) →
    let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
    let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    MeasureTheory.MemLp g 2 mu
    ) := by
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
    have fullQ : (∀ G : SchwartzMap (ℝ×ℝ) ℂ,(∀ z : ℝ,G (0,z)=0) →
    let P : ℝ×ℝ → ℂ := fun x => fderiv ℝ G x (1,0)
    let Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then P x else G x/(x.1:ℂ)
    ContDiff ℝ (↑(⊤:ℕ∞)) Q ∧
    (∀ r z : ℝ,Q (r,z)=∫ t in Set.Icc (0:ℝ) 1,P (t*r,z)) ∧
    (∀ z : ℝ,Q (0,z)=P (0,z)) ∧
    (∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖Q x‖≤C)
    ) := by
     classical
     intro G ha
     dsimp only
     let P : SchwartzMap (ℝ×ℝ) ℂ :=
      SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℂ (1,0) (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℂ G)
     let Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then P x else G x/(x.1:ℂ)
     let I : ℝ×ℝ → ℂ := fun x => ∫ t in Set.Icc (0:ℝ) 1,P (t*x.1,x.2)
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
        have hc : (r:ℂ)*I (r,z)=G (r,z) := by simpa [Algebra.smul_def] using hi
        have rn : (r:ℂ)≠0 := by exact_mod_cast hr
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
         rw [if_neg hr,norm_div,Complex.norm_real]
         exact div_le_self (norm_nonneg _) hn.le
        exact (mul_le_mul_of_nonneg_left hq (by positivity)).trans ((hb' x).trans (by linarith))
     refine ⟨?_,?_,?_,rapid⟩
     · change ContDiff ℝ (↑(⊤:ℕ∞)) Q
       rw [he];exact smoothI
     · exact qi
     · intro z;simp only [Q,ite_true]
    classical
    intro U ha
    dsimp only
    let D : SchwartzMap (ℝ×ℝ) ℂ → SchwartzMap (ℝ×ℝ) ℂ := fun G =>
     SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℂ (1,0) (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℂ G)
    let Z : SchwartzMap (ℝ×ℝ) ℂ → SchwartzMap (ℝ×ℝ) ℂ := fun G =>
     SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℂ (0,1) (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℂ G)
    let A : SchwartzMap (ℝ×ℝ) ℂ := D (D U)
    let B : SchwartzMap (ℝ×ℝ) ℂ := Z (Z U)
    let Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then A x else D U x/(x.1:ℂ)
    let HP : ℝ×ℝ → ℂ := fun x => A x+3*Q x+B x
    let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
    let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    have axisD : ∀ z : ℝ,D U (0,z)=0 := ha
    obtain ⟨smQ,qi,qaxis,qrapid⟩ := fullQ (D U) axisD
    have smQ' : ContDiff ℝ (↑(⊤:ℕ∞)) Q := smQ
    have sm3 : ContDiff ℝ (↑(⊤:ℕ∞)) (fun x : ℝ×ℝ => (3:ℂ)*Q x) := contDiff_const.mul smQ'
    have sm : ContDiff ℝ (↑(⊤:ℕ∞)) HP :=
     ((A.smooth ⊤).add sm3).add (B.smooth ⊤)
    have cg : Continuous HP := sm.continuous
    have rapid (k : ℕ) : ∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖HP x‖≤C := by
     obtain ⟨CA,pa,ba⟩ := A.decay k 0
     obtain ⟨CB,pb,bb⟩ := B.decay k 0
     obtain ⟨CQ,pq,bq⟩ := qrapid k
     change ∀ x : ℝ×ℝ,‖x‖^k*‖Q x‖≤CQ at bq
     have ba' (x : ℝ×ℝ) : ‖x‖^k*‖A x‖≤CA := by simpa only [norm_iteratedFDeriv_zero] using ba x
     have bb' (x : ℝ×ℝ) : ‖x‖^k*‖B x‖≤CB := by simpa only [norm_iteratedFDeriv_zero] using bb x
     refine ⟨CA+3*CQ+CB,by positivity,?_⟩
     intro x
     have hn : ‖HP x‖≤‖A x‖+3*‖Q x‖+‖B x‖ := by
      dsimp only [HP]
      calc
       _≤‖A x+3*Q x‖+‖B x‖ := norm_add_le _ _
       _≤‖A x‖+‖(3:ℂ)*Q x‖+‖B x‖ := by gcongr;exact norm_add_le _ _
       _=_ := by norm_num [norm_mul]
     calc
      _≤‖x‖^k*(‖A x‖+3*‖Q x‖+‖B x‖) := mul_le_mul_of_nonneg_left hn (by positivity)
      _=‖x‖^k*‖A x‖+3*(‖x‖^k*‖Q x‖)+‖x‖^k*‖B x‖ := by ring
      _≤_ := by linarith [ba' x,bb' x,bq x]
    have memP : MeasureTheory.MemLp HP 2 mu := fullW HP cg rapid
    have intP : MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HP x‖^2) mu :=
     (MeasureTheory.memLp_two_iff_integrable_sq_norm (μ:=mu) cg.measurable.aestronglyMeasurable).1 memP
    have sliceGrowth (r : ℝ) : (fun z : ℝ => (r,z)).HasTemperateGrowth := by
     have hh := (Function.HasTemperateGrowth.const (E:=ℝ) (r,(0:ℝ))).add (ContinuousLinearMap.inr ℝ ℝ ℝ).hasTemperateGrowth
     have he : ((fun _ : ℝ => (r,(0:ℝ)))+(ContinuousLinearMap.inr ℝ ℝ ℝ : ℝ → ℝ×ℝ))=(fun z : ℝ => (r,z)) := by funext z;simp
     rw [he] at hh;exact hh
    have sliceBound (r : ℝ) : ∃ (k : ℕ) (C : ℝ),∀ z : ℝ,‖z‖≤C*(1+‖(r,z)‖)^k := by
     refine ⟨1,1,?_⟩;intro z;simp only [one_mul,pow_one,Prod.norm_def]
     exact (le_max_right ‖r‖ ‖z‖).trans (by linarith)
    let sl : SchwartzMap (ℝ×ℝ) ℂ → ℝ → SchwartzMap ℝ ℂ := fun G r => SchwartzMap.compCLM ℝ (sliceGrowth r) (sliceBound r) G
    have hsl (G : SchwartzMap (ℝ×ℝ) ℂ) (r z : ℝ) : sl G r z=G (r,z) := rfl
    let H : ℝ → SchwartzMap ℝ ℂ := fun r => if r=0 then (4:ℂ) • sl A r+sl B r else sl A r+(3/(r:ℂ)) • sl (D U) r+sl B r
    have hrow (r z : ℝ) : H r z=HP (r,z) := by
     by_cases hr : r=0
     · subst r;simp only [H,HP,Q,ite_true,add_apply,smul_apply,smul_eq_mul,hsl];ring
     · simp only [H,HP,Q,hr,ite_false,add_apply,smul_apply,smul_eq_mul,hsl];ring
    let HS : ℝ×ℝ → ℂ := fun x => SchwartzMap.fourierTransformCLM ℂ (H x.1) x.2
    have hspec : HS=(fun x : ℝ×ℝ => ∫ z : ℝ,Real.fourierChar (-inner ℝ z x.2) • HP (x.1,z)) := by
     funext x
     simp only [HS,SchwartzMap.fourierTransformCLM_apply,SchwartzMap.fourier_coe,Real.fourier_eq]
     apply MeasureTheory.integral_congr_ae
     exact Filter.Eventually.of_forall (fun z => by
      change Real.fourierChar (-inner ℝ z x.2) • H x.1 z=Real.fourierChar (-inner ℝ z x.2) • HP (x.1,z)
      rw [hrow])
    let NZ : ℕ := (MeasureTheory.volume : MeasureTheory.Measure ℝ).integrablePower
    let w : ℝ → ℝ := fun z => (1+‖z‖)^(-(NZ:ℝ))
    have iw : MeasureTheory.Integrable w := MeasureTheory.Measure.integrable_pow_neg_integrablePower MeasureTheory.volume
    obtain ⟨C0,p0,b0⟩ := rapid 0
    obtain ⟨CN,pN,bN⟩ := rapid NZ
    let K : ℝ := 2^NZ*(C0+CN)
    have dom (r z : ℝ) : ‖HP (r,z)‖≤K*w z := by
     have h0 : ‖HP (r,z)‖≤C0 := by simpa only [pow_zero,one_mul] using b0 (r,z)
     have hn : ‖z‖^(0+NZ)*‖HP (r,z)‖≤CN := by
      simp only [zero_add]
      calc
       _≤‖(r,z)‖^NZ*‖HP (r,z)‖ := by gcongr;simp only [Prod.norm_def];exact le_max_right _ _
       _≤CN := bN (r,z)
     simpa only [K,w,pow_zero,one_mul] using pow_mul_le_of_le_of_pow_mul_le (k:=0) (l:=NZ) (norm_nonneg z) (norm_nonneg (HP (r,z))) h0 hn
    have cs : Continuous HS := by
     rw [hspec]
     apply MeasureTheory.continuous_of_dominated (bound:=fun z => K*w z)
     · intro x
       have hp : Continuous (fun z : ℝ => HP (x.1,z)) := cg.comp (continuous_const.prodMk continuous_id)
       have hc : Continuous (fun z : ℝ => Real.fourierChar (-inner ℝ z x.2)) := by fun_prop
       exact (hc.smul hp).aestronglyMeasurable
     · intro x
       exact Filter.Eventually.of_forall (fun z => by simpa only [Circle.norm_smul] using dom x.1 z)
     · exact iw.const_mul K
     · exact Filter.Eventually.of_forall (fun z => by
        have hp : Continuous (fun x : ℝ×ℝ => HP (x.1,z)) := cg.comp (continuous_fst.prodMk continuous_const)
        have hc : Continuous (fun x : ℝ×ℝ => Real.fourierChar (-inner ℝ z x.2)) := by fun_prop
        exact hc.smul hp)
    have rowEq (r : ℝ) : (∫ xi : ℝ,‖HS (r,xi)‖^2)=(∫ z : ℝ,‖HP (r,z)‖^2) := by
     calc
      _=(∫ z : ℝ,‖H r z‖^2) := SchwartzMap.integral_norm_sq_fourier (H r)
      _=_ := MeasureTheory.integral_congr_ae (Filter.Eventually.of_forall (fun z => congrArg (fun v : ℂ => ‖v‖^2) (hrow r z)))
    have intMarg : MeasureTheory.Integrable (fun r : ℝ => ∫ z : ℝ,‖HP (r,z)‖^2) radial :=
     MeasureTheory.Integrable.integral_prod_left (μ:=radial) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ)) (f:=fun x : ℝ×ℝ => ‖HP x‖^2) intP
    have rowInt (r : ℝ) : MeasureTheory.Integrable (fun xi : ℝ => ‖HS (r,xi)‖^2) := by
     change MeasureTheory.Integrable (fun xi : ℝ => ‖SchwartzMap.fourierTransformCLM ℂ (H r) xi‖^2)
     exact (MeasureTheory.memLp_two_iff_integrable_sq_norm
      (μ:=(MeasureTheory.volume : MeasureTheory.Measure ℝ))
      (SchwartzMap.fourierTransformCLM ℂ (H r)).continuous.aestronglyMeasurable).1
      ((SchwartzMap.fourierTransformCLM ℂ (H r)).memLp 2)
    have normRow (r : ℝ) : (∫ xi : ℝ,‖‖HS (r,xi)‖^2‖)=(∫ z : ℝ,‖HP (r,z)‖^2) := by
     calc
      _=(∫ xi : ℝ,‖HS (r,xi)‖^2) := MeasureTheory.integral_congr_ae
       (Filter.Eventually.of_forall (fun xi => Real.norm_of_nonneg (sq_nonneg ‖HS (r,xi)‖)))
      _=_ := rowEq r
    have margS : MeasureTheory.Integrable (fun r : ℝ => ∫ xi : ℝ,‖‖HS (r,xi)‖^2‖) radial :=
     intMarg.congr (Filter.Eventually.of_forall (fun r => (normRow r).symm))
    have intS : MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HS x‖^2) mu := by
     exact (MeasureTheory.integrable_prod_iff
      (μ:=radial) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ))
      (f:=fun x : ℝ×ℝ => ‖HS x‖^2) (cs.norm.pow 2).aestronglyMeasurable).2
      ⟨Filter.Eventually.of_forall rowInt,margS⟩
    have memS : MeasureTheory.MemLp HS 2 mu := (MeasureTheory.memLp_two_iff_integrable_sq_norm (μ:=mu) cs.measurable.aestronglyMeasurable).2 intS
    have intEq : (∫ x : ℝ×ℝ,‖HS x‖^2 ∂mu)=(∫ x : ℝ×ℝ,‖HP x‖^2 ∂mu) := by
     rw [MeasureTheory.integral_prod _ intS,MeasureTheory.integral_prod _ intP]
     apply MeasureTheory.integral_congr_ae
     exact Filter.Eventually.of_forall rowEq
    have normSq (g : ℝ×ℝ → ℂ) (hg : MeasureTheory.MemLp g 2 mu) :
     (MeasureTheory.eLpNorm g 2 mu).toReal^2=∫ x : ℝ×ℝ,‖g x‖^2 ∂mu := by
     rw [←MeasureTheory.Lp.norm_toLp g hg]
     calc
      ‖hg.toLp g‖^2=inner ℝ (hg.toLp g) (hg.toLp g) := (real_inner_self_eq_norm_sq _).symm
      _=_ := by
       rw [MeasureTheory.L2.inner_def]
       apply MeasureTheory.integral_congr_ae
       filter_upwards [hg.coeFn_toLp] with x hx
       simp only [hx,real_inner_self_eq_norm_sq]
    have normEq : (MeasureTheory.eLpNorm HS 2 mu).toReal=(MeasureTheory.eLpNorm HP 2 mu).toReal := by
     have e := (normSq HS memS).trans (intEq.trans (normSq HP memP).symm)
     have hp := ENNReal.toReal_nonneg (a:=MeasureTheory.eLpNorm HP 2 mu)
     have hs := ENNReal.toReal_nonneg (a:=MeasureTheory.eLpNorm HS 2 mu)
     exact (sq_eq_sq₀ hs hp).mp e
    have dz (G : SchwartzMap (ℝ×ℝ) ℂ) (r z : ℝ) : HasDerivAt (fun w : ℝ => G (r,w)) (Z G (r,z)) z := by
     have hp : HasDerivAt (fun w : ℝ => (r,w)) (0,1) z := (hasDerivAt_const z r).prodMk (hasDerivAt_id z)
     exact G.differentiableAt.hasFDerivAt.comp_hasDerivAt z hp
    have zz (r z : ℝ) : B (r,z)=deriv (deriv (fun w : ℝ => U (r,w))) z := by
     have he : deriv (fun w : ℝ => U (r,w))=(fun w : ℝ => Z U (r,w)) := funext (fun w => (dz U r w).deriv)
     rw [he]
     exact (dz (Z U) r z).deriv.symm
    refine ⟨H,hrow,sm,cg.measurable,memP,intP,cs,cs.measurable,memS,intS,intEq,normEq,?_,?_,zz⟩
    · intro z
      change HP (0,z)=4*A (0,z)+B (0,z)
      simp only [HP,Q,ite_true];ring
    · intro r hr z
      change HP (r,z)=A (r,z)+3*(D U (r,z)/(r:ℂ))+B (r,z)
      simp only [HP,Q,if_neg (ne_of_gt hr)]
  have fullO : (∀ U : SchwartzMap (ℝ×ℝ) ℂ,
  let R1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (1,0)
  let R2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ R1 x (1,0)
  ∃ (rows q H : ℝ → SchwartzMap ℝ ℂ),
  (∀ r z : ℝ,rows r z=U (r,z)) ∧
  (∀ r xi : ℝ,q xi r=SchwartzMap.fourierTransformCLM ℂ (rows r) xi) ∧
  (∀ r z : ℝ,H r z=R2 (r,z)+(3/(r:ℂ))*R1 (r,z)+deriv (deriv (rows r)) z) ∧
  (∀ r : ℝ,0<r → ∀ xi : ℝ,
   SchwartzMap.fourierTransformCLM ℂ (H r) xi=
   deriv (deriv (q xi)) r+3*(deriv (q xi) r/(r:ℂ))-(((2*Real.pi*xi)^2:ℝ):ℂ)*q xi r) ∧
  ((∀ z : ℝ,R1 (0,z)=0) → ∀ xi : ℝ,deriv (q xi) 0=0)
  ) := by
   as_aux_lemma =>
    have fullJ : (∀ U : SchwartzMap (ℝ×ℝ) ℂ,
    let R1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (1,0)
    let R2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ R1 x (1,0)
    ∃ (rows q : ℝ → SchwartzMap ℝ ℂ),
    (∀ r z : ℝ,rows r z=U (r,z)) ∧
    (∀ r xi : ℝ,q xi r=SchwartzMap.fourierTransformCLM ℂ (rows r) xi) ∧
    (∀ xi r : ℝ,deriv (q xi) r=∫ z : ℝ,Real.fourierChar (-inner ℝ z xi) • R1 (r,z)) ∧
    (∀ xi r : ℝ,deriv (deriv (q xi)) r=∫ z : ℝ,Real.fourierChar (-inner ℝ z xi) • R2 (r,z)) ∧
    ((∀ z : ℝ,R1 (0,z)=0) → ∀ xi : ℝ,deriv (q xi) 0=0)
    ) := by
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
    intro U
    dsimp only
    obtain ⟨rows,q,hrows,hq,hqr,hqrr,haxis⟩ := fullJ U
    let D : SchwartzMap (ℝ×ℝ) ℂ → SchwartzMap (ℝ×ℝ) ℂ := fun G =>
     SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℂ (1,0) (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℂ G)
    have sliceGrowth (r : ℝ) : (fun z : ℝ => (r,z)).HasTemperateGrowth := by
     have h := (Function.HasTemperateGrowth.const (E:=ℝ) (r,(0:ℝ))).add
      (ContinuousLinearMap.inr ℝ ℝ ℝ).hasTemperateGrowth
     have he : ((fun _ : ℝ => (r,(0:ℝ)))+(ContinuousLinearMap.inr ℝ ℝ ℝ : ℝ → ℝ×ℝ))=(fun z : ℝ => (r,z)) := by
      funext z;simp
     rw [he] at h
     exact h
    have sliceBound (r : ℝ) : ∃ (k : ℕ) (C : ℝ),∀ z : ℝ,‖z‖≤C*(1+‖(r,z)‖)^k := by
     refine ⟨1,1,?_⟩
     intro z
     simp only [one_mul,pow_one,Prod.norm_def]
     exact (le_max_right ‖r‖ ‖z‖).trans (by linarith)
    let sl : SchwartzMap (ℝ×ℝ) ℂ → ℝ → SchwartzMap ℝ ℂ := fun G r => SchwartzMap.compCLM ℝ (sliceGrowth r) (sliceBound r) G
    let p : ℝ → SchwartzMap ℝ ℂ := fun r => SchwartzMap.derivCLM ℝ ℂ (rows r)
    let pp : ℝ → SchwartzMap ℝ ℂ := fun r => SchwartzMap.derivCLM ℝ ℂ (p r)
    let H : ℝ → SchwartzMap ℝ ℂ := fun r => sl (D (D U)) r+(3/(r:ℂ)) • sl (D U) r+pp r
    let FT : SchwartzMap ℝ ℂ → SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ
    have ft1 (r xi : ℝ) : FT (sl (D U) r) xi=deriv (q xi) r := by
     rw [hqr]
     simp only [FT,SchwartzMap.fourierTransformCLM_apply,SchwartzMap.fourier_coe,Real.fourier_eq]
     rfl
    have ft2 (r xi : ℝ) : FT (sl (D (D U)) r) xi=deriv (deriv (q xi)) r := by
     rw [hqrr]
     simp only [FT,SchwartzMap.fourierTransformCLM_apply,SchwartzMap.fourier_coe,Real.fourier_eq]
     rfl
    have first (f : SchwartzMap ℝ ℂ) (xi : ℝ) :
     FT (SchwartzMap.derivCLM ℝ ℂ f) xi=(2*(Real.pi:ℂ)*Complex.I*(xi:ℂ))*FT f xi := by
     have pFun : ((SchwartzMap.derivCLM ℝ ℂ f) : ℝ → ℂ)=deriv f := rfl
     have h := congrFun (Real.fourier_deriv f.integrable f.differentiable (SchwartzMap.derivCLM ℝ ℂ f).integrable) xi
     rw [←pFun] at h
     simpa only [FT,SchwartzMap.fourierTransformCLM_apply,SchwartzMap.fourier_coe,smul_eq_mul] using h
    have second (r xi : ℝ) : FT (pp r) xi=-(((2*Real.pi*xi)^2:ℝ):ℂ)*q xi r := by
     rw [first,first,←hq]
     push_cast
     calc
      _=Complex.I^2*(2*(Real.pi:ℂ)*(xi:ℂ))^2*q xi r := by ring
      _=_ := by rw [Complex.I_sq];ring
    refine ⟨rows,q,H,hrows,hq,?_,?_,haxis⟩
    · intro r z;rfl
    · intro r hr xi
      change FT (H r) xi=_
      have hh : FT (H r)=FT (sl (D (D U)) r)+(3/(r:ℂ)) • FT (sl (D U) r)+FT (pp r) := by
       simp only [H,FT,map_add,map_smul]
      rw [hh]
      simp only [add_apply,smul_apply,smul_eq_mul,ft1,ft2,second]
      ring
  have fullR : (∀ v : SchwartzMap ℝ ℂ,deriv v 0=0 → ∀ k : ℝ,
  let L : ℝ → ℂ := fun r => deriv (deriv v) r+3*(deriv v r/(r:ℂ))-((k^2:ℝ):ℂ)*v r
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  MeasureTheory.MemLp L 2 radial →
  ∀ x : ℝ,0≤x → 3*k^2*‖v x‖^2≤(MeasureTheory.eLpNorm L 2 radial).toReal^2
  ) := by
   as_aux_lemma =>
    have REAL : (∀ v : SchwartzMap ℝ ℝ,deriv v 0=0 → ∀ k : ℝ,
    let L : ℝ → ℝ := fun r => deriv (deriv v) r+3*(deriv v r/r)-k^2*v r
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    MeasureTheory.MemLp L 2 radial →
    ∀ x : ℝ,0≤x → 3*k^2*(v x)^2≤(MeasureTheory.eLpNorm L 2 radial).toReal^2
    ) := by
     intro v axis k
     dsimp only
     intro nLin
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
     have nL : MeasureTheory.MemLp L 2 radial := nLin
     have eqG : G=(fun r : ℝ => (1/3:ℝ)*(L r-a r+k^2*v r)) := by
      funext r;dsimp only [L];ring
     have ng : MeasureTheory.MemLp G 2 radial := by
      rw [eqG]
      exact ((nL.sub na).add (nv.const_mul (k^2))).const_mul (1/3)
     have nA : MeasureTheory.MemLp A 2 radial := (na.add ng).sub (nv.const_mul (k^2))
     have gInt := toWeight G ng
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
     have trace : ∀ x : ℝ,0≤x → 3*k^2*(v x)^2≤n2 L^2 := by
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
      exact sq3
     exact trace
    intro v axis k
    dsimp only
    intro nLin
    let p : ℝ → ℂ := deriv v
    let a : ℝ → ℂ := deriv p
    let G : ℝ → ℂ := fun r => p r/(r:ℂ)
    let A : ℝ → ℂ := fun r => a r+G r-(k^2:ℂ)*v r
    let L : ℝ → ℂ := fun r => a r+3*G r-((k^2:ℝ):ℂ)*v r
    let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
    let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
    let n2 : (ℝ → ℂ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 radial).toReal
    let nR : (ℝ → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 radial).toReal
    let vp : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ v
    let va : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ vp
    let vr : SchwartzMap ℝ ℝ := SchwartzMap.postcompCLM Complex.reCLM v
    let vi : SchwartzMap ℝ ℝ := SchwartzMap.postcompCLM Complex.imCLM v
    let pr : ℝ → ℝ := deriv vr
    let pi : ℝ → ℝ := deriv vi
    let ar : ℝ → ℝ := deriv pr
    let ai : ℝ → ℝ := deriv pi
    let GR : ℝ → ℝ := fun r => pr r/r
    let GI : ℝ → ℝ := fun r => pi r/r
    let LR : ℝ → ℝ := fun r => ar r+3*GR r-k^2*vr r
    let LI : ℝ → ℝ := fun r => ai r+3*GI r-k^2*vi r
    have dRe (w : SchwartzMap ℝ ℂ) (r : ℝ) : deriv (fun x : ℝ => (w x).re) r=(deriv w r).re :=
     (Complex.reCLM.hasFDerivAt.comp_hasDerivAt r (w.hasDerivAt r)).deriv
    have dIm (w : SchwartzMap ℝ ℂ) (r : ℝ) : deriv (fun x : ℝ => (w x).im) r=(deriv w r).im :=
     (Complex.imCLM.hasFDerivAt.comp_hasDerivAt r (w.hasDerivAt r)).deriv
    have prE (r : ℝ) : pr r=(p r).re := dRe v r
    have piE (r : ℝ) : pi r=(p r).im := dIm v r
    have arE (r : ℝ) : ar r=(a r).re := by
     change deriv pr r=(a r).re
     rw [show pr=(fun x : ℝ => (vp x).re) from funext prE]
     exact dRe vp r
    have aiE (r : ℝ) : ai r=(a r).im := by
     change deriv pi r=(a r).im
     rw [show pi=(fun x : ℝ => (vp x).im) from funext piE]
     exact dIm vp r
    have grE (r : ℝ) : GR r=(G r).re := by simp only [GR,G,Complex.div_ofReal_re,prE]
    have giE (r : ℝ) : GI r=(G r).im := by simp only [GI,G,Complex.div_ofReal_im,piE]
    have ar0 : deriv vr 0=0 := by
     change pr 0=0
     rw [prE]
     change (deriv v 0).re=0
     rw [axis]
     rfl
    have ai0 : deriv vi 0=0 := by
     change pi 0=0
     rw [piE]
     change (deriv v 0).im=0
     rw [axis]
     rfl
    have lRE (r : ℝ) : LR r=(L r).re := by simp [LR,L,arE,grE,vr,←Complex.ofReal_pow,Complex.mul_re]
    have lIE (r : ℝ) : LI r=(L r).im := by simp [LI,L,aiE,giE,vi,←Complex.ofReal_pow,Complex.mul_im]
    have cp : Continuous p := vp.continuous
    have ca : Continuous a := va.continuous
    have mg : Measurable G := cp.measurable.div Complex.continuous_ofReal.measurable
    have ml : Measurable L := (ca.measurable.add (mg.const_mul _)).sub (v.continuous.measurable.const_mul _)
    have mL : MeasureTheory.MemLp L 2 radial := nLin
    have mlr : Measurable LR := by
     rw [show LR=(fun r : ℝ => (L r).re) from funext lRE]
     exact Complex.continuous_re.measurable.comp ml
    have mli : Measurable LI := by
     rw [show LI=(fun r : ℝ => (L r).im) from funext lIE]
     exact Complex.continuous_im.measurable.comp ml
    have mrL : MeasureTheory.MemLp LR 2 radial := mL.of_le mlr.aestronglyMeasurable
     (Filter.Eventually.of_forall (fun r => by
      rw [Real.norm_eq_abs,lRE];exact Complex.abs_re_le_norm (L r)))
    have miL : MeasureTheory.MemLp LI 2 radial := mL.of_le mli.aestronglyMeasurable
     (Filter.Eventually.of_forall (fun r => by
      rw [Real.norm_eq_abs,lIE];exact Complex.abs_im_le_norm (L r)))
    have trr := REAL vr ar0 k mrL
    have tri := REAL vi ai0 k miL
    have normC (f : ℝ → ℂ) (hf : MeasureTheory.MemLp f 2 radial) : n2 f^2=∫ r : ℝ,‖f r‖^2 ∂radial := by
     rw [show n2 f=(MeasureTheory.eLpNorm f 2 radial).toReal by rfl,←MeasureTheory.Lp.norm_toLp f hf]
     calc
      ‖hf.toLp f‖^2=inner ℝ (hf.toLp f) (hf.toLp f) := (real_inner_self_eq_norm_sq _).symm
      _=_ := by
       rw [MeasureTheory.L2.inner_def]
       apply MeasureTheory.integral_congr_ae
       filter_upwards [hf.coeFn_toLp] with r hr
       simp only [hr,real_inner_self_eq_norm_sq]
    have normR (f : ℝ → ℝ) (hf : MeasureTheory.MemLp f 2 radial) : nR f^2=∫ r : ℝ,(f r)^2 ∂radial := by
     rw [show nR f=(MeasureTheory.eLpNorm f 2 radial).toReal by rfl,←MeasureTheory.Lp.norm_toLp f hf]
     calc
      ‖hf.toLp f‖^2=inner ℝ (hf.toLp f) (hf.toLp f) := (real_inner_self_eq_norm_sq _).symm
      _=_ := by
       rw [MeasureTheory.L2.inner_def]
       apply MeasureTheory.integral_congr_ae
       filter_upwards [hf.coeFn_toLp] with r hr
       simp [hr,real_inner_self_eq_norm_sq,Real.norm_eq_abs]
    have pointL (r : ℝ) : ‖L r‖^2=(LR r)^2+(LI r)^2 := by
     rw [lRE,lIE,Complex.sq_norm]
     simp [Complex.normSq_apply,pow_two]
    have nL : n2 L^2=nR LR^2+nR LI^2 := by
     rw [normC L mL,normR LR mrL,normR LI miL]
     calc
      _=(∫ r : ℝ,(LR r)^2+(LI r)^2 ∂radial) :=
       MeasureTheory.integral_congr_ae (Filter.Eventually.of_forall pointL)
      _=_ := MeasureTheory.integral_add mrL.integrable_sq miL.integrable_sq
    have trace : ∀ x : ℝ,0≤x → 3*k^2*‖v x‖^2≤n2 L^2 := by
     intro x hx
     have r3 := trr x hx
     have i3 := tri x hx
     have pointNorm : ‖v x‖^2=(vr x)^2+(vi x)^2 := by
      rw [Complex.sq_norm]
      simp [vr,vi,SchwartzMap.postcompCLM_apply,Complex.normSq_apply,pow_two]
     have sq3 : 3*k^2*‖v x‖^2≤n2 L^2 := by
      rw [nL,pointNorm]
      change 3*k^2*(vr x)^2≤nR LR^2 at r3
      change 3*k^2*(vi x)^2≤nR LI^2 at i3
      nlinarith only [r3,i3]
     exact sq3
    exact trace
  have fullF : (∀ f : SchwartzMap ℝ ℂ,
  let p : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ f
  let fh : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ f
  let ph : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ p
  let M : ℝ → ℂ := fun xi => ((2*Real.pi*xi:ℝ):ℂ)*fh xi
  (∀ xi : ℝ,ph xi=Complex.I*M xi) ∧
  MeasureTheory.Integrable (fun xi : ℝ => ‖ph xi‖^2) ∧
  (∫ xi : ℝ,‖ph xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2)
  ) := by
   as_aux_lemma =>
    intro f
    let p : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ f
    let fh : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ f
    let ph : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ p
    let M : ℝ → ℂ := fun xi => ((2*Real.pi*xi:ℝ):ℂ)*fh xi
    let n2 : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal
    have fd (xi : ℝ) : ph xi=(2*(Real.pi:ℂ)*Complex.I*(xi:ℂ))*fh xi := by
     have pFun : (p : ℝ → ℂ)=deriv f := rfl
     have hh := congrFun (Real.fourier_deriv f.integrable f.differentiable p.integrable) xi
     rw [←pFun] at hh
     simpa only [ph,fh,SchwartzMap.fourierTransformCLM_apply,SchwartzMap.fourier_coe,smul_eq_mul] using hh
    have point (xi : ℝ) : ph xi=Complex.I*M xi := by
     rw [fd]
     dsimp only [M]
     push_cast
     ring
    have iph : MeasureTheory.Integrable (fun xi : ℝ => ‖ph xi‖^2) :=
     (MeasureTheory.memLp_two_iff_integrable_sq_norm ph.continuous.aestronglyMeasurable).1 (ph.memLp 2)
    have normPoint (xi : ℝ) : ‖ph xi‖^2=‖M xi‖^2 := by rw [point];simp [norm_mul]
    have ep : (∫ xi : ℝ,‖ph xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) :=
     SchwartzMap.integral_norm_sq_fourier p
    exact ⟨point,iph,ep⟩
  classical
  intro U ha
  dsimp only
  let R1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (1,0)
  let R2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ R1 x (1,0)
  let Z1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (0,1)
  let Z2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ Z1 x (0,1)
  let Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then R2 x else R1 x/(x.1:ℂ)
  let HP : ℝ×ℝ → ℂ := fun x => R2 x+3*Q x+Z2 x
  let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
  let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  obtain ⟨H,hrow,sm,measP,memP,intP,cs,measS,memS,intS,intEq,normEq,haxis,hpos,zz⟩ := fullS U ha
  obtain ⟨rows,q,H0,rowsEq,qEq,h0row,h0op,qAxisCond⟩ := fullO U
  have qAxis : ∀ xi : ℝ,deriv (q xi) 0=0 := qAxisCond ha
  let HS : ℝ×ℝ → ℂ := fun x => SchwartzMap.fourierTransformCLM ℂ (H x.1) x.2
  let L : ℝ → ℝ → ℂ := fun xi r => deriv (deriv (q xi)) r+3*(deriv (q xi) r/(r:ℂ))-(((2*Real.pi*xi)^2:ℝ):ℂ)*q xi r
  let omega : ℝ → ℝ := fun xi => 2*Real.pi*xi
  let V : ℝ → ℝ → ℂ := fun r z => deriv (rows r) z
  let n2 : (ℝ×ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 mu).toReal
  let nz : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal
  have vEq (r z : ℝ) : V r z=Z1 (r,z) := by
   have rf : (rows r : ℝ → ℂ)=(fun w : ℝ => U (r,w)) := funext (rowsEq r)
   have hp : HasDerivAt (fun w : ℝ => (r,w)) (0,1) z :=
    (hasDerivAt_const z r).prodMk (hasDerivAt_id z)
   have hd := U.differentiableAt.hasFDerivAt.comp_hasDerivAt z hp
   exact (congrArg (fun f : ℝ → ℂ => deriv f z) rf).trans hd.deriv
  have axial (r z : ℝ) : deriv (deriv (rows r)) z=Z2 (r,z) := by
   have rf : (rows r : ℝ → ℂ)=(fun w : ℝ => U (r,w)) := funext (rowsEq r)
   exact (congrArg (fun f : ℝ → ℂ => deriv (deriv f) z) rf).trans (zz r z).symm
  have rowSame (r : ℝ) (hr : 0<r) : H r=H0 r := by
   apply DFunLike.ext
   intro z
   calc
    _=HP (r,z) := hrow r z
    _=R2 (r,z)+3*(R1 (r,z)/(r:ℂ))+Z2 (r,z) := hpos r hr z
    _=H0 r z := by rw [h0row,axial];ring
  have opEq (r : ℝ) (hr : 0<r) (xi : ℝ) : HS (r,xi)=L xi r := by
   change SchwartzMap.fourierTransformCLM ℂ (H r) xi=L xi r
   rw [rowSame r hr]
   exact h0op r hr xi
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
  have trace : ∀ r : ℝ,0≤r → MeasureTheory.MemLp (V r) 2 MeasureTheory.volume ∧
   3*nz (V r)^2≤n2 HP^2 ∧ nz (V r)≤n2 HP/Real.sqrt 3 ∧ nz (V r)≤n2 HP/Real.sqrt 2 := by
   intro r hr
   let pR : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ (rows r)
   let phR : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ pR
   obtain ⟨point,iph,ep⟩ := fullF (rows r)
   have memV : MeasureTheory.MemLp (V r) 2 MeasureTheory.volume := pR.memLp 2 MeasureTheory.volume
   have specRows : ∀ᵐ xi : ℝ,MeasureTheory.Integrable (fun s : ℝ => ‖HS (s,xi)‖^2) radial :=
    MeasureTheory.Integrable.prod_left_ae
     (μ:=radial) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ))
     (f:=fun x : ℝ×ℝ => ‖HS x‖^2) intS
   have per : ∀ᵐ xi : ℝ,3*‖phR xi‖^2≤∫ s : ℝ,‖HS (s,xi)‖^2 ∂radial := by
    filter_upwards [specRows] with xi hxi
    have same : L xi=ᵐ[radial] (fun s : ℝ => HS (s,xi)) := by
     filter_upwards [pos] with s hsp
     exact (opEq s hsp xi).symm
    have ch : Continuous (fun s : ℝ => HS (s,xi)) := cs.comp (continuous_id.prodMk continuous_const)
    have mh : MeasureTheory.MemLp (fun s : ℝ => HS (s,xi)) 2 radial :=
     (MeasureTheory.memLp_two_iff_integrable_sq_norm ch.measurable.aestronglyMeasurable).2 hxi
    have mLc : MeasureTheory.MemLp (L xi) 2 radial := (MeasureTheory.memLp_congr_ae same).2 mh
    have hs : 3*(omega xi)^2*‖q xi r‖^2≤(MeasureTheory.eLpNorm (L xi) 2 radial).toReal^2 :=
     fullR (q xi) (qAxis xi) (omega xi) mLc r hr
    have normEL : (MeasureTheory.eLpNorm (L xi) 2 radial).toReal^2=∫ s : ℝ,‖HS (s,xi)‖^2 ∂radial :=
     (normSq radial (L xi) mLc).trans (MeasureTheory.integral_congr_ae
      (same.fun_comp (fun v : ℂ => ‖v‖^2)))
    have pn : ‖phR xi‖^2=(omega xi)^2*‖q xi r‖^2 := by
     rw [show phR xi=Complex.I*(((omega xi:ℝ):ℂ)*SchwartzMap.fourierTransformCLM ℂ (rows r) xi) from point xi]
     rw [←qEq r xi]
     simp [norm_mul,mul_pow,Complex.norm_real,Real.norm_eq_abs,sq_abs]
    calc
     _=3*((omega xi)^2*‖q xi r‖^2) := congrArg (fun v : ℝ => 3*v) pn
     _=3*(omega xi)^2*‖q xi r‖^2 := by ring
     _≤_ := hs.trans_eq normEL
   have iX : MeasureTheory.Integrable (fun xi : ℝ => ∫ s : ℝ,‖HS (s,xi)‖^2 ∂radial) :=
    MeasureTheory.Integrable.integral_prod_right
     (μ:=radial) (ν:=(MeasureTheory.volume : MeasureTheory.Measure ℝ))
     (f:=fun x : ℝ×ℝ => ‖HS x‖^2) intS
   have tot : (∫ xi : ℝ,(∫ s : ℝ,‖HS (s,xi)‖^2 ∂radial))=n2 HP^2 :=
    (MeasureTheory.integral_prod_symm (fun x : ℝ×ℝ => ‖HS x‖^2) intS).symm.trans
     (intEq.trans (normSq mu HP memP).symm)
   have combined : 3*(∫ xi : ℝ,‖phR xi‖^2)≤n2 HP^2 := by
    have hh := MeasureTheory.integral_mono_ae (iph.const_mul 3) iX per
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
  have actualTrace : ∀ r : ℝ,0≤r →
   MeasureTheory.MemLp (fun z : ℝ => Z1 (r,z)) 2 MeasureTheory.volume ∧
   3*nz (fun z : ℝ => Z1 (r,z))^2≤n2 HP^2 ∧
   nz (fun z : ℝ => Z1 (r,z))≤n2 HP/Real.sqrt 3 ∧ nz (fun z : ℝ => Z1 (r,z))≤n2 HP/Real.sqrt 2 := by
   intro r hr
   have ev : V r=(fun z : ℝ => Z1 (r,z)) := funext (vEq r)
   rw [←ev]
   exact trace r hr
  exact ⟨rows,q,H,hrow,sm,measP,memP,intP,cs,measS,memS,intS,intEq,normEq,haxis,hpos,zz,rowsEq,qEq,qAxis,opEq,vEq,actualTrace⟩
end BRKWorkspace
