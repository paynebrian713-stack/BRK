import Lean
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
-- immutable workspace ws_321f6f508c2d40f2aee71c0fa3b096a6
open Lean Elab Command
run_cmd do
  let raw : String := "∀ mu : MeasureTheory.Measure (ℝ×ℝ), ∀ a b c : (ℝ×ℝ) → ℝ,\nMeasureTheory.MemLp a 2 mu → MeasureTheory.MemLp b 2 mu → MeasureTheory.MemLp c 2 mu →\n∀ P V : ℝ → (ℝ×ℝ) → ℝ,\n(∀ L : ℝ, MeasureTheory.AEStronglyMeasurable (P L) mu) →\n(∀ L : ℝ, MeasureTheory.AEStronglyMeasurable (V L) mu) →\n∀ M : ℝ, 0≤M →\n(∀ L : ℝ, ∀ᵐ x ∂mu, |P L x|≤M ∧ |V L x|≤M) →\n(∀ᵐ x ∂mu, Filter.Tendsto (fun L : ℝ => P L x) Filter.atTop (nhds 0) ∧\n Filter.Tendsto (fun L : ℝ => V L x) Filter.atTop (nhds 0)) →\nlet t1 : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*b x*P L x\nlet t2 : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*c x*V L x\nlet tt : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*(b x*P L x-c x*V L x)\nlet qi : ℝ → (ℝ×ℝ) → ℝ := fun L x => (a x*V L x)^2\nlet qr : ℝ → ℝ → (ℝ×ℝ) → ℝ := fun R L x => if x.1<R then qi L x else 0\nlet DT : (ℝ×ℝ) → ℝ := fun x => M*(|a x*b x| + |a x*c x|)\nlet DQ : (ℝ×ℝ) → ℝ := fun x => M^2*(a x)^2\nMeasureTheory.Integrable DT mu ∧ MeasureTheory.Integrable DQ mu ∧\n(∀ L : ℝ, MeasureTheory.Integrable (t1 L) mu ∧ MeasureTheory.Integrable (t2 L) mu ∧\n MeasureTheory.Integrable (tt L) mu ∧ MeasureTheory.Integrable (qi L) mu ∧\n (∀ᵐ x ∂mu, |t1 L x| + |t2 L x|≤DT x ∧ |tt L x|≤DT x ∧ |qi L x|≤DQ x)) ∧\nFilter.Tendsto (fun L : ℝ => ∫ x,tt L x ∂mu) Filter.atTop (nhds 0) ∧\nFilter.Tendsto (fun L : ℝ => ∫ x,qi L x ∂mu) Filter.atTop (nhds 0) ∧\n(∀ L R : ℝ, MeasureTheory.Integrable (qr R L) mu ∧\n 0≤(∫ x,qr R L x ∂mu) ∧ (∫ x,qr R L x ∂mu)≤(∫ x,qi L x ∂mu)) ∧\n(∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →\n |∫ x,tt L x ∂mu| <eta ∧ ∀ R : ℝ,(∫ x,qr R L x ∂mu)<eta)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ mu : MeasureTheory.Measure (ℝ×ℝ), ∀ a b c : (ℝ×ℝ) → ℝ,
MeasureTheory.MemLp a 2 mu → MeasureTheory.MemLp b 2 mu → MeasureTheory.MemLp c 2 mu →
∀ P V : ℝ → (ℝ×ℝ) → ℝ,
(∀ L : ℝ, MeasureTheory.AEStronglyMeasurable (P L) mu) →
(∀ L : ℝ, MeasureTheory.AEStronglyMeasurable (V L) mu) →
∀ M : ℝ, 0≤M →
(∀ L : ℝ, ∀ᵐ x ∂mu, |P L x|≤M ∧ |V L x|≤M) →
(∀ᵐ x ∂mu, Filter.Tendsto (fun L : ℝ => P L x) Filter.atTop (nhds 0) ∧
 Filter.Tendsto (fun L : ℝ => V L x) Filter.atTop (nhds 0)) →
let t1 : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*b x*P L x
let t2 : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*c x*V L x
let tt : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*(b x*P L x-c x*V L x)
let qi : ℝ → (ℝ×ℝ) → ℝ := fun L x => (a x*V L x)^2
let qr : ℝ → ℝ → (ℝ×ℝ) → ℝ := fun R L x => if x.1<R then qi L x else 0
let DT : (ℝ×ℝ) → ℝ := fun x => M*(|a x*b x| + |a x*c x|)
let DQ : (ℝ×ℝ) → ℝ := fun x => M^2*(a x)^2
MeasureTheory.Integrable DT mu ∧ MeasureTheory.Integrable DQ mu ∧
(∀ L : ℝ, MeasureTheory.Integrable (t1 L) mu ∧ MeasureTheory.Integrable (t2 L) mu ∧
 MeasureTheory.Integrable (tt L) mu ∧ MeasureTheory.Integrable (qi L) mu ∧
 (∀ᵐ x ∂mu, |t1 L x| + |t2 L x|≤DT x ∧ |tt L x|≤DT x ∧ |qi L x|≤DQ x)) ∧
Filter.Tendsto (fun L : ℝ => ∫ x,tt L x ∂mu) Filter.atTop (nhds 0) ∧
Filter.Tendsto (fun L : ℝ => ∫ x,qi L x ∂mu) Filter.atTop (nhds 0) ∧
(∀ L R : ℝ, MeasureTheory.Integrable (qr R L) mu ∧
 0≤(∫ x,qr R L x ∂mu) ∧ (∫ x,qr R L x ∂mu)≤(∫ x,qi L x ∂mu)) ∧
(∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →
 |∫ x,tt L x ∂mu| <eta ∧ ∀ R : ℝ,(∫ x,qr R L x ∂mu)<eta)
)
end BRKWorkspace
