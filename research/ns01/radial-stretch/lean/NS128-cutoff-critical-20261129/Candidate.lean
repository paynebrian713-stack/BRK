import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
    intro ρ hρ h0 hout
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
end BRKWorkspace
