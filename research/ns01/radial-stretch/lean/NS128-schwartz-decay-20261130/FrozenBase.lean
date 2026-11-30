import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.ContDiff.Polynomial
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
-- immutable workspace ws_f02760ab1870445fa6127afdd08ac616
open Lean Elab Command
run_cmd do
  let raw : String := "let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet P : ℕ → Polynomial ℂ := Nat.rec 1 (fun _ A => A.derivative+Polynomial.C 2*Polynomial.X*A)\nlet D : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j s z =>\n iteratedDeriv i (fun t : ℝ => iteratedDeriv j (q t) z) s\n(∀ i j : ℕ, ∀ s z : ℝ,\n D i j s z = (Complex.I^j*(P (i+j)).eval ((s:ℂ)+(z:ℂ)*Complex.I)*\n   Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re ∧\n iteratedDeriv j (fun t : ℝ => iteratedDeriv i (fun u : ℝ => q u t) s) z = D i j s z) ∧\n(∀ i j k : ℕ, ∀ R : ℝ, 0 ≤ R → ∃ C : ℝ, 0 < C ∧\n ∀ s z : ℝ, |s| ≤ R →\n (1+|z|)^k*|D i j s z| ≤ C*Real.exp (-(z^2)/2)) ∧\n(∀ i : ℕ, ∀ s : ℝ, ∃ f : SchwartzMap ℝ ℝ,\n ∀ z : ℝ, f z = iteratedDeriv i (fun t : ℝ => q t z) s)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
let P : ℕ → Polynomial ℂ := Nat.rec 1 (fun _ A => A.derivative+Polynomial.C 2*Polynomial.X*A)
let D : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j s z =>
 iteratedDeriv i (fun t : ℝ => iteratedDeriv j (q t) z) s
(∀ i j : ℕ, ∀ s z : ℝ,
 D i j s z = (Complex.I^j*(P (i+j)).eval ((s:ℂ)+(z:ℂ)*Complex.I)*
   Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re ∧
 iteratedDeriv j (fun t : ℝ => iteratedDeriv i (fun u : ℝ => q u t) s) z = D i j s z) ∧
(∀ i j k : ℕ, ∀ R : ℝ, 0 ≤ R → ∃ C : ℝ, 0 < C ∧
 ∀ s z : ℝ, |s| ≤ R →
 (1+|z|)^k*|D i j s z| ≤ C*Real.exp (-(z^2)/2)) ∧
(∀ i : ℕ, ∀ s : ℝ, ∃ f : SchwartzMap ℝ ℝ,
 ∀ z : ℝ, f z = iteratedDeriv i (fun t : ℝ => q t z) s)
)
end BRKWorkspace
