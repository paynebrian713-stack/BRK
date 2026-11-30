import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
    let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
    let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
    let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
    let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
    let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
    let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
    let Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    change ∀ ρ : ℝ → ℝ, _
    let a : ℝ := 1/4
    let b : ℝ := 1/2
    let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
      ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
      0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
    let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
    let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
    let ee : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => deriv (gg chi d) r+r*ff chi d r
    have denpos {d : ℝ} (hd : 0 < d) (r : ℝ) : 0 < r^2+d^2 := by positivity
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
  
    have cc_g_deriv {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (r : ℝ) :
        deriv (gg chi d) r = -(deriv chi r*Real.log (r^2+d^2))/2-r*ff chi d r := by
      have hp := denpos hd r
      have hq : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
        convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;>
          simp [pow_two,id_eq,two_mul]
      have hh := (((h.1.differentiable_one r).hasDerivAt.mul (hq.log hp.ne')).neg).div_const 2
      have hh' : HasDerivAt (gg chi d)
          (-(deriv chi r*Real.log (r^2+d^2))/2-r*ff chi d r) r := by
        apply hh.congr_deriv
        dsimp only [ff]
        field_simp
        ring
      exact hh'.deriv
  
    have cc_defect_eq {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (r : ℝ) :
        ee chi d r = -(deriv chi r*Real.log (r^2+d^2))/2 := by
      dsimp only [ee]
      rw [cc_g_deriv h hd]; ring
  
    have cc_deriv_const_closed  {q : ℝ → ℝ} {lo hi c r : ℝ} (hlt : lo < hi)
        (hc : ∀ x ∈ Set.Icc lo hi, q x = c) (hr : r ∈ Set.Icc lo hi) : deriv q r = 0 := by
      have hh := (hasDerivWithinAt_const r (Set.Icc lo hi) c).congr_of_mem hc hr
      exact hh.deriv_eq_zero (uniqueDiffOn_Icc hlt r hr)
  
    have cc_defect_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : b ≤ r) :
        ee chi d r = 0 := by
      have hz : deriv chi r = 0 := cc_deriv_const_closed (lo:=b) (hi:=r+1) (c:=0)
        (by linarith) (fun x hx => h.2.2.1 x hx.1) ⟨hr,by linarith⟩
      rw [cc_defect_eq h hd,hz]; ring
  
    have cc_f_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (ff chi d) :=
      h.1.continuous.div ((continuous_id.pow 2).add continuous_const)
        (fun r => (denpos hd r).ne')
  
    have cc_log_cont {d : ℝ} (hd : 0 < d) : Continuous (fun r : ℝ => Real.log (r^2+d^2)) :=
      ((continuous_id.pow 2).add continuous_const).log
        (fun r => (denpos hd r).ne')
  
    have cc_e_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (ee chi d) := by
      have he : ee chi d = fun r => -(deriv chi r*Real.log (r^2+d^2))/2 :=
        funext (cc_defect_eq h hd)
      rw [he]
      exact ((h.1.continuous_deriv_one.mul (cc_log_cont hd)).neg).div_const 2
  
    have cc_dg_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (deriv (gg chi d)) := by
      have he : deriv (gg chi d) = fun r => ee chi d r-r*ff chi d r := by
        funext r; dsimp [ee]; ring
      rw [he]
      exact (cc_e_cont h hd).sub (continuous_id.mul (cc_f_cont h hd))
  
  
    have bb_f_deriv {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (r : ℝ) :
        deriv (ff chi d) r = deriv chi r/(r^2+d^2) - 2*r*chi r/(r^2+d^2)^2 := by
      have hp := denpos hd r
      have hq : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
        convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;>
          simp [pow_two,id_eq,two_mul]
      have hh := (h.1.differentiable_one r).hasDerivAt.div hq hp.ne'
      have hh' : HasDerivAt (ff chi d)
          (deriv chi r/(r^2+d^2) - 2*r*chi r/(r^2+d^2)^2) r := by
        apply hh.congr_deriv
        field_simp
      exact hh'.deriv
  
    have bb_chi_deriv_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : deriv chi r = 0 :=
      cc_deriv_const_closed (lo:=b) (hi:=r+1) (c:=0) (by linarith)
        (fun x hx => h.2.2.1 x hx.1) ⟨hr,by linarith⟩
  
    have bb_df_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (deriv (ff chi d)) := by
      have he : deriv (ff chi d) = fun r => deriv chi r/(r^2+d^2) - 2*r*chi r/(r^2+d^2)^2 :=
        funext (bb_f_deriv h hd)
      rw [he]
      have q := (continuous_id.pow 2).add (continuous_const (y:=d^2))
      exact (h.1.continuous_deriv_one.div q (fun r => (denpos hd r).ne')).sub
        (((continuous_const.mul continuous_id).mul h.1.continuous).div (q.pow 2)
          (fun r => pow_ne_zero 2 (denpos hd r).ne'))
  
    have bb_f_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : ff chi d r = 0 := by simp [ff,h.2.2.1 r hr]
  
    have bb_df_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : b ≤ r) : deriv (ff chi d) r = 0 := by
      rw [bb_f_deriv h hd r,bb_chi_deriv_outer h hr,h.2.2.1 r hr]; ring
  
    have bb_g_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (gg chi d) :=
      (h.1.continuous.mul (cc_log_cont hd)).neg.div_const 2
  
    have bb_g_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : gg chi d r = 0 := by simp [gg,h.2.2.1 r hr]
  
  
    let Fq : ℝ → ℝ → ℝ := fun s z => iteratedDeriv 2 (q s) z
    let V0 : ℝ → ℝ → ℝ := fun r z => -iteratedDeriv 2 (Y r) z
    let E : ℂ → ℂ := fun w => Complex.exp (w^2)
    let P1 : ℂ → ℂ := fun w => 2*w*E w
    let P2 : ℂ → ℂ := fun w => (2+4*w^2)*E w
    let P3 : ℂ → ℂ := fun w => (12*w+8*w^3)*E w
    let P4 : ℂ → ℂ := fun w => (12+48*w^2+16*w^4)*E w
    have d0 (w : ℂ) : HasDerivAt E (P1 w) w := by
      as_aux_lemma =>
        convert ((hasDerivAt_id w).mul (hasDerivAt_id w)).cexp using 1 <;> (try ext x) <;>
          simp only [E, P1, Pi.pow_apply, Pi.mul_apply, id_eq, pow_two] <;> ring
    have d1 (w : ℂ) : HasDerivAt P1 (P2 w) w := by
      as_aux_lemma =>
        convert ((hasDerivAt_id w).const_mul (2:ℂ)).mul (d0 w) using 1 <;>
          (try ext x) <;> simp only [P1, P2, E, Pi.mul_apply, id_eq] <;> ring
    have d2 (w : ℂ) : HasDerivAt P2 (P3 w) w := by
      as_aux_lemma =>
        convert (((hasDerivAt_id w).mul (hasDerivAt_id w)).const_mul (4:ℂ)).const_add 2 |>.mul (d0 w) using 1 <;>
          (try ext x) <;> simp only [P1, P2, P3, E, Pi.mul_apply, Pi.add_apply, Pi.pow_apply, id_eq] <;> ring
    have d3 (w : ℂ) : HasDerivAt P3 (P4 w) w := by
      as_aux_lemma =>
        convert (((hasDerivAt_id w).const_mul (12:ℂ)).add
          ((((hasDerivAt_id w).mul (hasDerivAt_id w)).mul (hasDerivAt_id w)).const_mul (8:ℂ))).mul (d0 w) using 1 <;>
          (try ext x) <;> simp only [P1, P3, P4, E, Pi.mul_apply, Pi.add_apply, Pi.pow_apply, id_eq] <;> ring
    have dz0 (s z : ℝ) : HasDerivAt (q s)
        ((P1 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re) z := by
      as_aux_lemma =>
        simpa only [q, E, one_mul, mul_one, Function.comp_def, id_eq, Pi.neg_apply] using
          (((d0 _).comp (z:ℂ) (((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ))).real_of_complex)
    have dz1 (s z : ℝ) : HasDerivAt
        (fun t : ℝ => (P1 ((s:ℂ)+(t:ℂ)*Complex.I)*Complex.I).re)
        ((-P2 ((s:ℂ)+(z:ℂ)*Complex.I)).re) z := by
      as_aux_lemma =>
        simpa only [one_mul, mul_one, mul_assoc, Complex.I_mul_I, mul_neg_one, Function.comp_def, id_eq, Pi.neg_apply] using
          ((((d1 _).comp (z:ℂ) (((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ))).mul_const Complex.I).real_of_complex)
    have hq1 (s : ℝ) : deriv (q s) =
        fun z : ℝ => (P1 ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I).re :=
      funext (fun z => (dz0 s z).deriv)
    have hF (s z : ℝ) : Fq s z = (-P2 ((s:ℂ)+(z:ℂ)*Complex.I)).re := by
      as_aux_lemma =>
        dsimp [Fq]
        rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one, hq1]
        exact (dz1 s z).deriv
    have ds0 (s z : ℝ) : HasDerivAt
        (fun t : ℝ => (-P2 ((t:ℂ)+(z:ℂ)*Complex.I)).re)
        ((-P3 ((s:ℂ)+(z:ℂ)*Complex.I)).re) s := by
      as_aux_lemma =>
        simpa only [one_mul, mul_one, Function.comp_def, id_eq, Pi.neg_apply] using
          (((d2 _).comp (s:ℂ) ((hasDerivAt_id (s:ℂ)).add_const ((z:ℂ)*Complex.I))).neg.real_of_complex)
    have ds1 (s z : ℝ) : HasDerivAt
        (fun t : ℝ => (-P3 ((t:ℂ)+(z:ℂ)*Complex.I)).re)
        ((-P4 ((s:ℂ)+(z:ℂ)*Complex.I)).re) s := by
      as_aux_lemma =>
        simpa only [one_mul, mul_one, Function.comp_def, id_eq, Pi.neg_apply] using
          (((d3 _).comp (s:ℂ) ((hasDerivAt_id (s:ℂ)).add_const ((z:ℂ)*Complex.I))).neg.real_of_complex)
    have dsF (s z : ℝ) : HasDerivAt (fun t : ℝ => Fq t z)
        ((-P3 ((s:ℂ)+(z:ℂ)*Complex.I)).re) s := by
      as_aux_lemma =>
        have hh : (fun t : ℝ => Fq t z) = fun t : ℝ => (-P2 ((t:ℂ)+(z:ℂ)*Complex.I)).re :=
          funext (fun t => hF t z)
        rw [hh]
        exact ds0 s z
    have hFr (z : ℝ) : deriv (fun t : ℝ => Fq t z) =
        fun s : ℝ => (-P3 ((s:ℂ)+(z:ℂ)*Complex.I)).re :=
      funext (fun s => (dsF s z).deriv)
    have hF2 (s z : ℝ) : iteratedDeriv 2 (fun t : ℝ => Fq t z) s =
        (-P4 ((s:ℂ)+(z:ℂ)*Complex.I)).re := by
      as_aux_lemma =>
        rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one, hFr]
        exact (ds1 s z).deriv
    have e0 (z : ℝ) : E ((0:ℂ)+(z:ℂ)*Complex.I) = (Real.exp (-(z^2)):ℂ) := by
      as_aux_lemma =>
        dsimp [E]
        rw [show ((0:ℂ)+(z:ℂ)*Complex.I)^2 = ((-(z^2):ℝ):ℂ) by
          simp only [zero_add, mul_pow, Complex.I_sq, Complex.ofReal_neg, Complex.ofReal_pow]
          ring]
        exact (Complex.ofReal_exp _).symm
    have e0r (z : ℝ) : (E ((z:ℂ)*Complex.I)).re = Real.exp (-(z^2)) := by
      as_aux_lemma =>
        simpa only [zero_add, Complex.ofReal_re] using congrArg Complex.re (e0 z)
    have e0i (z : ℝ) : (E ((z:ℂ)*Complex.I)).im = 0 := by
      as_aux_lemma =>
        simpa only [zero_add, Complex.ofReal_im] using congrArg Complex.im (e0 z)
    have center (z : ℝ) : Fq 0 z = -H z ∧ deriv (fun s : ℝ => Fq s z) 0 = 0 := by
      as_aux_lemma =>
        constructor
        · rw [hF]
          dsimp [P2]
          simp [H, pow_two, Complex.mul_re, Complex.mul_im, e0r, e0i] <;> ring
        · rw [hFr]
          dsimp [P3]
          simp [pow_succ, Complex.mul_re, Complex.mul_im, e0r, e0i] <;> ring
    have bounds (s z : ℝ) (hs : |s| ≤ (1/2:ℝ)) :
        |Fq s z| ≤ Vs z ∧ |iteratedDeriv 2 (fun t : ℝ => Fq t z) s| ≤ 2*Ds z := by
      as_aux_lemma =>
        let w : ℂ := (s:ℂ)+(z:ℂ)*Complex.I
        have hs2 : s^2 ≤ (1/4:ℝ) := by
          have hh := abs_le.mp hs
          nlinarith [mul_nonneg (sub_nonneg.mpr hh.1) (sub_nonneg.mpr hh.2)]
        have hn : ‖w‖^2 = s^2+z^2 := by
          simp [w, Complex.sq_norm, Complex.normSq_apply] <;> ring
        have hn4 : ‖w‖^4 = (s^2+z^2)^2 := by
          rw [show ‖w‖^4 = (‖w‖^2)^2 by ring, hn]
        have hre : (w^2).re = s^2-z^2 := by
          simp [w, pow_two, Complex.mul_re, Complex.mul_im] <;> ring
        have he : ‖E w‖ ≤ Real.exp (1/4-z^2) := by
          dsimp [E]
          rw [Complex.norm_exp, hre]
          apply Real.exp_le_exp.mpr
          linarith only [hs2]
        have hp2 : ‖(2:ℂ)+4*w^2‖ ≤ 2+4*(1/4+z^2) := by
          calc
            _ ≤ ‖(2:ℂ)‖+‖4*w^2‖ := norm_add_le _ _
            _ = 2+4*‖w‖^2 := by norm_num [norm_mul, norm_pow]
            _ ≤ _ := by rw [hn]; linarith only [hs2]
        have hp4 : ‖(12:ℂ)+48*w^2+16*w^4‖ ≤ 12+48*(1/4+z^2)+16*(1/4+z^2)^2 := by
          have hpoly : ‖(12:ℂ)+48*w^2+16*w^4‖ ≤ 12+48*‖w‖^2+16*‖w‖^4 := by
            have ha := norm_add_le ((12:ℂ)+48*w^2) ((16:ℂ)*w^4)
            have hb := norm_add_le (12:ℂ) ((48:ℂ)*w^2)
            simp only [norm_mul, norm_pow, Complex.norm_ofNat] at ha hb
            linarith only [ha, hb]
          calc
            _ ≤ 12+48*‖w‖^2+16*‖w‖^4 := hpoly
            _ ≤ _ := by
              rw [hn4, hn]
              have hsq := mul_self_le_mul_self (by positivity : 0 ≤ s^2+z^2)
                (show s^2+z^2 ≤ 1/4+z^2 by linarith only [hs2])
              nlinarith only [hs2, hsq]
        constructor
        · rw [hF]
          calc
            _ ≤ ‖-P2 w‖ := Complex.abs_re_le_norm _
            _ = ‖(2:ℂ)+4*w^2‖*‖E w‖ := by rw [norm_neg]; exact norm_mul _ _
            _ ≤ (2+4*(1/4+z^2))*Real.exp (1/4-z^2) :=
              mul_le_mul hp2 he (norm_nonneg _) (by positivity)
            _ = _ := by dsimp [Vs]; ring
        · rw [hF2]
          calc
            _ ≤ ‖-P4 w‖ := Complex.abs_re_le_norm _
            _ = ‖(12:ℂ)+48*w^2+16*w^4‖*‖E w‖ := by rw [norm_neg]; exact norm_mul _ _
            _ ≤ (12+48*(1/4+z^2)+16*(1/4+z^2)^2)*Real.exp (1/4-z^2) :=
              mul_le_mul hp4 he (norm_nonneg _) (by positivity)
            _ = _ := by dsimp [Ds]; ring
    have kern : (∀ z : ℝ, Fq 0 z = -H z ∧ deriv (fun s : ℝ => Fq s z) 0 = 0) ∧
      (∀ s z : ℝ, |s| ≤ (1/2 : ℝ) →
        |Fq s z| ≤ Vs z ∧ |iteratedDeriv 2 (fun t : ℝ => Fq t z) s| ≤ 2*Ds z ∧
        |Fq s z-Fq 0 z| ≤ s^2*Ds z) := by
      as_aux_lemma =>
        refine ⟨center, ?_⟩
        intro s z hs
        have hb := bounds s z hs
        refine ⟨hb.1, hb.2, ?_⟩
        let G : ℝ → ℝ := fun t => (-P3 (((s*t:ℝ):ℂ)+(z:ℂ)*Complex.I)).re * s
        let GP : ℝ → ℝ := fun t => (-P4 (((s*t:ℝ):ℂ)+(z:ℂ)*Complex.I)).re * s^2
        let R : ℝ → ℝ := fun t => Fq (s*t) z-Fq 0 z
        let B : ℝ → ℝ := fun t => Ds z*s^2*t^2
        have hdG (t : ℝ) : HasDerivAt G (GP t) t := by
          as_aux_lemma =>
            convert ((ds1 (s*t) z).comp t ((hasDerivAt_id t).const_mul s)).mul_const s using 1 <;>
              (try ext x) <;> simp only [G, GP, Pi.mul_apply, id_eq, Function.comp_def] <;> ring
        have hdR (t : ℝ) : HasDerivAt R (G t) t := by
          as_aux_lemma =>
            simpa only [R, G, mul_one, Pi.mul_apply, id_eq, Function.comp_def] using
              ((dsF (s*t) z).comp t ((hasDerivAt_id t).const_mul s)).sub_const (Fq 0 z)
        have hdB (t : ℝ) : HasDerivAt B (2*Ds z*s^2*t) t := by
          as_aux_lemma =>
            convert ((hasDerivAt_id t).mul (hasDerivAt_id t)).const_mul (Ds z*s^2) using 1 <;>
              (try ext x) <;> simp only [B, Pi.pow_apply, Pi.mul_apply, id_eq, pow_two] <;> ring
        have hGP : ∀ t ∈ Set.Ico (0:ℝ) 1, ‖GP t‖ ≤ 2*Ds z*s^2 := by
          as_aux_lemma =>
            intro t ht
            have hh : |s*t| ≤ (1/2:ℝ) := by
              rw [abs_mul, abs_of_nonneg ht.1]
              exact (mul_le_of_le_one_right (abs_nonneg s) ht.2.le).trans hs
            have h := (bounds (s*t) z hh).2
            rw [hF2] at h
            simp only [GP, Real.norm_eq_abs, abs_mul, abs_of_nonneg (sq_nonneg s)]
            exact mul_le_mul_of_nonneg_right h (sq_nonneg s)
        have hG0 : G 0 = 0 := by
          as_aux_lemma =>
            have hz := (center z).2
            rw [hFr] at hz
            simpa only [G, mul_zero, hz, zero_mul] using congrArg (fun x : ℝ => x*s) hz
        have hG : ∀ t ∈ Set.Icc (0:ℝ) 1, ‖G t‖ ≤ (2*Ds z*s^2)*t := by
          as_aux_lemma =>
            have hm := norm_image_sub_le_of_norm_deriv_le_segment' (f := G) (a := 0) (b := 1)
              (fun t _ => (hdG t).hasDerivWithinAt) hGP
            intro t ht
            simpa only [hG0, sub_zero] using hm t ht
        have hfin := image_norm_le_of_norm_deriv_right_le_deriv_boundary
          (f := R) (a := 0) (b := 1) (B := B)
          (fun t _ => (hdR t).continuousAt.continuousWithinAt)
          (fun t _ => (hdR t).hasDerivWithinAt)
          (by simp [R, B])
          hdB
          (fun t ht => hG t ⟨ht.1, ht.2.le⟩)
          (x := 1) (by constructor <;> norm_num)
        simpa [R, B, mul_comm] using hfin
    let w : ℝ → ℝ := fun θ => (2/Real.pi)*(Real.sin θ)^2
    have cw : Continuous w := by dsimp [w]; fun_prop
    have wp (θ : ℝ) : 0 ≤ w θ := by dsimp [w]; positivity
    have mass : (∫ θ in (0:ℝ)..Real.pi, w θ) = 1 := by
      dsimp [w]
      rw [intervalIntegral.integral_const_mul, integral_sin_sq]
      simp only [Real.sin_zero, Real.cos_zero, Real.sin_pi, Real.cos_pi, zero_mul, mul_zero, sub_zero, zero_sub, neg_zero, zero_add]
      field_simp [Real.pi_ne_zero]
    have under_integral (f g : ℝ → ℝ → ℝ)
        (hf : ContDiff ℝ 1 (Function.uncurry f))
        (hfg : ∀ x θ : ℝ, HasDerivAt (fun t => f t θ) (g x θ) x)
        (x : ℝ) :
        HasDerivAt (fun t => ∫ θ in (0:ℝ)..Real.pi, f t θ)
          (∫ θ in (0:ℝ)..Real.pi, g x θ) x := by
      as_aux_lemma =>
        have hd := intervalIntegral.hasFDerivAt_integral_of_contDiffOn
          (μ := MeasureTheory.volume) (f := f) (u := Set.univ)
          (a := 0) (b := Real.pi) (x₀ := x) Filter.univ_mem hf.contDiffOn
        have he : (fun θ => fderiv ℝ (fun t => f t θ) x) =
            fun θ => g x θ • (1 : ℝ →L[ℝ] ℝ) := by
          funext θ
          ext t
          simp only [fderiv_eq_deriv_mul, (hfg x θ).deriv,
            ContinuousLinearMap.smul_apply, ContinuousLinearMap.one_apply, smul_eq_mul]
        rw [he, intervalIntegral.integral_smul_const] at hd
        simpa using hd.hasDerivAt
    let Q1 : ℝ → ℝ → ℝ → ℝ := fun r z θ =>
      (Real.sin θ)^2 * (P1 (((r*Real.cos θ:ℝ):ℂ)+(z:ℂ)*Complex.I)*Complex.I).re
    have smoothC (r : ℝ) : ContDiff ℝ 1
        (fun p : ℝ × ℝ => ((r*Real.cos p.2:ℝ):ℂ)+(p.1:ℂ)*Complex.I) := by
      have hs : ContDiff ℝ 1 (fun p : ℝ × ℝ => r*Real.cos p.2) := by fun_prop
      have hz : ContDiff ℝ 1 (fun p : ℝ × ℝ => p.1) := contDiff_fst
      have hi : ContDiff ℝ 1 (fun _ : ℝ × ℝ => Complex.I) := contDiff_const
      simpa only [Function.comp_def, Complex.ofRealCLM_apply] using
        (Complex.ofRealCLM.contDiff.comp hs).add ((Complex.ofRealCLM.contDiff.comp hz).mul hi)
    have smooth0 (r : ℝ) : ContDiff ℝ 1
        (Function.uncurry (fun z θ : ℝ => (Real.sin θ)^2*q (r*Real.cos θ) z)) := by
      have hs : ContDiff ℝ 1 (fun p : ℝ × ℝ => (Real.sin p.2)^2) := by fun_prop
      have he : ContDiff ℝ 1 E := by dsimp [E]; fun_prop
      simpa only [Function.uncurry, Function.comp_def, q, E, Complex.reCLM_apply] using!
        hs.mul (Complex.reCLM.contDiff.comp (he.comp (smoothC r)))
    have smooth1 (r : ℝ) : ContDiff ℝ 1 (Function.uncurry (Q1 r)) := by
      have hs : ContDiff ℝ 1 (fun p : ℝ × ℝ => (Real.sin p.2)^2) := by fun_prop
      have hp : ContDiff ℝ 1 P1 := by dsimp [P1, E]; fun_prop
      have hi : ContDiff ℝ 1 (fun _ : ℝ × ℝ => Complex.I) := contDiff_const
      have hg := (hp.comp (smoothC r)).mul hi
      simpa only [Function.uncurry, Function.comp_def, Q1, Complex.reCLM_apply] using!
        hs.mul (Complex.reCLM.contDiff.comp hg)
    have yd1 (r z : ℝ) : HasDerivAt (Y r)
        ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, Q1 r z θ)) z := by
      have h := under_integral
        (fun z θ : ℝ => (Real.sin θ)^2*q (r*Real.cos θ) z)
        (Q1 r) (smooth0 r)
        (fun z θ => by simpa only [Q1] using (dz0 (r*Real.cos θ) z).const_mul ((Real.sin θ)^2)) z
      simpa only [Y] using h.const_mul (2/Real.pi)
    have yd2 (r z : ℝ) : HasDerivAt
        (fun t => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, Q1 r t θ))
        ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Fq (r*Real.cos θ) z)) z := by
      have h := under_integral (Q1 r)
        (fun z θ : ℝ => (Real.sin θ)^2*Fq (r*Real.cos θ) z) (smooth1 r)
        (fun z θ => by simpa only [Q1, hF] using (dz1 (r*Real.cos θ) z).const_mul ((Real.sin θ)^2)) z
      exact h.const_mul (2/Real.pi)
    have yd (r : ℝ) : deriv (Y r) =
        fun z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, Q1 r z θ) :=
      funext (fun z => (yd1 r z).deriv)
    have commute (r z : ℝ) : iteratedDeriv 2 (Y r) z =
        (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Fq (r*Real.cos θ) z) := by
      rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one, yd]
      exact (yd2 r z).deriv
    have cF (r z : ℝ) : Continuous (fun θ => Fq (r*Real.cos θ) z) := by
      simp_rw [hF]
      dsimp [P2, E]
      fun_prop
    have rep (r z : ℝ) : V0 r z =
        ∫ θ in (0:ℝ)..Real.pi, w θ*(-Fq (r*Real.cos θ) z) := by
      dsimp [V0]
      rw [commute]
      simp only [w, mul_assoc, mul_neg, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_neg]
    have avg_bound (a : ℝ → ℝ) (C : ℝ) (ha : ∀ θ, |a θ| ≤ C) :
        |∫ θ in (0:ℝ)..Real.pi, w θ*a θ| ≤ C := by
      have h := intervalIntegral.norm_integral_le_of_norm_le
        (μ := MeasureTheory.volume) (f := fun θ => w θ*a θ) (g := fun θ => w θ*C) Real.pi_pos.le
        (Filter.Eventually.of_forall (fun θ _ => by
          simp only [Real.norm_eq_abs, abs_mul, abs_of_nonneg (wp θ)]
          exact mul_le_mul_of_nonneg_left (ha θ) (wp θ)))
        ((cw.mul continuous_const).intervalIntegrable 0 Real.pi)
      simpa only [Real.norm_eq_abs, intervalIntegral.integral_mul_const, mass, one_mul] using h
    have near (r z : ℝ) (hr : 0 ≤ r) (hb : r ≤ (1/2:ℝ)) :
        |V0 r z-H z| ≤ r^2*Ds z ∧ |V0 r z| ≤ Vs z := by
      have hc (θ : ℝ) : |r*Real.cos θ| ≤ r := by
        rw [abs_mul, abs_of_nonneg hr]
        exact mul_le_of_le_one_right hr (Real.abs_cos_le_one θ)
      have hs (θ : ℝ) : |r*Real.cos θ| ≤ (1/2:ℝ) := (hc θ).trans hb
      have hh (θ : ℝ) := kern.2 (r*Real.cos θ) z (hs θ)
      constructor
      · have heq : V0 r z-H z =
            ∫ θ in (0:ℝ)..Real.pi, w θ*((-Fq (r*Real.cos θ) z)-H z) := by
          simp_rw [mul_sub]
          rw [intervalIntegral.integral_sub (μ := MeasureTheory.volume)
            (f := fun θ : ℝ => w θ*(-Fq (r*Real.cos θ) z))
            (g := fun θ : ℝ => w θ*H z)
            ((cw.mul (cF r z).neg).intervalIntegrable 0 Real.pi)
            ((cw.mul continuous_const).intervalIntegrable 0 Real.pi),
            intervalIntegral.integral_mul_const, mass, one_mul, ← rep]
        rw [heq]
        apply avg_bound
        intro θ
        have he : |(-Fq (r*Real.cos θ) z)-H z| =
            |Fq (r*Real.cos θ) z-Fq 0 z| := by
          rw [(kern.1 z).1]
          convert abs_neg (Fq (r*Real.cos θ) z+H z) using 1 <;> ring
        rw [he]
        have hsq : (r*Real.cos θ)^2 ≤ r^2 := by
          have h := (sq_le_sq₀ (abs_nonneg (r*Real.cos θ)) hr).2 (hc θ)
          simpa only [sq_abs] using h
        exact (hh θ).2.2.trans
          (mul_le_mul_of_nonneg_right hsq (by dsimp [Ds]; positivity))
      · rw [rep]
        apply avg_bound
        intro θ
        simpa only [abs_neg] using (hh θ).1
  
    have dA (z : ℝ) : HasDerivAt A (B z) z := by
      dsimp only [A,B]
      convert (((hasDerivAt_id z).pow 2).neg).exp using 1 <;> (try ext t) <;> (try simp) <;> ring
    have dB (z : ℝ) : HasDerivAt B (-H z) z := by
      have hp : HasDerivAt (fun t : ℝ => -2*t) (-2) z := by
        convert (hasDerivAt_id z).const_mul (-2) using 1 <;> simp
      have he : HasDerivAt (fun t : ℝ => -(t^2)) (-2*z) z := by
        convert ((hasDerivAt_id z).pow 2).neg using 1 <;> (try ext t) <;> (try simp) <;> ring
      convert hp.mul he.exp using 1 <;> (try ext t) <;> dsimp only [B,H] <;> (try simp) <;> ring
  
    have continuousV0 : Continuous (Function.uncurry V0) := by
      have ci : ContDiff ℝ 1 (fun x : (ℝ×ℝ)×ℝ =>
          w x.2*((P2 (((x.1.1*Real.cos x.2:ℝ):ℂ)+(x.1.2:ℂ)*Complex.I)).re)) := by
        have hc : ContDiff ℝ 1 (fun x : (ℝ×ℝ)×ℝ => P2 (((x.1.1*Real.cos x.2:ℝ):ℂ)+(x.1.2:ℂ)*Complex.I)) := by
          have hs : ContDiff ℝ 1 (fun x : (ℝ×ℝ)×ℝ => x.1.1*Real.cos x.2) := by fun_prop
          have hz : ContDiff ℝ 1 (fun x : (ℝ×ℝ)×ℝ => x.1.2) := by fun_prop
          have ha := (Complex.ofRealCLM.contDiff.comp hs).add
            ((Complex.ofRealCLM.contDiff.comp hz).mul (contDiff_const (c := Complex.I)))
          have hp : ContDiff ℝ 1 P2 := by dsimp only [P2,E]; fun_prop
          exact hp.comp ha
        have hw : ContDiff ℝ 1 (fun x : (ℝ×ℝ)×ℝ => w x.2) := by dsimp only [w]; fun_prop
        simpa only [Function.comp_def] using! hw.mul (Complex.reCLM.contDiff.comp hc)
      have hi := ci.parametric_intervalIntegral (μ := MeasureTheory.volume) (a := (0:ℝ)) (b := Real.pi)
      have he : Function.uncurry V0=(fun x : ℝ×ℝ => ∫ θ in (0:ℝ)..Real.pi,
          w θ*(P2 (((x.1*Real.cos θ:ℝ):ℂ)+(x.2:ℂ)*Complex.I)).re) := by
        funext x
        rw [Function.uncurry,rep]
        apply intervalIntegral.integral_congr
        intro θ _
        dsimp only
        rw [hF]
        simp only [Complex.neg_re,neg_neg]
      rw [he]
      exact hi.continuous
  
    have sum5 (t : Fin 5 → ℝ) : (∑ i : Fin 5, t i)=t 0+t 1+t 2+t 3+t 4 := by
      simp [Fin.sum_univ_succ]
      ring
    have fiveAbs (a b c d e : ℝ) : |a+b+c+d+e| ≤ |a|+|b|+|c|+|d|+|e| := by
      linarith only [abs_add_le (((a+b)+c)+d) e,abs_add_le ((a+b)+c) d,abs_add_le (a+b) c,abs_add_le a b]
    have radialPos : ∀ᵐ r ∂radial, 0 < r := by
      dsimp only [radial]
      rw [MeasureTheory.ae_withDensity_iff (by fun_prop)]
      filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
      exact fun _ => hr
  
    intro ρ hρ evenρ innerρ outerρ χ hχ evenχ innerχ outerχ C0 C1 posC0 posC1 boundχ bounddχ d hd hdmax gamma hgamma sigma hsign
    let l : ℝ := (d^4)⁻¹
    let Al : ℝ → ℝ := fun z => A (z/l)
    let f : ℝ → ℝ := fun r => χ r/(r^2+d^2)
    let g : ℝ → ℝ := fun r => -(χ r*Real.log (r^2+d^2))/2
    let e : ℝ → ℝ := fun r => deriv g r+r*f r
    let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
    let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
    let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
    let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)
    let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
    let j : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => J t z) r
    let h : ℝ → ℝ → ℝ := fun r z => (r*F r z)*V r z
    let G : ℝ×ℝ → ℝ := fun x => (j x.1 x.2+sigma*h x.1 x.2)/gamma
    let p : Fin 5 → ℝ → ℝ := ![fun r => d^2*|deriv f r|,fun r => |e r|,
      fun r => |r|^3*|f r|,fun r => d^8*|r| *|f r|,fun r => |r| *|g r|]
    let v : Fin 5 → ℝ → ℝ := ![fun z => (d^2)⁻¹*|deriv Al z|,fun z => |H z|,
      Ds,fun z => z^2*|H z|,fun z => |B z| *Vs z]
    let C : ℝ := 5*((2*C0^2+3*C1^2/16)*(∫ z : ℝ, (deriv A z)^2)+
      (3*C1^2/8)*(∫ z : ℝ, (H z)^2)+(C0^2/64)*(∫ z : ℝ, (Ds z)^2)+
      (C0^2/64)*(∫ z : ℝ, (z^2*H z)^2)+(C0^2/8)*(∫ z : ℝ, (B z*Vs z)^2))
    change (∀ r z : ℝ, G (r,z) = -deriv f r*deriv Al z+sigma*e r*H z+
      sigma*r*f r*Al z*(V r z-H z)+sigma*r*f r*(Al z-1)*H z+r*g r*B z*V r z) ∧
    (∀ r z : ℝ, (1/2:ℝ) ≤ r → G (r,z)=0) ∧
    (∀ r z : ℝ, 0 < r → |G (r,z)| ≤ ∑ i : Fin 5, p i r*v i z) ∧
    (∀ i : Fin 5, (∀ r : ℝ, 0 ≤ p i r) ∧ (∀ z : ℝ, 0 ≤ v i z)) ∧
    MeasureTheory.AEStronglyMeasurable G mu
  
    have hyp : Hyp χ C0 C1 := ⟨hχ.of_le (by simp [N]),
      (fun r hr => innerχ r (by rw [abs_of_nonneg hr.1]; exact hr.2)),
      (fun r hr => outerχ r (hr.trans (le_abs_self r))),posC0,posC1,boundχ,bounddχ⟩
    have hl : 0 < l := inv_pos.mpr (pow_pos hd 4)
    have ss : sigma^2=1 := by rcases hsign with hs|hs <;> rw [hs] <;> norm_num
    have sa : |sigma|=1 := by rcases hsign with hs|hs <;> rw [hs] <;> norm_num
    have Vspos (z : ℝ) : 0 ≤ Vs z := by dsimp only [Vs]; positivity
    have Dspos (z : ℝ) : 0 ≤ Ds z := by dsimp only [Ds]; positivity
    have AlSmall (z : ℝ) : |Al z| ≤ 1 ∧ |Al z-1| ≤ z^2/l^2 := by
      have he : Real.exp (-((z/l)^2)) ≤ 1 := Real.exp_le_one_iff.mpr (neg_nonpos.mpr (sq_nonneg _))
      have hp := (Real.exp_pos (-((z/l)^2))).le
      dsimp only [Al,A]
      constructor
      · simpa only [abs_of_nonneg hp] using he
      · rw [abs_of_nonpos (sub_nonpos.mpr he)]
        have ht := Real.add_one_le_exp (-((z/l)^2))
        simp only [div_pow] at ht ⊢
        linarith only [ht]
    have AlDiff : ContDiff ℝ 1 Al := by dsimp only [Al,A]; fun_prop
    have fDiff : ContDiff ℝ 1 f := by
      exact (hχ.of_le (by simp [N])).div ((contDiff_id.pow 2).add contDiff_const) (fun r => (denpos hd r).ne')
    have gDiff : ContDiff ℝ 1 g := by
      exact (((hχ.of_le (by simp [N])).mul
        (((contDiff_id.pow 2).add contDiff_const).log (fun r => (denpos hd r).ne'))).neg).div_const 2
    have Jvalue (r z : ℝ) : J r z=gamma*(-f r*deriv Al z+sigma*g r*H z) := by
      have hfd : HasDerivAt (F r) (gamma*(f r*deriv Al z+sigma*g r*(-H z))) z := by
        exact ((((AlDiff.differentiable_one z).hasDerivAt.const_mul (f r)).add
          ((dB z).const_mul (sigma*g r))).const_mul gamma)
      dsimp only [J]
      rw [hfd.deriv]
      ring
    have jvalue (r z : ℝ) : j r z=gamma*(-deriv f r*deriv Al z+sigma*deriv g r*H z) := by
      have he : (fun r : ℝ => J r z)=fun r => gamma*(-f r*deriv Al z+sigma*g r*H z) :=
        funext (fun r => Jvalue r z)
      dsimp only [j]
      rw [he]
      have ht := (((fDiff.differentiable_one r).hasDerivAt.mul_const (deriv Al z)).neg.add
        (((gDiff.differentiable_one r).hasDerivAt.const_mul sigma).mul_const (H z))).const_mul gamma
      simpa only [Pi.add_apply,Pi.neg_apply,Pi.mul_apply,neg_mul] using! ht.deriv
    have Vvalue (r z : ℝ) : V r z=ρ r*V0 r z := by
      have hU : U r=(fun z => (-ρ r)*deriv (Y r) z) := by
        funext z
        dsimp only [U,y]
        rw [deriv_const_mul_field]
        ring
      dsimp only [V]
      rw [hU,deriv_const_mul_field]
      dsimp only [V0]
      rw [show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one]
      ring
    have Vnear (r z : ℝ) (hr : 0 ≤ r) (hb : r ≤ (1/2:ℝ)) :
        |V r z-H z| ≤ r^2*Ds z ∧ |V r z| ≤ Vs z := by
      have hi : ρ r=1 := innerρ r (by rw [abs_of_nonneg hr]; exact hb.trans (by norm_num))
      rw [Vvalue,hi,one_mul]
      exact near r z hr hb
    have AlBound (z : ℝ) : |Al z| ≤ 1 := (AlSmall z).1
    have AlRemainder (z : ℝ) : |Al z-1| ≤ d^8*z^2 := by
      calc
        _ ≤ z^2/l^2 := (AlSmall z).2
        _ = d^8*z^2 := by
          rw [div_eq_mul_inv]
          dsimp only [l]
          rw [inv_pow,inv_inv,← pow_mul]
          ring
    have cV : Continuous (Function.uncurry V) := by
      have hv : Function.uncurry V=(fun x : ℝ×ℝ => ρ x.1*V0 x.1 x.2) := funext (fun x => Vvalue x.1 x.2)
      rw [hv]
      exact (hρ.continuous.comp continuous_fst).mul continuousV0
    have cj : Continuous (Function.uncurry j) := by
      have he : Function.uncurry j=(fun x : ℝ×ℝ => gamma*(-deriv f x.1*deriv Al x.2+sigma*deriv g x.1*H x.2)) :=
        funext (fun x => jvalue x.1 x.2)
      rw [he]
      have cfa : Continuous (deriv f) := bb_df_cont hyp hd
      have cga : Continuous (deriv g) := cc_dg_cont hyp hd
      have cal : Continuous (deriv Al) := AlDiff.continuous_deriv_one
      have ch : Continuous H := by dsimp only [H]; fun_prop
      exact continuous_const.mul ((((cfa.comp continuous_fst).neg).mul (cal.comp continuous_snd)).add
        ((continuous_const.mul (cga.comp continuous_fst)).mul (ch.comp continuous_snd)))
    have cG : Continuous G := by
      have cB : Continuous B := by dsimp only [B]; fun_prop
      have cF : Continuous (Function.uncurry F) := continuous_const.mul
        (((fDiff.continuous.comp continuous_fst).mul (AlDiff.continuous.comp continuous_snd)).add
          ((continuous_const.mul (gDiff.continuous.comp continuous_fst)).mul (cB.comp continuous_snd)))
      have ch : Continuous (Function.uncurry h) := (continuous_fst.mul cF).mul cV
      exact (cj.add (continuous_const.mul ch)).div_const gamma
    have Gidentity (r z : ℝ) : G (r,z) = -deriv f r*deriv Al z+sigma*e r*H z+
        sigma*r*f r*Al z*(V r z-H z)+sigma*r*f r*(Al z-1)*H z+r*g r*B z*V r z := by
      dsimp only [G]
      apply (div_eq_iff hgamma.ne').2
      rw [jvalue]
      dsimp only [h,F,e]
      linear_combination (gamma*r*g r*B z*V r z)*ss
    have Gzero (r z : ℝ) (hr : (1/2:ℝ) ≤ r) : G (r,z)=0 := by
      have hf : f r=0 := bb_f_outer hyp hr
      have hdf : deriv f r=0 := bb_df_outer hyp hd hr
      have hg : g r=0 := bb_g_outer hyp hr
      have he : e r=0 := cc_defect_outer hyp hd hr
      rw [Gidentity]
      simp only [hf,hdf,hg,he,neg_zero,zero_mul,mul_zero,zero_add,add_zero]
  
    have ppos (i : Fin 5) (r : ℝ) : 0 ≤ p i r := by
      fin_cases i <;> simp [p] <;> positivity
    have vpos (i : Fin 5) (z : ℝ) : 0 ≤ v i z := by
      fin_cases i <;> simp [v,Ds,Vs] <;> positivity
    have Gdom (r z : ℝ) (hr : 0 < r) : |G (r,z)| ≤ ∑ i : Fin 5, p i r*v i z := by
      by_cases hb : r ≤ (1/2:ℝ)
      · have hv := Vnear r z hr.le hb
        have h0 : |-deriv f r*deriv Al z| ≤ p 0 r*v 0 z := by
          simp only [p,v,Matrix.cons_val_zero]
          rw [abs_mul,abs_neg]
          have hn := pow_ne_zero 2 hd.ne'
          field_simp <;> exact le_rfl
        have h1 : |sigma*e r*H z| ≤ p 1 r*v 1 z := by
          simp [p,v,abs_mul,sa]
        have h2 : |sigma*r*f r*Al z*(V r z-H z)| ≤ p 2 r*v 2 z := by
          calc
            _ = (r*|f r|) * |Al z| * |V r z-H z| := by rw [abs_mul,abs_mul,abs_mul,abs_mul,sa,abs_of_pos hr] <;> ring
            _ ≤ (r*|f r|)*1*(r^2*Ds z) := mul_le_mul
              (mul_le_mul_of_nonneg_left (AlBound z) (by positivity)) hv.1 (abs_nonneg _) (by positivity)
            _ = p 2 r*v 2 z := by simp [p,v,abs_of_pos hr] <;> ring
        have h3 : |sigma*r*f r*(Al z-1)*H z| ≤ p 3 r*v 3 z := by
          calc
            _ = (r*|f r|) * |Al z-1| * |H z| := by rw [abs_mul,abs_mul,abs_mul,abs_mul,sa,abs_of_pos hr] <;> ring
            _ ≤ (r*|f r|)*(d^8*z^2)*|H z| := mul_le_mul_of_nonneg_right
              (mul_le_mul_of_nonneg_left (AlRemainder z) (by positivity)) (abs_nonneg _)
            _ = p 3 r*v 3 z := by simp [p,v,abs_of_pos hr] <;> ring
        have h4 : |r*g r*B z*V r z| ≤ p 4 r*v 4 z := by
          calc
            _ = (r*|g r| * |B z|) * |V r z| := by rw [abs_mul,abs_mul,abs_mul,abs_of_pos hr] <;> ring
            _ ≤ (r*|g r| * |B z|) *Vs z := mul_le_mul_of_nonneg_left hv.2 (by positivity)
            _ = p 4 r*v 4 z := by simp [p,v,abs_of_pos hr] <;> ring
        rw [Gidentity]
        exact (fiveAbs _ _ _ _ _).trans (by rw [sum5]; exact add_le_add (add_le_add (add_le_add (add_le_add h0 h1) h2) h3) h4)
      · rw [Gzero r z (le_of_not_ge hb),abs_zero]
        exact Finset.sum_nonneg (fun i _ => mul_nonneg (ppos i r) (vpos i z))
    have Gmeas : MeasureTheory.AEStronglyMeasurable G mu := cG.aestronglyMeasurable
  
    exact ⟨Gidentity,Gzero,Gdom,(fun i => ⟨ppos i,vpos i⟩),Gmeas⟩
end BRKWorkspace
