import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro E _ _ x o a b q c hxc hoa
  simp only [norm_add_sq_real, inner_add_right, inner_add_left, hxc, hoa] <;> ring
end BRKWorkspace
