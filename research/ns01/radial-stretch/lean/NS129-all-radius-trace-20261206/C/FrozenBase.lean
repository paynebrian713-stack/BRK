import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic
-- immutable workspace ws_185fa841699147e9bcaf862a1501177d
open Lean Elab Command
run_cmd do
  let raw : String := "∀ v : SchwartzMap ℝ ℂ,deriv v 0=0 → ∀ k : ℝ,\nlet p : ℝ → ℂ := deriv v\nlet a : ℝ → ℂ := deriv p\nlet G : ℝ → ℂ := fun r => p r / (r:ℂ)\nlet A : ℝ → ℂ := fun r => a r+G r-(k^2:ℂ)*v r\nlet L : ℝ → ℂ := fun r => a r+3*G r-(k^2:ℂ)*v r\nlet m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))\nlet radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)\nlet n2 : (ℝ → ℂ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 radial).toReal\nlet sq : ℂ → ℝ := fun x : ℂ => ‖x‖^2\n(MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (L r)) (Set.Ioi (0:ℝ)) ∧\nMeasureTheory.IntegrableOn (fun r : ℝ => r*sq (A r)) (Set.Ioi (0:ℝ)) ∧\nMeasureTheory.IntegrableOn (fun r : ℝ => r*sq (G r)) (Set.Ioi (0:ℝ)) ∧\nMeasureTheory.MemLp L 2 radial ∧ MeasureTheory.MemLp A 2 radial ∧ MeasureTheory.MemLp G 2 radial ∧\n(∫ r in Set.Ioi (0:ℝ),r*sq (L r))=(∫ r in Set.Ioi (0:ℝ),r*sq (A r))+8*(∫ r in Set.Ioi (0:ℝ),r*sq (G r))+2*k^2*sq (v 0) ∧\nn2 L^2=n2 A^2+8*n2 G^2+2*k^2*sq (v 0) ∧\n8*n2 G^2≤n2 L^2 ∧ n2 G≤n2 L/Real.sqrt 8 ∧\n2*k^2*sq (v 0)≤n2 L^2 ∧ ‖(k:ℂ)*v 0‖≤n2 L/Real.sqrt 2\n) ∧\n∀ r : ℝ,0≤r →\n3*k^2*sq (v r)≤n2 L^2 ∧\n‖(k:ℂ)*v r‖≤n2 L/Real.sqrt 3 ∧ ‖(k:ℂ)*v r‖≤n2 L/Real.sqrt 2\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ v : SchwartzMap ℝ ℂ,deriv v 0=0 → ∀ k : ℝ,
let p : ℝ → ℂ := deriv v
let a : ℝ → ℂ := deriv p
let G : ℝ → ℂ := fun r => p r / (r:ℂ)
let A : ℝ → ℂ := fun r => a r+G r-(k^2:ℂ)*v r
let L : ℝ → ℂ := fun r => a r+3*G r-(k^2:ℂ)*v r
let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
let n2 : (ℝ → ℂ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 radial).toReal
let sq : ℂ → ℝ := fun x : ℂ => ‖x‖^2
(MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (L r)) (Set.Ioi (0:ℝ)) ∧
MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (A r)) (Set.Ioi (0:ℝ)) ∧
MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (G r)) (Set.Ioi (0:ℝ)) ∧
MeasureTheory.MemLp L 2 radial ∧ MeasureTheory.MemLp A 2 radial ∧ MeasureTheory.MemLp G 2 radial ∧
(∫ r in Set.Ioi (0:ℝ),r*sq (L r))=(∫ r in Set.Ioi (0:ℝ),r*sq (A r))+8*(∫ r in Set.Ioi (0:ℝ),r*sq (G r))+2*k^2*sq (v 0) ∧
n2 L^2=n2 A^2+8*n2 G^2+2*k^2*sq (v 0) ∧
8*n2 G^2≤n2 L^2 ∧ n2 G≤n2 L/Real.sqrt 8 ∧
2*k^2*sq (v 0)≤n2 L^2 ∧ ‖(k:ℂ)*v 0‖≤n2 L/Real.sqrt 2
) ∧
∀ r : ℝ,0≤r →
3*k^2*sq (v r)≤n2 L^2 ∧
‖(k:ℂ)*v r‖≤n2 L/Real.sqrt 3 ∧ ‖(k:ℂ)*v r‖≤n2 L/Real.sqrt 2
)
end BRKWorkspace
