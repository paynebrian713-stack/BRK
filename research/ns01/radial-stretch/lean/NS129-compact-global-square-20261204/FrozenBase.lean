import Lean
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
-- immutable workspace ws_56638bdac4ce4aed959c32ca616add6e
open Lean Elab Command
run_cmd do
  let raw : String := "∀ p q : ℝ → ℝ → ℝ,\nlet pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r\nlet pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z\nlet qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r\nlet qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z\n∀ R : ℝ, ∀ W : ℝ → ℝ, 0<R → (∀ z : ℝ, 0≤W z) →\nMeasureTheory.MemLp W 2 MeasureTheory.volume →\nContinuous (Function.uncurry p) → Continuous (Function.uncurry q) →\nContinuous (Function.uncurry pr) → Continuous (Function.uncurry pz) →\nContinuous (Function.uncurry qr) → Continuous (Function.uncurry qz) →\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) →\n(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) →\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) →\n(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) →\n(∀ r z : ℝ, pz r z=qr r z) → (∀ z : ℝ, p 0 z=0) →\n(∀ r z : ℝ, R≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0) →\n(∀ r ∈ Set.Icc 0 R, ∀ z : ℝ,\n |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧ |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z) →\nlet A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z\nlet L5 : ℝ → ℝ → ℝ := fun r z => pr r z+3*p r z/r+qz r z\nlet FL : (ℝ×ℝ) → ℝ := fun x => x.1*(L5 x.1 x.2)^2\nlet FA : (ℝ×ℝ) → ℝ := fun x => x.1*(A3 x.1 x.2)^2\nlet FC : (ℝ×ℝ) → ℝ := fun x => (p x.1 x.2)^2/x.1\nlet mr : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc 0 R)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := mr.prod MeasureTheory.volume\nlet Lsq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FL (r,z)\nlet Asq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FA (r,z)\nlet Csq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FC (r,z)\nlet Tr : ℝ := ∫ z : ℝ, (q 0 z)^2\nMeasureTheory.Integrable FL mu ∧ MeasureTheory.Integrable FA mu ∧\nMeasureTheory.Integrable FC mu ∧ MeasureTheory.Integrable (fun z : ℝ => (q 0 z)^2) ∧\nLsq=Asq+8*Csq+2*Tr ∧ 0≤Asq ∧ 0≤Csq ∧ 0≤Tr ∧ 8*Csq≤Lsq\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ p q : ℝ → ℝ → ℝ,
let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
∀ R : ℝ, ∀ W : ℝ → ℝ, 0<R → (∀ z : ℝ, 0≤W z) →
MeasureTheory.MemLp W 2 MeasureTheory.volume →
Continuous (Function.uncurry p) → Continuous (Function.uncurry q) →
Continuous (Function.uncurry pr) → Continuous (Function.uncurry pz) →
Continuous (Function.uncurry qr) → Continuous (Function.uncurry qz) →
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) →
(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) →
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) →
(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) →
(∀ r z : ℝ, pz r z=qr r z) → (∀ z : ℝ, p 0 z=0) →
(∀ r z : ℝ, R≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0) →
(∀ r ∈ Set.Icc 0 R, ∀ z : ℝ,
 |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧ |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z) →
let A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z
let L5 : ℝ → ℝ → ℝ := fun r z => pr r z+3*p r z/r+qz r z
let FL : (ℝ×ℝ) → ℝ := fun x => x.1*(L5 x.1 x.2)^2
let FA : (ℝ×ℝ) → ℝ := fun x => x.1*(A3 x.1 x.2)^2
let FC : (ℝ×ℝ) → ℝ := fun x => (p x.1 x.2)^2/x.1
let mr : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc 0 R)
let mu : MeasureTheory.Measure (ℝ×ℝ) := mr.prod MeasureTheory.volume
let Lsq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FL (r,z)
let Asq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FA (r,z)
let Csq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FC (r,z)
let Tr : ℝ := ∫ z : ℝ, (q 0 z)^2
MeasureTheory.Integrable FL mu ∧ MeasureTheory.Integrable FA mu ∧
MeasureTheory.Integrable FC mu ∧ MeasureTheory.Integrable (fun z : ℝ => (q 0 z)^2) ∧
Lsq=Asq+8*Csq+2*Tr ∧ 0≤Asq ∧ 0≤Csq ∧ 0≤Tr ∧ 8*Csq≤Lsq
)
end BRKWorkspace
