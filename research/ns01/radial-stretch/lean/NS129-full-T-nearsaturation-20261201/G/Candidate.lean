import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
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
end BRKWorkspace
