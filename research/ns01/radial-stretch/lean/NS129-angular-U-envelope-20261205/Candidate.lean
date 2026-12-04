import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
  let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
  change ∀ rho : ℝ → ℝ, _
  let F0 : ℂ → ℂ := fun w => Complex.exp (w^2)
  let F1 : ℂ → ℂ := fun w => 2*w*F0 w
  let F2 : ℂ → ℂ := fun w => (2+4*w^2)*F0 w
  let F3 : ℂ → ℂ := fun w => (12*w+8*w^3)*F0 w
  let K : (ℂ → ℂ) → ℂ → ℝ → ℝ → ℝ := fun f c s z => (c*f ((s:ℂ)+(z:ℂ)*Complex.I)).re
  let avg : (ℂ → ℂ) → ℂ → ℕ → ℝ → ℝ → ℝ := fun f c n r z =>
   (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*(Real.cos θ)^n*K f c (r*Real.cos θ) z)
  have avgBound (f w : ℝ → ℝ) (C : ℝ) (hc : 0≤C) (hw : ∀ θ : ℝ, |w θ|≤1) (hf : ∀ θ : ℝ, |f θ|≤C) :
   |(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*f θ)|≤2*C := by
   as_aux_lemma =>
    have hi : |∫ θ in (0:ℝ)..Real.pi,w θ*f θ|≤C*Real.pi := by
     have hh := intervalIntegral.norm_integral_le_of_norm_le_const
      (a:=(0:ℝ)) (b:=Real.pi) (C:=C) (f:=fun θ : ℝ => w θ*f θ)
      (fun θ _ => by
       rw [Real.norm_eq_abs,abs_mul]
       exact (mul_le_mul (hw θ) (hf θ) (abs_nonneg _) (by norm_num : (0:ℝ)≤1)).trans_eq (one_mul C))
     simpa only [Real.norm_eq_abs,sub_zero,abs_of_pos Real.pi_pos] using! hh
    calc
     _ = (2/Real.pi)*|∫ θ in (0:ℝ)..Real.pi,w θ*f θ| := by
      rw [abs_mul,abs_of_pos (div_pos (by norm_num : (0:ℝ)<2) Real.pi_pos)]
     _ ≤ (2/Real.pi)*(C*Real.pi) := mul_le_mul_of_nonneg_left hi (by positivity)
     _ = 2*C := by field_simp
  let E : ℝ → ℝ := fun z => 512*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))
  have ep (z : ℝ) : 0≤E z := by dsimp [E];positivity
  have kb (f : ℂ → ℂ) (c : ℂ) (hc : ‖c‖=1) (hb : ∀ s z : ℝ, |s|≤2 → ‖f ((s:ℂ)+(z:ℂ)*Complex.I)‖≤256*(1+z^2)^3*Real.exp (4-z^2))
   (n : ℕ) (hw : ∀ θ : ℝ, |(Real.sin θ)^2*(Real.cos θ)^n|≤1) (r z : ℝ) (hr : |r|≤2) : |avg f c n r z|≤E z := by
   have hf (θ : ℝ) : |K f c (r*Real.cos θ) z|≤256*(1+z^2)^3*Real.exp (4-z^2) := by
    have hs : |r*Real.cos θ|≤2 := by
     rw [abs_mul]
     exact (mul_le_mul_of_nonneg_left (Real.abs_cos_le_one θ) (abs_nonneg r)).trans (by simpa only [mul_one] using hr)
    calc
     _ ≤ ‖c*f (((r*Real.cos θ:ℝ):ℂ)+(z:ℂ)*Complex.I)‖ := Complex.abs_re_le_norm _
     _ = ‖f (((r*Real.cos θ:ℝ):ℂ)+(z:ℂ)*Complex.I)‖ := by rw [norm_mul,hc,one_mul]
     _ ≤ _ := hb _ z hs
   have hh := avgBound (fun θ : ℝ => K f c (r*Real.cos θ) z)
    (fun θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^n)
    (256*(1+z^2)^3*Real.exp (4-z^2)) (by positivity) hw hf
   have he : 2*(256*(1+z^2)^3*Real.exp (4-z^2))=E z := by
    dsimp [E]
    rw [show 4-z^2=4+ -(z^2) by ring,Real.exp_add]
    ring
   exact hh.trans_eq he
  have w0 (θ : ℝ) : |(Real.sin θ)^2*(Real.cos θ)^0|≤1 := by
   simp only [pow_zero,mul_one,abs_of_nonneg (sq_nonneg (Real.sin θ))]
   nlinarith only [Real.sin_sq_add_cos_sq θ,sq_nonneg (Real.cos θ)]
  have w1 (θ : ℝ) : |(Real.sin θ)^2*(Real.cos θ)^1|≤1 := by
   have hh := mul_le_mul (w0 θ) (Real.abs_cos_le_one θ) (abs_nonneg (Real.cos θ)) (by norm_num : (0:ℝ)≤1)
   simpa only [pow_zero,pow_one,mul_one,abs_mul] using hh
  have w2 (θ : ℝ) : |(Real.sin θ)^2*(Real.cos θ)^2|≤1 := by
   have hc : |(Real.cos θ)^2|≤1 := by
    rw [abs_of_nonneg (sq_nonneg (Real.cos θ))]
    nlinarith only [Real.sin_sq_add_cos_sq θ,sq_nonneg (Real.sin θ)]
   have hh := mul_le_mul (w0 θ) hc (abs_nonneg ((Real.cos θ)^2)) (by norm_num : (0:ℝ)≤1)
   simpa only [pow_zero,mul_one,abs_mul] using hh
  have kernel (s z : ℝ) (hs : |s|≤2) :
   ‖F1 ((s:ℂ)+(z:ℂ)*Complex.I)‖≤256*(1+z^2)^3*Real.exp (4-z^2) ∧
   ‖F2 ((s:ℂ)+(z:ℂ)*Complex.I)‖≤256*(1+z^2)^3*Real.exp (4-z^2) ∧
   ‖F3 ((s:ℂ)+(z:ℂ)*Complex.I)‖≤256*(1+z^2)^3*Real.exp (4-z^2) := by
   dsimp only [F1,F2,F3,F0]
   as_aux_lemma =>
    let F0 : ℂ → ℂ := fun w => Complex.exp (w^2)
    let w : ℂ := (s:ℂ)+(z:ℂ)*Complex.I
    let t : ℝ := 1+z^2
    have t1 : 1≤t := by dsimp [t];nlinarith only [sq_nonneg z]
    have t0 : 0≤t := le_trans (by norm_num) t1
    have hz : |z|≤t := by
     apply abs_le.mpr
     constructor <;> dsimp [t] <;> nlinarith [sq_nonneg (z-(1/2:ℝ)),sq_nonneg (z+(1/2:ℝ))]
    have wt : ‖w‖≤3*t := by
     have hh := norm_add_le (s:ℂ) ((z:ℂ)*Complex.I)
     simp only [norm_mul,Complex.norm_real,Complex.norm_I,mul_one,Real.norm_eq_abs] at hh
     dsimp only [w]
     linarith
    have w2 : ‖w‖^2≤9*t^2 := by
     have hh := mul_le_mul wt wt (norm_nonneg w) (by positivity : 0≤3*t)
     nlinarith only [hh]
    have w3 : ‖w‖^3≤27*t^3 := by
     have hh := mul_le_mul w2 wt (norm_nonneg w) (by positivity : 0≤9*t^2)
     nlinarith only [hh]
    have tt : t≤t^2 := by nlinarith only [mul_le_mul_of_nonneg_left t1 t0]
    have ttt : t^2≤t^3 := by nlinarith only [mul_le_mul_of_nonneg_left t1 (sq_nonneg t)]
    have re2 : (w^2).re=s^2-z^2 := by
     dsimp only [w]
     simp only [pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
     ring
    have hse : s^2≤4 := by
     simpa only [sq_abs,show (2:ℝ)^2=4 by norm_num] using
      (sq_le_sq₀ (abs_nonneg s) (by norm_num : (0:ℝ)≤2)).mpr hs
    have ef : ‖F0 w‖≤Real.exp (4-z^2) := by
     dsimp only [F0]
     rw [Complex.norm_exp,re2]
     exact Real.exp_le_exp.mpr (by linarith only [hse])
    have p2 : ‖(2:ℂ)+4*w^2‖≤2+4*‖w‖^2 := by
     calc
      _ ≤ ‖(2:ℂ)‖+‖4*w^2‖ := norm_add_le _ _
      _ = _ := by norm_num [norm_mul,norm_pow]
    have p3 : ‖(12:ℂ)*w+8*w^3‖≤12*‖w‖+8*‖w‖^3 := by
     calc
      _ ≤ ‖(12:ℂ)*w‖+‖8*w^3‖ := norm_add_le _ _
      _ = _ := by norm_num [norm_mul,norm_pow]
    have c1 : 2*‖w‖≤256*t^3 := by nlinarith only [wt,t1,tt,ttt]
    have c2 : ‖(2:ℂ)+4*w^2‖≤256*t^3 := by nlinarith only [p2,w2,t1,tt,ttt]
    have c3 : ‖(12:ℂ)*w+8*w^3‖≤256*t^3 := by nlinarith only [p3,wt,w3,t1,tt,ttt]
    constructor
    · rw [norm_mul,norm_mul]
      rw [show ‖(2:ℂ)‖=(2:ℝ) by norm_num]
      exact mul_le_mul c1 ef (norm_nonneg _) (by positivity)
    constructor
    · rw [norm_mul]
      exact mul_le_mul c2 ef (norm_nonneg _) (by positivity)
    · rw [norm_mul]
      exact mul_le_mul c3 ef (norm_nonneg _) (by positivity)
  have df0 (w : ℂ) : HasDerivAt F0 (F1 w) w := by
   convert ((hasDerivAt_id w).pow 2).cexp using 1 <;> (try (apply funext; intro t)) <;> dsimp [F0,F1] <;> ring
  have df1 (w : ℂ) : HasDerivAt F1 (F2 w) w := by
   convert ((hasDerivAt_id w).const_mul 2).mul (df0 w) using 1 <;> (try (apply funext; intro t)) <;> dsimp [F0,F1,F2] <;> ring
  have df2 (w : ℂ) : HasDerivAt F2 (F3 w) w := by
   convert ((((hasDerivAt_id w).pow 2).const_mul 4).const_add 2).mul (df0 w) using 1 <;> (try (apply funext; intro t)) <;> dsimp [F0,F1,F2,F3] <;> ring
  have sm0 : ContDiff ℝ 1 F0 := ContDiff.cexp (ContDiff.pow contDiff_id 2)
  have sm1 : ContDiff ℝ 1 F1 := ContDiff.mul (ContDiff.mul contDiff_const contDiff_id) sm0
  have sm2 : ContDiff ℝ 1 F2 := ContDiff.mul (ContDiff.add contDiff_const (ContDiff.mul contDiff_const (ContDiff.pow contDiff_id 2))) sm0
  have ks (f g : ℂ → ℂ) (hd : ∀ w : ℂ, HasDerivAt f (g w) w) (c : ℂ) (s z : ℝ) :
   HasDerivAt (fun t : ℝ => K f c t z) (K g c s z) s := by
   have hh := ((hd ((s:ℂ)+(z:ℂ)*Complex.I)).comp (s:ℂ)
     ((hasDerivAt_id (s:ℂ)).add_const ((z:ℂ)*Complex.I))).const_mul c
   simpa only [K,mul_one] using! hh.real_of_complex
  have kz (f g : ℂ → ℂ) (hd : ∀ w : ℂ, HasDerivAt f (g w) w) (c : ℂ) (s z : ℝ) :
   HasDerivAt (fun t : ℝ => K f c s t) (K g (c*Complex.I) s z) z := by
   have ht : HasDerivAt (fun t : ℂ => (s:ℂ)+t*Complex.I) Complex.I (z:ℂ) := by
    simpa only [one_mul,id_eq] using! ((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ)
   have hh := (((hd ((s:ℂ)+(z:ℂ)*Complex.I)).comp (z:ℂ) ht).const_mul c).real_of_complex
   convert hh using 1 <;> dsimp [K] <;> congr 1 <;> ring
  have smoothK (f : ℂ → ℂ) (hf : ContDiff ℝ 1 f) (c : ℂ) :
   ContDiff ℝ 1 (Function.uncurry (K f c)) := by
   have hi : ContDiff ℝ 1 (fun x : ℝ×ℝ => (x.1:ℂ)+(x.2:ℂ)*Complex.I) :=
    ContDiff.add (Complex.ofRealCLM.contDiff.comp contDiff_fst)
     (ContDiff.mul (Complex.ofRealCLM.contDiff.comp contDiff_snd) contDiff_const)
   exact Complex.reCLM.contDiff.comp (ContDiff.mul contDiff_const (hf.comp hi))
  have under (f g : ℝ → ℝ → ℝ) (hf : ContDiff ℝ 1 (Function.uncurry f))
   (hfg : ∀ x θ : ℝ, HasDerivAt (fun t => f t θ) (g x θ) x) (x : ℝ) :
   HasDerivAt (fun t => ∫ θ in (0:ℝ)..Real.pi, f t θ) (∫ θ in (0:ℝ)..Real.pi, g x θ) x := by
   as_aux_lemma =>
    have hd := intervalIntegral.hasFDerivAt_integral_of_contDiffOn
     (μ:=MeasureTheory.volume) (f:=f) (u:=Set.univ) (a:=0) (b:=Real.pi) (x₀:=x) Filter.univ_mem hf.contDiffOn
    have he : (fun θ => fderiv ℝ (fun t => f t θ) x)=fun θ => g x θ • (1:ℝ →L[ℝ] ℝ) := by
     funext θ
     ext t
     simp only [fderiv_eq_deriv_mul,(hfg x θ).deriv,ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,smul_eq_mul]
    rw [he,intervalIntegral.integral_smul_const] at hd
    simpa using! hd.hasDerivAt
  let avgReal : (ℝ → ℝ → ℝ) → ℕ → ℝ → ℝ → ℝ := fun f n r z =>
   (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*(Real.cos θ)^n*f (r*Real.cos θ) z)
  have arr (f g : ℝ → ℝ → ℝ) (hf : ContDiff ℝ 1 (Function.uncurry f))
   (hd : ∀ s z : ℝ, HasDerivAt (fun t : ℝ => f t z) (g s z) s)
   (n : ℕ) (r z : ℝ) : HasDerivAt (fun t : ℝ => avgReal f n t z) (avgReal g (n+1) r z) r := by
    have h1 : ContDiff ℝ 1 (fun x : ℝ×ℝ => x.1) := contDiff_fst
    have h2 : ContDiff ℝ 1 (fun x : ℝ×ℝ => x.2) := contDiff_snd
    have hp : ContDiff ℝ 1 (fun x : ℝ×ℝ => x.1*Real.cos x.2) := by
     simpa only [smul_eq_mul] using! h1.smul h2.cos
    have ca : ContDiff ℝ 1 (fun x : ℝ×ℝ => (x.1*Real.cos x.2,z)) := hp.prodMk contDiff_const
    have cw : ContDiff ℝ 1 (fun x : ℝ×ℝ => (Real.sin x.2)^2*(Real.cos x.2)^n) := by
     simpa only [smul_eq_mul] using! (h2.sin.pow 2).smul (h2.cos.pow n)
    have ci : ContDiff ℝ 1 (Function.uncurry (fun t θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^n*f (t*Real.cos θ) z)) := by
     simpa only [Function.uncurry,Function.comp_def,smul_eq_mul] using! cw.smul (hf.comp ca)
    have di (x θ : ℝ) : HasDerivAt (fun t : ℝ => (Real.sin θ)^2*(Real.cos θ)^n*f (t*Real.cos θ) z)
     ((Real.sin θ)^2*(Real.cos θ)^(n+1)*g (x*Real.cos θ) z) x := by
     have hm : HasDerivAt (fun t : ℝ => t*Real.cos θ) (Real.cos θ) x := by
      simpa only [smul_eq_mul,one_mul,id_eq] using! (hasDerivAt_id x).smul_const (Real.cos θ)
     have hh : HasDerivAt (fun t : ℝ => (Real.sin θ)^2*(Real.cos θ)^n*f (t*Real.cos θ) z)
       ((Real.sin θ)^2*(Real.cos θ)^n*(g (x*Real.cos θ) z*Real.cos θ)) x := by
      simpa only [Pi.smul_apply,smul_eq_mul,Function.comp_def] using! ((hd (x*Real.cos θ) z).comp x hm).const_smul ((Real.sin θ)^2*(Real.cos θ)^n)
     have heq : (Real.sin θ)^2*(Real.cos θ)^n*(g (x*Real.cos θ) z*Real.cos θ)=
       (Real.sin θ)^2*(Real.cos θ)^(n+1)*g (x*Real.cos θ) z := by rw [pow_succ];ring
     rw [heq] at hh
     exact hh
    simpa only [Pi.smul_apply,smul_eq_mul] using! (under
     (fun t θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^n*f (t*Real.cos θ) z)
     (fun t θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^(n+1)*g (t*Real.cos θ) z)
     ci di r).const_smul (2/Real.pi)
  have azz (f g : ℝ → ℝ → ℝ) (hf : ContDiff ℝ 1 (Function.uncurry f))
   (hd : ∀ s z : ℝ, HasDerivAt (f s) (g s z) z)
   (n : ℕ) (r z : ℝ) : HasDerivAt (avgReal f n r) (avgReal g n r z) z := by
    have h1 : ContDiff ℝ 1 (fun x : ℝ×ℝ => x.1) := contDiff_fst
    have h2 : ContDiff ℝ 1 (fun x : ℝ×ℝ => x.2) := contDiff_snd
    have hp : ContDiff ℝ 1 (fun x : ℝ×ℝ => r*Real.cos x.2) := by
     simpa only [smul_eq_mul] using! ContDiff.const_smul r h2.cos
    have ca : ContDiff ℝ 1 (fun x : ℝ×ℝ => (r*Real.cos x.2,x.1)) := hp.prodMk h1
    have cw : ContDiff ℝ 1 (fun x : ℝ×ℝ => (Real.sin x.2)^2*(Real.cos x.2)^n) := by
     simpa only [smul_eq_mul] using! (h2.sin.pow 2).smul (h2.cos.pow n)
    have ci : ContDiff ℝ 1 (Function.uncurry (fun t θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^n*f (r*Real.cos θ) t)) := by
     simpa only [Function.uncurry,Function.comp_def,smul_eq_mul] using! cw.smul (hf.comp ca)
    have di (x θ : ℝ) : HasDerivAt (fun t : ℝ => (Real.sin θ)^2*(Real.cos θ)^n*f (r*Real.cos θ) t)
     ((Real.sin θ)^2*(Real.cos θ)^n*g (r*Real.cos θ) x) x := by
     simpa only [Pi.smul_apply,smul_eq_mul] using! (hd (r*Real.cos θ) x).const_smul ((Real.sin θ)^2*(Real.cos θ)^n)
    simpa only [Pi.smul_apply,smul_eq_mul] using! (under
     (fun t θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^n*f (r*Real.cos θ) t)
     (fun t θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^n*g (r*Real.cos θ) t)
     ci di z).const_smul (2/Real.pi)
  have ar (f g : ℂ → ℂ) (hf : ContDiff ℝ 1 f) (hd : ∀ w : ℂ, HasDerivAt f (g w) w)
   (c : ℂ) (n : ℕ) (r z : ℝ) : HasDerivAt (fun t : ℝ => avg f c n t z) (avg g c (n+1) r z) r := by
   simpa only [avgReal,avg] using! arr (K f c) (K g c) (smoothK f hf c) (ks f g hd c) n r z
  have az (f g : ℂ → ℂ) (hf : ContDiff ℝ 1 f) (hd : ∀ w : ℂ, HasDerivAt f (g w) w)
   (c : ℂ) (n : ℕ) (r z : ℝ) : HasDerivAt (avg f c n r) (avg g (c*Complex.I) n r z) z := by
   simpa only [avgReal,avg] using! azz (K f c) (K g (c*Complex.I)) (smoothK f hf c) (kz f g hd c) n r z
  have PG (n : ℕ) : MeasureTheory.MemLp (fun z : ℝ => z^n*Real.exp (-(z^2))) 2 MeasureTheory.volume := by
   as_aux_lemma =>
    have hc : Continuous (fun z : ℝ => z^n*Real.exp (-(z^2))) :=
     (continuous_id.pow n).mul (Real.continuous_exp.comp ((continuous_id.pow 2).neg))
    apply (MeasureTheory.memLp_two_iff_integrable_sq hc.aestronglyMeasurable).2
    have h := integrable_rpow_mul_exp_neg_mul_sq (b:=2) (by norm_num) (s:=((n*2:ℕ):ℝ))
     (lt_of_lt_of_le (by norm_num : (-1:ℝ)<0) (Nat.cast_nonneg _))
    have hi : MeasureTheory.Integrable (fun z : ℝ => z^(n*2)*Real.exp (-2*z^2)) := by simpa only [Real.rpow_natCast] using h
    convert hi using 1
    ext z
    rw [mul_pow,← pow_mul,pow_two (Real.exp (-(z^2))),← Real.exp_add]
    congr 1 <;> ring
  have me : MeasureTheory.MemLp E 2 MeasureTheory.volume := by
   have he : E=(fun z : ℝ => (512*Real.exp 4)*
     ((z^0*Real.exp (-(z^2)))+3*(z^2*Real.exp (-(z^2)))+3*(z^4*Real.exp (-(z^2)))+(z^6*Real.exp (-(z^2))))) := by
    funext z
    dsimp [E]
    ring
   rw [he]
   simpa only [Pi.add_apply] using! ((((PG 0).add ((PG 2).const_mul 3)).add ((PG 4).const_mul 3)).add (PG 6)).const_mul (512*Real.exp 4)
  intro rho hrho heven hinner houter
  let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
  let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
  let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
  let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
  let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
  let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
  let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
  let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
  change ∃ C : ℝ, 1≤C ∧
   let W : ℝ → ℝ := fun z => 2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))
   (∀ z : ℝ, 0≤W z) ∧ MeasureTheory.MemLp W 2 MeasureTheory.volume ∧
   (∀ r ∈ Set.Icc (0:ℝ) 2, ∀ z : ℝ,
   |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧
   |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z)
  let a := avg F1 Complex.I 0
  let b := avg F2 Complex.I 1
  let c := avg F2 (Complex.I*Complex.I) 0
  let d := avg F3 Complex.I 2
  let e := avg F3 (Complex.I*Complex.I) 1
  let f := avg F3 (Complex.I*Complex.I*Complex.I) 0
  have ye : Y=avg F0 1 0 := by
   funext r z
   dsimp only [Y,avg,K,qker,F0]
   simp only [pow_zero,mul_one,one_mul]
  have yZ (r z : ℝ) : HasDerivAt (Y r) (a r z) z := by
   rw [ye]
   simpa only [one_mul] using! az F0 F1 sm0 df0 1 0 r z
  have aR (r z : ℝ) : HasDerivAt (fun t : ℝ => a t z) (b r z) r := ar F1 F2 sm1 df1 Complex.I 0 r z
  have aZ (r z : ℝ) : HasDerivAt (a r) (c r z) z := az F1 F2 sm1 df1 Complex.I 0 r z
  have bR (r z : ℝ) : HasDerivAt (fun t : ℝ => b t z) (d r z) r := ar F2 F3 sm2 df2 Complex.I 1 r z
  have bZ (r z : ℝ) : HasDerivAt (b r) (e r z) z := az F2 F3 sm2 df2 Complex.I 1 r z
  have cR (r z : ℝ) : HasDerivAt (fun t : ℝ => c t z) (e r z) r := ar F2 F3 sm2 df2 (Complex.I*Complex.I) 0 r z
  have cZ (r z : ℝ) : HasDerivAt (c r) (f r z) z := az F2 F3 sm2 df2 (Complex.I*Complex.I) 0 r z
  have cd : ContDiff ℝ N (deriv rho) := by apply ContDiff.deriv';simpa [N] using hrho
  have cdd : ContDiff ℝ N (deriv (deriv rho)) := by apply ContDiff.deriv';simpa [N] using cd
  have rhD (r : ℝ) : HasDerivAt rho (deriv rho r) r :=
   ((hrho.of_le (by simp [N]) : ContDiff ℝ 1 rho).differentiable_one r).hasDerivAt
  have rhDD (r : ℝ) : HasDerivAt (deriv rho) (deriv (deriv rho) r) r :=
   ((cd.of_le (by simp [N]) : ContDiff ℝ 1 (deriv rho)).differentiable_one r).hasDerivAt
  have ue (r z : ℝ) : U r z= -rho r*a r z := by
   have hh := (yZ r z).const_mul (rho r)
   dsimp only [U,y]
   rw [hh.deriv]
   ring
  have pe (r z : ℝ) : p r z= -(deriv rho r*a r z+rho r*b r z) := by
   have hh : HasDerivAt (fun t : ℝ => U t z) (-(deriv rho r*a r z+rho r*b r z)) r := by
    convert ((rhD r).mul (aR r z)).neg using 1
    funext t
    rw [ue]
    simp only [Pi.neg_apply,Pi.mul_apply,Pi.add_apply]
    ring
   exact hh.deriv
  have qe (r z : ℝ) : q r z= -rho r*c r z := by
   have hh : HasDerivAt (U r) (-rho r*c r z) z := by
    convert ((aZ r z).const_mul (rho r)).neg using 1
    · funext t;rw [ue];simp only [Pi.neg_apply,Pi.mul_apply,Pi.add_apply];ring
    · ring
   exact hh.deriv
  have pre (r z : ℝ) : pr r z= -(deriv (deriv rho) r*a r z+deriv rho r*b r z+
     (deriv rho r*b r z+rho r*d r z)) := by
   have hh : HasDerivAt (fun t : ℝ => p t z) (-(deriv (deriv rho) r*a r z+deriv rho r*b r z+
     (deriv rho r*b r z+rho r*d r z))) r := by
    convert (((rhDD r).mul (aR r z)).add ((rhD r).mul (bR r z))).neg using 1
    funext t
    exact pe t z
   exact hh.deriv
  have pze (r z : ℝ) : pz r z= -(deriv rho r*c r z+rho r*e r z) := by
   have hh : HasDerivAt (p r) (-(deriv rho r*c r z+rho r*e r z)) z := by
    convert (((aZ r z).const_mul (deriv rho r)).add ((bZ r z).const_mul (rho r))).neg using 1
    funext t
    exact pe r t
   exact hh.deriv
  have qre (r z : ℝ) : qr r z= -(deriv rho r*c r z+rho r*e r z) := by
   have hh : HasDerivAt (fun t : ℝ => q t z) (-(deriv rho r*c r z+rho r*e r z)) r := by
    convert ((rhD r).mul (cR r z)).neg using 1
    funext t
    rw [qe]
    simp only [Pi.neg_apply,Pi.mul_apply,Pi.add_apply]
    ring
   exact hh.deriv
  have qze (r z : ℝ) : qz r z= -rho r*f r z := by
   have hh : HasDerivAt (q r) (-rho r*f r z) z := by
    convert ((cZ r z).const_mul (rho r)).neg using 1
    · funext t;rw [qe];simp only [Pi.neg_apply,Pi.mul_apply,Pi.add_apply];ring
    · ring
   exact hh.deriv
  have sc : ContinuousOn (fun r : ℝ => |rho r|+|deriv rho r|+|deriv (deriv rho) r|) (Set.Icc 0 2) :=
   ((hrho.continuous.abs.add cd.continuous.abs).add cdd.continuous.abs).continuousOn
  obtain ⟨rM,hrM,hmax⟩ := isCompact_Icc.exists_isMaxOn (show (Set.Icc (0:ℝ) 2).Nonempty from ⟨0,by constructor <;> norm_num⟩) sc
  let C : ℝ := 1+(|rho rM|+|deriv rho rM|+|deriv (deriv rho) rM|)
  have cp : 1≤C := by
   dsimp only [C]
   linarith only [abs_nonneg (rho rM),abs_nonneg (deriv rho rM),abs_nonneg (deriv (deriv rho) rM)]
  have c0 : 0≤C := le_trans (by norm_num) cp
  have rb (r : ℝ) (hr : r∈Set.Icc (0:ℝ) 2) : |rho r|≤C ∧ |deriv rho r|≤C ∧ |deriv (deriv rho) r|≤C := by
   have hh := hmax hr
   change |rho r|+|deriv rho r|+|deriv (deriv rho) r|≤
    |rho rM|+|deriv rho rM|+|deriv (deriv rho) rM| at hh
   dsimp only [C]
   constructor
   · linarith only [hh,abs_nonneg (deriv rho r),abs_nonneg (deriv (deriv rho) r)]
   constructor
   · linarith only [hh,abs_nonneg (rho r),abs_nonneg (deriv (deriv rho) r)]
   · linarith only [hh,abs_nonneg (rho r),abs_nonneg (deriv rho r)]
  refine ⟨C,cp,?_,?_,?_⟩
  · intro z
    positivity
  · have hh := me.const_mul (4*C)
    convert hh using 1
    funext z
    dsimp [E]
    ring
  · intro r hr z
    have hr' : |r|≤2 := by rw [abs_of_nonneg hr.1];exact hr.2
    have ha := kb F1 Complex.I (by simp) (fun s z hs => (kernel s z hs).1) 0 w0 r z hr'
    have hb := kb F2 Complex.I (by simp) (fun s z hs => (kernel s z hs).2.1) 1 w1 r z hr'
    have hc := kb F2 (Complex.I*Complex.I) (by simp [norm_mul]) (fun s z hs => (kernel s z hs).2.1) 0 w0 r z hr'
    have hd := kb F3 Complex.I (by simp) (fun s z hs => (kernel s z hs).2.2) 2 w2 r z hr'
    have he := kb F3 (Complex.I*Complex.I) (by simp [norm_mul]) (fun s z hs => (kernel s z hs).2.2) 1 w1 r z hr'
    have hf := kb F3 (Complex.I*Complex.I*Complex.I) (by simp [norm_mul]) (fun s z hs => (kernel s z hs).2.2) 0 w0 r z hr'
    have rr := rb r hr
    have mb (v x : ℝ) (hv : |v|≤C) (hx : |x|≤E z) : |v*x|≤C*E z := by
     rw [abs_mul]
     exact mul_le_mul hv hx (abs_nonneg _) c0
    have two (v w : ℝ) (hv : |v|≤C*E z) (hw : |w|≤C*E z) : |v+w|≤4*C*E z := by
     have ht := abs_add_le v w
     linarith only [ht,hv,hw,mul_nonneg c0 (ep z)]
    have four (v w x t : ℝ) (hv : |v|≤C*E z) (hw : |w|≤C*E z)
      (hx : |x|≤C*E z) (ht : |t|≤C*E z) : |v+w+(x+t)|≤4*C*E z := by
     linarith only [abs_add_le (v+w) (x+t),abs_add_le v w,abs_add_le x t,hv,hw,hx,ht]
    have one (v : ℝ) (hv : |v|≤C*E z) : |v|≤4*C*E z := by linarith only [hv,mul_nonneg c0 (ep z)]
    have we : 2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))=4*C*E z := by dsimp [E];ring
    have hp : |p r z|≤4*C*E z := by
     rw [pe,abs_neg]
     exact two _ _ (mb _ _ rr.2.1 ha) (mb _ _ rr.1 hb)
    have hq : |q r z|≤4*C*E z := by
     rw [qe,neg_mul,abs_neg]
     exact one _ (mb _ _ rr.1 hc)
    have hpr : |pr r z|≤4*C*E z := by
     rw [pre,abs_neg]
     exact four _ _ _ _ (mb _ _ rr.2.2 ha) (mb _ _ rr.2.1 hb) (mb _ _ rr.2.1 hb) (mb _ _ rr.1 hd)
    have hpz : |pz r z|≤4*C*E z := by
     rw [pze,abs_neg]
     exact two _ _ (mb _ _ rr.2.1 hc) (mb _ _ rr.1 he)
    have hqr : |qr r z|≤4*C*E z := by
     rw [qre,abs_neg]
     exact two _ _ (mb _ _ rr.2.1 hc) (mb _ _ rr.1 he)
    have hqz : |qz r z|≤4*C*E z := by
     rw [qze,neg_mul,abs_neg]
     exact one _ (mb _ _ rr.1 hf)
    exact ⟨hp.trans_eq we.symm,hq.trans_eq we.symm,hpr.trans_eq we.symm,
      hpz.trans_eq we.symm,hqr.trans_eq we.symm,hqz.trans_eq we.symm⟩
end BRKWorkspace
