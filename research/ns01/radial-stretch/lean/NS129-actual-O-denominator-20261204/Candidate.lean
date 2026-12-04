import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have KB : (let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
  let S : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*(2*s*Real.cos (2*s*z)-2*z*Real.sin (2*s*z))
  let Z : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*(-2*z*Real.cos (2*s*z)-2*s*Real.sin (2*s*z))
  let X : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*
    (-8*s*z*Real.cos (2*s*z)+(4*z^2-4*s^2-2)*Real.sin (2*s*z))
  ∀ s z : ℝ, |s| ≤2 →
   |q s z| ≤32*(1+z^2)*Real.exp (4-z^2) ∧
   |S s z| ≤32*(1+z^2)*Real.exp (4-z^2) ∧
   |Z s z| ≤32*(1+z^2)*Real.exp (4-z^2) ∧
   |X s z| ≤32*(1+z^2)*Real.exp (4-z^2)
  ) := by
    as_aux_lemma =>
    let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
    let S : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*(2*s*Real.cos (2*s*z)-2*z*Real.sin (2*s*z))
    let Z : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*(-2*z*Real.cos (2*s*z)-2*s*Real.sin (2*s*z))
    let X : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*
      (-8*s*z*Real.cos (2*s*z)+(4*z^2-4*s^2-2)*Real.sin (2*s*z))
    have qreal (s z : ℝ) : q s z = Real.exp (s^2-z^2)*Real.cos (2*s*z) := by
      have hr : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).re = s^2-z^2 := by
        simp only [pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
        ring
      have hi : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).im = 2*s*z := by
        simp only [pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
        ring
      dsimp [q]
      rw [Complex.exp_re, hr, hi]
    have trigBound (a b t : ℝ) : |a*Real.cos t+b*Real.sin t| ≤ |a| + |b| := by
      calc
        _ ≤ |a*Real.cos t| + |b*Real.sin t| := abs_add_le _ _
        _ ≤ |a| *1+ |b| *1 := by
          simp only [abs_mul]
          exact add_le_add (mul_le_mul_of_nonneg_left (Real.abs_cos_le_one t) (abs_nonneg a))
            (mul_le_mul_of_nonneg_left (Real.abs_sin_le_one t) (abs_nonneg b))
        _ = _ := by ring
    have kernelBound (s z : ℝ) (hs : |s| ≤2) :
        |q s z| ≤32*(1+z^2)*Real.exp (4-z^2) ∧
        |S s z| ≤32*(1+z^2)*Real.exp (4-z^2) ∧
        |Z s z| ≤32*(1+z^2)*Real.exp (4-z^2) ∧
        |X s z| ≤32*(1+z^2)*Real.exp (4-z^2) := by
      as_aux_lemma =>
        have hs2 : s^2≤4 := by simpa only [sq_abs,show (2:ℝ)^2=4 by norm_num] using
          (sq_le_sq₀ (abs_nonneg s) (by norm_num : (0:ℝ)≤2)).mpr hs
        have hz2 : 2* |z| ≤1+z^2 := by nlinarith only [sq_nonneg (|z| -1),sq_abs z]
        have he : Real.exp (s^2-z^2)≤Real.exp (4-z^2) := Real.exp_le_exp.mpr (by linarith only [hs2])
        have mulBound (p : ℝ) (hp : |p| ≤32*(1+z^2)) :
            |Real.exp (s^2-z^2)*p| ≤32*(1+z^2)*Real.exp (4-z^2) := by
          rw [abs_mul,abs_of_pos (Real.exp_pos _)]
          exact (mul_le_mul he hp (abs_nonneg _) (by positivity)).trans_eq (mul_comm _ _)
        have aS : |2*s| =2* |s| := by rw [abs_mul];norm_num
        have bS : |(-2*z)| =2* |z| := by rw [abs_mul];norm_num
        have aZ : |(-2*z)| =2* |z| := bS
        have bZ : |(-2*s)| =2* |s| := by rw [abs_mul];norm_num
        have sb : |2*s*Real.cos (2*s*z)-2*z*Real.sin (2*s*z)| ≤32*(1+z^2) := by
          have ht := trigBound (2*s) (-2*z) (2*s*z)
          rw [aS,bS] at ht
          have hh : 2*s*Real.cos (2*s*z)-2*z*Real.sin (2*s*z)=
              (2*s)*Real.cos (2*s*z)+(-2*z)*Real.sin (2*s*z) := by ring
          rw [hh]
          exact ht.trans (by nlinarith only [hs,hz2,sq_nonneg z])
        have zb : |(-2*z*Real.cos (2*s*z)-2*s*Real.sin (2*s*z))| ≤32*(1+z^2) := by
          have ht := trigBound (-2*z) (-2*s) (2*s*z)
          rw [aZ,bZ] at ht
          have hh : -2*z*Real.cos (2*s*z)-2*s*Real.sin (2*s*z)=
              (-2*z)*Real.cos (2*s*z)+(-2*s)*Real.sin (2*s*z) := by ring
          rw [hh]
          exact ht.trans (by nlinarith only [hs,hz2,sq_nonneg z])
        have xb : |(-8*s*z*Real.cos (2*s*z)+(4*z^2-4*s^2-2)*Real.sin (2*s*z))| ≤32*(1+z^2) := by
          have ht := trigBound (-8*s*z) (4*z^2-4*s^2-2) (2*s*z)
          have hab : |4*z^2-4*s^2-2| ≤4*z^2+4*s^2+2 := by
            calc
              _ ≤ |4*z^2-4*s^2| + |2| := abs_sub _ _
              _ ≤ (|4*z^2| + |4*s^2|)+ |2| := add_le_add (abs_sub _ _) (le_refl _)
              _ = _ := by rw [abs_of_nonneg (by positivity : 0≤4*z^2),
                abs_of_nonneg (by positivity : 0≤4*s^2)];norm_num
          have ha : |(-8*s*z)| =8* |s| * |z| := by simp only [abs_mul];norm_num
          rw [ha] at ht
          have hm := mul_le_mul_of_nonneg_left hs (show 0≤8* |z| by positivity)
          nlinarith only [ht,hab,hm,hs2,hz2,sq_nonneg z]
        refine ⟨?_,mulBound _ sb,mulBound _ zb,mulBound _ xb⟩
        rw [qreal]
        apply mulBound
        exact (Real.abs_cos_le_one _).trans (by nlinarith only [sq_nonneg z])
    exact kernelBound
  have GI (b : ℝ) (hb : 0<b) (n : ℕ) :
      MeasureTheory.Integrable (fun z : ℝ => z^n*Real.exp (-b*z^2)) := by
    simpa only [Real.rpow_natCast] using
      (integrable_rpow_mul_exp_neg_mul_sq (b:=b) hb (s:=(n:ℝ))
        (lt_of_lt_of_le (by norm_num : (-1:ℝ)<0) (Nat.cast_nonneg n)))
  have PG (b : ℝ) (hb : 0<b) (n : ℕ) :
      MeasureTheory.MemLp (fun z : ℝ => z^n*Real.exp (-b*z^2)) 2 MeasureTheory.volume := by
    as_aux_lemma =>
      apply (MeasureTheory.memLp_two_iff_integrable_sq (by fun_prop)).2
      have he : (fun z : ℝ => (z^n*Real.exp (-b*z^2))^2)=
          (fun z : ℝ => z^(2*n)*Real.exp (-(2*b)*z^2)) := by
        funext z
        rw [mul_pow]
        congr 1
        · rw [Nat.mul_comm 2 n,pow_mul]
        · rw [pow_two,← Real.exp_add]
          congr 1
          ring
      rw [he]
      exact GI (2*b) (by positivity) (2*n)
  have CM : (let radial : MeasureTheory.Measure ℝ :=
      (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
      ∀ p : ℝ → ℝ, Continuous p → ∀ B : ℝ, (∀ r : ℝ, B≤r → p r=0) →
        MeasureTheory.MemLp p 2 radial) := by
    as_aux_lemma =>
      dsimp only
      intro p cp B hz
      apply (MeasureTheory.memLp_two_iff_integrable_sq cp.aestronglyMeasurable).2
      rw [MeasureTheory.integrable_withDensity_iff_integrable_smul'
        (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
      have hi := (continuous_id.mul (cp.pow 2)).integrableOn_Icc (μ:=MeasureTheory.volume) (a:=0) (b:=B)
      apply (hi.integrable_indicator measurableSet_Icc).restrict.congr
      filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
      by_cases hh : r ∈ Set.Icc 0 B
      · simp [hh,ENNReal.toReal_ofReal hr.le,smul_eq_mul]
      · have hb : B≤r := by by_contra hn;exact hh ⟨hr.le,le_of_lt (lt_of_not_ge hn)⟩
        simp [hh,hz r hb]
  have RG : (let radial : MeasureTheory.Measure ℝ :=
      (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
      MeasureTheory.MemLp (fun r : ℝ => Real.exp (-(r^2))) 2 radial) := by
    as_aux_lemma =>
      dsimp only
      apply (MeasureTheory.memLp_two_iff_integrable_sq (by fun_prop)).2
      rw [MeasureTheory.integrable_withDensity_iff_integrable_smul'
        (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
      apply ((GI 2 (by norm_num) 1).restrict).congr
      filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
      simp only [pow_one,ENNReal.toReal_ofReal hr.le,smul_eq_mul]
      have he : Real.exp (-(r^2))^2=Real.exp (-2*r^2) := by
        rw [pow_two,← Real.exp_add]
        congr 1
        ring
      rw [he]
  have PL (ν κ : MeasureTheory.Measure ℝ) [MeasureTheory.SigmaFinite ν] [MeasureTheory.SigmaFinite κ]
      (p q : ℝ → ℝ) (hp : MeasureTheory.MemLp p 2 ν) (hq : MeasureTheory.MemLp q 2 κ) :
      MeasureTheory.MemLp (fun x : ℝ×ℝ => p x.1*q x.2) 2 (ν.prod κ) := by
    as_aux_lemma =>
      apply (MeasureTheory.memLp_two_iff_integrable_sq
        ((hp.aestronglyMeasurable.comp_fst).mul hq.aestronglyMeasurable.comp_snd)).2
      simpa only [Pi.mul_apply,mul_pow] using hp.integrable_sq.mul_prod hq.integrable_sq
  have WZERO : (let radial : MeasureTheory.Measure ℝ :=
      (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
      ∀ G : ℝ → ℝ → ℝ,
      (∀ z : ℝ, ContinuousOn (fun r : ℝ => G r z) (Set.Ioi 0)) →
      (∀ r : ℝ, 0<r → Continuous (G r)) →
      ((fun x : ℝ×ℝ => G x.1 x.2)=ᵐ[radial.prod MeasureTheory.volume] 0) →
      ∀ r : ℝ, 0<r → ∀ z : ℝ, G r z=0) := by
    as_aux_lemma =>
      let radial : MeasureTheory.Measure ℝ :=
        (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
      letI : MeasureTheory.SigmaFinite radial :=
        MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
      change ∀ G : ℝ → ℝ → ℝ, _
      intro G cr cz hzero
      have hz := MeasureTheory.Measure.ae_ae_of_ae_prod hzero
      change ∀ᵐ r ∂(MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity
        (fun r => ENNReal.ofReal r), ∀ᵐ z ∂MeasureTheory.volume, G r z=0 at hz
      rw [MeasureTheory.ae_withDensity_iff (by fun_prop)] at hz
      have hall : ∀ᵐ r ∂MeasureTheory.volume.restrict (Set.Ioi (0:ℝ)), ∀ z : ℝ, G r z=0 := by
        filter_upwards [hz,MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr hp
        have he := hr (ne_of_gt (ENNReal.ofReal_pos.mpr hp))
        have hf : G r=(fun _ : ℝ => 0) := MeasureTheory.Measure.eq_of_ae_eq he (cz r hp) continuous_const
        exact fun z => congrFun hf z
      intro r hr z
      exact MeasureTheory.Measure.eqOn_open_of_ae_eq (hall.mono (fun _ hx => hx z))
        isOpen_Ioi (cr z) continuousOn_const hr
  have NZ (μ : MeasureTheory.Measure (ℝ×ℝ)) (f : (ℝ×ℝ) → ℝ)
      (hf : MeasureTheory.MemLp f 2 μ) (hn : ¬f=ᵐ[μ] 0) :
      0<(MeasureTheory.eLpNorm f 2 μ).toReal := by
    apply ENNReal.toReal_pos
    · intro hzero
      exact hn ((MeasureTheory.eLpNorm_eq_zero_iff (by norm_num : (2:ENNReal)≠0)).mp hzero)
    · exact ne_of_lt hf.eLpNorm_lt_top
  have CONST (f : ℝ → ℝ) (df : ∀ z : ℝ, HasDerivAt f 0 z) : ∀ z : ℝ, f z=f 0 := by
    as_aux_lemma =>
      have hd : Differentiable ℝ f := fun z => (df z).differentiableAt
      have he (a b : ℝ) (hab : a<b) : f b=f a := by
        obtain ⟨c,hc,h⟩ := exists_deriv_eq_slope f hab hd.continuous.continuousOn hd.differentiableOn
        rw [(df c).deriv] at h
        have hh : f b-f a=0 := (div_eq_zero_iff.mp h.symm).resolve_right (sub_ne_zero.mpr hab.ne')
        exact sub_eq_zero.mp hh
      intro z
      rcases lt_trichotomy 0 z with hz|hz|hz
      · exact he 0 z hz
      · simpa only [← hz]
      · exact (he z 0 hz).symm
  have SWIRL : (let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  ∀ O : ℝ,0<O →
  let a : ℝ := 1/4
  let b : ℝ := 1/2
  let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
   ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
   0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
  let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
  let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
  let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
  let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
  ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0<d → d≤a →
  ∀ gamma sigma : ℝ, sigma^2=1 →
  let ell : ℝ := (d^4)⁻¹
  let Al : ℝ → ℝ := fun z => A (z/ell)
  let F : ℝ → ℝ → ℝ := fun r z => gamma*(ff chi d r*Al z+sigma*gg chi d r*B z)
  let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
  let jr : (ℝ×ℝ) → ℝ := fun x => deriv (fun r : ℝ => J r x.2) x.1
  let jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2
  let D : ℝ → ℝ := fun eps => eps*((MeasureTheory.eLpNorm jr 2 mu).toReal+(MeasureTheory.eLpNorm jz 2 mu).toReal)*O
  MeasureTheory.MemLp jr 2 mu ∧ MeasureTheory.MemLp jz 2 mu ∧
  jz ((1/8:ℝ),0)=2*gamma*d^8/((1/8:ℝ)^2+d^2) ∧
  (gamma ≠ 0 → 0<(MeasureTheory.eLpNorm jz 2 mu).toReal) ∧
  (∀ eps : ℝ, 0<eps → eps≤1 → gamma ≠ 0 → 0<D eps) ∧
  (∀ eps : ℝ, 0<eps → eps≤1 → gamma=eps/(2*C0) → 0<D eps)
  ) := by
    as_aux_lemma =>
      let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
      let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
      change ∀ O : ℝ,0<O → _
      intro O op
      let a : ℝ := 1/4
      let b : ℝ := 1/2
      let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
        ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a,chi r=1) ∧ (∀ r,b≤r → chi r=0) ∧
        0≤C0 ∧ 0≤C1 ∧ (∀ r,0≤r → |chi r| ≤C0) ∧ (∀ r,0≤r → |deriv chi r| ≤C1)
      let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
      let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
      let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
      let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
      change ∀ chi : ℝ → ℝ, _
      intro chi C0 C1 h d hd hdmax gamma sigma hs
      let ell : ℝ := (d^4)⁻¹
      let Al : ℝ → ℝ := fun z => A (z/ell)
      let f : ℝ → ℝ := ff chi d
      let g : ℝ → ℝ := gg chi d
      let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)
      let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
      let jr : (ℝ×ℝ) → ℝ := fun x => deriv (fun r : ℝ => J r x.2) x.1
      let jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2
      let D : ℝ → ℝ := fun eps => eps*((MeasureTheory.eLpNorm jr 2 mu).toReal+(MeasureTheory.eLpNorm jz 2 mu).toReal)*O
      have dp (r : ℝ) : 0<r^2+d^2 := by positivity
      have cf : ContDiff ℝ 1 f := h.1.div ((contDiff_id.pow 2).add contDiff_const) (fun r => (dp r).ne')
      have clog : ContDiff ℝ 1 (fun r : ℝ => Real.log (r^2+d^2)) :=
        ((contDiff_id.pow 2).add contDiff_const).log (fun r => (dp r).ne')
      have cg : ContDiff ℝ 1 g := (h.1.mul clog).neg.div_const 2
      have fzero (r : ℝ) (hr : b≤r) : f r=0 := by dsimp only [f,ff];rw [h.2.2.1 r hr,zero_div]
      have gzero (r : ℝ) (hr : b≤r) : g r=0 := by dsimp only [g,gg];rw [h.2.2.1 r hr];ring
      have dfzero (p : ℝ → ℝ) (hz : ∀ r,b≤r → p r=0) {r : ℝ} (hr : b≤r) : deriv p r=0 := by
        have hc : ∀ x ∈ Set.Icc b (r+1),p x=(0:ℝ) := fun x hx => hz x hx.1
        have hh := (hasDerivWithinAt_const r (Set.Icc b (r+1)) (0:ℝ)).congr_of_mem hc ⟨hr,by linarith⟩
        exact hh.deriv_eq_zero (uniqueDiffOn_Icc (by linarith : b<r+1) r ⟨hr,by linarith⟩)
      have mf : MeasureTheory.MemLp f 2 radial := CM f cf.continuous b fzero
      have mg : MeasureTheory.MemLp g 2 radial := CM g cg.continuous b gzero
      have mdf : MeasureTheory.MemLp (deriv f) 2 radial := CM (deriv f) cf.continuous_deriv_one b (fun r hr => dfzero f fzero hr)
      have mdg : MeasureTheory.MemLp (deriv g) 2 radial := CM (deriv g) cg.continuous_deriv_one b (fun r hr => dfzero g gzero hr)
      let c : ℝ := d^8
      have cp : 0<c := pow_pos hd 8
      have al : Al=(fun z : ℝ => Real.exp (-c*z^2)) := by
        funext z
        dsimp only [Al,A,ell,c]
        rw [div_inv_eq_mul]
        congr 1
        ring
      have de (b z : ℝ) : HasDerivAt (fun t : ℝ => Real.exp (-b*t^2))
          (-2*b*z*Real.exp (-b*z^2)) z := by
        have hh : HasDerivAt (fun t : ℝ => -b*t^2) (-2*b*z) z := by
          convert ((hasDerivAt_id z).pow 2).const_mul (-b) using 1 <;>
            (try ext t) <;> simp only [Pi.pow_apply,id_eq] <;> ring
        convert hh.exp using 1 <;> ring
      have da (z : ℝ) : HasDerivAt Al (-2*c*z*Real.exp (-c*z^2)) z := by rw [al];exact de c z
      have ea : deriv Al=(fun z : ℝ => -2*c*z*Real.exp (-c*z^2)) := funext (fun z => (da z).deriv)
      have d2a (z : ℝ) : HasDerivAt (deriv Al) ((4*c^2*z^2-2*c)*Real.exp (-c*z^2)) z := by
        rw [ea]
        convert (((hasDerivAt_id z).const_mul (-2*c)).mul (de c z)) using 1 <;>
          (try ext t) <;> simp only [Pi.mul_apply,id_eq] <;> ring
      have e2a : deriv (deriv Al)=(fun z : ℝ => (4*c^2*z^2-2*c)*Real.exp (-c*z^2)) := funext (fun z => (d2a z).deriv)
      have db (z : ℝ) : HasDerivAt B ((4*z^2-2)*Real.exp (-(z^2))) z := by
        convert (((hasDerivAt_id z).const_mul (-2)).mul (de 1 z)) using 1 <;>
          (try ext t) <;> simp only [B,neg_one_mul,Pi.mul_apply,id_eq] <;> ring
      have eb : deriv B=(fun z : ℝ => (4*z^2-2)*Real.exp (-(z^2))) := funext (fun z => (db z).deriv)
      have d2b (z : ℝ) : HasDerivAt (deriv B) ((12*z-8*z^3)*Real.exp (-(z^2))) z := by
        rw [eb]
        convert ((((hasDerivAt_id z).pow 2).const_mul 4).sub_const 2).mul (de 1 z) using 1 <;>
          (try ext t) <;> simp only [neg_one_mul,Pi.mul_apply,Pi.pow_apply,id_eq] <;> ring
      have e2b : deriv (deriv B)=(fun z : ℝ => (12*z-8*z^3)*Real.exp (-(z^2))) := funext (fun z => (d2b z).deriv)
      have mda : MeasureTheory.MemLp (deriv Al) 2 MeasureTheory.volume := by
        have he : deriv Al=(fun z : ℝ => (-2*c)*(z^1*Real.exp (-c*z^2))) := by rw [ea];funext z;ring
        rw [he]
        exact (PG c cp 1).const_mul (-2*c)
      have md2a : MeasureTheory.MemLp (deriv (deriv Al)) 2 MeasureTheory.volume := by
        have he : deriv (deriv Al)=(fun z : ℝ =>
            (4*c^2)*(z^2*Real.exp (-c*z^2))+(-2*c)*(z^0*Real.exp (-c*z^2))) := by rw [e2a];funext z;ring
        rw [he]
        exact ((PG c cp 2).const_mul (4*c^2)).add ((PG c cp 0).const_mul (-2*c))
      have mdb : MeasureTheory.MemLp (deriv B) 2 MeasureTheory.volume := by
        have he : deriv B=(fun z : ℝ => 4*(z^2*Real.exp (-1*z^2))+(-2)*(z^0*Real.exp (-1*z^2))) := by rw [eb];funext z;simp only [neg_one_mul];ring
        rw [he]
        exact ((PG 1 (by norm_num) 2).const_mul 4).add ((PG 1 (by norm_num) 0).const_mul (-2))
      have md2b : MeasureTheory.MemLp (deriv (deriv B)) 2 MeasureTheory.volume := by
        have he : deriv (deriv B)=(fun z : ℝ =>
            12*(z^1*Real.exp (-1*z^2))+(-8)*(z^3*Real.exp (-1*z^2))) := by rw [e2b];funext z;simp only [neg_one_mul];ring
        rw [he]
        exact ((PG 1 (by norm_num) 1).const_mul 12).add ((PG 1 (by norm_num) 3).const_mul (-8))
      have jexpr (r z : ℝ) : J r z= -gamma*(f r*deriv Al z+sigma*g r*deriv B z) := by
        have ha := ((da z).differentiableAt.hasDerivAt).const_mul (f r)
        have hb := ((db z).differentiableAt.hasDerivAt).const_mul (sigma*g r)
        have hx : HasDerivAt (F r) (gamma*(f r*deriv Al z+sigma*g r*deriv B z)) z := by
          convert (ha.add hb).const_mul gamma using 1 <;> (try ext t) <;> dsimp only [F,Pi.add_apply] <;> ring
        dsimp only [J]
        rw [hx.deriv]
        ring
      have jrexpr (r z : ℝ) : jr (r,z)= -gamma*(deriv f r*deriv Al z+sigma*deriv g r*deriv B z) := by
        have ha := (cf.differentiable_one r).hasDerivAt.mul_const (deriv Al z)
        have hb := ((cg.differentiable_one r).hasDerivAt.mul_const (deriv B z)).const_mul sigma
        have hx : HasDerivAt (fun t : ℝ => J t z) (-gamma*(deriv f r*deriv Al z+sigma*deriv g r*deriv B z)) r := by
          convert (ha.add hb).const_mul (-gamma) using 1
          · ext t;rw [jexpr];dsimp only [Pi.add_apply];ring
          · ring
        exact hx.deriv
      have jzexpr (r z : ℝ) : jz (r,z)= -gamma*(f r*deriv (deriv Al) z+sigma*g r*deriv (deriv B) z) := by
        have ha := ((d2a z).differentiableAt.hasDerivAt).const_mul (f r)
        have hb := ((d2b z).differentiableAt.hasDerivAt).const_mul (sigma*g r)
        have hx : HasDerivAt (J r) (-gamma*(f r*deriv (deriv Al) z+sigma*g r*deriv (deriv B) z)) z := by
          have he : J r=(fun t : ℝ => -gamma*(f r*deriv Al t+sigma*g r*deriv B t)) := funext (fun t => jexpr r t)
          rw [he]
          simpa only [Pi.add_apply,Pi.mul_apply] using! (ha.add hb).const_mul (-gamma)
        exact hx.deriv
      letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
      have mjr : MeasureTheory.MemLp jr 2 mu := by
        convert ((PL radial MeasureTheory.volume (deriv f) (deriv Al) mdf mda).add
          ((PL radial MeasureTheory.volume (deriv g) (deriv B) mdg mdb).const_mul sigma)).const_mul (-gamma) using 1
        ext x;rw [jrexpr];dsimp only [Pi.add_apply];ring
      have mjz : MeasureTheory.MemLp jz 2 mu := by
        convert ((PL radial MeasureTheory.volume f (deriv (deriv Al)) mf md2a).add
          ((PL radial MeasureTheory.volume g (deriv (deriv B)) mg md2b).const_mul sigma)).const_mul (-gamma) using 1
        ext x;rw [jzexpr];dsimp only [Pi.add_apply];ring
      have cjz : Continuous jz := by
        have caa : Continuous (deriv (deriv Al)) := by rw [e2a];fun_prop
        have cbb : Continuous (deriv (deriv B)) := by rw [e2b];fun_prop
        have he : jz=(fun x : ℝ×ℝ => -gamma*(f x.1*deriv (deriv Al) x.2+sigma*g x.1*deriv (deriv B) x.2)) := funext (fun x => jzexpr x.1 x.2)
        rw [he]
        exact (((cf.continuous.comp continuous_fst).mul (caa.comp continuous_snd)).add
          (((cg.continuous.comp continuous_fst).const_mul sigma).mul (cbb.comp continuous_snd))).const_mul (-gamma)
      have pvalue : jz ((1/8:ℝ),0)=2*gamma*d^8/((1/8:ℝ)^2+d^2) := by
        have hf : f (1/8)=1/((1/8:ℝ)^2+d^2) := by
          dsimp only [f,ff]
          rw [h.2.1 (1/8) (by constructor <;> norm_num [a])]
        rw [jzexpr,e2a,e2b,hf]
        simp only [zero_pow,mul_zero,sub_zero,neg_zero,Real.exp_zero,mul_one,zero_sub,add_zero]
        dsimp only [c]
        ring_nf
        simp only [Real.exp_zero,mul_one]
      have jzpos (hg : gamma≠0) : 0<(MeasureTheory.eLpNorm jz 2 mu).toReal := by
        apply NZ mu jz mjz
        intro hzero
        have hz := WZERO (fun r z : ℝ => jz (r,z))
          (fun z => (cjz.comp (continuous_id.prodMk continuous_const)).continuousOn)
          (fun r _ => cjz.comp (continuous_const.prodMk continuous_id)) hzero
        have hn : jz ((1/8:ℝ),0)≠0 := by
          rw [pvalue]
          exact div_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num : (2:ℝ)≠0) hg) (pow_ne_zero 8 hd.ne')) (dp (1/8)).ne'
        exact hn (hz (1/8) (by norm_num) 0)
      have dpos (eps : ℝ) (hp : 0<eps) (hg : gamma≠0) : 0<D eps := by
        have hn := jzpos hg
        exact mul_pos (mul_pos hp (add_pos_of_nonneg_of_pos ENNReal.toReal_nonneg hn)) op
      have c0lower : 1≤C0 := by
        have hh := h.2.2.2.2.2.1 0 (by norm_num)
        rw [h.2.1 0 (by constructor <;> norm_num [a])] at hh
        simpa only [abs_one] using hh
      change MeasureTheory.MemLp jr 2 mu ∧ MeasureTheory.MemLp jz 2 mu ∧ _
      refine ⟨mjr,mjz,pvalue,jzpos,(fun eps hp _ hg => dpos eps hp hg),?_⟩
      intro eps hp he hgamma
      apply dpos eps hp
      rw [hgamma]
      exact (div_pos hp (mul_pos (by norm_num : (0:ℝ)<2) (lt_of_lt_of_le (by norm_num : (0:ℝ)<1) c0lower))).ne'
  as_aux_lemma =>
    let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
    let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
    let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
    let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
     iteratedDeriv 2 (fun t : ℝ => f t z) r +
     (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z
    change ∀ rho : ℝ → ℝ, _
    have qreal (s z : ℝ) : q s z = Real.exp (s^2-z^2)*Real.cos (2*s*z) := by
      have hr : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).re = s^2-z^2 := by
        simp only [pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
        ring
      have hi : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).im = 2*s*z := by
        simp only [pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
        ring
      dsimp [q]
      rw [Complex.exp_re, hr, hi]
    have mass2 : (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2) = (1/4:ℝ) := by
      rw [integral_sin_sq_mul_cos_sq]
      have hs : Real.sin (4*Real.pi) = 0 := by
        rw [show 4*Real.pi = (Real.pi+Real.pi)+(Real.pi+Real.pi) by ring]
        norm_num [Real.sin_add, Real.cos_add]
      rw [hs]
      simp only [mul_zero, Real.sin_zero, sub_zero]
      field_simp [Real.pi_ne_zero]
      ring
    let S : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*(2*s*Real.cos (2*s*z)-2*z*Real.sin (2*s*z))
    let T : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*((2+4*s^2-4*z^2)*Real.cos (2*s*z)-8*s*z*Real.sin (2*s*z))
    have de (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.exp (t^2-z^2)) (2*s*Real.exp (s^2-z^2)) s := by
      have hp : HasDerivAt (fun t : ℝ => t^2-z^2) (2*s) s := by
        convert ((hasDerivAt_id s).pow 2).sub_const (z^2) using 1 <;>
          (try ext t) <;> (try simp only [Pi.pow_apply, Pi.neg_apply, id_eq]) <;> ring
      convert hp.exp using 1 <;> ring
    have ha (s z : ℝ) : HasDerivAt (fun t : ℝ => 2*t*z) (2*z) s := by
      convert ((hasDerivAt_id s).const_mul 2).mul_const z using 1 <;>
        (try ext t) <;> (try simp only [id_eq]) <;> ring
    have dc (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.cos (2*t*z)) (-Real.sin (2*s*z)*(2*z)) s :=
      (ha s z).cos
    have ds (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.sin (2*t*z)) (Real.cos (2*s*z)*(2*z)) s :=
      (ha s z).sin
    have dq (s z : ℝ) : HasDerivAt (fun t : ℝ => q t z) (S s z) s := by
      simp_rw [qreal]
      convert (de s z).mul (dc s z) using 1 <;> dsimp [S] <;> ring
    have dS (s z : ℝ) : HasDerivAt (fun t : ℝ => S t z) (T s z) s := by
      have hb := (((hasDerivAt_id s).const_mul 2).mul (dc s z)).sub ((ds s z).const_mul (2*z))
      convert (de s z).mul hb using 1 <;> (try ext t) <;> dsimp [S, T] <;> ring
    have under (f g : ℝ → ℝ → ℝ)
        (hf : ContDiff ℝ 1 (Function.uncurry f))
        (hfg : ∀ x θ : ℝ, HasDerivAt (fun t => f t θ) (g x θ) x)
        (x : ℝ) : HasDerivAt (fun t => ∫ θ in (0:ℝ)..Real.pi, f t θ)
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
        simpa using! hd.hasDerivAt
    have hm (r c : ℝ) : HasDerivAt (fun t : ℝ => t*c) c r := by
      convert (hasDerivAt_id r).mul_const c using 1 <;> (try ext t) <;>
        (try simp only [id_eq]) <;> ring
    have sQ : ContDiff ℝ 1 (fun p : ℝ × ℝ => Real.exp (p.1^2-p.2^2)*Real.cos (2*p.1*p.2)) := by
      as_aux_lemma => fun_prop
    have sS : ContDiff ℝ 1 (fun p : ℝ × ℝ => Real.exp (p.1^2-p.2^2)*(2*p.1*Real.cos (2*p.1*p.2)-2*p.2*Real.sin (2*p.1*p.2))) := by
      as_aux_lemma => fun_prop
    have sZ : ContDiff ℝ 1 (fun p : ℝ × ℝ => Real.exp (p.1^2-p.2^2)*(-2*p.2*Real.cos (2*p.1*p.2)-2*p.1*Real.sin (2*p.1*p.2))) := by
      as_aux_lemma => fun_prop
    have angleR (z : ℝ) : ContDiff ℝ 1 (fun p : ℝ × ℝ => (p.1*Real.cos p.2,z)) := by
      as_aux_lemma => fun_prop
    have angleZ (r : ℝ) : ContDiff ℝ 1 (fun p : ℝ × ℝ => (r*Real.cos p.2,p.1)) := by
      as_aux_lemma => fun_prop
    have radialCalc (f g : ℝ → ℝ → ℝ) (w : ℝ → ℝ)
        (hf : ContDiff ℝ 1 (Function.uncurry f)) (hw : ContDiff ℝ 1 w)
        (hfg : ∀ s z : ℝ, HasDerivAt (fun t : ℝ => f t z) (g s z) s)
        (r z : ℝ) : HasDerivAt
        (fun t : ℝ => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, w θ*f (t*Real.cos θ) z))
        ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, w θ*Real.cos θ*g (r*Real.cos θ) z)) r := by
      as_aux_lemma =>
        have hc : ContDiff ℝ 1 (Function.uncurry (fun r θ : ℝ => w θ*f (r*Real.cos θ) z)) := by
          simpa only [Function.uncurry, Function.comp_def] using!
            (hw.comp contDiff_snd).mul (hf.comp (angleR z))
        have hd := under (fun r θ : ℝ => w θ*f (r*Real.cos θ) z)
          (fun r θ : ℝ => w θ*Real.cos θ*g (r*Real.cos θ) z) hc
          (fun r θ => by
            have hh : HasDerivAt (fun t : ℝ => w θ*f (t*Real.cos θ) z)
                (w θ*(g (r*Real.cos θ) z*Real.cos θ)) r := by
              have hc : HasDerivAt (fun t : ℝ => f (t*Real.cos θ) z)
                  (g (r*Real.cos θ) z*Real.cos θ) r := by
                simpa only [Function.comp_def] using!
                  HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ)
                    (h₂ := fun t : ℝ => f t z) (h := fun t : ℝ => t*Real.cos θ)
                    r (hfg (r*Real.cos θ) z) (hm r (Real.cos θ))
              exact hc.const_mul (w θ)
            exact hh.congr_deriv (by ring)) r
        exact hd.const_mul (2/Real.pi)
    have axialCalc (f g : ℝ → ℝ → ℝ) (w : ℝ → ℝ)
        (hf : ContDiff ℝ 1 (Function.uncurry f)) (hw : ContDiff ℝ 1 w)
        (hfg : ∀ s z : ℝ, HasDerivAt (f s) (g s z) z)
        (r z : ℝ) : HasDerivAt
        (fun t : ℝ => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, w θ*f (r*Real.cos θ) t))
        ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, w θ*g (r*Real.cos θ) z)) z := by
      as_aux_lemma =>
        have hc : ContDiff ℝ 1 (Function.uncurry (fun z θ : ℝ => w θ*f (r*Real.cos θ) z)) := by
          simpa only [Function.uncurry, Function.comp_def] using!
            (hw.comp contDiff_snd).mul (hf.comp (angleZ r))
        have hh := under (fun z θ : ℝ => w θ*f (r*Real.cos θ) z)
          (fun z θ : ℝ => w θ*g (r*Real.cos θ) z) hc
          (fun z θ => (hfg (r*Real.cos θ) z).const_mul (w θ)) z
        exact hh.const_mul (2/Real.pi)
    have smoothQ : ContDiff ℝ 1 (Function.uncurry q) := by
      have hq : Function.uncurry q = (fun p : ℝ × ℝ => Real.exp (p.1^2-p.2^2)*Real.cos (2*p.1*p.2)) := by
        funext p
        exact qreal p.1 p.2
      rw [hq]
      exact sQ
    have smoothS : ContDiff ℝ 1 (Function.uncurry S) := by
      simpa only [Function.uncurry, S] using! sS
    have smoothW0 : ContDiff ℝ 1 (fun θ : ℝ => (Real.sin θ)^2) := by
      as_aux_lemma => fun_prop
    have smoothW1 : ContDiff ℝ 1 (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ) := by
      as_aux_lemma => fun_prop
    let I : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z)
    have dy (r z : ℝ) : HasDerivAt (fun t : ℝ => Y t z) (I r z) r := by
      simpa only [Y, I] using! radialCalc q S (fun θ : ℝ => (Real.sin θ)^2) smoothQ smoothW0 dq r z
    have yr (z : ℝ) : deriv (fun t : ℝ => Y t z) = fun r => I r z :=
      funext (fun r => (dy r z).deriv)
    have dI (r z : ℝ) : HasDerivAt (fun t : ℝ => I t z)
        ((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z)) r := by
      simpa only [I, pow_two, mul_assoc] using! radialCalc S T (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ) smoothS smoothW1 dS r z
    let Z : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*(-2*z*Real.cos (2*s*z)-2*s*Real.sin (2*s*z))
    have smoothZ : ContDiff ℝ 1 (Function.uncurry Z) := by
      simpa only [Function.uncurry, Z] using! sZ
    have dez (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.exp (s^2-t^2)) (-2*z*Real.exp (s^2-z^2)) z := by
      have hp : HasDerivAt (fun t : ℝ => s^2-t^2) (-2*z) z := by
        convert ((hasDerivAt_id z).pow 2).const_sub (s^2) using 1 <;>
          (try ext t) <;> (try simp only [Pi.pow_apply, id_eq]) <;> ring
      convert hp.exp using 1 <;> ring
    have haz (s z : ℝ) : HasDerivAt (fun t : ℝ => 2*s*t) (2*s) z := by
      convert (hasDerivAt_id z).const_mul (2*s) using 1 <;>
        (try ext t) <;> (try simp only [id_eq]) <;> ring
    have dcz (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.cos (2*s*t)) (-Real.sin (2*s*z)*(2*s)) z :=
      (haz s z).cos
    have dsz (s z : ℝ) : HasDerivAt (fun t : ℝ => Real.sin (2*s*t)) (Real.cos (2*s*z)*(2*s)) z :=
      (haz s z).sin
    have dqz (s z : ℝ) : HasDerivAt (q s) (Z s z) z := by
      have heq : q s = fun t : ℝ => Real.exp (s^2-t^2)*Real.cos (2*s*t) := funext (qreal s)
      rw [heq]
      convert (dez s z).mul (dcz s z) using 1 <;> dsimp [Z] <;> ring
    have dZ (s z : ℝ) : HasDerivAt (Z s) (-T s z) z := by
      have hb := (((hasDerivAt_id z).const_mul (-2)).mul (dcz s z)).sub ((dsz s z).const_mul (2*s))
      convert (dez s z).mul hb using 1 <;> (try ext t) <;> dsimp [Z, T] <;> ring
    let J : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Z (r*Real.cos θ) z)
    let R2 : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z)
    let Z2 : ℝ → ℝ → ℝ := fun r z => -(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*T (r*Real.cos θ) z)
    have dzY (r z : ℝ) : HasDerivAt (Y r) (J r z) z := by
      simpa only [Y, J] using! axialCalc q Z (fun θ : ℝ => (Real.sin θ)^2) smoothQ smoothW0 dqz r z
    have yz (r : ℝ) : deriv (Y r) = J r := funext (fun z => (dzY r z).deriv)
    have dJ (r z : ℝ) : HasDerivAt (J r) (Z2 r z) z := by
      simpa only [J, Z2, mul_neg, intervalIntegral.integral_neg, neg_mul] using!
        axialCalc Z (fun s z : ℝ => -T s z) (fun θ : ℝ => (Real.sin θ)^2) smoothZ smoothW0 dZ r z
    have yrr (r z : ℝ) : iteratedDeriv 2 (fun t : ℝ => Y t z) r = R2 r z := by
      rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one, yr]
      exact (dI r z).deriv
    have yzz (r z : ℝ) : iteratedDeriv 2 (Y r) z = Z2 r z := by
      rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one, yz]
      exact (dJ r z).deriv
    have cS (r z : ℝ) : Continuous (fun θ : ℝ => S (r*Real.cos θ) z) := by dsimp [S]; fun_prop
    have cT (r z : ℝ) : Continuous (fun θ : ℝ => T (r*Real.cos θ) z) := by dsimp [T]; fun_prop
    have angularCalc (f g : ℝ → ℝ) (df : ∀ s : ℝ, HasDerivAt f (g s) s)
        (cf : Continuous f) (cg : Continuous g) (r : ℝ) :
        r*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^4*g (r*Real.cos θ)) =
        3*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ)) := by
      as_aux_lemma =>
        let G : ℝ → ℝ := fun θ => (Real.sin θ)^3*f (r*Real.cos θ)
        let Gp : ℝ → ℝ := fun θ => 3*((Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ))-r*((Real.sin θ)^4*g (r*Real.cos θ))
        have hd (θ : ℝ) : HasDerivAt G (Gp θ) θ := by
          have ht : HasDerivAt (fun t : ℝ => r*Real.cos t) (r*(-Real.sin θ)) θ :=
            (Real.hasDerivAt_cos θ).const_mul r
          have hc : HasDerivAt (fun t : ℝ => f (r*Real.cos t))
              (g (r*Real.cos θ)*(r*(-Real.sin θ))) θ := by
            simpa only [Function.comp_def] using!
              HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := f) (h := fun t : ℝ => r*Real.cos t)
                θ (df (r*Real.cos θ)) ht
          have hh := ((Real.hasDerivAt_sin θ).pow 3).mul hc
          apply hh.congr_deriv
          dsimp only [Gp, Pi.pow_apply]
          ring
        have ci1 : IntervalIntegrable (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ)) MeasureTheory.volume 0 Real.pi := by
          apply Continuous.intervalIntegrable
          exact ((Real.continuous_sin.pow 2).mul Real.continuous_cos).mul (cf.comp (continuous_const.mul Real.continuous_cos))
        have ci4 : IntervalIntegrable (fun θ : ℝ => (Real.sin θ)^4*g (r*Real.cos θ)) MeasureTheory.volume 0 Real.pi := by
          exact ((Real.continuous_sin.pow 4).mul (cg.comp (continuous_const.mul Real.continuous_cos))).intervalIntegrable _ _
        have hgp : IntervalIntegrable Gp MeasureTheory.volume 0 Real.pi := (ci1.const_mul 3).sub (ci4.const_mul r)
        have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun θ _ => hd θ) hgp
        have he : G Real.pi-G 0 = 0 := by simp [G]
        rw [he] at hh
        change (∫ θ in (0:ℝ)..Real.pi, 3*((Real.sin θ)^2*Real.cos θ*f (r*Real.cos θ))-r*((Real.sin θ)^4*g (r*Real.cos θ))) = 0 at hh
        rw [intervalIntegral.integral_sub (ci1.const_mul _) (ci4.const_mul _),
          intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at hh
        linarith
    have angular (r z : ℝ) :
        r*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^4*T (r*Real.cos θ) z) =
        3*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z) := by
      exact angularCalc (fun s : ℝ => S s z) (fun s : ℝ => T s z) (fun s => dS s z)
        (by dsimp [S]; fun_prop) (by dsimp [T]; fun_prop) r
    have harmonic (r z : ℝ) (hr : 0 < r) : L5 Y r z = 0 := by
      have ci2 : IntervalIntegrable (fun θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z) MeasureTheory.volume 0 Real.pi :=
        (((Real.continuous_sin.pow 2).mul (Real.continuous_cos.pow 2)).mul (cT r z)).intervalIntegrable _ _
      have ci0 : IntervalIntegrable (fun θ : ℝ => (Real.sin θ)^2*T (r*Real.cos θ) z) MeasureTheory.volume 0 Real.pi :=
        ((Real.continuous_sin.pow 2).mul (cT r z)).intervalIntegrable _ _
      have hp (θ : ℝ) :
          (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z-(Real.sin θ)^2*T (r*Real.cos θ) z = -((Real.sin θ)^4*T (r*Real.cos θ) z) := by
        have hc : (Real.cos θ)^2 = 1-(Real.sin θ)^2 := by nlinarith [Real.sin_sq_add_cos_sq θ]
        rw [hc]
        ring
      have he :
          (∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z)-
          (∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*T (r*Real.cos θ) z) =
          -(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^4*T (r*Real.cos θ) z) := by
        rw [← intervalIntegral.integral_sub ci2 ci0]
        simp_rw [hp]
        exact intervalIntegral.integral_neg
      have he2 : R2 r z+Z2 r z = -(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^4*T (r*Real.cos θ) z) := by
        dsimp [R2, Z2]
        calc
          _ = (2/Real.pi)*((∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^2*T (r*Real.cos θ) z)-(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*T (r*Real.cos θ) z)) := by ring
          _ = _ := by rw [he]; ring
      have hi4 : (∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^4*T (r*Real.cos θ) z) =
          (3/r)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z) := by
        have hh := angular r z
        calc
          _ = (3*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) z))/r :=
            (eq_div_iff (ne_of_gt hr)).2 (by nlinarith only [hh])
          _ = _ := by ring
      dsimp [L5]
      rw [yrr, yzz, (dy r z).deriv]
      calc
        _ = (R2 r z+Z2 r z)+(3/r)*I r z := by ring
        _ = _ := by rw [he2, hi4]; dsimp [I]; ring
    have lower (r : ℝ) (hr : 0 ≤ r) : r/2 ≤ deriv (fun t : ℝ => Y t 0) r := by
      have rep : I r 0 = (2*r)*((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
          (Real.sin θ)^2*(Real.cos θ)^2*Real.exp ((r*Real.cos θ)^2))) := by
        have hf (θ : ℝ) : (Real.sin θ)^2*Real.cos θ*S (r*Real.cos θ) 0 =
            (2*r)*((Real.sin θ)^2*(Real.cos θ)^2*Real.exp ((r*Real.cos θ)^2)) := by
          simp only [S, zero_pow, sub_zero, mul_zero, Real.cos_zero, Real.sin_zero, mul_one]
          ring
        dsimp [I]
        simp_rw [hf]
        rw [intervalIntegral.integral_const_mul]
        ring
      have cb : Continuous (fun θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^2) := by fun_prop
      have ce : Continuous (fun θ : ℝ => (Real.sin θ)^2*(Real.cos θ)^2*Real.exp ((r*Real.cos θ)^2)) := by fun_prop
      have hh := intervalIntegral.integral_mono_on (μ := MeasureTheory.volume) (le_of_lt Real.pi_pos) (cb.intervalIntegrable _ _) (ce.intervalIntegrable _ _)
        (fun θ _ => by
          have he : (1:ℝ) ≤ Real.exp ((r*Real.cos θ)^2) := by
            simpa only [Real.exp_zero] using (Real.exp_le_exp.mpr (sq_nonneg (r*Real.cos θ)))
          simpa only [mul_one] using mul_le_mul_of_nonneg_left he (mul_nonneg (sq_nonneg (Real.sin θ)) (sq_nonneg (Real.cos θ))))
      have havg := mul_le_mul_of_nonneg_left hh (le_of_lt (div_pos (by norm_num : (0:ℝ)<2) Real.pi_pos))
      rw [mass2] at havg
      rw [(dy r 0).deriv, rep]
      calc
        r/2 = (2*r)*(1/4:ℝ) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left havg (by positivity)
    have doubleProduct (f g h : ℝ → ℝ)
        (df : ∀ t : ℝ, HasDerivAt f (g t) t)
        (dg : ∀ t : ℝ, HasDerivAt g (h t) t)
        (ρ : ℝ → ℝ) (hρ : ContDiff ℝ 2 ρ) (r : ℝ) :
        iteratedDeriv 2 (fun t : ℝ => ρ t*f t) r =
        deriv (deriv ρ) r*f r+2*deriv ρ r*g r+ρ r*h r := by
      as_aux_lemma =>
        have hd : Differentiable ℝ ρ := hρ.differentiable (by norm_num)
        have hdd : Differentiable ℝ (deriv ρ) := hρ.differentiable_deriv_two
        have hp1 (t : ℝ) : HasDerivAt (fun x : ℝ => ρ x*f x)
            (deriv ρ t*f t+ρ t*g t) t := (hd t).hasDerivAt.mul (df t)
        have hp2 : HasDerivAt (fun t : ℝ => deriv ρ t*f t+ρ t*g t)
            (deriv (deriv ρ) r*f r+2*deriv ρ r*g r+ρ r*h r) r := by
          convert ((hdd r).hasDerivAt.mul (df r)).add ((hd r).hasDerivAt.mul (dg r)) using 1 <;>
            (try ext t) <;> (try dsimp only [Pi.mul_apply, Pi.add_apply]) <;> ring
        rw [show (2:ℕ)=1+1 from rfl, iteratedDeriv_succ, iteratedDeriv_one,
          show deriv (fun t : ℝ => ρ t*f t) = fun t => deriv ρ t*f t+ρ t*g t from funext (fun t => (hp1 t).deriv)]
        exact hp2.deriv
    have product (ρ : ℝ → ℝ) (hρ : ContDiff ℝ 2 ρ) (r z : ℝ) (hr : 0 < r) :
        L5 (fun t w : ℝ => ρ t*Y t w) r z =
        (deriv (deriv ρ) r+(3/r)*deriv ρ r)*Y r z+
        2*deriv ρ r*deriv (fun t : ℝ => Y t z) r := by
      have hd : Differentiable ℝ ρ := hρ.differentiable (by norm_num)
      have hdd : Differentiable ℝ (deriv ρ) := hρ.differentiable_deriv_two
      have hp1 (t : ℝ) : HasDerivAt (fun x : ℝ => ρ x*Y x z)
          (deriv ρ t*Y t z+ρ t*I t z) t := (hd t).hasDerivAt.mul (dy t z)
      have prr : iteratedDeriv 2 (fun t : ℝ => ρ t*Y t z) r =
          deriv (deriv ρ) r*Y r z+2*deriv ρ r*I r z+ρ r*R2 r z :=
        doubleProduct (fun t : ℝ => Y t z) (fun t : ℝ => I t z) (fun t : ℝ => R2 t z)
          (fun t => dy t z) (fun t => dI t z) ρ hρ r
      have pzz : iteratedDeriv 2 (fun t : ℝ => ρ r*Y r t) z = ρ r*Z2 r z := by
        rw [iteratedDeriv_const_mul_field, yzz]
      have hh : R2 r z+(3/r)*I r z+Z2 r z = 0 := by
        simpa only [L5, yrr, yzz, (dy r z).deriv] using harmonic r z hr
      dsimp only [L5]
      rw [prr, pzz, (hp1 r).deriv, (dy r z).deriv]
      calc
        _ = ρ r*(R2 r z+(3/r)*I r z+Z2 r z)+
          (deriv (deriv ρ) r+(3/r)*deriv ρ r)*Y r z+2*deriv ρ r*I r z := by ring
        _ = _ := by rw [hh]; ring
    have critical (ρ : ℝ → ℝ) (hρ : ContDiff ℝ 2 ρ) (h0 : ρ 0 = 1)
        (hout : ∀ r : ℝ, 2 ≤ r → ρ r = 0) :
        ∃ r : ℝ, 0 < r ∧ r < 3 ∧ deriv ρ r < 0 ∧
        r*deriv (deriv ρ) r+3*deriv ρ r = 0 := by
      have hd : Differentiable ℝ ρ := hρ.differentiable (by norm_num)
      have hdd : Differentiable ℝ (deriv ρ) := hρ.differentiable_deriv_two
      have h3 : ρ 3 = 0 := hout 3 (by norm_num)
      have hloc : ρ =ᶠ[nhds 3] (fun _ : ℝ => 0) := by
        apply Metric.eventually_nhds_iff.mpr
        refine ⟨(1/2:ℝ), by norm_num, ?_⟩
        intro r hr
        have hh : |r-3| < (1/2:ℝ) := by simpa [Real.dist_eq] using hr
        exact hout r (by have ha := (abs_lt.mp hh).1; linarith)
      have d3 : deriv ρ 3 = 0 := by
        rw [hloc.deriv_eq]
        exact deriv_const 3 0
      let F : ℝ → ℝ := fun r => r^3*deriv ρ r
      have cF : Continuous F := (continuous_id.pow 3).mul (hρ.continuous_deriv (by norm_num))
      obtain ⟨s, hs, hds⟩ := exists_deriv_eq_slope ρ (show (0:ℝ)<3 by norm_num)
        hd.continuous.continuousOn hd.differentiableOn
      rw [h3, h0] at hds
      norm_num at hds
      have fsneg : F s < 0 := by
        dsimp [F]
        rw [hds]
        exact mul_neg_of_pos_of_neg (pow_pos hs.1 3) (by norm_num)
      obtain ⟨r, hr, hmin⟩ := isCompact_Icc.exists_isMinOn
        (show (Set.Icc (0:ℝ) 3).Nonempty from ⟨0, by constructor <;> norm_num⟩) cF.continuousOn
      have frneg : F r < 0 := lt_of_le_of_lt (hmin (Set.Ioo_subset_Icc_self hs)) fsneg
      have hr0 : r ≠ 0 := by
        intro hh
        rw [hh] at frneg
        simpa [F] using frneg
      have hr3 : r ≠ 3 := by
        intro hh
        rw [hh] at frneg
        simpa [F, d3] using frneg
      have hrpos : 0 < r := lt_of_le_of_ne hr.1 (Ne.symm hr0)
      have hrlt : r < 3 := lt_of_le_of_ne hr.2 hr3
      have hlocal : IsLocalMin F r := hmin.isLocalMin (Icc_mem_nhds hrpos hrlt)
      have dF : HasDerivAt F (3*r^2*deriv ρ r+r^3*deriv (deriv ρ) r) r := by
        convert (((hasDerivAt_id r).mul (hasDerivAt_id r)).mul (hasDerivAt_id r)).mul (hdd r).hasDerivAt using 1 <;> (try ext t) <;> dsimp [F] <;> ring
      have hz := hlocal.hasDerivAt_eq_zero dF
      have hp : r^2*(r*deriv (deriv ρ) r+3*deriv ρ r) = 0 := by
        calc
          _ = 3*r^2*deriv ρ r+r^3*deriv (deriv ρ) r := by ring
          _ = 0 := hz
      have hcrit : r*deriv (deriv ρ) r+3*deriv ρ r = 0 :=
        (mul_eq_zero.mp hp).resolve_left (pow_ne_zero 2 hr0)
      have drneg : deriv ρ r < 0 := by
        by_contra hn
        have hp0 := mul_nonneg (pow_nonneg hrpos.le 3) (le_of_not_gt hn)
        exact (not_le_of_gt frneg) hp0
      exact ⟨r, hrpos, hrlt, drneg, hcrit⟩
    have point : (∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
   (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
   (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
   let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
   let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
   ∃ r : ℝ, 1 ≤ r ∧ r ≤ 2 ∧ deriv ρ r < 0 ∧
   r*deriv (deriv ρ) r+3*deriv ρ r = 0 ∧
   Ω r 0 = -2*deriv ρ r*deriv (fun t : ℝ => Y t 0) r ∧
   -r*deriv ρ r ≤ Ω r 0 ∧ 0 < Ω r 0) := by
      intro ρ hρ heven hinner houter
      let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
      let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
      change ∃ r : ℝ, 1 ≤ r ∧ r ≤ 2 ∧ deriv ρ r < 0 ∧
        r*deriv (deriv ρ) r+3*deriv ρ r = 0 ∧
        Ω r 0 = -2*deriv ρ r*deriv (fun t : ℝ => Y t 0) r ∧
        -r*deriv ρ r ≤ Ω r 0 ∧ 0 < Ω r 0
      have hρ2 : ContDiff ℝ 2 ρ := hρ.of_le (by simp [N])
      have hout (t : ℝ) (ht : 2 ≤ t) : ρ t = 0 := houter t (le_trans ht (le_abs_self t))
      obtain ⟨r, hr, hr3, hneg, hc⟩ := critical ρ hρ2 (hinner 0 (by norm_num)) hout
      have flat (a c : ℝ) (heq : ρ =ᶠ[nhds a] (fun _ : ℝ => c)) : deriv ρ a = 0 := by
        rw [heq.deriv_eq]
        exact deriv_const a c
      have hr1 : 1 ≤ r := by
        by_contra hn
        have ht : r < 1 := lt_of_not_ge hn
        have heq : ρ =ᶠ[nhds r] (fun _ : ℝ => 1) := by
          apply Metric.eventually_nhds_iff.mpr
          refine ⟨(1-r)/2, by linarith, ?_⟩
          intro t hdist
          have ha : |t-r| < (1-r)/2 := by simpa [Real.dist_eq] using hdist
          have hb : |t| ≤ |t-r|+r := by
            have hh := abs_add_le (t-r) r
            simpa only [sub_add_cancel, abs_of_pos hr] using hh
          exact hinner t (by linarith)
        have hz := flat r 1 heq
        linarith
      have hr2 : r ≤ 2 := by
        by_contra hn
        have ht : 2 < r := lt_of_not_ge hn
        have heq : ρ =ᶠ[nhds r] (fun _ : ℝ => 0) := by
          apply Metric.eventually_nhds_iff.mpr
          refine ⟨(r-2)/2, by linarith, ?_⟩
          intro t hdist
          have ha : |t-r| < (r-2)/2 := by simpa [Real.dist_eq] using hdist
          exact hout t (by have hh := (abs_lt.mp ha).1; linarith)
        have hz := flat r 0 heq
        linarith
      have hcoeff : deriv (deriv ρ) r+(3/r)*deriv ρ r = 0 := by
        calc
          _ = (r*deriv (deriv ρ) r+3*deriv ρ r)/r := by field_simp [ne_of_gt hr] <;> ring
          _ = 0 := by rw [hc, zero_div]
      have heq : Ω r 0 = -2*deriv ρ r*deriv (fun t : ℝ => Y t 0) r := by
        dsimp only [Ω, y]
        rw [product ρ hρ2 r 0 hr, hcoeff]
        ring
      have hbound : -r*deriv ρ r ≤ Ω r 0 := by
        rw [heq]
        have hh := mul_le_mul_of_nonneg_left (lower r hr.le) (show 0 ≤ -2*deriv ρ r by linarith)
        nlinarith only [hh]
      have hpos : 0 < -r*deriv ρ r := by
        simpa only [mul_neg, neg_mul] using mul_pos hr (neg_pos.mpr hneg)
      exact ⟨r, hr1, hr2, hneg, hc, heq, hbound, lt_of_lt_of_le hpos hbound⟩
    let X : ℝ → ℝ → ℝ := fun s z => Real.exp (s^2-z^2)*
      (-8*s*z*Real.cos (2*s*z)+(4*z^2-4*s^2-2)*Real.sin (2*s*z))
    have dSz (s z : ℝ) : HasDerivAt (S s) (X s z) z := by
      have hb := ((dcz s z).const_mul (2*s)).sub
        (((hasDerivAt_id z).const_mul 2).mul (dsz s z))
      convert (dez s z).mul hb using 1 <;> (try ext t) <;> dsimp [S,X] <;> ring
    let K : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
      (Real.sin θ)^2*Real.cos θ*X (r*Real.cos θ) z)
    have dIz (r z : ℝ) : HasDerivAt (I r) (K r z) z := by
      simpa only [I,K] using!
        axialCalc S X (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ) smoothS smoothW1 dSz r z
    have avgCont (f : ℝ → ℝ → ℝ) (w : ℝ → ℝ)
        (cf : ContDiff ℝ 0 (Function.uncurry f)) (cw : ContDiff ℝ 0 w) :
        Continuous (fun p : ℝ×ℝ => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
          w θ*f (p.1*Real.cos θ) p.2)) := by
      as_aux_lemma =>
        have ca : ContDiff ℝ 0 (fun p : (ℝ×ℝ)×ℝ => (p.1.1*Real.cos p.2,p.1.2)) := by fun_prop
        have ci : ContDiff ℝ 0 (fun p : (ℝ×ℝ)×ℝ => w p.2*f (p.1.1*Real.cos p.2) p.1.2) := by
          simpa only [Function.uncurry,Function.comp_def] using! (cw.comp contDiff_snd).mul (cf.comp ca)
        exact (ci.parametric_intervalIntegral (μ:=MeasureTheory.volume) (a:=0) (b:=Real.pi)).continuous.const_mul (2/Real.pi)
    have cY : Continuous (Function.uncurry Y) := by
      simpa only [Y,Function.uncurry] using! avgCont q (fun θ : ℝ => (Real.sin θ)^2)
        (smoothQ.of_le (by norm_num)) (smoothW0.of_le (by norm_num))
    have cI : Continuous (Function.uncurry I) := by
      simpa only [I,Function.uncurry] using! avgCont S (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ)
        (smoothS.of_le (by norm_num)) (smoothW1.of_le (by norm_num))
    have cJ : Continuous (Function.uncurry J) := by
      simpa only [J,Function.uncurry] using! avgCont Z (fun θ : ℝ => (Real.sin θ)^2)
        (smoothZ.of_le (by norm_num)) (smoothW0.of_le (by norm_num))
    have sX : ContDiff ℝ 0 (Function.uncurry X) := by dsimp [X,Function.uncurry];fun_prop
    have cK : Continuous (Function.uncurry K) := by
      simpa only [K,Function.uncurry] using! avgCont X (fun θ : ℝ => (Real.sin θ)^2*Real.cos θ)
        sX (smoothW1.of_le (by norm_num))
    have kernelBound : (∀ s z : ℝ, |s| ≤2 →
   |q s z| ≤32*(1+z^2)*Real.exp (4-z^2) ∧
   |S s z| ≤32*(1+z^2)*Real.exp (4-z^2) ∧
   |Z s z| ≤32*(1+z^2)*Real.exp (4-z^2) ∧
   |X s z| ≤32*(1+z^2)*Real.exp (4-z^2)
  ) := KB
    have avgBound (f w : ℝ → ℝ) (C : ℝ) (hc : 0≤C)
        (hw : ∀ θ : ℝ, |w θ| ≤1) (hf : ∀ θ : ℝ, |f θ| ≤C) :
        |(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,w θ*f θ)| ≤2*C := by
      as_aux_lemma =>
        have hi := intervalIntegral.norm_integral_le_of_norm_le (μ:=MeasureTheory.volume)
          (f:=fun θ => w θ*f θ) (g:=fun _ : ℝ => C) Real.pi_pos.le
          (Filter.Eventually.of_forall (fun θ _ => by
            rw [Real.norm_eq_abs,abs_mul]
            exact (mul_le_mul (hw θ) (hf θ) (abs_nonneg _) (by norm_num : (0:ℝ)≤1)).trans_eq (one_mul C)))
          (continuous_const.intervalIntegrable 0 Real.pi)
        rw [intervalIntegral.integral_const] at hi
        simp only [sub_zero,smul_eq_mul] at hi
        have hh := mul_le_mul_of_nonneg_left hi (le_of_lt (div_pos (by norm_num : (0:ℝ)<2) Real.pi_pos))
        have he : (2/Real.pi)*(Real.pi*C)=2*C := by field_simp
        rw [he] at hh
        simpa only [Real.norm_eq_abs,abs_mul,abs_of_pos (div_pos (by norm_num : (0:ℝ)<2) Real.pi_pos)] using hh
    let E : ℝ → ℝ := fun z => 64*Real.exp 4*((1+z^2)*Real.exp (-(z^2)))
    have ep (z : ℝ) : 0≤E z := by dsimp [E];positivity
    have mE : MeasureTheory.MemLp E 2 MeasureTheory.volume := by
      have he : E=(fun z : ℝ => (64*Real.exp 4)*
          ((z^0*Real.exp (-(z^2)))+(z^2*Real.exp (-(z^2))))) := by funext z;dsimp [E];ring
      rw [he]
      simpa only [neg_one_mul,Pi.add_apply] using
        ((PG 1 (by norm_num) 0).add (PG 1 (by norm_num) 2)).const_mul (64*Real.exp 4)
    have bounds (r z : ℝ) (hr : |r| ≤2) : |Y r z| ≤E z ∧ |I r z| ≤E z ∧ |J r z| ≤E z ∧ |K r z| ≤E z := by
      have hs (θ : ℝ) : |r*Real.cos θ| ≤2 := by
        rw [abs_mul]
        exact (mul_le_mul_of_nonneg_left (Real.abs_cos_le_one θ) (abs_nonneg r)).trans (by simpa only [mul_one] using hr)
      have w0 (θ : ℝ) : |(Real.sin θ)^2| ≤1 := by
        rw [abs_of_nonneg (sq_nonneg _)]
        nlinarith only [Real.sin_sq_add_cos_sq θ,sq_nonneg (Real.cos θ)]
      have w1 (θ : ℝ) : |(Real.sin θ)^2*Real.cos θ| ≤1 := by
        rw [abs_mul]
        exact (mul_le_mul (w0 θ) (Real.abs_cos_le_one θ) (abs_nonneg _) (by norm_num : (0:ℝ)≤1)).trans_eq (one_mul 1)
      have he : 2*(32*(1+z^2)*Real.exp (4-z^2))=E z := by
        dsimp [E]
        rw [Real.exp_sub]
        rw [Real.exp_neg]
        ring
      constructor
      · exact (avgBound _ _ _ (by positivity) w0 (fun θ => (kernelBound _ z (hs θ)).1)).trans_eq he
      constructor
      · exact (avgBound _ _ _ (by positivity) w1 (fun θ => (kernelBound _ z (hs θ)).2.1)).trans_eq he
      constructor
      · exact (avgBound _ _ _ (by positivity) w0 (fun θ => (kernelBound _ z (hs θ)).2.2.1)).trans_eq he
      · exact (avgBound _ _ _ (by positivity) w1 (fun θ => (kernelBound _ z (hs θ)).2.2.2)).trans_eq he
    intro rho hrho heven hinner houter
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
    let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
    let Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2
    let O : ℝ := (MeasureTheory.eLpNorm Oz 2 mu).toReal
    let AR : ℝ → ℝ := fun r => -(deriv (deriv rho) r+(3/r)*deriv rho r)
    let BR : ℝ → ℝ := fun r => -2*deriv rho r
    let G : ℝ → ℝ → ℝ := fun r z => AR r*J r z+BR r*K r z
    have cd : ContDiff ℝ N (deriv rho) := by apply ContDiff.deriv';simpa [N] using hrho
    have cdd : ContDiff ℝ N (deriv (deriv rho)) := by apply ContDiff.deriv';simpa [N] using cd
    have rho2 : ContDiff ℝ 2 rho := hrho.of_le (by simp [N])
    have omexpr (r z : ℝ) (hr : 0<r) : Omega r z=AR r*Y r z+BR r*I r z := by
      dsimp only [Omega,y]
      rw [if_neg hr.ne',product rho rho2 r z hr,(dy r z).deriv]
      dsimp only [AR,BR]
      ring
    have od (r z : ℝ) (hr : 0<r) : HasDerivAt (Omega r) (G r z) z := by
      have he : Omega r=(fun t : ℝ => AR r*Y r t+BR r*I r t) := funext (fun t => omexpr r t hr)
      rw [he]
      simpa only [G,Pi.add_apply] using! ((dzY r z).const_mul (AR r)).add ((dIz r z).const_mul (BR r))
    have ca : ContinuousOn AR (Set.Ioi 0) := by
      dsimp only [AR]
      exact (cdd.continuous.continuousOn.add
        ((continuousOn_const.div continuousOn_id (fun r hr => ne_of_gt hr)).mul cd.continuous.continuousOn)).neg
    have cb : Continuous BR := by dsimp only [BR];exact cd.continuous.const_mul (-2)
    have ma : Measurable AR := by
      dsimp only [AR]
      exact (cdd.continuous.measurable.add ((measurable_const.div measurable_id).mul cd.continuous.measurable)).neg
    have mgmeas : Measurable (Function.uncurry G) :=
      ((ma.comp measurable_fst).mul cJ.measurable).add ((cb.measurable.comp measurable_fst).mul cK.measurable)
    have cr (z : ℝ) : ContinuousOn (fun r : ℝ => G r z) (Set.Ioi 0) := by
      exact (ca.mul (cJ.comp (continuous_id.prodMk continuous_const)).continuousOn).add
        (cb.continuousOn.mul (cK.comp (continuous_id.prodMk continuous_const)).continuousOn)
    have cz (r : ℝ) (hr : 0<r) : Continuous (G r) :=
      ((cJ.comp (continuous_const.prodMk continuous_id)).const_mul (AR r)).add
        ((cK.comp (continuous_const.prodMk continuous_id)).const_mul (BR r))
    have flat (r c : ℝ) (he : rho=ᶠ[nhds r] (fun _ : ℝ => c)) :
        deriv rho r=0 ∧ deriv (deriv rho) r=0 := by
      constructor
      · rw [he.deriv_eq];exact deriv_const r c
      · rw [he.deriv.deriv_eq];simp
    have coeffzero (r : ℝ) (hr : 0<r) (hout : r<1 ∨ 2<r) : AR r=0 ∧ BR r=0 := by
      have hh : deriv rho r=0 ∧ deriv (deriv rho) r=0 := by
        rcases hout with hi|ho
        · apply flat r 1
          filter_upwards [continuous_abs.continuousAt.eventually_lt continuousAt_const
            (show |r| <1 by rwa [abs_of_pos hr])] with t ht
          exact hinner t ht.le
        · apply flat r 0
          filter_upwards [continuousAt_const.eventually_lt continuousAt_id ho] with t ht
          exact houter t (ht.le.trans (le_abs_self t))
      simp [AR,BR,hh.1,hh.2]
    have cc : ContinuousOn (fun r : ℝ => |AR r| + |BR r|) (Set.Icc 1 2) :=
      (ca.mono (show Set.Icc (1:ℝ) 2⊆Set.Ioi 0 from
        fun r hr => lt_of_lt_of_le (by norm_num : (0:ℝ)<1) hr.1)).abs.add cb.continuousOn.abs
    obtain ⟨rM,hrM,hmax⟩ := isCompact_Icc.exists_isMaxOn
      (show (Set.Icc (1:ℝ) 2).Nonempty from ⟨1,by constructor <;> norm_num⟩) cc
    let RC : ℝ := |AR rM| + |BR rM|
    have rcp : 0≤RC := by dsimp only [RC];positivity
    have sumBound (a b p q C e : ℝ) (he : 0≤e) (hab : |a| + |b| ≤C)
        (hp : |p| ≤e) (hq : |q| ≤e) : |a*p+b*q| ≤C*e := by
      as_aux_lemma =>
        calc
          _ ≤ |a*p| + |b*q| := abs_add_le _ _
          _ ≤ |a| *e+ |b| *e := by
            rw [abs_mul,abs_mul]
            exact add_le_add (mul_le_mul_of_nonneg_left hp (abs_nonneg a))
              (mul_le_mul_of_nonneg_left hq (abs_nonneg b))
          _ = (|a| + |b|)*e := by ring
          _ ≤ _ := mul_le_mul_of_nonneg_right hab he
    have bgBound (r z : ℝ) (hr : 0<r) : |Omega r z| ≤RC*E z ∧ |G r z| ≤RC*E z := by
      by_cases hh : r<1 ∨ 2<r
      · rcases coeffzero r hr hh with ⟨ha,hb⟩
        rw [omexpr r z hr]
        simp only [G,ha,hb,zero_mul,zero_add,abs_zero]
        exact ⟨mul_nonneg rcp (ep z),mul_nonneg rcp (ep z)⟩
      · have hm : r ∈ Set.Icc 1 2 := ⟨le_of_not_gt (fun h => hh (Or.inl h)),le_of_not_gt (fun h => hh (Or.inr h))⟩
        have he := bounds r z (by rw [abs_of_pos hr];exact hm.2)
        have hc : |AR r| + |BR r| ≤RC := hmax hm
        rw [omexpr r z hr]
        exact ⟨sumBound _ _ _ _ _ _ (ep z) hc he.1 he.2.1,
          sumBound _ _ _ _ _ _ (ep z) hc he.2.2.1 he.2.2.2⟩
    letI : MeasureTheory.SigmaFinite radial :=
      MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
    have RP : ∀ᵐ r ∂radial,0<r := by
      dsimp only [radial]
      rw [MeasureTheory.ae_withDensity_iff (by fun_prop)]
      filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
      exact fun _ => hr
    have PP : ∀ᵐ x ∂mu,0<x.1 := by
      apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
      filter_upwards [RP] with r hr
      exact Filter.Eventually.of_forall (fun z : ℝ => hr)
    let env : (ℝ×ℝ) → ℝ := fun x => ((RC*Real.exp 4)*Real.exp (-(x.1^2)))*E x.2
    have menv : MeasureTheory.MemLp env 2 mu :=
      PL radial MeasureTheory.volume (fun r : ℝ => (RC*Real.exp 4)*Real.exp (-(r^2)))
        E (RG.const_mul (RC*Real.exp 4)) mE
    have dom (r z : ℝ) (hr : 0<r) : |G r z| ≤env (r,z) := by
      by_cases ho : 2<r
      · have hz := coeffzero r hr (Or.inr ho)
        simp only [G,hz.1,hz.2,zero_mul,zero_add,abs_zero]
        dsimp only [env]
        positivity
      · have hr2 : r^2≤4 := by
          have hle : r≤2 := le_of_not_gt ho
          simpa only [show (2:ℝ)^2=4 by norm_num] using
            (sq_le_sq₀ hr.le (by norm_num : (0:ℝ)≤2)).mpr hle
        have he : (1:ℝ)≤Real.exp 4*Real.exp (-(r^2)) := by
          rw [← Real.exp_add]
          simpa only [Real.exp_zero] using Real.exp_le_exp.mpr (show 0≤4+-(r^2) by linarith only [hr2])
        have hm := mul_le_mul_of_nonneg_left he (mul_nonneg rcp (ep z))
        apply (bgBound r z hr).2.trans
        calc
          RC*E z=RC*E z*1 := by ring
          _ ≤ RC*E z*(Real.exp 4*Real.exp (-(r^2))) := hm
          _ = env (r,z) := by dsimp only [env];ring
    have mG : MeasureTheory.MemLp (Function.uncurry G) 2 mu := by
      apply menv.norm.mono' mgmeas.aestronglyMeasurable
      filter_upwards [PP] with x hx
      rw [Real.norm_eq_abs]
      change |G x.1 x.2| ≤ |env x|
      rw [abs_of_nonneg (show 0≤env x by dsimp only [env];positivity)]
      exact dom x.1 x.2 hx
    have og : Oz=ᵐ[mu] Function.uncurry G := by
      filter_upwards [PP] with x hx
      exact (od x.1 x.2 hx).deriv
    have mOz : MeasureTheory.MemLp Oz 2 mu := (MeasureTheory.memLp_congr_ae og).mpr mG
    have nzO : ¬Oz=ᵐ[mu] 0 := by
      intro hz
      have gz : ∀ r : ℝ,0<r → ∀ z : ℝ,G r z=0 := WZERO G cr cz (og.symm.trans hz)
      obtain ⟨r,hr1,hr2,hneg,hcrit,heq,hbound,hpos⟩ := point rho hrho heven hinner houter
      have hr : 0<r := lt_of_lt_of_le (by norm_num : (0:ℝ)<1) hr1
      have hp : 0<Omega r 0 := by
        change 0<(if r=0 then 0 else -L5 y r 0)
        rw [if_neg hr.ne']
        exact hpos
      have hc : Continuous (Omega r) := continuous_iff_continuousAt.mpr (fun z => (od r z hr).continuousAt)
      have mslice : MeasureTheory.MemLp (Omega r) 2 MeasureTheory.volume := by
        apply (mE.const_mul RC).norm.mono' hc.aestronglyMeasurable
        filter_upwards [] with z
        rw [Real.norm_eq_abs]
        change |Omega r z| ≤ |RC*E z|
        rw [abs_of_nonneg (mul_nonneg rcp (ep z))]
        exact (bgBound r z hr).1
      have dc (z : ℝ) : HasDerivAt (Omega r) 0 z := (od r z hr).congr_deriv (gz r hr z)
      have hcst := CONST (Omega r) dc
      have mconst : MeasureTheory.MemLp (fun _ : ℝ => Omega r 0) 2 MeasureTheory.volume :=
        (MeasureTheory.memLp_congr_ae (Filter.Eventually.of_forall hcst)).mp mslice
      rcases (MeasureTheory.memLp_const_iff (by norm_num : (2:ENNReal)≠0) (by norm_num : (2:ENNReal)≠⊤)).mp mconst with hzero|hfinite
      · exact hp.ne' hzero
      · simpa using hfinite
    have opos : 0<O := NZ mu Oz mOz nzO
    change MeasureTheory.MemLp Oz 2 mu ∧ 0<O ∧ _
    refine ⟨mOz,opos,?_⟩
    exact SWIRL O opos
end BRKWorkspace
