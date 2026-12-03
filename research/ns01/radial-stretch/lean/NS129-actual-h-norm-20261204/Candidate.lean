import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  set_option linter.unusedSimpArgs false in set_option linter.unnecessarySimpa false in
   have Z5 (a b:ℝ) (ha:0≤a) (p k:ℝ → ℝ) (cp:Continuous p)
     (he:∀ r ∈ Set.Icc 0 a,p r=k r) :
     (∫ r in (0:ℝ)..b,p r)=(∫ r in (0:ℝ)..a,k r)+(∫ r in a..b,p r):=by
    as_aux_lemma =>
     have hi:(∫ r in (0:ℝ)..b,p r)=(∫ r in (0:ℝ)..a,p r)+(∫ r in a..b,p r) :=
      (intervalIntegral.integral_add_adjacent_intervals (μ:=MeasureTheory.volume) (f:=p)
       (cp.intervalIntegrable 0 a) (cp.intervalIntegrable a b)).symm
     have hk:(∫ r in (0:ℝ)..a,p r)=(∫ r in (0:ℝ)..a,k r) :=
      intervalIntegral.integral_congr (fun r hr =>
       he r (by simpa only [Set.uIcc_of_le ha] using hr))
     exact hi.trans (congrArg (fun v:ℝ=>v+(∫ r in a..b,p r)) hk)
   have Z4 (c C:ℝ) (p:ℝ → ℝ) (cp:Continuous p)
     (hb:∀ r ∈ Set.Icc 0 (1/2:ℝ),c*(r*(p r)^2)≤C^2*r^3) :
     c*(∫ r in (0:ℝ)..(1/2:ℝ),r*(p r)^2)≤C^2/64:=by
    as_aux_lemma =>
     have hr3:(∫ r in (0:ℝ)..(1/2:ℝ),r^3)=(1/64:ℝ):=by norm_num
     have hi:=intervalIntegral.integral_mono_on (μ:=MeasureTheory.volume)
      (a:=(0:ℝ)) (b:=(1/2:ℝ))
      (f:=fun r=>c*(r*(p r)^2)) (g:=fun r=>C^2*r^3) (by norm_num)
      ((continuous_const.mul (continuous_id.mul (cp.pow 2))).intervalIntegrable 0 (1/2))
      ((continuous_const.mul (continuous_id.pow 3)).intervalIntegrable 0 (1/2)) hb
     rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,hr3] at hi
     simpa only [div_eq_mul_inv,one_mul] using hi
   have ANG:(let q:ℝ → ℝ → ℝ:=fun s z=>(Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
   let F:ℝ → ℝ → ℝ:=fun s z=>iteratedDeriv 2 (q s) z
   let H:ℝ → ℝ:=fun z=>(2-4*z^2)*Real.exp (-(z^2))
   let Vs:ℝ → ℝ:=fun z=>Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
   let D:ℝ → ℝ:=fun z=>(1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
   let Y:ℝ → ℝ → ℝ:=fun r z=>(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)
   let V:ℝ → ℝ → ℝ:=fun r z=>-iteratedDeriv 2 (Y r) z
   (∀ r z:ℝ,0≤r → r≤(1/2:ℝ) →
   |V r z-H z|≤r^2*D z ∧ |V r z|≤Vs z) ∧
   Continuous (Function.uncurry V) ∧
   (∀ r z:ℝ,V r (-z)=V r z) ∧
   (∀ X0:ℝ → ℝ,∀ r z:ℝ,
   deriv (fun t:ℝ=>-deriv (fun w:ℝ=>X0 r*Y r w) t) z=X0 r*V r z)):=by
    as_aux_lemma =>
     let q:ℝ → ℝ → ℝ:=fun s z=>(Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
     let F:ℝ → ℝ → ℝ:=fun s z=>iteratedDeriv 2 (q s) z
     let H:ℝ → ℝ:=fun z=>(2-4*z^2)*Real.exp (-(z^2))
     let Vs:ℝ → ℝ:=fun z=>Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
     let D:ℝ → ℝ:=fun z=>(1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
     let Y:ℝ → ℝ → ℝ:=fun r z=>(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)
     let V:ℝ → ℝ → ℝ:=fun r z=>-iteratedDeriv 2 (Y r) z
     let E:ℂ → ℂ:=fun w=>Complex.exp (w^2)
     let P1:ℂ → ℂ:=fun w=>2*w*E w
     let P2:ℂ → ℂ:=fun w=>(2+4*w^2)*E w
     let P3:ℂ → ℂ:=fun w=>(12*w+8*w^3)*E w
     let P4:ℂ → ℂ:=fun w=>(12+48*w^2+16*w^4)*E w
     have d0 (w:ℂ):HasDerivAt E (P1 w) w:=by
      as_aux_lemma =>
       convert ((hasDerivAt_id w).mul (hasDerivAt_id w)).cexp using 1 <;> (try ext x) <;>
        simp only [E,P1,Pi.pow_apply,Pi.mul_apply,id_eq,pow_two] <;> ring
     have d1 (w:ℂ):HasDerivAt P1 (P2 w) w:=by
      as_aux_lemma =>
       convert ((hasDerivAt_id w).const_mul (2:ℂ)).mul (d0 w) using 1 <;>
        (try ext x) <;> simp only [P1,P2,E,Pi.mul_apply,id_eq] <;> ring
     have d2 (w:ℂ):HasDerivAt P2 (P3 w) w:=by
      as_aux_lemma =>
       convert (((hasDerivAt_id w).mul (hasDerivAt_id w)).const_mul (4:ℂ)).const_add 2 |>.mul (d0 w) using 1 <;>
        (try ext x) <;> simp only [P1,P2,P3,E,Pi.mul_apply,Pi.add_apply,Pi.pow_apply,id_eq] <;> ring
     have d3 (w:ℂ):HasDerivAt P3 (P4 w) w:=by
      as_aux_lemma =>
       convert (((hasDerivAt_id w).const_mul (12:ℂ)).add
        ((((hasDerivAt_id w).mul (hasDerivAt_id w)).mul (hasDerivAt_id w)).const_mul (8:ℂ))).mul (d0 w) using 1 <;>
        (try ext x) <;> simp only [P1,P3,P4,E,Pi.mul_apply,Pi.add_apply,Pi.pow_apply,id_eq] <;> ring
     have dz0 (s z:ℝ):HasDerivAt (q s)
       ((P1 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re) z:=by
      as_aux_lemma =>
       simpa only [q,E,one_mul,mul_one,Function.comp_def,id_eq,Pi.neg_apply] using
        (((d0 _).comp (z:ℂ) (((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ))).real_of_complex)
     have dz1 (s z:ℝ):HasDerivAt
       (fun t:ℝ=>(P1 ((s:ℂ)+(t:ℂ)*Complex.I)*Complex.I).re)
       ((-P2 ((s:ℂ)+(z:ℂ)*Complex.I)).re) z:=by
      as_aux_lemma =>
       simpa only [one_mul,mul_one,mul_assoc,Complex.I_mul_I,mul_neg_one,Function.comp_def,id_eq,Pi.neg_apply] using
        ((((d1 _).comp (z:ℂ) (((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ))).mul_const Complex.I).real_of_complex)
     have hq1 (s:ℝ):deriv (q s) =
       fun z:ℝ=>(P1 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re :=
      funext (fun z=>(dz0 s z).deriv)
     have hF (s z:ℝ):F s z=(-P2 ((s:ℂ)+(z:ℂ)*Complex.I)).re:=by
      as_aux_lemma =>
       dsimp [F]
       rw [show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one,hq1]
       exact (dz1 s z).deriv
     have ds0 (s z:ℝ):HasDerivAt
       (fun t:ℝ=>(-P2 ((t:ℂ)+(z:ℂ)*Complex.I)).re)
       ((-P3 ((s:ℂ)+(z:ℂ)*Complex.I)).re) s:=by
      as_aux_lemma =>
       simpa only [one_mul,mul_one,Function.comp_def,id_eq,Pi.neg_apply] using
        (((d2 _).comp (s:ℂ) ((hasDerivAt_id (s:ℂ)).add_const ((z:ℂ)*Complex.I))).neg.real_of_complex)
     have ds1 (s z:ℝ):HasDerivAt
       (fun t:ℝ=>(-P3 ((t:ℂ)+(z:ℂ)*Complex.I)).re)
       ((-P4 ((s:ℂ)+(z:ℂ)*Complex.I)).re) s:=by
      as_aux_lemma =>
       simpa only [one_mul,mul_one,Function.comp_def,id_eq,Pi.neg_apply] using
        (((d3 _).comp (s:ℂ) ((hasDerivAt_id (s:ℂ)).add_const ((z:ℂ)*Complex.I))).neg.real_of_complex)
     have dsF (s z:ℝ):HasDerivAt (fun t:ℝ=>F t z)
       ((-P3 ((s:ℂ)+(z:ℂ)*Complex.I)).re) s:=by
      as_aux_lemma =>
       have hh:(fun t:ℝ=>F t z) = fun t:ℝ=>(-P2 ((t:ℂ)+(z:ℂ)*Complex.I)).re :=
        funext (fun t=>hF t z)
       rw [hh]
       exact ds0 s z
     have hFr (z:ℝ):deriv (fun t:ℝ=>F t z) =
       fun s:ℝ=>(-P3 ((s:ℂ)+(z:ℂ)*Complex.I)).re :=
      funext (fun s=>(dsF s z).deriv)
     have hF2 (s z:ℝ):iteratedDeriv 2 (fun t:ℝ=>F t z) s =
       (-P4 ((s:ℂ)+(z:ℂ)*Complex.I)).re:=by
      as_aux_lemma =>
       rw [show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one,hFr]
       exact (ds1 s z).deriv
     have e0 (z:ℝ):E ((0:ℂ)+(z:ℂ)*Complex.I) = (Real.exp (-(z^2)):ℂ):=by
      as_aux_lemma =>
       dsimp [E]
       rw [show ((0:ℂ)+(z:ℂ)*Complex.I)^2=((-(z^2):ℝ):ℂ) by
        simp only [zero_add,mul_pow,Complex.I_sq,Complex.ofReal_neg,Complex.ofReal_pow]
        ring]
       exact (Complex.ofReal_exp _).symm
     have e0r (z:ℝ):(E ((z:ℂ)*Complex.I)).re=Real.exp (-(z^2)):=by
      as_aux_lemma =>
       simpa only [zero_add,Complex.ofReal_re] using congrArg Complex.re (e0 z)
     have e0i (z:ℝ):(E ((z:ℂ)*Complex.I)).im=0:=by
      as_aux_lemma =>
       simpa only [zero_add,Complex.ofReal_im] using congrArg Complex.im (e0 z)
     have Zm (z:ℝ):F 0 z = -H z ∧ deriv (fun s:ℝ=>F s z) 0=0:=by
      as_aux_lemma =>
       constructor
       ·
        rw [hF]
        dsimp [P2]
        simp [H,pow_two,Complex.mul_re,Complex.mul_im,e0r,e0i] <;> ring
       ·
        rw [hFr]
        dsimp [P3]
        simp [pow_succ,Complex.mul_re,Complex.mul_im,e0r,e0i] <;> ring
     have Zh (s z:ℝ) (hs:|s| ≤ (1/2:ℝ)) :
       |F s z| ≤ Vs z ∧ |iteratedDeriv 2 (fun t:ℝ=>F t z) s| ≤ 2*D z:=by
      as_aux_lemma =>
       let w:ℂ:=(s:ℂ)+(z:ℂ)*Complex.I
       have hs2:s^2 ≤ (1/4:ℝ):=by
        have hh:=abs_le.mp hs
        nlinarith [mul_nonneg (sub_nonneg.mpr hh.1) (sub_nonneg.mpr hh.2)]
       have hn:‖w‖^2=s^2+z^2:=by
        simp [w,Complex.sq_norm,Complex.normSq_apply] <;> ring
       have hn4:‖w‖^4=(s^2+z^2)^2:=by
        rw [show ‖w‖^4=(‖w‖^2)^2 by ring,hn]
       have hre:(w^2).re=s^2-z^2:=by
        simp [w,pow_two,Complex.mul_re,Complex.mul_im] <;> ring
       have he:‖E w‖ ≤ Real.exp (1/4-z^2):=by
        dsimp [E]
        rw [Complex.norm_exp,hre]
        apply Real.exp_le_exp.mpr
        linarith only [hs2]
       have hp2:‖(2:ℂ)+4*w^2‖ ≤ 2+4*(1/4+z^2):=by
        calc
         _ ≤ ‖(2:ℂ)‖+‖4*w^2‖:=norm_add_le _ _
         _=2+4*‖w‖^2:=by norm_num [norm_mul,norm_pow]
         _ ≤ _:=by rw [hn]; linarith only [hs2]
       have hp4:‖(12:ℂ)+48*w^2+16*w^4‖ ≤ 12+48*(1/4+z^2)+16*(1/4+z^2)^2:=by
        have Z1e:‖(12:ℂ)+48*w^2+16*w^4‖ ≤ 12+48*‖w‖^2+16*‖w‖^4:=by
         have ha:=norm_add_le ((12:ℂ)+48*w^2) ((16:ℂ)*w^4)
         have hb:=norm_add_le (12:ℂ) ((48:ℂ)*w^2)
         simp only [norm_mul,norm_pow,Complex.norm_ofNat] at ha hb
         linarith only [ha,hb]
        calc
         _ ≤ 12+48*‖w‖^2+16*‖w‖^4:=Z1e
         _ ≤ _:=by
          rw [hn4,hn]
          have hsq:=mul_self_le_mul_self (by positivity:0 ≤ s^2+z^2)
           (show s^2+z^2 ≤ 1/4+z^2 by linarith only [hs2])
          nlinarith only [hs2,hsq]
       constructor
       ·
        rw [hF]
        calc
         _ ≤ ‖-P2 w‖:=Complex.abs_re_le_norm _
         _ = ‖(2:ℂ)+4*w^2‖*‖E w‖:=by rw [norm_neg]; exact norm_mul _ _
         _ ≤ (2+4*(1/4+z^2))*Real.exp (1/4-z^2) :=
          mul_le_mul hp2 he (norm_nonneg _) (by positivity)
         _=_:=by dsimp [Vs]; ring
       ·
        rw [hF2]
        calc
         _ ≤ ‖-P4 w‖:=Complex.abs_re_le_norm _
         _ = ‖(12:ℂ)+48*w^2+16*w^4‖*‖E w‖:=by rw [norm_neg]; exact norm_mul _ _
         _ ≤ (12+48*(1/4+z^2)+16*(1/4+z^2)^2)*Real.exp (1/4-z^2) :=
          mul_le_mul hp4 he (norm_nonneg _) (by positivity)
         _=_:=by dsimp [D]; ring
     have Z1q:(∀ z:ℝ,F 0 z = -H z ∧ deriv (fun s:ℝ=>F s z) 0=0) ∧
      (∀ s z:ℝ,|s| ≤ (1/2:ℝ) →
       |F s z| ≤ Vs z ∧ |iteratedDeriv 2 (fun t:ℝ=>F t z) s| ≤ 2*D z ∧
       |F s z-F 0 z| ≤ s^2*D z):=by
      as_aux_lemma =>
       refine ⟨Zm,?_⟩
       intro s z hs
       have hb:=Zh s z hs
       refine ⟨hb.1,hb.2,?_⟩
       let G:ℝ → ℝ:=fun t=>(-P3 (((s*t:ℝ):ℂ)+(z:ℂ)*Complex.I)).re*s
       let GP:ℝ → ℝ:=fun t=>(-P4 (((s*t:ℝ):ℂ)+(z:ℂ)*Complex.I)).re*s^2
       let R:ℝ → ℝ:=fun t=>F (s*t) z-F 0 z
       let B:ℝ → ℝ:=fun t=>D z*s^2*t^2
       have hdG (t:ℝ):HasDerivAt G (GP t) t:=by
        as_aux_lemma =>
         convert ((ds1 (s*t) z).comp t ((hasDerivAt_id t).const_mul s)).mul_const s using 1 <;>
          (try ext x) <;> simp only [G,GP,Pi.mul_apply,id_eq,Function.comp_def] <;> ring
       have hdR (t:ℝ):HasDerivAt R (G t) t:=by
        as_aux_lemma =>
         simpa only [R,G,mul_one,Pi.mul_apply,id_eq,Function.comp_def] using
          ((dsF (s*t) z).comp t ((hasDerivAt_id t).const_mul s)).sub_const (F 0 z)
       have hdB (t:ℝ):HasDerivAt B (2*D z*s^2*t) t:=by
        as_aux_lemma =>
         convert ((hasDerivAt_id t).mul (hasDerivAt_id t)).const_mul (D z*s^2) using 1 <;>
          (try ext x) <;> simp only [B,Pi.pow_apply,Pi.mul_apply,id_eq,pow_two] <;> ring
       have hGP:∀ t ∈ Set.Ico (0:ℝ) 1,‖GP t‖ ≤ 2*D z*s^2:=by
        as_aux_lemma =>
         intro t ht
         have hh:|s*t| ≤ (1/2:ℝ):=by
          rw [abs_mul,abs_of_nonneg ht.1]
          exact (mul_le_of_le_one_right (abs_nonneg s) ht.2.le).trans hs
         have h:=(Zh (s*t) z hh).2
         rw [hF2] at h
         simp only [GP,Real.norm_eq_abs,abs_mul,abs_of_nonneg (sq_nonneg s)]
         exact mul_le_mul_of_nonneg_right h (sq_nonneg s)
       have hG0:G 0=0:=by
        as_aux_lemma =>
         have hz:=(Zm z).2
         rw [hFr] at hz
         simpa only [G,mul_zero,hz,zero_mul] using congrArg (fun x:ℝ=>x*s) hz
       have hG:∀ t ∈ Set.Icc (0:ℝ) 1,‖G t‖ ≤ (2*D z*s^2)*t:=by
        as_aux_lemma =>
         have hm:=norm_image_sub_le_of_norm_deriv_le_segment' (f:=G) (a:=0) (b:=1)
          (fun t _=>(hdG t).hasDerivWithinAt) hGP
         intro t ht
         simpa only [hG0,sub_zero] using hm t ht
       have Z11:=image_norm_le_of_norm_deriv_right_le_deriv_boundary
        (f:=R) (a:=0) (b:=1) (B:=B)
        (fun t _=>(hdR t).continuousAt.continuousWithinAt)
        (fun t _=>(hdR t).hasDerivWithinAt)
        (by simp [R,B])
        hdB
        (fun t ht=>hG t ⟨ht.1,ht.2.le⟩)
        (x:=1) (by constructor <;> norm_num)
       simpa [R,B,mul_comm] using Z11
     let w:ℝ → ℝ:=fun θ=>(2/Real.pi)*(Real.sin θ)^2
     have cw:Continuous w:=by dsimp [w]; fun_prop
     have wp (θ:ℝ):0 ≤ w θ:=by dsimp [w]; positivity
     have Z27:(∫ θ in (0:ℝ)..Real.pi,w θ) = 1:=by
      dsimp [w]
      rw [intervalIntegral.integral_const_mul,integral_sin_sq]
      simp only [Real.sin_zero,Real.cos_zero,Real.sin_pi,Real.cos_pi,zero_mul,mul_zero,sub_zero,zero_sub,neg_zero,zero_add]
      field_simp [Real.pi_ne_zero]
     have Z2p (f g:ℝ → ℝ → ℝ)
       (hf:ContDiff ℝ 1 (Function.uncurry f))
       (hfg:∀ x θ:ℝ,HasDerivAt (fun t=>f t θ) (g x θ) x)
       (x:ℝ) :
       HasDerivAt (fun t=>∫ θ in (0:ℝ)..Real.pi,f t θ)
        (∫ θ in (0:ℝ)..Real.pi,g x θ) x:=by
      as_aux_lemma =>
       have hd:=intervalIntegral.hasFDerivAt_integral_of_contDiffOn
        (μ:=MeasureTheory.volume) (f:=f) (u:=Set.univ)
        (a:=0) (b:=Real.pi) (x₀:=x) Filter.univ_mem hf.contDiffOn
       have he:(fun θ=>fderiv ℝ (fun t=>f t θ) x) =
         fun θ=>g x θ • (1:ℝ →L[ℝ] ℝ):=by
        funext θ
        ext t
        simp only [fderiv_eq_deriv_mul,(hfg x θ).deriv,
         ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,smul_eq_mul]
       rw [he,intervalIntegral.integral_smul_const] at hd
       simpa using hd.hasDerivAt
     let Q1:ℝ → ℝ → ℝ → ℝ:=fun r z θ =>
      (Real.sin θ)^2*(P1 (((r*Real.cos θ:ℝ):ℂ)+(z:ℂ)*Complex.I)*Complex.I).re
     have Z2l (r:ℝ):ContDiff ℝ 1
       (fun p:ℝ × ℝ=>((r*Real.cos p.2:ℝ):ℂ)+(p.1:ℂ)*Complex.I):=by
      have hs:ContDiff ℝ 1 (fun p:ℝ × ℝ=>r*Real.cos p.2):=by fun_prop
      have hz:ContDiff ℝ 1 (fun p:ℝ × ℝ=>p.1):=contDiff_fst
      have hi:ContDiff ℝ 1 (fun _:ℝ × ℝ=>Complex.I):=contDiff_const
      simpa only [Function.comp_def,Complex.ofRealCLM_apply] using
       (Complex.ofRealCLM.contDiff.comp hs).add ((Complex.ofRealCLM.contDiff.comp hz).mul hi)
     have Z2j (r:ℝ):ContDiff ℝ 1
       (Function.uncurry (fun z θ:ℝ=>(Real.sin θ)^2*q (r*Real.cos θ) z)):=by
      have hs:ContDiff ℝ 1 (fun p:ℝ × ℝ=>(Real.sin p.2)^2):=by fun_prop
      have he:ContDiff ℝ 1 E:=by dsimp [E]; fun_prop
      simpa only [Function.uncurry,Function.comp_def,q,E,Complex.reCLM_apply] using!
       hs.mul (Complex.reCLM.contDiff.comp (he.comp (Z2l r)))
     have Z2k (r:ℝ):ContDiff ℝ 1 (Function.uncurry (Q1 r)):=by
      have hs:ContDiff ℝ 1 (fun p:ℝ × ℝ=>(Real.sin p.2)^2):=by fun_prop
      have hp:ContDiff ℝ 1 P1:=by dsimp [P1,E]; fun_prop
      have hi:ContDiff ℝ 1 (fun _:ℝ × ℝ=>Complex.I):=contDiff_const
      have hg:=(hp.comp (Z2l r)).mul hi
      simpa only [Function.uncurry,Function.comp_def,Q1,Complex.reCLM_apply] using!
       hs.mul (Complex.reCLM.contDiff.comp hg)
     have yd1 (r z:ℝ):HasDerivAt (Y r)
       ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,Q1 r z θ)) z:=by
      have h:=Z2p
       (fun z θ:ℝ=>(Real.sin θ)^2*q (r*Real.cos θ) z)
       (Q1 r) (Z2j r)
       (fun z θ=>by simpa only [Q1] using (dz0 (r*Real.cos θ) z).const_mul ((Real.sin θ)^2)) z
      simpa only [Y] using h.const_mul (2/Real.pi)
     have yd2 (r z:ℝ):HasDerivAt
       (fun t=>(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,Q1 r t θ))
       ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*F (r*Real.cos θ) z)) z:=by
      have h:=Z2p (Q1 r)
       (fun z θ:ℝ=>(Real.sin θ)^2*F (r*Real.cos θ) z) (Z2k r)
       (fun z θ=>by simpa only [Q1,hF] using (dz1 (r*Real.cos θ) z).const_mul ((Real.sin θ)^2)) z
      exact h.const_mul (2/Real.pi)
     have yd (r:ℝ):deriv (Y r) =
       fun z=>(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,Q1 r z θ) :=
      funext (fun z=>(yd1 r z).deriv)
     have Zn (r z:ℝ):iteratedDeriv 2 (Y r) z =
       (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*F (r*Real.cos θ) z):=by
      rw [show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one,yd]
      exact (yd2 r z).deriv
     have cF (r z:ℝ):Continuous (fun θ=>F (r*Real.cos θ) z):=by
      simp_rw [hF]
      dsimp [P2,E]
      fun_prop
     have rep (r z:ℝ):V r z =
       ∫ θ in (0:ℝ)..Real.pi,w θ*(-F (r*Real.cos θ) z):=by
      dsimp [V]
      rw [Zn]
      simp only [w,mul_assoc,mul_neg,intervalIntegral.integral_const_mul,
       intervalIntegral.integral_neg]
     have Za (a:ℝ → ℝ) (C:ℝ) (ha:∀ θ,|a θ| ≤ C) :
       |∫ θ in (0:ℝ)..Real.pi,w θ*a θ| ≤ C:=by
      have h:=intervalIntegral.norm_integral_le_of_norm_le
       (μ:=MeasureTheory.volume) (f:=fun θ=>w θ*a θ) (g:=fun θ=>w θ*C) Real.pi_pos.le
       (Filter.Eventually.of_forall (fun θ _=>by
        simp only [Real.norm_eq_abs,abs_mul,abs_of_nonneg (wp θ)]
        exact mul_le_mul_of_nonneg_left (ha θ) (wp θ)))
       ((cw.mul continuous_const).intervalIntegrable 0 Real.pi)
      simpa only [Real.norm_eq_abs,intervalIntegral.integral_mul_const,Z27,one_mul] using h
     have Zz:∀ r z:ℝ,0 ≤ r → r ≤ (1/2:ℝ) →
       |V r z-H z| ≤ r^2*D z ∧ |V r z| ≤ Vs z:=by
      intro r z hr hb
      have hc (θ:ℝ):|r*Real.cos θ| ≤ r:=by
       rw [abs_mul,abs_of_nonneg hr]
       exact mul_le_of_le_one_right hr (Real.abs_cos_le_one θ)
      have hs (θ:ℝ):|r*Real.cos θ| ≤ (1/2:ℝ):=(hc θ).trans hb
      have hh (θ:ℝ):=Z1q.2 (r*Real.cos θ) z (hs θ)
      constructor
      ·
       have heq:V r z-H z =
         ∫ θ in (0:ℝ)..Real.pi,w θ*((-F (r*Real.cos θ) z)-H z):=by
        simp_rw [mul_sub]
        rw [intervalIntegral.integral_sub (μ:=MeasureTheory.volume)
         (f:=fun θ:ℝ=>w θ*(-F (r*Real.cos θ) z))
         (g:=fun θ:ℝ=>w θ*H z)
         ((cw.mul (cF r z).neg).intervalIntegrable 0 Real.pi)
         ((cw.mul continuous_const).intervalIntegrable 0 Real.pi),
         intervalIntegral.integral_mul_const,Z27,one_mul,← rep]
       rw [heq]
       apply Za
       intro θ
       have he:|(-F (r*Real.cos θ) z)-H z| =
         |F (r*Real.cos θ) z-F 0 z|:=by
        rw [(Z1q.1 z).1]
        convert abs_neg (F (r*Real.cos θ) z+H z) using 1 <;> ring
       rw [he]
       have hsq:(r*Real.cos θ)^2 ≤ r^2:=by
        have h:=(sq_le_sq₀ (abs_nonneg (r*Real.cos θ)) hr).2 (hc θ)
        simpa only [sq_abs] using h
       exact (hh θ).2.2.trans
        (mul_le_mul_of_nonneg_right hsq (by dsimp [D]; positivity))
      ·
       rw [rep]
       apply Za
       intro θ
       simpa only [abs_neg] using (hh θ).1
     have Z2g (s z:ℝ):F s z=Real.exp (s^2-z^2)*
       ((4*z^2-2-4*s^2)*Real.cos (2*s*z)+8*s*z*Real.sin (2*s*z)):=by
      let w:ℂ:=(s:ℂ)+(z:ℂ)*Complex.I
      have hre:(w^2).re=s^2-z^2:=by simp [w,pow_two,Complex.mul_re,Complex.mul_im] <;> ring
      have him:(w^2).im=2*s*z:=by simp [w,pow_two,Complex.mul_re,Complex.mul_im] <;> ring
      have er:(E w).re=Real.exp (s^2-z^2)*Real.cos (2*s*z):=by
       dsimp only [E]
       rw [Complex.exp_re,hre,him]
      have ei:(E w).im=Real.exp (s^2-z^2)*Real.sin (2*s*z):=by
       dsimp only [E]
       rw [Complex.exp_im,hre,him]
      rw [hF]
      change (-((2+4*w^2)*E w)).re=_
      simp only [Complex.neg_re,Complex.mul_re,Complex.add_re,Complex.add_im,Complex.mul_im]
      have c2r:(2:ℂ).re=(2:ℝ):=rfl
      have c2i:(2:ℂ).im=0:=rfl
      have c4r:(4:ℂ).re=(4:ℝ):=rfl
      have c4i:(4:ℂ).im=0:=rfl
      simp only [c2r,c2i,c4r,c4i,zero_mul,add_zero,sub_zero]
      rw [hre,him,er,ei]
      ring
     have Zv (s z:ℝ):F s (-z)=F s z:=by
      rw [Z2g,Z2g]
      simp only [neg_sq,mul_neg,Real.cos_neg,Real.sin_neg]
      ring
     have Zw (r z:ℝ):V r (-z)=V r z:=by
      have he:(fun θ:ℝ=>(Real.sin θ)^2*F (r*Real.cos θ) (-z)) =
        (fun θ:ℝ=>(Real.sin θ)^2*F (r*Real.cos θ) z):=by
       funext θ
       rw [Zv]
      dsimp only [V]
      rw [Zn,Zn,he]
     have cV:Continuous (Function.uncurry V):=by
      have hc:ContDiff ℝ 0 (fun p:(ℝ×ℝ)×ℝ =>
        (Real.sin p.2)^2*F (p.1.1*Real.cos p.2) p.1.2):=by
       simp_rw [Z2g]
       fun_prop
      have ha:=(hc.parametric_intervalIntegral (μ:=MeasureTheory.volume) (a:=0) (b:=Real.pi)).continuous.const_mul (2/Real.pi)
      have he:Function.uncurry V=(fun p:ℝ×ℝ =>
        -((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*F (p.1*Real.cos θ) p.2))):=by
       funext p
       exact congrArg Neg.neg (Zn p.1 p.2)
      rw [he]
      exact ha.neg
     have Z2i (X0:ℝ → ℝ) (r z:ℝ) :
       deriv (fun t:ℝ=>-deriv (fun w:ℝ=>X0 r*Y r w) t) z=X0 r*V r z:=by
      let Ay:ℝ → ℝ:=fun t=>(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,Q1 r t θ)
      have he:(fun t:ℝ=>-deriv (fun w:ℝ=>X0 r*Y r w) t) =
        (fun t=>-(X0 r*Ay t)):=by
       funext t
       rw [((yd1 r t).const_mul (X0 r)).deriv]
      rw [he]
      have hd:HasDerivAt (fun t=>-(X0 r*Ay t))
        (-(X0 r*((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*F (r*Real.cos θ) z)))) z:=by
       simpa only [Pi.neg_apply,Pi.mul_apply,Ay] using! ((yd2 r z).const_mul (X0 r)).neg
      rw [hd.deriv]
      dsimp only [V]
      rw [Zn]
      ring
     exact ⟨Zz,cV,Zw,Z2i⟩
   have RAD:(let a:ℝ:=1/4
   let b:ℝ:=1/2
   let Hyp:(ℝ → ℝ) → ℝ → ℝ → Prop:=fun X1 C0 C1 =>
    ContDiff ℝ 1 X1 ∧ (∀ r ∈ Set.Icc 0 a,X1 r=1) ∧ (∀ r,b ≤ r → X1 r=0) ∧
    0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r,0 ≤ r → |X1 r| ≤ C0) ∧ (∀ r,0 ≤ r → |deriv X1 r| ≤ C1)
   let ff:(ℝ → ℝ) → ℝ → ℝ → ℝ:=fun X1 d r=>X1 r/(r^2+d^2)
   let gg:(ℝ → ℝ) → ℝ → ℝ → ℝ:=fun X1 d r=>-(X1 r*Real.log (r^2+d^2))/2
   let Z2e:MeasureTheory.Measure ℝ:=(MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=>ENNReal.ofReal r)
   let rf (X1:ℝ → ℝ) (d r:ℝ):ℝ:=r*ff X1 d r
   let r2f (X1:ℝ → ℝ) (d r:ℝ):ℝ:=r^2*ff X1 d r
   let rg (X1:ℝ → ℝ) (d r:ℝ):ℝ:=r*gg X1 d r
   ∀ X1:ℝ → ℝ,∀ C0 C1:ℝ,Hyp X1 C0 C1 → ∀ d:ℝ,0<d → d≤a →
   MeasureTheory.MemLp (rf X1 d) 2 Z2e ∧
   MeasureTheory.MemLp (r2f X1 d) 2 Z2e ∧
   MeasureTheory.MemLp (rg X1 d) 2 Z2e ∧
   |(∫ r:ℝ,(rf X1 d r)^2 ∂Z2e)-(-Real.log d)| ≤ Real.log 4+3/2+C0^2*Real.log 2 ∧
   d^8*(∫ r:ℝ,(rf X1 d r)^2 ∂Z2e) ≤ C0^2/64 ∧
   (∫ r:ℝ,(r2f X1 d r)^2 ∂Z2e) ≤ C0^2/8 ∧
   (∫ r:ℝ,(rg X1 d r)^2 ∂Z2e) ≤ C0^2/8):=by
    as_aux_lemma =>
     have Z2 (r d c C:ℝ) (hr:0<r) (hd:0<d) (hc:c^2≤C^2) :
       r*(r*(c/(r^2+d^2)))^2≤C^2/r:=by
      as_aux_lemma =>
       have hp:0<r^2+d^2:=by positivity
       have Z1g:r^4≤(r^2+d^2)^2:=by
        nlinarith only [sq_nonneg (d^2),mul_nonneg (sq_nonneg r) (sq_nonneg d)]
       have h1:=mul_le_mul_of_nonneg_left hc (show 0≤r^4 by positivity)
       have h2:=mul_le_mul_of_nonneg_left Z1g (sq_nonneg C)
       rw [show r*(r*(c/(r^2+d^2)))^2=(r^3*c^2)/(r^2+d^2)^2 by
        rw [mul_pow,div_pow];ring]
       apply (div_le_div_iff₀ (sq_pos_of_pos hp) hr).2
       calc
        r^3*c^2*r=r^4*c^2:=by ring
        _ ≤ (r^2+d^2)^2*C^2:=h1.trans (by simpa only [mul_comm] using h2)
        _=C^2*(r^2+d^2)^2:=mul_comm _ _
     have R0:(let K (a d:ℝ):ℝ:=∫ r in (0:ℝ)..a,r^3/(r^2+d^2)^2
      ∀ d:ℝ,0<d → d≤(1/4:ℝ) →
       |K (1/4) d-(-Real.log d)|≤Real.log 4+3/2):=by
      as_aux_lemma =>
       let Z2f (a d:ℝ):ℝ:=∫ r in (0:ℝ)..a,r^3/(r^2+d^2)^2
       let Z2c (d r:ℝ):ℝ:=(Real.log (r^2+d^2)+d^2/(r^2+d^2))/2
       let Z2h (x:ℝ):ℝ:=(Real.log (1+x)+x/(1+x))/2
       have Z25 {d:ℝ} (hd:0<d) (r:ℝ):0<r^2+d^2 :=
        add_pos_of_nonneg_of_pos (sq_nonneg r) (sq_pos_of_pos hd)
       have Z1t {d:ℝ} (hd:0<d) (r:ℝ) :
         HasDerivAt (Z2c d) (r^3/(r^2+d^2)^2) r:=by
        have hp:=Z25 hd r
        have hq:HasDerivAt (fun x:ℝ=>x^2+d^2) (2*r) r:=by
         convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;>
          simp [pow_two,id_eq,two_mul]
        have h:=((hq.log hp.ne').add ((hasDerivAt_const r (d^2)).div hq hp.ne')).div_const 2
        dsimp only [Z2c]
        convert h using 1
        field_simp
        ring
       have Z1u {d:ℝ} (hd:0<d) :
         Continuous (fun r:ℝ=>r^3/(r^2+d^2)^2) :=
        (continuous_id.pow 3).div (((continuous_id.pow 2).add continuous_const).pow 2)
         (fun r=>pow_ne_zero 2 (Z25 hd r).ne')
       have Z1v (a d:ℝ) (hd:0<d) :
         Z2f a d=Z2c d a-Z2c d 0:=by
        exact intervalIntegral.integral_eq_sub_of_hasDerivAt
         (fun r _=>Z1t hd r) ((Z1u hd).intervalIntegrable 0 a)
       have Z1w (a d:ℝ) (ha:0<a) (hd:0<d) :
         Z2f a d=Real.log a-Real.log d-1/2+Z2h (d^2/a^2):=by
        have ha2:a^2 ≠ 0:=pow_ne_zero 2 ha.ne'
        have hd2:d^2 ≠ 0:=pow_ne_zero 2 hd.ne'
        have hx:0 ≤ d^2/a^2:=div_nonneg (sq_nonneg d) (sq_nonneg a)
        have hx1:0<1+d^2/a^2:=by linarith
        have Z10:a^2+d^2=a^2*(1+d^2/a^2):=by field_simp
        have Z19:Real.log (a^2+d^2) = 2*Real.log a+Real.log (1+d^2/a^2):=by
         rw [Z10,Real.log_mul ha2 hx1.ne',Real.log_pow]
         norm_num
        have Z13:d^2/(a^2+d^2) = (d^2/a^2)/(1+d^2/a^2):=by
         field_simp
        have Z1i:Z2c d 0=(2*Real.log d+1)/2:=by
         simp [Z2c,hd2,Real.log_pow]
        rw [Z1v a d hd,Z1i]
        simp only [Z2c]
        rw [Z19,Z13]
        dsimp only [Z2h]
        ring
       have Z1x {x:ℝ} (hx:0 ≤ x) :
         0 ≤ Z2h x ∧ Z2h x ≤ x:=by
        have hp:0<1+x:=by linarith
        have hl0:0 ≤ Real.log (1+x):=Real.log_nonneg (by linarith)
        have hl1:Real.log (1+x) ≤ x:=by
         have h:=Real.log_le_sub_one_of_pos hp
         linarith
        have hf0:0 ≤ x/(1+x):=div_nonneg hx hp.le
        have hf1:x/(1+x) ≤ x:=(div_le_iff₀ hp).2 (by nlinarith [sq_nonneg x])
        dsimp only [Z2h]
        constructor <;> linarith
       change ∀ d:ℝ,_
       intro d hd hda
       have hx0:0 ≤ d^2/(1/4:ℝ)^2:=by positivity
       have hx1:d^2/(1/4:ℝ)^2 ≤ 1:=by
        apply (div_le_iff₀ (by norm_num:(0:ℝ)<(1/4:ℝ)^2)).2
        simpa using (sq_le_sq₀ hd.le (by norm_num:(0:ℝ)≤1/4)).2 hda
       have hr:=Z1x hx0
       have he:=Z1w (1/4) d (by norm_num) hd
       have hl:Real.log (1/4:ℝ) = -Real.log 4:=by rw [Real.log_div (by norm_num) (by norm_num),Real.log_one,zero_sub]
       have hl0:0 ≤ Real.log (4:ℝ):=Real.log_nonneg (by norm_num)
       change |Z2f (1/4) d-(-Real.log d)| ≤ Real.log 4+3/2
       rw [he,hl]
       exact abs_le.mpr ⟨by linarith,by linarith⟩
     let a:ℝ:=1/4
     let b:ℝ:=1/2
     let Hyp:(ℝ → ℝ) → ℝ → ℝ → Prop:=fun X1 C0 C1 =>
      ContDiff ℝ 1 X1 ∧ (∀ r ∈ Set.Icc 0 a,X1 r=1) ∧ (∀ r,b ≤ r → X1 r=0) ∧
      0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r,0 ≤ r → |X1 r| ≤ C0) ∧ (∀ r,0 ≤ r → |deriv X1 r| ≤ C1)
     let ff:(ℝ → ℝ) → ℝ → ℝ → ℝ:=fun X1 d r=>X1 r/(r^2+d^2)
     let gg:(ℝ → ℝ) → ℝ → ℝ → ℝ:=fun X1 d r=>-(X1 r*Real.log (r^2+d^2))/2
     let Z2e:MeasureTheory.Measure ℝ:=(MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=>ENNReal.ofReal r)
     let rf (X1:ℝ → ℝ) (d r:ℝ):ℝ:=r*ff X1 d r
     let r2f (X1:ℝ → ℝ) (d r:ℝ):ℝ:=r^2*ff X1 d r
     let rg (X1:ℝ → ℝ) (d r:ℝ):ℝ:=r*gg X1 d r
     let Z3 (X1:ℝ → ℝ) (C0 d:ℝ):Prop :=
      ∃ hp:MeasureTheory.MemLp (rg X1 d) 2 Z2e,(∫ r:ℝ,(rg X1 d r)^2 ∂Z2e) ≤ C0^2/8
     change ∀ X1:ℝ → ℝ,_
     have Zr {d:ℝ} (hd:0<d) (r:ℝ):0<r^2+d^2:=by positivity
     letI:MeasureTheory.SigmaFinite Z2e:=MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
     have Zk {X1:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp X1 C0 C1) (hd:0<d):Continuous (ff X1 d) :=
      h.1.continuous.div ((continuous_id.pow 2).add continuous_const)
       (fun r=>(Zr hd r).ne')
     have Z24 {X1:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp X1 C0 C1) (hd:0<d) {r:ℝ} (hr:0 ≤ r) :
       r^2*|ff X1 d r| ≤ C0:=by
      have hp:=Zr hd r
      dsimp only [ff]
      rw [abs_div,abs_of_pos hp]
      calc
       r^2*(|X1 r|/(r^2+d^2)) = (r^2*|X1 r|)/(r^2+d^2):=by ring
       _ ≤ (r^2*C0)/(r^2+d^2):=div_le_div_of_nonneg_right
        (mul_le_mul_of_nonneg_left (h.2.2.2.2.2.1 r hr) (sq_nonneg r)) hp.le
       _ ≤ C0:=(div_le_iff₀ hp).2 (by nlinarith [mul_nonneg h.2.2.2.1 (sq_nonneg d)])
     have Zc {X1:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp X1 C0 C1) {r:ℝ} (hr:b ≤ r):ff X1 d r=0:=by simp [ff,h.2.2.1 r hr]
     have Z1r  {p:ℝ → ℝ} (hc:Continuous p) (hz:∀ r,b ≤ r → p r=0) :
       MeasureTheory.MemLp p 2 Z2e:=by
      apply (MeasureTheory.memLp_two_iff_integrable_sq hc.aestronglyMeasurable).2
      dsimp only [Z2e]
      rw [MeasureTheory.integrable_withDensity_iff_integrable_smul'
       (by fun_prop) (Filter.Eventually.of_forall (fun r=>ENNReal.ofReal_lt_top))]
      have hi:=(continuous_id.mul (hc.pow 2)).integrableOn_Icc (μ:=MeasureTheory.volume) (a:=0) (b:=b)
      have Z15:=hi.integrable_indicator measurableSet_Icc
      apply Z15.restrict.congr
      filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
      by_cases hab:r ∈ Set.Icc 0 b
      ·
       simp [hab,ENNReal.toReal_ofReal hr.le,smul_eq_mul]
      ·
       have hr0:0 ≤ r:=hr.le
       have hb:b ≤ r:=by by_contra hh; exact hab ⟨hr0,le_of_lt (lt_of_not_ge hh)⟩
       simp [hab,hz r hb]
     have Z1s  {p:ℝ → ℝ} (hz:∀ r,b ≤ r → p r=0) :
       (∫ r,(p r)^2 ∂Z2e) = ∫ r in (0:ℝ)..b,r*(p r)^2:=by
      dsimp only [Z2e]
      rw [integral_withDensity_eq_integral_toReal_smul
       (by fun_prop) (Filter.Eventually.of_forall (fun r=>ENNReal.ofReal_lt_top))]
      have heq:(fun r=>(ENNReal.ofReal r).toReal • (p r)^2)
        =ᵐ[MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))] (fun r=>r*(p r)^2):=by
       filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
       simp [ENNReal.toReal_ofReal hr.le,smul_eq_mul]
      rw [MeasureTheory.integral_congr_ae heq,intervalIntegral.integral_of_le (by norm_num [b]:(0:ℝ)≤b)]
      apply MeasureTheory.setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_Ioi
      ·
       intro r hr; exact hr.1
      ·
       intro r hr
       have hb:b ≤ r:=by by_contra hh; exact hr.2 ⟨hr.1,le_of_lt (lt_of_not_ge hh)⟩
       simp [hz r hb]
     have Zf :(∫ r in (0:ℝ)..b,r) = (1/8:ℝ):=by norm_num [b]
     have Z1y  {p v:ℝ → ℝ} (hp:Continuous p) (hv:Continuous v)
       (hz:∀ r,b ≤ r → p r=0) (hle:∀ r ∈ Set.Icc 0 b,r*(p r)^2 ≤ v r) :
       (∫ r,(p r)^2 ∂Z2e) ≤ ∫ r in (0:ℝ)..b,v r:=by
      rw [Z1s hz]
      exact intervalIntegral.integral_mono_on (by norm_num [b])
       ((continuous_id.mul (hp.pow 2)).intervalIntegrable 0 b) (hv.intervalIntegrable 0 b) hle
     have Z1z {d:ℝ} (hd:0<d) (r z:ℝ) :
       d^4*(z/(r^2+d^2))^2 ≤ z^2:=by
      have hp:=Zr hd r
      have hq:d^4 ≤ (r^2+d^2)^2:=by nlinarith only [sq_nonneg (r^2),mul_nonneg (sq_nonneg r) (sq_nonneg d)]
      rw [div_pow,← mul_div_assoc]
      apply (div_le_iff₀ (sq_pos_of_pos hp)).2
      simpa only [mul_comm] using mul_le_mul_of_nonneg_left hq (sq_nonneg z)
     have Z20 {X1:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp X1 C0 C1) (hd:0<d) {r:ℝ} (hr:0 ≤ r) :
       d^4*(rf X1 d r)^2 ≤ C0^2*r^2:=by
      have hsq:X1 r^2 ≤ C0^2:=by
       simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg (X1 r)) h.2.2.2.1).2 (h.2.2.2.2.2.1 r hr)
      have hh:=mul_le_mul_of_nonneg_left (Z1z hd r (X1 r)) (sq_nonneg r)
      have hm:=mul_le_mul_of_nonneg_left hsq (sq_nonneg r)
      dsimp [rf,ff]
      convert hh.trans hm using 1 <;> ring
     have Zl {d:ℝ} (hd:0<d):Continuous (fun r:ℝ=>Real.log (r^2+d^2)) :=
      ((continuous_id.pow 2).add continuous_const).log
       (fun r=>(Zr hd r).ne')
     have Zd {X1:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp X1 C0 C1) (hd:0<d):Continuous (gg X1 d) :=
      (h.1.continuous.mul (Zl hd)).neg.div_const 2
     have Ze {X1:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp X1 C0 C1) {r:ℝ} (hr:b ≤ r):gg X1 d r=0:=by simp [gg,h.2.2.1 r hr]
     have Z1n:(∫ r in a..b,(1:ℝ)/r) = Real.log 2:=by
      have hd (r:ℝ) (hr:r ∈ Set.uIcc a b):HasDerivAt Real.log (1/r) r:=by
       have hn:r ≠ 0:=by norm_num [a,b] at hr; linarith [hr.1]
       simpa only [one_div] using Real.hasDerivAt_log hn
      have hc:ContinuousOn (fun r:ℝ=>1/r) (Set.uIcc a b):=by
       apply continuousOn_const.div continuousOn_id
       intro r hr
       change r ≠ 0
       norm_num [a,b] at hr
       linarith [hr.1]
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hc.intervalIntegrable]
      norm_num [a,b,Real.log_div,Real.log_pow]
      have hl:Real.log (4:ℝ)=2*Real.log 2:=by rw [show (4:ℝ)=2^2 by norm_num,Real.log_pow]; norm_num
      linarith
     have Z21 {d:ℝ} (hd:0<d) (hdmax:d ≤ a) {r:ℝ} (hr:0<r) (hb:r ≤ b) :
       r*|Real.log (r^2+d^2)| ≤ 2:=by
      have hp:=Zr hd r
      have qhi:r^2+d^2 ≤ 1:=by
       norm_num [a] at hdmax
       norm_num [b] at hb
       nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hb),mul_nonneg hd.le (sub_nonneg.mpr hdmax)]
      have Z1d:=Real.log_nonpos hp.le qhi
      have Z1a:=Real.log_le_log (sq_pos_of_pos hr) (le_add_of_nonneg_right (sq_nonneg d))
      rw [Real.log_pow] at Z1a
      have Z16:=Real.log_le_sub_one_of_pos (inv_pos.mpr hr)
      rw [Real.log_inv] at Z16
      have hm:=mul_le_mul_of_nonneg_left Z16 hr.le
      have hi:r*r⁻¹=1:=mul_inv_cancel₀ hr.ne'
      rw [abs_of_nonpos Z1d]
      norm_num at Z1a
      nlinarith [mul_le_mul_of_nonneg_left Z1a hr.le]
     have Z22 {X1:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp X1 C0 C1) (hd:0<d) (hdmax:d ≤ a)
       {r:ℝ} (hr:0<r) (hb:r ≤ b):|gg X1 d r| ≤ C0/r:=by
      have hl:|Real.log (r^2+d^2)| ≤ 2/r:=(le_div_iff₀ hr).2 (by simpa [mul_comm] using Z21 hd hdmax hr hb)
      calc
       |gg X1 d r| = |X1 r| * |Real.log (r^2+d^2)|/2:=by simp [gg,abs_div,abs_mul]
       _ ≤ C0*(2/r)/2:=div_le_div_of_nonneg_right
        (mul_le_mul (h.2.2.2.2.2.1 r hr.le) hl (abs_nonneg _) h.2.2.2.1) (by norm_num)
       _=C0/r:=by ring
     have Zg {X1:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp X1 C0 C1) (hd:0<d) (hdmax:d ≤ a)
       {r:ℝ} (hr:r ∈ Set.Icc 0 b):(rg X1 d r)^2 ≤ C0^2:=by
      by_cases hz:r=0
      ·
       simp [rg,hz]; positivity
      have hp:0<r:=lt_of_le_of_ne hr.1 (Ne.symm hz)
      have hm:=mul_le_mul_of_nonneg_left (Z22 h hd hdmax hp hr.2) hp.le
      have he:r*(C0/r)=C0:=by field_simp
      rw [he] at hm
      have hs:=(sq_le_sq₀ (show 0 ≤ r*|gg X1 d r| by positivity) h.2.2.2.1).2 hm
      simpa only [rg,mul_pow,sq_abs] using hs
     have Z23 {X1:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp X1 C0 C1) (hd:0<d) (hdmax:d ≤ a):Z3 X1 C0 d:=by
      have hc:Continuous (rg X1 d):=continuous_id.mul (Zd h hd)
      have hz (r:ℝ) (hr:b ≤ r):rg X1 d r=0:=by simp [rg,Ze h hr]
      have hp:=Z1r hc hz
      refine ⟨hp,?_⟩
      have hh:=Z1y (v:=fun r=>C0^2*r) hc (continuous_const.mul continuous_id) hz (fun r hr=>by
       have hm:=mul_le_mul_of_nonneg_left (Zg h hd hdmax hr) hr.1
       nlinarith only [hm])
      rw [intervalIntegral.integral_const_mul,Zf] at hh
      simpa [div_eq_mul_inv] using hh
     have Z6 (p:ℝ → ℝ) (C:ℝ) (cp:Continuous p)
       (hb:∀ r ∈ Set.Icc a b,r*(p r)^2≤C^2/r) :
       (∫ r in a..b,r*(p r)^2)≤C^2*Real.log 2:=by
      have cg:ContinuousOn (fun r:ℝ=>C^2/r) (Set.uIcc a b):=by
       apply continuousOn_const.div continuousOn_id
       intro r hr
       change r≠0
       norm_num [a,b] at hr
       linarith only [hr.1]
      have hh:=intervalIntegral.integral_mono_on (μ:=MeasureTheory.volume) (a:=a) (b:=b)
       (f:=fun r=>r*(p r)^2) (g:=fun r=>C^2/r) (by norm_num [a,b])
       ((continuous_id.mul (cp.pow 2)).intervalIntegrable a b) cg.intervalIntegrable hb
      have he:(fun r:ℝ=>C^2/r)=(fun r=>C^2*(1/r)):=by funext r;ring
      rw [he,intervalIntegral.integral_const_mul,Z1n] at hh
      exact hh
     intro X1 C0 C1 h d hd hdmax
     have hc:Continuous (rf X1 d):=continuous_id.mul (Zk h hd)
     have hz (r:ℝ) (hr:b ≤ r):rf X1 d r=0:=by simp [rf,Zc h hr]
     have hp:=Z1r hc hz
     have h4:d^4*(∫ r:ℝ,(rf X1 d r)^2 ∂Z2e)≤C0^2/64:=by
      have hi:=Z4 (d^4) C0 (rf X1 d) hc (fun r hr=>by
       have hm:=mul_le_mul_of_nonneg_left (Z20 h hd hr.1) hr.1
       nlinarith only [hm])
      exact (congrArg (fun t:ℝ=>d^4*t) (Z1s hz)).le.trans hi
     have hd1:d ≤ 1:=by norm_num [a] at hdmax; linarith
     have hd4:d^4 ≤ 1:=pow_le_one₀ hd.le hd1
     have h8:d^8*(∫ r:ℝ,(rf X1 d r)^2 ∂Z2e) ≤ C0^2/64:=by
      have hm:=mul_le_mul_of_nonneg_left h4 (show 0 ≤ d^4 by positivity)
      have hn:=mul_le_mul_of_nonneg_right hd4 (show 0 ≤ C0^2/64 by positivity)
      convert hm.trans hn using 1 <;> ring
     have hc2:Continuous (r2f X1 d):=(continuous_id.pow 2).mul (Zk h hd)
     have hz2 (r:ℝ) (hr:b ≤ r):r2f X1 d r=0:=by simp [r2f,Zc h hr]
     have hp2:=Z1r hc2 hz2
     have h2:(∫ r:ℝ,(r2f X1 d r)^2 ∂Z2e) ≤ C0^2/8:=by
      have hh:=Z1y (v:=fun r=>C0^2*r) hc2 (continuous_const.mul continuous_id) hz2 (fun r hr=>by
       have hf:=Z24 h hd hr.1
       have hs:=(sq_le_sq₀ (show 0 ≤ r^2*|ff X1 d r| by positivity) h.2.2.2.1).2 hf
       have hm:=mul_le_mul_of_nonneg_left hs hr.1
       simpa only [r2f,mul_pow,sq_abs,mul_comm] using hm)
      rw [intervalIntegral.integral_const_mul,Zf] at hh
      simpa [div_eq_mul_inv] using hh
     let I3:=∫ r:ℝ,(r*ff X1 d r)^2 ∂Z2e
     let K:=∫ r in (0:ℝ)..a,r^3/(r^2+d^2)^2
     let T3:=∫ r in a..b,r*(r*ff X1 d r)^2
     have crf:Continuous (fun r:ℝ=>r*ff X1 d r):=hc
     have Zp (r:ℝ) (hr:r ∈ Set.Icc 0 a):r*(r*ff X1 d r)^2=r^3/(r^2+d^2)^2:=by
      simp only [ff,h.2.1 r hr]
      rw [mul_pow,div_pow]
      ring
     have Z2m:I3=K+T3:=by
      exact (Z1s hz).trans
        (Z5 a b (by norm_num [a]) (fun r:ℝ=>r*(rf X1 d r)^2)
         (fun r:ℝ=>r^3/(r^2+d^2)^2) (continuous_id.mul (crf.pow 2)) Zp)
     have t30:0 ≤ T3:=intervalIntegral.integral_nonneg (by norm_num [a,b]) (fun r hr =>
      mul_nonneg (show 0 ≤ r by norm_num [a,b] at hr; linarith only [hr.1]) (sq_nonneg _))
     have Z2o:T3≤C0^2*Real.log 2:=by
      apply Z6 (fun r:ℝ=>r*ff X1 d r) C0 crf
      intro r hr
      have hrp:0<r:=by norm_num [a,b] at hr;linarith only [hr.1]
      have hsq:(X1 r)^2≤C0^2:=by
       simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg _) h.2.2.2.1).2
        (h.2.2.2.2.2.1 r hrp.le)
      simpa only [ff] using Z2 r d (X1 r) C0 hrp hd hsq
     have hk:=R0 d hd hdmax
     change |K-(-Real.log d)| ≤ Real.log 4+3/2 at hk
     have hk':=abs_le.mp hk
     have Z1b:|I3-(-Real.log d)| ≤ Real.log 4+3/2+C0^2*Real.log 2:=by
      rw [Z2m]
      apply abs_le.mpr
      have hn:=mul_nonneg (sq_nonneg C0) (Real.log_nonneg (by norm_num:(1:ℝ)≤2))
      constructor <;> linarith only [hk'.1,hk'.2,t30,Z2o,hn]
     obtain ⟨hpg,hg⟩:=Z23 h hd hdmax
     exact ⟨hp,hp2,hpg,Z1b,h8,h2,hg⟩
   have Z1:(let B:ℝ → ℝ:=fun z=>-2*z*Real.exp (-(z^2))
   let H:ℝ → ℝ:=fun z=>(2-4*z^2)*Real.exp (-(z^2))
   let Vs:ℝ → ℝ:=fun z=>Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
   let D:ℝ → ℝ:=fun z=>(1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
   let W:ℝ → ℝ:=fun z=>(2+4*z^2)*Real.exp (-(z^2))
   let E:ℝ → ℝ:=fun z=>D z*(Vs z+W z)
   let I0:ℝ:=Real.sqrt (Real.pi/2)
   MeasureTheory.MemLp Vs 2 MeasureTheory.volume ∧
   (MeasureTheory.Integrable (fun z:ℝ=>(H z)^2) ∧ (∫ z:ℝ,(H z)^2)=3*I0) ∧
   (MeasureTheory.Integrable (fun z:ℝ=>z^2*(H z)^2) ∧ (∫ z:ℝ,z^2*(H z)^2)=(7/4:ℝ)*I0) ∧
   (MeasureTheory.Integrable (fun z:ℝ=>(B z*Vs z)^2) ∧
   (∫ z:ℝ,(B z*Vs z)^2)=(87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)) ∧
   (MeasureTheory.Integrable E ∧ (∫ z:ℝ,E z)=(104*Real.exp (1/2)+83*Real.exp (1/4))*I0) ∧
   (∀ z:ℝ,0≤D z ∧ 0≤Vs z ∧ 0≤W z ∧ |H z|≤W z) ∧ 0<I0 ∧ 0<3*I0):=by
    as_aux_lemma =>
     have G:(∀ b:ℝ,0<b → ∀ n:ℕ,
       MeasureTheory.Integrable (fun z:ℝ=>z^n*Real.exp (-b*z^2)) ∧
       2*b*(∫ z:ℝ,z^(n+2) * Real.exp (-b*z^2)) =
       ((n+1:ℕ):ℝ) * (∫ z:ℝ,z^n*Real.exp (-b*z^2))):=by
      have hi (b:ℝ) (hb:0<b) (n:ℕ) :
        MeasureTheory.Integrable (fun z:ℝ=>z^n*Real.exp (-b*z^2)):=by
       simpa only [Real.rpow_natCast] using
        (integrable_rpow_mul_exp_neg_mul_sq (b:=b) hb
         (s:=(n:ℝ)) (lt_of_lt_of_le (by norm_num:(-1:ℝ) < 0) (Nat.cast_nonneg n)))
      let I (b:ℝ) (n:ℕ):ℝ:=∫ z:ℝ,z^n*Real.exp (-b*z^2)
      have hr (b:ℝ) (hb:0<b) (n:ℕ) :
        2*b*I b (n+2) = ((n+1:ℕ):ℝ) * I b n:=by
       let f:ℝ → ℝ:=fun z=>z^(n+1) * Real.exp (-b*z^2)
       let g:ℝ → ℝ:=fun z=>((n+1:ℕ):ℝ) * (z^n*Real.exp (-b*z^2)) - 2*b*(z^(n+2) * Real.exp (-b*z^2))
       have hd (x:ℝ):HasDerivAt f (g x) x:=by
        have hp:=(hasDerivAt_id x).pow (n+1)
        have hq:HasDerivAt (fun z:ℝ=>-b*z^2) (-2*b*x) x:=by
         convert ((hasDerivAt_id x).pow 2).const_mul (-b) using 1 <;> (try ext z) <;> simp only [Pi.pow_apply,id_eq] <;> ring
        convert hp.mul hq.exp using 1 <;> (try ext z) <;> simp only [f,g,Nat.add_sub_cancel,pow_succ,Pi.mul_apply,Pi.pow_apply,id_eq] <;> ring
       have hg:MeasureTheory.Integrable g:=((hi b hb n).const_mul ((n+1:ℕ):ℝ)).sub ((hi b hb (n+2)).const_mul (2*b))
       have hz:=MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable hd hg (hi b hb (n+1))
       have he:(∫ z:ℝ,g z) = ((n+1:ℕ):ℝ) * I b n - 2*b*I b (n+2):=by
        dsimp [g,I]
        rw [MeasureTheory.integral_sub ((hi b hb n).const_mul _) ((hi b hb (n+2)).const_mul _)]
        rw [MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul]
       linarith
      exact fun b hb n=>⟨hi b hb n,hr b hb n⟩
     let B:ℝ → ℝ:=fun z=>-2*z*Real.exp (-(z^2))
     let H:ℝ → ℝ:=fun z=>(2-4*z^2)*Real.exp (-(z^2))
     let Vs:ℝ → ℝ:=fun z=>Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
     let D:ℝ → ℝ:=fun z=>(1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
     let W:ℝ → ℝ:=fun z=>(2+4*z^2)*Real.exp (-(z^2))
     let E:ℝ → ℝ:=fun z=>D z*(Vs z+W z)
     let I0:ℝ:=Real.sqrt (Real.pi/2)
     have hi (b:ℝ) (hb:0<b) (n:ℕ) :
       MeasureTheory.Integrable (fun z:ℝ=>z^n*Real.exp (-b*z^2)):=(G b hb n).1
     let I (b:ℝ) (n:ℕ):ℝ:=∫ z:ℝ,z^n*Real.exp (-b*z^2)
     let P (b a c d e z:ℝ):ℝ:=a*(z^0*Real.exp (-b*z^2))+
       c*(z^2*Real.exp (-b*z^2))+d*(z^4*Real.exp (-b*z^2))+e*(z^6*Real.exp (-b*z^2))
     have Z2b (b:ℝ) (hb:0<b) (a c d e:ℝ) :
       MeasureTheory.Integrable (P b a c d e) ∧
       (∫ z:ℝ,P b a c d e z)=a*I b 0+c*I b 2+d*I b 4+e*I b 6:=by
      have h02:MeasureTheory.Integrable (fun z:ℝ =>
        a*(z^0*Real.exp (-b*z^2))+c*(z^2*Real.exp (-b*z^2))) :=
       ((hi b hb 0).const_mul a).add ((hi b hb 2).const_mul c)
      have h04:MeasureTheory.Integrable (fun z:ℝ =>
        a*(z^0*Real.exp (-b*z^2))+c*(z^2*Real.exp (-b*z^2))+d*(z^4*Real.exp (-b*z^2))) :=
       h02.add ((hi b hb 4).const_mul d)
      refine ⟨h04.add ((hi b hb 6).const_mul e),?_⟩
      dsimp only [P,I]
      rw [MeasureTheory.integral_add h04 ((hi b hb 6).const_mul e)]
      rw [MeasureTheory.integral_add h02 ((hi b hb 4).const_mul d)]
      rw [MeasureTheory.integral_add ((hi b hb 0).const_mul a) ((hi b hb 2).const_mul c)]
      simp only [MeasureTheory.integral_const_mul]
     have h20:I 2 0=I0:=by dsimp only [I,I0];simpa only [pow_zero,one_mul] using integral_gaussian (2:ℝ)
     have h40:I 4 0=Real.sqrt (Real.pi/4):=by dsimp only [I];simpa only [pow_zero,one_mul] using integral_gaussian (4:ℝ)
     have r2:=(G 2 (by norm_num) 0).2
     have r4:=(G 2 (by norm_num) 2).2
     have r6:=(G 2 (by norm_num) 4).2
     have s2:=(G 4 (by norm_num) 0).2
     have s4:=(G 4 (by norm_num) 2).2
     have s6:=(G 4 (by norm_num) 4).2
     norm_num at r2 r4 r6 s2 s4 s6
     simp only [← neg_mul] at r2 r4 r6 s2 s4 s6
     rw [show (fun z:ℝ=>Real.exp (-2*z^2))=(fun z=>z^0*Real.exp (-2*z^2)) by funext z;simp] at r2
     rw [show (fun z:ℝ=>Real.exp (-4*z^2))=(fun z=>z^0*Real.exp (-4*z^2)) by funext z;simp] at s2
     change 4*I 2 2=I 2 0 at r2
     change 4*I 2 4=3*I 2 2 at r4
     change 4*I 2 6=5*I 2 4 at r6
     change 8*I 4 2=I 4 0 at s2
     change 8*I 4 4=3*I 4 2 at s4
     change 8*I 4 6=5*I 4 4 at s6
     have i22:I 2 2=I0/4:=by linarith only [r2,h20]
     have i24:I 2 4=3*I0/16:=by linarith only [r4,i22]
     have i26:I 2 6=15*I0/64:=by linarith only [r6,i24]
     have i42:I 4 2=Real.sqrt (Real.pi/4)/8:=by linarith only [s2,h40]
     have i44:I 4 4=3*Real.sqrt (Real.pi/4)/64:=by linarith only [s4,i42]
     have i46:I 4 6=15*Real.sqrt (Real.pi/4)/512:=by linarith only [s6,i44]
     have p2 (a c d e:ℝ):(∫ z:ℝ,P 2 a c d e z)=(a+c/4+3*d/16+15*e/64)*I0:=by
      rw [(Z2b 2 (by norm_num) a c d e).2,h20,i22,i24,i26]
      ring
     have p4 (a c d e:ℝ):(∫ z:ℝ,P 4 a c d e z)=(a+c/8+3*d/64+15*e/512)*Real.sqrt (Real.pi/4):=by
      rw [(Z2b 4 (by norm_num) a c d e).2,h40,i42,i44,i46]
      ring
     have Zy (z:ℝ):Real.exp (-(z^2))^2=Real.exp (-2*z^2):=by
      rw [pow_two,← Real.exp_add]
      congr 1 <;> ring
     have Zx (z:ℝ):Real.exp (1/4-z^2)^2=Real.exp (1/2)*Real.exp (-2*z^2):=by
      rw [pow_two,← Real.exp_add,← Real.exp_add]
      congr 1 <;> ring
     have eHH (z:ℝ):(H z)^2=P 2 4 (-16) 16 0 z:=by
      dsimp only [H,P]
      rw [mul_pow,Zy]
      simp only [pow_zero,one_mul,zero_mul,add_zero]
      ring
     have eZH (z:ℝ):z^2*(H z)^2=P 2 0 4 (-16) 16 z:=by
      rw [eHH]
      dsimp only [P]
      simp only [pow_zero,one_mul,zero_mul,zero_add]
      ring
     have eVV (z:ℝ):(Vs z)^2=Real.exp (1/2)*P 2 9 24 16 0 z:=by
      dsimp only [Vs,P]
      rw [mul_pow,Zx]
      simp only [pow_zero,one_mul,zero_mul,add_zero]
      ring
     have eBV (z:ℝ):(B z*Vs z)^2=Real.exp (1/2)*P 4 0 36 96 64 z:=by
      have he:Real.exp (-(z^2))^2*Real.exp (1/4-z^2)^2=
        Real.exp (1/2)*Real.exp (-4*z^2):=by
       rw [Zy,Zx,← Real.exp_add,← Real.exp_add,← Real.exp_add]
       congr 1 <;> ring
      calc
       _=(36*z^2+96*z^4+64*z^6)*(Real.exp (-(z^2))^2*Real.exp (1/4-z^2)^2):=by
        dsimp only [B,Vs]
        ring
       _=_:=by rw [he];dsimp only [P];simp only [zero_mul,zero_add];ring
     have eDV (z:ℝ):D z*Vs z=Real.exp (1/2)*P 2 (75/2) 134 136 32 z:=by
      have he:Real.exp (1/4-z^2)*Real.exp (1/4-z^2)=Real.exp (1/2)*Real.exp (-2*z^2):=by
       rw [← Real.exp_add,← Real.exp_add]
       congr 1 <;> ring
      calc
       _=((75/2:ℝ)+134*z^2+136*z^4+32*z^6)*(Real.exp (1/4-z^2)*Real.exp (1/4-z^2)):=by dsimp only [D,Vs];ring
       _=_:=by rw [he];dsimp only [P];simp only [pow_zero,one_mul];ring
     have eDW (z:ℝ):D z*W z=Real.exp (1/4)*P 2 25 106 128 32 z:=by
      have he:Real.exp (1/4-z^2)*Real.exp (-(z^2))=Real.exp (1/4)*Real.exp (-2*z^2):=by
       rw [← Real.exp_add,← Real.exp_add]
       congr 1 <;> ring
      calc
       _=(25+106*z^2+128*z^4+32*z^6)*(Real.exp (1/4-z^2)*Real.exp (-(z^2))):=by dsimp only [D,W];ring
       _=_:=by rw [he];dsimp only [P];simp only [pow_zero,one_mul];ring
     have iv:MeasureTheory.Integrable (fun z:ℝ=>(Vs z)^2):=by
      have hi:=(Z2b 2 (by norm_num) 9 24 16 0).1.const_mul (Real.exp (1/2))
      exact hi.congr (Filter.Eventually.of_forall (fun z=>(eVV z).symm))
     have ih:MeasureTheory.Integrable (fun z:ℝ=>(H z)^2) :=
      (Z2b 2 (by norm_num) 4 (-16) 16 0).1.congr (Filter.Eventually.of_forall (fun z=>(eHH z).symm))
     have iz:MeasureTheory.Integrable (fun z:ℝ=>z^2*(H z)^2) :=
      (Z2b 2 (by norm_num) 0 4 (-16) 16).1.congr (Filter.Eventually.of_forall (fun z=>(eZH z).symm))
     have ib:MeasureTheory.Integrable (fun z:ℝ=>(B z*Vs z)^2) :=
      ((Z2b 4 (by norm_num) 0 36 96 64).1.const_mul (Real.exp (1/2))).congr
       (Filter.Eventually.of_forall (fun z=>(eBV z).symm))
     have idv:MeasureTheory.Integrable (fun z:ℝ=>D z*Vs z) :=
      ((Z2b 2 (by norm_num) (75/2) 134 136 32).1.const_mul (Real.exp (1/2))).congr
       (Filter.Eventually.of_forall (fun z=>(eDV z).symm))
     have idw:MeasureTheory.Integrable (fun z:ℝ=>D z*W z) :=
      ((Z2b 2 (by norm_num) 25 106 128 32).1.const_mul (Real.exp (1/4))).congr
       (Filter.Eventually.of_forall (fun z=>(eDW z).symm))
     have ie:MeasureTheory.Integrable E:=by
      apply (idv.add idw).congr
      filter_upwards [] with z
      dsimp only [E,Pi.add_apply]
      ring
     have hh:(∫ z:ℝ,(H z)^2)=3*I0:=by
      simp_rw [eHH]
      rw [p2]
      ring
     have hz:(∫ z:ℝ,z^2*(H z)^2)=(7/4:ℝ)*I0:=by
      simp_rw [eZH]
      rw [p2]
      ring
     have hb:(∫ z:ℝ,(B z*Vs z)^2)=(87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4):=by
      simp_rw [eBV]
      rw [MeasureTheory.integral_const_mul,p4]
      ring
     have hE:(∫ z:ℝ,E z)=(104*Real.exp (1/2)+83*Real.exp (1/4))*I0:=by
      have he:E=(fun z:ℝ=>D z*Vs z+D z*W z):=by funext z;dsimp only [E];ring
      rw [he,MeasureTheory.integral_add idv idw]
      simp_rw [eDV,eDW]
      rw [MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul,p2,p2]
      ring
     have Z2a (z:ℝ):0≤D z ∧ 0≤Vs z ∧ 0≤W z ∧ |H z|≤W z:=by
      refine ⟨by dsimp only [D];positivity,by dsimp only [Vs];positivity,by dsimp only [W];positivity,?_⟩
      dsimp only [H,W]
      rw [abs_mul,abs_of_pos (Real.exp_pos _)]
      apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
      apply abs_le.mpr
      constructor <;> nlinarith only [sq_nonneg z]
     exact ⟨(MeasureTheory.memLp_two_iff_integrable_sq (by fun_prop)).2 iv,
      ⟨ih,hh⟩,⟨iz,hz⟩,⟨ib,hb⟩,⟨ie,hE⟩,Z2a,by positivity,by positivity⟩
   have Z0 (μ:MeasureTheory.Measure (ℝ×ℝ)) (u v e:(ℝ×ℝ) → ℝ)
     (iu:MeasureTheory.Integrable u μ) (iv:MeasureTheory.Integrable v μ)
     (ie:MeasureTheory.Integrable e μ) (hb:∀ᵐ x ∂μ,|u x-v x| ≤e x) :
     |(∫ x,u x ∂μ)-(∫ x,v x ∂μ)| ≤∫ x,e x ∂μ:=by
    as_aux_lemma =>
     have Z1l:=iu.sub iv
     calc
      _ = |∫ x,u x-v x ∂μ|:=by rw [MeasureTheory.integral_sub iu iv]
      _ ≤ ∫ x,|u x-v x| ∂μ:=by
       simpa only [Real.norm_eq_abs] using MeasureTheory.norm_integral_le_integral_norm (fun x=>u x-v x)
      _ ≤ _:=MeasureTheory.integral_mono_ae Z1l.norm ie (by
       filter_upwards [hb] with x hx
       simpa only [Real.norm_eq_abs] using hx)
   let Z2e:MeasureTheory.Measure ℝ:=(MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=>ENNReal.ofReal r)
   let mu:MeasureTheory.Measure (ℝ×ℝ):=Z2e.prod MeasureTheory.volume
   let q:ℝ → ℝ → ℝ:=fun s z=>(Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
   let Y:ℝ → ℝ → ℝ:=fun r z=>(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)
   change ∀ X0:ℝ → ℝ,_
   intro X0 hrho hrhoe hrhoi hrhoo
   let y:ℝ → ℝ → ℝ:=fun r z=>X0 r*Y r z
   let U:ℝ → ℝ → ℝ:=fun r z=>-deriv (y r) z
   let V:ℝ → ℝ → ℝ:=fun r z=>deriv (U r) z
   let Vc:ℝ → ℝ → ℝ:=fun r z=>-iteratedDeriv 2 (Y r) z
   let a:ℝ:=1/4
   let b:ℝ:=1/2
   let Hyp:(ℝ → ℝ) → ℝ → ℝ → Prop:=fun X1 C0 C1 =>
    ContDiff ℝ 1 X1 ∧ (∀ r ∈ Set.Icc 0 a,X1 r=1) ∧ (∀ r,b ≤ r → X1 r=0) ∧
    0≤C0 ∧ 0≤C1 ∧ (∀ r,0≤r → |X1 r| ≤C0) ∧ (∀ r,0≤r → |deriv X1 r| ≤C1)
   let ff:(ℝ → ℝ) → ℝ → ℝ → ℝ:=fun X1 d r=>X1 r/(r^2+d^2)
   let gg:(ℝ → ℝ) → ℝ → ℝ → ℝ:=fun X1 d r=>-(X1 r*Real.log (r^2+d^2))/2
   let A:ℝ → ℝ:=fun z=>Real.exp (-(z^2))
   let B:ℝ → ℝ:=fun z=>-2*z*Real.exp (-(z^2))
   let H:ℝ → ℝ:=fun z=>(2-4*z^2)*Real.exp (-(z^2))
   let Vs:ℝ → ℝ:=fun z=>Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
   let D:ℝ → ℝ:=fun z=>(1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
   let W:ℝ → ℝ:=fun z=>(2+4*z^2)*Real.exp (-(z^2))
   let E:ℝ → ℝ:=fun z=>D z*(Vs z+W z)
   let I0:ℝ:=Real.sqrt (Real.pi/2)
   change ∀ X1:ℝ → ℝ,_
   intro X1 C0 C1 hc d hd hdmax X2 X3 hs
   let ell:ℝ:=(d^4)⁻¹
   let Al:ℝ → ℝ:=fun z=>A (z/ell)
   let F:ℝ → ℝ → ℝ:=fun r z=>X2*(ff X1 d r*Al z+X3*gg X1 d r*B z)
   let Z14:(ℝ×ℝ) → ℝ:=fun x=>(x.1*F x.1 x.2)*V x.1 x.2
   let m:ℝ:=3*I0
   let E3:ℝ:=Real.log 4+3/2+C0^2*Real.log 2
   let Z:ℝ:=(7/4:ℝ)*I0
   let KB:ℝ:=(87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)
   let KDV:ℝ:=(104*Real.exp (1/2)+83*Real.exp (1/4))*I0
   let Ch:ℝ:=m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB
   let rf:ℝ → ℝ:=fun r=>r*ff X1 d r
   let r2f:ℝ → ℝ:=fun r=>r^2*ff X1 d r
   let rg:ℝ → ℝ:=fun r=>r*gg X1 d r
   let h0:(ℝ×ℝ) → ℝ:=fun x=>rf x.1*Al x.2*Vc x.1 x.2
   let h1:(ℝ×ℝ) → ℝ:=fun x=>rg x.1*B x.2*Vc x.1 x.2
   let Zb:(ℝ×ℝ) → ℝ:=fun x=>(rf x.1*H x.2)^2
   let e1:(ℝ×ℝ) → ℝ:=fun x=>(r2f x.1)^2*E x.2
   let e2:(ℝ×ℝ) → ℝ:=fun x=>(rf x.1)^2*(x.2^2*(H x.2)^2)
   let env:(ℝ×ℝ) → ℝ:=fun x=>e1 x+(2*d^8)*e2 x
   letI:MeasureTheory.SigmaFinite Z2e:=MeasureTheory.SigmaFinite.withDensity_ofReal
    (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
   have RP:∀ᵐ r:ℝ ∂Z2e,0<r:=by
    dsimp only [Z2e]
    rw [MeasureTheory.ae_withDensity_iff (by fun_prop)]
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
    exact fun _=>hr
   have PP:∀ᵐ x:ℝ×ℝ ∂mu,0<x.1:=by
    apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
    filter_upwards [RP] with r hr
    exact Filter.Eventually.of_forall (fun z:ℝ=>hr)
   rcases RAD X1 C0 C1 hc d hd hdmax with ⟨mr,mr2,mg,hI3,hd8,hJ5,hIg⟩
   have Z29:=Z1.2.2.2.2.2.1
   have hpm:0<m:=Z1.2.2.2.2.2.2.2
   have Zs:MeasureTheory.Integrable E:=Z1.2.2.2.2.1.1
   have Zt:(∫ z:ℝ,E z)=KDV:=Z1.2.2.2.2.1.2
   have Z2w:MeasureTheory.Integrable (fun z:ℝ=>z^2*(H z)^2):=Z1.2.2.1.1
   have Z2x:(∫ z:ℝ,z^2*(H z)^2)=Z:=Z1.2.2.1.2
   have Zi:MeasureTheory.Integrable (fun z:ℝ=>(B z*Vs z)^2):=Z1.2.2.2.1.1
   have Zj:(∫ z:ℝ,(B z*Vs z)^2)=KB:=Z1.2.2.2.1.2
   have mH:MeasureTheory.MemLp H 2 MeasureTheory.volume :=
    (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp only [H];fun_prop)).2 Z1.2.1.1
   have mBV:MeasureTheory.MemLp (fun z:ℝ=>B z*Vs z) 2 MeasureTheory.volume :=
    (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp only [B,Vs];fun_prop)).2 Zi
   have cVc:Continuous (Function.uncurry Vc):=ANG.2.1
   have Z2u (r z:ℝ):Vc r (-z)=Vc r z:=ANG.2.2.1 r z
   have Z2v (r z:ℝ):V r z=X0 r*Vc r z:=ANG.2.2.2 X0 r z
   have Z2r (r z:ℝ) (hr:0≤r) (hb:r≤b) :
     |Vc r z-H z| ≤r^2*D z ∧ |Vc r z| ≤Vs z:=ANG.1 r z hr hb
   have den (r:ℝ):0<r^2+d^2:=by positivity
   have cf:Continuous (ff X1 d):=hc.1.continuous.div ((continuous_id.pow 2).add continuous_const)
    (fun r=>(den r).ne')
   have cg:Continuous (gg X1 d):=by
    dsimp only [gg]
    exact ((hc.1.continuous.mul (((continuous_id.pow 2).add continuous_const).log
     (fun r=>(den r).ne'))).neg).div_const 2
   have cr:Continuous rf:=continuous_id.mul cf
   have crg:Continuous rg:=continuous_id.mul cg
   have ca:Continuous Al:=by dsimp only [Al,A];fun_prop
   have cb:Continuous B:=by dsimp only [B];fun_prop
   have c0:Continuous h0:=((cr.comp continuous_fst).mul (ca.comp continuous_snd)).mul cVc
   have c1:Continuous h1:=((crg.comp continuous_fst).mul (cb.comp continuous_snd)).mul cVc
   have rz (r:ℝ) (hr:b≤r):rf r=0 ∧ r2f r=0 ∧ rg r=0:=by
    have hz:=hc.2.2.1 r hr
    simp [rf,r2f,rg,ff,gg,hz]
   have Z8 (z:ℝ):|Al z| ≤1:=by
    dsimp only [Al,A]
    rw [abs_of_pos (Real.exp_pos _)]
    exact Real.exp_le_one_iff.mpr (neg_nonpos.mpr (sq_nonneg _))
   have he (z:ℝ):z/ell=d^4*z:=by dsimp only [ell];field_simp <;> ring
   have al2 (z:ℝ):(Al z)^2=Real.exp (-2*d^8*z^2):=by
    dsimp only [Al,A]
    rw [he,pow_two,← Real.exp_add]
    congr 1 <;> ring
   have Z7 (z:ℝ):(Al z)^2≤1:=by
    rw [al2]
    apply Real.exp_le_one_iff.mpr
    have hn:0≤2*d^8*z^2:=by positivity
    linarith only [hn]
   have Z9 (z:ℝ):1-(Al z)^2≤2*d^8*z^2:=by
    rw [al2]
    linarith only [Real.add_one_le_exp (-2*d^8*z^2)]
   have Z2d {p q:ℝ → ℝ} (hp:MeasureTheory.MemLp p 2 Z2e)
     (hq:MeasureTheory.MemLp q 2 MeasureTheory.volume) :
     MeasureTheory.MemLp (fun x:ℝ×ℝ=>p x.1*q x.2) 2 mu:=by
    apply (MeasureTheory.memLp_two_iff_integrable_sq
     (hp.aestronglyMeasurable.comp_fst.mul hq.aestronglyMeasurable.comp_snd)).2
    simpa only [Pi.mul_apply,mul_pow] using hp.integrable_sq.mul_prod hq.integrable_sq
   have b0 (x:ℝ×ℝ) (hr:0<x.1):|h0 x| ≤|rf x.1*Vs x.2|:=by
    by_cases hb:x.1≤b
    ·
     have hv:=(Z2r x.1 x.2 hr.le hb).2
     dsimp only [h0]
     rw [abs_mul (rf x.1*Al x.2) (Vc x.1 x.2),abs_mul (rf x.1) (Al x.2),
      abs_mul (rf x.1) (Vs x.2),abs_of_nonneg (show 0≤Vs x.2 from (Z29 x.2).2.1)]
     calc
      |rf x.1| * |Al x.2| * |Vc x.1 x.2| ≤ |rf x.1| *1*Vs x.2 :=
       mul_le_mul (mul_le_mul_of_nonneg_left (Z8 x.2) (abs_nonneg _)) hv (abs_nonneg _) (by positivity)
      _=_:=by ring
    ·
     have hz:=(rz x.1 (le_of_not_ge hb)).1
     simp [h0,hz]
   have b1 (x:ℝ×ℝ) (hr:0<x.1):|h1 x| ≤|rg x.1*(B x.2*Vs x.2)|:=by
    by_cases hb:x.1≤b
    ·
     have hv:=(Z2r x.1 x.2 hr.le hb).2
     dsimp only [h1]
     rw [abs_mul (rg x.1*B x.2) (Vc x.1 x.2),abs_mul (rg x.1) (B x.2),
      abs_mul (rg x.1) (B x.2*Vs x.2),abs_mul (B x.2) (Vs x.2),
      abs_of_nonneg (show 0≤Vs x.2 from (Z29 x.2).2.1)]
     have hm:=mul_le_mul_of_nonneg_left hv (mul_nonneg (abs_nonneg (rg x.1)) (abs_nonneg (B x.2)))
     simpa only [mul_assoc] using hm
    ·
     have hz:=(rz x.1 (le_of_not_ge hb)).2.2
     simp [h1,hz]
   have mh0:MeasureTheory.MemLp h0 2 mu:=by
    apply ((Z2d mr Z1.1).norm).mono' c0.aestronglyMeasurable
    filter_upwards [PP] with x hx
    simpa only [Real.norm_eq_abs] using b0 x hx
   have mh1:MeasureTheory.MemLp h1 2 mu:=by
    apply ((Z2d mg mBV).norm).mono' c1.aestronglyMeasurable
    filter_upwards [PP] with x hx
    simpa only [Real.norm_eq_abs] using b1 x hx
   have Z12:Z14=ᵐ[mu] (fun x=>X2*(h0 x+X3*h1 x)):=by
    filter_upwards [PP] with x hx
    by_cases hb:x.1≤b
    ·
     have hp:X0 x.1=1:=hrhoi x.1 (by rw [abs_of_pos hx];exact hb.trans (by norm_num [b]))
     dsimp only [Z14,F,h0,h1,rf,rg]
     rw [Z2v,hp]
     ring
    ·
     have hz:=hc.2.2.1 x.1 (le_of_not_ge hb)
     simp only [Z14,F,h0,h1,rf,rg,ff,gg,hz,zero_div,zero_mul,mul_zero,neg_zero,zero_add]
   have mh:MeasureTheory.MemLp Z14 2 mu :=
    (MeasureTheory.memLp_congr_ae Z12).mpr ((mh0.add (mh1.const_mul X3)).const_mul X2)
   have Zq:(∫ x:ℝ×ℝ,h0 x*h1 x ∂mu)=0:=by
    let Ne:(ℝ×ℝ) ≃ᵐ (ℝ×ℝ):=(MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.neg ℝ)
    have mp:MeasureTheory.MeasurePreserving Ne mu mu :=
     (MeasureTheory.MeasurePreserving.id Z2e).prod (MeasureTheory.Measure.measurePreserving_neg MeasureTheory.volume)
    have ne (x:ℝ×ℝ):Ne x=(x.1,-x.2):=rfl
    have hi:=mp.integral_comp' (fun x:ℝ×ℝ=>h0 x*h1 x)
    have ho:(fun x:ℝ×ℝ=>h0 (Ne x)*h1 (Ne x))=(fun x=>-(h0 x*h1 x)):=by
     funext x
     simp only [ne,h0,h1,Z2u,Al,A,B,neg_div,neg_sq,mul_neg,neg_mul] <;> ring
    rw [ho,MeasureTheory.integral_neg] at hi
    linarith
   have Z1j:MeasureTheory.Integrable Zb mu:=(Z2d mr mH).integrable_sq
   have ie1:MeasureTheory.Integrable e1 mu:=mr2.integrable_sq.mul_prod Zs
   have ie2:MeasureTheory.Integrable e2 mu:=mr.integrable_sq.mul_prod Z2w
   have Z1m:MeasureTheory.Integrable env mu:=by
    apply (ie1.add (ie2.const_mul (2*d^8))).congr
    filter_upwards [] with x
    rfl
   have Z2q:(∫ x:ℝ×ℝ,Zb x ∂mu)=m*(∫ r:ℝ,(rf r)^2 ∂Z2e):=by
    have heq:Zb=(fun x:ℝ×ℝ=>(rf x.1)^2*(H x.2)^2):=by funext x;dsimp only [Zb];ring
    rw [heq]
    dsimp only [mu]
    rw [MeasureTheory.integral_prod_mul (fun r:ℝ=>(rf r)^2) (fun z:ℝ=>(H z)^2),Z1.2.1.2]
    dsimp only [m]
    ring
   have ve1:(∫ x:ℝ×ℝ,e1 x ∂mu)=(∫ r:ℝ,(r2f r)^2 ∂Z2e)*KDV:=by
    dsimp only [e1,mu]
    rw [MeasureTheory.integral_prod_mul (fun r:ℝ=>(r2f r)^2) E,Zt]
   have ve2:(∫ x:ℝ×ℝ,e2 x ∂mu)=(∫ r:ℝ,(rf r)^2 ∂Z2e)*Z:=by
    dsimp only [e2,mu]
    rw [MeasureTheory.integral_prod_mul (fun r:ℝ=>(rf r)^2) (fun z:ℝ=>z^2*(H z)^2),Z2x]
   have Z2s:(∫ x:ℝ×ℝ,env x ∂mu)=(∫ r:ℝ,(r2f r)^2 ∂Z2e)*KDV+
     2*(d^8*(∫ r:ℝ,(rf r)^2 ∂Z2e))*Z:=by
    dsimp only [env]
    rw [MeasureTheory.integral_add ie1 (ie2.const_mul (2*d^8)),MeasureTheory.integral_const_mul,ve1,ve2]
    ring
   have Z2t:(∫ x:ℝ×ℝ,env x ∂mu)≤(C0^2/8)*KDV+(C0^2/32)*Z:=by
    rw [Z2s]
    have hpK:0≤KDV:=by dsimp only [KDV,I0];positivity
    have hpZ:0≤Z:=by dsimp only [Z,I0];positivity
    have hL:=mul_le_mul_of_nonneg_right hJ5 hpK
    have hR:=mul_le_mul_of_nonneg_right hd8 (show 0≤2*Z by positivity)
    linarith only [hL,hR]
   have Zo (a v h R D C W T:ℝ) (hR:0≤R) (hD:0≤D) (hC:0≤C) (hW:0≤W)
     (hv:|v| ≤C) (hh:|h| ≤W) (hdiff:|v-h| ≤R*D)
     (ha:a^2≤1) (ht:1-a^2≤T) :
     |a^2*v^2-h^2| ≤R*(D*(C+W))+T*h^2:=by
    have Z1h:|v+h| ≤C+W:=(abs_add_le _ _).trans (add_le_add hv hh)
    have vd:|v^2-h^2| ≤(R*D)*(C+W):=by
     rw [show v^2-h^2=(v-h)*(v+h) by ring,abs_mul]
     exact mul_le_mul hdiff Z1h (abs_nonneg _) (mul_nonneg hR hD)
    have hA:|a^2| ≤1:=by rw [abs_of_nonneg (sq_nonneg _)];exact ha
    have hT:|a^2-1| ≤T:=by
     rw [abs_of_nonpos (sub_nonpos.mpr ha)]
     simpa only [neg_sub] using ht
    have Z1c:=mul_le_mul hA vd (abs_nonneg _) (by norm_num:(0:ℝ)≤1)
    have Z17:=mul_le_mul_of_nonneg_right hT (sq_nonneg h)
    calc
     |a^2*v^2-h^2| = |a^2*(v^2-h^2)+(a^2-1)*h^2|:=by congr 1 <;> ring
     _ ≤ |a^2*(v^2-h^2)|+|(a^2-1)*h^2|:=abs_add_le _ _
     _ = |a^2| * |v^2-h^2|+|a^2-1| *h^2:=by rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg h)]
     _ ≤ 1*((R*D)*(C+W))+T*h^2:=add_le_add Z1c Z17
     _=_:=by ring
   have Zu:∀ᵐ x:ℝ×ℝ ∂mu,|h0 x^2-Zb x| ≤env x:=by
    filter_upwards [PP] with x hx
    by_cases hb:x.1≤b
    ·
     have vb:=Z2r x.1 x.2 hx.le hb
     have hp:=Z29 x.2
     have hh:=Zo (Al x.2) (Vc x.1 x.2) (H x.2) (x.1^2) (D x.2) (Vs x.2) (W x.2)
      (2*d^8*x.2^2) (sq_nonneg _) hp.1 hp.2.1 hp.2.2.1 vb.2 hp.2.2.2 vb.1 (Z7 x.2) (Z9 x.2)
     have hm:=mul_le_mul_of_nonneg_left hh (sq_nonneg (rf x.1))
     have Z18:|h0 x^2-Zb x|=(rf x.1)^2* |(Al x.2)^2*(Vc x.1 x.2)^2-(H x.2)^2|:=by
      dsimp only [h0,Zb]
      rw [show (rf x.1*Al x.2*Vc x.1 x.2)^2-(rf x.1*H x.2)^2=
       (rf x.1)^2*((Al x.2)^2*(Vc x.1 x.2)^2-(H x.2)^2) by ring,abs_mul,abs_of_nonneg (sq_nonneg _)]
     rw [Z18]
     convert hm using 1
     dsimp only [env,e1,e2,rf,r2f,E]
     ring
    ·
     have hz:=rz x.1 (le_of_not_ge hb)
     simp [h0,Zb,env,e1,e2,hz.1,hz.2.1]
   have hb0:|(∫ x:ℝ×ℝ,h0 x^2 ∂mu)-m*(∫ r:ℝ,(rf r)^2 ∂Z2e)| ≤
     (C0^2/8)*KDV+(C0^2/32)*Z:=by
    have hN:=Z0 mu (fun x:ℝ×ℝ=>h0 x^2) Zb env mh0.integrable_sq Z1j Z1m Zu
    rw [Z2q] at hN
    exact hN.trans Z2t
   have hb1:(∫ x:ℝ×ℝ,h1 x^2 ∂mu)≤(C0^2/8)*KB:=by
    have ip:MeasureTheory.Integrable (fun x:ℝ×ℝ=>(rg x.1)^2*(B x.2*Vs x.2)^2) mu :=
     mg.integrable_sq.mul_prod Zi
    have hle:∀ᵐ x:ℝ×ℝ ∂mu,h1 x^2≤(rg x.1)^2*(B x.2*Vs x.2)^2:=by
     filter_upwards [PP] with x hx
     have hs:=mul_self_le_mul_self (abs_nonneg (h1 x)) (b1 x hx)
     simpa only [sq_abs,← pow_two,mul_pow] using hs
    have hh:=MeasureTheory.integral_mono_ae mh1.integrable_sq ip hle
    have hv:(∫ x:ℝ×ℝ,(rg x.1)^2*(B x.2*Vs x.2)^2 ∂mu)=(∫ r:ℝ,(rg r)^2 ∂Z2e)*KB:=by
     dsimp only [mu]
     rw [MeasureTheory.integral_prod_mul (fun r:ℝ=>(rg r)^2) (fun z:ℝ=>(B z*Vs z)^2),Zj]
    rw [hv] at hh
    exact hh.trans (mul_le_mul_of_nonneg_right hIg (show 0≤KB by dsimp only [KB];positivity))
   have Z2n:(∫ x:ℝ×ℝ,Z14 x^2 ∂mu)=X2^2*
     ((∫ x:ℝ×ℝ,h0 x^2 ∂mu)+(∫ x:ℝ×ℝ,h1 x^2 ∂mu)):=by
    have heq:(fun x:ℝ×ℝ=>Z14 x^2) =ᵐ[mu]
      (fun x=>X2^2*(h0 x^2+h1 x^2)+(2*X2^2*X3)*(h0 x*h1 x)):=by
     filter_upwards [Z12] with x hx
     rw [hx]
     linear_combination X2^2*(h1 x)^2*hs
    have Z1o:MeasureTheory.Integrable (fun x:ℝ×ℝ=>h0 x^2+h1 x^2) mu:=by
     apply (mh0.integrable_sq.add mh1.integrable_sq).congr
     filter_upwards [] with x
     rfl
    have Z1k:=mh0.integrable_mul mh1
    rw [MeasureTheory.integral_congr_ae heq]
    have Z1p:(∫ x:ℝ×ℝ,X2^2*(h0 x^2+h1 x^2)+(2*X2^2*X3)*(h0 x*h1 x) ∂mu)=
      (∫ x:ℝ×ℝ,X2^2*(h0 x^2+h1 x^2) ∂mu)+
      (∫ x:ℝ×ℝ,(2*X2^2*X3)*(h0 x*h1 x) ∂mu):=by
     simpa only [Pi.add_apply,Pi.mul_apply] using
      MeasureTheory.integral_add (Z1o.const_mul (X2^2)) (Z1k.const_mul (2*X2^2*X3))
    rw [Z1p]
    rw [MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul,Zq]
    have he:(∫ x:ℝ×ℝ,h0 x^2+h1 x^2 ∂mu)=
      (∫ x:ℝ×ℝ,h0 x^2 ∂mu)+(∫ x:ℝ×ℝ,h1 x^2 ∂mu) :=
     MeasureTheory.integral_add mh0.integrable_sq mh1.integrable_sq
    rw [he]
    ring
   have Z28:(MeasureTheory.eLpNorm Z14 2 mu).toReal^2=(∫ x:ℝ×ℝ,Z14 x^2 ∂mu):=by
    rw [← MeasureTheory.Lp.norm_toLp Z14 mh]
    calc
     ‖mh.toLp Z14‖^2=inner ℝ (mh.toLp Z14) (mh.toLp Z14):=(real_inner_self_eq_norm_sq _).symm
     _=_:=by
      rw [MeasureTheory.L2.inner_def]
      apply MeasureTheory.integral_congr_ae
      filter_upwards [mh.coeFn_toLp] with x hx
      simp [real_inner_self_eq_norm_sq,Real.norm_eq_abs,hx]
   have Z26:|(MeasureTheory.eLpNorm Z14 2 mu).toReal^2-X2^2*m*(-Real.log d)| ≤X2^2*Ch:=by
    rw [Z28,Z2n]
    have p0:=abs_le.mp hb0
    have p3:=abs_le.mp hI3
    have l3:=mul_le_mul_of_nonneg_left p3.1 hpm.le
    have u3:=mul_le_mul_of_nonneg_left p3.2 hpm.le
    have p1:0≤∫ x:ℝ×ℝ,h1 x^2 ∂mu:=MeasureTheory.integral_nonneg (fun x=>sq_nonneg _)
    have c1p:0≤(C0^2/8)*KB:=by dsimp only [KB];positivity
    have hh:|(∫ x:ℝ×ℝ,h0 x^2 ∂mu)+(∫ x:ℝ×ℝ,h1 x^2 ∂mu)-m*(-Real.log d)| ≤Ch:=by
     apply abs_le.mpr
     dsimp only [Ch,E3]
     constructor <;> linarith only [p0.1,p0.2,l3,u3,p1,hb1,c1p]
    rw [show X2^2*((∫ x:ℝ×ℝ,h0 x^2 ∂mu)+(∫ x:ℝ×ℝ,h1 x^2 ∂mu))-X2^2*m*(-Real.log d)=
     X2^2*((∫ x:ℝ×ℝ,h0 x^2 ∂mu)+(∫ x:ℝ×ℝ,h1 x^2 ∂mu)-m*(-Real.log d)) by ring,abs_mul,abs_of_nonneg (sq_nonneg X2)]
    exact mul_le_mul_of_nonneg_left hh (sq_nonneg X2)
   refine ⟨mh,Z26,?_⟩
   intro hg hS
   have hS1:(1:ℝ)≤-Real.log d:=(le_max_left _ _).trans hS
   have hSC:2*Ch≤m*(-Real.log d):=by
    have hh:=(le_max_right (1:ℝ) (2*Ch/m)).trans hS
    simpa only [mul_comm] using (div_le_iff₀ hpm).1 hh
   have Z1f:0<X2^2*m*(-Real.log d) :=
    mul_pos (mul_pos (sq_pos_of_ne_zero hg) hpm) ((by norm_num:(0:ℝ)<1).trans_le hS1)
   have hb:=(abs_le.mp Z26).1
   have hh:=mul_le_mul_of_nonneg_left hSC (sq_nonneg X2)
   have hsq:0<(MeasureTheory.eLpNorm Z14 2 mu).toReal^2:=by linarith only [Z1f,hb,hh]
   exact lt_of_le_of_ne ENNReal.toReal_nonneg (by intro he;rw [← he] at hsq;norm_num at hsq)
end BRKWorkspace
