import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Linarith

noncomputable section
namespace BRKPressureJet

-- Concrete pressure construction and parity are analytic bridges, not defined here.
theorem reversal_pair_sum (visc nonlinear : ℝ) :
    (visc+nonlinear)+(visc-nonlinear)=2*visc := by ring

theorem positive_member_of_reversal_pair (visc nonlinear : ℝ) (hv : 0 < visc) :
    0 < visc+nonlinear ∨ 0 < visc-nonlinear := by
  by_cases h : 0 < visc+nonlinear
  · exact Or.inl h
  · right
    have hn := le_of_not_gt h
    linarith

#print axioms reversal_pair_sum
#print axioms positive_member_of_reversal_pair
end BRKPressureJet
