import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Tactic
-- immutable workspace ws_e19e821061574e4ba6f54b9728e73ab0
open Lean Elab Command
run_cmd do
  let raw : String := "(∀ f : SchwartzMap ℝ ℂ,\nlet p : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ f\nlet fh : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ f\nlet ph : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ p\nlet M : ℝ → ℂ := fun xi => ((2*Real.pi*xi:ℝ):ℂ)*fh xi\nlet n2 : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal\n(∀ xi : ℝ,ph xi=Complex.I*M xi) ∧\nMeasureTheory.MemLp M 2 MeasureTheory.volume ∧\nMeasureTheory.Integrable (fun xi : ℝ => ‖M xi‖^2) ∧\nMeasureTheory.Integrable (fun xi : ℝ => ‖ph xi‖^2) ∧\n(∫ xi : ℝ,‖ph xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) ∧\n(∫ xi : ℝ,‖M xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) ∧\n(∫ xi : ℝ,‖fh xi‖^2)=(∫ z : ℝ,‖f z‖^2) ∧\nn2 M=n2 p ∧ n2 fh=n2 f\n) →\n(∀ v : SchwartzMap ℝ ℂ,deriv v 0=0 → ∀ k : ℝ,\nlet p : ℝ → ℂ := deriv v\nlet a : ℝ → ℂ := deriv p\nlet G : ℝ → ℂ := fun r => p r / (r:ℂ)\nlet A : ℝ → ℂ := fun r => a r+G r-(k^2:ℂ)*v r\nlet L : ℝ → ℂ := fun r => a r+3*G r-(k^2:ℂ)*v r\nlet m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))\nlet radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)\nlet n2 : (ℝ → ℂ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 radial).toReal\nlet sq : ℂ → ℝ := fun x : ℂ => ‖x‖^2\n(MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (L r)) (Set.Ioi (0:ℝ)) ∧\nMeasureTheory.IntegrableOn (fun r : ℝ => r*sq (A r)) (Set.Ioi (0:ℝ)) ∧\nMeasureTheory.IntegrableOn (fun r : ℝ => r*sq (G r)) (Set.Ioi (0:ℝ)) ∧\nMeasureTheory.MemLp L 2 radial ∧ MeasureTheory.MemLp A 2 radial ∧ MeasureTheory.MemLp G 2 radial ∧\n(∫ r in Set.Ioi (0:ℝ),r*sq (L r))=(∫ r in Set.Ioi (0:ℝ),r*sq (A r))+8*(∫ r in Set.Ioi (0:ℝ),r*sq (G r))+2*k^2*sq (v 0) ∧\nn2 L^2=n2 A^2+8*n2 G^2+2*k^2*sq (v 0) ∧\n8*n2 G^2≤n2 L^2 ∧ n2 G≤n2 L/Real.sqrt 8 ∧\n2*k^2*sq (v 0)≤n2 L^2 ∧ ‖(k:ℂ)*v 0‖≤n2 L/Real.sqrt 2\n) ∧\n∀ r : ℝ,0≤r →\n3*k^2*sq (v r)≤n2 L^2 ∧\n‖(k:ℂ)*v r‖≤n2 L/Real.sqrt 3 ∧ ‖(k:ℂ)*v r‖≤n2 L/Real.sqrt 2\n) →\n∀ (U H : ℝ → SchwartzMap ℝ ℂ) (q : ℝ → SchwartzMap ℝ ℂ),\nlet omega : ℝ → ℝ := fun xi => 2*Real.pi*xi\nlet fh : ℝ → SchwartzMap ℝ ℂ := fun r => SchwartzMap.fourierTransformCLM ℂ (H r)\nlet L : ℝ → ℝ → ℂ := fun xi r => deriv (deriv (q xi)) r+3*(deriv (q xi) r/(r:ℂ))-((omega xi)^2:ℂ)*q xi r\nlet m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))\nlet radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet HP : ℝ×ℝ → ℂ := fun x => H x.1 x.2\nlet HS : ℝ×ℝ → ℂ := fun x => fh x.1 x.2\nlet V : ℝ → ℝ → ℂ := fun r z => deriv (U r) z\nlet n2 : (ℝ×ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 mu).toReal\nlet nz : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal\n(∀ r xi : ℝ,q xi r=SchwartzMap.fourierTransformCLM ℂ (U r) xi) →\n(∀ xi : ℝ,deriv (q xi) 0=0) →\n(∀ r : ℝ,0<r → ∀ xi : ℝ,fh r xi=L xi r) →\nMeasurable HP → Measurable HS → MeasureTheory.MemLp HP 2 mu →\nMeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HS x‖^2) mu ∧\nMeasureTheory.MemLp HS 2 mu ∧\n(∫ x : ℝ×ℝ,‖HS x‖^2 ∂mu)=(∫ x : ℝ×ℝ,‖HP x‖^2 ∂mu) ∧\nn2 HS=n2 HP ∧\n∀ r : ℝ,0≤r → MeasureTheory.MemLp (V r) 2 MeasureTheory.volume ∧\n3*nz (V r)^2≤n2 HP^2 ∧\nnz (V r)≤n2 HP/Real.sqrt 3 ∧ nz (V r)≤n2 HP/Real.sqrt 2\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((∀ f : SchwartzMap ℝ ℂ,
let p : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ f
let fh : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ f
let ph : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ p
let M : ℝ → ℂ := fun xi => ((2*Real.pi*xi:ℝ):ℂ)*fh xi
let n2 : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal
(∀ xi : ℝ,ph xi=Complex.I*M xi) ∧
MeasureTheory.MemLp M 2 MeasureTheory.volume ∧
MeasureTheory.Integrable (fun xi : ℝ => ‖M xi‖^2) ∧
MeasureTheory.Integrable (fun xi : ℝ => ‖ph xi‖^2) ∧
(∫ xi : ℝ,‖ph xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) ∧
(∫ xi : ℝ,‖M xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) ∧
(∫ xi : ℝ,‖fh xi‖^2)=(∫ z : ℝ,‖f z‖^2) ∧
n2 M=n2 p ∧ n2 fh=n2 f
) →
(∀ v : SchwartzMap ℝ ℂ,deriv v 0=0 → ∀ k : ℝ,
let p : ℝ → ℂ := deriv v
let a : ℝ → ℂ := deriv p
let G : ℝ → ℂ := fun r => p r / (r:ℂ)
let A : ℝ → ℂ := fun r => a r+G r-(k^2:ℂ)*v r
let L : ℝ → ℂ := fun r => a r+3*G r-(k^2:ℂ)*v r
let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
let n2 : (ℝ → ℂ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 radial).toReal
let sq : ℂ → ℝ := fun x : ℂ => ‖x‖^2
(MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (L r)) (Set.Ioi (0:ℝ)) ∧
MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (A r)) (Set.Ioi (0:ℝ)) ∧
MeasureTheory.IntegrableOn (fun r : ℝ => r*sq (G r)) (Set.Ioi (0:ℝ)) ∧
MeasureTheory.MemLp L 2 radial ∧ MeasureTheory.MemLp A 2 radial ∧ MeasureTheory.MemLp G 2 radial ∧
(∫ r in Set.Ioi (0:ℝ),r*sq (L r))=(∫ r in Set.Ioi (0:ℝ),r*sq (A r))+8*(∫ r in Set.Ioi (0:ℝ),r*sq (G r))+2*k^2*sq (v 0) ∧
n2 L^2=n2 A^2+8*n2 G^2+2*k^2*sq (v 0) ∧
8*n2 G^2≤n2 L^2 ∧ n2 G≤n2 L/Real.sqrt 8 ∧
2*k^2*sq (v 0)≤n2 L^2 ∧ ‖(k:ℂ)*v 0‖≤n2 L/Real.sqrt 2
) ∧
∀ r : ℝ,0≤r →
3*k^2*sq (v r)≤n2 L^2 ∧
‖(k:ℂ)*v r‖≤n2 L/Real.sqrt 3 ∧ ‖(k:ℂ)*v r‖≤n2 L/Real.sqrt 2
) →
∀ (U H : ℝ → SchwartzMap ℝ ℂ) (q : ℝ → SchwartzMap ℝ ℂ),
let omega : ℝ → ℝ := fun xi => 2*Real.pi*xi
let fh : ℝ → SchwartzMap ℝ ℂ := fun r => SchwartzMap.fourierTransformCLM ℂ (H r)
let L : ℝ → ℝ → ℂ := fun xi r => deriv (deriv (q xi)) r+3*(deriv (q xi) r/(r:ℂ))-((omega xi)^2:ℂ)*q xi r
let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
let radial : MeasureTheory.Measure ℝ := m0.withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let HP : ℝ×ℝ → ℂ := fun x => H x.1 x.2
let HS : ℝ×ℝ → ℂ := fun x => fh x.1 x.2
let V : ℝ → ℝ → ℂ := fun r z => deriv (U r) z
let n2 : (ℝ×ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 mu).toReal
let nz : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal
(∀ r xi : ℝ,q xi r=SchwartzMap.fourierTransformCLM ℂ (U r) xi) →
(∀ xi : ℝ,deriv (q xi) 0=0) →
(∀ r : ℝ,0<r → ∀ xi : ℝ,fh r xi=L xi r) →
Measurable HP → Measurable HS → MeasureTheory.MemLp HP 2 mu →
MeasureTheory.Integrable (fun x : ℝ×ℝ => ‖HS x‖^2) mu ∧
MeasureTheory.MemLp HS 2 mu ∧
(∫ x : ℝ×ℝ,‖HS x‖^2 ∂mu)=(∫ x : ℝ×ℝ,‖HP x‖^2 ∂mu) ∧
n2 HS=n2 HP ∧
∀ r : ℝ,0≤r → MeasureTheory.MemLp (V r) 2 MeasureTheory.volume ∧
3*nz (V r)^2≤n2 HP^2 ∧
nz (V r)≤n2 HP/Real.sqrt 3 ∧ nz (V r)≤n2 HP/Real.sqrt 2
)
end BRKWorkspace
