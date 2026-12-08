import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.FDeriv.CompCLM
-- immutable workspace ws_504086e724ba4cc6b6282838baf70408
open Lean Elab Command
run_cmd do
  let raw : String := "let Vec : Type := (ℝ×ℝ)×ℝ\n∀ u : Vec → Vec,\n(∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) →\n(∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=\n (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,\n   (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2)) →\n(∀ a b z : ℝ,deriv (fun t : ℝ => (u ((t,b),z)).1.1) a+\n deriv (fun t : ℝ => (u ((a,t),z)).1.2) b+deriv (fun t : ℝ => (u ((a,b),t)).2) z=0) →\nlet g : ℝ×ℝ → ℝ := fun x => (u ((x.1,0),x.2)).1.1\nlet U : ℝ×ℝ → ℝ := fun x => if x.1=0 then deriv (fun r : ℝ => g (r,x.2)) 0 else g x/x.1\nlet R1 : ℝ×ℝ → ℝ := fun x => fderiv ℝ U x (1,0)\nlet R2 : ℝ×ℝ → ℝ := fun x => fderiv ℝ R1 x (1,0)\nlet Z1 : ℝ×ℝ → ℝ := fun x => fderiv ℝ U x (0,1)\nlet Z2 : ℝ×ℝ → ℝ := fun x => fderiv ℝ Z1 x (0,1)\nlet Q : ℝ×ℝ → ℝ := fun x => if x.1=0 then R2 x else R1 x/x.1\nlet HP : ℝ×ℝ → ℝ := fun x => R2 x+3*Q x+Z2 x\nlet OP : ℝ×ℝ → ℝ := fun x => if x.1=0 then 0 else\n (deriv (fun z : ℝ => (u ((x.1,0),z)).1.1) x.2-\n  deriv (fun r : ℝ => (u ((r,0),x.2)).2) x.1)/x.1\nlet OPz : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => OP (x.1,z)) x.2\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\n∃ vc : SchwartzMap (ℝ×ℝ) ℂ,\nlet CR1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ vc x (1,0)\nlet CR2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ CR1 x (1,0)\nlet CZ1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ vc x (0,1)\nlet CZ2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ CZ1 x (0,1)\nlet CQ : ℝ×ℝ → ℂ := fun x => if x.1=0 then CR2 x else CR1 x/(x.1:ℂ)\nlet HC : ℝ×ℝ → ℂ := fun x => CR2 x+3*CQ x+CZ2 x\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (fun w : ℝ => U (r,w)) z\nlet nz : (ℝ → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 MeasureTheory.volume).toReal\nlet nO : ℝ := (MeasureTheory.eLpNorm OPz 2 mu).toReal\n(∀ x : ℝ×ℝ,vc x=(U x:ℂ)) ∧\n(∀ x a : ℝ×ℝ,fderiv ℝ vc x a=(fderiv ℝ U x a:ℂ)) ∧\n(∀ z : ℝ,CR1 (0,z)=0) ∧\n(∀ x : ℝ×ℝ,CR1 x=(R1 x:ℂ) ∧ CR2 x=(R2 x:ℂ) ∧ CZ1 x=(Z1 x:ℂ) ∧ CZ2 x=(Z2 x:ℂ)) ∧\n(∀ x : ℝ×ℝ,HC x=(HP x:ℂ)) ∧\n(HC=ᵐ[mu] (fun x : ℝ×ℝ => (OPz x:ℂ))) ∧\nMeasureTheory.MemLp HC 2 mu ∧ MeasureTheory.MemLp OPz 2 mu ∧\nMeasureTheory.eLpNorm HC 2 mu=MeasureTheory.eLpNorm OPz 2 mu ∧\n(∀ z : ℝ,HC (0,z)=(4*R2 (0,z)+Z2 (0,z):ℝ)) ∧\n(∀ r : ℝ,MeasureTheory.MemLp (V r) 2 MeasureTheory.volume ∧\n (∀ z : ℝ,V r z=Z1 (r,z) ∧ CZ1 (r,z)=(V r z:ℂ)) ∧\n MeasureTheory.eLpNorm (fun z : ℝ => CZ1 (r,z)) 2 MeasureTheory.volume=\n MeasureTheory.eLpNorm (V r) 2 MeasureTheory.volume)\n"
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
(∀ a b z : ℝ,deriv (fun t : ℝ => (u ((t,b),z)).1.1) a+
 deriv (fun t : ℝ => (u ((a,t),z)).1.2) b+deriv (fun t : ℝ => (u ((a,b),t)).2) z=0) →
let g : ℝ×ℝ → ℝ := fun x => (u ((x.1,0),x.2)).1.1
let U : ℝ×ℝ → ℝ := fun x => if x.1=0 then deriv (fun r : ℝ => g (r,x.2)) 0 else g x/x.1
let R1 : ℝ×ℝ → ℝ := fun x => fderiv ℝ U x (1,0)
let R2 : ℝ×ℝ → ℝ := fun x => fderiv ℝ R1 x (1,0)
let Z1 : ℝ×ℝ → ℝ := fun x => fderiv ℝ U x (0,1)
let Z2 : ℝ×ℝ → ℝ := fun x => fderiv ℝ Z1 x (0,1)
let Q : ℝ×ℝ → ℝ := fun x => if x.1=0 then R2 x else R1 x/x.1
let HP : ℝ×ℝ → ℝ := fun x => R2 x+3*Q x+Z2 x
let OP : ℝ×ℝ → ℝ := fun x => if x.1=0 then 0 else
 (deriv (fun z : ℝ => (u ((x.1,0),z)).1.1) x.2-
  deriv (fun r : ℝ => (u ((r,0),x.2)).2) x.1)/x.1
let OPz : ℝ×ℝ → ℝ := fun x => deriv (fun z : ℝ => OP (x.1,z)) x.2
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
∃ vc : SchwartzMap (ℝ×ℝ) ℂ,
let CR1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ vc x (1,0)
let CR2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ CR1 x (1,0)
let CZ1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ vc x (0,1)
let CZ2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ CZ1 x (0,1)
let CQ : ℝ×ℝ → ℂ := fun x => if x.1=0 then CR2 x else CR1 x/(x.1:ℂ)
let HC : ℝ×ℝ → ℂ := fun x => CR2 x+3*CQ x+CZ2 x
let V : ℝ → ℝ → ℝ := fun r z => deriv (fun w : ℝ => U (r,w)) z
let nz : (ℝ → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 MeasureTheory.volume).toReal
let nO : ℝ := (MeasureTheory.eLpNorm OPz 2 mu).toReal
(∀ x : ℝ×ℝ,vc x=(U x:ℂ)) ∧
(∀ x a : ℝ×ℝ,fderiv ℝ vc x a=(fderiv ℝ U x a:ℂ)) ∧
(∀ z : ℝ,CR1 (0,z)=0) ∧
(∀ x : ℝ×ℝ,CR1 x=(R1 x:ℂ) ∧ CR2 x=(R2 x:ℂ) ∧ CZ1 x=(Z1 x:ℂ) ∧ CZ2 x=(Z2 x:ℂ)) ∧
(∀ x : ℝ×ℝ,HC x=(HP x:ℂ)) ∧
(HC=ᵐ[mu] (fun x : ℝ×ℝ => (OPz x:ℂ))) ∧
MeasureTheory.MemLp HC 2 mu ∧ MeasureTheory.MemLp OPz 2 mu ∧
MeasureTheory.eLpNorm HC 2 mu=MeasureTheory.eLpNorm OPz 2 mu ∧
(∀ z : ℝ,HC (0,z)=(4*R2 (0,z)+Z2 (0,z):ℝ)) ∧
(∀ r : ℝ,MeasureTheory.MemLp (V r) 2 MeasureTheory.volume ∧
 (∀ z : ℝ,V r z=Z1 (r,z) ∧ CZ1 (r,z)=(V r z:ℂ)) ∧
 MeasureTheory.eLpNorm (fun z : ℝ => CZ1 (r,z)) 2 MeasureTheory.volume=
 MeasureTheory.eLpNorm (V r) 2 MeasureTheory.volume)
)
end BRKWorkspace
