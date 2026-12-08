import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic
-- immutable workspace ws_2df0314e4fcf4c76974746359609de38
open Lean Elab Command
run_cmd do
  let raw : String := "let Vec : Type := (ℝ×ℝ)×ℝ\n∀ u : Vec → Vec,\n(∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) →\n(∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=\n (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,\n   (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2)) →\nlet g : ℝ×ℝ → ℝ := fun x => (u ((x.1,0),x.2)).1.1\nlet P : ℝ×ℝ → ℝ := fun x => deriv (fun r : ℝ => g (r,x.2)) x.1\nlet U : ℝ×ℝ → ℝ := fun x => if x.1=0 then P x else g x/x.1\n∃ f v : SchwartzMap (ℝ×ℝ) ℝ,\n(∀ x : ℝ×ℝ,f x=g x) ∧ (∀ x : ℝ×ℝ,v x=U x) ∧\n(∀ r z : ℝ,U (r,z)=fderiv ℝ (fun x : Vec => (u x).1.2) ((r,0),z) ((0,1),0)) ∧\n(∀ r z : ℝ,g (-r,z)= -g (r,z)) ∧ (∀ z : ℝ,g (0,z)=0) ∧\nContDiff ℝ (↑(⊤:ℕ∞)) U ∧\n(∀ r z : ℝ,U (r,z)=∫ t in Set.Icc (0:ℝ) 1,P (t*r,z)) ∧\n(∀ z : ℝ,U (0,z)=deriv (fun r : ℝ => g (r,z)) 0) ∧\n(∀ r z : ℝ,U (-r,z)=U (r,z)) ∧\n(∀ z : ℝ,fderiv ℝ U (0,z) (1,0)=0) ∧\n(∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖U x‖≤C) ∧\n(∀ k n : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖iteratedFDeriv ℝ n U x‖≤C)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let Vec : Type := (ℝ×ℝ)×ℝ
∀ u : Vec → Vec,
(∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) →
(∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
 (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,
   (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2)) →
let g : ℝ×ℝ → ℝ := fun x => (u ((x.1,0),x.2)).1.1
let P : ℝ×ℝ → ℝ := fun x => deriv (fun r : ℝ => g (r,x.2)) x.1
let U : ℝ×ℝ → ℝ := fun x => if x.1=0 then P x else g x/x.1
∃ f v : SchwartzMap (ℝ×ℝ) ℝ,
(∀ x : ℝ×ℝ,f x=g x) ∧ (∀ x : ℝ×ℝ,v x=U x) ∧
(∀ r z : ℝ,U (r,z)=fderiv ℝ (fun x : Vec => (u x).1.2) ((r,0),z) ((0,1),0)) ∧
(∀ r z : ℝ,g (-r,z)= -g (r,z)) ∧ (∀ z : ℝ,g (0,z)=0) ∧
ContDiff ℝ (↑(⊤:ℕ∞)) U ∧
(∀ r z : ℝ,U (r,z)=∫ t in Set.Icc (0:ℝ) 1,P (t*r,z)) ∧
(∀ z : ℝ,U (0,z)=deriv (fun r : ℝ => g (r,z)) 0) ∧
(∀ r z : ℝ,U (-r,z)=U (r,z)) ∧
(∀ z : ℝ,fderiv ℝ U (0,z) (1,0)=0) ∧
(∀ k : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖U x‖≤C) ∧
(∀ k n : ℕ,∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖iteratedFDeriv ℝ n U x‖≤C)
)
end BRKWorkspace
