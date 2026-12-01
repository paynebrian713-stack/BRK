import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    have oldG : (let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
    let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
    let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
    let D3 : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))
    let I0 : ℝ := Real.sqrt (Real.pi/2)
    (∀ z : ℝ, deriv A z=B z ∧ deriv B z= -H z ∧ deriv (deriv B) z=D3 z ∧ |B z| ≤ 1) ∧
    (MeasureTheory.MemLp A 2 MeasureTheory.volume ∧ (∫ z : ℝ, (A z)^2)=I0) ∧
    (MeasureTheory.MemLp B 2 MeasureTheory.volume ∧ (∫ z : ℝ, (B z)^2)=I0) ∧
    (MeasureTheory.MemLp H 2 MeasureTheory.volume ∧ (∫ z : ℝ, (H z)^2)=3*I0) ∧
    (MeasureTheory.MemLp (deriv (deriv B)) 2 MeasureTheory.volume ∧
     (∫ z : ℝ, (deriv (deriv B) z)^2)=15*I0) ∧
    (∀ ell : ℝ, 0 < ell → let Al : ℝ → ℝ := fun z => A (z/ell)
     (MeasureTheory.MemLp Al 2 MeasureTheory.volume ∧ (∫ z : ℝ, (Al z)^2)=ell*I0) ∧
     (MeasureTheory.MemLp (deriv Al) 2 MeasureTheory.volume ∧ (∫ z : ℝ, (deriv Al z)^2)=ell⁻¹*I0) ∧
     (MeasureTheory.MemLp (deriv (deriv Al)) 2 MeasureTheory.volume ∧
      (∫ z : ℝ, (deriv (deriv Al) z)^2)=ell⁻¹^3*(3*I0)))
    ) := by
      as_aux_lemma =>
        let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
        let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
        let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
        let D3 : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))
        let I0 : ℝ := Real.sqrt (Real.pi/2)
        change (∀ z : ℝ, deriv A z=B z ∧ deriv B z= -H z ∧ deriv (deriv B) z=D3 z ∧ |B z| ≤ 1) ∧
        (MeasureTheory.MemLp A 2 MeasureTheory.volume ∧ (∫ z : ℝ, (A z)^2)=I0) ∧
        (MeasureTheory.MemLp B 2 MeasureTheory.volume ∧ (∫ z : ℝ, (B z)^2)=I0) ∧
        (MeasureTheory.MemLp H 2 MeasureTheory.volume ∧ (∫ z : ℝ, (H z)^2)=3*I0) ∧
        (MeasureTheory.MemLp (deriv (deriv B)) 2 MeasureTheory.volume ∧
         (∫ z : ℝ, (deriv (deriv B) z)^2)=15*I0) ∧
        (∀ ell : ℝ, 0 < ell → let Al : ℝ → ℝ := fun z => A (z/ell)
         (MeasureTheory.MemLp Al 2 MeasureTheory.volume ∧ (∫ z : ℝ, (Al z)^2)=ell*I0) ∧
         (MeasureTheory.MemLp (deriv Al) 2 MeasureTheory.volume ∧ (∫ z : ℝ, (deriv Al z)^2)=ell⁻¹*I0) ∧
         (MeasureTheory.MemLp (deriv (deriv Al)) 2 MeasureTheory.volume ∧
          (∫ z : ℝ, (deriv (deriv Al) z)^2)=ell⁻¹^3*(3*I0)))
        have hi (b : ℝ) (hb : 0 < b) (n : ℕ) :
            MeasureTheory.Integrable (fun z : ℝ => z^n * Real.exp (-b*z^2)) := by
          simpa only [Real.rpow_natCast] using
            (integrable_rpow_mul_exp_neg_mul_sq (b := b) hb
              (s := (n : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg n)))
        let I (b : ℝ) (n : ℕ) : ℝ := ∫ z : ℝ, z^n * Real.exp (-b*z^2)
        have hr (b : ℝ) (hb : 0 < b) (n : ℕ) :
            2*b * I b (n+2) = ((n+1 : ℕ) : ℝ) * I b n := by
          let f : ℝ → ℝ := fun z => z^(n+1) * Real.exp (-b*z^2)
          let g : ℝ → ℝ := fun z => ((n+1 : ℕ) : ℝ) * (z^n * Real.exp (-b*z^2)) - 2*b * (z^(n+2) * Real.exp (-b*z^2))
          have hd (x : ℝ) : HasDerivAt f (g x) x := by
            have hp := (hasDerivAt_id x).pow (n+1)
            have hq : HasDerivAt (fun z : ℝ => -b*z^2) (-2*b*x) x := by
              convert ((hasDerivAt_id x).pow 2).const_mul (-b) using 1 <;> (try ext z) <;> simp only [Pi.pow_apply, id_eq] <;> ring
            convert hp.mul hq.exp using 1 <;> (try ext z) <;> simp only [f, g, Nat.add_sub_cancel, pow_succ, Pi.mul_apply, Pi.pow_apply, id_eq] <;> ring
          have hg : MeasureTheory.Integrable g := ((hi b hb n).const_mul ((n+1 : ℕ) : ℝ)).sub ((hi b hb (n+2)).const_mul (2*b))
          have hz := MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable hd hg (hi b hb (n+1))
          have he : (∫ z : ℝ, g z) = ((n+1 : ℕ) : ℝ) * I b n - 2*b * I b (n+2) := by
            dsimp [g, I]
            rw [MeasureTheory.integral_sub ((hi b hb n).const_mul _) ((hi b hb (n+2)).const_mul _)]
            rw [MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul]
          linarith
        have ht (b : ℝ) (hb : 0 < b) (n m k : ℕ) (a c d : ℝ) :
            MeasureTheory.Integrable (fun z : ℝ => a*(z^n*Real.exp (-b*z^2)) + c*(z^m*Real.exp (-b*z^2)) + d*(z^k*Real.exp (-b*z^2))) ∧
            (∫ z : ℝ, a*(z^n*Real.exp (-b*z^2)) + c*(z^m*Real.exp (-b*z^2)) + d*(z^k*Real.exp (-b*z^2))) =
              a*I b n+c*I b m+d*I b k := by
          have hnm : MeasureTheory.Integrable (fun z : ℝ => a*(z^n*Real.exp (-b*z^2)) + c*(z^m*Real.exp (-b*z^2))) :=
            ((hi b hb n).const_mul a).add ((hi b hb m).const_mul c)
          refine ⟨hnm.add ((hi b hb k).const_mul d), ?_⟩
          rw [MeasureTheory.integral_add hnm ((hi b hb k).const_mul d)]
          rw [MeasureTheory.integral_add ((hi b hb n).const_mul a) ((hi b hb m).const_mul c)]
          simp only [MeasureTheory.integral_const_mul, I]
        let Gau (b : ℝ) (n : ℕ) : ℝ → ℝ := fun z => z ^ n * Real.exp (-b * z ^ 2)
        have hm (b : ℝ) (hb : 0 < b) (n : ℕ) : MeasureTheory.MemLp (Gau b n) 2 MeasureTheory.volume := by
          apply (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp [Gau]; fun_prop)).2
          have h := integrable_rpow_mul_exp_neg_mul_sq (b := 2*b) (by positivity)
            (s := ((n*2 : ℕ) : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg _))
          have hi : MeasureTheory.Integrable (fun z : ℝ => z ^ (n*2) * Real.exp (-(2*b)*z^2)) := by
            simpa only [Real.rpow_natCast] using h
          convert hi using 1
          ext z
          dsimp [Gau]
          rw [mul_pow, ← pow_mul, pow_two (Real.exp (-b*z^2)), ← Real.exp_add]
          congr 1 <;> ring
        have dA (z : ℝ) : HasDerivAt A (B z) z := by
          dsimp only [A,B]
          convert (((hasDerivAt_id z).pow 2).neg).exp using 1 <;> (try ext t) <;> (try simp) <;> ring
        have dB (z : ℝ) : HasDerivAt B (-H z) z := by
          have hp : HasDerivAt (fun t : ℝ => -2*t) (-2) z := by
            convert (hasDerivAt_id z).const_mul (-2) using 1 <;> simp
          have he : HasDerivAt (fun t : ℝ => -(t^2)) (-2*z) z := by
            convert ((hasDerivAt_id z).pow 2).neg using 1 <;> (try ext t) <;> (try simp) <;> ring
          convert hp.mul he.exp using 1 <;> (try ext t) <;> dsimp only [B,H] <;> (try simp) <;> ring
        have aDer : deriv A=B := funext (fun z => (dA z).deriv)
        have bDer : deriv B=fun z => -H z := funext (fun z => (dB z).deriv)
        have mA : MeasureTheory.MemLp A 2 MeasureTheory.volume := by
          simpa only [Gau,A,pow_zero,one_mul,neg_one_mul] using hm 1 (by norm_num) 0
        have mB : MeasureTheory.MemLp B 2 MeasureTheory.volume := by
          convert (hm 1 (by norm_num) 1).const_mul (-2) using 1 <;> ext z <;> simp [B,Gau,pow_one] <;> ring
        have mH : MeasureTheory.MemLp H 2 MeasureTheory.volume := by
          convert ((hm 1 (by norm_num) 0).const_mul 2).sub ((hm 1 (by norm_num) 2).const_mul 4) using 1
          ext z
          simp only [H,Gau,pow_zero,one_mul,neg_one_mul,Pi.sub_apply]
          ring
        have dH (z : ℝ) : HasDerivAt H (-D3 z) z := by
          have hp : HasDerivAt (fun t : ℝ => 2-4*t^2) (-8*z) z := by
            convert (((hasDerivAt_id z).pow 2).const_mul 4).const_sub 2 using 1 <;> (try ext t) <;> simp <;> ring
          have he : HasDerivAt (fun t : ℝ => -(t^2)) (-2*z) z := by
            convert ((hasDerivAt_id z).pow 2).neg using 1 <;> (try ext t) <;> simp <;> ring
          convert hp.mul he.exp using 1 <;> (try ext t) <;> dsimp only [H,D3] <;> (try simp) <;> ring
        have dBB (z : ℝ) : HasDerivAt (deriv B) (D3 z) z := by
          rw [bDer]
          convert (dH z).neg using 1 <;> simp
        have bbDer : deriv (deriv B)=D3 := funext (fun z => (dBB z).deriv)
        have mD3 : MeasureTheory.MemLp D3 2 MeasureTheory.volume := by
          convert ((hm 1 (by norm_num) 1).const_mul 12).sub ((hm 1 (by norm_num) 3).const_mul 8) using 1
          ext z
          simp only [D3,Gau,neg_one_mul,pow_one,Pi.sub_apply]
          ring
        have h20 : I 2 0=I0 := by
          dsimp [I,I0]
          simpa only [pow_zero,one_mul] using integral_gaussian (2:ℝ)
        have r22 := hr 2 (by norm_num) 0
        have r24 := hr 2 (by norm_num) 2
        have r26 := hr 2 (by norm_num) 4
        norm_num at r22 r24 r26
        have expSq (z : ℝ) : Real.exp (-(z^2))^2=Real.exp (-2*z^2) := by
          rw [pow_two,← Real.exp_add]
          congr 1 <;> ring
        have aVal : (∫ z : ℝ, (A z)^2)=I0 := by
          have he : (fun z : ℝ => (A z)^2)=(fun z => z^0*Real.exp (-2*z^2)) := by
            funext z; dsimp only [A]; rw [expSq]; simp only [pow_zero,one_mul]
          rw [he]; exact h20
        have hB (z : ℝ) : (B z)^2=0*(z^0*Real.exp (-2*z^2))+4*(z^2*Real.exp (-2*z^2))+0*(z^4*Real.exp (-2*z^2)) := by
          dsimp only [B]; rw [mul_pow,mul_pow,expSq]; ring
        have hH (z : ℝ) : (H z)^2=4*(z^0*Real.exp (-2*z^2))+(-16)*(z^2*Real.exp (-2*z^2))+16*(z^4*Real.exp (-2*z^2)) := by
          dsimp only [H]; rw [mul_pow,expSq]; simp only [pow_zero,one_mul]; ring
        have hD3 (z : ℝ) : (D3 z)^2=144*(z^2*Real.exp (-2*z^2))+(-192)*(z^4*Real.exp (-2*z^2))+64*(z^6*Real.exp (-2*z^2)) := by
          dsimp only [D3]; rw [mul_pow,expSq]; ring
        have bVal : (∫ z : ℝ, (B z)^2)=I0 := by
          calc
            _ = ∫ z : ℝ, 0*(z^0*Real.exp (-2*z^2))+4*(z^2*Real.exp (-2*z^2))+0*(z^4*Real.exp (-2*z^2)) := MeasureTheory.integral_congr_ae (Filter.Eventually.of_forall hB)
            _ = 0*I 2 0+4*I 2 2+0*I 2 4 := (ht 2 (by norm_num) 0 2 4 0 4 0).2
            _ = _ := by linarith
        have hVal : (∫ z : ℝ, (H z)^2)=3*I0 := by
          calc
            _ = ∫ z : ℝ, 4*(z^0*Real.exp (-2*z^2))+(-16)*(z^2*Real.exp (-2*z^2))+16*(z^4*Real.exp (-2*z^2)) := MeasureTheory.integral_congr_ae (Filter.Eventually.of_forall hH)
            _ = 4*I 2 0+(-16)*I 2 2+16*I 2 4 := (ht 2 (by norm_num) 0 2 4 4 (-16) 16).2
            _ = _ := by linarith
        have d3Val : (∫ z : ℝ, (D3 z)^2)=15*I0 := by
          calc
            _ = ∫ z : ℝ, 144*(z^2*Real.exp (-2*z^2))+(-192)*(z^4*Real.exp (-2*z^2))+64*(z^6*Real.exp (-2*z^2)) := MeasureTheory.integral_congr_ae (Filter.Eventually.of_forall hD3)
            _ = 144*I 2 2+(-192)*I 2 4+64*I 2 6 := (ht 2 (by norm_num) 2 4 6 144 (-192) 64).2
            _ = _ := by linarith
        have bBound (z : ℝ) : |B z| ≤ 1 := by
          have hs : 2*|z| ≤ Real.exp (z^2) := by
            have he := Real.add_one_le_exp (z^2)
            nlinarith only [he,sq_nonneg (|z|-1),sq_abs z]
          have hm := mul_le_mul_of_nonneg_right hs (Real.exp_pos (-(z^2))).le
          have he : Real.exp (z^2)*Real.exp (-(z^2))=1 := by rw [← Real.exp_add]; simp
          rw [he] at hm
          simpa only [B,abs_mul,abs_of_pos (Real.exp_pos _),abs_neg,abs_of_nonneg (by norm_num : (0:ℝ)≤2)] using hm
        refine ⟨fun z => ⟨(dA z).deriv,(dB z).deriv,(dBB z).deriv,bBound z⟩,
         ⟨mA,aVal⟩,⟨mB,bVal⟩,⟨mH,hVal⟩,?_,?_⟩
        · rw [bbDer]
          exact ⟨mD3,d3Val⟩
        · intro ell hell
          dsimp only
          have hd (z : ℝ) : HasDerivAt (fun t : ℝ => A (t/ell)) (ell⁻¹*B (z/ell)) z := by
            simpa only [Function.comp_def,one_div,mul_comm] using!
              HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=A) (h:=fun t : ℝ => t/ell)
                z (dA (z/ell)) ((hasDerivAt_id z).div_const ell)
          have df : deriv (fun z : ℝ => A (z/ell))=(fun z => ell⁻¹*B (z/ell)) := funext (fun z => (hd z).deriv)
          have hd2 (z : ℝ) : HasDerivAt (deriv (fun z : ℝ => A (z/ell))) (ell⁻¹^2*(-H (z/ell))) z := by
            rw [df]
            have h := (HasDerivAt.comp (𝕜:=ℝ) (𝕜':=ℝ) (h₂:=B) (h:=fun t : ℝ => t/ell)
              z (dB (z/ell)) ((hasDerivAt_id z).div_const ell)).const_mul (ell⁻¹)
            convert h using 1 <;> (try ext t) <;> simp only [Function.comp_def,one_div] <;> ring
          have df2 : deriv (deriv (fun z : ℝ => A (z/ell)))=(fun z => ell⁻¹^2*(-H (z/ell))) := funext (fun z => (hd2 z).deriv)
          have scaling {f : ℝ → ℝ} (hc : Continuous f) (hm : MeasureTheory.MemLp f 2 MeasureTheory.volume) (c : ℝ) :
              MeasureTheory.MemLp (fun z : ℝ => c*f (z/ell)) 2 MeasureTheory.volume ∧
              (∫ z : ℝ, (c*f (z/ell))^2)=c^2*ell*(∫ z : ℝ, (f z)^2) := by
            have h := hm.integrable_sq.comp_mul_left' (inv_ne_zero hell.ne')
            have hi : MeasureTheory.Integrable (fun z : ℝ => (f (z/ell))^2) := by
              simpa only [div_eq_mul_inv,mul_comm] using h
            refine ⟨(MeasureTheory.memLp_two_iff_integrable_sq (by fun_prop)).2 ?_,?_⟩
            · simpa only [mul_pow] using hi.const_mul (c^2)
            · simp_rw [mul_pow]
              rw [MeasureTheory.integral_const_mul,MeasureTheory.Measure.integral_comp_div (fun z : ℝ => (f z)^2) ell]
              simp only [abs_of_pos hell,smul_eq_mul]
              ring
          have sa := scaling (f:=A) (by dsimp [A]; fun_prop) mA 1
          have sb := scaling (f:=B) (by dsimp [B]; fun_prop) mB (ell⁻¹)
          have sh := scaling (f:=H) (by dsimp [H]; fun_prop) mH (-(ell⁻¹^2))
          refine ⟨?_,?_,?_⟩
          · simpa only [one_mul,one_pow,aVal] using sa
          · rw [df]
            refine ⟨sb.1,?_⟩
            rw [sb.2,bVal]
            field_simp
          · rw [df2]
            have he : (fun z : ℝ => ell⁻¹^2*(-H (z/ell)))=(fun z => -(ell⁻¹^2)*H (z/ell)) := by funext z; ring
            rw [he]
            refine ⟨sh.1,?_⟩
            rw [sh.2,hVal]
            field_simp <;> ring
    have oldR : (let a : ℝ := 1/4
    let b : ℝ := 1/2
    let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
      ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
      0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
    let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
    let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    let Lg (C0 : ℝ) : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
    ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
     (MeasureTheory.MemLp (ff chi d) 2 radial ∧
     (∫ r : ℝ, (ff chi d r)^2 ∂radial) ≤ C0^2/(2*d^2)) ∧
     (MeasureTheory.MemLp (gg chi d) 2 radial ∧
     (∫ r : ℝ, (gg chi d r)^2 ∂radial) ≤ Lg C0) ∧
     (∀ r : ℝ, 0 ≤ r → r^2*|ff chi d r| ≤ C0 ∧ r^2*|gg chi d r| ≤ C0)
    ) := by
      as_aux_lemma =>
        let a : ℝ := 1/4
        let b : ℝ := 1/2
        let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
          ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
          0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
        let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
        let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
        let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
        let Lg (C0 : ℝ) : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
        change ∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
         (MeasureTheory.MemLp (ff chi d) 2 radial ∧
         (∫ r : ℝ, (ff chi d r)^2 ∂radial) ≤ C0^2/(2*d^2)) ∧
         (MeasureTheory.MemLp (gg chi d) 2 radial ∧
         (∫ r : ℝ, (gg chi d r)^2 ∂radial) ≤ Lg C0) ∧
         (∀ r : ℝ, 0 ≤ r → r^2*|ff chi d r| ≤ C0 ∧ r^2*|gg chi d r| ≤ C0)
        have denpos {d : ℝ} (hd : 0 < d) (r : ℝ) : 0 < r^2+d^2 := by positivity
        letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
        have cc_f_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (ff chi d) :=
          h.1.continuous.div ((continuous_id.pow 2).add continuous_const)
            (fun r => (denpos hd r).ne')
  
        have cc_log_cont {d : ℝ} (hd : 0 < d) : Continuous (fun r : ℝ => Real.log (r^2+d^2)) :=
          ((continuous_id.pow 2).add continuous_const).log
            (fun r => (denpos hd r).ne')
  
        have cc_f_bound {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) {r : ℝ} (hr : 0 ≤ r) :
            r^2*|ff chi d r| ≤ C0 := by
          have hp := denpos hd r
          dsimp only [ff]
          rw [abs_div,abs_of_pos hp]
          calc
            r^2*(|chi r|/(r^2+d^2)) = (r^2*|chi r|)/(r^2+d^2) := by ring
            _ ≤ (r^2*C0)/(r^2+d^2) := div_le_div_of_nonneg_right
              (mul_le_mul_of_nonneg_left (h.2.2.2.2.2.1 r hr) (sq_nonneg r)) hp.le
            _ ≤ C0 := (div_le_iff₀ hp).2 (by nlinarith [mul_nonneg h.2.2.2.1 (sq_nonneg d)])
  
        have bb_f_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : ff chi d r = 0 := by simp [ff,h.2.2.1 r hr]
  
        have bb_g_cont {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) : Continuous (gg chi d) :=
          (h.1.continuous.mul (cc_log_cont hd)).neg.div_const 2
  
        have bb_g_outer {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) {r : ℝ} (hr : b ≤ r) : gg chi d r = 0 := by simp [gg,h.2.2.1 r hr]
  
        have bb_compact_memLp  {p : ℝ → ℝ} (hc : Continuous p) (hz : ∀ r, b ≤ r → p r=0) :
            MeasureTheory.MemLp p 2 radial := by
          apply (MeasureTheory.memLp_two_iff_integrable_sq hc.aestronglyMeasurable).2
          dsimp only [radial]
          rw [MeasureTheory.integrable_withDensity_iff_integrable_smul'
            (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
          have hi := (continuous_id.mul (hc.pow 2)).integrableOn_Icc (μ:=MeasureTheory.volume) (a:=0) (b:=b)
          have hind := hi.integrable_indicator measurableSet_Icc
          apply hind.restrict.congr
          filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
          by_cases hab : r ∈ Set.Icc 0 b
          · simp [hab,ENNReal.toReal_ofReal hr.le,smul_eq_mul]
          · have hr0 : 0 ≤ r := hr.le
            have hb : b ≤ r := by by_contra hh; exact hab ⟨hr0,le_of_lt (lt_of_not_ge hh)⟩
            simp [hab,hz r hb]
  
        have bb_compact_sq  {p : ℝ → ℝ} (hz : ∀ r, b ≤ r → p r=0) :
            (∫ r, (p r)^2 ∂radial) = ∫ r in (0:ℝ)..b, r*(p r)^2 := by
          dsimp only [radial]
          rw [integral_withDensity_eq_integral_toReal_smul
            (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
          have heq : (fun r => (ENNReal.ofReal r).toReal • (p r)^2)
              =ᵐ[MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))] (fun r => r*(p r)^2) := by
            filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
            simp [ENNReal.toReal_ofReal hr.le,smul_eq_mul]
          rw [MeasureTheory.integral_congr_ae heq,intervalIntegral.integral_of_le (by norm_num [b] : (0:ℝ)≤b)]
          apply MeasureTheory.setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_Ioi
          · intro r hr; exact hr.1
          · intro r hr
            have hb : b ≤ r := by by_contra hh; exact hr.2 ⟨hr.1,le_of_lt (lt_of_not_ge hh)⟩
            simp [hz r hb]
  
        have bb_compact_bound  {p v : ℝ → ℝ} (hp : Continuous p) (hv : Continuous v)
            (hz : ∀ r, b ≤ r → p r=0) (hle : ∀ r ∈ Set.Icc 0 b, r*(p r)^2 ≤ v r) :
            (∫ r, (p r)^2 ∂radial) ≤ ∫ r in (0:ℝ)..b, v r := by
          rw [bb_compact_sq hz]
          exact intervalIntegral.integral_mono_on (by norm_num [b])
            ((continuous_id.mul (hp.pow 2)).intervalIntegrable 0 b) (hv.intervalIntegrable 0 b) hle
  
        have bb_log_weighted {d : ℝ} (hd : 0 < d) (hdmax : d ≤ a) {r : ℝ} (hr : 0 < r) (hb : r ≤ b) :
            r*|Real.log (r^2+d^2)| ≤ 2 := by
          have hp := denpos hd r
          have qhi : r^2+d^2 ≤ 1 := by
            norm_num [a] at hdmax
            norm_num [b] at hb
            nlinarith [mul_nonneg hr.le (sub_nonneg.mpr hb),mul_nonneg hd.le (sub_nonneg.mpr hdmax)]
          have hneg := Real.log_nonpos hp.le qhi
          have hlow := Real.log_le_log (sq_pos_of_pos hr) (le_add_of_nonneg_right (sq_nonneg d))
          rw [Real.log_pow] at hlow
          have hinv := Real.log_le_sub_one_of_pos (inv_pos.mpr hr)
          rw [Real.log_inv] at hinv
          have hm := mul_le_mul_of_nonneg_left hinv hr.le
          have hi : r*r⁻¹ = 1 := mul_inv_cancel₀ hr.ne'
          rw [abs_of_nonpos hneg]
          norm_num at hlow
          nlinarith [mul_le_mul_of_nonneg_left hlow hr.le]
  
        have bb_g_abs_le_inv {chi : ℝ → ℝ} {C0 : ℝ} {C1 : ℝ} {d : ℝ} (h : Hyp chi C0 C1) (hd : 0 < d) (hdmax : d ≤ a)
            {r : ℝ} (hr : 0 < r) (hb : r ≤ b) : |gg chi d r| ≤ C0/r := by
          have hl : |Real.log (r^2+d^2)| ≤ 2/r := (le_div_iff₀ hr).2 (by simpa [mul_comm] using bb_log_weighted hd hdmax hr hb)
          calc
            |gg chi d r| = |chi r| * |Real.log (r^2+d^2)|/2 := by simp [gg,abs_div,abs_mul]
            _ ≤ C0*(2/r)/2 := div_le_div_of_nonneg_right
              (mul_le_mul (h.2.2.2.2.2.1 r hr.le) hl (abs_nonneg _) h.2.2.2.1) (by norm_num)
            _ = C0/r := by ring
  
        intro chi C0 C1 h d hd hdmax
        have cf := cc_f_cont h hd
        have cg := bb_g_cont h hd
        have zf (r : ℝ) (hr : b ≤ r) : ff chi d r=0 := bb_f_outer h hr
        have zg (r : ℝ) (hr : b ≤ r) : gg chi d r=0 := bb_g_outer h hr
        have mf := bb_compact_memLp cf zf
        have mg := bb_compact_memLp cg zg
        have chiSq {r : ℝ} (hr : 0 ≤ r) : (chi r)^2 ≤ C0^2 := by
          simpa only [sq_abs] using (sq_le_sq₀ (abs_nonneg (chi r)) h.2.2.2.1).2 (h.2.2.2.2.2.1 r hr)
        have hq (r : ℝ) : HasDerivAt (fun x : ℝ => x^2+d^2) (2*r) r := by
          convert ((hasDerivAt_id r).mul (hasDerivAt_id r)).add_const (d^2) using 1 <;> simp [pow_two,id_eq,two_mul]
        let kf : ℝ → ℝ := fun r => r/(r^2+d^2)^2
        let pf : ℝ → ℝ := fun r => -(1/2:ℝ)/(r^2+d^2)
        have ckf : Continuous kf := continuous_id.div (((continuous_id.pow 2).add continuous_const).pow 2) (fun r => pow_ne_zero 2 (denpos hd r).ne')
        have dpf (r : ℝ) : HasDerivAt pf (kf r) r := by
          have hh := (hasDerivAt_const r (-(1/2:ℝ))).div (hq r) (denpos hd r).ne'
          convert hh using 1
          dsimp only [pf,kf]
          field_simp [(denpos hd r).ne'] <;> ring
        have kfVal : (∫ r in (0:ℝ)..b, kf r)=(1/2:ℝ)/d^2-(1/2:ℝ)/(b^2+d^2) := by
          have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => dpf r) (ckf.intervalIntegrable 0 b)
          convert hh using 1 <;> simp only [pf,zero_pow,zero_add] <;> ring
        have fBound : (∫ r : ℝ, (ff chi d r)^2 ∂radial) ≤ C0^2/(2*d^2) := by
          have hh := bb_compact_bound (v:=fun r => C0^2*kf r) cf (continuous_const.mul ckf) zf (fun r hr => by
            have hr0 := hr.1
            have hm := mul_le_mul_of_nonneg_right (chiSq hr.1) (show 0 ≤ r/(r^2+d^2)^2 by positivity)
            convert hm using 1 <;> dsimp only [ff,kf] <;> field_simp [(denpos hd r).ne'] <;> ring)
          rw [intervalIntegral.integral_const_mul,kfVal] at hh
          have hp : 0 ≤ (1/2:ℝ)/(b^2+d^2) := by positivity
          have hm := mul_le_mul_of_nonneg_left (show (1/2:ℝ)/d^2-(1/2:ℝ)/(b^2+d^2) ≤ (1/2:ℝ)/d^2 by linarith) (sq_nonneg C0)
          have he : C0^2*((1/2:ℝ)/d^2)=C0^2/(2*d^2) := by ring
          rw [he] at hm
          exact hh.trans hm
        let P : ℝ → ℝ := fun x => x*((Real.log x)^2-2*Real.log x+2)
        let kg : ℝ → ℝ := fun r => r*(Real.log (r^2+d^2))^2/4
        let pg : ℝ → ℝ := fun r => P (r^2+d^2)/8
        have ckg : Continuous kg := ((continuous_id.mul ((cc_log_cont hd).pow 2))).div_const 4
        have dpg (r : ℝ) : HasDerivAt pg (kg r) r := by
          have hl := (hq r).log (denpos hd r).ne'
          have hh := ((hq r).mul (((hl.pow 2).sub (hl.const_mul 2)).add_const 2)).div_const 8
          convert hh using 1
          dsimp only [P,pg,kg]
          norm_num only [Pi.mul_apply,Pi.sub_apply,Pi.pow_apply]
          field_simp [(denpos hd r).ne'] <;> ring
        have kgVal : (∫ r in (0:ℝ)..b, kg r)=(P (b^2+d^2)-P (d^2))/8 := by
          have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => dpg r) (ckg.intervalIntegrable 0 b)
          convert hh using 1 <;> simp only [pg,zero_pow,zero_add] <;> ring
        have logPolyMono {u v : ℝ} (huv : u ≤ v) (hv : v ≤ 0) : v^2-2*v+2 ≤ u^2-2*u+2 := by
          have hh := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr huv) (show v+u-2 ≤ 0 by linarith)
          nlinarith only [hh]
        have bpos : 0 < b := by norm_num [b]
        have qhi : b^2+d^2 ≤ 1 := by
          norm_num [a] at hdmax
          norm_num [b]
          nlinarith [mul_nonneg hd.le (sub_nonneg.mpr hdmax)]
        have hlogq : Real.log (b^2+d^2) ≤ 0 := Real.log_nonpos (denpos hd b).le qhi
        have hx := logPolyMono (Real.log_le_log (sq_pos_of_pos bpos) (le_add_of_nonneg_right (sq_nonneg d))) hlogq
        have hy := logPolyMono (Real.log_le_log (sq_pos_of_pos hd) (le_add_of_nonneg_left (sq_nonneg b))) hlogq
        have hsub : P (b^2+d^2)-P (d^2) ≤ P (b^2) := by
          have h1 := mul_le_mul_of_nonneg_left hx (sq_nonneg b)
          have h2 := mul_le_mul_of_nonneg_left hy (sq_nonneg d)
          dsimp only [P]
          nlinarith only [h1,h2]
        have kgBound : (∫ r in (0:ℝ)..b, kg r) ≤ (b^2/2)*((Real.log b)^2-Real.log b+1/2) := by
          rw [kgVal]
          have hh := div_le_div_of_nonneg_right hsub (by norm_num : (0:ℝ)≤8)
          have he : P (b^2)/8=(b^2/2)*((Real.log b)^2-Real.log b+1/2) := by
            dsimp only [P]
            rw [Real.log_pow]
            norm_num
            ring
          rw [he] at hh
          exact hh
        have gBound : (∫ r : ℝ, (gg chi d r)^2 ∂radial) ≤ Lg C0 := by
          have hh := bb_compact_bound (v:=fun r => C0^2*kg r) cg (continuous_const.mul ckg) zg (fun r hr => by
            have hr0 := hr.1
            have hm := mul_le_mul_of_nonneg_right (chiSq hr.1) (show 0 ≤ r*(Real.log (r^2+d^2))^2/4 by positivity)
            convert hm using 1 <;> dsimp only [gg,kg] <;> ring)
          rw [intervalIntegral.integral_const_mul] at hh
          have hm := mul_le_mul_of_nonneg_left kgBound (sq_nonneg C0)
          have he : C0^2*((b^2/2)*((Real.log b)^2-Real.log b+1/2))=Lg C0 := by dsimp only [Lg]; ring
          rw [he] at hm
          exact hh.trans hm
        refine ⟨⟨mf,fBound⟩,⟨mg,gBound⟩,?_⟩
        intro r hr
        refine ⟨cc_f_bound h hd hr,?_⟩
        by_cases hz : r=0
        · simpa [hz] using h.2.2.2.1
        by_cases hb : b ≤ r
        · rw [zg r hb,abs_zero,mul_zero]
          exact h.2.2.2.1
        have hp : 0 < r := lt_of_le_of_ne hr (Ne.symm hz)
        have hbr : r ≤ b := le_of_lt (lt_of_not_ge hb)
        have hg := bb_g_abs_le_inv h hd hdmax hp hbr
        have hm := mul_le_mul_of_nonneg_left hg (sq_nonneg r)
        have he : r^2*(C0/r)=C0*r := by field_simp
        rw [he] at hm
        have hr1 : r ≤ 1 := by norm_num [b] at hbr; linarith
        exact hm.trans (by nlinarith only [mul_le_mul_of_nonneg_left hr1 h.2.2.2.1])
    let a : ℝ := 1/4
    let b : ℝ := 1/2
    let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
     ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
     0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
    let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
    let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
    let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
    let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
    intro chi C0 C1 h d hd hdmax gamma sigma
    let ell : ℝ := (d^4)⁻¹
    let Al : ℝ → ℝ := fun z => A (z/ell)
    let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
    let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
    let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)
    let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
    let jr : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => J t z) r
    let jz : ℝ → ℝ → ℝ := fun r z => deriv (J r) z
    change MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧
    MeasureTheory.MemLp (fun x : ℝ×ℝ => J x.1 x.2) 2 mu ∧
    MeasureTheory.MemLp (fun x : ℝ×ℝ => jr x.1 x.2) 2 mu ∧
    MeasureTheory.MemLp (fun x : ℝ×ℝ => jz x.1 x.2) 2 mu ∧
    MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧
    MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧
    (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume) ∧
    (∀ r z : ℝ, 0 ≤ r → |r^2*F r z| ≤ (abs gamma)*C0*(1+(abs sigma)))
    have denpos (r : ℝ) : 0 < r^2+d^2 := by positivity
    have hfd : ContDiff ℝ 1 f := h.1.div ((contDiff_id.pow 2).add contDiff_const) (fun r => (denpos r).ne')
    have hlog : ContDiff ℝ 1 (fun r : ℝ => Real.log (r^2+d^2)) :=
     ((contDiff_id.pow 2).add contDiff_const).log (fun r => (denpos r).ne')
    have hgd : ContDiff ℝ 1 g := (h.1.mul hlog).neg.div_const 2
    have ellpos : 0 < ell := inv_pos.mpr (pow_pos hd 4)
    have alcd : ContDiff ℝ 2 Al := by dsimp only [Al,A]; fun_prop
    have bcd : ContDiff ℝ 2 B := by dsimp only [B]; fun_prop
    have dfzero (p : ℝ → ℝ) (hz : ∀ r, b ≤ r → p r=0) {r : ℝ} (hr : b ≤ r) : deriv p r=0 := by
     have hc : ∀ x ∈ Set.Icc b (r+1), p x=(0:ℝ) := fun x hx => hz x hx.1
     have hh := (hasDerivWithinAt_const r (Set.Icc b (r+1)) (0:ℝ)).congr_of_mem hc ⟨hr,by linarith⟩
     exact hh.deriv_eq_zero (uniqueDiffOn_Icc (by linarith : b<r+1) r ⟨hr,by linarith⟩)
    have fzero (r : ℝ) (hr : b ≤ r) : f r=0 := by dsimp only [f]; rw [h.2.2.1 r hr,zero_div]
    have gzero (r : ℝ) (hr : b ≤ r) : g r=0 := by dsimp only [g]; rw [h.2.2.1 r hr]; ring
    have compactLp (p : ℝ → ℝ) (hc : Continuous p) (hz : ∀ r, b ≤ r → p r=0) :
     MeasureTheory.MemLp p 2 radial := by
     apply (MeasureTheory.memLp_two_iff_integrable_sq hc.aestronglyMeasurable).2
     dsimp only [radial]
     rw [MeasureTheory.integrable_withDensity_iff_integrable_smul'
       (by fun_prop) (Filter.Eventually.of_forall (fun r => ENNReal.ofReal_lt_top))]
     have hi := (continuous_id.mul (hc.pow 2)).integrableOn_Icc (μ:=MeasureTheory.volume) (a:=0) (b:=b)
     have hind := hi.integrable_indicator measurableSet_Icc
     apply hind.restrict.congr
     filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
     by_cases hab : r ∈ Set.Icc 0 b
     · simp [hab,ENNReal.toReal_ofReal hr.le,smul_eq_mul]
     · have hb : b ≤ r := by by_contra hh; exact hab ⟨hr.le,le_of_lt (lt_of_not_ge hh)⟩
       simp [hab,hz r hb]
    have mf : MeasureTheory.MemLp f 2 radial := compactLp f hfd.continuous fzero
    have mg : MeasureTheory.MemLp g 2 radial := compactLp g hgd.continuous gzero
    have mdf : MeasureTheory.MemLp (deriv f) 2 radial := compactLp (deriv f) hfd.continuous_deriv_one (fun r hr => dfzero f fzero hr)
    have mdg : MeasureTheory.MemLp (deriv g) 2 radial := compactLp (deriv g) hgd.continuous_deriv_one (fun r hr => dfzero g gzero hr)
    have mrf : MeasureTheory.MemLp (fun r => r*f r) 2 radial := compactLp _ (continuous_id.mul hfd.continuous) (fun r hr => by rw [fzero r hr,mul_zero])
    have mrg : MeasureTheory.MemLp (fun r => r*g r) 2 radial := compactLp _ (continuous_id.mul hgd.continuous) (fun r hr => by rw [gzero r hr,mul_zero])
    rcases oldG.2.2.2.2.2 ell ellpos with ⟨⟨ma,_⟩,⟨mda,_⟩,⟨mdda,_⟩⟩
    have mb : MeasureTheory.MemLp B 2 MeasureTheory.volume := oldG.2.2.1.1
    have mdb : MeasureTheory.MemLp (deriv B) 2 MeasureTheory.volume := by
     have he : deriv B= -(fun z => (2-4*z^2)*Real.exp (-(z^2))) := by funext z; exact (oldG.1 z).2.1
     rw [he]
     exact oldG.2.2.2.1.1.neg
    have mddb : MeasureTheory.MemLp (deriv (deriv B)) 2 MeasureTheory.volume := oldG.2.2.2.2.1.1
    letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
    have productLp (p q : ℝ → ℝ) (hp : MeasureTheory.MemLp p 2 radial) (hq : MeasureTheory.MemLp q 2 MeasureTheory.volume) :
     MeasureTheory.MemLp (fun x : ℝ×ℝ => p x.1*q x.2) 2 mu := by
     apply (MeasureTheory.memLp_two_iff_integrable_sq
       ((hp.aestronglyMeasurable.comp_fst).mul (hq.aestronglyMeasurable.comp_snd))).2
     simpa only [Pi.mul_apply,mul_pow] using hp.integrable_sq.mul_prod hq.integrable_sq
    have jexpr (r z : ℝ) : J r z= -gamma*(f r*deriv Al z+sigma*g r*deriv B z) := by
     have ha := ((alcd.differentiable (by norm_num) z).hasDerivAt).const_mul (f r)
     have hb := ((bcd.differentiable (by norm_num) z).hasDerivAt).const_mul (sigma*g r)
     have hx : HasDerivAt (F r) (gamma*(f r*deriv Al z+sigma*g r*deriv B z)) z := by
      convert (ha.add hb).const_mul gamma using 1 <;> (try ext t) <;> dsimp only [F,Pi.add_apply] <;> ring
     dsimp only [J]
     rw [hx.deriv]
     ring
    have jrexpr (r z : ℝ) : jr r z= -gamma*(deriv f r*deriv Al z+sigma*deriv g r*deriv B z) := by
     have ha := (hfd.differentiable_one r).hasDerivAt.mul_const (deriv Al z)
     have hb := ((hgd.differentiable_one r).hasDerivAt.mul_const (deriv B z)).const_mul sigma
     have hx : HasDerivAt (fun t : ℝ => J t z) (-gamma*(deriv f r*deriv Al z+sigma*deriv g r*deriv B z)) r := by
      convert (ha.add hb).const_mul (-gamma) using 1
      · ext t
        rw [jexpr]
        dsimp only [Pi.add_apply]
        ring
      · ring
     exact hx.deriv
    have jzexpr (r z : ℝ) : jz r z= -gamma*(f r*deriv (deriv Al) z+sigma*g r*deriv (deriv B) z) := by
     have alPlus : ContDiff ℝ ((1:WithTop ℕ∞)+1) Al := by convert alcd using 1 <;> norm_num
     have bPlus : ContDiff ℝ ((1:WithTop ℕ∞)+1) B := by convert bcd using 1 <;> norm_num
     have alDer : ContDiff ℝ 1 (deriv Al) := alPlus.deriv'
     have bDer : ContDiff ℝ 1 (deriv B) := bPlus.deriv'
     have ha := (alDer.differentiable_one z).hasDerivAt.const_mul (f r)
     have hb := (bDer.differentiable_one z).hasDerivAt.const_mul (sigma*g r)
     have hx : HasDerivAt (J r) (-gamma*(f r*deriv (deriv Al) z+sigma*g r*deriv (deriv B) z)) z := by
      convert (ha.add hb).const_mul (-gamma) using 1 <;> (try ext t) <;> (try rw [jexpr]) <;> dsimp only [Pi.add_apply] <;> ring
     exact hx.deriv
    have mF : MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu := by
     convert ((productLp f Al mf ma).add ((productLp g B mg mb).const_mul sigma)).const_mul gamma using 1
     ext x
     dsimp only [F,Pi.add_apply]
     ring
    have mJ : MeasureTheory.MemLp (fun x : ℝ×ℝ => J x.1 x.2) 2 mu := by
     convert ((productLp f (deriv Al) mf mda).add ((productLp g (deriv B) mg mdb).const_mul sigma)).const_mul (-gamma) using 1
     ext x
     rw [jexpr]
     dsimp only [Pi.add_apply]
     ring
    have mjr : MeasureTheory.MemLp (fun x : ℝ×ℝ => jr x.1 x.2) 2 mu := by
     convert ((productLp (deriv f) (deriv Al) mdf mda).add ((productLp (deriv g) (deriv B) mdg mdb).const_mul sigma)).const_mul (-gamma) using 1
     ext x
     rw [jrexpr]
     dsimp only [Pi.add_apply]
     ring
    have mjz : MeasureTheory.MemLp (fun x : ℝ×ℝ => jz x.1 x.2) 2 mu := by
     convert ((productLp f (deriv (deriv Al)) mf mdda).add ((productLp g (deriv (deriv B)) mg mddb).const_mul sigma)).const_mul (-gamma) using 1
     ext x
     rw [jzexpr]
     dsimp only [Pi.add_apply]
     ring
    have msw : MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu := by
     convert ((productLp (fun r => r*f r) Al mrf ma).add ((productLp (fun r => r*g r) B mrg mb).const_mul sigma)).const_mul gamma using 1
     ext x
     dsimp only [F,Pi.add_apply]
     ring
    have alBound (z : ℝ) : |Al z| ≤ 1 := by
     dsimp only [Al,A]
     rw [abs_of_pos (Real.exp_pos _)]
     exact Real.exp_le_one_iff.mpr (neg_nonpos.mpr (sq_nonneg _))
    have gamBound (r z : ℝ) (hr : 0 ≤ r) : |r^2*F r z| ≤ (abs gamma)*C0*(1+(abs sigma)) := by
     have hf := (oldR chi C0 C1 h d hd hdmax).2.2 r hr
     have hfp : |(r^2*f r)*Al z| ≤ C0 := by
      rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg r)]
      exact (mul_le_mul hf.1 (alBound z) (abs_nonneg _) h.2.2.2.1).trans_eq (mul_one C0)
     have hgp : |(r^2*g r)*B z| ≤ C0 := by
      rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg r)]
      exact (mul_le_mul hf.2 (oldG.1 z).2.2.2 (abs_nonneg _) h.2.2.2.1).trans_eq (mul_one C0)
     calc
      _ = (abs gamma)*|(r^2*f r)*Al z+sigma*((r^2*g r)*B z)| := by dsimp only [F]; rw [← abs_mul]; apply congrArg abs; ring
      _ ≤ (abs gamma)*(|(r^2*f r)*Al z|+|sigma*((r^2*g r)*B z)|) := mul_le_mul_of_nonneg_left (abs_add_le _ _) (abs_nonneg _)
      _ ≤ (abs gamma)*(C0+(abs sigma)*C0) := by
       have hsg : |sigma*((r^2*g r)*B z)| ≤ (abs sigma)*C0 := by
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left hgp (abs_nonneg _)
       exact mul_le_mul_of_nonneg_left (add_le_add hfp hsg) (abs_nonneg _)
      _ = _ := by ring
    have cF : Continuous (fun x : ℝ×ℝ => F x.1 x.2) := by
     dsimp only [F]
     exact (((hfd.continuous.comp continuous_fst).mul (alcd.continuous.comp continuous_snd)).add
      (((hgd.continuous.comp continuous_fst).const_mul sigma).mul (bcd.continuous.comp continuous_snd))).const_mul gamma
    have rPos : ∀ᵐ r ∂radial, 0 < r := by
     dsimp only [radial]
     rw [MeasureTheory.ae_withDensity_iff (by fun_prop)]
     filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
     exact fun _ => hr
    have prodPos : ∀ᵐ x ∂mu, 0 < x.1 := by
     apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
     filter_upwards [rPos] with r hr
     exact Filter.Eventually.of_forall (fun z : ℝ => hr)
    have mGam : MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu := by
     apply MeasureTheory.memLp_top_of_bound ((continuous_fst.pow 2).mul cF).aestronglyMeasurable ((abs gamma)*C0*(1+(abs sigma)))
     filter_upwards [prodPos] with x hx
     rw [Real.norm_eq_abs]
     exact gamBound x.1 x.2 hx.le
    have aInt : MeasureTheory.Integrable A MeasureTheory.volume := by
     simpa only [A,neg_one_mul] using integrable_exp_neg_mul_sq (by norm_num : (0:ℝ)<1)
    have bInt : MeasureTheory.Integrable B MeasureTheory.volume := by
     convert (integrable_mul_exp_neg_mul_sq (by norm_num : (0:ℝ)<1)).const_mul (-2) using 1 <;> (try ext z) <;> dsimp only [B] <;> ring
    have alInt : MeasureTheory.Integrable Al MeasureTheory.volume := aInt.comp_div ellpos.ne'
    refine ⟨mF,mJ,mjr,mjz,msw,mGam,?_,gamBound⟩
    intro r
    convert ((alInt.const_mul (f r)).add (bInt.const_mul (sigma*g r))).const_mul gamma using 1 <;> (try ext z) <;> dsimp only [F,Pi.add_apply] <;> ring
end BRKWorkspace
