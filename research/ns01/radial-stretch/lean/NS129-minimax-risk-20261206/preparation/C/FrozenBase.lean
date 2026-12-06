import Lean
import Mathlib.Basic.ENNReal.Operations
import Mathlib.Tactic
-- immutable workspace ws_fe4fee05b66d4789afbb679152037121
open Lean Elab Command
run_cmd do
  let raw : String := "let X : Type := ℕ×Bool\nlet f : X → ℝ := fun x => if x.2 then 1 else -1\nlet read : X → ℕ := fun x => x.1\nlet risk : (ℕ → ℝ) → ENNReal := fun G => ⨆ x : X,ENNReal.ofReal (|f x-G (read x)|)\nlet raw : (ℕ → ℝ) → ℝ := fun G => ⨆ x : X,|f x-G (read x)|\nlet Gnat : ℕ → ℝ := fun n => (n:ℝ)\n(⨅ G : ℕ → ℝ,risk G)=1 ∧ (⨅ G : ℕ → ℝ,raw G)=0 ∧ risk Gnat=⊤ ∧ raw Gnat=0\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let X : Type := ℕ×Bool
let f : X → ℝ := fun x => if x.2 then 1 else -1
let read : X → ℕ := fun x => x.1
let risk : (ℕ → ℝ) → ENNReal := fun G => ⨆ x : X,ENNReal.ofReal (|f x-G (read x)|)
let raw : (ℕ → ℝ) → ℝ := fun G => ⨆ x : X,|f x-G (read x)|
let Gnat : ℕ → ℝ := fun n => (n:ℝ)
(⨅ G : ℕ → ℝ,risk G)=1 ∧ (⨅ G : ℕ → ℝ,raw G)=0 ∧ risk Gnat=⊤ ∧ raw Gnat=0
)
end BRKWorkspace
