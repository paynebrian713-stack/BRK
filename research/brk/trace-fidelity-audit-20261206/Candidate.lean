import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro X Old New
    constructor
    · intro inherit y hy
      exact inherit Old (fun x hx => hx) y hy
    · intro subset P oldP y hy
      exact oldP y (subset y hy)
  · intro X Y Old New R P Q lift preserve witness
    cases witness with
    | intro x hx =>
      cases lift x hx.1 hx.2 with
      | intro y hy =>
        exact ⟨y, hy.1, preserve x y hy.2 hx.2⟩
  · intro H X Y Z A0 A1 A2 R01 R12 match01 match12 h z hz
    cases match12 h z hz with
    | intro y hy =>
      cases match01 h y hy.1 with
      | intro x hx =>
        exact ⟨x, y, hx.1, hy.1, hx.2, hy.2⟩
  · dsimp only
    intro s
    cases s with
    | mk a b =>
      cases a <;> cases b <;> decide
end BRKWorkspace
