import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  exact (open MeasureTheory Real in by
    as_aux_lemma =>
      let v0:Measure ℝ:=volume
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
      have IK :
       (let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
        let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*q (r*cos θ) z)
        ∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤:ℕ∞):WithTop ℕ∞) rho →
        (∀ r:ℝ, |r| ≤ 1 → rho r=1) →
        let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
        let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
        let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
        let P : ℝ → ℝ → ℝ := fun r z => deriv (fun t:ℝ => U t z) r
        Continuous (Function.uncurry P) ∧ Continuous (Function.uncurry V) ∧
        (∀ r z:ℝ, 0 ≤ r → r ≤ (1/2:ℝ) →
         |P r z| ≤ 12*exp (1/4) ∧ |V r z| ≤ 12*exp (1/4))) := by
       as_aux_lemma =>
        let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
        let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*q (r*cos θ) z)
        let E : ℝ → ℝ → ℝ := fun s z => exp (s^2-z^2)
        let Q1 : ℝ → ℝ → ℝ := fun s z => E s z*((-2*z)*cos (2*s*z)-2*s*sin (2*s*z))
        let Q2 : ℝ → ℝ → ℝ := fun s z => E s z*((4*z^2-2-4*s^2)*cos (2*s*z)+8*s*z*sin (2*s*z))
        let Q12 : ℝ → ℝ → ℝ := fun s z => E s z*((-8*s*z)*cos (2*s*z)+(4*z^2-4*s^2-2)*sin (2*s*z))
        have qreal (s z:ℝ) : q s z=E s z*cos (2*s*z) := by
         have hr : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).re=s^2-z^2 := by
          simp only [pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
          ring
         have hi : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).im=2*s*z := by
          simp only [pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
          ring
         dsimp only [q,E]
         rw [Complex.exp_re,hr,hi]
        have ez (s z:ℝ) : HasDerivAt (E s) (-2*z*E s z) z := by
         convert ((hasDerivAt_const z (s^2)).sub ((hasDerivAt_id z).pow 2)).exp using 1 <;> (try ext t) <;> simp only [E,id_eq,Pi.sub_apply,Pi.pow_apply] <;> ring
        have er (s z:ℝ) : HasDerivAt (fun t:ℝ => E t z) (2*s*E s z) s := by
         convert (((hasDerivAt_id s).pow 2).sub_const (z^2)).exp using 1 <;> (try ext t) <;> simp only [E,id_eq,Pi.sub_apply,Pi.pow_apply] <;> ring
        have cz (s z:ℝ) : HasDerivAt (fun t:ℝ => cos (2*s*t)) (-sin (2*s*z)*(2*s)) z := by
         simpa only [id_eq,mul_one] using ((hasDerivAt_id z).const_mul (2*s)).cos
        have sz (s z:ℝ) : HasDerivAt (fun t:ℝ => sin (2*s*t)) (cos (2*s*z)*(2*s)) z := by
         simpa only [id_eq,mul_one] using ((hasDerivAt_id z).const_mul (2*s)).sin
        have cr (s z:ℝ) : HasDerivAt (fun t:ℝ => cos (2*t*z)) (-sin (2*s*z)*(2*z)) s := by
         convert (((hasDerivAt_id s).const_mul 2).mul_const z).cos using 1 <;> (try ext t) <;> simp only [id_eq,mul_one,one_mul] <;> ring
        have sr (s z:ℝ) : HasDerivAt (fun t:ℝ => sin (2*t*z)) (cos (2*s*z)*(2*z)) s := by
         convert (((hasDerivAt_id s).const_mul 2).mul_const z).sin using 1 <;> (try ext t) <;> simp only [id_eq,mul_one,one_mul] <;> ring
        have d0 (s z:ℝ) : HasDerivAt (q s) (Q1 s z) z := by
         have he : q s=(fun z:ℝ => E s z*cos (2*s*z)) := funext (qreal s)
         rw [he]
         convert (ez s z).mul (cz s z) using 1 <;> dsimp only [Q1] <;> ring
        have d1 (s z:ℝ) : HasDerivAt (Q1 s) (Q2 s z) z := by
         have ha := (((hasDerivAt_id z).const_mul (-2)).mul (cz s z)).sub ((sz s z).const_mul (2*s))
         convert (ez s z).mul ha using 1 <;> (try ext t) <;> dsimp only [Q1,Q2,Pi.sub_apply,Pi.mul_apply,id_eq] <;> ring
        have d2 (s z:ℝ) : HasDerivAt (fun t:ℝ => Q1 t z) (Q12 s z) s := by
         have ha := ((cr s z).const_mul (-2*z)).sub (((hasDerivAt_id s).const_mul 2).mul (sr s z))
         convert (er s z).mul ha using 1 <;> (try ext t) <;> dsimp only [Q1,Q12,Pi.sub_apply,Pi.mul_apply,id_eq] <;> ring
        have under (f g:ℝ → ℝ → ℝ)
         (hf:ContDiff ℝ 1 (Function.uncurry f))
         (hfg:∀ x θ:ℝ,HasDerivAt (fun t=> f t θ) (g x θ) x)
         (x:ℝ):HasDerivAt (fun t=> ∫ θ in (0:ℝ)..Real.pi,f t θ)
          (∫ θ in (0:ℝ)..Real.pi,g x θ) x := by
         as_aux_lemma =>
          have hd:=intervalIntegral.hasFDerivAt_integral_of_contDiffOn
           (μ:=v0) (f:=f) (u:=Set.univ) (a:=0) (b:=Real.pi) (x₀:=x) Filter.univ_mem hf.contDiffOn
          have he:(fun θ=> fderiv ℝ (fun t=> f t θ) x)=fun θ=> g x θ • (1:ℝ →L[ℝ] ℝ) := by
           funext θ
           ext t
           simp only [fderiv_eq_deriv_mul,(hfg x θ).deriv,ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,smul_eq_mul]
          rw [he,intervalIntegral.integral_smul_const] at hd
          simpa using! hd.hasDerivAt
        have hm (r c:ℝ):HasDerivAt (fun t:ℝ=> t*c) c r := by
         convert (hasDerivAt_id r).mul_const c using 1 <;> (try ext t) <;> (try simp only [id_eq]) <;> ring
        have angleR (z:ℝ):ContDiff ℝ 1 (fun p:ℝ×ℝ => (p.1*cos p.2,z)) := by fun_prop
        have angleZ (r:ℝ):ContDiff ℝ 1 (fun p:ℝ×ℝ => (r*cos p.2,p.1)) := by fun_prop
        have RC (f g:ℝ → ℝ → ℝ) (w:ℝ → ℝ)
         (hf:ContDiff ℝ 1 (Function.uncurry f)) (hw:ContDiff ℝ 1 w)
         (hfg:∀ s z:ℝ,HasDerivAt (fun t:ℝ=> f t z) (g s z) s)
         (r z:ℝ):HasDerivAt
         (fun t:ℝ=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*f (t*cos θ) z))
         ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*cos θ*g (r*cos θ) z)) r := by
         as_aux_lemma =>
          have hc:ContDiff ℝ 1 (Function.uncurry (fun r θ:ℝ=> w θ*f (r*cos θ) z)) := by
           simpa only [Function.uncurry,Function.comp_def] using! (hw.comp contDiff_snd).mul (hf.comp (angleR z))
          have hd:=under (fun r θ:ℝ=> w θ*f (r*cos θ) z) (fun r θ:ℝ=> w θ*cos θ*g (r*cos θ) z) hc
           (fun r θ=> by
            have hh:HasDerivAt (fun t:ℝ=> w θ*f (t*cos θ) z) (w θ*(g (r*cos θ) z*cos θ)) r := by
             have hc:HasDerivAt (fun t:ℝ=> f (t*cos θ) z) (g (r*cos θ) z*cos θ) r := by
              simpa only [Function.comp_def] using! HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ)
               (h₂:=fun t:ℝ=> f t z) (h:=fun t:ℝ=> t*cos θ) r (hfg (r*cos θ) z) (hm r (cos θ))
             exact hc.const_mul (w θ)
            exact hh.congr_deriv (by ring)) r
          exact hd.const_mul (2/Real.pi)
        have AC (f g:ℝ → ℝ → ℝ) (w:ℝ → ℝ)
         (hf:ContDiff ℝ 1 (Function.uncurry f)) (hw:ContDiff ℝ 1 w)
         (hfg:∀ s z:ℝ,HasDerivAt (f s) (g s z) z)
         (r z:ℝ):HasDerivAt
         (fun t:ℝ=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*f (r*cos θ) t))
         ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*g (r*cos θ) z)) z := by
         as_aux_lemma =>
          have hc:ContDiff ℝ 1 (Function.uncurry (fun z θ:ℝ=> w θ*f (r*cos θ) z)) := by
           simpa only [Function.uncurry,Function.comp_def] using! (hw.comp contDiff_snd).mul (hf.comp (angleZ r))
          exact (under (fun z θ:ℝ=> w θ*f (r*cos θ) z) (fun z θ:ℝ=> w θ*g (r*cos θ) z) hc
           (fun z θ=> (hfg (r*cos θ) z).const_mul (w θ)) z).const_mul (2/Real.pi)
        have smoothQ:ContDiff ℝ 1 (Function.uncurry q) := by
         have he:Function.uncurry q=(fun p:ℝ×ℝ => exp (p.1^2-p.2^2)*cos (2*p.1*p.2)) := funext (fun p=>qreal p.1 p.2)
         rw [he]
         fun_prop
        have smoothQ1:ContDiff ℝ 1 (Function.uncurry Q1) := by dsimp only [Q1,E,Function.uncurry];fun_prop
        have smoothQ2:ContDiff ℝ 1 (Function.uncurry Q2) := by dsimp only [Q2,E,Function.uncurry];fun_prop
        have smoothQ12:ContDiff ℝ 1 (Function.uncurry Q12) := by dsimp only [Q12,E,Function.uncurry];fun_prop
        let A0 : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*Q1 (r*cos θ) z)
        let A1 : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*cos θ*Q12 (r*cos θ) z)
        let A2 : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*Q2 (r*cos θ) z)
        have sw:ContDiff ℝ 1 (fun θ:ℝ => (sin θ)^2) := by fun_prop
        have dY (r z:ℝ):HasDerivAt (Y r) (A0 r z) z := AC q Q1 _ smoothQ sw d0 r z
        have dA0z (r z:ℝ):HasDerivAt (A0 r) (A2 r z) z := AC Q1 Q2 _ smoothQ1 sw d1 r z
        have dA0r (r z:ℝ):HasDerivAt (fun t:ℝ => A0 t z) (A1 r z) r := RC Q1 Q12 _ smoothQ1 sw d2 r z
        have cAvg (f:ℝ → ℝ → ℝ) (w:ℝ → ℝ)
         (hf:ContDiff ℝ 1 (Function.uncurry f)) (hw:ContDiff ℝ 1 w):
         Continuous (fun p:ℝ×ℝ => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*f (p.1*cos θ) p.2)) := by
         as_aux_lemma =>
          have ha:ContDiff ℝ 0 (fun p:(ℝ×ℝ)×ℝ => (p.1.1*cos p.2,p.1.2)) := by fun_prop
          have hh:ContDiff ℝ 0 (fun p:(ℝ×ℝ)×ℝ => w p.2*f (p.1.1*cos p.2) p.1.2) := by
           simpa only [Function.comp_def,Function.uncurry] using! ((hw.of_le (by norm_num)).comp contDiff_snd).mul ((hf.of_le (by norm_num)).comp ha)
          exact (hh.parametric_intervalIntegral (μ:=v0) (a:=0) (b:=Real.pi)).continuous.const_mul (2/Real.pi)
        have c0:Continuous (Function.uncurry A0) := cAvg Q1 _ smoothQ1 sw
        have c1:Continuous (Function.uncurry A1) := cAvg Q12 _ smoothQ12 (by fun_prop)
        have c2:Continuous (Function.uncurry A2) := cAvg Q2 _ smoothQ2 sw
        have avgConst (f:ℝ → ℝ) (M:ℝ) (h:∀ θ:ℝ,|f θ| ≤ M):
         |(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,f θ)| ≤ 2*M := by
         have hi:=intervalIntegral.norm_integral_le_of_norm_le_const (a:=(0:ℝ)) (b:=Real.pi) (f:=f) (C:=M)
          (fun θ _=>by simpa only [norm_eq_abs] using h θ)
         have hi':|∫ θ in (0:ℝ)..Real.pi,f θ| ≤ M*Real.pi := by
          simpa only [norm_eq_abs,sub_zero,abs_of_pos pi_pos] using hi
         rw [abs_mul,abs_of_pos (div_pos (by norm_num:(0:ℝ)<2) pi_pos)]
         calc
          _ ≤ (2/Real.pi)*(M*Real.pi) := mul_le_mul_of_nonneg_left hi' (by positivity)
          _ = 2*M := by field_simp [pi_ne_zero]
        have KB (s z:ℝ) (hs:|s| ≤ (1/2:ℝ)) : |Q2 s z| ≤ 6*exp (1/4) ∧ |Q12 s z| ≤ 6*exp (1/4) := by
         have hs0:=abs_le.mp hs
         have hs2:s^2 ≤ (1/4:ℝ) := by nlinarith [sq_nonneg (s+1/2),sq_nonneg (s-1/2)]
         have hsabs:|s| ≤ (1/2:ℝ) := hs
         have hz:2*|z| ≤ 1+z^2 := by nlinarith [sq_nonneg (|z|-1),sq_abs z]
         have ht1:|4*z^2-2-4*s^2| ≤ 4*z^2+3 := by
          apply abs_le.mpr
          constructor <;> nlinarith [sq_nonneg s,sq_nonneg z]
         have ht2:|4*z^2-4*s^2-2| ≤ 4*z^2+3 := by
          rw [show 4*z^2-4*s^2-2=4*z^2-2-4*s^2 by ring]
          exact ht1
         have ht3:|8*s*z| ≤ 2*(1+z^2) := by
          have hm:=mul_le_mul_of_nonneg_right hsabs (abs_nonneg z)
          rw [abs_mul,abs_mul,abs_of_pos (by norm_num:(0:ℝ)<8)]
          nlinarith [abs_nonneg z]
         have hh (a b:ℝ):|a*cos (2*s*z)+b*sin (2*s*z)| ≤ |a|+|b| :=
          (abs_add_le _ _).trans (add_le_add
           (by rw [abs_mul];exact mul_le_of_le_one_right (abs_nonneg _) (abs_cos_le_one _))
           (by rw [abs_mul];exact mul_le_of_le_one_right (abs_nonneg _) (abs_sin_le_one _)))
         have hq2:|(4*z^2-2-4*s^2)*cos (2*s*z)+8*s*z*sin (2*s*z)| ≤ 6*(1+z^2) := by
          have h:=hh (4*z^2-2-4*s^2) (8*s*z)
          nlinarith [sq_nonneg z]
         have hq12:|(-8*s*z)*cos (2*s*z)+(4*z^2-4*s^2-2)*sin (2*s*z)| ≤ 6*(1+z^2) := by
          rw [show (-8*s*z)= -(8*s*z) by ring]
          have h:=hh (-(8*s*z)) (4*z^2-4*s^2-2)
          rw [abs_neg] at h
          nlinarith [sq_nonneg z]
         have hG:(1+z^2)*exp (1/4-z^2) ≤ exp (1/4) := by
          have he:=add_one_le_exp (z^2)
          have hm:=mul_le_mul_of_nonneg_right he (le_of_lt (exp_pos (1/4-z^2)))
          have hx:exp (z^2)*exp (1/4-z^2)=exp (1/4) := by rw [← exp_add];congr 1;ring
          rw [hx] at hm
          nlinarith
         have hE:E s z ≤ exp (1/4-z^2) := exp_le_exp.mpr (by linarith only [hs2])
         constructor
         · dsimp only [Q2,E]
           rw [abs_mul,abs_of_pos (exp_pos _)]
           have hm:=mul_le_mul hE hq2 (abs_nonneg _) (le_of_lt (exp_pos _))
           nlinarith
         · dsimp only [Q12,E]
           rw [abs_mul,abs_of_pos (exp_pos _)]
           have hm:=mul_le_mul hE hq12 (abs_nonneg _) (le_of_lt (exp_pos _))
           nlinarith
        have AB (r z:ℝ) (hr:0 ≤ r) (hb:r ≤ (1/2:ℝ)):
         |A1 r z| ≤ 12*exp (1/4) ∧ |A2 r z| ≤ 12*exp (1/4) := by
         have hc (θ:ℝ):|r*cos θ| ≤ (1/2:ℝ) := by
          rw [abs_mul,abs_of_nonneg hr]
          exact (mul_le_of_le_one_right hr (abs_cos_le_one θ)).trans hb
         have hw (θ:ℝ):|(sin θ)^2| ≤ 1 := by
          rw [abs_of_nonneg (sq_nonneg _)]
          nlinarith [sin_sq_add_cos_sq θ,sq_nonneg (cos θ)]
         constructor
         · apply (avgConst _ (6*exp (1/4)) _).trans (by ring_nf;exact le_rfl)
           intro θ
           rw [abs_mul,abs_mul]
           exact (mul_le_mul (mul_le_mul (hw θ) (abs_cos_le_one θ) (abs_nonneg _) (by norm_num))
            (KB _ _ (hc θ)).2 (abs_nonneg _) (by norm_num)).trans (by simp)
         · apply (avgConst _ (6*exp (1/4)) _).trans (by ring_nf;exact le_rfl)
           intro θ
           rw [abs_mul]
           exact (mul_le_mul (hw θ) (KB _ _ (hc θ)).1 (abs_nonneg _) (by norm_num)).trans (by simp)
        change ∀ rho:ℝ → ℝ,_
        intro rho hrho hinner
        let y:ℝ → ℝ → ℝ := fun r z=>rho r*Y r z
        let U:ℝ → ℝ → ℝ := fun r z=> -deriv (y r) z
        let V:ℝ → ℝ → ℝ := fun r z=>deriv (U r) z
        let P:ℝ → ℝ → ℝ := fun r z=>deriv (fun t:ℝ=>U t z) r
        have hrho1:ContDiff ℝ 1 rho := hrho.of_le (by simp)
        have ue (r z:ℝ):U r z= -(rho r*A0 r z) := by
         dsimp only [U,y]
         rw [((dY r z).const_mul (rho r)).deriv]
        have ve (r z:ℝ):V r z= -(rho r*A2 r z) := by
         have he:U r=(fun z:ℝ=> -(rho r*A0 r z)) := funext (ue r)
         dsimp only [V]
         rw [he]
         exact (((dA0z r z).const_mul (rho r)).neg).deriv
        have pe (r z:ℝ):P r z= -(deriv rho r*A0 r z+rho r*A1 r z) := by
         have he:(fun t:ℝ=>U t z)=(fun t:ℝ=> -(rho t*A0 t z)) := funext (fun t=>ue t z)
         dsimp only [P]
         rw [he]
         exact (((hrho1.differentiable_one r).hasDerivAt.mul (dA0r r z)).neg).deriv
        refine ⟨?_,?_,?_⟩
        · have he:Function.uncurry P=(fun x:ℝ×ℝ=> -(deriv rho x.1*A0 x.1 x.2+rho x.1*A1 x.1 x.2)) := funext (fun x=>pe x.1 x.2)
          rw [he]
          exact (((hrho1.continuous_deriv_one.comp continuous_fst).mul c0).add ((hrho.continuous.comp continuous_fst).mul c1)).neg
        · have he:Function.uncurry V=(fun x:ℝ×ℝ=> -(rho x.1*A2 x.1 x.2)) := funext (fun x=>ve x.1 x.2)
          rw [he]
          exact ((hrho.continuous.comp continuous_fst).mul c2).neg
        · intro r z hr hb
          change |P r z| ≤ _ ∧ |V r z| ≤ _
          have hval:rho r=1 := hinner r (by rw [abs_of_nonneg hr];linarith)
          have hd:deriv rho r=0 := by
           have he:rho =ᶠ[nhds r] (fun _=> (1:ℝ)) := by
            filter_upwards [Ioo_mem_nhds (by linarith:(-1:ℝ)<r) (by linarith:r<(1:ℝ))] with x hx
            exact hinner x (abs_le.mpr ⟨le_of_lt hx.1,le_of_lt hx.2⟩)
           simpa only [deriv_const] using he.deriv_eq
          simpa only [pe,ve,hval,hd,zero_mul,zero_add,one_mul,abs_neg] using AB r z hr hb
      dbg_trace "actual kernel bounded"
      let radial:Measure ℝ := (v0.restrict (Set.Ioi (0:ℝ))).withDensity (fun r=> ENNReal.ofReal r)
      let mu:Measure (ℝ×ℝ) := radial.prod v0
      let q:ℝ → ℝ → ℝ := fun s z=> (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
      let Y:ℝ → ℝ → ℝ := fun r z=> (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(sin θ)^2*q (r*cos θ) z)
      change ∀ rho:ℝ → ℝ,_
      intro rho hrho heven hinner houter
      let y:ℝ → ℝ → ℝ := fun r z=>rho r*Y r z
      let U:ℝ → ℝ → ℝ := fun r z=> -deriv (y r) z
      let V:ℝ → ℝ → ℝ := fun r z=>deriv (U r) z
      let P:ℝ → ℝ → ℝ := fun r z=>deriv (fun t:ℝ=>U t z) r
      let a:ℝ:=1/4
      let b:ℝ:=1/2
      let Hyp:(ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1=>
       ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a,chi r=1) ∧ (∀ r,b ≤ r → chi r=0) ∧
       0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r,0 ≤ r → |chi r| ≤ C0) ∧ (∀ r,0 ≤ r → |deriv chi r| ≤ C1)
      let A:ℝ → ℝ:=fun z=>exp (-(z^2))
      let B:ℝ → ℝ:=fun z=> -2*z*exp (-(z^2))
      change ∀ chi:ℝ → ℝ,_
      intro chi C0 C1 h d hd hdmax gamma sigma
      let ell:ℝ:=(d^4)⁻¹
      let Al:ℝ → ℝ:=fun z=>A (z/ell)
      let f:ℝ → ℝ:=fun r=>chi r/(r^2+d^2)
      let g:ℝ → ℝ:=fun r=> -(chi r*log (r^2+d^2))/2
      let F:ℝ → ℝ → ℝ:=fun r z=>gamma*(f r*Al z+sigma*g r*B z)
      let J:ℝ → ℝ → ℝ:=fun r z=> -deriv (F r) z
      let jr:ℝ → ℝ → ℝ:=fun r z=>deriv (fun t:ℝ=>J t z) r
      let jz:ℝ → ℝ → ℝ:=fun r z=>deriv (J r) z
      let ut:(ℝ×ℝ) → ℝ:=fun x=>x.1*F x.1 x.2
      let t1:(ℝ×ℝ) → ℝ:=fun x=>ut x*jz x.1 x.2*P x.1 x.2
      let t2:(ℝ×ℝ) → ℝ:=fun x=>ut x*jr x.1 x.2*V x.1 x.2
      let core:(ℝ×ℝ) → ℝ:=fun x=>ut x*(jz x.1 x.2*P x.1 x.2-jr x.1 x.2*V x.1 x.2)
      let hfun:(ℝ×ℝ) → ℝ:=fun x=>ut x*V x.1 x.2
      let QR:ℝ → (ℝ×ℝ) → ℝ:=fun R x=>if x.1<R then (hfun x)^2 else 0
      change MemLp ut 2 mu ∧ Integrable t1 mu ∧ Integrable t2 mu ∧ Integrable core mu ∧
       MemLp hfun 2 mu ∧ Integrable (fun x=>(hfun x)^2) mu ∧
       (∫ x,core x ∂mu)=(∫ x,t1 x ∂mu)-(∫ x,t2 x ∂mu) ∧
       (∀ R:ℝ,0<R → Integrable (QR R) mu ∧ 0 ≤ (∫ x,QR R x ∂mu) ∧
       (∫ x,QR R x ∂mu) ≤ (∫ x,(hfun x)^2 ∂mu))
      have si:=IS chi C0 C1 h d hd hdmax gamma sigma
      have mjr:MemLp (fun x:ℝ×ℝ=>jr x.1 x.2) 2 mu:=si.2.2.1
      have mjz:MemLp (fun x:ℝ×ℝ=>jz x.1 x.2) 2 mu:=si.2.2.2.1
      have msw:MemLp ut 2 mu:=si.2.2.2.2.1
      have ki:=IK rho hrho hinner
      have cp:Continuous (Function.uncurry P):=ki.1
      have cv:Continuous (Function.uncurry V):=ki.2.1
      have bounds:=ki.2.2
      let strip:Set (ℝ×ℝ):={x | 0 ≤ x.1 ∧ x.1 ≤ (1/2:ℝ)}
      have sm:MeasurableSet strip :=
       ((isClosed_le continuous_const continuous_fst).measurableSet).inter
       ((isClosed_le continuous_fst continuous_const).measurableSet)
      let PV:(ℝ×ℝ) → ℝ:=strip.indicator (Function.uncurry P)
      let VV:(ℝ×ℝ) → ℝ:=strip.indicator (Function.uncurry V)
      have mp:MemLp PV ⊤ mu := by
       apply memLp_top_of_bound (cp.aestronglyMeasurable.indicator sm) (12*exp (1/4))
       exact Filter.Eventually.of_forall (fun x=>by
        by_cases hx:x ∈ strip
        · simpa only [PV,Set.indicator_of_mem hx,norm_eq_abs,Function.uncurry] using (bounds x.1 x.2 hx.1 hx.2).1
        · simp only [PV,Set.indicator_of_notMem hx,norm_zero]
          positivity)
      have mv:MemLp VV ⊤ mu := by
       apply memLp_top_of_bound (cv.aestronglyMeasurable.indicator sm) (12*exp (1/4))
       exact Filter.Eventually.of_forall (fun x=>by
        by_cases hx:x ∈ strip
        · simpa only [VV,Set.indicator_of_mem hx,norm_eq_abs,Function.uncurry] using (bounds x.1 x.2 hx.1 hx.2).2
        · simp only [VV,Set.indicator_of_notMem hx,norm_zero]
          positivity)
      letI:SigmaFinite radial:=SigmaFinite.withDensity_ofReal (μ:=v0.restrict (Set.Ioi (0:ℝ))) id
      have RP:∀ᵐ r ∂radial,0<r := by
       dsimp only [radial]
       rw [ae_withDensity_iff (by fun_prop)]
       filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
       exact fun _=>hr
      have PP:∀ᵐ x ∂mu,0<x.1 := by
       apply (Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
       filter_upwards [RP] with r hr
       exact Filter.Eventually.of_forall (fun z:ℝ=>hr)
      have Fzero (r z:ℝ) (hr:(1/2:ℝ) ≤ r):F r z=0 := by
       have hc:chi r=0:=h.2.2.1 r hr
       dsimp only [F,f,g]
       rw [hc]
       simp
      have mask (K:ℝ → ℝ → ℝ) :
       (fun x:ℝ×ℝ=>ut x*strip.indicator (Function.uncurry K) x) =ᵐ[mu]
       (fun x:ℝ×ℝ=>ut x*K x.1 x.2) := by
       filter_upwards [PP] with x hx
       by_cases hb:x.1 ≤ (1/2:ℝ)
       · have hs:x ∈ strip:=⟨hx.le,hb⟩
         simp only [Set.indicator_of_mem hs,Function.uncurry]
       · have hz:=Fzero x.1 x.2 (le_of_not_ge hb)
         simp only [ut,hz,mul_zero,zero_mul]
      have mhP:MemLp (fun x:ℝ×ℝ=>ut x*P x.1 x.2) 2 mu :=
       (memLp_congr_ae (mask P)).mp (show MemLp (fun x:ℝ×ℝ=>ut x*PV x) 2 mu from msw.mul mp)
      have mhV:MemLp hfun 2 mu :=
       (memLp_congr_ae (mask V)).mp (show MemLp (fun x:ℝ×ℝ=>ut x*VV x) 2 mu from msw.mul mv)
      have it1:Integrable t1 mu := by
       apply (mjz.integrable_mul mhP).congr
       exact Filter.Eventually.of_forall (fun x=>by dsimp only [Pi.mul_apply,t1];ring)
      have it2:Integrable t2 mu := by
       apply (mjr.integrable_mul mhV).congr
       exact Filter.Eventually.of_forall (fun x=>by dsimp only [Pi.mul_apply,t2,hfun];ring)
      have ce:core=(fun x=>t1 x-t2 x):=funext (fun x=>by dsimp only [core,t1,t2];ring)
      have ic:Integrable core mu := by rw [ce];exact it1.sub it2
      have isq:Integrable (fun x=>(hfun x)^2) mu:=mhV.integrable_sq
      refine ⟨msw,it1,it2,ic,mhV,isq,?_,?_⟩
      · rw [ce,integral_sub it1 it2]
      · intro R hR
        have hm:MeasurableSet {x:ℝ×ℝ | x.1<R}:=(isOpen_lt continuous_fst continuous_const).measurableSet
        have iq:Integrable (QR R) mu := by
         have eqi:QR R=Set.indicator {x:ℝ×ℝ | x.1<R} (fun x=>(hfun x)^2) := by
          funext x
          by_cases hx:x.1<R
          · rw [Set.indicator_of_mem (show x ∈ {x:ℝ×ℝ | x.1<R} from hx)]
            simp only [QR,if_pos hx]
          · rw [Set.indicator_of_notMem (show x ∉ {x:ℝ×ℝ | x.1<R} from hx)]
            simp only [QR,if_neg hx]
         rw [eqi]
         exact isq.indicator hm
        refine ⟨iq,?_,?_⟩
        · exact integral_nonneg (fun x=>by dsimp only [QR];split_ifs <;> positivity)
        · apply integral_mono iq isq
          intro x
          dsimp only [QR]
          split_ifs <;> nlinarith [sq_nonneg (hfun x)]
  )
end BRKWorkspace
