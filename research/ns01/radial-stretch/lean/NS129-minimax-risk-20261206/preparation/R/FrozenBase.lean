import Lean
import Mathlib.Basic.ENNReal.Operations
import Mathlib.Tactic
-- immutable workspace ws_446b7bacfbc0415480ee2122fb2a5a52
open Lean Elab Command
run_cmd do
  let raw : String := "∀ X Y : Type, Nonempty X → ∀ f : X → ℝ,∀ read : X → Y,\nlet risk : (Y → ℝ) → ENNReal := fun G => ⨆ x : X,ENNReal.ofReal (|f x-G (read x)|)\nlet mm : ENNReal := ⨅ G : Y → ℝ,risk G\nlet clip : ℝ → ℝ → ℝ := fun B g => max (-B) (min B g)\nlet Pred : ℝ → Type := fun B => {G : Y → ℝ // ∀ y,|G y|≤B}\nlet rm : ℝ → ℝ := fun B => ⨅ G : Pred B,⨆ x : X,|f x-G.val (read x)|\n(∀ ell : ℝ,∀ x0 x1 : X,\n (∀ G : Y → ℝ,ell≤max (|f x0-G (read x0)|) (|f x1-G (read x1)|)) → ENNReal.ofReal ell≤mm) ∧\n(∀ B : ℝ,0≤B → (∀ x : X,|f x|≤B) →\n (∀ G : Y → ℝ,(∀ y : Y,|clip B (G y)|≤B) ∧ (∀ x : X,|f x-clip B (G (read x))|≤|f x-G (read x)|)) ∧\n mm=(⨅ G : Pred B,risk G.val) ∧\n mm≤ENNReal.ofReal B ∧ mm≠⊤ ∧ 0≤rm B ∧ rm B≤B ∧\n ENNReal.ofReal (rm B)=mm ∧ mm.toReal=rm B ∧\n (∀ ell : ℝ,ENNReal.ofReal ell≤mm → ell≤rm B))\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ X Y : Type, Nonempty X → ∀ f : X → ℝ,∀ read : X → Y,
let risk : (Y → ℝ) → ENNReal := fun G => ⨆ x : X,ENNReal.ofReal (|f x-G (read x)|)
let mm : ENNReal := ⨅ G : Y → ℝ,risk G
let clip : ℝ → ℝ → ℝ := fun B g => max (-B) (min B g)
let Pred : ℝ → Type := fun B => {G : Y → ℝ // ∀ y,|G y|≤B}
let rm : ℝ → ℝ := fun B => ⨅ G : Pred B,⨆ x : X,|f x-G.val (read x)|
(∀ ell : ℝ,∀ x0 x1 : X,
 (∀ G : Y → ℝ,ell≤max (|f x0-G (read x0)|) (|f x1-G (read x1)|)) → ENNReal.ofReal ell≤mm) ∧
(∀ B : ℝ,0≤B → (∀ x : X,|f x|≤B) →
 (∀ G : Y → ℝ,(∀ y : Y,|clip B (G y)|≤B) ∧ (∀ x : X,|f x-clip B (G (read x))|≤|f x-G (read x)|)) ∧
 mm=(⨅ G : Pred B,risk G.val) ∧
 mm≤ENNReal.ofReal B ∧ mm≠⊤ ∧ 0≤rm B ∧ rm B≤B ∧
 ENNReal.ofReal (rm B)=mm ∧ mm.toReal=rm B ∧
 (∀ ell : ℝ,ENNReal.ofReal ell≤mm → ell≤rm B))
)
end BRKWorkspace
