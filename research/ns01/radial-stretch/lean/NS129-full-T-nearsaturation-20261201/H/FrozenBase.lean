import Lean
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
-- immutable workspace ws_cd6a56468f9649e78ca95236133c4dd8
open Lean Elab Command
run_cmd do
  let raw : String := "∀ E : Type, ∀ [NormedAddCommGroup E] [InnerProductSpace ℝ E],\n∀ x y : E, ∀ sigma m S Cj Ch CR CT e : ℝ,\n(sigma=1 ∨ sigma=-1) → 0 < m →\n0 ≤ Cj → 0 ≤ Ch → 0 ≤ CR → 0 ≤ CT →\n|‖x‖^2-m*S| ≤ Cj → |‖y‖^2-m*S| ≤ Ch →\n‖x+sigma • y‖^2 ≤ CR → |e| ≤ CT →\nlet S0 : ℝ := max (max 1 (Real.log 4))\n  (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))\nS0 ≤ S →\n|sigma*(e-inner ℝ x y)-m*S| ≤ (Cj+Ch+CR)/2+CT ∧\nm*S/2 ≤ ‖x‖^2 ∧ m*S/2 ≤ ‖y‖^2 ∧\n0 < ‖x‖ ∧ 0 < ‖y‖ ∧\nm*S/2 ≤ sigma*(e-inner ℝ x y) ∧\n(1-CR/(m*S) ≤ |inner ℝ x y|/(‖x‖*‖y‖) ∧\n |inner ℝ x y|/(‖x‖*‖y‖) ≤ 1) ∧\n(∀ eta : ℝ, 0 < eta → CR/(m*eta) ≤ S →\n 1-eta ≤ |inner ℝ x y|/(‖x‖*‖y‖))\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ E : Type, ∀ [NormedAddCommGroup E] [InnerProductSpace ℝ E],
∀ x y : E, ∀ sigma m S Cj Ch CR CT e : ℝ,
(sigma=1 ∨ sigma=-1) → 0 < m →
0 ≤ Cj → 0 ≤ Ch → 0 ≤ CR → 0 ≤ CT →
|‖x‖^2-m*S| ≤ Cj → |‖y‖^2-m*S| ≤ Ch →
‖x+sigma • y‖^2 ≤ CR → |e| ≤ CT →
let S0 : ℝ := max (max 1 (Real.log 4))
  (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))
S0 ≤ S →
|sigma*(e-inner ℝ x y)-m*S| ≤ (Cj+Ch+CR)/2+CT ∧
m*S/2 ≤ ‖x‖^2 ∧ m*S/2 ≤ ‖y‖^2 ∧
0 < ‖x‖ ∧ 0 < ‖y‖ ∧
m*S/2 ≤ sigma*(e-inner ℝ x y) ∧
(1-CR/(m*S) ≤ |inner ℝ x y|/(‖x‖*‖y‖) ∧
 |inner ℝ x y|/(‖x‖*‖y‖) ≤ 1) ∧
(∀ eta : ℝ, 0 < eta → CR/(m*eta) ≤ S →
 1-eta ≤ |inner ℝ x y|/(‖x‖*‖y‖))
)
end BRKWorkspace
