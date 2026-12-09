import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Topology.Semicontinuity.Basic
import Mathlib.MeasureTheory.Measure.OpenPos
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic
-- immutable workspace ws_3cb43968d8434313ae17bf72867d5606
open Lean Elab Command
run_cmd do
  let raw : String := "∀ sf su : SchwartzMap (ℝ×ℝ) ℝ,\nlet F : ℝ×ℝ → ℝ := sf\nlet U : ℝ×ℝ → ℝ := su\nlet J : ℝ×ℝ → ℝ := fun x => -deriv (fun z : ℝ => F (x.1,z)) x.2\nlet Jr : ℝ×ℝ → ℝ := fun x => deriv (fun r : ℝ => J (r,x.2)) x.1\nlet Jz : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => J (x.1,z)) x.2\nlet Ur : ℝ×ℝ → ℝ := fun x => deriv (fun r : ℝ => U (r,x.2)) x.1\nlet V : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => U (x.1,z)) x.2\nlet q : ℝ×ℝ → ℝ := fun x => Ur x/x.1\nlet Gamma : ℝ×ℝ → ℝ := fun x => x.1^2*F x\nlet m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))\nlet radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet W : ℝ → ℝ := fun r => sSup (Set.range (fun z : ℝ => |r^2*F (r,z)|))\nlet M : ℝ := (MeasureTheory.eLpNorm Gamma ⊤ mu).toReal\nlet n2 : (ℝ×ℝ → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 mu).toReal\nlet lam : ℝ := Real.sqrt (n2 F*n2 J)\nlet p1 : ℝ×ℝ → ℝ := fun x => x.1*F x*Ur x\nlet p2 : ℝ×ℝ → ℝ := fun x => x.1*F x*V x\nlet T1 : ℝ := ∫ x : ℝ×ℝ,p1 x*Jz x ∂mu\nlet T2 : ℝ := ∫ x : ℝ×ℝ,p2 x*Jr x ∂mu\nlet T : ℝ := ∫ x : ℝ×ℝ,x.1*F x*(Jz x*Ur x-Jr x*V x) ∂mu\n∀ eps K O c : ℝ,0<eps → eps≤1 → 1<K → 0≤O → 0≤c →\n(∀ x : ℝ×ℝ,1/2<x.1 → F x=0) → M≤eps → lam≤eps*K →\nMeasureTheory.MemLp q 2 mu → n2 q≤O/Real.sqrt 8 →\n(∀ r : ℝ,0<r → MeasureTheory.MemLp (fun z : ℝ => V (r,z)) 2 MeasureTheory.volume ∧\n (MeasureTheory.eLpNorm (fun z : ℝ => V (r,z)) 2 MeasureTheory.volume).toReal≤c*O) →\nMeasureTheory.MemLp F 2 mu ∧ MeasureTheory.MemLp J 2 mu ∧\nMeasureTheory.MemLp Jr 2 mu ∧ MeasureTheory.MemLp Jz 2 mu ∧\nMeasureTheory.MemLp Gamma ⊤ mu ∧ Measurable W ∧\nMeasureTheory.IntegrableOn (fun r : ℝ => W r^2/r) (Set.Ioc (0:ℝ) 1) ∧\n(∫ r in Set.Ioc (0:ℝ) 1,W r^2/r)≤eps^2*(2+Real.log K) ∧\nMeasureTheory.MemLp p1 2 mu ∧ MeasureTheory.MemLp p2 2 mu ∧\nn2 p1≤eps*O/Real.sqrt 8 ∧\nn2 p2≤eps*c*O*Real.sqrt (2+Real.log K) ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => p1 x*Jz x) mu ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => p2 x*Jr x) mu ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => x.1*F x*(Jz x*Ur x-Jr x*V x)) mu ∧\nT=T1-T2 ∧\n|T1|≤eps*O/Real.sqrt 8*n2 Jz ∧\n|T2|≤eps*c*O*Real.sqrt (2+Real.log K)*n2 Jr ∧\n|T|≤eps*O*(n2 Jz/Real.sqrt 8+c*Real.sqrt (2+Real.log K)*n2 Jr) ∧\n(c=1/Real.sqrt 2 →\n |T|≤eps*(Real.sqrt ((2+Real.log K)/2)*n2 Jr+n2 Jz/Real.sqrt 8)*O)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ sf su : SchwartzMap (ℝ×ℝ) ℝ,
let F : ℝ×ℝ → ℝ := sf
let U : ℝ×ℝ → ℝ := su
let J : ℝ×ℝ → ℝ := fun x => -deriv (fun z : ℝ => F (x.1,z)) x.2
let Jr : ℝ×ℝ → ℝ := fun x => deriv (fun r : ℝ => J (r,x.2)) x.1
let Jz : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => J (x.1,z)) x.2
let Ur : ℝ×ℝ → ℝ := fun x => deriv (fun r : ℝ => U (r,x.2)) x.1
let V : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => U (x.1,z)) x.2
let q : ℝ×ℝ → ℝ := fun x => Ur x/x.1
let Gamma : ℝ×ℝ → ℝ := fun x => x.1^2*F x
let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let W : ℝ → ℝ := fun r => sSup (Set.range (fun z : ℝ => |r^2*F (r,z)|))
let M : ℝ := (MeasureTheory.eLpNorm Gamma ⊤ mu).toReal
let n2 : (ℝ×ℝ → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 mu).toReal
let lam : ℝ := Real.sqrt (n2 F*n2 J)
let p1 : ℝ×ℝ → ℝ := fun x => x.1*F x*Ur x
let p2 : ℝ×ℝ → ℝ := fun x => x.1*F x*V x
let T1 : ℝ := ∫ x : ℝ×ℝ,p1 x*Jz x ∂mu
let T2 : ℝ := ∫ x : ℝ×ℝ,p2 x*Jr x ∂mu
let T : ℝ := ∫ x : ℝ×ℝ,x.1*F x*(Jz x*Ur x-Jr x*V x) ∂mu
∀ eps K O c : ℝ,0<eps → eps≤1 → 1<K → 0≤O → 0≤c →
(∀ x : ℝ×ℝ,1/2<x.1 → F x=0) → M≤eps → lam≤eps*K →
MeasureTheory.MemLp q 2 mu → n2 q≤O/Real.sqrt 8 →
(∀ r : ℝ,0<r → MeasureTheory.MemLp (fun z : ℝ => V (r,z)) 2 MeasureTheory.volume ∧
 (MeasureTheory.eLpNorm (fun z : ℝ => V (r,z)) 2 MeasureTheory.volume).toReal≤c*O) →
MeasureTheory.MemLp F 2 mu ∧ MeasureTheory.MemLp J 2 mu ∧
MeasureTheory.MemLp Jr 2 mu ∧ MeasureTheory.MemLp Jz 2 mu ∧
MeasureTheory.MemLp Gamma ⊤ mu ∧ Measurable W ∧
MeasureTheory.IntegrableOn (fun r : ℝ => W r^2/r) (Set.Ioc (0:ℝ) 1) ∧
(∫ r in Set.Ioc (0:ℝ) 1,W r^2/r)≤eps^2*(2+Real.log K) ∧
MeasureTheory.MemLp p1 2 mu ∧ MeasureTheory.MemLp p2 2 mu ∧
n2 p1≤eps*O/Real.sqrt 8 ∧
n2 p2≤eps*c*O*Real.sqrt (2+Real.log K) ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => p1 x*Jz x) mu ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => p2 x*Jr x) mu ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => x.1*F x*(Jz x*Ur x-Jr x*V x)) mu ∧
T=T1-T2 ∧
|T1|≤eps*O/Real.sqrt 8*n2 Jz ∧
|T2|≤eps*c*O*Real.sqrt (2+Real.log K)*n2 Jr ∧
|T|≤eps*O*(n2 Jz/Real.sqrt 8+c*Real.sqrt (2+Real.log K)*n2 Jr) ∧
(c=1/Real.sqrt 2 →
 |T|≤eps*(Real.sqrt ((2+Real.log K)/2)*n2 Jr+n2 Jz/Real.sqrt 8)*O)
)
end BRKWorkspace
