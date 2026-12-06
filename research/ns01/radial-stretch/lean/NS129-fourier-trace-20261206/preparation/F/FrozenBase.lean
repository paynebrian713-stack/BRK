import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Tactic
-- immutable workspace ws_2b7811b984ca4c1db3fc76e34fd2990f
open Lean Elab Command
run_cmd do
  let raw : String := "∀ f : SchwartzMap ℝ ℂ,\nlet p : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ f\nlet fh : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ f\nlet ph : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ p\nlet M : ℝ → ℂ := fun xi => ((2*Real.pi*xi:ℝ):ℂ)*fh xi\nlet n2 : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal\n(∀ xi : ℝ,ph xi=Complex.I*M xi) ∧\nMeasureTheory.MemLp M 2 MeasureTheory.volume ∧\nMeasureTheory.Integrable (fun xi : ℝ => ‖M xi‖^2) ∧\nMeasureTheory.Integrable (fun xi : ℝ => ‖ph xi‖^2) ∧\n(∫ xi : ℝ,‖ph xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) ∧\n(∫ xi : ℝ,‖M xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) ∧\n(∫ xi : ℝ,‖fh xi‖^2)=(∫ z : ℝ,‖f z‖^2) ∧\nn2 M=n2 p ∧ n2 fh=n2 f\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ f : SchwartzMap ℝ ℂ,
let p : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ f
let fh : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ f
let ph : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ p
let M : ℝ → ℂ := fun xi => ((2*Real.pi*xi:ℝ):ℂ)*fh xi
let n2 : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal
(∀ xi : ℝ,ph xi=Complex.I*M xi) ∧
MeasureTheory.MemLp M 2 MeasureTheory.volume ∧
MeasureTheory.Integrable (fun xi : ℝ => ‖M xi‖^2) ∧
MeasureTheory.Integrable (fun xi : ℝ => ‖ph xi‖^2) ∧
(∫ xi : ℝ,‖ph xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) ∧
(∫ xi : ℝ,‖M xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) ∧
(∫ xi : ℝ,‖fh xi‖^2)=(∫ z : ℝ,‖f z‖^2) ∧
n2 M=n2 p ∧ n2 fh=n2 f
)
end BRKWorkspace
