import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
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
end BRKWorkspace
