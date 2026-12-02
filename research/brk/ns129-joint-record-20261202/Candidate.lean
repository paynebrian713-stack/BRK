import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  exact (open MeasureTheory Real in by
   as_aux_lemma=>
    let v0:Measure ℝ:=volume
    have IB:(let N:WithTop ℕ∞:= ↑(⊤:ℕ∞)
   let q:ℝ → ℝ → ℝ:=fun s z=> (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
   let Y:ℝ → ℝ → ℝ:=fun r z=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*q (r*cos θ) z)
   let radial:Measure ℝ:=(v0.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=> ENNReal.ofReal r)
   let mu:Measure (ℝ×ℝ):=radial.prod v0
   ∀ rho:ℝ → ℝ,ContDiff ℝ N rho → Function.Even rho →
   (∀ r:ℝ,|r| ≤ 1 → rho r=1) → (∀ r:ℝ,2 ≤ |r| → rho r=0) →
   let y:ℝ → ℝ → ℝ:=fun r z=> rho r*Y r z
   let U:ℝ → ℝ → ℝ:=fun r z=> -deriv (y r) z
   let br:ℝ → ℝ → ℝ:=fun r z=> r*U r z
   let bz:ℝ → ℝ → ℝ:=fun r z=> 2*y r z+r*deriv (fun t:ℝ=> y t z) r
   MemLp (fun x:ℝ×ℝ=> br x.1 x.2) 2 mu ∧
   MemLp (fun x:ℝ×ℝ=> bz x.1 x.2) 2 mu ∧
   Integrable (fun x:ℝ×ℝ=> (br x.1 x.2)^2+(bz x.1 x.2)^2) mu
    ):=by
     as_aux_lemma=>
      let N:WithTop ℕ∞:= ↑(⊤:ℕ∞)
      let q:ℝ → ℝ → ℝ:=fun s z=> (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
      let Y:ℝ → ℝ → ℝ:=fun r z=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*q (r*cos θ) z)
      let radial:Measure ℝ:=(v0.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=> ENNReal.ofReal r)
      let mu:Measure (ℝ×ℝ):=radial.prod v0
      have qreal (s z:ℝ):q s z=exp (s^2-z^2)*cos (2*s*z):=by
       have hr:((((s:ℂ)+(z:ℂ)*Complex.I)^2)).re=s^2-z^2:=by
        simp only [pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
         Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
        ring
       have hi:((((s:ℂ)+(z:ℂ)*Complex.I)^2)).im=2*s*z:=by
        simp only [pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
         Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
        ring
       dsimp [q]
       rw [Complex.exp_re,hr,hi]
      let S:ℝ → ℝ → ℝ:=fun s z=> exp (s^2-z^2)*(2*s*cos (2*s*z)-2*z*sin (2*s*z))
      have de (s z:ℝ):HasDerivAt (fun t:ℝ=> exp (t^2-z^2)) (2*s*exp (s^2-z^2)) s:=by
       have hp:HasDerivAt (fun t:ℝ=> t^2-z^2) (2*s) s:=by
        convert ((hasDerivAt_id s).pow 2).sub_const (z^2) using 1 <;>
         (try ext t) <;> (try simp only [Pi.pow_apply,Pi.neg_apply,id_eq]) <;> ring
       convert hp.exp using 1 <;> ring
      have ha (s z:ℝ):HasDerivAt (fun t:ℝ=> 2*t*z) (2*z) s:=by
       convert ((hasDerivAt_id s).const_mul 2).mul_const z using 1 <;>
        (try ext t) <;> (try simp only [id_eq]) <;> ring
      have dc (s z:ℝ):HasDerivAt (fun t:ℝ=> cos (2*t*z)) (-sin (2*s*z)*(2*z)) s:=
       (ha s z).cos
      have dq (s z:ℝ):HasDerivAt (fun t:ℝ=> q t z) (S s z) s:=by
       simp_rw [qreal]
       convert (de s z).mul (dc s z) using 1 <;> dsimp [S] <;> ring
      have under (f g:ℝ → ℝ → ℝ)
       (hf:ContDiff ℝ 1 (Function.uncurry f))
       (hfg: ∀ x θ:ℝ,HasDerivAt (fun t=> f t θ) (g x θ) x)
       (x:ℝ):HasDerivAt (fun t=> ∫ θ in (0:ℝ)..Real.pi,f t θ)
        (∫ θ in (0:ℝ)..Real.pi,g x θ) x:=by
       as_aux_lemma=>
        have hd:=intervalIntegral.hasFDerivAt_integral_of_contDiffOn
         (μ:=v0) (f:=f) (u:=Set.univ)
         (a:=0) (b:=Real.pi) (x₀:=x) Filter.univ_mem hf.contDiffOn
        have he:(fun θ=> fderiv ℝ (fun t=> f t θ) x)=
         fun θ=> g x θ • (1:ℝ →L[ℝ] ℝ):=by
         funext θ
         ext t
         simp only [fderiv_eq_deriv_mul,(hfg x θ).deriv,
          ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,smul_eq_mul]
        rw [he,intervalIntegral.integral_smul_const] at hd
        simpa using! hd.hasDerivAt
      have hm (r c:ℝ):HasDerivAt (fun t:ℝ=> t*c) c r:=by
       convert (hasDerivAt_id r).mul_const c using 1 <;> (try ext t) <;>
        (try simp only [id_eq]) <;> ring
      have sQ:ContDiff ℝ 1 (fun p:ℝ × ℝ=> exp (p.1^2-p.2^2)*cos (2*p.1*p.2)):=by
       as_aux_lemma=> fun_prop
      have angleR (z:ℝ):ContDiff ℝ 1 (fun p:ℝ × ℝ=> (p.1*cos p.2,z)):=by
       as_aux_lemma=> fun_prop
      have angleZ (r:ℝ):ContDiff ℝ 1 (fun p:ℝ × ℝ=> (r*cos p.2,p.1)):=by
       as_aux_lemma=> fun_prop
      have RC (f g:ℝ → ℝ → ℝ) (w:ℝ → ℝ)
       (hf:ContDiff ℝ 1 (Function.uncurry f)) (hw:ContDiff ℝ 1 w)
       (hfg: ∀ s z:ℝ,HasDerivAt (fun t:ℝ=> f t z) (g s z) s)
       (r z:ℝ):HasDerivAt
       (fun t:ℝ=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*f (t*cos θ) z))
       ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*cos θ*g (r*cos θ) z)) r:=by
       as_aux_lemma=>
        have hc:ContDiff ℝ 1 (Function.uncurry (fun r θ:ℝ=> w θ*f (r*cos θ) z)):=by
         simpa only [Function.uncurry,Function.comp_def] using!
          (hw.comp contDiff_snd).mul (hf.comp (angleR z))
        have hd:=under (fun r θ:ℝ=> w θ*f (r*cos θ) z)
         (fun r θ:ℝ=> w θ*cos θ*g (r*cos θ) z) hc
         (fun r θ=> by
          have hh:HasDerivAt (fun t:ℝ=> w θ*f (t*cos θ) z)
           (w θ*(g (r*cos θ) z*cos θ)) r:=by
           have hc:HasDerivAt (fun t:ℝ=> f (t*cos θ) z)
            (g (r*cos θ) z*cos θ) r:=by
            simpa only [Function.comp_def] using!
             HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ)
              (h₂:=fun t:ℝ=> f t z) (h:=fun t:ℝ=> t*cos θ)
              r (hfg (r*cos θ) z) (hm r (cos θ))
           exact hc.const_mul (w θ)
          exact hh.congr_deriv (by ring)) r
        exact hd.const_mul (2/Real.pi)
      have AC (f g:ℝ → ℝ → ℝ) (w:ℝ → ℝ)
       (hf:ContDiff ℝ 1 (Function.uncurry f)) (hw:ContDiff ℝ 1 w)
       (hfg: ∀ s z:ℝ,HasDerivAt (f s) (g s z) z)
       (r z:ℝ):HasDerivAt
       (fun t:ℝ=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*f (r*cos θ) t))
       ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*g (r*cos θ) z)) z:=by
       as_aux_lemma=>
        have hc:ContDiff ℝ 1 (Function.uncurry (fun z θ:ℝ=> w θ*f (r*cos θ) z)):=by
         simpa only [Function.uncurry,Function.comp_def] using!
          (hw.comp contDiff_snd).mul (hf.comp (angleZ r))
        have hh:=under (fun z θ:ℝ=> w θ*f (r*cos θ) z)
         (fun z θ:ℝ=> w θ*g (r*cos θ) z) hc
         (fun z θ=> (hfg (r*cos θ) z).const_mul (w θ)) z
        exact hh.const_mul (2/Real.pi)
      have smoothQ:ContDiff ℝ 1 (Function.uncurry q):=by
       have hq:Function.uncurry q=(fun p:ℝ × ℝ=> exp (p.1^2-p.2^2)*cos (2*p.1*p.2)):=by
        funext p
        exact qreal p.1 p.2
       rw [hq]
       exact sQ
      have smoothW0:ContDiff ℝ 1 (fun θ:ℝ=> (sin θ)^2):=by
       as_aux_lemma=> fun_prop
      let I:ℝ → ℝ → ℝ:=fun r z=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*cos θ*S (r*cos θ) z)
      have dy (r z:ℝ):HasDerivAt (fun t:ℝ=> Y t z) (I r z) r:=by
       simpa only [Y,I] using! RC q S (fun θ:ℝ=> (sin θ)^2) smoothQ smoothW0 dq r z
      let Z:ℝ → ℝ → ℝ:=fun s z=> exp (s^2-z^2)*(-2*z*cos (2*s*z)-2*s*sin (2*s*z))
      have dez (s z:ℝ):HasDerivAt (fun t:ℝ=> exp (s^2-t^2)) (-2*z*exp (s^2-z^2)) z:=by
       have hp:HasDerivAt (fun t:ℝ=> s^2-t^2) (-2*z) z:=by
        convert ((hasDerivAt_id z).pow 2).const_sub (s^2) using 1 <;>
         (try ext t) <;> (try simp only [Pi.pow_apply,id_eq]) <;> ring
       convert hp.exp using 1 <;> ring
      have haz (s z:ℝ):HasDerivAt (fun t:ℝ=> 2*s*t) (2*s) z:=by
       convert (hasDerivAt_id z).const_mul (2*s) using 1 <;>
        (try ext t) <;> (try simp only [id_eq]) <;> ring
      have dcz (s z:ℝ):HasDerivAt (fun t:ℝ=> cos (2*s*t)) (-sin (2*s*z)*(2*s)) z:=
       (haz s z).cos
      have dqz (s z:ℝ):HasDerivAt (q s) (Z s z) z:=by
       have heq:q s=fun t:ℝ=> exp (s^2-t^2)*cos (2*s*t):=funext (qreal s)
       rw [heq]
       convert (dez s z).mul (dcz s z) using 1 <;> dsimp [Z] <;> ring
      let J:ℝ → ℝ → ℝ:=fun r z=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*Z (r*cos θ) z)
      have dzY (r z:ℝ):HasDerivAt (Y r) (J r z) z:=by
       simpa only [Y,J] using! AC q Z (fun θ:ℝ=> (sin θ)^2) smoothQ smoothW0 dqz r z
      have avgConst (f:ℝ → ℝ) (M:ℝ) (h: ∀ θ:ℝ,|f θ| ≤ M):
       |(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,f θ)| ≤ 2*M:=by
       as_aux_lemma=>
        have hi:=intervalIntegral.norm_integral_le_of_norm_le_const
         (a:=(0:ℝ)) (b:=Real.pi) (f:=f) (C:=M)
         (fun θ _=> by simpa only [norm_eq_abs] using h θ)
        have hi': |∫ θ in (0:ℝ)..Real.pi,f θ| ≤ M*Real.pi:=by
         simpa only [norm_eq_abs,sub_zero,abs_of_pos pi_pos] using hi
        rw [abs_mul,abs_of_pos (div_pos (by norm_num:(0:ℝ)<2) pi_pos)]
        calc
         _ ≤ (2/Real.pi)*(M*Real.pi):=mul_le_mul_of_nonneg_left hi' (by positivity)
         _=2*M:=by field_simp [pi_ne_zero]
      have trigSq (θ:ℝ):(sin θ)^2 ≤ 1 ∧ (cos θ)^2 ≤ 1:=by
       constructor <;> nlinarith [sin_sq_add_cos_sq θ,sq_nonneg (sin θ),sq_nonneg (cos θ)]
      have rcBound (r θ:ℝ): |r*cos θ| ≤ |r|:=by
       rw [abs_mul]
       have hc:=abs_cos_le_one θ
       nlinarith [abs_nonneg r]
      have qBound (s r z:ℝ) (hs: |s| ≤ |r|): |q s z| ≤ exp (r^2-z^2):=by
       rw [qreal,abs_mul,abs_of_pos (exp_pos _)]
       have he:exp (s^2-z^2) ≤ exp (r^2-z^2):=
        exp_le_exp.mpr (sub_le_sub_right (sq_le_sq.mpr hs) _)
       calc
        _ ≤ exp (s^2-z^2)*1:=mul_le_mul_of_nonneg_left (abs_cos_le_one _) (le_of_lt (exp_pos _))
        _ ≤ exp (r^2-z^2):=by simpa only [mul_one] using he
      have SBound (s r z:ℝ) (hs: |s| ≤ |r|):
       |S s z| ≤ 2*(|r|+|z|)*exp (r^2-z^2):=by
       have ha: |2*s*cos (2*s*z)| ≤ 2*|s|:=by
        rw [abs_mul,abs_mul,abs_of_pos (by norm_num:(0:ℝ)<2)]
        nlinarith [abs_cos_le_one (2*s*z),abs_nonneg s]
       have hb: |2*z*sin (2*s*z)| ≤ 2*|z|:=by
        rw [abs_mul,abs_mul,abs_of_pos (by norm_num:(0:ℝ)<2)]
        nlinarith [abs_sin_le_one (2*s*z),abs_nonneg z]
       have hab: |2*s*cos (2*s*z)-2*z*sin (2*s*z)| ≤ 2*(|r|+|z|):=by
        have hh:=norm_sub_le (2*s*cos (2*s*z)) (2*z*sin (2*s*z))
        simp only [norm_eq_abs] at hh
        linarith
       have he:exp (s^2-z^2) ≤ exp (r^2-z^2):=
        exp_le_exp.mpr (sub_le_sub_right (sq_le_sq.mpr hs) _)
       dsimp only [S]
       rw [abs_mul,abs_of_pos (exp_pos _)]
       calc
        _ ≤ exp (r^2-z^2)*(2*(|r|+|z|)):=
         mul_le_mul he hab (abs_nonneg _) (le_of_lt (exp_pos _))
        _=_:=by ring
      have YBound (r z:ℝ): |Y r z| ≤ 2*exp (r^2-z^2):=by
       apply avgConst
       intro θ
       rw [abs_mul,abs_of_nonneg (sq_nonneg _)]
       calc
        _ ≤ 1*exp (r^2-z^2):=
         mul_le_mul (trigSq θ).1 (qBound (r*cos θ) r z (rcBound r θ))
          (abs_nonneg _) (by norm_num)
        _=_:=one_mul _
      have IBound (r z:ℝ): |I r z| ≤ 4*(|r|+|z|)*exp (r^2-z^2):=by
       have hw (θ:ℝ): |(sin θ)^2*cos θ| ≤ 1:=by
        rw [abs_mul,abs_of_nonneg (sq_nonneg _)]
        calc
         _ ≤ 1*1:=mul_le_mul (trigSq θ).1 (abs_cos_le_one θ) (abs_nonneg _) (by norm_num)
         _=_:=by norm_num
       have hh:=avgConst (fun θ:ℝ=> (sin θ)^2*cos θ*S (r*cos θ) z)
        (2*(|r|+|z|)*exp (r^2-z^2)) (fun θ=> by
         rw [abs_mul]
         calc
          _ ≤ 1*(2*(|r|+|z|)*exp (r^2-z^2)):=
           mul_le_mul (hw θ) (SBound (r*cos θ) r z (rcBound r θ)) (abs_nonneg _) (by norm_num)
          _=_:=one_mul _)
       dsimp only [I]
       convert hh using 1 <;> ring
      have cJ:Continuous (Function.uncurry J):=by
       have hf:ContDiff ℝ 0 (fun x:(ℝ × ℝ) × ℝ=> (sin x.2)^2*Z (x.1.1*cos x.2) x.1.2):=by
        dsimp only [Z]
        fun_prop
       have hc:=hf.parametric_intervalIntegral (μ:=v0) (a:=0) (b:=Real.pi)
       simpa only [Function.uncurry,J] using! hc.continuous.const_mul (2/Real.pi)
      have cY:Continuous (Function.uncurry Y):=by
       have hf:ContDiff ℝ 0 (fun x:(ℝ×ℝ)×ℝ=> (sin x.2)^2*q (x.1.1*cos x.2) x.1.2):=by
        simp_rw [qreal]
        fun_prop
       have hc:=hf.parametric_intervalIntegral (μ:=v0) (a:=0) (b:=Real.pi)
       simpa only [Function.uncurry,Y] using! hc.continuous.const_mul (2/Real.pi)
      have cI:Continuous (Function.uncurry I):=by
       have hf:ContDiff ℝ 0 (fun x:(ℝ×ℝ)×ℝ=> (sin x.2)^2*cos x.2*S (x.1.1*cos x.2) x.1.2):=by
        dsimp only [S]
        fun_prop
       have hc:=hf.parametric_intervalIntegral (μ:=v0) (a:=0) (b:=Real.pi)
       simpa only [Function.uncurry,I] using! hc.continuous.const_mul (2/Real.pi)
      let G:ℝ → ℝ:=fun z=> (1+z^2)*exp (4-z^2)
      have Ysmall (r z:ℝ) (hr:0 ≤ r) (hb:r ≤ 2): |Y r z| ≤ 2*G z:=by
       have he:exp (r^2-z^2) ≤ exp (4-z^2):=exp_le_exp.mpr (by nlinarith only [sq_nonneg (r-2),mul_nonneg hr (sub_nonneg.mpr hb)])
       calc
        _ ≤ 2*exp (r^2-z^2):=YBound r z
        _ ≤ 2*exp (4-z^2):=mul_le_mul_of_nonneg_left he (by norm_num)
        _ ≤ _:=by dsimp only [G];nlinarith only [mul_nonneg (sq_nonneg z) (exp_pos (4-z^2)).le]
      have IJsmall (K:ℝ → ℝ → ℝ) (hK: ∀ r z,|K r z| ≤ 4*(|r|+|z|)*exp (r^2-z^2)) (r z:ℝ) (hr:0 ≤ r) (hb:r ≤ 2):
       |K r z| ≤ 12*G z:=by
       have he:exp (r^2-z^2) ≤ exp (4-z^2):=exp_le_exp.mpr (by nlinarith only [mul_nonneg hr (sub_nonneg.mpr hb)])
       have hz: |z| ≤ 1+z^2:=by nlinarith only [sq_nonneg (|z|-1),sq_abs z]
       have hp:4*(|r|+|z|) ≤ 12*(1+z^2):=by rw [abs_of_nonneg hr];linarith only [hb,hz,sq_nonneg z]
       calc
        _ ≤ 4*(|r|+|z|)*exp (r^2-z^2):=hK r z
        _ ≤ 12*(1+z^2)*exp (4-z^2):=mul_le_mul hp he (exp_pos _).le (by positivity)
        _=_:=by dsimp only [G];ring
      have ZBound (s r z:ℝ) (hs: |s| ≤ |r|): |Z s z| ≤ 2*(|r|+|z|)*exp (r^2-z^2):=by
       dsimp only [Z]
       rw [abs_mul,abs_of_pos (exp_pos _)]
       have he:exp (s^2-z^2) ≤ exp (r^2-z^2):=exp_le_exp.mpr (by nlinarith only [(sq_le_sq).2 hs])
       have hp: |-2*z*cos (2*s*z)-2*s*sin (2*s*z)| ≤ 2*(|r|+|z|):=by
        calc
         _ ≤ |-2*z*cos (2*s*z)|+|2*s*sin (2*s*z)|:=abs_sub _ _
         _ ≤ 2*|z|+2*|s|:=by
          simp only [abs_mul,abs_neg,abs_of_pos (by norm_num:(0:ℝ)<2)]
          exact add_le_add
           (by simpa only [mul_one] using mul_le_mul_of_nonneg_left (abs_cos_le_one (2*s*z)) (mul_nonneg (by norm_num:(0:ℝ)≤2) (abs_nonneg z)))
           (by simpa only [mul_one] using mul_le_mul_of_nonneg_left (abs_sin_le_one (2*s*z)) (mul_nonneg (by norm_num:(0:ℝ)≤2) (abs_nonneg s)))
         _ ≤ _:=by linarith only [hs]
       calc
        _ ≤ exp (r^2-z^2)*(2*(|r|+|z|)):=mul_le_mul he hp (abs_nonneg _) (exp_pos _).le
        _=_:=by ring
      have JBound (r z:ℝ): |J r z| ≤ 4*(|r|+|z|)*exp (r^2-z^2):=by
       have hh:=avgConst (fun t:ℝ=> (sin t)^2*Z (r*cos t) z) (2*(|r|+|z|)*exp (r^2-z^2))
        (fun t=> by
         rw [abs_mul,abs_of_nonneg (sq_nonneg _)]
         exact (mul_le_mul (trigSq t).1 (ZBound _ r z (rcBound r t)) (abs_nonneg _) (by positivity)).trans_eq (one_mul _))
       dsimp only [J]
       calc
        _ ≤ 2*(2*(|r|+|z|)*exp (r^2-z^2)):=hh
        _=_:=by ring
      have mG:MemLp G 2 v0:=by
       apply (memLp_two_iff_integrable_sq (by dsimp only [G];fun_prop)).2
       have hn (n:ℕ):Integrable (fun z:ℝ=> z^n*exp (-(2:ℝ)*z^2)):=by
        simpa only [rpow_natCast] using integrable_rpow_mul_exp_neg_mul_sq (b:=(2:ℝ)) (by norm_num) (s:=(n:ℝ)) (by have h:=Nat.cast_nonneg (α:=ℝ) n;linarith)
       have hi:=(((hn 0).add ((hn 2).const_mul 2)).add (hn 4)).const_mul (exp 8)
       convert hi using 1
       ext z
       dsimp only [G]
       simp only [Pi.add_apply,pow_zero,one_mul]
       have he:(exp (4-z^2))^2=exp 8*exp (-(2:ℝ)*z^2):=by
        rw [pow_two,← exp_add,← exp_add]
        apply congrArg exp
        ring
       rw [mul_pow,he]
       ring
      change ∀ rho:ℝ → ℝ,_
      intro rho hrho heven hinner houter
      let y:ℝ → ℝ → ℝ:=fun r z=> rho r*Y r z
      let U:ℝ → ℝ → ℝ:=fun r z=> -deriv (y r) z
      let br:ℝ → ℝ → ℝ:=fun r z=> r*U r z
      let bz:ℝ → ℝ → ℝ:=fun r z=> 2*y r z+r*deriv (fun t:ℝ=> y t z) r
      change MemLp (fun x:ℝ×ℝ=> br x.1 x.2) 2 mu ∧
      MemLp (fun x:ℝ×ℝ=> bz x.1 x.2) 2 mu ∧
      Integrable (fun x:ℝ×ℝ=> (br x.1 x.2)^2+(bz x.1 x.2)^2) mu
      have hrho1:ContDiff ℝ 1 rho:=hrho.of_le (by simp [N])
      have cdR:Continuous (deriv rho):=hrho1.continuous_deriv_one
      have RZ (r:ℝ) (hr:(2:ℝ) ≤ r):rho r=0:=houter r (by rw [abs_of_nonneg (by linarith)];exact hr)
      have DZ (r:ℝ) (hr:(2:ℝ) ≤ r):deriv rho r=0:=by
       have hc: ∀ x ∈ Set.Icc (2:ℝ) (r+1),rho x=(0:ℝ):=fun x hx=> RZ x hx.1
       have hh:=(hasDerivWithinAt_const r (Set.Icc (2:ℝ) (r+1)) (0:ℝ)).congr_of_mem hc ⟨hr,by linarith⟩
       exact hh.deriv_eq_zero (uniqueDiffOn_Icc (by linarith:(2:ℝ)<r+1) r ⟨hr,by linarith⟩)
      have CL (p:ℝ → ℝ) (hc:Continuous p) (hz: ∀ r,(2:ℝ) ≤ r → p r=0):
       MemLp p 2 radial:=by
       apply (memLp_two_iff_integrable_sq hc.aestronglyMeasurable).2
       dsimp only [radial]
       rw [integrable_withDensity_iff_integrable_smul'
        (by fun_prop) (Filter.Eventually.of_forall (fun r=> ENNReal.ofReal_lt_top))]
       have hi:=(continuous_id.mul (hc.pow 2)).integrableOn_Icc (μ:=v0) (a:=0) (b:=2)
       have hind:=hi.integrable_indicator measurableSet_Icc
       apply hind.restrict.congr
       filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
       by_cases hab:r ∈ Set.Icc (0:ℝ) 2
       · simp [hab,ENNReal.toReal_ofReal hr.le,smul_eq_mul]
       · have hb:(2:ℝ) ≤ r:=by by_contra hh;exact hab ⟨hr.le,le_of_lt (lt_of_not_ge hh)⟩
         simp [hab,hz r hb]
      let p0:ℝ → ℝ:=fun r=> |r*rho r|
      let p1:ℝ → ℝ:=fun r=> |2*rho r+r*deriv rho r|
      have mp0:MemLp p0 2 radial:=CL _ (continuous_id.mul hrho.continuous).abs
       (fun r hr=> by dsimp only [p0];rw [RZ r hr];simp)
      have mp1:MemLp p1 2 radial:=CL _ ((hrho.continuous.const_mul 2).add (continuous_id.mul cdR)).abs
       (fun r hr=> by dsimp only [p1];rw [RZ r hr,DZ r hr];simp)
      have brEq (r z:ℝ):br r z= -(r*rho r)*J r z:=by
       have hy:deriv (y r) z=rho r*J r z:=by
        dsimp only [y]
        exact ((dzY r z).const_mul (rho r)).deriv
       dsimp only [br,U]
       rw [hy]
       ring
      have bzEq (r z:ℝ):bz r z=(2*rho r+r*deriv rho r)*Y r z+(r*rho r)*I r z:=by
       have hy:deriv (fun t:ℝ=> y t z) r=deriv rho r*Y r z+rho r*I r z:=
        ((hrho1.differentiable_one r).hasDerivAt.mul (dy r z)).deriv
       dsimp only [bz,y]
       rw [hy]
       ring
      have cbr:Continuous (fun x:ℝ×ℝ=> br x.1 x.2):=by
       have he:(fun x:ℝ×ℝ=> br x.1 x.2)=(fun x=> -(x.1*rho x.1)*J x.1 x.2):=funext (fun x=> brEq x.1 x.2)
       rw [he]
       exact ((continuous_fst.mul (hrho.continuous.comp continuous_fst)).neg).mul cJ
      have cbz:Continuous (fun x:ℝ×ℝ=> bz x.1 x.2):=by
       have he:(fun x:ℝ×ℝ=> bz x.1 x.2)=(fun x=> (2*rho x.1+x.1*deriv rho x.1)*Y x.1 x.2+(x.1*rho x.1)*I x.1 x.2):=funext (fun x=> bzEq x.1 x.2)
       rw [he]
       exact ((((hrho.continuous.comp continuous_fst).const_mul 2).add (continuous_fst.mul (cdR.comp continuous_fst))).mul cY).add
        ((continuous_fst.mul (hrho.continuous.comp continuous_fst)).mul cI)
      letI:SigmaFinite radial:=SigmaFinite.withDensity_ofReal (μ:=v0.restrict (Set.Ioi (0:ℝ))) id
      have PL (p q:ℝ → ℝ) (hp:MemLp p 2 radial) (hq:MemLp q 2 v0):
       MemLp (fun x:ℝ×ℝ=> p x.1*q x.2) 2 mu:=by
       apply (memLp_two_iff_integrable_sq
        ((hp.aestronglyMeasurable.comp_fst).mul (hq.aestronglyMeasurable.comp_snd))).2
       simpa only [Pi.mul_apply,mul_pow] using hp.integrable_sq.mul_prod hq.integrable_sq
      have RP: ∀ᵐ r ∂radial,0 < r:=by
       dsimp only [radial]
       rw [ae_withDensity_iff (by fun_prop)]
       filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
       exact fun _=> hr
      have PP: ∀ᵐ x ∂mu,0 < x.1:=by
       apply (Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
       filter_upwards [RP] with r hr
       exact Filter.Eventually.of_forall (fun z:ℝ=> hr)
      have mbr:MemLp (fun x:ℝ×ℝ=> br x.1 x.2) 2 mu:=by
       apply ((PL p0 G mp0 mG).const_mul 12).mono' cbr.aestronglyMeasurable
       filter_upwards [PP] with x hx
       rw [norm_eq_abs,brEq,abs_mul,abs_neg]
       by_cases hb:x.1 ≤ 2
       · have hh:=mul_le_mul_of_nonneg_left (IJsmall J JBound x.1 x.2 hx.le hb) (abs_nonneg (x.1*rho x.1))
         change |x.1*rho x.1| *|J x.1 x.2| ≤ _
         dsimp only [p0]
         nlinarith only [hh]
       · simp [p0,RZ x.1 (le_of_not_ge hb)]
      have mbz:MemLp (fun x:ℝ×ℝ=> bz x.1 x.2) 2 mu:=by
       apply (((PL p1 G mp1 mG).const_mul 2).add ((PL p0 G mp0 mG).const_mul 12)).mono' cbz.aestronglyMeasurable
       filter_upwards [PP] with x hx
       rw [norm_eq_abs,bzEq]
       by_cases hb:x.1 ≤ 2
       · calc
         _ ≤ |(2*rho x.1+x.1*deriv rho x.1)*Y x.1 x.2|+|(x.1*rho x.1)*I x.1 x.2|:=abs_add_le _ _
         _ ≤ |2*rho x.1+x.1*deriv rho x.1| *(2*G x.2)+|x.1*rho x.1| *(12*G x.2):=by
          have h1:=mul_le_mul_of_nonneg_left (Ysmall x.1 x.2 hx.le hb) (abs_nonneg (2*rho x.1+x.1*deriv rho x.1))
          have h2:=mul_le_mul_of_nonneg_left (IJsmall I IBound x.1 x.2 hx.le hb) (abs_nonneg (x.1*rho x.1))
          simpa only [abs_mul] using add_le_add h1 h2
         _=_:=by dsimp only [p0,p1,Pi.add_apply];ring
       · simp [p0,p1,RZ x.1 (le_of_not_ge hb),DZ x.1 (le_of_not_ge hb)]
      exact ⟨mbr,mbz,mbr.integrable_sq.add mbz.integrable_sq⟩
    dbg_trace "joint B reached"
    have IS:(let a:ℝ:=1/4
   let b:ℝ:=1/2
   let Hyp:(ℝ → ℝ) → ℝ → ℝ → Prop:=fun chi C0 C1=>
    ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a,chi r=1) ∧ (∀ r,b ≤ r → chi r=0) ∧
    0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r,0 ≤ r → |chi r| ≤ C0) ∧ (∀ r,0 ≤ r → |deriv chi r| ≤ C1)
   let radial:Measure ℝ:=(v0.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=> ENNReal.ofReal r)
   let mu:Measure (ℝ×ℝ):=radial.prod v0
   let A:ℝ → ℝ:=fun z=> exp (-(z^2))
   let B:ℝ → ℝ:=fun z=> -2*z*exp (-(z^2))
   ∀ chi:ℝ → ℝ,∀ C0 C1:ℝ,Hyp chi C0 C1 →
   ∀ d:ℝ,0 < d → d ≤ a → ∀ gamma sigma:ℝ,
   let ell:ℝ:=(d^4)⁻¹
   let Al:ℝ → ℝ:=fun z=> A (z/ell)
   let f:ℝ → ℝ:=fun r=> chi r/(r^2+d^2)
   let g:ℝ → ℝ:=fun r=> -(chi r*log (r^2+d^2))/2
   let F:ℝ → ℝ → ℝ:=fun r z=> gamma*(f r*Al z+sigma*g r*B z)
   let J:ℝ → ℝ → ℝ:=fun r z=> -deriv (F r) z
   let jr:ℝ → ℝ → ℝ:=fun r z=> deriv (fun t:ℝ=> J t z) r
   let jz:ℝ → ℝ → ℝ:=fun r z=> deriv (J r) z
   MemLp (fun x:ℝ×ℝ=> F x.1 x.2) 2 mu ∧
   MemLp (fun x:ℝ×ℝ=> J x.1 x.2) 2 mu ∧
   MemLp (fun x:ℝ×ℝ=> jr x.1 x.2) 2 mu ∧
   MemLp (fun x:ℝ×ℝ=> jz x.1 x.2) 2 mu ∧
   MemLp (fun x:ℝ×ℝ=> x.1*F x.1 x.2) 2 mu ∧
   MemLp (fun x:ℝ×ℝ=> x.1^2*F x.1 x.2) ⊤ mu ∧
   (∀ r:ℝ,Integrable (F r) v0) ∧
   (∀ r z:ℝ,0 ≤ r → |r^2*F r z| ≤ (abs gamma)*C0*(1+(abs sigma)))
    ):=by
     as_aux_lemma=>
      have oldG:(let A:ℝ → ℝ:=fun z=> exp (-(z^2))
      let B:ℝ → ℝ:=fun z=> -2*z*exp (-(z^2))
      let H:ℝ → ℝ:=fun z=> (2-4*z^2)*exp (-(z^2))
      let D3:ℝ → ℝ:=fun z=> (12*z-8*z^3)*exp (-(z^2))
      (∀ z:ℝ,deriv A z=B z ∧ deriv B z= -H z ∧ deriv (deriv B) z=D3 z ∧ |B z| ≤ 1) ∧
      MemLp A 2 v0 ∧
      MemLp B 2 v0 ∧
      MemLp H 2 v0 ∧
      MemLp (deriv (deriv B)) 2 v0 ∧
      (∀ ell:ℝ,0 < ell → let Al:ℝ → ℝ:=fun z=> A (z/ell)
       MemLp Al 2 v0 ∧
       MemLp (deriv Al) 2 v0 ∧
       MemLp (deriv (deriv Al)) 2 v0)
      ):=by
       let A:ℝ → ℝ:=fun z=> exp (-(z^2))
       let B:ℝ → ℝ:=fun z=> -2*z*exp (-(z^2))
       let H:ℝ → ℝ:=fun z=> (2-4*z^2)*exp (-(z^2))
       let D3:ℝ → ℝ:=fun z=> (12*z-8*z^3)*exp (-(z^2))
       change (∀ z:ℝ,deriv A z=B z ∧ deriv B z= -H z ∧ deriv (deriv B) z=D3 z ∧ |B z| ≤ 1) ∧
        MemLp A 2 v0 ∧
        MemLp B 2 v0 ∧
        MemLp H 2 v0 ∧
        MemLp (deriv (deriv B)) 2 v0 ∧
        (∀ ell:ℝ,0 < ell → let Al:ℝ → ℝ:=fun z=> A (z/ell)
         MemLp Al 2 v0 ∧
         MemLp (deriv Al) 2 v0 ∧
         MemLp (deriv (deriv Al)) 2 v0)
       let Gau (b:ℝ) (n:ℕ):ℝ → ℝ:=fun z=> z ^ n * exp (-b * z ^ 2)
       have hm (b:ℝ) (hb:0 < b) (n:ℕ):MemLp (Gau b n) 2 v0:=by
        apply (memLp_two_iff_integrable_sq (by dsimp [Gau];fun_prop)).2
        have h:=integrable_rpow_mul_exp_neg_mul_sq (b:=2*b) (by positivity)
         (s:=((n*2:ℕ):ℝ)) (lt_of_lt_of_le (by norm_num:(-1:ℝ) < 0) (Nat.cast_nonneg _))
        have hi:Integrable (fun z:ℝ=> z ^ (n*2) * exp (-(2*b)*z^2)):=by
         simpa only [rpow_natCast] using h
        convert hi using 1
        ext z
        dsimp [Gau]
        rw [mul_pow,← pow_mul,pow_two (exp (-b*z^2)),← exp_add]
        congr 1 <;> ring
       have dA (z:ℝ):HasDerivAt A (B z) z:=by
        dsimp only [A,B]
        convert (((hasDerivAt_id z).pow 2).neg).exp using 1 <;> (try ext t) <;> (try simp) <;> ring
       have dB (z:ℝ):HasDerivAt B (-H z) z:=by
        have hp:HasDerivAt (fun t:ℝ=> -2*t) (-2) z:=by
         convert (hasDerivAt_id z).const_mul (-2) using 1 <;> simp
        have he:HasDerivAt (fun t:ℝ=> -(t^2)) (-2*z) z:=by
         convert ((hasDerivAt_id z).pow 2).neg using 1 <;> (try ext t) <;> (try simp) <;> ring
        convert hp.mul he.exp using 1 <;> (try ext t) <;> dsimp only [B,H] <;> (try simp) <;> ring
       have bDer:deriv B=fun z=> -H z:=funext (fun z=> (dB z).deriv)
       have mA:MemLp A 2 v0:=by
        simpa only [Gau,A,pow_zero,one_mul,neg_one_mul] using hm 1 (by norm_num) 0
       have mB:MemLp B 2 v0:=by
        convert (hm 1 (by norm_num) 1).const_mul (-2) using 1 <;> ext z <;> simp [B,Gau,pow_one] <;> ring
       have mH:MemLp H 2 v0:=by
        convert ((hm 1 (by norm_num) 0).const_mul 2).sub ((hm 1 (by norm_num) 2).const_mul 4) using 1
        ext z
        simp only [H,Gau,pow_zero,one_mul,neg_one_mul,Pi.sub_apply]
        ring
       have dH (z:ℝ):HasDerivAt H (-D3 z) z:=by
        have hp:HasDerivAt (fun t:ℝ=> 2-4*t^2) (-8*z) z:=by
         convert (((hasDerivAt_id z).pow 2).const_mul 4).const_sub 2 using 1 <;> (try ext t) <;> simp <;> ring
        have he:HasDerivAt (fun t:ℝ=> -(t^2)) (-2*z) z:=by
         convert ((hasDerivAt_id z).pow 2).neg using 1 <;> (try ext t) <;> simp <;> ring
        convert hp.mul he.exp using 1 <;> (try ext t) <;> dsimp only [H,D3] <;> (try simp) <;> ring
       have dBB (z:ℝ):HasDerivAt (deriv B) (D3 z) z:=by
        rw [bDer]
        convert (dH z).neg using 1 <;> simp
       have bbDer:deriv (deriv B)=D3:=funext (fun z=> (dBB z).deriv)
       have mD3:MemLp D3 2 v0:=by
        convert ((hm 1 (by norm_num) 1).const_mul 12).sub ((hm 1 (by norm_num) 3).const_mul 8) using 1
        ext z
        simp only [D3,Gau,neg_one_mul,pow_one,Pi.sub_apply]
        ring
       have bBound (z:ℝ): |B z| ≤ 1:=by
        have hs:2*|z| ≤ exp (z^2):=by
         have he:=add_one_le_exp (z^2)
         nlinarith only [he,sq_nonneg (|z|-1),sq_abs z]
        have hm:=mul_le_mul_of_nonneg_right hs (exp_pos (-(z^2))).le
        have he:exp (z^2)*exp (-(z^2))=1:=by rw [← exp_add];simp
        rw [he] at hm
        simpa only [B,abs_mul,abs_of_pos (exp_pos _),abs_neg,abs_of_nonneg (by norm_num:(0:ℝ)≤2)] using hm
       refine ⟨fun z=> ⟨(dA z).deriv,(dB z).deriv,(dBB z).deriv,bBound z⟩,mA,mB,mH,?_,?_⟩
       · rw [bbDer];exact mD3
       · intro ell hell
         dsimp only
         have hd (z:ℝ):HasDerivAt (fun t:ℝ=> A (t/ell)) (ell⁻¹*B (z/ell)) z:=by
          simpa only [Function.comp_def,one_div,mul_comm] using!
           HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=A) (h:=fun t:ℝ=> t/ell)
            z (dA (z/ell)) ((hasDerivAt_id z).div_const ell)
         have df:deriv (fun z:ℝ=> A (z/ell))=(fun z=> ell⁻¹*B (z/ell)):=funext (fun z=> (hd z).deriv)
         have hd2 (z:ℝ):HasDerivAt (deriv (fun z:ℝ=> A (z/ell))) (ell⁻¹^2*(-H (z/ell))) z:=by
          rw [df]
          have h:=(HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=B) (h:=fun t:ℝ=> t/ell)
           z (dB (z/ell)) ((hasDerivAt_id z).div_const ell)).const_mul (ell⁻¹)
          convert h using 1 <;> (try ext t) <;> simp only [Function.comp_def,one_div] <;> ring
         have df2:deriv (deriv (fun z:ℝ=> A (z/ell)))=(fun z=> ell⁻¹^2*(-H (z/ell))):=funext (fun z=> (hd2 z).deriv)
         have scaling {f:ℝ → ℝ} (hc:Continuous f) (hm:MemLp f 2 v0) (c:ℝ):
          MemLp (fun z:ℝ=> c*f (z/ell)) 2 v0:=by
          have h:=hm.integrable_sq.comp_mul_left' (inv_ne_zero hell.ne')
          have hi:Integrable (fun z:ℝ=> (f (z/ell))^2):=by
           simpa only [div_eq_mul_inv,mul_comm] using h
          apply (memLp_two_iff_integrable_sq (by fun_prop)).2
          simpa only [mul_pow] using hi.const_mul (c^2)
         refine ⟨?_,?_,?_⟩
         · simpa only [one_mul] using scaling (f:=A) (by dsimp [A];fun_prop) mA 1
         · rw [df];exact scaling (f:=B) (by dsimp [B];fun_prop) mB (ell⁻¹)
         · rw [df2]
           convert scaling (f:=H) (by dsimp [H];fun_prop) mH (-(ell⁻¹^2)) using 1
           ext z
           ring
      have oldR:(let a:ℝ:=1/4
      let b:ℝ:=1/2
      let Hyp:(ℝ → ℝ) → ℝ → ℝ → Prop:=fun chi C0 C1=>
       ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a,chi r=1) ∧ (∀ r,b ≤ r → chi r=0) ∧
       0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r,0 ≤ r → |chi r| ≤ C0) ∧ (∀ r,0 ≤ r → |deriv chi r| ≤ C1)
      let ff:(ℝ → ℝ) → ℝ → ℝ → ℝ:=fun chi d r=> chi r/(r^2+d^2)
      let gg:(ℝ → ℝ) → ℝ → ℝ → ℝ:=fun chi d r=> -(chi r*log (r^2+d^2))/2
      ∀ chi:ℝ → ℝ,∀ C0 C1:ℝ,Hyp chi C0 C1 → ∀ d:ℝ,0 < d → d ≤ a →
      ∀ r:ℝ,0 ≤ r → r^2*|ff chi d r| ≤ C0 ∧ r^2*|gg chi d r| ≤ C0
      ):=by
       let a:ℝ:=1/4
       let b:ℝ:=1/2
       let Hyp:(ℝ → ℝ) → ℝ → ℝ → Prop:=fun chi C0 C1=>
        ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a,chi r=1) ∧ (∀ r,b ≤ r → chi r=0) ∧
        0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r,0 ≤ r → |chi r| ≤ C0) ∧ (∀ r,0 ≤ r → |deriv chi r| ≤ C1)
       let ff:(ℝ → ℝ) → ℝ → ℝ → ℝ:=fun chi d r=> chi r/(r^2+d^2)
       let gg:(ℝ → ℝ) → ℝ → ℝ → ℝ:=fun chi d r=> -(chi r*log (r^2+d^2))/2
       change ∀ chi:ℝ → ℝ,∀ C0 C1:ℝ,Hyp chi C0 C1 → ∀ d:ℝ,0 < d → d ≤ a →
        ∀ r:ℝ,0 ≤ r → r^2*|ff chi d r| ≤ C0 ∧ r^2*|gg chi d r| ≤ C0
       have DP {d:ℝ} (hd:0 < d) (r:ℝ):0 < r^2+d^2:=by positivity
       have FB {chi:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp chi C0 C1) (hd:0 < d) {r:ℝ} (hr:0 ≤ r):
        r^2*|ff chi d r| ≤ C0:=by
        have hp:=DP hd r
        dsimp only [ff]
        rw [abs_div,abs_of_pos hp]
        calc
         r^2*(|chi r|/(r^2+d^2))=(r^2*|chi r|)/(r^2+d^2):=by ring
         _ ≤ (r^2*C0)/(r^2+d^2):=div_le_div_of_nonneg_right
          (mul_le_mul_of_nonneg_left (h.2.2.2.2.2.1 r hr) (sq_nonneg r)) hp.le
         _ ≤ C0:=(div_le_iff₀ hp).2 (by nlinarith [mul_nonneg h.2.2.2.1 (sq_nonneg d)])
       have GO {chi:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp chi C0 C1) {r:ℝ} (hr:b ≤ r):gg chi d r=0:=by simp [gg,h.2.2.1 r hr]
       have LW {d:ℝ} (hd:0 < d) (hdmax:d ≤ a) {r:ℝ} (hr:0 < r) (hb:r ≤ b):
        r*|log (r^2+d^2)| ≤ 2:=by
        have hp:=DP hd r
        have qhi:r^2+d^2 ≤ 1:=by
         norm_num [a] at hdmax
         norm_num [b] at hb
         nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hb),mul_nonneg hd.le (sub_nonneg.mpr hdmax)]
        have hneg:=log_nonpos hp.le qhi
        have hlow:=log_le_log (sq_pos_of_pos hr) (le_add_of_nonneg_right (sq_nonneg d))
        rw [log_pow] at hlow
        have hinv:=log_le_sub_one_of_pos (inv_pos.mpr hr)
        rw [log_inv] at hinv
        have hm:=mul_le_mul_of_nonneg_left hinv hr.le
        have hi:r*r⁻¹=1:=mul_inv_cancel₀ hr.ne'
        rw [abs_of_nonpos hneg]
        norm_num at hlow
        nlinarith [mul_le_mul_of_nonneg_left hlow hr.le]
       have GI {chi:ℝ → ℝ} {C0:ℝ} {C1:ℝ} {d:ℝ} (h:Hyp chi C0 C1) (hd:0 < d) (hdmax:d ≤ a)
        {r:ℝ} (hr:0 < r) (hb:r ≤ b): |gg chi d r| ≤ C0/r:=by
        have hl: |log (r^2+d^2)| ≤ 2/r:=(le_div_iff₀ hr).2 (by simpa [mul_comm] using LW hd hdmax hr hb)
        calc
         |gg chi d r|= |chi r| * |log (r^2+d^2)|/2:=by simp [gg,abs_div,abs_mul]
         _ ≤ C0*(2/r)/2:=div_le_div_of_nonneg_right
          (mul_le_mul (h.2.2.2.2.2.1 r hr.le) hl (abs_nonneg _) h.2.2.2.1) (by norm_num)
         _=C0/r:=by ring
       intro chi C0 C1 h d hd hdmax
       have zg (r:ℝ) (hr:b ≤ r):gg chi d r=0:=GO h hr
       intro r hr
       refine ⟨FB h hd hr,?_⟩
       by_cases hz:r=0
       · simpa [hz] using h.2.2.2.1
       by_cases hb:b ≤ r
       · rw [zg r hb,abs_zero,mul_zero]
         exact h.2.2.2.1
       have hp:0 < r:=lt_of_le_of_ne hr (Ne.symm hz)
       have hbr:r ≤ b:=le_of_lt (lt_of_not_ge hb)
       have hg:=GI h hd hdmax hp hbr
       have hm:=mul_le_mul_of_nonneg_left hg (sq_nonneg r)
       have he:r^2*(C0/r)=C0*r:=by field_simp
       rw [he] at hm
       have hr1:r ≤ 1:=by norm_num [b] at hbr;linarith
       exact hm.trans (by nlinarith only [mul_le_mul_of_nonneg_left hr1 h.2.2.2.1])
      let a:ℝ:=1/4
      let b:ℝ:=1/2
      let Hyp:(ℝ → ℝ) → ℝ → ℝ → Prop:=fun chi C0 C1=>
       ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a,chi r=1) ∧ (∀ r,b ≤ r → chi r=0) ∧
       0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r,0 ≤ r → |chi r| ≤ C0) ∧ (∀ r,0 ≤ r → |deriv chi r| ≤ C1)
      let radial:Measure ℝ:=(v0.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=> ENNReal.ofReal r)
      let mu:Measure (ℝ×ℝ):=radial.prod v0
      let A:ℝ → ℝ:=fun z=> exp (-(z^2))
      let B:ℝ → ℝ:=fun z=> -2*z*exp (-(z^2))
      change ∀ chi:ℝ → ℝ,_
      intro chi C0 C1 h d hd hdmax gamma sigma
      let ell:ℝ:=(d^4)⁻¹
      let Al:ℝ → ℝ:=fun z=> A (z/ell)
      let f:ℝ → ℝ:=fun r=> chi r/(r^2+d^2)
      let g:ℝ → ℝ:=fun r=> -(chi r*log (r^2+d^2))/2
      let F:ℝ → ℝ → ℝ:=fun r z=> gamma*(f r*Al z+sigma*g r*B z)
      let J:ℝ → ℝ → ℝ:=fun r z=> -deriv (F r) z
      let jr:ℝ → ℝ → ℝ:=fun r z=> deriv (fun t:ℝ=> J t z) r
      let jz:ℝ → ℝ → ℝ:=fun r z=> deriv (J r) z
      change MemLp (fun x:ℝ×ℝ=> F x.1 x.2) 2 mu ∧
      MemLp (fun x:ℝ×ℝ=> J x.1 x.2) 2 mu ∧
      MemLp (fun x:ℝ×ℝ=> jr x.1 x.2) 2 mu ∧
      MemLp (fun x:ℝ×ℝ=> jz x.1 x.2) 2 mu ∧
      MemLp (fun x:ℝ×ℝ=> x.1*F x.1 x.2) 2 mu ∧
      MemLp (fun x:ℝ×ℝ=> x.1^2*F x.1 x.2) ⊤ mu ∧
      (∀ r:ℝ,Integrable (F r) v0) ∧
      (∀ r z:ℝ,0 ≤ r → |r^2*F r z| ≤ (abs gamma)*C0*(1+(abs sigma)))
      have DP (r:ℝ):0 < r^2+d^2:=by positivity
      have hfd:ContDiff ℝ 1 f:=h.1.div ((contDiff_id.pow 2).add contDiff_const) (fun r=> (DP r).ne')
      have hlog:ContDiff ℝ 1 (fun r:ℝ=> log (r^2+d^2)):=
       ((contDiff_id.pow 2).add contDiff_const).log (fun r=> (DP r).ne')
      have hgd:ContDiff ℝ 1 g:=(h.1.mul hlog).neg.div_const 2
      have EL:0 < ell:=inv_pos.mpr (pow_pos hd 4)
      have alcd:ContDiff ℝ 2 Al:=by dsimp only [Al,A];fun_prop
      have bcd:ContDiff ℝ 2 B:=by dsimp only [B];fun_prop
      have dfzero (p:ℝ → ℝ) (hz: ∀ r,b ≤ r → p r=0) {r:ℝ} (hr:b ≤ r):deriv p r=0:=by
       have hc: ∀ x ∈ Set.Icc b (r+1),p x=(0:ℝ):=fun x hx=> hz x hx.1
       have hh:=(hasDerivWithinAt_const r (Set.Icc b (r+1)) (0:ℝ)).congr_of_mem hc ⟨hr,by linarith⟩
       exact hh.deriv_eq_zero (uniqueDiffOn_Icc (by linarith:b<r+1) r ⟨hr,by linarith⟩)
      have fzero (r:ℝ) (hr:b ≤ r):f r=0:=by dsimp only [f];rw [h.2.2.1 r hr,zero_div]
      have gzero (r:ℝ) (hr:b ≤ r):g r=0:=by dsimp only [g];rw [h.2.2.1 r hr];ring
      have CL (p:ℝ → ℝ) (hc:Continuous p) (hz: ∀ r,b ≤ r → p r=0):
       MemLp p 2 radial:=by
       apply (memLp_two_iff_integrable_sq hc.aestronglyMeasurable).2
       dsimp only [radial]
       rw [integrable_withDensity_iff_integrable_smul'
        (by fun_prop) (Filter.Eventually.of_forall (fun r=> ENNReal.ofReal_lt_top))]
       have hi:=(continuous_id.mul (hc.pow 2)).integrableOn_Icc (μ:=v0) (a:=0) (b:=b)
       have hind:=hi.integrable_indicator measurableSet_Icc
       apply hind.restrict.congr
       filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
       by_cases hab:r ∈ Set.Icc 0 b
       · simp [hab,ENNReal.toReal_ofReal hr.le,smul_eq_mul]
       · have hb:b ≤ r:=by by_contra hh;exact hab ⟨hr.le,le_of_lt (lt_of_not_ge hh)⟩
         simp [hab,hz r hb]
      have mf:MemLp f 2 radial:=CL f hfd.continuous fzero
      have mg:MemLp g 2 radial:=CL g hgd.continuous gzero
      have mdf:MemLp (deriv f) 2 radial:=CL (deriv f) hfd.continuous_deriv_one (fun r hr=> dfzero f fzero hr)
      have mdg:MemLp (deriv g) 2 radial:=CL (deriv g) hgd.continuous_deriv_one (fun r hr=> dfzero g gzero hr)
      have mrf:MemLp (fun r=> r*f r) 2 radial:=CL _ (continuous_id.mul hfd.continuous) (fun r hr=> by rw [fzero r hr,mul_zero])
      have mrg:MemLp (fun r=> r*g r) 2 radial:=CL _ (continuous_id.mul hgd.continuous) (fun r hr=> by rw [gzero r hr,mul_zero])
      rcases oldG.2.2.2.2.2 ell EL with ⟨ma,mda,mdda⟩
      have mb:MemLp B 2 v0:=oldG.2.2.1
      have mdb:MemLp (deriv B) 2 v0:=by
       have he:deriv B= -(fun z=> (2-4*z^2)*exp (-(z^2))):=by funext z;exact (oldG.1 z).2.1
       rw [he]
       exact oldG.2.2.2.1.neg
      have mddb:MemLp (deriv (deriv B)) 2 v0:=oldG.2.2.2.2.1
      letI:SigmaFinite radial:=SigmaFinite.withDensity_ofReal (μ:=v0.restrict (Set.Ioi (0:ℝ))) id
      have PL (p q:ℝ → ℝ) (hp:MemLp p 2 radial) (hq:MemLp q 2 v0):
       MemLp (fun x:ℝ×ℝ=> p x.1*q x.2) 2 mu:=by
       apply (memLp_two_iff_integrable_sq
        ((hp.aestronglyMeasurable.comp_fst).mul (hq.aestronglyMeasurable.comp_snd))).2
       simpa only [Pi.mul_apply,mul_pow] using hp.integrable_sq.mul_prod hq.integrable_sq
      have jexpr (r z:ℝ):J r z= -gamma*(f r*deriv Al z+sigma*g r*deriv B z):=by
       have ha:=((alcd.differentiable (by norm_num) z).hasDerivAt).const_mul (f r)
       have hb:=((bcd.differentiable (by norm_num) z).hasDerivAt).const_mul (sigma*g r)
       have hx:HasDerivAt (F r) (gamma*(f r*deriv Al z+sigma*g r*deriv B z)) z:=by
        convert (ha.add hb).const_mul gamma using 1 <;> (try ext t) <;> dsimp only [F,Pi.add_apply] <;> ring
       dsimp only [J]
       rw [hx.deriv]
       ring
      have jrexpr (r z:ℝ):jr r z= -gamma*(deriv f r*deriv Al z+sigma*deriv g r*deriv B z):=by
       have ha:=(hfd.differentiable_one r).hasDerivAt.mul_const (deriv Al z)
       have hb:=((hgd.differentiable_one r).hasDerivAt.mul_const (deriv B z)).const_mul sigma
       have hx:HasDerivAt (fun t:ℝ=> J t z) (-gamma*(deriv f r*deriv Al z+sigma*deriv g r*deriv B z)) r:=by
        convert (ha.add hb).const_mul (-gamma) using 1
        · ext t
          rw [jexpr]
          dsimp only [Pi.add_apply]
          ring
        · ring
       exact hx.deriv
      have jzexpr (r z:ℝ):jz r z= -gamma*(f r*deriv (deriv Al) z+sigma*g r*deriv (deriv B) z):=by
       have alPlus:ContDiff ℝ ((1:WithTop ℕ∞)+1) Al:=by convert alcd using 1 <;> norm_num
       have bPlus:ContDiff ℝ ((1:WithTop ℕ∞)+1) B:=by convert bcd using 1 <;> norm_num
       have alDer:ContDiff ℝ 1 (deriv Al):=alPlus.deriv'
       have bDer:ContDiff ℝ 1 (deriv B):=bPlus.deriv'
       have ha:=(alDer.differentiable_one z).hasDerivAt.const_mul (f r)
       have hb:=(bDer.differentiable_one z).hasDerivAt.const_mul (sigma*g r)
       have hx:HasDerivAt (J r) (-gamma*(f r*deriv (deriv Al) z+sigma*g r*deriv (deriv B) z)) z:=by
        convert (ha.add hb).const_mul (-gamma) using 1 <;> (try ext t) <;> (try rw [jexpr]) <;> dsimp only [Pi.add_apply] <;> ring
       exact hx.deriv
      have mF:MemLp (fun x:ℝ×ℝ=> F x.1 x.2) 2 mu:=by
       convert ((PL f Al mf ma).add ((PL g B mg mb).const_mul sigma)).const_mul gamma using 1
       ext x
       dsimp only [F,Pi.add_apply]
       ring
      have mJ:MemLp (fun x:ℝ×ℝ=> J x.1 x.2) 2 mu:=by
       convert ((PL f (deriv Al) mf mda).add ((PL g (deriv B) mg mdb).const_mul sigma)).const_mul (-gamma) using 1
       ext x
       rw [jexpr]
       dsimp only [Pi.add_apply]
       ring
      have mjr:MemLp (fun x:ℝ×ℝ=> jr x.1 x.2) 2 mu:=by
       convert ((PL (deriv f) (deriv Al) mdf mda).add ((PL (deriv g) (deriv B) mdg mdb).const_mul sigma)).const_mul (-gamma) using 1
       ext x
       rw [jrexpr]
       dsimp only [Pi.add_apply]
       ring
      have mjz:MemLp (fun x:ℝ×ℝ=> jz x.1 x.2) 2 mu:=by
       convert ((PL f (deriv (deriv Al)) mf mdda).add ((PL g (deriv (deriv B)) mg mddb).const_mul sigma)).const_mul (-gamma) using 1
       ext x
       rw [jzexpr]
       dsimp only [Pi.add_apply]
       ring
      have msw:MemLp (fun x:ℝ×ℝ=> x.1*F x.1 x.2) 2 mu:=by
       convert ((PL (fun r=> r*f r) Al mrf ma).add ((PL (fun r=> r*g r) B mrg mb).const_mul sigma)).const_mul gamma using 1
       ext x
       dsimp only [F,Pi.add_apply]
       ring
      have alBound (z:ℝ): |Al z| ≤ 1:=by
       dsimp only [Al,A]
       rw [abs_of_pos (exp_pos _)]
       exact exp_le_one_iff.mpr (neg_nonpos.mpr (sq_nonneg _))
      have GB (r z:ℝ) (hr:0 ≤ r): |r^2*F r z| ≤ (abs gamma)*C0*(1+(abs sigma)):=by
       have hf:=oldR chi C0 C1 h d hd hdmax r hr
       have hfp: |(r^2*f r)*Al z| ≤ C0:=by
        rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg r)]
        exact (mul_le_mul hf.1 (alBound z) (abs_nonneg _) h.2.2.2.1).trans_eq (mul_one C0)
       have hgp: |(r^2*g r)*B z| ≤ C0:=by
        rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg r)]
        exact (mul_le_mul hf.2 (oldG.1 z).2.2.2 (abs_nonneg _) h.2.2.2.1).trans_eq (mul_one C0)
       calc
        _=(abs gamma)*|(r^2*f r)*Al z+sigma*((r^2*g r)*B z)|:=by dsimp only [F];rw [← abs_mul];apply congrArg abs;ring
        _ ≤ (abs gamma)*(|(r^2*f r)*Al z|+|sigma*((r^2*g r)*B z)|):=mul_le_mul_of_nonneg_left (abs_add_le _ _) (abs_nonneg _)
        _ ≤ (abs gamma)*(C0+(abs sigma)*C0):=by
         have hsg: |sigma*((r^2*g r)*B z)| ≤ (abs sigma)*C0:=by
          rw [abs_mul]
          exact mul_le_mul_of_nonneg_left hgp (abs_nonneg _)
         exact mul_le_mul_of_nonneg_left (add_le_add hfp hsg) (abs_nonneg _)
        _=_:=by ring
      have cF:Continuous (fun x:ℝ×ℝ=> F x.1 x.2):=by
       dsimp only [F]
       exact (((hfd.continuous.comp continuous_fst).mul (alcd.continuous.comp continuous_snd)).add
        (((hgd.continuous.comp continuous_fst).const_mul sigma).mul (bcd.continuous.comp continuous_snd))).const_mul gamma
      have RP: ∀ᵐ r ∂radial,0 < r:=by
       dsimp only [radial]
       rw [ae_withDensity_iff (by fun_prop)]
       filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
       exact fun _=> hr
      have PP: ∀ᵐ x ∂mu,0 < x.1:=by
       apply (Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
       filter_upwards [RP] with r hr
       exact Filter.Eventually.of_forall (fun z:ℝ=> hr)
      have mGam:MemLp (fun x:ℝ×ℝ=> x.1^2*F x.1 x.2) ⊤ mu:=by
       apply memLp_top_of_bound ((continuous_fst.pow 2).mul cF).aestronglyMeasurable ((abs gamma)*C0*(1+(abs sigma)))
       filter_upwards [PP] with x hx
       rw [norm_eq_abs]
       exact GB x.1 x.2 hx.le
      have aInt:Integrable A v0:=by
       simpa only [A,neg_one_mul] using integrable_exp_neg_mul_sq (by norm_num:(0:ℝ)<1)
      have bInt:Integrable B v0:=by
       convert (integrable_mul_exp_neg_mul_sq (by norm_num:(0:ℝ)<1)).const_mul (-2) using 1 <;> (try ext z) <;> dsimp only [B] <;> ring
      have alInt:Integrable Al v0:=aInt.comp_div EL.ne'
      refine ⟨mF,mJ,mjr,mjz,msw,mGam,?_,GB⟩
      intro r
      convert ((alInt.const_mul (f r)).add (bInt.const_mul (sigma*g r))).const_mul gamma using 1 <;> (try ext z) <;> dsimp only [F,Pi.add_apply] <;> ring
    dbg_trace "joint S reached"
    have CD:(let q:ℝ → ℝ → ℝ:=fun s z=> (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
    let Y:ℝ → ℝ → ℝ:=fun r z=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*q (r*cos θ) z)
    let J:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> -deriv (F r) z
    let jr:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> deriv (fun t:ℝ=> J F t z) r
    let jz:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> deriv (J F r) z
    (∀ rho:ℝ → ℝ,
     let y:ℝ → ℝ → ℝ:=fun r z=> rho r*Y r z
     let U:ℝ → ℝ → ℝ:=fun r z=> -deriv (y r) z
     let V:ℝ → ℝ → ℝ:=fun r z=> deriv (U r) z
     ∀ r z:ℝ,y r (-z)=y r z ∧ U r (-z)= -U r z ∧
     V r (-z)=V r z ∧ deriv (fun t:ℝ=> U t (-z)) r= -deriv (fun t:ℝ=> U t z) r) ∧
    (∀ F:ℝ → ℝ → ℝ,
     (∀ r z:ℝ,J (fun r z=> F r (-z)) r z= -J F r (-z) ∧
     jr (fun r z=> F r (-z)) r z= -jr F r (-z) ∧
     jz (fun r z=> F r (-z)) r z=jz F r (-z)) ∧
     (∀ r:ℝ,Set.range (fun z:ℝ=> |r^2*F r (-z)|)=Set.range (fun z:ℝ=> |r^2*F r z|)))
    ):=by
     let q:ℝ → ℝ → ℝ:=fun s z=> (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
     let Y:ℝ → ℝ → ℝ:=fun r z=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*q (r*cos θ) z)
     let J:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> -deriv (F r) z
     let jr:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> deriv (fun t:ℝ=> J F t z) r
     let jz:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> deriv (J F r) z
     change (∀ rho:ℝ → ℝ,
      let y:ℝ → ℝ → ℝ:=fun r z=> rho r*Y r z
      let U:ℝ → ℝ → ℝ:=fun r z=> -deriv (y r) z
      let V:ℝ → ℝ → ℝ:=fun r z=> deriv (U r) z
      ∀ r z:ℝ,y r (-z)=y r z ∧ U r (-z)= -U r z ∧
      V r (-z)=V r z ∧ deriv (fun t:ℝ=> U t (-z)) r= -deriv (fun t:ℝ=> U t z) r) ∧
      (∀ F:ℝ → ℝ → ℝ,
       (∀ r z:ℝ,J (fun r z=> F r (-z)) r z= -J F r (-z) ∧
       jr (fun r z=> F r (-z)) r z= -jr F r (-z) ∧
       jz (fun r z=> F r (-z)) r z=jz F r (-z)) ∧
       (∀ r:ℝ,Set.range (fun z:ℝ=> |r^2*F r (-z)|)=Set.range (fun z:ℝ=> |r^2*F r z|)))
     have qeven (s z:ℝ):q s (-z)=q s z:=by
      dsimp only [q]
      have hw:(((s:ℂ)+((-z:ℝ):ℂ)*Complex.I)^2)=(starRingEnd ℂ) (((s:ℂ)+(z:ℂ)*Complex.I)^2):=by
       simp only [map_pow,map_add,map_mul,Complex.conj_ofReal,Complex.conj_I,Complex.ofReal_neg]
       ring
      rw [hw,Complex.exp_conj]
      simp only [Complex.conj_re]
     have yeven (r z:ℝ):Y r (-z)=Y r z:=by
      dsimp only [Y]
      apply congrArg (fun v:ℝ=> (2/Real.pi)*v)
      apply intervalIntegral.integral_congr
      intro theta _
      change (sin theta)^2*q (r*cos theta) (-z)=(sin theta)^2*q (r*cos theta) z
      rw [qeven]
     have ED (f:ℝ → ℝ) (hf: ∀ z,f (-z)=f z) (z:ℝ):deriv f (-z)= -deriv f z:=by
      have he:(fun z=> f (-z))=f:=funext hf
      have hh:=deriv_comp_neg (f:=f) (x:=z)
      rw [he] at hh
      linarith only [hh]
     have OD (f:ℝ → ℝ) (hf: ∀ z,f (-z)= -f z) (z:ℝ):deriv f (-z)=deriv f z:=by
      have he:(fun z=> f (-z))=(fun z=> -f z):=funext hf
      have hh:=deriv_comp_neg (f:=f) (x:=z)
      rw [he] at hh
      change deriv (-f) z= -deriv f (-z) at hh
      rw [deriv.neg] at hh
      linarith only [hh]
     refine ⟨?_,?_⟩
     · intro rho
       dsimp only
       let y:ℝ → ℝ → ℝ:=fun r z=> rho r*Y r z
       let U:ℝ → ℝ → ℝ:=fun r z=> -deriv (y r) z
       let V:ℝ → ℝ → ℝ:=fun r z=> deriv (U r) z
       change ∀ r z:ℝ,y r (-z)=y r z ∧ U r (-z)= -U r z ∧ V r (-z)=V r z ∧ _
       have hy (r z:ℝ):y r (-z)=y r z:=by dsimp only [y];rw [yeven]
       have hu (r z:ℝ):U r (-z)= -U r z:=by
        dsimp only [U]
        rw [ED (y r) (hy r) z]
        all_goals ring
       intro r z
       refine ⟨hy r z,hu r z,OD (U r) (hu r) z,?_⟩
       have he:(fun t:ℝ=> U t (-z))=(fun t=> -U t z):=funext (fun t=> hu t z)
       rw [he]
       change deriv (-(fun t:ℝ=> U t z)) r=_
       exact deriv.neg
     · intro F
       have hR (r z:ℝ):J (fun r z=> F r (-z)) r z= -J F r (-z):=by
        dsimp only [J]
        rw [deriv_comp_neg]
        all_goals ring
       refine ⟨?_,?_⟩
       · intro r z
         refine ⟨hR r z,?_,?_⟩
         · have he:(fun t:ℝ=> J (fun r z=> F r (-z)) t z)=(fun t=> -J F t (-z)):=funext (fun t=> hR t z)
           dsimp only [jr]
           rw [he]
           change deriv (-(fun t:ℝ=> J F t (-z))) r=_
           exact deriv.neg
         · have he:J (fun r z=> F r (-z)) r=(fun z=> -J F r (-z)):=funext (hR r)
           dsimp only [jz]
           rw [he]
           change deriv (-(fun t:ℝ=> J F r (-t))) z=_
           rw [deriv.neg,deriv_comp_neg]
           ring
       · intro r
         ext v
         constructor
         · rintro ⟨z,hz⟩
           exact ⟨-z,hz⟩
         · rintro ⟨z,hz⟩
           refine ⟨-z,?_⟩
           simpa only [neg_neg] using hz
    have CF:(let phase:ℝ → ℝ → ℂ:=fun k z=> Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)
    let FT:(ℝ → ℝ) → ℝ → ℂ:=fun f k=>
     (((sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z:ℝ,phase k z*(f z:ℂ))
    ∀ f:ℝ → ℝ,Integrable f v0 →
    ∀ k:ℝ,‖FT (fun z=> f (-z)) k‖=‖FT f k‖):=by
     let phase:ℝ → ℝ → ℂ:=fun k z=> Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)
     let FT:(ℝ → ℝ) → ℝ → ℂ:=fun f k=>
      (((sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z:ℝ,phase k z*(f z:ℂ))
     have phaseN (k z:ℝ):phase k (-z)=(starRingEnd ℂ) (phase k z):=by
      dsimp only [phase]
      rw [← Complex.exp_conj]
      apply congrArg Complex.exp
      simp only [map_mul,map_neg,Complex.conj_ofReal,Complex.conj_I,Complex.ofReal_neg,Complex.ofReal_mul]
      ring
     change ∀ f:ℝ → ℝ,_
     intro f hf
     have conjugate (k:ℝ):FT (fun z=> f (-z)) k=(starRingEnd ℂ) (FT f k):=by
      dsimp only [FT]
      calc
       _=(((sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z:ℝ,phase k (-z)*(f z:ℂ)):=by
        apply congrArg (fun v:ℂ=> (((sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*v)
        simpa only [neg_neg] using (integral_neg_eq_self (fun z:ℝ=> phase k z*(f (-z):ℂ)) v0).symm
       _=(((sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z:ℝ,(starRingEnd ℂ) (phase k z*(f z:ℂ))):=by
        apply congrArg (fun v:ℂ=> (((sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*v)
        apply integral_congr_ae
        filter_upwards [] with z
        rw [phaseN,map_mul,Complex.conj_ofReal]
       _=(((sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*((starRingEnd ℂ) (∫ z:ℝ,phase k z*(f z:ℂ))):=by rw [integral_conj]
       _=_:=by rw [map_mul,Complex.conj_ofReal]
     intro k
     change ‖FT (fun z=> f (-z)) k‖=‖FT f k‖
     rw [conjugate]
     exact Complex.norm_conj _
    have CI:(let radial:Measure ℝ:=(v0.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=> ENNReal.ofReal r)
    let mu:Measure (ℝ×ℝ):=radial.prod v0
    let RN:(ℝ×ℝ) → (ℝ×ℝ):=fun x=> (x.1,-x.2)
    let J:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> -deriv (F r) z
    let jr:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> deriv (fun t:ℝ=> J F t z) r
    let jz:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> deriv (J F r) z
    let T:(ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → ℝ:=fun F P V=>
     ∫ x:ℝ×ℝ,(x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
    let Q:ℝ → (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → ℝ:=fun R F V=>
     ∫ x:ℝ×ℝ,(if x.1<R then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
    (∀ f:(ℝ×ℝ) → ℝ,(∫ x:ℝ×ℝ,f (RN x) ∂mu)=(∫ x:ℝ×ℝ,f x ∂mu)) ∧
    (∀ F P V:ℝ → ℝ → ℝ,
     (∀ r z:ℝ,P r (-z)= -P r z) → (∀ r z:ℝ,V r (-z)=V r z) →
     T (fun r z=> F r (-z)) P V= -T F P V ∧
     (∀ R:ℝ,Q R (fun r z=> F r (-z)) V=Q R F V))
    ):=by
     let radial:Measure ℝ:=(v0.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=> ENNReal.ofReal r)
     let mu:Measure (ℝ×ℝ):=radial.prod v0
     let RN:(ℝ×ℝ) → (ℝ×ℝ):=fun x=> (x.1,-x.2)
     let J:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> -deriv (F r) z
     let jr:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> deriv (fun t:ℝ=> J F t z) r
     let jz:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> deriv (J F r) z
     let T:(ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → ℝ:=fun F P V=>
      ∫ x:ℝ×ℝ,(x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
     let Q:ℝ → (ℝ → ℝ → ℝ) → (ℝ → ℝ → ℝ) → ℝ:=fun R F V=>
      ∫ x:ℝ×ℝ,(if x.1<R then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
     change (∀ f:(ℝ×ℝ) → ℝ,(∫ x:ℝ×ℝ,f (RN x) ∂mu)=(∫ x:ℝ×ℝ,f x ∂mu)) ∧
      (∀ F P V:ℝ → ℝ → ℝ,
       (∀ r z:ℝ,P r (-z)= -P r z) → (∀ r z:ℝ,V r (-z)=V r z) →
       T (fun r z=> F r (-z)) P V= -T F P V ∧
       (∀ R:ℝ,Q R (fun r z=> F r (-z)) V=Q R F V))
     letI:SigmaFinite radial:=SigmaFinite.withDensity_ofReal (μ:=v0.restrict (Set.Ioi (0:ℝ))) id
     let Ne:(ℝ×ℝ) ≃ᵐ (ℝ×ℝ):=(MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.neg ℝ)
     have mpN:MeasurePreserving Ne mu mu:=by
      exact (MeasurePreserving.id radial).prod (Measure.measurePreserving_neg v0)
     have ne (x:ℝ×ℝ):Ne x=RN x:=rfl
     have intN (f:(ℝ×ℝ) → ℝ):(∫ x:ℝ×ℝ,f (RN x) ∂mu)=(∫ x:ℝ×ℝ,f x ∂mu):=by
      simpa only [ne] using mpN.integral_comp' f
     refine ⟨intN,?_⟩
     · intro F P V hP hV
       have hJ (r z:ℝ):J (fun r z=> F r (-z)) r z= -J F r (-z):=((CD.2 F).1 r z).1
       have hjr (r z:ℝ):jr (fun r z=> F r (-z)) r z= -jr F r (-z):=((CD.2 F).1 r z).2.1
       have hjz (r z:ℝ):jz (fun r z=> F r (-z)) r z=jz F r (-z):=((CD.2 F).1 r z).2.2
       constructor
       · dsimp only [T]
         calc
          _= ∫ x:ℝ×ℝ,-((x.1*F x.1 (-x.2))*(jz F x.1 (-x.2)*P x.1 (-x.2)-jr F x.1 (-x.2)*V x.1 (-x.2))) ∂mu:=by
           apply integral_congr_ae
           filter_upwards [] with x
           rw [hjr,hjz,hP,hV]
           ring
          _= -(∫ x:ℝ×ℝ,(x.1*F x.1 (-x.2))*(jz F x.1 (-x.2)*P x.1 (-x.2)-jr F x.1 (-x.2)*V x.1 (-x.2)) ∂mu):=integral_neg _
          _=_:=by
           congr 1
           exact intN (fun x=> (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2))
       · intro R
         dsimp only [Q]
         calc
          _= ∫ x:ℝ×ℝ,(if x.1<R then ((x.1*F x.1 (-x.2))*V x.1 (-x.2))^2 else 0) ∂mu:=by
           apply integral_congr_ae
           filter_upwards [] with x
           rw [hV]
          _=_:=intN (fun x=> if x.1<R then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0)
    let radial:Measure ℝ:=(v0.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=> ENNReal.ofReal r)
    let mu:Measure (ℝ×ℝ):=radial.prod v0
    let q:ℝ → ℝ → ℝ:=fun s z=> (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
    let Y:ℝ → ℝ → ℝ:=fun r z=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*q (r*cos θ) z)
    let J:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> -deriv (F r) z
    let jr:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> deriv (fun t:ℝ=> J F t z) r
    let jz:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> deriv (J F r) z
    let R:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ:=fun F r z=> F r (-z)
    let n2:(ℝ → ℝ → ℝ) → ℝ:=fun G=> (eLpNorm (fun x:ℝ×ℝ=> G x.1 x.2) 2 mu).toReal
    let FT:(ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ:=fun F r k=>
     (((sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z:ℝ,Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))
    let W:(ℝ → ℝ → ℝ) → ℝ → ℝ:=fun F r=> sSup (Set.range (fun z:ℝ=> |r^2*F r z|))
    let M:(ℝ → ℝ → ℝ) → ℝ:=fun F=> (eLpNorm (fun x:ℝ×ℝ=> x.1^2*F x.1 x.2) ⊤ mu).toReal
    let lam:(ℝ → ℝ → ℝ) → ℝ:=fun F=> sqrt (n2 F*n2 (J F))
    let Valid:(ℝ → ℝ → ℝ) → Prop:=fun F=>
     MemLp (fun x:ℝ×ℝ=> F x.1 x.2) 2 mu ∧
     MemLp (fun x:ℝ×ℝ=> J F x.1 x.2) 2 mu ∧
     MemLp (fun x:ℝ×ℝ=> jr F x.1 x.2) 2 mu ∧
     MemLp (fun x:ℝ×ℝ=> jz F x.1 x.2) 2 mu ∧
     MemLp (fun x:ℝ×ℝ=> x.1*F x.1 x.2) 2 mu ∧
     MemLp (fun x:ℝ×ℝ=> x.1^2*F x.1 x.2) ⊤ mu ∧
     (∀ r:ℝ,Integrable (F r) v0)
    intro rho hrho heven hinner houter
    let y:ℝ → ℝ → ℝ:=fun r z=> rho r*Y r z
    let U:ℝ → ℝ → ℝ:=fun r z=> -deriv (y r) z
    let V:ℝ → ℝ → ℝ:=fun r z=> deriv (U r) z
    let P:ℝ → ℝ → ℝ:=fun r z=> deriv (fun t:ℝ=> U t z) r
    let br:ℝ → ℝ → ℝ:=fun r z=> r*U r z
    let bz:ℝ → ℝ → ℝ:=fun r z=> 2*y r z+r*deriv (fun t:ℝ=> y t z) r
    let Omega:ℝ → ℝ → ℝ:=fun r z=> if r=0 then 0 else
     -(deriv (fun t:ℝ=> deriv (fun s:ℝ=> y s z) t) r+
      (3/r)*deriv (fun t:ℝ=> y t z) r+deriv (deriv (y r)) z)
    let Oz:ℝ → ℝ → ℝ:=fun r z=> deriv (Omega r) z
    let velocity:(ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ:=fun F r z=> ![br r z,r*F r z,bz r z]
    let energy:(ℝ → ℝ → ℝ) → ℝ:=fun F=> ∫ x:ℝ×ℝ,∑ i:Fin 3,(velocity F x.1 x.2 i)^2 ∂mu
    let M1:(ℝ → ℝ → ℝ) → ℝ:=fun F=> (1+M F)*sqrt (energy F)
    let M0:(ℝ → ℝ → ℝ) → ℝ:=fun F=> (n2 (J F)+n2 Omega)*(M1 F)^3
    let N:(ℝ → ℝ → ℝ) → Fin 8 → ℝ:=fun F=>
     ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]
    let Rec:Type:=({r:ℝ // 0 ≤ r} → ℝ) ×
     ({r:ℝ // 0 ≤ r} → ℝ → ℝ) × ({r:ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)
    let Pi:(ℝ → ℝ → ℝ) → Rec:=fun F=>
     (fun r=> W F r.val,fun r z=> Omega r.val z,fun r k=> ‖FT F r.val k‖,N F)
    let T:(ℝ → ℝ → ℝ) → ℝ:=fun F=>
     ∫ x:ℝ×ℝ,(x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
    let Q:ℝ → (ℝ → ℝ → ℝ) → ℝ:=fun radius F=>
     ∫ x:ℝ×ℝ,(if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
    let RecQ:Type:=Rec × ({radius:ℝ // 0 < radius} → ℝ)
    let PiQ:(ℝ → ℝ → ℝ) → RecQ:=fun F=> (Pi F,fun radius=> Q radius.val F)
    let D:ℝ → (ℝ → ℝ → ℝ) → ℝ:=fun eps F=> eps*(n2 (jr F)+n2 (jz F))*n2 Oz
    let C:ℝ → (ℝ → ℝ → ℝ) → ℝ:=fun eps F=> T F/D eps F
    let Budget:ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop:=fun eps K F=>
     (∀ r z:ℝ,(1/2:ℝ)<r → F r z=0) ∧
     (∀ r z:ℝ,0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧
     M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F
    let a:ℝ:=1/4
    let b:ℝ:=1/2
    let Hyp:(ℝ → ℝ) → ℝ → ℝ → Prop:=fun chi C0 C1=>
     ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a,chi r=1) ∧ (∀ r,b ≤ r → chi r=0) ∧
     0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r,0 ≤ r → |chi r| ≤ C0) ∧ (∀ r,0 ≤ r → |deriv chi r| ≤ C1)
    let A:ℝ → ℝ:=fun z=> exp (-(z^2))
    let B:ℝ → ℝ:=fun z=> -2*z*exp (-(z^2))
    change ∀ chi:ℝ → ℝ,∀ C0 C1:ℝ,Hyp chi C0 C1 →
     ∀ d:ℝ,0 < d → d ≤ a → ∀ gamma sigma:ℝ,
     let ell:ℝ:=(d^4)⁻¹
     let Al:ℝ → ℝ:=fun z=> A (z/ell)
     let f:ℝ → ℝ:=fun r=> chi r/(r^2+d^2)
     let g:ℝ → ℝ:=fun r=> -(chi r*log (r^2+d^2))/2
     let F:ℝ → ℝ → ℝ:=fun r z=> gamma*(f r*Al z+sigma*g r*B z)
     Valid (R F) ∧ energy (R F)=energy F ∧ N (R F)=N F ∧
     Pi (R F)=Pi F ∧ PiQ (R F)=PiQ F ∧ T (R F)= -T F ∧
     (∀ eps K:ℝ,D eps (R F)=D eps F ∧ C eps (R F)= -C eps F ∧
      (Budget eps K (R F) ↔ Budget eps K F)) ∧
     (∀ eps:ℝ,∀ G:Rec → ℝ,
      |C eps F| ≤ max (|C eps F-G (Pi F)|) (|C eps (R F)-G (Pi (R F))|)) ∧
     (∀ eps:ℝ,∀ G:RecQ → ℝ,
      |C eps F| ≤ max (|C eps F-G (PiQ F)|) (|C eps (R F)-G (PiQ (R F))|))
    intro chi C0 C1 h d hd hdmax gamma sigma
    let ell:ℝ:=(d^4)⁻¹
    let Al:ℝ → ℝ:=fun z=> A (z/ell)
    let f:ℝ → ℝ:=fun r=> chi r/(r^2+d^2)
    let g:ℝ → ℝ:=fun r=> -(chi r*log (r^2+d^2))/2
    let F:ℝ → ℝ → ℝ:=fun r z=> gamma*(f r*Al z+sigma*g r*B z)
    have hb:=IB rho hrho heven hinner houter
    have hbr:=hb.1
    have hbz:=hb.2.1
    have hs:=IS chi C0 C1 h d hd hdmax gamma sigma
    have hValid:Valid F:= ⟨hs.1,hs.2.1,hs.2.2.1,hs.2.2.2.1,hs.2.2.2.2.1,hs.2.2.2.2.2.1,hs.2.2.2.2.2.2.1⟩
    change Valid (R F) ∧ energy (R F)=energy F ∧ N (R F)=N F ∧
     Pi (R F)=Pi F ∧ PiQ (R F)=PiQ F ∧ T (R F)= -T F ∧
     (∀ eps K:ℝ,D eps (R F)=D eps F ∧ C eps (R F)= -C eps F ∧
      (Budget eps K (R F) ↔ Budget eps K F)) ∧
     (∀ eps:ℝ,∀ G:Rec → ℝ,
      |C eps F| ≤ max (|C eps F-G (Pi F)|) (|C eps (R F)-G (Pi (R F))|)) ∧
     (∀ eps:ℝ,∀ G:RecQ → ℝ,
      |C eps F| ≤ max (|C eps F-G (PiQ F)|) (|C eps (R F)-G (PiQ (R F))|))
    try clear_value hValid
    try clear hs
    clear_value F
    dbg_trace "joint inputs reached"
    rcases hValid with ⟨hf,hJ,hjr,hjz,hsw,hgam,hL1⟩
    let RN:(ℝ×ℝ) → (ℝ×ℝ):=fun x=> (x.1,-x.2)
    let Ne:(ℝ×ℝ) ≃ᵐ (ℝ×ℝ):=(MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.neg ℝ)
    letI:SigmaFinite radial:=SigmaFinite.withDensity_ofReal (μ:=v0.restrict (Set.Ioi (0:ℝ))) id
    have mpN:MeasurePreserving Ne mu mu:=
     (MeasurePreserving.id radial).prod (Measure.measurePreserving_neg v0)
    have ne (x:ℝ×ℝ):Ne x=RN x:=rfl
    have iso (p:ENNReal) (g:(ℝ×ℝ) → ℝ) (hg:MemLp g p mu):
     MemLp (fun x=> g (RN x)) p mu ∧
     eLpNorm (fun x=> g (RN x)) p mu=eLpNorm g p mu:=by
     constructor
     · simpa only [Function.comp_def,ne] using hg.comp_measurePreserving mpN
     · simpa only [Function.comp_def,ne] using eLpNorm_comp_measurePreserving (p:=p) hg.aestronglyMeasurable mpN
    have NR (g:ℝ → ℝ → ℝ) (hg:MemLp (fun x:ℝ×ℝ=> g x.1 x.2) 2 mu):
     n2 (R g)=n2 g:=by
     exact congrArg ENNReal.toReal (iso 2 (fun x=> g x.1 x.2) hg).2
    have NN (g:ℝ → ℝ → ℝ):n2 (fun r z=> -g r z)=n2 g:=by
     dsimp only [n2]
     change (eLpNorm (-(fun x:ℝ×ℝ=> g x.1 x.2)) 2 mu).toReal=_
     rw [eLpNorm_neg]
    have Jpoint (r z:ℝ):J (R F) r z= -J F r (-z):=((CD.2 F).1 r z).1
    have jrpoint (r z:ℝ):jr (R F) r z= -jr F r (-z):=((CD.2 F).1 r z).2.1
    have jzpoint (r z:ℝ):jz (R F) r z=jz F r (-z):=((CD.2 F).1 r z).2.2
    have Jeq:J (R F)=(fun r z=> -J F r (-z)):=by funext r z;exact Jpoint r z
    have jreq:jr (R F)=(fun r z=> -jr F r (-z)):=by funext r z;exact jrpoint r z
    have jzeq:jz (R F)=R (jz F):=by funext r z;exact jzpoint r z
    have hnormJ:n2 (J (R F))=n2 (J F):=by
     rw [Jeq]
     exact (NN (R (J F))).trans (NR (J F) hJ)
    have hnormjr:n2 (jr (R F))=n2 (jr F):=by
     rw [jreq]
     exact (NN (R (jr F))).trans (NR (jr F) hjr)
    have hnormjz:n2 (jz (R F))=n2 (jz F):=by rw [jzeq];exact NR (jz F) hjz
    have hnormF:n2 (R F)=n2 F:=NR F hf
    have hM:M (R F)=M F:=congrArg ENNReal.toReal (iso ⊤ (fun x=> x.1^2*F x.1 x.2) hgam).2
    have hlam:lam (R F)=lam F:=by dsimp only [lam];rw [hnormF,hnormJ]
    have hswR:MemLp (fun x:ℝ×ℝ=> x.1*R F x.1 x.2) 2 mu:=(iso 2 (fun x=> x.1*F x.1 x.2) hsw).1
    have hvalidR:Valid (R F):=by
     refine ⟨(iso 2 (fun x=> F x.1 x.2) hf).1,?_,?_,?_,hswR,(iso ⊤ (fun x=> x.1^2*F x.1 x.2) hgam).1,?_⟩
     · have he:(fun x:ℝ×ℝ=> J (R F) x.1 x.2)=-(fun x:ℝ×ℝ=> J F x.1 (-x.2)):=by funext x;exact Jpoint x.1 x.2
       rw [he];exact (iso 2 (fun x=> J F x.1 x.2) hJ).1.neg
     · have he:(fun x:ℝ×ℝ=> jr (R F) x.1 x.2)=-(fun x:ℝ×ℝ=> jr F x.1 (-x.2)):=by funext x;exact jrpoint x.1 x.2
       rw [he];exact (iso 2 (fun x=> jr F x.1 x.2) hjr).1.neg
     · rw [jzeq];exact (iso 2 (fun x=> jz F x.1 x.2) hjz).1
     · intro r
       have hx:MeasurePreserving (MeasurableEquiv.neg ℝ) v0 v0:=
        Measure.measurePreserving_neg v0
       exact (hx.integrable_comp_emb (MeasurableEquiv.neg ℝ).measurableEmbedding).2 (hL1 r)
    have ES (G:ℝ → ℝ → ℝ) (hG:MemLp (fun x:ℝ×ℝ=> x.1*G x.1 x.2) 2 mu):
     energy G=(∫ x:ℝ×ℝ,(br x.1 x.2)^2+(bz x.1 x.2)^2 ∂mu)+
     (∫ x:ℝ×ℝ,(x.1*G x.1 x.2)^2 ∂mu):=by
     dsimp only [energy]
     calc
      _= ∫ x:ℝ×ℝ,((br x.1 x.2)^2+(bz x.1 x.2)^2)+(x.1*G x.1 x.2)^2 ∂mu:=by
       apply integral_congr_ae
       filter_upwards [] with x
       simp only [velocity,Fin.sum_univ_succ,Matrix.cons_val_zero,Matrix.cons_val_succ,Fin.sum_univ_zero]
       ring
      _=_:=integral_add (hbr.integrable_sq.add hbz.integrable_sq) hG.integrable_sq
    have HE:energy (R F)=energy F:=by
     rw [ES (R F) hswR,ES F hsw]
     apply congrArg (fun a:ℝ=> (∫ x:ℝ×ℝ,(br x.1 x.2)^2+(bz x.1 x.2)^2 ∂mu)+a)
     exact CI.1 (fun x:ℝ×ℝ=> (x.1*F x.1 x.2)^2)
    have hM1:M1 (R F)=M1 F:=by dsimp only [M1];rw [hM,HE]
    have hM0:M0 (R F)=M0 F:=by dsimp only [M0];rw [hnormJ,hM1]
    have hN:N (R F)=N F:=by dsimp only [N];rw [HE,hM,hM0,hM1,hlam,hnormjr,hnormjz]
    have hW:W (R F)=W F:=by
     funext r
     exact congrArg sSup ((CD.2 F).2 r)
    have hHat:(fun r: {r:ℝ // 0 ≤ r}=> fun k:ℝ=> ‖FT (R F) r.val k‖)=
     (fun r: {r:ℝ // 0 ≤ r}=> fun k:ℝ=> ‖FT F r.val k‖):=by
     funext r k
     exact CF (F r.val) (hL1 r.val) k
    have hPi:Pi (R F)=Pi F:=by
     dsimp only [Pi]
     rw [hW,hHat,hN]
    have hP (r z:ℝ):P r (-z)= -P r z:=(CD.1 rho r z).2.2.2
    have hV (r z:ℝ):V r (-z)=V r z:=(CD.1 rho r z).2.2.1
    have hT:T (R F)= -T F:=(CI.2 F P V hP hV).1
    have hQ (radius:ℝ):Q radius (R F)=Q radius F:=(CI.2 F P V hP hV).2 radius
    have hPiQ:PiQ (R F)=PiQ F:=by
     dsimp only [PiQ]
     rw [hPi]
     exact congrArg (fun a=> (Pi F,a)) (funext (fun radius=> hQ radius.val))
    have hD (eps:ℝ):D eps (R F)=D eps F:=by dsimp only [D];rw [hnormjr,hnormjz]
    have hC (eps:ℝ):C eps (R F)= -C eps F:=by
     dsimp only [C]
     rw [hT,hD,neg_div]
    have HB (eps K:ℝ):Budget eps K (R F) ↔ Budget eps K F:=by
     dsimp only [Budget]
     rw [hM,hlam,hD]
     have hs:(∀ r z:ℝ,(1/2:ℝ)<r → R F r z=0) ↔ (∀ r z:ℝ,(1/2:ℝ)<r → F r z=0):=by
      constructor
      · intro h r z hr
        simpa only [R,neg_neg] using h r (-z) hr
      · intro h r z hr
        exact h r (-z) hr
     rw [hs]
    have PB (a b t:ℝ) (hb:b= -a): |a| ≤ max |a-t| |b-t|:=by
     have ht: |a-b| ≤ |a-t|+|b-t|:=by
      calc
       _= |(a-t)-(b-t)|:=by apply congrArg abs;ring
       _ ≤ _:=abs_sub _ _
     have hm1:=le_max_left |a-t| |b-t|
     have hm2:=le_max_right |a-t| |b-t|
     have he: |a-b|=2*|a|:=by rw [hb,sub_neg_eq_add,← two_mul,abs_mul];norm_num
     rw [he] at ht
     linarith only [ht,hm1,hm2]
    refine ⟨hvalidR,HE,hN,hPi,hPiQ,hT,?_,?_,?_⟩
    · intro eps K
      exact ⟨hD eps,hC eps,HB eps K⟩
    · intro eps G
      rw [hPi]
      exact PB (C eps F) (C eps (R F)) (G (Pi F)) (hC eps)
    · intro eps G
      rw [hPiQ]
      exact PB (C eps F) (C eps (R F)) (G (PiQ F)) (hC eps)
  )
end BRKWorkspace
