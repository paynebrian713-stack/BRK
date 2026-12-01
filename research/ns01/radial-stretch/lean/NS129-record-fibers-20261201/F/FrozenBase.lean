import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Haar.Unique
-- immutable workspace ws_1366338dc41542ddab971ff38f4ee7b2
open Lean Elab Command
run_cmd do
  let raw : String := "let phase : ℝ → ℝ → ℂ := fun k z => Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)\nlet FT : (ℝ → ℝ) → ℝ → ℂ := fun f k =>\n (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, phase k z*(f z:ℂ))\n∀ f : ℝ → ℝ, MeasureTheory.Integrable f MeasureTheory.volume →\n(∀ k : ℝ, FT (fun z => f (-z)) k=FT f (-k) ∧\n FT (fun z => f (-z)) k=(starRingEnd ℂ) (FT f k) ∧\n ‖FT (fun z => f (-z)) k‖=‖FT f k‖) ∧\n(∀ L k : ℝ, FT (fun z => f (z-L)) k=phase k L*FT f k ∧\n ‖FT (fun z => f (z-L)) k‖=‖FT f k‖)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let phase : ℝ → ℝ → ℂ := fun k z => Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)
let FT : (ℝ → ℝ) → ℝ → ℂ := fun f k =>
 (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, phase k z*(f z:ℂ))
∀ f : ℝ → ℝ, MeasureTheory.Integrable f MeasureTheory.volume →
(∀ k : ℝ, FT (fun z => f (-z)) k=FT f (-k) ∧
 FT (fun z => f (-z)) k=(starRingEnd ℂ) (FT f k) ∧
 ‖FT (fun z => f (-z)) k‖=‖FT f k‖) ∧
(∀ L k : ℝ, FT (fun z => f (z-L)) k=phase k L*FT f k ∧
 ‖FT (fun z => f (z-L)) k‖=‖FT f k‖)
)
end BRKWorkspace
