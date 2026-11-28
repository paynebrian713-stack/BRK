import Lean
import Mathlib.Analysis.InnerProductSpace.Projection.Basic
-- immutable workspace ws_b7a05f1247e94458a566f4a7e0ab38e8
open Lean Elab Command
run_cmd do
  let raw : String := "∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] (K : Submodule ℝ E) [CompleteSpace K] (Q ψ : E), (inner ℝ (Q - K.starProjection Q) ψ = inner ℝ (Q - K.starProjection Q) (ψ - K.starProjection ψ)) ∧ |inner ℝ (Q - K.starProjection Q) ψ| ≤ ‖Q - K.starProjection Q‖ * ‖ψ - K.starProjection ψ‖"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] (K : Submodule ℝ E) [CompleteSpace K] (Q ψ : E), (inner ℝ (Q - K.starProjection Q) ψ = inner ℝ (Q - K.starProjection Q) (ψ - K.starProjection ψ)) ∧ |inner ℝ (Q - K.starProjection Q) ψ| ≤ ‖Q - K.starProjection Q‖ * ‖ψ - K.starProjection ψ‖)
end BRKWorkspace
