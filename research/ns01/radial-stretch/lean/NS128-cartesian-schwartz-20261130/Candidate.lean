import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
   let N:WithTop ℕ∞:=↑(⊤:ℕ∞)
   let q:ℝ→ℝ→ℝ:=fun s z=> (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
   let Y:ℝ→ℝ→ℝ:=fun r z=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)
   let P:ℕ→Polynomial ℂ:=Nat.rec 1 (fun _ A=> A.derivative+Polynomial.C 2*Polynomial.X*A)
   let R:ℝ→ℝ→ℝ:=fun a b=> Real.sqrt (a^2+b^2)
   let YC:ℝ→ℝ→ℝ→ℝ:=fun a b z=> Y (R a b) z
   let L5:(ℝ→ℝ→ℝ)→ℝ→ℝ→ℝ:=fun f r z=> 
   iteratedDeriv 2 (fun t:ℝ=> f t z) r+
   (3/r)*deriv (fun t:ℝ=> f t z) r+iteratedDeriv 2 (f r) z
   change ∀ ρ:ℝ→ℝ,_
   have p0:P 0=1:=rfl
   have ps (n:ℕ):P (n+1)=(P n).derivative+Polynomial.C 2*Polynomial.X*(P n):=rfl
   let E:ℕ→ℂ→ℂ:=fun n w=> (P n).eval w*Complex.exp (w^2)
   have Dp1 (A:Polynomial ℂ) (w:ℂ):
     HasDerivAt (fun v:ℂ=> A.eval v*Complex.exp (v^2))
      ((A.derivative+Polynomial.C 2*Polynomial.X*A).eval w*Complex.exp (w^2)) w:=by
    as_aux_lemma=> 
     have he:HasDerivAt (fun v:ℂ=> Complex.exp (v^2))
       (Complex.exp (w^2)*(2*w)) w:=by
      simpa only[Pi.pow_apply,id_eq,Nat.reduceSub,pow_one,mul_one] using! ((hasDerivAt_id w).pow 2).cexp
     apply ((A.hasDerivAt w).mul he).congr_deriv
     simp only[Polynomial.eval_add,Polynomial.eval_mul,Polynomial.eval_C,Polynomial.eval_X]
     ring
   have dE (n:ℕ) (w:ℂ):HasDerivAt (E n) (E (n+1) w) w:=by
    simpa only[E,ps] using! Dp1 (P n) w
   have RS0:∀ n:ℕ,∀ c:ℂ,∀ s z:ℝ,
     HasDerivAt (fun t:ℝ=> (c*E n ((t:ℂ)+(z:ℂ)*Complex.I)).re)
      (c*E (n+1) ((s:ℂ)+(z:ℂ)*Complex.I)).re s:=by
    intro n c s z
    have hl:HasDerivAt (fun t:ℂ=> t+(z:ℂ)*Complex.I) 1 (s:ℂ):=
     (hasDerivAt_id (s:ℂ)).add_const _
    have hh:=HasDerivAt.comp (𝕜:=ℂ) (𝕜':=ℂ) (h₂:=E n)
     (h:=fun t:ℂ=> t+(z:ℂ)*Complex.I) (s:ℂ)
     (dE n ((s:ℂ)+(z:ℂ)*Complex.I)) hl
    simpa only[Function.comp_def,mul_one] using! (hh.const_mul c).real_of_complex
   have RZ0:∀ n:ℕ,∀ c:ℂ,∀ s z:ℝ,
     HasDerivAt (fun t:ℝ=> (c*E n ((s:ℂ)+(t:ℂ)*Complex.I)).re)
      ((c*Complex.I)*E (n+1) ((s:ℂ)+(z:ℂ)*Complex.I)).re z:=by
    intro n c s z
    have hl:HasDerivAt (fun t:ℂ=> (s:ℂ)+t*Complex.I) Complex.I (z:ℂ):=by
     simpa only[one_mul,id_eq] using! ((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ)
    have hh:=HasDerivAt.comp (𝕜:=ℂ) (𝕜':=ℂ) (h₂:=E n)
     (h:=fun t:ℂ=> (s:ℂ)+t*Complex.I) (z:ℂ)
     (dE n ((s:ℂ)+(z:ℂ)*Complex.I)) hl
    have he:c*(E (n+1) ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I)=
      (c*Complex.I)*E (n+1) ((s:ℂ)+(z:ℂ)*Complex.I):=by ring
    have hd:=hh.const_mul c
    rw[he] at hd
    simpa only[Function.comp_def] using! hd.real_of_complex
   let K:ℕ→ℕ→ℝ→ℝ→ℝ:=fun i j s z=> 
   (Complex.I^j*E (i+j) ((s:ℂ)+(z:ℂ)*Complex.I)).re
   have mixed (i j:ℕ) (s z:ℝ):K i j s z=
   (Complex.I^j*E (i+j) ((s:ℂ)+(z:ℂ)*Complex.I)).re:=rfl
   have Pb0:∀ A:Polynomial ℂ,∀ R:ℝ,0≤R→
     ∃ C:ℝ,0 < C∧∃ d:ℕ,∀ s z:ℝ,|s|≤R→
      ‖A.eval ((s:ℂ)+(z:ℂ)*Complex.I)‖≤C*(1+|z|)^d:=by
    as_aux_lemma=> 
     intro A
     induction A using Polynomial.induction_on' with
     | monomial n c=> 
      intro R hR
      refine ⟨(‖c‖+1)*(1+R)^n,by positivity,n,?_⟩
      intro s z hs
      have hw:‖(s:ℂ)+(z:ℂ)*Complex.I‖≤(1+R)*(1+|z|):=by
       calc
        _≤‖(s:ℂ)‖+‖(z:ℂ)*Complex.I‖:=norm_add_le _ _
        _=|s|+|z|:=by simp
        _≤_:=by nlinarith only[hs,mul_nonneg hR (abs_nonneg z)]
      simp only[Polynomial.eval_monomial,norm_mul,norm_pow]
      calc
       _≤(‖c‖+1)*((1+R)*(1+|z|))^n:=by
        exact mul_le_mul (by linarith only[norm_nonneg c])
         (pow_le_pow_left₀ (norm_nonneg _) hw n) (pow_nonneg (norm_nonneg _) n) (by positivity)
       _=_:=by rw[mul_pow]; ring
     | add A B hA hB=> 
      intro R hR
      obtain ⟨C,hC,d,ha⟩:=hA R hR
      obtain ⟨K,hK,e,hb⟩:=hB R hR
      refine ⟨C+K,add_pos hC hK,d+e,?_⟩
      intro s z hs
      have ht:(1:ℝ)≤1+|z|:=by linarith only[abs_nonneg z]
      have hd:(1+|z|)^d≤(1+|z|)^(d+e):=pow_le_pow_right₀ ht (Nat.le_add_right d e)
      have he:(1+|z|)^e≤(1+|z|)^(d+e):=pow_le_pow_right₀ ht (Nat.le_add_left e d)
      calc
       _≤‖A.eval ((s:ℂ)+(z:ℂ)*Complex.I)‖+‖B.eval ((s:ℂ)+(z:ℂ)*Complex.I)‖:=by
        rw[Polynomial.eval_add]; exact norm_add_le _ _
       _≤C*(1+|z|)^d+K*(1+|z|)^e:=add_le_add (ha s z hs) (hb s z hs)
       _≤C*(1+|z|)^(d+e)+K*(1+|z|)^(d+e):=
        add_le_add (mul_le_mul_of_nonneg_left hd hC.le) (mul_le_mul_of_nonneg_left he hK.le)
       _=_:=by ring
   have Ga0:∀ k:ℕ,∃ B:ℝ,0 < B∧∀ z:ℝ,
     (1+|z|)^k*Real.exp (-(z^2))≤B*Real.exp (-(z^2)/2):=by
    as_aux_lemma=> 
     intro k
     refine ⟨4^k*(k.factorial:ℝ)*Real.exp (1/2),by positivity,?_⟩
     intro z
     let x:ℝ:=(1+z^2)/2
     have hx:0≤x:=by dsimp[x]; positivity
     have ht:1+|z|≤4*x:=by
      dsimp[x]
      nlinarith only[sq_nonneg (|z|-1),sq_abs z,sq_nonneg z]
     have hf:(0:ℝ)<(k.factorial:ℝ):=by exact_mod_cast Nat.factorial_pos k
     have hp:x^k≤Real.exp x*(k.factorial:ℝ):=
      (div_le_iff₀ hf).mp (Real.pow_div_factorial_le_exp x hx k)
     have he:Real.exp x*Real.exp (-(z^2))=Real.exp (1/2)*Real.exp (-(z^2)/2):=by
      rw[← Real.exp_add,← Real.exp_add]
      congr 1
      dsimp[x]
      ring
     calc
      _≤(4*x)^k*Real.exp (-(z^2)):=
       mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) ht k) (Real.exp_pos _).le
      _=4^k*x^k*Real.exp (-(z^2)):=by rw[mul_pow]
      _≤4^k*(Real.exp x*(k.factorial:ℝ))*Real.exp (-(z^2)):=
       mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hp (by positivity)) (Real.exp_pos _).le
      _=4^k*(k.factorial:ℝ)*(Real.exp x*Real.exp (-(z^2))):=by ring
      _=_:=by rw[he]; ring
   have NE0 (n:ℕ) (s z:ℝ):‖E n ((s:ℂ)+(z:ℂ)*Complex.I)‖=
     ‖(P n).eval ((s:ℂ)+(z:ℂ)*Complex.I)‖*Real.exp (s^2-z^2):=by
    have hr:(((s:ℂ)+(z:ℂ)*Complex.I)^2).re=s^2-z^2:=by
     simp only[pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
      Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
     ring
    simp only[E,norm_mul,Complex.norm_exp,hr]
   have Kw0:∀ i j k:ℕ,∀ R:ℝ,0≤R→∃ C:ℝ,0 < C∧
     ∀ s z:ℝ,|s|≤R→
     (1+|z|)^k*|K i j s z|≤C*Real.exp (-(z^2)/2):=by
    intro i j k R hR
    obtain ⟨C,hC,d,hpoly⟩:=Pb0 (P (i+j)) R hR
    obtain ⟨B,hB,hgauss⟩:=Ga0 (k+d)
    refine ⟨C*Real.exp (R^2)*B,by positivity,?_⟩
    intro s z hs
    have hr:s^2≤R^2:=by nlinarith only[(abs_le.mp hs).1,(abs_le.mp hs).2,sq_abs s]
    have hd:|K i j s z|≤C*(1+|z|)^d*Real.exp (R^2-z^2):=by
     calc
      _≤‖Complex.I^j*E (i+j) ((s:ℂ)+(z:ℂ)*Complex.I)‖:=by rw[mixed]; exact Complex.abs_re_le_norm _
      _=‖E (i+j) ((s:ℂ)+(z:ℂ)*Complex.I)‖:=by simp only[norm_mul,norm_pow,Complex.norm_I,one_pow,one_mul]
      _=_:=NE0 _ _ _
      _≤_:=mul_le_mul (hpoly s z hs) (Real.exp_le_exp.mpr (sub_le_sub_right hr (z^2)))
       (Real.exp_pos _).le (by positivity)
    have he:Real.exp (R^2-z^2)=Real.exp (R^2)*Real.exp (-(z^2)):=by
     simpa only[sub_eq_add_neg] using (Real.exp_add (R^2) (-(z^2)))
    calc
     _≤(1+|z|)^k*(C*(1+|z|)^d*Real.exp (R^2-z^2)):=
      mul_le_mul_of_nonneg_left hd (by positivity)
     _=C*Real.exp (R^2)*((1+|z|)^(k+d)*Real.exp (-(z^2))):=by rw[he,pow_add]; ring
     _≤C*Real.exp (R^2)*(B*Real.exp (-(z^2)/2)):=
      mul_le_mul_of_nonneg_left (hgauss z) (by positivity)
     _=_:=by ring
   let M:ℕ→ℕ→ℕ→ℝ→ℝ→ℝ→ℝ:=fun p v j a b z=> 
   (2/Real.pi)*(∫ t in (0:ℝ)..1,t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,
    (Real.cos θ)^p*(Real.sin θ)^v*K (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z))
   let A:ℕ→ℕ→ℝ→ℝ→ℝ:=fun i j r z=> 
   (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*(Real.cos θ)^i*K i j (r*Real.cos θ) z)
   have under (l u:ℝ) (f g:ℝ→ℝ→ℝ)
     (hf:ContDiff ℝ 1 (Function.uncurry f))
     (hfg:∀ x θ:ℝ,HasDerivAt (fun t=> f t θ) (g x θ) x)
     (x:ℝ):HasDerivAt (fun t=> ∫ θ in l..u,f t θ) (∫ θ in l..u,g x θ) x:=by
    as_aux_lemma=> 
     have hd:=intervalIntegral.hasFDerivAt_integral_of_contDiffOn
      (μ:=MeasureTheory.volume) (f:=f) (u:=Set.univ)
      (a:=l) (b:=u) (x₀:=x) Filter.univ_mem hf.contDiffOn
     have he:(fun θ=> fderiv ℝ (fun t=> f t θ) x)=
       fun θ=> g x θ •(1:ℝ→L[ℝ] ℝ):=by
      funext θ
      ext t
      simp only[fderiv_eq_deriv_mul,(hfg x θ).deriv,
       ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,smul_eq_mul]
     rw[he,intervalIntegral.integral_smul_const] at hd
     simpa using! hd.hasDerivAt
   have under2 (f g:ℝ→ℝ→ℝ→ℝ)
     (hf:ContDiff ℝ 1 (fun x:(ℝ×ℝ)×ℝ=> f x.1.1 x.1.2 x.2))
     (hfg:∀ x t θ:ℝ,HasDerivAt (fun v=> f v t θ) (g x t θ) x)
     (x:ℝ):HasDerivAt
     (fun v=> ∫ t in (0:ℝ)..1,∫ θ in (0:ℝ)..Real.pi,f v t θ)
     (∫ t in (0:ℝ)..1,∫ θ in (0:ℝ)..Real.pi,g x t θ) x:=by
    as_aux_lemma=> 
     have ci:ContDiff ℝ 1 (fun p:ℝ×ℝ=> ∫ θ in (0:ℝ)..Real.pi,f p.1 p.2 θ):=
      hf.parametric_intervalIntegral (μ:=MeasureTheory.volume) (a:=(0:ℝ)) (b:=Real.pi)
     exact under 0 1 (fun v t=> ∫ θ in (0:ℝ)..Real.pi,f v t θ)
      (fun v t=> ∫ θ in (0:ℝ)..Real.pi,g v t θ) ci
      (fun v t=> by
       have hc:ContDiff ℝ 1 (Function.uncurry (fun a θ:ℝ=> f a t θ)):=by
        have hm:ContDiff ℝ 1 (fun p:ℝ×ℝ=> ((p.1,t),p.2)):=by fun_prop
        exact hf.comp hm
       exact under 0 Real.pi _ _ hc (fun a θ=> hfg a t θ) v) x
   have SE0 (n:ℕ):ContDiff ℂ N (E n):=by
    have cp:ContDiff ℂ N (fun w:ℂ=> (P n).eval w):=by
     simpa only[Polynomial.coe_aeval_eq_eval] using! (P n).contDiff_aeval (𝕜:=ℂ) N
    exact cp.mul (Complex.contDiff_exp.comp (contDiff_id.pow 2))
   have KD0 (i j:ℕ):ContDiff ℝ N (Function.uncurry (K i j)):=by
    have co1:ContDiff ℝ N (fun x:ℝ×ℝ=> (x.1:ℂ)):=Complex.ofRealCLM.contDiff.comp contDiff_fst
    have co2:ContDiff ℝ N (fun x:ℝ×ℝ=> (x.2:ℂ)):=Complex.ofRealCLM.contDiff.comp contDiff_snd
    have cw:ContDiff ℝ N (fun x:ℝ×ℝ=> (x.1:ℂ)+(x.2:ℂ)*Complex.I):=
     co1.add (co2.mul (contDiff_const (c:=Complex.I)))
    have ce:ContDiff ℝ N (E (i+j)):=(SE0 (i+j)).restrict_scalars ℝ
    have hc:=Complex.reCLM.contDiff.comp
     ((contDiff_const (c:=Complex.I^j)).mul (ce.comp cw))
    simpa only[K,Function.uncurry,Function.comp_def] using! hc
   have dsD (i j:ℕ) (s z:ℝ):HasDerivAt (fun t:ℝ=> K i j t z) (K (i+1) j s z) s:=by
    have he:(i+1)+j=i+j+1:=by omega
    simpa only[K,he] using! RS0 (i+j) (Complex.I^j) s z
   have dzD (i j:ℕ) (s z:ℝ):HasDerivAt (K i j s) (K i (j+1) s z) z:=by
    simpa only[K,Nat.add_succ,pow_succ,mul_assoc] using! RZ0 (i+j) (Complex.I^j) s z
   have d00 (s z:ℝ):K 0 0 s z=q s z:=by simp[K,E,p0,q]
   have a00 (r z:ℝ):A 0 0 r z=Y r z:=by simp only[A,Y,d00,pow_zero,mul_one]
   have Ai0 (i:ℕ) (f:ℝ×ℝ→ℝ) (hf:ContDiff ℝ N f):
     ContDiff ℝ N (fun p:(ℝ×ℝ)×ℝ=> 
      (Real.sin p.2)^2*(Real.cos p.2)^i*f (p.1.1*Real.cos p.2,p.1.2)):=by
    as_aux_lemma=> 
     have hm:ContDiff ℝ N (fun p:(ℝ×ℝ)×ℝ=> (p.1.1*Real.cos p.2,p.1.2)):=by fun_prop
     have hw:ContDiff ℝ N (fun p:(ℝ×ℝ)×ℝ=> (Real.sin p.2)^2*(Real.cos p.2)^i):=by fun_prop
     exact hw.mul (hf.comp hm)
   have Di0 (p v:ℕ) (f:ℝ×ℝ→ℝ) (hf:ContDiff ℝ N f):
     ContDiff ℝ N (fun x:(((ℝ×ℝ)×ℝ)×ℝ)×ℝ=> 
      x.1.2^(p+v+1)*((Real.cos x.2)^p*(Real.sin x.2)^v*
      f (x.1.2*(x.1.1.1.1*Real.cos x.2+x.1.1.1.2*Real.sin x.2),x.1.1.2))):=by
    as_aux_lemma=> 
     have hm:ContDiff ℝ N (fun x:(((ℝ×ℝ)×ℝ)×ℝ)×ℝ=> 
      (x.1.2*(x.1.1.1.1*Real.cos x.2+x.1.1.1.2*Real.sin x.2),x.1.1.2)):=by fun_prop
     have hw:ContDiff ℝ N (fun x:(((ℝ×ℝ)×ℝ)×ℝ)×ℝ=> 
      x.1.2^(p+v+1)*((Real.cos x.2)^p*(Real.sin x.2)^v)):=by fun_prop
     simpa only[mul_assoc] using! hw.mul (hf.comp hm)
   have cA (i j:ℕ):ContDiff ℝ N (Function.uncurry (A i j)):=by
    have hi:=(Ai0 i _ (KD0 i j)).parametric_intervalIntegral
     (μ:=MeasureTheory.volume) (a:=(0:ℝ)) (b:=Real.pi)
    exact (contDiff_const (c:=2/Real.pi)).mul hi
   have cG (p v j:ℕ):ContDiff ℝ N (fun x:(ℝ×ℝ)×ℝ=> M p v j x.1.1 x.1.2 x.2):=by
    have hi:=(Di0 p v _ (KD0 (p+v) j)).parametric_intervalIntegral
     (μ:=MeasureTheory.volume) (a:=(0:ℝ)) (b:=Real.pi)
    have ho:=hi.parametric_intervalIntegral
     (μ:=MeasureTheory.volume) (a:=(0:ℝ)) (b:=(1:ℝ))
    have he:(fun x:((ℝ×ℝ)×ℝ)×ℝ=> ∫ θ in (0:ℝ)..Real.pi,
      x.2^(p+v+1)*((Real.cos θ)^p*(Real.sin θ)^v*
      K (p+v) j (x.2*(x.1.1.1*Real.cos θ+x.1.1.2*Real.sin θ)) x.1.2))=
     (fun x:((ℝ×ℝ)×ℝ)×ℝ=> x.2^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,
      (Real.cos θ)^p*(Real.sin θ)^v*K (p+v) j
      (x.2*(x.1.1.1*Real.cos θ+x.1.1.2*Real.sin θ)) x.1.2)):=by
     funext x
     exact intervalIntegral.integral_const_mul _ _
    dsimp only[Function.uncurry] at ho
    simp_rw[intervalIntegral.integral_const_mul] at ho
    exact (contDiff_const (c:=2/Real.pi)).mul ho
   have drA (i j:ℕ) (r z:ℝ):HasDerivAt (fun x:ℝ=> A i j x z) (A (i+1) j r z) r:=by
    dsimp only[A]
    as_aux_lemma=> 
     have hc:=Ai0 i _ (KD0 i j)
     have hm:ContDiff ℝ N (fun x:ℝ×ℝ=> ((x.1,z),x.2)):=by fun_prop
     have hf:ContDiff ℝ 1 (Function.uncurry (fun x θ:ℝ=> 
      (Real.sin θ)^2*(Real.cos θ)^i*K i j (x*Real.cos θ) z)):=
      (hc.comp hm).of_le (by simp[N])
     have hd:=under 0 Real.pi _
      (fun x θ=> (Real.sin θ)^2*(Real.cos θ)^(i+1)*K (i+1) j (x*Real.cos θ) z)
      hf (fun x θ=> by
       have harg:HasDerivAt (fun x:ℝ=> x*Real.cos θ) (Real.cos θ) x:=
        by simpa using (hasDerivAt_id x).mul_const (Real.cos θ)
       have h:=HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=fun s:ℝ=> K i j s z)
        (h:=fun x:ℝ=> x*Real.cos θ) x (dsD i j (x*Real.cos θ) z) harg
       apply (h.const_mul ((Real.sin θ)^2*(Real.cos θ)^i)).congr_deriv
       simp only[pow_succ]
       ring) r
     exact hd.const_mul (2/Real.pi)
   have dzA (i j:ℕ) (r z:ℝ):HasDerivAt (A i j r) (A i (j+1) r z) z:=by
    dsimp only[A]
    as_aux_lemma=> 
     have hc:=Ai0 i _ (KD0 i j)
     have hm:ContDiff ℝ N (fun x:ℝ×ℝ=> ((r,x.1),x.2)):=by fun_prop
     have hf:ContDiff ℝ 1 (Function.uncurry (fun x θ:ℝ=> 
      (Real.sin θ)^2*(Real.cos θ)^i*K i j (r*Real.cos θ) x)):=
      (hc.comp hm).of_le (by simp[N])
     have hd:=under 0 Real.pi _ _ hf (fun x θ=> 
      (dzD i j (r*Real.cos θ) x).const_mul ((Real.sin θ)^2*(Real.cos θ)^i)) z
     exact hd.const_mul (2/Real.pi)
   have gflat (p v j:ℕ) (a b z:ℝ):M p v j a b z=
     (2/Real.pi)*(∫ t in (0:ℝ)..1,∫ θ in (0:ℝ)..Real.pi,
      t^(p+v+1)*((Real.cos θ)^p*(Real.sin θ)^v*
      K (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z)):=by
    dsimp only[M]
    congr 1
    apply intervalIntegral.integral_congr
    intro t _
    exact (intervalIntegral.integral_const_mul _ _).symm
   have daG (p v j:ℕ) (a b z:ℝ):
     HasDerivAt (fun x:ℝ=> M p v j x b z) (M (p+1) v j a b z) a:=by
    simp only[gflat]
    as_aux_lemma=> 
     have hc:=Di0 p v _ (KD0 (p+v) j)
     have hm:ContDiff ℝ N (fun x:(ℝ×ℝ)×ℝ=> ((((x.1.1,b),z),x.1.2),x.2)):=by fun_prop
     have hf:ContDiff ℝ 1 (fun x:(ℝ×ℝ)×ℝ=> 
       x.1.2^(p+v+1)*((Real.cos x.2)^p*(Real.sin x.2)^v*
       K (p+v) j (x.1.2*(x.1.1*Real.cos x.2+b*Real.sin x.2)) z)):=
      (hc.comp hm).of_le (by simp[N])
     have hd:=under2 _
      (fun x t θ=> t^((p+1)+v+1)*((Real.cos θ)^(p+1)*(Real.sin θ)^v*
       K ((p+1)+v) j (t*(x*Real.cos θ+b*Real.sin θ)) z)) hf
      (fun x t θ=> by
       have harg:HasDerivAt (fun x:ℝ=> t*(x*Real.cos θ+b*Real.sin θ)) (t*Real.cos θ) x:=by
        simpa only[one_mul,mul_comm] using!
         (((hasDerivAt_id x).mul_const (Real.cos θ)).add_const (b*Real.sin θ)).const_mul t
       have hc:=HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=fun s:ℝ=> K (p+v) j s z)
        (h:=fun x:ℝ=> t*(x*Real.cos θ+b*Real.sin θ)) x
        (dsD (p+v) j (t*(x*Real.cos θ+b*Real.sin θ)) z) harg
       have h:=(hc.const_mul ((Real.cos θ)^p*(Real.sin θ)^v)).const_mul (t^(p+v+1))
       have he:(p+1)+v=p+v+1:=by omega
       rw[he]
       apply h.congr_deriv
       simp only[pow_succ]
       ring) a
     exact hd.const_mul (2/Real.pi)
   have dbG (p v j:ℕ) (a b z:ℝ):
     HasDerivAt (fun y:ℝ=> M p v j a y z) (M p (v+1) j a b z) b:=by
    simp only[gflat]
    as_aux_lemma=> 
     have hc:=Di0 p v _ (KD0 (p+v) j)
     have hm:ContDiff ℝ N (fun x:(ℝ×ℝ)×ℝ=> ((((a,x.1.1),z),x.1.2),x.2)):=by fun_prop
     have hf:ContDiff ℝ 1 (fun x:(ℝ×ℝ)×ℝ=> 
       x.1.2^(p+v+1)*((Real.cos x.2)^p*(Real.sin x.2)^v*
       K (p+v) j (x.1.2*(a*Real.cos x.2+x.1.1*Real.sin x.2)) z)):=
      (hc.comp hm).of_le (by simp[N])
     have hd:=under2 _
      (fun y t θ=> t^(p+(v+1)+1)*((Real.cos θ)^p*(Real.sin θ)^(v+1)*
       K (p+(v+1)) j (t*(a*Real.cos θ+y*Real.sin θ)) z)) hf
      (fun y t θ=> by
       have harg:HasDerivAt (fun y:ℝ=> t*(a*Real.cos θ+y*Real.sin θ)) (t*Real.sin θ) y:=by
        simpa only[one_mul,mul_comm] using!
         (((hasDerivAt_id y).mul_const (Real.sin θ)).const_add (a*Real.cos θ)).const_mul t
       have hc:=HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=fun s:ℝ=> K (p+v) j s z)
        (h:=fun y:ℝ=> t*(a*Real.cos θ+y*Real.sin θ)) y
        (dsD (p+v) j (t*(a*Real.cos θ+y*Real.sin θ)) z) harg
       have h:=(hc.const_mul ((Real.cos θ)^p*(Real.sin θ)^v)).const_mul (t^(p+v+1))
       rw[show p+(v+1)=p+v+1 by omega]
       apply h.congr_deriv
       simp only[pow_succ]
       ring) b
     exact hd.const_mul (2/Real.pi)
   have dzG (p v j:ℕ) (a b z:ℝ):
     HasDerivAt (M p v j a b) (M p v (j+1) a b z) z:=by
    rw[show M p v j a b=(fun z:ℝ=> (2/Real.pi)*
      (∫ t in (0:ℝ)..1,∫ θ in (0:ℝ)..Real.pi,
      t^(p+v+1)*((Real.cos θ)^p*(Real.sin θ)^v*
      K (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z))) from
     funext (fun z=> gflat p v j a b z)]
    simp only[gflat]
    as_aux_lemma=> 
     have hc:=Di0 p v _ (KD0 (p+v) j)
     have hm:ContDiff ℝ N (fun x:(ℝ×ℝ)×ℝ=> ((((a,b),x.1.1),x.1.2),x.2)):=by fun_prop
     have hf:ContDiff ℝ 1 (fun x:(ℝ×ℝ)×ℝ=> 
       x.1.2^(p+v+1)*((Real.cos x.2)^p*(Real.sin x.2)^v*
       K (p+v) j (x.1.2*(a*Real.cos x.2+b*Real.sin x.2)) x.1.1)):=
      (hc.comp hm).of_le (by simp[N])
     have hd:=under2 _ _ hf (fun x t θ=> 
      ((dzD (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) x).const_mul
       ((Real.cos θ)^p*(Real.sin θ)^v)).const_mul (t^(p+v+1))) z
     exact hd.const_mul (2/Real.pi)
   have Rl0:∀ f:ℝ→ℝ,ContDiff ℝ 1 f→∀ r:ℝ,
     (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*f (r*Real.cos θ))=
     (2/Real.pi)*(∫ t in (0:ℝ)..1,t*(∫ θ in (0:ℝ)..Real.pi,
      f ((r*t)*Real.cos θ))):=by
    as_aux_lemma=> 
     intro f hf
     let Z:ℝ→ℝ:=fun r=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
      (Real.sin θ)^2*f (r*Real.cos θ))
     let I:ℝ→ℝ:=fun r=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
      (Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ))
     let K:ℝ→ℝ:=fun r=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
      f (r*Real.cos θ))
     have cf:Continuous f:=hf.continuous
     have cdf:Continuous (deriv f):=hf.continuous_deriv_one
     have df (x:ℝ):HasDerivAt f (deriv f x) x:=
      (hf.differentiable (by norm_num) x).hasDerivAt
     have hm (x c:ℝ):HasDerivAt (fun t:ℝ=> t*c) c x:=by
      convert (hasDerivAt_id x).mul_const c using 1 <;>
       (try ext t)<;>(try simp only[id_eq])<;> ring
     have dZ (r:ℝ):HasDerivAt Z (I r) r:=by
      have hc:ContDiff ℝ 1 (Function.uncurry (fun r θ:ℝ=> 
        (Real.sin θ)^2*f (r*Real.cos θ))):=by
       try dsimp only[Function.uncurry]
       fun_prop
      have dh (r θ:ℝ):HasDerivAt (fun t:ℝ=> (Real.sin θ)^2*f (t*Real.cos θ))
        ((Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) r:=by
       have hd:=HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=f)
        (h:=fun t:ℝ=> t*Real.cos θ) r (df (r*Real.cos θ)) (hm r (Real.cos θ))
       convert hd.const_mul ((Real.sin θ)^2) using 1 <;>(try ext t)<;>
        (try simp only[Function.comp_def,Pi.mul_apply,id_eq])<;> ring
      have hh:=under 0 Real.pi
       (fun r θ:ℝ=> (Real.sin θ)^2*f (r*Real.cos θ))
       (fun r θ:ℝ=> (Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) hc dh r
      exact hh.const_mul (2/Real.pi)
     have euler (r:ℝ):2*Z r+r*I r=K r:=by
      let A:ℝ→ℝ:=fun θ=> f (r*Real.cos θ)
      let B:ℝ→ℝ:=fun θ=> (Real.sin θ)^2*f (r*Real.cos θ)
      let C:ℝ→ℝ:=fun θ=> (Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)
      have cA:Continuous A:=by dsimp[A]; fun_prop
      have cB:Continuous B:=by dsimp[B]; fun_prop
      have cC:Continuous C:=by dsimp[C]; fun_prop
      have hd (θ:ℝ):HasDerivAt (fun s:ℝ=> Real.sin s*Real.cos s*f (r*Real.cos s))
        (((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
         r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) θ:=by
       have hg:HasDerivAt (fun s:ℝ=> r*Real.cos s) (-r*Real.sin θ) θ:=by
        convert (Real.hasDerivAt_cos θ).const_mul r using 1 <;> ring
       have hq:=HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=f)
        (h:=fun s:ℝ=> r*Real.cos s) θ (df (r*Real.cos θ)) hg
       convert (((Real.hasDerivAt_sin θ).mul (Real.hasDerivAt_cos θ)).mul hq) using 1 <;>
        (try ext t)<;>(try simp only[Function.comp_def,Pi.mul_apply,id_eq])<;> ring
      have hp (θ:ℝ):((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
        r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)=A θ-2*B θ-r*C θ:=by
       dsimp[A,B,C]
       rw[show (Real.cos θ)^2=1-(Real.sin θ)^2 by nlinarith[Real.sin_sq_add_cos_sq θ]]
       ring
      have cD:Continuous (fun θ=> ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
        r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)):=by fun_prop
      have hh:=intervalIntegral.integral_eq_sub_of_hasDerivAt (fun θ _=> hd θ)
       (a:=(0:ℝ)) (b:=Real.pi) (cD.intervalIntegrable 0 Real.pi)
      have h0:(∫ θ in (0:ℝ)..Real.pi,
        ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
        r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ))=0:=by
       simpa only[Real.sin_pi,Real.sin_zero,zero_mul,sub_self] using hh
      have he:(∫ θ in (0:ℝ)..Real.pi,
        ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
        r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ))=
        (∫ θ in (0:ℝ)..Real.pi,A θ)-2*(∫ θ in (0:ℝ)..Real.pi,B θ)-
        r*(∫ θ in (0:ℝ)..Real.pi,C θ):=by
       calc
        _=∫ θ in (0:ℝ)..Real.pi,A θ-2*B θ-r*C θ:=
         intervalIntegral.integral_congr (fun θ _=> hp θ)
        _=_:=by
         rw[intervalIntegral.integral_sub
          ((cA.intervalIntegrable 0 Real.pi).sub ((cB.intervalIntegrable 0 Real.pi).const_mul 2))
          ((cC.intervalIntegrable 0 Real.pi).const_mul r),
          intervalIntegral.integral_sub (cA.intervalIntegrable 0 Real.pi)
           ((cB.intervalIntegrable 0 Real.pi).const_mul 2),
          intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul]
      rw[he] at h0
      dsimp[Z,I,K]
      dsimp[A,B,C] at h0
      linear_combination -(2/Real.pi)*h0
     have cK:Continuous K:=by
      have hc:ContDiff ℝ 1 (fun p:ℝ×ℝ=> f (p.1*Real.cos p.2)):=by fun_prop
      exact ((contDiff_const:ContDiff ℝ 1 (fun _:ℝ=> (2/Real.pi))).mul
       (hc.parametric_intervalIntegral (μ:=MeasureTheory.volume) (a:=(0:ℝ))
        (b:=Real.pi))).continuous
     intro r
     have hd (t:ℝ):HasDerivAt (fun s:ℝ=> s^2*Z (r*s)) (t*K (r*t)) t:=by
      have hr:HasDerivAt (fun s:ℝ=> r*s) r t:=by
       convert (hasDerivAt_id t).const_mul r using 1 <;>(try ext s)<;>
        (try simp only[id_eq])<;> ring
      have hz:=HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=Z)
       (h:=fun s:ℝ=> r*s) t (dZ (r*t)) hr
      have hh:HasDerivAt (fun s:ℝ=> s^2*Z (r*s))
        (2*t*Z (r*t)+t^2*(I (r*t)*r)) t:=by
       convert ((hasDerivAt_id t).pow 2).mul hz using 1 <;>
        (try ext s)<;>(try simp only[Function.comp_def,Pi.mul_apply,Pi.pow_apply,id_eq])<;> ring
      have he:2*t*Z (r*t)+t^2*(I (r*t)*r)=t*K (r*t):=by
       calc
        _=t*(2*Z (r*t)+(r*t)*I (r*t)):=by ring
        _=_:=by rw[euler]
      rwa[he] at hh
     have hc:Continuous (fun t:ℝ=> t*K (r*t)):=by fun_prop
     have hh:=intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _=> hd t)
      (a:=(0:ℝ)) (b:=1) (hc.intervalIntegrable 0 1)
     simp only[one_pow,mul_one,one_mul,zero_pow (by norm_num:(2:ℕ)≠ 0),zero_mul,
      sub_zero] at hh
     dsimp[K] at hh
     have he:(∫ t in (0:ℝ)..1,t*((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
       f ((r*t)*Real.cos θ))))=
       (2/Real.pi)*(∫ t in (0:ℝ)..1,t*(∫ θ in (0:ℝ)..Real.pi,
        f ((r*t)*Real.cos θ))):=by
      rw[← intervalIntegral.integral_const_mul]
      apply intervalIntegral.integral_congr
      intro t _
      ring
     rw[he] at hh
     exact hh.symm
   have Rt0:∀ f:ℝ→ℝ,Function.Even f→∀ a b t:ℝ,
     (∫ θ in (0:ℝ)..Real.pi,f (t*(a*Real.cos θ+b*Real.sin θ)))=
     ∫ θ in (0:ℝ)..Real.pi,f ((Real.sqrt (a^2+b^2)*t)*Real.cos θ):=by
    as_aux_lemma=> 
     intro f heven a b t
     let c:ℂ:=⟨a,b⟩
     let r:ℝ:=Real.sqrt (a^2+b^2)
     let φ:ℝ:=Complex.arg c
     have hn:‖c‖=r:=by simp[c,r,Complex.norm_def,Complex.normSq_apply,pow_two]
     have ha:r*Real.cos φ=a:=by
      rw[← hn]
      exact Complex.norm_mul_cos_arg c
     have hb:r*Real.sin φ=b:=by
      rw[← hn]
      exact Complex.norm_mul_sin_arg c
     let g:ℝ→ℝ:=fun θ=> f ((r*t)*Real.cos θ)
     have hg:Function.Periodic g Real.pi:=by
      intro θ
      dsimp[g]
      rw[Real.cos_add_pi,mul_neg,heven]
     have hs:(∫ θ in (0:ℝ)..Real.pi,g (θ-φ))=
       ∫ θ in (0:ℝ)..Real.pi,g θ:=by
      rw[intervalIntegral.integral_comp_sub_right]
      simpa only[zero_sub,zero_add,add_zero,sub_eq_add_neg,add_comm] using
       hg.intervalIntegral_add_eq (-φ) 0
     calc
      _=∫ θ in (0:ℝ)..Real.pi,g (θ-φ):=by
       apply intervalIntegral.integral_congr
       intro θ _
       apply congrArg f
       try dsimp[g]
       rw[Real.cos_sub,← ha,← hb]
       ring
      _=_:=hs
   have Rp0:∀ f:ℝ→ℝ,ContDiff ℝ 1 f→Function.Even f→∀ a b:ℝ,
     (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
      (Real.sin θ)^2*f (Real.sqrt (a^2+b^2)*Real.cos θ))=
     (2/Real.pi)*(∫ t in (0:ℝ)..1,t*(∫ θ in (0:ℝ)..Real.pi,
      f (t*(a*Real.cos θ+b*Real.sin θ)))):=by
    as_aux_lemma=> 
     intro f hf he a b
     have hh:=Rl0 f hf (Real.sqrt (a^2+b^2))
     apply hh.trans
     apply congrArg (fun x:ℝ=> (2/Real.pi)*x)
     apply intervalIntegral.integral_congr
     intro t _
     apply congrArg (fun x:ℝ=> t*x)
     exact (Rt0 f he a b t).symm
   have Ss0:
     let n:WithTop ℕ∞:=↑(⊤:ℕ∞)
     ∀ f:ℝ×ℝ→ℝ,ContDiff ℝ n f→∀ z:ℝ,
      ContDiff ℝ 1 (fun s:ℝ=> f (s,z)):=by
    as_aux_lemma=> 
     dsimp only
     intro f hf z
     have hc:ContDiff ℝ 1 f:=hf.of_le (by simp)
     have hl:ContDiff ℝ 1 (fun s:ℝ=> (s,z)):=by fun_prop
     exact hc.comp hl
   have Qr0 (s z:ℝ):q s z=Real.exp (s^2-z^2)*Real.cos (2*s*z):=by
    have hr:((((s:ℂ)+(z:ℂ)*Complex.I)^2)).re=s^2-z^2:=by
     simp only[pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
      Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
     ring
    have hi:((((s:ℂ)+(z:ℂ)*Complex.I)^2)).im=2*s*z:=by
     simp only[pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
      Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
     ring
    dsimp[q]
    rw[Complex.exp_re,hr,hi]
   have qe (s z:ℝ):q (-s) z=q s z:=by
    simp only[Qr0,neg_sq,mul_neg,neg_mul,Real.cos_neg]
   have ycg (a b z:ℝ):YC a b z=M 0 0 0 a b z:=by
    have cq:ContDiff ℝ N (Function.uncurry q):=by
     have he:K 0 0=q:=funext (fun s=> funext (fun z=> d00 s z))
     simpa only[he] using KD0 0 0
    have cs:ContDiff ℝ 1 (fun s:ℝ=> q s z):=Ss0 _ cq z
    simpa only[YC,Y,R,M,d00,zero_add,add_zero,pow_one,pow_zero,one_mul] using
     Rp0 (fun s=> q s z) cs (fun s=> qe s z) a b
   have Ib0 (l u w:ℝ) (f g:ℝ→ℝ) (hab:l≤u) (hw:0≤w)
     (cg:Continuous g) (hfg:∀ x ∈ Set.Icc l u,w*|f x|≤g x):
     w*|∫ x in l..u,f x|≤∫ x in l..u,g x:=by
    as_aux_lemma=> 
     have hh:=intervalIntegral.norm_integral_le_of_norm_le (μ:=MeasureTheory.volume) (f:=fun x=> w*f x)
      hab (Filter.Eventually.of_forall (fun x hx=> by
       simpa only[Real.norm_eq_abs,abs_mul,abs_of_nonneg hw] using
        hfg x ⟨le_of_lt hx.1,hx.2⟩)) (cg.intervalIntegrable l u)
     simpa only[intervalIntegral.integral_const_mul,Real.norm_eq_abs,abs_mul,abs_of_nonneg hw] using hh
   have disk_budget (p v:ℕ) (w B:ℝ) (F:ℝ→ℝ→ℝ) (hw:0≤w)
     (hf:∀ t ∈ Set.Icc (0:ℝ) 1,∀ θ:ℝ,w*|F t θ|≤B):
     w*|(2/Real.pi)*(∫ t in (0:ℝ)..1,t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,
      (Real.cos θ)^p*(Real.sin θ)^v*F t θ))|≤(2/(((p+v:ℕ):ℝ)+2))*B:=by
    as_aux_lemma=> 
     have hi (t:ℝ) (ht:t ∈ Set.Icc (0:ℝ) 1):
       w*|∫ θ in (0:ℝ)..Real.pi,(Real.cos θ)^p*(Real.sin θ)^v*F t θ|≤Real.pi*B:=by
      have hh:=Ib0 0 Real.pi w
       (fun θ=> (Real.cos θ)^p*(Real.sin θ)^v*F t θ)
       (fun _=> B) Real.pi_pos.le hw continuous_const (fun θ _=> by
        have hc:|Real.cos θ|^p≤1:=pow_le_one₀ (abs_nonneg _) (Real.abs_cos_le_one θ)
        have hs:|Real.sin θ|^v≤1:=pow_le_one₀ (abs_nonneg _) (Real.abs_sin_le_one θ)
        have hcs:|Real.cos θ|^p*|Real.sin θ|^v≤1:=by
         simpa using mul_le_mul hc hs (pow_nonneg (abs_nonneg _) _) zero_le_one
        rw[abs_mul,abs_mul,abs_pow,abs_pow]
        calc
         _=(|Real.cos θ|^p*|Real.sin θ|^v)*(w*|F t θ|):=by ring
         _≤1*B:=mul_le_mul hcs (hf t ht θ) (mul_nonneg hw (abs_nonneg _)) zero_le_one
         _=B:=one_mul B)
      simpa only[intervalIntegral.integral_const,sub_zero,smul_eq_mul] using hh
     have ho:=Ib0 0 1 w
      (fun t=> t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,(Real.cos θ)^p*(Real.sin θ)^v*F t θ))
      (fun t=> t^(p+v+1)*(Real.pi*B)) (by norm_num) hw (by fun_prop) (fun t ht=> by
       rw[abs_mul,abs_of_nonneg (pow_nonneg ht.1 _)]
       calc
        _=t^(p+v+1)*(w*|∫ θ in (0:ℝ)..Real.pi,(Real.cos θ)^p*(Real.sin θ)^v*F t θ|):=by ring
        _≤_:=mul_le_mul_of_nonneg_left (hi t ht) (pow_nonneg ht.1 _))
     have hm:(∫ t in (0:ℝ)..1,t^(p+v+1))=1/(((p+v:ℕ):ℝ)+2):=by
      rw[integral_pow]
      simp only[one_pow,zero_pow (by omega:p+v+1+1 ≠ 0),sub_zero,Nat.cast_add,Nat.cast_one]
      ring
     rw[intervalIntegral.integral_mul_const,hm] at ho
     rw[abs_mul,abs_of_nonneg (div_nonneg (by norm_num) Real.pi_pos.le)]
     calc
      _=(2/Real.pi)*(w*|∫ t in (0:ℝ)..1,t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,
       (Real.cos θ)^p*(Real.sin θ)^v*F t θ)|):=by ring
      _≤(2/Real.pi)*((1/(((p+v:ℕ):ℝ)+2))*(Real.pi*B)):=
       mul_le_mul_of_nonneg_left ho (by positivity)
      _=(2/(((p+v:ℕ):ℝ)+2))*B:=by field_simp[Real.pi_ne_zero]<;> ring
   let pa:((ℝ×ℝ)×ℝ)→L[ℝ] ℝ:=
    (ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ×ℝ) ℝ)
   let pb:((ℝ×ℝ)×ℝ)→L[ℝ] ℝ:=
    (ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ×ℝ) ℝ)
   let pz:((ℝ×ℝ)×ℝ)→L[ℝ] ℝ:=ContinuousLinearMap.snd ℝ (ℝ×ℝ) ℝ
   let La:ℝ→L[ℝ] (((ℝ×ℝ)×ℝ)→L[ℝ] ℝ):=(1:ℝ→L[ℝ] ℝ).smulRight pa
   let Lb:ℝ→L[ℝ] (((ℝ×ℝ)×ℝ)→L[ℝ] ℝ):=(1:ℝ→L[ℝ] ℝ).smulRight pb
   let Lz:ℝ→L[ℝ] (((ℝ×ℝ)×ℝ)→L[ℝ] ℝ):=(1:ℝ→L[ℝ] ℝ).smulRight pz
   have Nl0:∀ L:((ℝ×ℝ)×ℝ)→L[ℝ] ℝ,‖L‖≤1→
     ‖(1:ℝ→L[ℝ] ℝ).smulRight L‖≤1:=by
    as_aux_lemma=> 
     intro L hL
     apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
     intro t
     simpa only[ContinuousLinearMap.smulRight_apply,one_apply_eq_self,norm_smul,one_mul,mul_one] using
      mul_le_mul_of_nonneg_left hL (norm_nonneg t)
   have npa:‖pa‖≤1:=by
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro x
    change ‖x.1.1‖≤1*‖x‖
    simpa only[one_mul] using (norm_fst_le x.1).trans (norm_fst_le x)
   have npb:‖pb‖≤1:=by
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro x
    change ‖x.1.2‖≤1*‖x‖
    simpa only[one_mul] using (norm_snd_le x.1).trans (norm_fst_le x)
   have npz:‖pz‖≤1:=by
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro x
    change ‖x.2‖≤1*‖x‖
    simpa only[one_mul] using norm_snd_le x
   have nla:‖La‖≤1:=Nl0 pa npa
   have nlb:‖Lb‖≤1:=Nl0 pb npb
   have nlz:‖Lz‖≤1:=Nl0 pz npz
   have Gr0 (f fa fb fz:(ℝ×ℝ)×ℝ→ℝ) (cf:ContDiff ℝ N f)
     (ha:∀ x:(ℝ×ℝ)×ℝ,HasDerivAt (fun t:ℝ=> f ((t,x.1.2),x.2)) (fa x) x.1.1)
     (hb:∀ x:(ℝ×ℝ)×ℝ,HasDerivAt (fun t:ℝ=> f ((x.1.1,t),x.2)) (fb x) x.1.2)
     (hz:∀ x:(ℝ×ℝ)×ℝ,HasDerivAt (fun t:ℝ=> f (x.1,t)) (fz x) x.2):
     fderiv ℝ f=(fun x=> La (fa x)+Lb (fb x)+Lz (fz x)):=by
    dsimp only[La,Lb,Lz,pa,pb,pz]
    dsimp only[N] at cf ⊢
    funext x
    let ea:(ℝ×ℝ)×ℝ:=((1,0),0)
    let eb:(ℝ×ℝ)×ℝ:=((0,1),0)
    let ez:(ℝ×ℝ)×ℝ:=((0,0),1)
    have hda:fderiv ℝ f x ea=fa x:=by
     have hl:HasDerivAt (fun t:ℝ=> ((t,x.1.2),x.2)) ea x.1.1:=by
      convert ((hasDerivAt_id x.1.1).prodMk (hasDerivAt_const x.1.1 x.1.2)).prodMk
       (hasDerivAt_const x.1.1 x.2) using 1 <;> simp[ea]
     exact ((cf.differentiable (by simp[N]) x).hasFDerivAt.comp_hasDerivAt x.1.1 hl).unique (ha x)
    have hdb:fderiv ℝ f x eb=fb x:=by
     have hl:HasDerivAt (fun t:ℝ=> ((x.1.1,t),x.2)) eb x.1.2:=by
      convert ((hasDerivAt_const x.1.2 x.1.1).prodMk (hasDerivAt_id x.1.2)).prodMk
       (hasDerivAt_const x.1.2 x.2) using 1 <;> simp[eb]
     exact ((cf.differentiable (by simp[N]) x).hasFDerivAt.comp_hasDerivAt x.1.2 hl).unique (hb x)
    have hdz:fderiv ℝ f x ez=fz x:=by
     have hl:HasDerivAt (fun t:ℝ=> (x.1,t)) ez x.2:=by
      convert (hasDerivAt_const x.2 x.1).prodMk (hasDerivAt_id x.2) using 1 <;> simp[ez]
     exact ((cf.differentiable (by simp[N]) x).hasFDerivAt.comp_hasDerivAt x.2 hl).unique (hz x)
    apply ContinuousLinearMap.ext
    intro m
    have hm:m=m.1.1 • ea+m.1.2 • eb+m.2 • ez:=by
     ext <;> simp[ea,eb,ez]
    conv_lhs=> rw[hm]
    simp only[map_add,map_smul,hda,hdb,hdz,smul_eq_mul]
    change m.1.1*fa x+m.1.2*fb x+m.2*fz x=fa x*m.1.1+fb x*m.1.2+fz x*m.2
    ring
   have Ng0 (fa fb fz:(ℝ×ℝ)×ℝ→ℝ)
     (ca:ContDiff ℝ N fa) (cb:ContDiff ℝ N fb) (cz:ContDiff ℝ N fz)
     (n:ℕ) (x:(ℝ×ℝ)×ℝ):
     ‖iteratedFDeriv ℝ n (fun x=> La (fa x)+Lb (fb x)+Lz (fz x)) x‖≤
      ‖iteratedFDeriv ℝ n fa x‖+‖iteratedFDeriv ℝ n fb x‖+‖iteratedFDeriv ℝ n fz x‖:=by
    dsimp only[N] at ca cb cz ⊢
    as_aux_lemma=> 
     have c1:ContDiff ℝ N (La ∘ fa):=La.contDiff.comp ca
     have c2:ContDiff ℝ N (Lb ∘ fb):=Lb.contDiff.comp cb
     have c3:ContDiff ℝ N (Lz ∘ fz):=Lz.contDiff.comp cz
     have hn:(n:WithTop ℕ∞)≤N:=by simp[N]
     change ‖iteratedFDeriv ℝ n ((La ∘ fa)+(Lb ∘ fb)+(Lz ∘ fz)) x‖≤_
     have he1:iteratedFDeriv ℝ n ((La ∘ fa)+(Lb ∘ fb)+(Lz ∘ fz)) x=
       iteratedFDeriv ℝ n ((La ∘ fa)+(Lb ∘ fb)) x+iteratedFDeriv ℝ n (Lz ∘ fz) x:=by
      simpa only using! iteratedFDeriv_add_apply ((c1.add c2).of_le hn).contDiffAt (c3.of_le hn).contDiffAt
     have he2:iteratedFDeriv ℝ n ((La ∘ fa)+(Lb ∘ fb)) x=
       iteratedFDeriv ℝ n (La ∘ fa) x+iteratedFDeriv ℝ n (Lb ∘ fb) x:=by
      simpa only using! iteratedFDeriv_add_apply (c1.of_le hn).contDiffAt (c2.of_le hn).contDiffAt
     rw[he1,he2]
     calc
      _≤‖iteratedFDeriv ℝ n (La ∘ fa) x‖+‖iteratedFDeriv ℝ n (Lb ∘ fb) x‖+
        ‖iteratedFDeriv ℝ n (Lz ∘ fz) x‖:=(norm_add_le _ _).trans
         (add_le_add (norm_add_le _ _) le_rfl)
      _≤_:=add_le_add (add_le_add
       ((La.norm_iteratedFDeriv_comp_left ca.contDiffAt hn).trans (by grw[nla]; simp))
       ((Lb.norm_iteratedFDeriv_comp_left cb.contDiffAt hn).trans (by grw[nlb]; simp)))
       ((Lz.norm_iteratedFDeriv_comp_left cz.contDiffAt hn).trans (by grw[nlz]; simp))
   have Fr0 (F:ℕ→ℕ→ℕ→(ℝ×ℝ)×ℝ→ℝ)
     (cf:∀ p v j,ContDiff ℝ N (F p v j))
     (ha:∀ p v j x,HasDerivAt (fun t:ℝ=> F p v j ((t,x.1.2),x.2)) (F (p+1) v j x) x.1.1)
     (hb:∀ p v j x,HasDerivAt (fun t:ℝ=> F p v j ((x.1.1,t),x.2)) (F p (v+1) j x) x.1.2)
     (hz:∀ p v j x,HasDerivAt (fun t:ℝ=> F p v j (x.1,t)) (F p v (j+1) x) x.2)
     (hF:∀ p v j k:ℕ,∀ L:ℝ,0≤L→∃ C:ℝ,0 < C∧
      ∀ x:(ℝ×ℝ)×ℝ,‖x.1‖≤L→
      (1+|x.2|)^k*|F p v j x|≤C*Real.exp (-x.2^2/2)):
     ∀ n p v j k:ℕ,∀ L:ℝ,0≤L→∃ C:ℝ,0 < C∧
      ∀ x:(ℝ×ℝ)×ℝ,‖x.1‖≤L→
      (1+|x.2|)^k*‖iteratedFDeriv ℝ n (F p v j) x‖≤C*Real.exp (-x.2^2/2):=by
    as_aux_lemma=> 
     intro n
     induction n with
     | zero=> 
      intro p v j k L hL
      simpa only[norm_iteratedFDeriv_zero,Real.norm_eq_abs] using hF p v j k L hL
     | succ n ih=> 
      intro p v j k L hL
      obtain ⟨A,hA,ba⟩:=ih (p+1) v j k L hL
      obtain ⟨B,hB,bb⟩:=ih p (v+1) j k L hL
      obtain ⟨C,hC,bc⟩:=ih p v (j+1) k L hL
      refine ⟨A+B+C,by positivity,?_⟩
      intro x hx
      rw[← norm_iteratedFDeriv_fderiv,Gr0 _ _ _ _ (cf p v j) (ha p v j) (hb p v j) (hz p v j)]
      calc
       _≤(1+|x.2|)^k*(‖iteratedFDeriv ℝ n (F (p+1) v j) x‖+
         ‖iteratedFDeriv ℝ n (F p (v+1) j) x‖+‖iteratedFDeriv ℝ n (F p v (j+1)) x‖):=
        mul_le_mul_of_nonneg_left (Ng0 _ _ _ (cf (p+1) v j)
         (cf p (v+1) j) (cf p v (j+1)) n x) (by positivity)
       _=(1+|x.2|)^k*‖iteratedFDeriv ℝ n (F (p+1) v j) x‖+
         (1+|x.2|)^k*‖iteratedFDeriv ℝ n (F p (v+1) j) x‖+
         (1+|x.2|)^k*‖iteratedFDeriv ℝ n (F p v (j+1)) x‖:=by ring
       _≤A*Real.exp (-x.2^2/2)+B*Real.exp (-x.2^2/2)+C*Real.exp (-x.2^2/2):=
        add_le_add (add_le_add (ba x hx) (bb x hx)) (bc x hx)
       _=_:=by ring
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
   have Gv0 (p v j k:ℕ) (L:ℝ) (hL:0≤L):
     ∃ C:ℝ,0 < C∧∀ x:(ℝ×ℝ)×ℝ,‖x.1‖≤L→
      (1+|x.2|)^k*|M p v j x.1.1 x.1.2 x.2|≤C*Real.exp (-x.2^2/2):=by
    dsimp only[M]
    as_aux_lemma=> 
     obtain ⟨C,hC,bC⟩:=Kw0 (p+v) j k (2*L) (by positivity)
     refine ⟨(2/(((p+v:ℕ):ℝ)+2))*C,by positivity,?_⟩
     intro x hx
     have hh:=disk_budget p v ((1+|x.2|)^k) (C*Real.exp (-x.2^2/2))
      (fun t θ=> K (p+v) j (t*(x.1.1*Real.cos θ+x.1.2*Real.sin θ)) x.2) (by positivity)
      (fun t ht θ=> by
       apply bC
       have ha:|x.1.1|≤L:=(norm_fst_le x.1).trans hx
       have hb:|x.1.2|≤L:=(norm_snd_le x.1).trans hx
       have hp:|x.1.1*Real.cos θ+x.1.2*Real.sin θ|≤|x.1.1|+|x.1.2|:=by
        calc
         _≤|x.1.1*Real.cos θ|+|x.1.2*Real.sin θ|:=abs_add_le _ _
         _=|x.1.1| *|Real.cos θ|+|x.1.2| *|Real.sin θ|:=by simp only[abs_mul]
         _≤_:=add_le_add (by simpa only[mul_one] using
          mul_le_mul_of_nonneg_left (Real.abs_cos_le_one θ) (abs_nonneg x.1.1))
          (by simpa only[mul_one] using mul_le_mul_of_nonneg_left (Real.abs_sin_le_one θ) (abs_nonneg x.1.2))
       rw[abs_mul,abs_of_nonneg ht.1]
       calc
        _≤1*(|x.1.1|+|x.1.2|):=mul_le_mul ht.2 hp (abs_nonneg _) zero_le_one
        _≤2*L:=by linarith only[ha,hb])
     simpa only[M,mul_assoc] using hh
   have grapid:=Fr0 (fun p v j x=> M p v j x.1.1 x.1.2 x.2) cG
    (fun p v j x=> daG p v j x.1.1 x.1.2 x.2)
    (fun p v j x=> dbG p v j x.1.1 x.1.2 x.2)
    (fun p v j x=> dzG p v j x.1.1 x.1.2 x.2) Gv0
   have Gcut (χ:ℝ×ℝ→ℝ) (cχ:ContDiff ℝ N χ)
     (hz:∀ a:ℝ×ℝ,2 < ‖a‖→χ a=0) (p v j:ℕ):
     ∃ f:SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,∀ x:(ℝ×ℝ)×ℝ,
      f x=χ x.1*M p v j x.1.1 x.1.2 x.2:=by
    as_aux_lemma=> 
     apply Cp0 χ cχ 2 (by norm_num) hz _ (cG p v j)
     intro n k
     obtain ⟨C,hC,bC⟩:=grapid n p v j k 2 (by norm_num)
     refine ⟨C,hC,?_⟩
     intro x hx
     exact (bC x hx).trans (by
      calc
       _≤C*1:=mul_le_mul_of_nonneg_left (Real.exp_le_one_iff.mpr
        (by nlinarith only[sq_nonneg x.2])) hC.le
       _=C:=mul_one C)
   have Ac0 (f g:ℝ→ℝ) (df:∀ s:ℝ,HasDerivAt f (g s) s)
     (cf:Continuous f) (cg:Continuous g) (r:ℝ):
     r*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^4*g (r*Real.cos θ))=
     3*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ)):=by
    as_aux_lemma=> 
     let M:ℝ→ℝ:=fun θ=> (Real.sin θ)^3*f (r*Real.cos θ)
     let Gp:ℝ→ℝ:=fun θ=> 3*((Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ))-r*((Real.sin θ)^4*g (r*Real.cos θ))
     have hd (θ:ℝ):HasDerivAt M (Gp θ) θ:=by
      have ht:HasDerivAt (fun t:ℝ=> r*Real.cos t) (r*(-Real.sin θ)) θ:=
       (Real.hasDerivAt_cos θ).const_mul r
      have hc:HasDerivAt (fun t:ℝ=> f (r*Real.cos t))
        (g (r*Real.cos θ)*(r*(-Real.sin θ))) θ:=by
       simpa only[Function.comp_def] using!
        HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=f) (h:=fun t:ℝ=> r*Real.cos t)
         θ (df (r*Real.cos θ)) ht
      have hh:=((Real.hasDerivAt_sin θ).pow 3).mul hc
      apply hh.congr_deriv
      dsimp only[Gp,Pi.pow_apply]
      ring
     have ci1:IntervalIntegrable (fun θ:ℝ=> (Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ)) MeasureTheory.volume 0 Real.pi:=by
      apply Continuous.intervalIntegrable
      exact ((Real.continuous_sin.pow 2).mul Real.continuous_cos).mul (cf.comp (continuous_const.mul Real.continuous_cos))
     have ci4:IntervalIntegrable (fun θ:ℝ=> (Real.sin θ)^4*g (r*Real.cos θ)) MeasureTheory.volume 0 Real.pi:=by
      exact ((Real.continuous_sin.pow 4).mul (cg.comp (continuous_const.mul Real.continuous_cos))).intervalIntegrable _ _
     have hgp:IntervalIntegrable Gp MeasureTheory.volume 0 Real.pi:=(ci1.const_mul 3).sub (ci4.const_mul r)
     have hh:=intervalIntegral.integral_eq_sub_of_hasDerivAt (fun θ _=> hd θ) hgp
     have he:M Real.pi-M 0=0:=by simp[M]
     rw[he] at hh
     change (∫ θ in (0:ℝ)..Real.pi,3*((Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ))-r*((Real.sin θ)^4*g (r*Real.cos θ)))=0 at hh
     rw[intervalIntegral.integral_sub (ci1.const_mul _) (ci4.const_mul _),
      intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul] at hh
     linarith
   have angularCI (f:ℝ×ℝ→ℝ) (cf:Continuous f) (i:ℕ) (r z:ℝ):
     IntervalIntegrable (fun θ:ℝ=> (Real.sin θ)^2*(Real.cos θ)^i*f (r*Real.cos θ,z))
      MeasureTheory.volume 0 Real.pi:=by
    as_aux_lemma=> 
     have ch:Continuous (fun θ:ℝ=> (r*Real.cos θ,z)):=
      (continuous_const.mul Real.continuous_cos).prodMk continuous_const
     exact (((Real.continuous_sin.pow 2).mul (Real.continuous_cos.pow i)).mul (cf.comp ch)).intervalIntegrable _ _
   have fixedCI (f:ℝ×ℝ→ℝ) (cf:Continuous f) (z:ℝ):Continuous (fun s:ℝ=> f (s,z)):=by
    as_aux_lemma=> 
     exact cf.comp (continuous_id.prodMk continuous_const)
   have cy:ContDiff ℝ N (Function.uncurry Y):=by
    have he:Function.uncurry Y=Function.uncurry (A 0 0):=by
     funext x
     exact (a00 x.1 x.2).symm
    rw[he]
    exact cA 0 0
   have dy (r z:ℝ):HasDerivAt (fun t:ℝ=> Y t z) (A 1 0 r z) r:=by
    rw[show (fun t:ℝ=> Y t z)=(fun t:ℝ=> A 0 0 t z) from funext (fun t=> (a00 t z).symm)]
    exact drA 0 0 r z
   have yr (z:ℝ):deriv (fun t:ℝ=> Y t z)=(fun r=> A 1 0 r z):=
    funext (fun r=> (dy r z).deriv)
   have dI (r z:ℝ):HasDerivAt (fun t:ℝ=> A 1 0 t z) (A 2 0 r z) r:=drA 1 0 r z
   have dzY (r z:ℝ):HasDerivAt (Y r) (A 0 1 r z) z:=by
    rw[show Y r=A 0 0 r from funext (fun z=> (a00 r z).symm)]
    exact dzA 0 0 r z
   have yz (r:ℝ):deriv (Y r)=A 0 1 r:=funext (fun z=> (dzY r z).deriv)
   have dJ (r z:ℝ):HasDerivAt (A 0 1 r) (A 0 2 r z) z:=dzA 0 1 r z
   have yrr (r z:ℝ):iteratedDeriv 2 (fun t:ℝ=> Y t z) r=A 2 0 r z:=by
    rw[show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one,yr]
    exact (dI r z).deriv
   have yzz (r z:ℝ):iteratedDeriv 2 (Y r) z=A 0 2 r z:=by
    rw[show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one,yz]
    exact (dJ r z).deriv
   have qharm (s z:ℝ):K 0 2 s z=-K 2 0 s z:=by
    simp only[K,Nat.reduceAdd,pow_two,Complex.I_mul_I,pow_zero,one_mul,neg_one_mul,Complex.neg_re]
   have Hy0 (r z:ℝ) (hr:0 < r):L5 Y r z=0:=by
    as_aux_lemma=> 
     have ci1:IntervalIntegrable (fun θ:ℝ=> (Real.sin θ)^2*(Real.cos θ)^2*K 2 0 (r*Real.cos θ) z)
       MeasureTheory.volume 0 Real.pi:=by
      simpa only[Function.uncurry] using! angularCI (Function.uncurry (K 2 0)) (KD0 2 0).continuous 2 r z
     have ci0:IntervalIntegrable (fun θ:ℝ=> (Real.sin θ)^2*K 0 2 (r*Real.cos θ) z) MeasureTheory.volume 0 Real.pi:=by
      simpa only[Function.uncurry,pow_zero,mul_one] using! angularCI (Function.uncurry (K 0 2)) (KD0 0 2).continuous 0 r z
     let J:ℝ:=∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^4*K 2 0 (r*Real.cos θ) z
     have he:A 2 0 r z+A 0 2 r z=-(2/Real.pi)*J:=by
      dsimp only[A,J]
      simp only[pow_zero,mul_one]
      rw[← mul_add,← intervalIntegral.integral_add ci1 ci0]
      calc
       _=(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,-((Real.sin θ)^4*K 2 0 (r*Real.cos θ) z)):=by
        apply congrArg (fun t:ℝ=> (2/Real.pi)*t)
        apply intervalIntegral.integral_congr
        intro θ _
        dsimp only
        rw[qharm (r*Real.cos θ) z]
        have ht:=Real.sin_sq_add_cos_sq θ
        linear_combination ((Real.sin θ)^2*K 2 0 (r*Real.cos θ) z)*ht
       _=_:=by rw[intervalIntegral.integral_neg]; ring
     have hang:=Ac0 (fun s=> K 1 0 s z) (fun s=> K 2 0 s z)
      (fun s=> dsD 1 0 s z)
      (fixedCI (Function.uncurry (K 1 0)) (KD0 1 0).continuous z)
      (fixedCI (Function.uncurry (K 2 0)) (KD0 2 0).continuous z) r
     have hi:3*A 1 0 r z=r*(2/Real.pi)*J:=by
      dsimp only[A,J]
      simp only[pow_one]
      linear_combination -(2/Real.pi)*hang
     have hh:r*(A 2 0 r z+A 0 2 r z)+3*A 1 0 r z=0:=by
      linear_combination r*he+hi
     dsimp only[L5]
     rw[yrr,yzz,yr]
     field_simp[ne_of_gt hr]
     linear_combination hh
   have Dp0 (f g h:ℝ→ℝ)
     (df:∀ t:ℝ,HasDerivAt f (g t) t)
     (dg:∀ t:ℝ,HasDerivAt g (h t) t)
     (ρ:ℝ→ℝ) (hρ:ContDiff ℝ 2 ρ) (r:ℝ):
     iteratedDeriv 2 (fun t:ℝ=> ρ t*f t) r=
     deriv (deriv ρ) r*f r+2*deriv ρ r*g r+ρ r*h r:=by
    as_aux_lemma=> 
     have hd:Differentiable ℝ ρ:=hρ.differentiable (by norm_num)
     have hdd:Differentiable ℝ (deriv ρ):=hρ.differentiable_deriv_two
     have hp1 (t:ℝ):HasDerivAt (fun x:ℝ=> ρ x*f x)
       (deriv ρ t*f t+ρ t*g t) t:=(hd t).hasDerivAt.mul (df t)
     have hp2:HasDerivAt (fun t:ℝ=> deriv ρ t*f t+ρ t*g t)
       (deriv (deriv ρ) r*f r+2*deriv ρ r*g r+ρ r*h r) r:=by
      convert ((hdd r).hasDerivAt.mul (df r)).add ((hd r).hasDerivAt.mul (dg r)) using 1 <;>
       (try ext t)<;>(try dsimp only[Pi.mul_apply,Pi.add_apply])<;> ring
     rw[show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one,
      show deriv (fun t:ℝ=> ρ t*f t)=fun t=> deriv ρ t*f t+ρ t*g t from funext (fun t=> (hp1 t).deriv)]
     exact hp2.deriv
   have product (ρ:ℝ→ℝ) (hρ:ContDiff ℝ 2 ρ) (r z:ℝ) (hr:0 < r):
     L5 (fun t w:ℝ=> ρ t*Y t w) r z=
     (deriv (deriv ρ) r+(3/r)*deriv ρ r)*Y r z+
     2*deriv ρ r*deriv (fun t:ℝ=> Y t z) r:=by
    have hd:Differentiable ℝ ρ:=hρ.differentiable (by norm_num)
    have hp1 (t:ℝ):HasDerivAt (fun x:ℝ=> ρ x*Y x z)
      (deriv ρ t*Y t z+ρ t*(A 1 0) t z) t:=(hd t).hasDerivAt.mul (dy t z)
    have prr:iteratedDeriv 2 (fun t:ℝ=> ρ t*Y t z) r=
      deriv (deriv ρ) r*Y r z+2*deriv ρ r*A 1 0 r z+ρ r*A 2 0 r z:=
     Dp0 (fun t:ℝ=> Y t z) (fun t:ℝ=> (A 1 0) t z) (fun t:ℝ=> (A 2 0) t z)
      (fun t=> dy t z) (fun t=> dI t z) ρ hρ r
    have pzz:iteratedDeriv 2 (fun t:ℝ=> ρ r*Y r t) z=ρ r*A 0 2 r z:=by
     rw[iteratedDeriv_const_mul_field,yzz]
    have hh:A 2 0 r z+(3/r)*A 1 0 r z+A 0 2 r z=0:=by
     simpa only[L5,yrr,yzz,(dy r z).deriv] using Hy0 r z hr
    dsimp only[L5]
    rw[prr,pzz,(hp1 r).deriv,(dy r z).deriv]
    calc
     _=ρ r*(A 2 0 r z+(3/r)*A 1 0 r z+A 0 2 r z)+
      (deriv (deriv ρ) r+(3/r)*deriv ρ r)*Y r z+2*deriv ρ r*A 1 0 r z:=by ring
     _=_:=by rw[hh]; ring
   have Rs0 (f:ℝ→ℝ) (cf:ContDiff ℝ N f) (c:ℝ)
     (hf:∀ r:ℝ,|r| < 1→f r=c):
     ContDiff ℝ N (fun x:ℝ×ℝ=> f (R x.1 x.2)):=by
    dsimp only[R,N] at cf ⊢
    as_aux_lemma=> 
     have cr:Continuous (fun x:ℝ×ℝ=> Real.sqrt (x.1^2+x.2^2)):=by fun_prop
     rw[contDiff_iff_contDiffAt]
     intro x
     by_cases hx:Real.sqrt (x.1^2+x.2^2)< 1
     · apply (contDiffAt_const (c:=c)).congr_of_eventuallyEq
       filter_upwards[cr.continuousAt.eventually_lt continuousAt_const hx] with y hy
       exact hf _ (by simpa only[abs_of_nonneg (Real.sqrt_nonneg _)] using hy)
     · have hr:0 < Real.sqrt (x.1^2+x.2^2):=lt_of_lt_of_le (by norm_num:(0:ℝ)< 1) (le_of_not_gt hx)
       have hs:x.1^2+x.2^2 ≠ 0:=by intro h; simpa only[h,Real.sqrt_zero,lt_self_iff_false] using hr
       exact cf.contDiffAt.comp x ((show ContDiffAt ℝ (↑(⊤:ℕ∞):WithTop ℕ∞)
        (fun y:ℝ×ℝ=> y.1^2+y.2^2) x by fun_prop).sqrt hs)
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
   have Fd0 (ρ:ℝ→ℝ) (r c:ℝ)
     (h:ρ=ᶠ[nhds r] (fun _:ℝ=> c)):deriv ρ r=0∧deriv (deriv ρ) r=0:=by
    constructor
    · rw[h.deriv_eq]; exact deriv_const r c
    · rw[h.deriv.deriv_eq]; simp
   have Rr0 (f:ℝ→ℝ) (cf:ContDiff ℝ N f)
     (hf:∀ r:ℝ,|r| < 1→f r=0):
     ContDiff ℝ N (fun r:ℝ=> f r/r):=by
    dsimp only[N] at cf ⊢
    as_aux_lemma=> 
     rw[contDiff_iff_contDiffAt]
     intro r
     by_cases hr:r=0
     · subst r
       apply (contDiffAt_const (c:=(0:ℝ))).congr_of_eventuallyEq
       filter_upwards[continuous_abs.continuousAt.eventually_lt continuousAt_const
        (by norm_num:|(0:ℝ)| < 1)] with t ht
       rw[hf t ht,zero_div]
     · exact cf.contDiffAt.div contDiffAt_id hr
   have El0 (f:ℝ→ℝ→ℝ) (cf:ContDiff ℝ 1 (Function.uncurry f)) (a b z:ℝ):
     a*deriv (fun t:ℝ=> f (R t b) z) a+b*deriv (fun t:ℝ=> f (R a t) z) b=
     (R a b)*deriv (fun t:ℝ=> f t z) (R a b):=by
    dsimp only[R]
    as_aux_lemma=> 
     let r:ℝ:=Real.sqrt (a^2+b^2)
     have hrn:0≤r:=Real.sqrt_nonneg _
     have hs:r^2=a^2+b^2:=Real.sq_sqrt (by positivity)
     by_cases hr:r=0
     · have ha:a=0:=by nlinarith only[hs,hr,sq_nonneg b,sq_nonneg a]
       have hb:b=0:=by nlinarith only[hs,hr,sq_nonneg b,sq_nonneg a]
       simp only[ha,hb,show Real.sqrt ((0:ℝ)^2+0^2)=0 by norm_num,zero_mul,zero_add]
     · have hn:a^2+b^2≠0:=by intro h; apply hr; simp[r,h]
       have dRa:HasDerivAt (fun t:ℝ=> Real.sqrt (t^2+b^2)) (a/r) a:=by
        have hd:=(((hasDerivAt_id a).pow 2).add_const (b^2)).sqrt hn
        have he:(2*a)/(2*Real.sqrt (a^2+b^2))=a/r:=by dsimp[r]; field_simp
        simpa only[Pi.pow_apply,id_eq,Nat.reduceSub,pow_one,mul_one,Nat.cast_ofNat,he] using! hd
       have dRb:HasDerivAt (fun t:ℝ=> Real.sqrt (a^2+t^2)) (b/r) b:=by
        have hd:=(((hasDerivAt_id b).pow 2).const_add (a^2)).sqrt hn
        have he:(2*b)/(2*Real.sqrt (a^2+b^2))=b/r:=by dsimp[r]; field_simp
        simpa only[Pi.pow_apply,id_eq,Nat.reduceSub,pow_one,mul_one,Nat.cast_ofNat,he] using! hd
       have cs:ContDiff ℝ 1 (fun t:ℝ=> f t z):=cf.comp (by fun_prop:ContDiff ℝ 1 (fun t:ℝ=> (t,z)))
       have df:HasDerivAt (fun t:ℝ=> f t z) (deriv (fun t:ℝ=> f t z) r) r:=
        (cs.differentiable (by norm_num) r).hasDerivAt
       have dx:=HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=fun t:ℝ=> f t z)
        (h:=fun t:ℝ=> Real.sqrt (t^2+b^2)) a df dRa
       have dy:=HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=fun t:ℝ=> f t z)
        (h:=fun t:ℝ=> Real.sqrt (a^2+t^2)) b df dRb
       have dxx:deriv (fun t:ℝ=> f (Real.sqrt (t^2+b^2)) z) a=
         deriv (fun t:ℝ=> f t z) r*(a/r):=by simpa only[Function.comp_def] using! dx.deriv
       have dyy:deriv (fun t:ℝ=> f (Real.sqrt (a^2+t^2)) z) b=
         deriv (fun t:ℝ=> f t z) r*(b/r):=by simpa only[Function.comp_def] using! dy.deriv
       rw[dxx,dyy]
       change a*(deriv (fun t:ℝ=> f t z) r*(a/r))+b*(deriv (fun t:ℝ=> f t z) r*(b/r))=r*_
       field_simp
       linear_combination -(deriv (fun t:ℝ=> f t z) r)*hs
   have Sp0 (f:SchwartzMap ((ℝ×ℝ)×ℝ) ℝ):
     ∃ fa fb fz:SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,
      (∀ x:(ℝ×ℝ)×ℝ,fa x=deriv (fun a:ℝ=> f ((a,x.1.2),x.2)) x.1.1)∧
      (∀ x:(ℝ×ℝ)×ℝ,fb x=deriv (fun b:ℝ=> f ((x.1.1,b),x.2)) x.1.2)∧
      (∀ x:(ℝ×ℝ)×ℝ,fz x=deriv (fun z:ℝ=> f (x.1,z)) x.2):=by
    as_aux_lemma=> 
     let df:=SchwartzMap.fderivCLM ℝ ((ℝ×ℝ)×ℝ) ℝ f
     refine ⟨SchwartzMap.evalCLM ℝ ((ℝ×ℝ)×ℝ) ℝ ((1,0),0) df,
      SchwartzMap.evalCLM ℝ ((ℝ×ℝ)×ℝ) ℝ ((0,1),0) df,
      SchwartzMap.evalCLM ℝ ((ℝ×ℝ)×ℝ) ℝ ((0,0),1) df,?_,?_,?_⟩
     · intro x
       have hl:HasDerivAt (fun a:ℝ=> ((a,x.1.2),x.2)) ((1,0),0) x.1.1:=by
        simpa only using! ((hasDerivAt_id x.1.1).prodMk (hasDerivAt_const x.1.1 x.1.2)).prodMk (hasDerivAt_const x.1.1 x.2)
       exact ((f.hasFDerivAt x).comp_hasDerivAt x.1.1 hl).deriv.symm
     · intro x
       have hl:HasDerivAt (fun b:ℝ=> ((x.1.1,b),x.2)) ((0,1),0) x.1.2:=by
        simpa only using! ((hasDerivAt_const x.1.2 x.1.1).prodMk (hasDerivAt_id x.1.2)).prodMk (hasDerivAt_const x.1.2 x.2)
       exact ((f.hasFDerivAt x).comp_hasDerivAt x.1.2 hl).deriv.symm
     · intro x
       have hl:HasDerivAt (fun z:ℝ=> (x.1,z)) ((0,0),1) x.2:=by
        simpa only using! (hasDerivAt_const x.2 x.1).prodMk (hasDerivAt_id x.2)
       exact ((f.hasFDerivAt x).comp_hasDerivAt x.2 hl).deriv.symm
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
   intro ρ hρ heven hinner houter
   let y:ℝ→ℝ→ℝ:=fun r z=> ρ r*Y r z
   let yc:(ℝ×ℝ)×ℝ→ℝ:=fun p=> y (R p.1.1 p.1.2) p.2
   let Ω:ℝ→ℝ→ℝ:=fun r z=> -L5 y r z
   let Ωc:(ℝ×ℝ)×ℝ→ℝ:=fun p=> if 0 < R p.1.1 p.1.2 then Ω (R p.1.1 p.1.2) p.2 else 0
   let b1:ℝ→ℝ→ℝ→ℝ:=fun a b z=> -a*deriv (y (R a b)) z
   let b2:ℝ→ℝ→ℝ→ℝ:=fun a b z=> -b*deriv (y (R a b)) z
   let b3:ℝ→ℝ→ℝ→ℝ:=fun a b z=> 2*y (R a b) z+(R a b)*deriv (fun t:ℝ=> y t z) (R a b)
   change ∃ f:SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,
    ∃ B:SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ),∃ W:SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,
    _
   have cp:ContDiff ℝ N (deriv ρ):=by apply ContDiff.deriv'; simpa[N] using hρ
   have cpp:ContDiff ℝ N (deriv (deriv ρ)):=by apply ContDiff.deriv'; simpa[N] using cp
   have fi (r:ℝ) (hr:|r| < 1):deriv ρ r=0∧deriv (deriv ρ) r=0:=by
    apply Fd0 ρ r 1
    filter_upwards[continuous_abs.continuousAt.eventually_lt continuousAt_const hr] with t ht
    exact hinner t ht.le
   have fo (r:ℝ) (hr:2 < r):deriv ρ r=0∧deriv (deriv ρ) r=0:=by
    apply Fd0 ρ r 0
    filter_upwards[continuousAt_const.eventually_lt continuousAt_id hr] with t ht
    exact houter t (ht.le.trans (le_abs_self t))
   let χ:ℝ×ℝ→ℝ:=fun a=> ρ (R a.1 a.2)
   let ar:ℝ→ℝ:=fun r=> -(deriv (deriv ρ) r+3*(deriv ρ r/r))
   let cr:ℝ→ℝ:=fun r=> -2*(deriv ρ r/r)
   let ac:ℝ×ℝ→ℝ:=fun a=> ar (R a.1 a.2)
   let cc:ℝ×ℝ→ℝ:=fun a=> cr (R a.1 a.2)
   have cir:ContDiff ℝ N (fun r:ℝ=> deriv ρ r/r):=Rr0 _ cp (fun r hr=> (fi r hr).1)
   have car:ContDiff ℝ N ar:=(cpp.add (contDiff_const.mul cir)).neg
   have ccr:ContDiff ℝ N cr:=contDiff_const.mul cir
   have far (r:ℝ) (hr:|r| < 1):ar r=0:=by simp[ar,(fi r hr).1,(fi r hr).2]
   have fcr (r:ℝ) (hr:|r| < 1):cr r=0:=by simp[cr,(fi r hr).1]
   have cχ:ContDiff ℝ N χ:=Rs0 ρ hρ 1 (fun r hr=> hinner r hr.le)
   have cac:ContDiff ℝ N ac:=Rs0 ar car 0 far
   have ccc:ContDiff ℝ N cc:=Rs0 cr ccr 0 fcr
   have zχ (a:ℝ×ℝ) (ha:2 < ‖a‖):χ a=0:=by
    exact houter _ ((ha.trans_le (Nh0 a)).le.trans (le_abs_self _))
   have zac (a:ℝ×ℝ) (ha:2 < ‖a‖):ac a=0:=by
    have hh:=fo (R a.1 a.2) (ha.trans_le (Nh0 a))
    simp only[ac,ar,hh.1,hh.2,zero_div,mul_zero,zero_add,neg_zero]
   have zcc (a:ℝ×ℝ) (ha:2 < ‖a‖):cc a=0:=by
    have hh:=fo (R a.1 a.2) (ha.trans_le (Nh0 a))
    simp only[cc,cr,hh.1,zero_div,mul_zero]
   obtain ⟨f,hf⟩:=Gcut χ cχ zχ 0 0 0
   have hfyc (x:(ℝ×ℝ)×ℝ):f x=yc x:=by
    rw[hf,← ycg]
   obtain ⟨fa,fb,fz,hfa,hfb,hfz⟩:=Sp0 f
   have hfaY (x:(ℝ×ℝ)×ℝ):fa x=deriv (fun a:ℝ=> y (R a x.1.2) x.2) x.1.1:=by
    rw[hfa]
    exact congrArg (fun g:ℝ→ℝ=> deriv g x.1.1) (funext (fun a=> hfyc ((a,x.1.2),x.2)))
   have hfbY (x:(ℝ×ℝ)×ℝ):fb x=deriv (fun b:ℝ=> y (R x.1.1 b) x.2) x.1.2:=by
    rw[hfb]
    exact congrArg (fun g:ℝ→ℝ=> deriv g x.1.2) (funext (fun b=> hfyc ((x.1.1,b),x.2)))
   have hfzY (x:(ℝ×ℝ)×ℝ):fz x=deriv (y (R x.1.1 x.1.2)) x.2:=by
    rw[hfz]
    exact congrArg (fun g:ℝ→ℝ=> deriv g x.2) (funext (fun z=> hfyc (x.1,z)))
   have cys:ContDiff ℝ 1 (Function.uncurry y):=by
    have cc:ContDiff ℝ N (fun x:ℝ×ℝ=> ρ x.1):=hρ.comp contDiff_fst
    exact (cc.mul cy).of_le (by simp[N])
   have mpa (g:SchwartzMap ((ℝ×ℝ)×ℝ) ℝ) (x:(ℝ×ℝ)×ℝ):
     SchwartzMap.smulLeftCLM ℝ pa g x=x.1.1*g x:=by
    simpa only[pa,ContinuousLinearMap.comp_apply,ContinuousLinearMap.coe_fst',smul_eq_mul] using!
     SchwartzMap.smulLeftCLM_apply_apply pa.hasTemperateGrowth g x
   have mpb (g:SchwartzMap ((ℝ×ℝ)×ℝ) ℝ) (x:(ℝ×ℝ)×ℝ):
     SchwartzMap.smulLeftCLM ℝ pb g x=x.1.2*g x:=by
    simpa only[pb,ContinuousLinearMap.comp_apply,ContinuousLinearMap.coe_fst',ContinuousLinearMap.coe_snd',smul_eq_mul] using!
     SchwartzMap.smulLeftCLM_apply_apply pb.hasTemperateGrowth g x
   let v1:=-(SchwartzMap.smulLeftCLM ℝ pa fz)
   let v2:=-(SchwartzMap.smulLeftCLM ℝ pb fz)
   let v3:=(2:ℝ)• f+SchwartzMap.smulLeftCLM ℝ pa fa+SchwartzMap.smulLeftCLM ℝ pb fb
   have bv1 (x:(ℝ×ℝ)×ℝ):v1 x=b1 x.1.1 x.1.2 x.2:=by
    simp only[v1,SchwartzMap.neg_apply,mpa,hfzY,b1]
    ring
   have bv2 (x:(ℝ×ℝ)×ℝ):v2 x=b2 x.1.1 x.1.2 x.2:=by
    simp only[v2,SchwartzMap.neg_apply,mpb,hfzY,b2]
    ring
   have bv3 (x:(ℝ×ℝ)×ℝ):v3 x=b3 x.1.1 x.1.2 x.2:=by
    simp only[v3,SchwartzMap.add_apply,SchwartzMap.smul_apply,smul_eq_mul,mpa,mpb,hfyc,hfaY,hfbY]
    dsimp only[b3,yc]
    linear_combination El0 y cys x.1.1 x.1.2 x.2
   obtain ⟨B,hB⟩:=Sk0 v1 v2 v3
   have hBv (x:(ℝ×ℝ)×ℝ):B x=((b1 x.1.1 x.1.2 x.2,b2 x.1.1 x.1.2 x.2),b3 x.1.1 x.1.2 x.2):=by
    rw[hB,bv1,bv2,bv3]
   obtain ⟨wa,hwa⟩:=Gcut ac cac zac 0 0 0
   obtain ⟨wc1,hwc1⟩:=Gcut cc ccc zcc 1 0 0
   obtain ⟨wc2,hwc2⟩:=Gcut cc ccc zcc 0 1 0
   let W:=wa+SchwartzMap.smulLeftCLM ℝ pa wc1+SchwartzMap.smulLeftCLM ℝ pb wc2
   have ex (a b z:ℝ):a*M 1 0 0 a b z+b*M 0 1 0 a b z=
     (R a b)*deriv (fun r:ℝ=> Y r z) (R a b):=by
    have ha:deriv (fun t:ℝ=> Y (R t b) z) a=M 1 0 0 a b z:=by
     rw[show (fun t:ℝ=> Y (R t b) z)=(fun t:ℝ=> M 0 0 0 t b z) from funext (fun t=> ycg t b z)]
     exact (daG 0 0 0 a b z).deriv
    have hb:deriv (fun t:ℝ=> Y (R a t) z) b=M 0 1 0 a b z:=by
     rw[show (fun t:ℝ=> Y (R a t) z)=(fun t:ℝ=> M 0 0 0 a t z) from funext (fun t=> ycg a t z)]
     exact (dbG 0 0 0 a b z).deriv
    rw[← ha,← hb]
    exact El0 Y (cy.of_le (by simp[N])) a b z
   have wvalue (x:(ℝ×ℝ)×ℝ):W x=ac x.1*Y (R x.1.1 x.1.2) x.2+
     cc x.1*((R x.1.1 x.1.2)*deriv (fun r:ℝ=> Y r x.2) (R x.1.1 x.1.2)):=by
    simp only[W,SchwartzMap.add_apply,mpa,mpb,hwa,hwc1,hwc2]
    rw[← ycg]
    change ac x.1*Y (R x.1.1 x.1.2) x.2+
     x.1.1*(cc x.1*M 1 0 0 x.1.1 x.1.2 x.2)+x.1.2*(cc x.1*M 0 1 0 x.1.1 x.1.2 x.2)=_
    linear_combination cc x.1*(ex x.1.1 x.1.2 x.2)
   have hW (x:(ℝ×ℝ)×ℝ):W x=Ωc x:=by
    rw[wvalue]
    by_cases hr:0 < R x.1.1 x.1.2
    · simp only[Ωc,if_pos hr,Ω]
      change _=-L5 (fun r z:ℝ=> ρ r*Y r z) (R x.1.1 x.1.2) x.2
      rw[product ρ (hρ.of_le (by simp[N])) _ _ hr]
      dsimp only[ac,cc,ar,cr]
      field_simp[ne_of_gt hr]
      ring
    · have hr0:R x.1.1 x.1.2=0:=le_antisymm (le_of_not_gt hr) (Real.sqrt_nonneg _)
      have hh:|R x.1.1 x.1.2| < 1:=by rw[hr0]; norm_num
      have ha:ac x.1=0:=far _ hh
      have hc:cc x.1=0:=fcr _ hh
      simp only[ha,hc,zero_mul,zero_add,Ωc,if_neg hr]
   exact ⟨f,B,W,hfyc,hBv,hW⟩
end BRKWorkspace
