import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro BG AX
  let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
  let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ theta in (0:ℝ)..Real.pi,(Real.sin theta)^2*q (r*Real.cos theta) z)
  let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
  let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z => iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z
  have Hp0 (h:ℝ×ℝ→ℝ) (ch:ContDiff ℝ N h) (n:ℕ) (x:(ℝ×ℝ)×ℝ):
    ‖iteratedFDeriv ℝ n (fun x:(ℝ×ℝ)×ℝ=> h x.1) x‖≤‖iteratedFDeriv ℝ n h x.1‖:=by
   as_aux_lemma=> 
    let T:((ℝ×ℝ)×ℝ)→L[ℝ] (ℝ×ℝ):=ContinuousLinearMap.fst ℝ (ℝ×ℝ) ℝ
    have nt:‖T‖≤1:=by
     apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
     intro x
     change ‖x.1‖≤1*‖x‖
     simpa only[one_mul] using norm_fst_le x
    change ‖iteratedFDeriv ℝ n (h ∘ T) x‖≤_
    rw[T.iteratedFDeriv_comp_right ch x (by simp[N])]
    apply (ContinuousMultilinearMap.norm_compContinuousLinearMap_le _ _).trans
    apply mul_le_of_le_one_right (norm_nonneg _)
    exact Finset.prod_le_one₀ (fun _ _=> norm_nonneg _) (fun _ _=> nt)
  have Cp0 (χ:ℝ×ℝ→ℝ) (cχ:ContDiff ℝ N χ)
    (L:ℝ) (hL:0≤L) (hzero:∀ a:ℝ×ℝ,L < ‖a‖→χ a=0)
    (f:(ℝ×ℝ)×ℝ→ℝ) (cf:ContDiff ℝ N f)
    (hf:∀ n k:ℕ,∃ C:ℝ,0 < C∧∀ x:(ℝ×ℝ)×ℝ,‖x.1‖≤L→
     (1+|x.2|)^k*‖iteratedFDeriv ℝ n f x‖≤C):
    ∃ g:SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,∀ x:(ℝ×ℝ)×ℝ,g x=χ x.1*f x:=by
   as_aux_lemma=> 
    let H:(ℝ×ℝ)×ℝ→ℝ:=fun x=> χ x.1*f x
    have cχp:ContDiff ℝ N (fun x:(ℝ×ℝ)×ℝ=> χ x.1):=cχ.comp contDiff_fst
    have cH:ContDiff ℝ N H:=cχp.mul cf
    have hc:HasCompactSupport χ:=HasCompactSupport.intro (isCompact_closedBall (0:ℝ×ℝ) L)
     (fun a ha=> hzero a (by simpa only[Metric.mem_closedBall,dist_zero_right,not_le] using ha))
    have supp:tsupport H ⊆{x:(ℝ×ℝ)×ℝ | ‖x.1‖≤L}:=by
     apply closure_minimal _ (isClosed_le continuous_fst.norm continuous_const)
     intro x hx
     by_contra h
     have hz:=hzero x.1 (lt_of_not_ge h)
     exact hx (by simp only[H,hz,zero_mul])
    refine ⟨⟨H,cH,?_⟩,?_⟩
    · intro k n
      obtain ⟨M,hM,bM⟩:=hc.exists_bound_iteratedFDeriv cχ n
      choose C hC bC using (fun m:ℕ=> hf m k)
      let K:ℝ:=∑ i ∈ Finset.range (n+1),(n.choose i:ℝ)*M*C (n-i)
      have hK:0≤K:=Finset.sum_nonneg (fun i _=> by
       have hc:=(hC (n-i)).le
       positivity)
      refine ⟨(1+L)^k*K,?_⟩
      intro x
      by_cases hx:‖x.1‖≤L
      · have hn:(n:WithTop ℕ∞)≤N:=by simp[N]
        have bp (i:ℕ) (hi:i ∈ Finset.range (n+1)):
          ‖iteratedFDeriv ℝ i (fun x:(ℝ×ℝ)×ℝ=> χ x.1) x‖≤M:=
         (Hp0 χ cχ i x).trans (bM i (by simpa using Finset.mem_range.mp hi) x.1)
        have hb:(1+|x.2|)^k*‖iteratedFDeriv ℝ n H x‖≤K:=by
         calc
          _≤(1+|x.2|)^k*(∑ i ∈ Finset.range (n+1),(n.choose i:ℝ)*
            ‖iteratedFDeriv ℝ i (fun x:(ℝ×ℝ)×ℝ=> χ x.1) x‖*
            ‖iteratedFDeriv ℝ (n-i) f x‖):=mul_le_mul_of_nonneg_left
             (norm_iteratedFDeriv_mul_le cχp cf x hn) (by positivity)
          _=∑ i ∈ Finset.range (n+1),(n.choose i:ℝ)*
            ‖iteratedFDeriv ℝ i (fun x:(ℝ×ℝ)×ℝ=> χ x.1) x‖*
            ((1+|x.2|)^k*‖iteratedFDeriv ℝ (n-i) f x‖):=by
           rw[Finset.mul_sum]
           apply Finset.sum_congr rfl
           intro i _
           ring
          _≤K:=Finset.sum_le_sum (fun i hi=> 
           mul_le_mul (mul_le_mul_of_nonneg_left (bp i hi) (Nat.cast_nonneg _))
            (bC (n-i) x hx) (by positivity) (by positivity))
        have hnrm:‖x‖≤(1+L)*(1+|x.2|):=by
         rw[Prod.norm_def,Real.norm_eq_abs]
         apply max_le
         · nlinarith only[hx,hL,abs_nonneg x.2,mul_nonneg hL (abs_nonneg x.2)]
         · nlinarith only[hL,abs_nonneg x.2,mul_nonneg hL (abs_nonneg x.2)]
        calc
         _≤((1+L)*(1+|x.2|))^k*‖iteratedFDeriv ℝ n H x‖:=
          mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg x) hnrm k) (norm_nonneg _)
         _=(1+L)^k*((1+|x.2|)^k*‖iteratedFDeriv ℝ n H x‖):=by rw[mul_pow]; ring
         _≤(1+L)^k*K:=mul_le_mul_of_nonneg_left hb (by positivity)
      · have hz:iteratedFDeriv ℝ n H x=0:=by
         by_contra h
         exact hx (supp (support_iteratedFDeriv_subset n (show x ∈ Function.support (iteratedFDeriv ℝ n H) from h)))
        rw[hz,norm_zero,mul_zero]
        positivity
    · intro x
      rfl
  have Nh0 (x:ℝ×ℝ):‖x‖≤R x.1 x.2:=by
   dsimp only[R]
   rw[Prod.norm_def,Real.norm_eq_abs,Real.norm_eq_abs]
   apply max_le
   · apply (sq_le_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).mp
     rw[sq_abs,Real.sq_sqrt (by positivity)]
     exact le_add_of_nonneg_right (sq_nonneg _)
   · apply (sq_le_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).mp
     rw[sq_abs,Real.sq_sqrt (by positivity)]
     exact le_add_of_nonneg_left (sq_nonneg _)
  have LIFT (f : ℝ → ℝ) (cf : ContDiff ℝ N f) (a c : ℝ) (ha : 0<a)
   (hf : ∀ r : ℝ, |r|<a → f r=c) :
   ContDiff ℝ N (fun x : ℝ×ℝ => f (R x.1 x.2)) := by
   dsimp only [R,N] at cf ⊢
   as_aux_lemma =>
    have cr : Continuous (fun x : ℝ×ℝ => Real.sqrt (x.1^2+x.2^2)) := by fun_prop
    rw [contDiff_iff_contDiffAt]
    intro x
    by_cases hx : Real.sqrt (x.1^2+x.2^2)<a
    · apply (contDiffAt_const (c:=c)).congr_of_eventuallyEq
      filter_upwards [cr.continuousAt.eventually_lt continuousAt_const hx] with y hy
      exact hf _ (by simpa only [abs_of_nonneg (Real.sqrt_nonneg _)] using hy)
    · have hr : 0<Real.sqrt (x.1^2+x.2^2) := ha.trans_le (le_of_not_gt hx)
      have hn : x.1^2+x.2^2≠0 := by intro h;simpa only [h,Real.sqrt_zero,lt_self_iff_false] using hr
      exact cf.contDiffAt.comp x ((show ContDiffAt ℝ (↑(⊤:ℕ∞):WithTop ℕ∞)
        (fun y : ℝ×ℝ => y.1^2+y.2^2) x by fun_prop).sqrt hn)
  have ZPROJ (s : SchwartzMap ℝ ℝ) (n : ℕ) (x : (ℝ×ℝ)×ℝ) :
   ‖iteratedFDeriv ℝ n (fun x : (ℝ×ℝ)×ℝ => s x.2) x‖≤‖iteratedFDeriv ℝ n s x.2‖ := by
   as_aux_lemma =>
    let T : ((ℝ×ℝ)×ℝ) →L[ℝ] ℝ := ContinuousLinearMap.snd ℝ (ℝ×ℝ) ℝ
    have nt : ‖T‖≤1 := by
     apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
     intro x
     change ‖x.2‖≤1*‖x‖
     simpa only [one_mul] using norm_snd_le x
    change ‖iteratedFDeriv ℝ n ((s : ℝ → ℝ) ∘ T) x‖≤_
    rw [T.iteratedFDeriv_comp_right (s.smooth ⊤) x (by simp [N])]
    apply (ContinuousMultilinearMap.norm_compContinuousLinearMap_le _ _).trans
    apply mul_le_of_le_one_right (norm_nonneg _)
    exact Finset.prod_le_one₀ (fun _ _ => norm_nonneg _) (fun _ _ => nt)
  have PROD (chi : ℝ×ℝ → ℝ) (cc : ContDiff ℝ N chi)
   (hz : ∀ a : ℝ×ℝ, 1<‖a‖ → chi a=0) (s : SchwartzMap ℝ ℝ) :
   ∃ g : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ, ∀ x : (ℝ×ℝ)×ℝ, g x=chi x.1*s x.2 := by
   as_aux_lemma =>
    apply Cp0 chi cc 1 (by norm_num) hz _ ((s.smooth ⊤).comp contDiff_snd)
    intro n k
    let C : ℝ := 2^k*(Finset.Iic (k,n)).sup (fun m : ℕ×ℕ => (SchwartzMap.seminorm ℝ m.1 m.2 : Seminorm ℝ (SchwartzMap ℝ ℝ))) s
    have h0 : 0≤C := by
     have hh := SchwartzMap.one_add_le_sup_seminorm_apply (𝕜:=ℝ) (m:=(k,n)) le_rfl le_rfl s (0:ℝ)
     exact (by positivity : 0≤(1+‖(0:ℝ)‖)^k*‖iteratedFDeriv ℝ n s 0‖).trans hh
    refine ⟨C+1,by linarith,?_⟩
    intro x hx
    have hh := mul_le_mul_of_nonneg_left (ZPROJ s n x) (by positivity : 0≤(1+|x.2|)^k)
    have hb := SchwartzMap.one_add_le_sup_seminorm_apply (𝕜:=ℝ) (m:=(k,n)) le_rfl le_rfl s x.2
    have hb' : (1+|x.2|)^k*‖iteratedFDeriv ℝ n s x.2‖≤C := by simpa only [Real.norm_eq_abs] using hb
    exact hh.trans (hb'.trans (by linarith))
  have Sk0 (f g h:SchwartzMap ((ℝ×ℝ)×ℝ) ℝ):
    ∃ B:SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ),∀ x:(ℝ×ℝ)×ℝ,B x=((f x,g x),h x):=by
   as_aux_lemma=> 
    let ia:ℝ→L[ℝ] ((ℝ×ℝ)×ℝ):=(1:ℝ→L[ℝ] ℝ).smulRight ((1,0),0)
    let ib:ℝ→L[ℝ] ((ℝ×ℝ)×ℝ):=(1:ℝ→L[ℝ] ℝ).smulRight ((0,1),0)
    let iz:ℝ→L[ℝ] ((ℝ×ℝ)×ℝ):=(1:ℝ→L[ℝ] ℝ).smulRight ((0,0),1)
    refine ⟨f.postcompCLM ia+g.postcompCLM ib+h.postcompCLM iz,?_⟩
    intro x
    simp only[SchwartzMap.add_apply,SchwartzMap.postcompCLM_apply]
    ext <;> simp[ia,ib,iz]
  change ∀ rho : ℝ → ℝ, _
  intro rho hrho rhoEven rhoInner rhoOuter
  let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
  let yc : (ℝ×ℝ)×ℝ → ℝ := fun x => y (R x.1.1 x.1.2) x.2
  let bc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x =>
   ((-x.1.1*deriv (y (R x.1.1 x.1.2)) x.2,-x.1.2*deriv (y (R x.1.1 x.1.2)) x.2),
    2*y (R x.1.1 x.1.2) x.2+R x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (R x.1.1 x.1.2))
  let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
  let Oc : (ℝ×ℝ)×ℝ → ℝ := fun x => Omega (R x.1.1 x.1.2) x.2
  change ∀ chi : ℝ → ℝ, _
  intro chi hchi chiEven chiInner chiOuter d hd hdmax gamma sigma
  let ell : ℝ := (d^4)⁻¹
  let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
  let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
  let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
  let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
  let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*A (z/ell)+sigma*g r*B z)
  let Fc : (ℝ×ℝ)×ℝ → ℝ := fun x => F (R x.1.1 x.1.2) x.2
  let wc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => ((-x.1.2*Fc x,x.1.1*Fc x),0)
  let uc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => bc x+wc x
  change ∃ sf : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,
  ∃ sw su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ),
  ∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,
  (∀ x : (ℝ×ℝ)×ℝ, sf x=Fc x) ∧
  (∀ x : (ℝ×ℝ)×ℝ, sw x=wc x) ∧
  (∀ x : (ℝ×ℝ)×ℝ, su x=uc x) ∧
  (∀ x : (ℝ×ℝ)×ℝ, so x=Oc x) ∧
  ContDiff ℝ N Fc ∧ ContDiff ℝ N wc ∧ ContDiff ℝ N uc ∧
  (∀ x : (ℝ×ℝ)×ℝ, (1/2:ℝ)≤R x.1.1 x.1.2 → Fc x=0 ∧ wc x=0) ∧
  (∀ n : ℕ, ∀ x : (ℝ×ℝ)×ℝ, (1/2:ℝ)<R x.1.1 x.1.2 → iteratedFDeriv ℝ n Fc x=0) ∧
  (∀ z : ℝ, wc ((0,0),z)=0 ∧ uc ((0,0),z)=((0,0),2*Real.exp (-(z^2))))
  
  obtain ⟨bf,bv,bo,hbf,hbv,hbo⟩ := BG rho hrho rhoEven rhoInner rhoOuter
  obtain ⟨cya,cba,off,axis⟩ := AX.2.2 rho hrho rhoEven rhoInner rhoOuter
  let az : ℝ →L[ℝ] ((ℝ×ℝ)×ℝ) := (0 : ℝ →L[ℝ] (ℝ×ℝ)).prod (ContinuousLinearMap.id ℝ ℝ)
  have azbound : ∃ k : ℕ, ∃ C : ℝ, ∀ z : ℝ, ‖z‖≤C*(1+‖az z‖)^k := by
   refine ⟨1,1,?_⟩
   intro z
   change ‖z‖≤1*(1+‖((0,0),z)‖)^1
   simp only [one_mul,pow_one,Prod.norm_def,norm_zero,max_self,max_eq_right (norm_nonneg z)]
   linarith
  let A0 : SchwartzMap ℝ ℝ := SchwartzMap.compCLM ℝ az.hasTemperateGrowth azbound bf
  have av (z : ℝ) : A0 z=Real.exp (-(z^2)) := by
   change bf ((0,0),z)=_
   rw [hbf]
   exact (axis z).1
  have bytemp : Function.HasTemperateGrowth (fun z : ℝ => -2*z) := by fun_prop
  let B0 : SchwartzMap ℝ ℝ := SchwartzMap.smulLeftCLM ℝ (fun z : ℝ => -2*z) A0
  have bv0 (z : ℝ) : B0 z=B z := by
   rw [SchwartzMap.smulLeftCLM_apply_apply bytemp]
   simp only [smul_eq_mul,av,B]
  have ep : 0<ell := by dsimp only [ell];positivity
  have scaleTemp : Function.HasTemperateGrowth (fun z : ℝ => z/ell) := by
   simp only [div_eq_mul_inv]
   fun_prop
  have scaleBound : ∃ k : ℕ, ∃ C : ℝ, ∀ z : ℝ, ‖z‖≤C*(1+‖z/ell‖)^k := by
   refine ⟨1,ell,?_⟩
   intro z
   rw [pow_one,Real.norm_eq_abs,Real.norm_eq_abs,abs_div,abs_of_pos ep]
   have he : ell*(|z|/ell)=|z| := by field_simp
   nlinarith only [he,ep]
  let Al : SchwartzMap ℝ ℝ := SchwartzMap.compCLM ℝ scaleTemp scaleBound A0
  have alv (z : ℝ) : Al z=A (z/ell) := av (z/ell)
  let chi2 : ℝ×ℝ → ℝ := fun a => chi (R a.1 a.2)
  have cc : ContDiff ℝ N chi2 := LIFT chi hchi (1/4) 1 (by norm_num) (fun r hr => chiInner r hr.le)
  let den : ℝ×ℝ → ℝ := fun a => a.1^2+a.2^2+d^2
  have dp (a : ℝ×ℝ) : 0<den a := by dsimp only [den];positivity
  have cd : ContDiff ℝ N den := by fun_prop
  let rf : ℝ×ℝ → ℝ := fun a => chi2 a/den a
  let rg : ℝ×ℝ → ℝ := fun a => -(chi2 a*Real.log (den a))/2
  have crf : ContDiff ℝ N rf := cc.div cd (fun a => (dp a).ne')
  have crg : ContDiff ℝ N rg := ((cc.mul (cd.log (fun a => (dp a).ne'))).neg).div_const 2
  have cut (a : ℝ×ℝ) (ha : 1<‖a‖) : chi2 a=0 := by
   apply chiOuter
   rw [abs_of_nonneg (Real.sqrt_nonneg _)]
   have hh := Nh0 a
   linarith only [ha,hh]
  obtain ⟨fs,hfs⟩ := PROD rf crf (fun a ha => by dsimp only [rf];rw [cut a ha];simp) Al
  obtain ⟨gs,hgs⟩ := PROD rg crg (fun a ha => by dsimp only [rg];rw [cut a ha];simp) B0
  let sf : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ := gamma • (fs+sigma • gs)
  have r2 (a b : ℝ) : (R a b)^2=a^2+b^2 := Real.sq_sqrt (by positivity)
  have hsf (x : (ℝ×ℝ)×ℝ) : sf x=Fc x := by
   change gamma*(fs x+sigma*gs x)=Fc x
   rw [hfs x,hgs x,alv x.2,bv0 x.2]
   dsimp only [Fc,F,f,g,rf,rg,chi2,den]
   rw [r2 x.1.1 x.1.2]
   ring
  let pa : ((ℝ×ℝ)×ℝ) →L[ℝ] ℝ := (ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ×ℝ) ℝ)
  let pb : ((ℝ×ℝ)×ℝ) →L[ℝ] ℝ := (ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ×ℝ) ℝ)
  have mpa (t : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ) (x : (ℝ×ℝ)×ℝ) :
   SchwartzMap.smulLeftCLM ℝ pa t x=x.1.1*t x := by
   change _=pa x • t x
   exact SchwartzMap.smulLeftCLM_apply_apply pa.hasTemperateGrowth t x
  have mpb (t : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ) (x : (ℝ×ℝ)×ℝ) :
   SchwartzMap.smulLeftCLM ℝ pb t x=x.1.2*t x := by
   change _=pb x • t x
   exact SchwartzMap.smulLeftCLM_apply_apply pb.hasTemperateGrowth t x
  let wa := -(SchwartzMap.smulLeftCLM ℝ pb sf)
  let wb := SchwartzMap.smulLeftCLM ℝ pa sf
  obtain ⟨sw,hsw0⟩ := Sk0 wa wb 0
  have hsw (x : (ℝ×ℝ)×ℝ) : sw x=wc x := by
   rw [hsw0 x]
   simp only [wa,wb,SchwartzMap.neg_apply,mpb,mpa,hsf,SchwartzMap.zero_apply,wc]
   simp only [neg_mul]
  let su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ) := bv+sw
  have hsu (x : (ℝ×ℝ)×ℝ) : su x=uc x := by
   change bv x+sw x=bc x+wc x
   rw [hbv x,hsw x]
  have hso (x : (ℝ×ℝ)×ℝ) : bo x=Oc x := by
   rw [hbo x]
   change (if 0<R x.1.1 x.1.2 then -L5 y (R x.1.1 x.1.2) x.2 else 0)=
    (if R x.1.1 x.1.2=0 then 0 else -L5 y (R x.1.1 x.1.2) x.2)
   by_cases hh : R x.1.1 x.1.2=0
   · simp only [hh,lt_self_iff_false,ite_false,ite_true]
   · have hp : 0<R x.1.1 x.1.2 := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm hh)
     simp only [hp,hh,ite_true,ite_false]
  have cF : ContDiff ℝ N Fc := by
   exact Eq.mp (congrArg (fun v : ((ℝ×ℝ)×ℝ) → ℝ => ContDiff ℝ N v) (funext hsf)) (sf.smooth ⊤)
  have cW : ContDiff ℝ N wc := by
   exact Eq.mp (congrArg (fun v : ((ℝ×ℝ)×ℝ) → (ℝ×ℝ)×ℝ => ContDiff ℝ N v) (funext hsw)) (sw.smooth ⊤)
  have cU : ContDiff ℝ N uc := by
   exact Eq.mp (congrArg (fun v : ((ℝ×ℝ)×ℝ) → (ℝ×ℝ)×ℝ => ContDiff ℝ N v) (funext hsu)) (su.smooth ⊤)
  have vanish (x : (ℝ×ℝ)×ℝ) (hx : (1/2:ℝ)≤R x.1.1 x.1.2) : Fc x=0 := by
   have hc := chiOuter (R x.1.1 x.1.2) (hx.trans (le_abs_self _))
   dsimp only [Fc,F,f,g]
   rw [hc]
   simp only [zero_div,zero_mul,neg_zero,zero_add,mul_zero]
  have supp : tsupport Fc ⊆ {x : (ℝ×ℝ)×ℝ | R x.1.1 x.1.2≤(1/2:ℝ)} := by
   apply closure_minimal _ (isClosed_le (by dsimp only [R];fun_prop) continuous_const)
   intro x hx
   by_contra hn
   exact hx (vanish x (le_of_not_ge hn))
  have vw (x : (ℝ×ℝ)×ℝ) (hx : (1/2:ℝ)≤R x.1.1 x.1.2) : wc x=0 := by
   change ((-x.1.2*Fc x,x.1.1*Fc x),(0:ℝ))=0
   rw [vanish x hx]
   simp only [mul_zero,Prod.mk_zero_zero]
  have jets (n : ℕ) (x : (ℝ×ℝ)×ℝ) (hx : (1/2:ℝ)<R x.1.1 x.1.2) : iteratedFDeriv ℝ n Fc x=0 := by
   by_contra hn
   have hh := supp (support_iteratedFDeriv_subset n (show x ∈ Function.support (iteratedFDeriv ℝ n Fc) from hn))
   exact (not_le.mpr hx) hh
  have rr : R 0 0=0 := by norm_num [R]
  have yy (z : ℝ) : y 0 z=Real.exp (-(z^2)) := by
   have hh := (axis z).1
   change y (R 0 0) z=Real.exp (-(z^2)) at hh
   rw [rr] at hh
   exact hh
  have wz (z : ℝ) : wc ((0,0),z)=0 := by
   change ((-(0:ℝ)*Fc ((0,0),z),(0:ℝ)*Fc ((0,0),z)),(0:ℝ))=0
   simp only [neg_zero,zero_mul,Prod.mk_zero_zero]
  have bz (z : ℝ) : bc ((0,0),z)=((0,0),2*Real.exp (-(z^2))) := by
   change ((-(0:ℝ)*deriv (y (R 0 0)) z,-(0:ℝ)*deriv (y (R 0 0)) z),
    2*y (R 0 0) z+R 0 0*deriv (fun r : ℝ => y r z) (R 0 0))=((0,0),2*Real.exp (-(z^2)))
   rw [rr,yy z]
   simp only [neg_zero,zero_mul,add_zero]
  have uz (z : ℝ) : uc ((0,0),z)=((0,0),2*Real.exp (-(z^2))) := by
   change bc ((0,0),z)+wc ((0,0),z)=_
   rw [wz z,add_zero,bz z]
  exact ⟨sf,sw,su,bo,hsf,hsw,hsu,hso,cF,cW,cU,
   (fun x hx => ⟨vanish x hx,vw x hx⟩),jets,(fun z => ⟨wz z,uz z⟩)⟩
end BRKWorkspace
