import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.Deriv.Shift
-- immutable workspace ws_ceeb198befe64981b3248316b0044af3
open Lean Elab Command
run_cmd do
  let raw : String := "let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z\nlet jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r\nlet jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z\n(∀ rho : ℝ → ℝ,\n let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\n let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\n let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\n ∀ r z : ℝ, y r (-z)=y r z ∧ U r (-z)= -U r z ∧\n V r (-z)=V r z ∧ deriv (fun t : ℝ => U t (-z)) r= -deriv (fun t : ℝ => U t z) r) ∧\n(∀ F : ℝ → ℝ → ℝ,\n (∀ r z : ℝ, J (fun r z => F r (-z)) r z= -J F r (-z) ∧\n jr (fun r z => F r (-z)) r z= -jr F r (-z) ∧\n jz (fun r z => F r (-z)) r z=jz F r (-z)) ∧\n (∀ L r z : ℝ, J (fun r z => F r (z-L)) r z=J F r (z-L) ∧\n jr (fun r z => F r (z-L)) r z=jr F r (z-L) ∧\n jz (fun r z => F r (z-L)) r z=jz F r (z-L)) ∧\n (∀ r : ℝ, Set.range (fun z : ℝ => |r^2*F r (-z)|)=Set.range (fun z : ℝ => |r^2*F r z|)) ∧\n (∀ L r : ℝ, Set.range (fun z : ℝ => |r^2*F r (z-L)|)=Set.range (fun z : ℝ => |r^2*F r z|)))\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
(∀ rho : ℝ → ℝ,
 let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
 let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
 let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
 ∀ r z : ℝ, y r (-z)=y r z ∧ U r (-z)= -U r z ∧
 V r (-z)=V r z ∧ deriv (fun t : ℝ => U t (-z)) r= -deriv (fun t : ℝ => U t z) r) ∧
(∀ F : ℝ → ℝ → ℝ,
 (∀ r z : ℝ, J (fun r z => F r (-z)) r z= -J F r (-z) ∧
 jr (fun r z => F r (-z)) r z= -jr F r (-z) ∧
 jz (fun r z => F r (-z)) r z=jz F r (-z)) ∧
 (∀ L r z : ℝ, J (fun r z => F r (z-L)) r z=J F r (z-L) ∧
 jr (fun r z => F r (z-L)) r z=jr F r (z-L) ∧
 jz (fun r z => F r (z-L)) r z=jz F r (z-L)) ∧
 (∀ r : ℝ, Set.range (fun z : ℝ => |r^2*F r (-z)|)=Set.range (fun z : ℝ => |r^2*F r z|)) ∧
 (∀ L r : ℝ, Set.range (fun z : ℝ => |r^2*F r (z-L)|)=Set.range (fun z : ℝ => |r^2*F r z|)))
)
end BRKWorkspace
