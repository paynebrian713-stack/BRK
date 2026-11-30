import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
-- immutable workspace ws_48231ffc9e1e4df68ee144dd99d9cd4c
open Lean Elab Command
run_cmd do
  let raw : String := "let a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n  ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n  0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet ee : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => deriv (gg chi d) r+r*ff chi d r\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet r3f (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r^3 * ff chi d r\nlet rf (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * ff chi d r\nlet rg (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * gg chi d r\n\nlet DFGoal (chi : ℝ → ℝ) (C0 C1 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (deriv (ff chi d)) 2 radial,\n    d^4 * (∫ r : ℝ, ((deriv (ff chi d)) r)^2 ∂radial) ≤ 2*C0^2 + (3/16:ℝ)*C1^2\nlet EGoal (chi : ℝ → ℝ) (C1 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (ee chi d) 2 radial,\n    (∫ r : ℝ, ((ee chi d) r)^2 ∂radial) ≤ (3/8:ℝ)*C1^2\nlet R3FGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (r3f chi d) 2 radial,\n    (∫ r : ℝ, ((r3f chi d) r)^2 ∂radial) ≤ C0^2/64\nlet RFGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (rf chi d) 2 radial,\n    d^16 * (∫ r : ℝ, ((rf chi d) r)^2 ∂radial) ≤ C0^2/64\nlet RGGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (rg chi d) 2 radial,\n    (∫ r : ℝ, ((rg chi d) r)^2 ∂radial) ≤ C0^2/8\n\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →\nEGoal chi C1 d ∧ R3FGoal chi C0 d ∧ RFGoal chi C0 d ∧ RGGoal chi C0 d\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
  ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
  0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
let ee : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => deriv (gg chi d) r+r*ff chi d r
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let r3f (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r^3 * ff chi d r
let rf (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * ff chi d r
let rg (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * gg chi d r

let DFGoal (chi : ℝ → ℝ) (C0 C1 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (deriv (ff chi d)) 2 radial,
    d^4 * (∫ r : ℝ, ((deriv (ff chi d)) r)^2 ∂radial) ≤ 2*C0^2 + (3/16:ℝ)*C1^2
let EGoal (chi : ℝ → ℝ) (C1 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (ee chi d) 2 radial,
    (∫ r : ℝ, ((ee chi d) r)^2 ∂radial) ≤ (3/8:ℝ)*C1^2
let R3FGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (r3f chi d) 2 radial,
    (∫ r : ℝ, ((r3f chi d) r)^2 ∂radial) ≤ C0^2/64
let RFGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (rf chi d) 2 radial,
    d^16 * (∫ r : ℝ, ((rf chi d) r)^2 ∂radial) ≤ C0^2/64
let RGGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (rg chi d) 2 radial,
    (∫ r : ℝ, ((rg chi d) r)^2 ∂radial) ≤ C0^2/8

∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
EGoal chi C1 d ∧ R3FGoal chi C0 d ∧ RFGoal chi C0 d ∧ RGGoal chi C0 d
)
end BRKWorkspace
