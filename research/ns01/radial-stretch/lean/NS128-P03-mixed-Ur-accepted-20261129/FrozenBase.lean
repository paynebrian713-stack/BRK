import Lean
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_dc8c3b99009c42f398eaf528756ff2ce
open Lean Elab Command
run_cmd do
  let raw : String := "let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet B : ℝ → ℝ → ℝ := fun s z => deriv (q s) z\nlet Q : ℝ → ℝ → ℝ := fun s z => deriv (fun t : ℝ => B t z) s\nlet R : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(12*(1+z^2)+8*(1+z^2)^3)\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (Y r) z\n(∀ s z : ℝ, deriv (fun t : ℝ => deriv (fun x : ℝ => q x t) s) z = Q s z) ∧\n(∀ z : ℝ, Q 0 z = 0) ∧\n(∀ s z : ℝ, |s| ≤ (1/2:ℝ) →\n |deriv (fun t : ℝ => Q t z) s| ≤ R z ∧ |Q s z| ≤ |s| *R z) ∧\n(∀ r z : ℝ, deriv (fun t : ℝ => U t z) r =\n -((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*Q (r*Real.cos θ) z))) ∧\n(∀ r z : ℝ, 0 ≤ r → r ≤ (1/2:ℝ) → |deriv (fun t : ℝ => U t z) r| ≤ r*R z)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
let B : ℝ → ℝ → ℝ := fun s z => deriv (q s) z
let Q : ℝ → ℝ → ℝ := fun s z => deriv (fun t : ℝ => B t z) s
let R : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(12*(1+z^2)+8*(1+z^2)^3)
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let U : ℝ → ℝ → ℝ := fun r z => -deriv (Y r) z
(∀ s z : ℝ, deriv (fun t : ℝ => deriv (fun x : ℝ => q x t) s) z = Q s z) ∧
(∀ z : ℝ, Q 0 z = 0) ∧
(∀ s z : ℝ, |s| ≤ (1/2:ℝ) →
 |deriv (fun t : ℝ => Q t z) s| ≤ R z ∧ |Q s z| ≤ |s| *R z) ∧
(∀ r z : ℝ, deriv (fun t : ℝ => U t z) r =
 -((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*Q (r*Real.cos θ) z))) ∧
(∀ r z : ℝ, 0 ≤ r → r ≤ (1/2:ℝ) → |deriv (fun t : ℝ => U t z) r| ≤ r*R z))
end BRKWorkspace
