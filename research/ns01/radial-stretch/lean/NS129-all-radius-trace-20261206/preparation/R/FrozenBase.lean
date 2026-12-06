import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic
-- immutable workspace ws_01166fbd745549058e728ec26349d3a1
open Lean Elab Command
run_cmd do
  let raw : String := "∀ v : SchwartzMap ℝ ℝ,deriv v 0=0 → ∀ k : ℝ,\nlet p : ℝ → ℝ := deriv v\nlet a : ℝ → ℝ := deriv p\nlet G : ℝ → ℝ := fun r => p r / (r:ℝ)\nlet A : ℝ → ℝ := fun r => a r+G r-(k^2:ℝ)*v r\nlet L : ℝ → ℝ := fun r => a r+3*G r-(k^2:ℝ)*v r\nlet m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))\nlet radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)\nlet n2 : (ℝ → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 radial).toReal\nlet sq : ℝ → ℝ := fun x : ℝ => x^2\n(MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (L r)) (Set.Ioi (0:ℝ)) ∧\nMeasureTheory.IntegrableOn (fun r : ℝ => r*sq (A r)) (Set.Ioi (0:ℝ)) ∧\nMeasureTheory.IntegrableOn (fun r : ℝ => r*sq (G r)) (Set.Ioi (0:ℝ)) ∧\nMeasureTheory.MemLp L 2 radial ∧ MeasureTheory.MemLp A 2 radial ∧ MeasureTheory.MemLp G 2 radial ∧\n(∫ r in Set.Ioi (0:ℝ),r*sq (L r))=(∫ r in Set.Ioi (0:ℝ),r*sq (A r))+8*(∫ r in Set.Ioi (0:ℝ),r*sq (G r))+2*k^2*sq (v 0) ∧\nn2 L^2=n2 A^2+8*n2 G^2+2*k^2*sq (v 0) ∧\n8*n2 G^2≤n2 L^2 ∧ n2 G≤n2 L/Real.sqrt 8 ∧\n2*k^2*sq (v 0)≤n2 L^2 ∧ |k*v 0|≤n2 L/Real.sqrt 2\n) ∧\n(∫ r in Set.Ioi (0:ℝ),r*(A r)^2)=\n(∫ r in Set.Ioi (0:ℝ),r*(a r)^2)+(∫ r in Set.Ioi (0:ℝ),r*(G r)^2)+\n2*k^2*(∫ r in Set.Ioi (0:ℝ),r*(p r)^2)+k^4*(∫ r in Set.Ioi (0:ℝ),r*(v r)^2) ∧\n∀ r : ℝ,0≤r →\n3*k^2*sq (v r)≤n2 L^2 ∧\n|k*v r|≤n2 L/Real.sqrt 3 ∧ |k*v r|≤n2 L/Real.sqrt 2\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ v : SchwartzMap ℝ ℝ,deriv v 0=0 → ∀ k : ℝ,
let p : ℝ → ℝ := deriv v
let a : ℝ → ℝ := deriv p
let G : ℝ → ℝ := fun r => p r / (r:ℝ)
let A : ℝ → ℝ := fun r => a r+G r-(k^2:ℝ)*v r
let L : ℝ → ℝ := fun r => a r+3*G r-(k^2:ℝ)*v r
let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
let n2 : (ℝ → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 radial).toReal
let sq : ℝ → ℝ := fun x : ℝ => x^2
(MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (L r)) (Set.Ioi (0:ℝ)) ∧
MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (A r)) (Set.Ioi (0:ℝ)) ∧
MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (G r)) (Set.Ioi (0:ℝ)) ∧
MeasureTheory.MemLp L 2 radial ∧ MeasureTheory.MemLp A 2 radial ∧ MeasureTheory.MemLp G 2 radial ∧
(∫ r in Set.Ioi (0:ℝ),r*sq (L r))=(∫ r in Set.Ioi (0:ℝ),r*sq (A r))+8*(∫ r in Set.Ioi (0:ℝ),r*sq (G r))+2*k^2*sq (v 0) ∧
n2 L^2=n2 A^2+8*n2 G^2+2*k^2*sq (v 0) ∧
8*n2 G^2≤n2 L^2 ∧ n2 G≤n2 L/Real.sqrt 8 ∧
2*k^2*sq (v 0)≤n2 L^2 ∧ |k*v 0|≤n2 L/Real.sqrt 2
) ∧
(∫ r in Set.Ioi (0:ℝ),r*(A r)^2)=
(∫ r in Set.Ioi (0:ℝ),r*(a r)^2)+(∫ r in Set.Ioi (0:ℝ),r*(G r)^2)+
2*k^2*(∫ r in Set.Ioi (0:ℝ),r*(p r)^2)+k^4*(∫ r in Set.Ioi (0:ℝ),r*(v r)^2) ∧
∀ r : ℝ,0≤r →
3*k^2*sq (v r)≤n2 L^2 ∧
|k*v r|≤n2 L/Real.sqrt 3 ∧ |k*v r|≤n2 L/Real.sqrt 2
)
end BRKWorkspace
