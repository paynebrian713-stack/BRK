import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

noncomputable section
namespace BRKOverlapEvolution

-- Concrete PDE differentiation and incompressibility are external bridges.
theorem explicit_stretch_cancellation (r U Ur V : ℝ) :
    -2*U*V-(r*V)*Ur-(-2*U-r*Ur)*V = 0 := by ring

theorem diffusion_cross_identity (f V fr fz Vr Vz : ℝ) :
    (V*fr+f*Vr)^2+(V*fz+f*Vz)^2 =
      V^2*(fr^2+fz^2)+f^2*(Vr^2+Vz^2)+2*f*V*(fr*Vr+fz*Vz) := by ring

-- x is L^2; this polynomial determines the whole-space viscous rate.
theorem rate_polynomial_identity (x : ℝ) :
    2*((x-19/2)*(4*x^2-4*x+11)-8*x^2+4*x) =
      8*x^3-100*x^2+106*x-209 := by ring

-- E=exp(4) is an analytic instantiation; the proof below assumes E>=13.
theorem finite_radius_rate_positive (E : ℝ) (hE : 13 ≤ E) :
    0 < 8655-74347/E := by
  have hp : 0 < E := by linarith
  have h : 74347/E < (8655 : ℝ) := (div_lt_iff₀ hp).2 (by nlinarith)
  linarith

#print axioms explicit_stretch_cancellation
#print axioms diffusion_cross_identity
#print axioms rate_polynomial_identity
#print axioms finite_radius_rate_positive
end BRKOverlapEvolution
