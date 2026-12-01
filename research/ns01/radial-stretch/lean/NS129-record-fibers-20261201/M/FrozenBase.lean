import Lean
import Mathlib.Basic.ENNReal.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
-- immutable workspace ws_ce6c0e7b55d04537ba14d50b2ad91966
open Lean Elab Command
run_cmd do
  let raw : String := "∀ X R : Type, ∀ record : X → R, ∀ c : X → ℝ,\nlet risk : (R → ℝ) → ENNReal := fun G => ⨆ u : X, ENNReal.ofReal |c u-G (record u)|\n(∀ x y : X, record x=record y →\n ENNReal.ofReal (|c x-c y|/2) ≤ ⨅ G : R → ℝ, risk G) ∧\n(∀ B : ℝ, (∀ u : X, |c u| ≤ B) →\n (⨅ G : R → ℝ, risk G) ≤ ENNReal.ofReal B) ∧\n(∀ x y : X, record x=record y → c y= -c x →\n ENNReal.ofReal |c x| ≤ ⨅ G : R → ℝ, risk G) ∧\n(∀ x y : X, record x=record y → |c y| ≤ |c x|/2 →\n ENNReal.ofReal (|c x|/4) ≤\n  ⨅ G : R → ℝ, ⨆ u : X, ENNReal.ofReal (abs (abs (c u)-G (record u))))\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ X R : Type, ∀ record : X → R, ∀ c : X → ℝ,
let risk : (R → ℝ) → ENNReal := fun G => ⨆ u : X, ENNReal.ofReal |c u-G (record u)|
(∀ x y : X, record x=record y →
 ENNReal.ofReal (|c x-c y|/2) ≤ ⨅ G : R → ℝ, risk G) ∧
(∀ B : ℝ, (∀ u : X, |c u| ≤ B) →
 (⨅ G : R → ℝ, risk G) ≤ ENNReal.ofReal B) ∧
(∀ x y : X, record x=record y → c y= -c x →
 ENNReal.ofReal |c x| ≤ ⨅ G : R → ℝ, risk G) ∧
(∀ x y : X, record x=record y → |c y| ≤ |c x|/2 →
 ENNReal.ofReal (|c x|/4) ≤
  ⨅ G : R → ℝ, ⨆ u : X, ENNReal.ofReal (abs (abs (c u)-G (record u))))
)
end BRKWorkspace
