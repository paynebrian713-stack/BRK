import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

noncomputable section
namespace BRKSwirlPotential

-- f2z = r*chi_rz is the external primitive derivative bridge.
theorem local_source_pressure_cancellation (r f2z crz hrz : ℝ)
    (hr : r ≠ 0) (hprimitive : f2z = r*crz) :
    f2z/r^2-(crz+hrz)/r = -hrz/r := by
  rw [hprimitive]
  field_simp
  ring

-- Does not prove Tonelli or the primitive's concrete mass identity.
theorem independent_mass_budget (mass swirl_energy E : ℝ)
    (hm : mass = swirl_energy/2) (he : swirl_energy ≤ 2*E) :
    mass ≤ E := by linarith

theorem gaussian_source_nonzero (v : ℝ) (hv : 0 < v) (hv1 : v ≤ 1) :
    -6*v^6+2*v^8 < 0 := by
  have hs : v^2 ≤ 1 := by nlinarith [mul_nonneg hv.le (sub_nonneg.mpr hv1)]
  calc
    -6*v^6+2*v^8 = (2*v^6)*(v^2-3) := by ring
    _ < 0 := mul_neg_of_pos_of_neg (mul_pos (by norm_num) (pow_pos hv 6)) (by linarith)

-- Algebra of the second time jet of f^2*V^2 at V=0. Differentiation/integration
-- of actual fields remains an external analytic bridge.
theorem product_second_jet (f ft ftt V Vt Vtt : ℝ) (hV : V = 0) :
    2*ft^2*V^2+2*f*ftt*V^2+8*f*ft*V*Vt+2*f^2*Vt^2+2*f^2*V*Vtt =
      2*f^2*Vt^2 := by
  subst V
  ring

#print axioms local_source_pressure_cancellation
#print axioms independent_mass_budget
#print axioms gaussian_source_nonzero
#print axioms product_second_jet
end BRKSwirlPotential
