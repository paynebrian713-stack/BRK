import Lean
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
-- immutable workspace ws_ff004316370445e9b744efce6b3202bd
open Lean Elab Command
run_cmd do
  let raw : String := "∀ p q : ℝ → ℝ → ℝ,\nlet pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r\nlet pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z\nlet qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r\nlet qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z\nlet A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z\nlet L5 : ℝ → ℝ → ℝ := fun r z => pr r z+3*p r z/r+qz r z\nlet RF : ℝ → ℝ → ℝ := fun r z => (p r z)^2-(q r z)^2\nlet ZF : ℝ → ℝ → ℝ := fun r z => p r z*q r z\nContinuous (Function.uncurry p) → Continuous (Function.uncurry q) →\nContinuous (Function.uncurry pr) → Continuous (Function.uncurry pz) →\nContinuous (Function.uncurry qr) → Continuous (Function.uncurry qz) →\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) →\n(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) →\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) →\n(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) →\n(∀ r z : ℝ, pz r z=qr r z) →\n(∀ r z : ℝ, r≠0 →\n r*(L5 r z)^2-r*(A3 r z)^2-8*(p r z)^2/r=\n 2*deriv (fun s : ℝ => RF s z) r+4*deriv (ZF r) z) ∧\n(∀ a R ell : ℝ, 0<a → a≤R → 0<ell →\n let mr : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc a R)\n let mz : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc (-ell) ell)\n (∫ x : ℝ×ℝ, x.1*(L5 x.1 x.2)^2-x.1*(A3 x.1 x.2)^2-8*(p x.1 x.2)^2/x.1 ∂(mr.prod mz))=\n 2*(∫ z in (-ell)..ell, RF R z-RF a z)+\n 4*(∫ r in a..R, ZF r ell-ZF r (-ell)))\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ p q : ℝ → ℝ → ℝ,
let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
let A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z
let L5 : ℝ → ℝ → ℝ := fun r z => pr r z+3*p r z/r+qz r z
let RF : ℝ → ℝ → ℝ := fun r z => (p r z)^2-(q r z)^2
let ZF : ℝ → ℝ → ℝ := fun r z => p r z*q r z
Continuous (Function.uncurry p) → Continuous (Function.uncurry q) →
Continuous (Function.uncurry pr) → Continuous (Function.uncurry pz) →
Continuous (Function.uncurry qr) → Continuous (Function.uncurry qz) →
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) →
(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) →
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) →
(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) →
(∀ r z : ℝ, pz r z=qr r z) →
(∀ r z : ℝ, r≠0 →
 r*(L5 r z)^2-r*(A3 r z)^2-8*(p r z)^2/r=
 2*deriv (fun s : ℝ => RF s z) r+4*deriv (ZF r) z) ∧
(∀ a R ell : ℝ, 0<a → a≤R → 0<ell →
 let mr : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc a R)
 let mz : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc (-ell) ell)
 (∫ x : ℝ×ℝ, x.1*(L5 x.1 x.2)^2-x.1*(A3 x.1 x.2)^2-8*(p x.1 x.2)^2/x.1 ∂(mr.prod mz))=
 2*(∫ z in (-ell)..ell, RF R z-RF a z)+
 4*(∫ r in a..R, ZF r ell-ZF r (-ell)))
)
end BRKWorkspace
