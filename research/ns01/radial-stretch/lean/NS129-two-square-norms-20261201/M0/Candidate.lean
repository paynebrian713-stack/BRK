import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
    let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
    let I0 : ℝ := Real.sqrt (Real.pi/2)
    change ((∀ b : ℝ, 0 < b → ∀ n : ℕ,
     MeasureTheory.Integrable (fun z : ℝ => z^n * Real.exp (-b*z^2)) ∧
     2*b * (∫ z : ℝ, z^(n+2) * Real.exp (-b*z^2)) =
     ((n+1 : ℕ) : ℝ) * (∫ z : ℝ, z^n * Real.exp (-b*z^2))) ∧
    (let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
     let Q : ℝ → ℝ := fun z => (-2*z*Real.exp (-(z^2))) *
       (Real.exp (1/4-z^2)*(2+4*(1/4+z^2)))
     (MeasureTheory.Integrable (fun z : ℝ => (z^2*H z)^2) ∧
      (∫ z : ℝ, (z^2*H z)^2) = (57/16 : ℝ)*Real.sqrt (Real.pi/2)) ∧
     (MeasureTheory.Integrable (fun z : ℝ => z^2*(H z)^2) ∧
      (∫ z : ℝ, z^2*(H z)^2) = (7/4 : ℝ)*Real.sqrt (Real.pi/2)) ∧
     (MeasureTheory.Integrable (fun z : ℝ => (Q z)^2) ∧
      (∫ z : ℝ, (Q z)^2) = (87/8 : ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)))) ∧
    (MeasureTheory.Integrable (fun z : ℝ => (B z)^2) ∧ (∫ z : ℝ, (B z)^2)=I0) ∧
    (MeasureTheory.Integrable (fun z : ℝ => (H z)^2) ∧ (∫ z : ℝ, (H z)^2)=3*I0) ∧
    0 < I0 ∧ 0 < 3*I0
    have old : (∀ b : ℝ, 0 < b → ∀ n : ℕ,
     MeasureTheory.Integrable (fun z : ℝ => z^n * Real.exp (-b*z^2)) ∧
     2*b * (∫ z : ℝ, z^(n+2) * Real.exp (-b*z^2)) =
     ((n+1 : ℕ) : ℝ) * (∫ z : ℝ, z^n * Real.exp (-b*z^2))) ∧
    (let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
     let Q : ℝ → ℝ := fun z => (-2*z*Real.exp (-(z^2))) *
       (Real.exp (1/4-z^2)*(2+4*(1/4+z^2)))
     (MeasureTheory.Integrable (fun z : ℝ => (z^2*H z)^2) ∧
      (∫ z : ℝ, (z^2*H z)^2) = (57/16 : ℝ)*Real.sqrt (Real.pi/2)) ∧
     (MeasureTheory.Integrable (fun z : ℝ => z^2*(H z)^2) ∧
      (∫ z : ℝ, z^2*(H z)^2) = (7/4 : ℝ)*Real.sqrt (Real.pi/2)) ∧
     (MeasureTheory.Integrable (fun z : ℝ => (Q z)^2) ∧
      (∫ z : ℝ, (Q z)^2) = (87/8 : ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4))) := by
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
      refine ⟨(fun b hb n => ⟨hi b hb n, hr b hb n⟩), ?_⟩
      let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
      let Q : ℝ → ℝ := fun z => (-2*z*Real.exp (-(z^2))) *
        (Real.exp (1/4-z^2)*(2+4*(1/4+z^2)))
      change (MeasureTheory.Integrable (fun z : ℝ => (z^2*H z)^2) ∧ _) ∧
        (MeasureTheory.Integrable (fun z : ℝ => z^2*(H z)^2) ∧ _) ∧
        (MeasureTheory.Integrable (fun z : ℝ => (Q z)^2) ∧ _)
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
      have h20 : I 2 0 = Real.sqrt (Real.pi/2) := by
        dsimp [I]
        simpa only [pow_zero, one_mul] using integral_gaussian (2 : ℝ)
      have h40 : I 4 0 = Real.sqrt (Real.pi/4) := by
        dsimp [I]
        simpa only [pow_zero, one_mul] using integral_gaussian (4 : ℝ)
      have r22 := hr 2 (by norm_num) 0
      have r24 := hr 2 (by norm_num) 2
      have r26 := hr 2 (by norm_num) 4
      have r28 := hr 2 (by norm_num) 6
      have r42 := hr 4 (by norm_num) 0
      have r44 := hr 4 (by norm_num) 2
      have r46 := hr 4 (by norm_num) 4
      norm_num at r22 r24 r26 r28 r42 r44 r46
      have hZ (z : ℝ) : (z^2*H z)^2 =
          4*(z^4*Real.exp (-2*z^2)) + (-16)*(z^6*Real.exp (-2*z^2)) + 16*(z^8*Real.exp (-2*z^2)) := by
        dsimp [H]
        rw [mul_pow, mul_pow, pow_two (Real.exp (-(z^2))), ← Real.exp_add]
        rw [show -(z^2)+-(z^2) = -2*z^2 by ring]
        ring
      have hW (z : ℝ) : z^2*(H z)^2 =
          4*(z^2*Real.exp (-2*z^2)) + (-16)*(z^4*Real.exp (-2*z^2)) + 16*(z^6*Real.exp (-2*z^2)) := by
        dsimp [H]
        rw [mul_pow, pow_two (Real.exp (-(z^2))), ← Real.exp_add]
        rw [show -(z^2)+-(z^2) = -2*z^2 by ring]
        ring
      have hQ (z : ℝ) : (Q z)^2 = Real.exp (1/2) *
          (36*(z^2*Real.exp (-4*z^2)) + 96*(z^4*Real.exp (-4*z^2)) + 64*(z^6*Real.exp (-4*z^2))) := by
        have he : Real.exp (-(z^2))^2 * Real.exp (1/4-z^2)^2 =
            Real.exp (1/2) * Real.exp (-4*z^2) := by
          rw [← mul_pow, ← Real.exp_add]
          rw [pow_two (Real.exp (-(z^2)+(1/4-z^2))), ← Real.exp_add, ← Real.exp_add]
          congr 1 <;> ring
        calc
          _ = (36*z^2+96*z^4+64*z^6) * (Real.exp (-(z^2))^2 * Real.exp (1/4-z^2)^2) := by
            dsimp [Q]
            ring
          _ = _ := by rw [he]; ring
      have sZ := ht 2 (by norm_num) 4 6 8 4 (-16) 16
      have sW := ht 2 (by norm_num) 2 4 6 4 (-16) 16
      have sQ := ht 4 (by norm_num) 2 4 6 36 96 64
      have iZ : MeasureTheory.Integrable (fun z : ℝ => (z^2*H z)^2) := by
        convert sZ.1 using 1
        ext z
        exact hZ z
      have iW : MeasureTheory.Integrable (fun z : ℝ => z^2*(H z)^2) := by
        convert sW.1 using 1
        ext z
        exact hW z
      have iQ : MeasureTheory.Integrable (fun z : ℝ => (Q z)^2) := by
        convert sQ.1.const_mul (Real.exp (1/2)) using 1
        ext z
        exact hQ z
      refine ⟨⟨iZ, ?_⟩, ⟨iW, ?_⟩, ⟨iQ, ?_⟩⟩
      · calc
          _ = ∫ z : ℝ, 4*(z^4*Real.exp (-2*z^2)) + (-16)*(z^6*Real.exp (-2*z^2)) + 16*(z^8*Real.exp (-2*z^2)) := by
            apply MeasureTheory.integral_congr_ae
            filter_upwards [] with z
            exact hZ z
          _ = 4*I 2 4+(-16)*I 2 6+16*I 2 8 := sZ.2
          _ = _ := by linarith
      · calc
          _ = ∫ z : ℝ, 4*(z^2*Real.exp (-2*z^2)) + (-16)*(z^4*Real.exp (-2*z^2)) + 16*(z^6*Real.exp (-2*z^2)) := by
            apply MeasureTheory.integral_congr_ae
            filter_upwards [] with z
            exact hW z
          _ = 4*I 2 2+(-16)*I 2 4+16*I 2 6 := sW.2
          _ = _ := by linarith
      · calc
          _ = ∫ z : ℝ, Real.exp (1/2) * (36*(z^2*Real.exp (-4*z^2)) + 96*(z^4*Real.exp (-4*z^2)) + 64*(z^6*Real.exp (-4*z^2))) := by
            apply MeasureTheory.integral_congr_ae
            filter_upwards [] with z
            exact hQ z
          _ = Real.exp (1/2) * (36*I 4 2+96*I 4 4+64*I 4 6) := by
            rw [MeasureTheory.integral_const_mul, sQ.2]
          _ = _ := by
            have hsum : 36*I 4 2+96*I 4 4+64*I 4 6 = (87/8:ℝ)*I 4 0 := by linarith
            rw [hsum, h40]
            ring
    have hi (n : ℕ) : MeasureTheory.Integrable (fun z : ℝ => z^n*Real.exp (-2*z^2)) := (old.1 2 (by norm_num) n).1
    have r2 := (old.1 2 (by norm_num) 0).2
    have r4 := (old.1 2 (by norm_num) 2).2
    norm_num at r2 r4
    rw [show (fun z : ℝ => Real.exp (-(2*z^2)))=(fun z => z^0*Real.exp (-2*z^2)) by funext z; simp [neg_mul]] at r2
    simp only [← neg_mul] at r2 r4
    have i0 : (∫ z : ℝ, z^0*Real.exp (-2*z^2))=I0 := by
      simpa only [pow_zero,one_mul,I0] using integral_gaussian (2:ℝ)
    have expSq (z : ℝ) : Real.exp (-(z^2))^2=Real.exp (-2*z^2) := by
      rw [pow_two,← Real.exp_add]
      congr 1 <;> ring
    have heB : (fun z : ℝ => (B z)^2)=(fun z => 4*(z^2*Real.exp (-2*z^2))) := by
      funext z
      dsimp only [B]
      rw [mul_pow,mul_pow,expSq]
      ring
    have heH : (fun z : ℝ => (H z)^2)=(fun z => 4*(z^0*Real.exp (-2*z^2))-16*(z^2*Real.exp (-2*z^2))+16*(z^4*Real.exp (-2*z^2))) := by
      funext z
      dsimp only [H]
      rw [mul_pow,expSq]
      simp only [pow_zero,one_mul]
      ring
    have mB : MeasureTheory.Integrable (fun z : ℝ => (B z)^2) := by rw [heB]; exact (hi 2).const_mul 4
    have mH : MeasureTheory.Integrable (fun z : ℝ => (H z)^2) := by
      rw [heH]
      exact (((hi 0).const_mul 4).sub ((hi 2).const_mul 16)).add ((hi 4).const_mul 16)
    have bval : (∫ z : ℝ, (B z)^2)=I0 := by
      rw [heB,MeasureTheory.integral_const_mul]
      linarith only [r2,i0]
    have hval : (∫ z : ℝ, (H z)^2)=3*I0 := by
      rw [heH]
      have hs := MeasureTheory.integral_add (((hi 0).const_mul 4).sub ((hi 2).const_mul 16)) ((hi 4).const_mul 16)
      simp only [Pi.sub_apply,MeasureTheory.integral_sub ((hi 0).const_mul 4) ((hi 2).const_mul 16),MeasureTheory.integral_const_mul] at hs
      rw [hs]
      linarith only [r2,r4,i0]
    exact ⟨old,⟨mB,bval⟩,⟨mH,hval⟩,by dsimp only [I0]; positivity,by dsimp only [I0]; positivity⟩
end BRKWorkspace
