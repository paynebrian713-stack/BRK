import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_29b6e4dd56fb43cdb22b0a3d5414e665
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r\nlet q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r\nlet pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z\nlet qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r\nlet qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nContDiff ℝ N (Function.uncurry U) ∧\nContDiff ℝ N (Function.uncurry p) ∧ ContDiff ℝ N (Function.uncurry q) ∧\nContDiff ℝ N (Function.uncurry pr) ∧ ContDiff ℝ N (Function.uncurry pz) ∧\nContDiff ℝ N (Function.uncurry qr) ∧ ContDiff ℝ N (Function.uncurry qz) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) ∧\n(∀ r z : ℝ, pz r z=qr r z) ∧ (∀ z : ℝ, p 0 z=0) ∧\n(∀ r z : ℝ, 2≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0) ∧\n(∀ r z : ℝ, 0<r → L5 U r z=deriv (Omega r) z)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
 iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
ContDiff ℝ N (Function.uncurry U) ∧
ContDiff ℝ N (Function.uncurry p) ∧ ContDiff ℝ N (Function.uncurry q) ∧
ContDiff ℝ N (Function.uncurry pr) ∧ ContDiff ℝ N (Function.uncurry pz) ∧
ContDiff ℝ N (Function.uncurry qr) ∧ ContDiff ℝ N (Function.uncurry qz) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) ∧
(∀ r z : ℝ, pz r z=qr r z) ∧ (∀ z : ℝ, p 0 z=0) ∧
(∀ r z : ℝ, 2≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0) ∧
(∀ r z : ℝ, 0<r → L5 U r z=deriv (Omega r) z)
)
end BRKWorkspace
