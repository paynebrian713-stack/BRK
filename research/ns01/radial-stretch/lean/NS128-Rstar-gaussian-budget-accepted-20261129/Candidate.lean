import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
    let R : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(12*(1+z^2)+8*(1+z^2)^3)
    change (∀ z : ℝ, 0 < R z) ∧
      MeasureTheory.MemLp R 2 MeasureTheory.volume ∧
      MeasureTheory.Integrable (fun z : ℝ => (R z)^2) ∧
      (∫ z : ℝ, (R z)^2) = (169747/64 : ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/2) ∧
      0 < (∫ z : ℝ, (R z)^2)
    have hi (n : ℕ) : MeasureTheory.Integrable (fun z : ℝ => z^n * Real.exp (-2*z^2)) := by
      simpa only [Real.rpow_natCast] using
        (integrable_rpow_mul_exp_neg_mul_sq (b := (2 : ℝ)) (by norm_num)
          (s := (n : ℝ)) (lt_of_lt_of_le (by norm_num : (-1 : ℝ) < 0) (Nat.cast_nonneg n)))
    let I (n : ℕ) : ℝ := ∫ z : ℝ, z^n * Real.exp (-2*z^2)
    have hr (n : ℕ) : 4 * I (n+2) = ((n+1 : ℕ) : ℝ) * I n := by
      let f : ℝ → ℝ := fun z => z^(n+1) * Real.exp (-2*z^2)
      let g : ℝ → ℝ := fun z => ((n+1 : ℕ) : ℝ) * (z^n * Real.exp (-2*z^2)) - 4 * (z^(n+2) * Real.exp (-2*z^2))
      have hd (x : ℝ) : HasDerivAt f (g x) x := by
        have hp := (hasDerivAt_id x).pow (n+1)
        have hq : HasDerivAt (fun z : ℝ => -2*z^2) (-4*x) x := by
          convert ((hasDerivAt_id x).pow 2).const_mul (-2) using 1 <;> (try ext z) <;> simp only [Pi.pow_apply, id_eq] <;> ring
        convert hp.mul hq.exp using 1 <;> (try ext z) <;> simp only [f, g, Nat.add_sub_cancel, pow_succ, Pi.mul_apply, Pi.pow_apply, id_eq] <;> ring
      have hg : MeasureTheory.Integrable g := ((hi n).const_mul ((n+1 : ℕ) : ℝ)).sub ((hi (n+2)).const_mul 4)
      have hz := MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable hd hg (hi (n+1))
      have he : (∫ z : ℝ, g z) = ((n+1 : ℕ) : ℝ) * I n - 4 * I (n+2) := by
        dsimp [g, I]
        rw [MeasureTheory.integral_sub ((hi n).const_mul _) ((hi (n+2)).const_mul _)]
        rw [MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul]
      linarith
    have h0 : I 0 = Real.sqrt (Real.pi/2) := by
      dsimp [I]
      simpa only [pow_zero, one_mul] using integral_gaussian (2 : ℝ)
    have h2 := hr 0
    have h4 := hr 2
    have h6 := hr 4
    have h8 := hr 6
    have h10 := hr 8
    have h12 := hr 10
    norm_num at h2 h4 h6 h8 h10 h12
    let P : ℝ → ℝ := fun z =>
      400*(z^0*Real.exp (-2*z^2)) + 1440*(z^2*Real.exp (-2*z^2)) +
      2256*(z^4*Real.exp (-2*z^2)) + 2048*(z^6*Real.exp (-2*z^2)) +
      1152*(z^8*Real.exp (-2*z^2)) + 384*(z^10*Real.exp (-2*z^2)) +
      64*(z^12*Real.exp (-2*z^2))
    have i02 : MeasureTheory.Integrable (fun z : ℝ => 400*(z^0*Real.exp (-2*z^2)) + 1440*(z^2*Real.exp (-2*z^2))) :=
      ((hi 0).const_mul (400:ℝ)).add ((hi 2).const_mul (1440:ℝ))
    have i04 : MeasureTheory.Integrable (fun z : ℝ => 400*(z^0*Real.exp (-2*z^2)) + 1440*(z^2*Real.exp (-2*z^2)) + 2256*(z^4*Real.exp (-2*z^2))) :=
      i02.add ((hi 4).const_mul (2256:ℝ))
    have i06 : MeasureTheory.Integrable (fun z : ℝ => 400*(z^0*Real.exp (-2*z^2)) + 1440*(z^2*Real.exp (-2*z^2)) + 2256*(z^4*Real.exp (-2*z^2)) + 2048*(z^6*Real.exp (-2*z^2))) :=
      i04.add ((hi 6).const_mul (2048:ℝ))
    have i08 : MeasureTheory.Integrable (fun z : ℝ => 400*(z^0*Real.exp (-2*z^2)) + 1440*(z^2*Real.exp (-2*z^2)) + 2256*(z^4*Real.exp (-2*z^2)) + 2048*(z^6*Real.exp (-2*z^2)) + 1152*(z^8*Real.exp (-2*z^2))) :=
      i06.add ((hi 8).const_mul (1152:ℝ))
    have i010 : MeasureTheory.Integrable (fun z : ℝ => 400*(z^0*Real.exp (-2*z^2)) + 1440*(z^2*Real.exp (-2*z^2)) + 2256*(z^4*Real.exp (-2*z^2)) + 2048*(z^6*Real.exp (-2*z^2)) + 1152*(z^8*Real.exp (-2*z^2)) + 384*(z^10*Real.exp (-2*z^2))) :=
      i08.add ((hi 10).const_mul (384:ℝ))
    have iP : MeasureTheory.Integrable P := i010.add ((hi 12).const_mul (64:ℝ))
    have hP : (∫ z : ℝ, P z) =
        400*I 0+1440*I 2+2256*I 4+2048*I 6+1152*I 8+384*I 10+64*I 12 := by
      dsimp only [P]
      rw [MeasureTheory.integral_add i010 ((hi 12).const_mul _)]
      rw [MeasureTheory.integral_add i08 ((hi 10).const_mul _)]
      rw [MeasureTheory.integral_add i06 ((hi 8).const_mul _)]
      rw [MeasureTheory.integral_add i04 ((hi 6).const_mul _)]
      rw [MeasureTheory.integral_add i02 ((hi 4).const_mul _)]
      rw [MeasureTheory.integral_add ((hi 0).const_mul _) ((hi 2).const_mul _)]
      simp only [MeasureTheory.integral_const_mul, I]
    have hex (z : ℝ) : (R z)^2 = Real.exp (1/2) * P z := by
      dsimp [R, P]
      rw [mul_pow, pow_two (Real.exp (1/4-z^2)), ← Real.exp_add]
      rw [show (1/4-z^2)+(1/4-z^2) = (1/2:ℝ)+(-2*z^2) by ring, Real.exp_add]
      ring
    have iR : MeasureTheory.Integrable (fun z : ℝ => (R z)^2) := by
      convert iP.const_mul (Real.exp (1/2)) using 1
      ext z
      exact hex z
    have mR : MeasureTheory.MemLp R 2 MeasureTheory.volume :=
      (MeasureTheory.memLp_two_iff_integrable_sq (by dsimp [R]; fun_prop)).2 iR
    have heq : (∫ z : ℝ, (R z)^2) = (169747/64 : ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/2) := by
      calc
        _ = ∫ z : ℝ, Real.exp (1/2) * P z := by
          apply MeasureTheory.integral_congr_ae
          filter_upwards [] with z
          exact hex z
        _ = Real.exp (1/2) * (400*I 0+1440*I 2+2256*I 4+2048*I 6+1152*I 8+384*I 10+64*I 12) := by
          rw [MeasureTheory.integral_const_mul, hP]
        _ = _ := by
          have hsum : 400*I 0+1440*I 2+2256*I 4+2048*I 6+1152*I 8+384*I 10+64*I 12 = (169747/64:ℝ)*I 0 := by
            linarith
          rw [hsum, h0]
          ring
    refine ⟨?_, mR, iR, heq, ?_⟩
    · intro z
      dsimp [R]
      positivity
    · rw [heq]
      positivity
end BRKWorkspace
