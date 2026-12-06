import Lean
-- immutable workspace ws_5668785d7b1849da84a27c19e5af5613
open Lean Elab Command
run_cmd do
  let raw : String := "( (∀ (X : Type) (Old New : X → Prop),\n    (∀ P : X → Prop, (∀ x, Old x → P x) → ∀ x, New x → P x) ↔\n    (∀ x, New x → Old x)) ∧\n  (∀ (X Y : Type) (Old : X → Prop) (New : Y → Prop)\n      (R : X → Y → Prop) (P : X → Prop) (Q : Y → Prop),\n    (∀ x, Old x → P x → ∃ y, New y ∧ R x y) →\n    (∀ x y, R x y → P x → Q y) →\n    (∃ x, Old x ∧ P x) → ∃ y, New y ∧ Q y) ∧\n  (∀ (H X Y Z : Type) (A0 : H → X → Prop) (A1 : H → Y → Prop)\n      (A2 : H → Z → Prop) (R01 : H → X → Y → Prop) (R12 : H → Y → Z → Prop),\n    (∀ h y, A1 h y → ∃ x, A0 h x ∧ R01 h x y) →\n    (∀ h z, A2 h z → ∃ y, A1 h y ∧ R12 h y z) →\n    ∀ h z, A2 h z → ∃ x y, A0 h x ∧ A1 h y ∧ R01 h x y ∧ R12 h y z) ∧\n  (let ruleA : Bool × Bool → Bool × Bool := fun s => (s.2, s.2)\n   let ruleB : Bool × Bool → Bool × Bool := fun s => (!s.2, s.2)\n   ∀ s : Bool × Bool,\n     (ruleA (ruleA s)).1 = (ruleA s).1 ∧\n     (ruleB (ruleB s)).1 = (ruleB s).1 ∧\n     (ruleB (ruleA s)).1 ≠ (ruleA s).1))"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (( (∀ (X : Type) (Old New : X → Prop),
    (∀ P : X → Prop, (∀ x, Old x → P x) → ∀ x, New x → P x) ↔
    (∀ x, New x → Old x)) ∧
  (∀ (X Y : Type) (Old : X → Prop) (New : Y → Prop)
      (R : X → Y → Prop) (P : X → Prop) (Q : Y → Prop),
    (∀ x, Old x → P x → ∃ y, New y ∧ R x y) →
    (∀ x y, R x y → P x → Q y) →
    (∃ x, Old x ∧ P x) → ∃ y, New y ∧ Q y) ∧
  (∀ (H X Y Z : Type) (A0 : H → X → Prop) (A1 : H → Y → Prop)
      (A2 : H → Z → Prop) (R01 : H → X → Y → Prop) (R12 : H → Y → Z → Prop),
    (∀ h y, A1 h y → ∃ x, A0 h x ∧ R01 h x y) →
    (∀ h z, A2 h z → ∃ y, A1 h y ∧ R12 h y z) →
    ∀ h z, A2 h z → ∃ x y, A0 h x ∧ A1 h y ∧ R01 h x y ∧ R12 h y z) ∧
  (let ruleA : Bool × Bool → Bool × Bool := fun s => (s.2, s.2)
   let ruleB : Bool × Bool → Bool × Bool := fun s => (!s.2, s.2)
   ∀ s : Bool × Bool,
     (ruleA (ruleA s)).1 = (ruleA s).1 ∧
     (ruleB (ruleB s)).1 = (ruleB s).1 ∧
     (ruleB (ruleA s)).1 ≠ (ruleA s).1)))
end BRKWorkspace
