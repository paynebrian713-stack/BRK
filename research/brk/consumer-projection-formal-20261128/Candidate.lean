import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro E _ _ K _ Q ψ
  have horth : inner ℝ (Q - K.starProjection Q) (K.starProjection ψ) = 0 :=
    Submodule.starProjection_inner_eq_zero (K := K) Q (K.starProjection ψ)
      (Submodule.starProjection_apply_mem K ψ)
  have hEq : inner ℝ (Q - K.starProjection Q) ψ =
      inner ℝ (Q - K.starProjection Q) (ψ - K.starProjection ψ) := by
    rw [inner_sub_right, horth, sub_zero]
  constructor
  · exact hEq
  · rw [hEq]
    exact abs_real_inner_le_norm _ _
end BRKWorkspace
