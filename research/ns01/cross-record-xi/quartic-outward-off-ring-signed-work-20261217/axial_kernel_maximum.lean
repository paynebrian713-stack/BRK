import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

namespace BRKOffRing

theorem axial_kernel_maximum : ∀ (a b : ℝ), 0 < a → 0 ≤ b → (3125 * a ^ 4 * b ≤ 256 * (a + b) ^ 5) ∧ (3125 * a ^ 4 * b = 256 * (a + b) ^ 5 ↔ a = 4 * b) := by
  intro a b ha hb
  let P : ℝ := 16 * b ^ 3 + 88 * a * b ^ 2 + 203 * a ^ 2 * b + 256 * a ^ 3
  have hP : 0 < P := by
    dsimp [P]
    positivity
  have hf : 256 * (a + b) ^ 5 - 3125 * a ^ 4 * b = (4 * b - a) ^ 2 * P := by
    dsimp [P]
    ring
  have hn := mul_nonneg (sq_nonneg (4 * b - a)) hP.le
  constructor
  · linarith only [hf, hn]
  · constructor
    · intro h
      have hz : (4 * b - a) ^ 2 * P = 0 := by linarith only [h, hf]
      have hs := (mul_eq_zero.mp hz).resolve_right hP.ne'
      have hlin : 4 * b - a = 0 := by simpa using hs
      linarith only [hlin]
    · intro h
      subst a
      ring

end BRKOffRing
