import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
-- immutable workspace ws_37d520ff2817400081e29802440c4479
open Lean Elab Command
run_cmd do
  let raw : String := "(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r\nlet q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r\nlet pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z\nlet qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r\nlet qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nContDiff ℝ N (Function.uncurry U) ∧\nContDiff ℝ N (Function.uncurry p) ∧ ContDiff ℝ N (Function.uncurry q) ∧\nContDiff ℝ N (Function.uncurry pr) ∧ ContDiff ℝ N (Function.uncurry pz) ∧\nContDiff ℝ N (Function.uncurry qr) ∧ ContDiff ℝ N (Function.uncurry qz) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) ∧\n(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) ∧\n(∀ r z : ℝ, pz r z=qr r z) ∧ (∀ z : ℝ, p 0 z=0) ∧\n(∀ r z : ℝ, 2≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0) ∧\n(∀ r z : ℝ, 0<r → L5 U r z=deriv (Omega r) z)\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r\nlet q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r\nlet pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z\nlet qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r\nlet qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z\n∃ C : ℝ, 1≤C ∧\nlet W : ℝ → ℝ := fun z => 2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))\n(∀ z : ℝ, 0≤W z) ∧ MeasureTheory.MemLp W 2 MeasureTheory.volume ∧\n(∀ r ∈ Set.Icc (0:ℝ) 2, ∀ z : ℝ,\n |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧\n |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z)\n) →\n(∀ p q : ℝ → ℝ → ℝ,\nlet pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r\nlet pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z\nlet qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r\nlet qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z\n∀ R : ℝ, ∀ W : ℝ → ℝ, 0<R → (∀ z : ℝ, 0≤W z) →\nMeasureTheory.MemLp W 2 MeasureTheory.volume →\nContinuous (Function.uncurry p) → Continuous (Function.uncurry q) →\nContinuous (Function.uncurry pr) → Continuous (Function.uncurry pz) →\nContinuous (Function.uncurry qr) → Continuous (Function.uncurry qz) →\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) →\n(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) →\n(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) →\n(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) →\n(∀ r z : ℝ, pz r z=qr r z) → (∀ z : ℝ, p 0 z=0) →\n(∀ r z : ℝ, R≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0) →\n(∀ r ∈ Set.Icc 0 R, ∀ z : ℝ,\n |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧ |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z) →\nlet A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z\nlet L5 : ℝ → ℝ → ℝ := fun r z => pr r z+3*p r z/r+qz r z\nlet FL : (ℝ×ℝ) → ℝ := fun x => x.1*(L5 x.1 x.2)^2\nlet FA : (ℝ×ℝ) → ℝ := fun x => x.1*(A3 x.1 x.2)^2\nlet FC : (ℝ×ℝ) → ℝ := fun x => (p x.1 x.2)^2/x.1\nlet mr : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc 0 R)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := mr.prod MeasureTheory.volume\nlet Lsq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FL (r,z)\nlet Asq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FA (r,z)\nlet Csq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FC (r,z)\nlet Tr : ℝ := ∫ z : ℝ, (q 0 z)^2\nMeasureTheory.Integrable FL mu ∧ MeasureTheory.Integrable FA mu ∧\nMeasureTheory.Integrable FC mu ∧ MeasureTheory.Integrable (fun z : ℝ => (q 0 z)^2) ∧\nLsq=Asq+8*Csq+2*Tr ∧ 0≤Asq ∧ 0≤Csq ∧ 0≤Tr ∧ 8*Csq≤Lsq ∧\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet phys : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 phys).toReal\nlet LL : (ℝ×ℝ) → ℝ := Function.uncurry L5\nlet AA : (ℝ×ℝ) → ℝ := Function.uncurry A3\nlet CC : (ℝ×ℝ) → ℝ := fun x => p x.1 x.2/x.1\nMeasureTheory.MemLp LL 2 phys ∧ MeasureTheory.MemLp AA 2 phys ∧ MeasureTheory.MemLp CC 2 phys ∧\nn2 LL^2=Lsq ∧ n2 AA^2=Asq ∧ n2 CC^2=Csq ∧\nn2 LL^2=n2 AA^2+8*n2 CC^2+2*Tr ∧\n8*n2 CC^2≤n2 LL^2 ∧ n2 CC≤n2 LL/Real.sqrt 8\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r\nlet q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r\nlet pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z\nlet qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r\nlet qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet phys : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 phys).toReal\nlet Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2\nlet AA : (ℝ×ℝ) → ℝ := Function.uncurry A3\nlet CC : (ℝ×ℝ) → ℝ := fun x => p x.1 x.2/x.1\nlet Tr : ℝ := ∫ z : ℝ, (q 0 z)^2\n((fun x : ℝ×ℝ => L5 U x.1 x.2)=ᵐ[phys] Oz) ∧\nMeasureTheory.MemLp Oz 2 phys ∧ MeasureTheory.MemLp AA 2 phys ∧ MeasureTheory.MemLp CC 2 phys ∧\nMeasureTheory.Integrable (fun z : ℝ => (q 0 z)^2) ∧ 0≤Tr ∧\nn2 Oz^2=n2 AA^2+8*n2 CC^2+2*Tr ∧\n8*n2 CC^2≤n2 Oz^2 ∧ n2 CC≤n2 Oz/Real.sqrt 8\n)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
 iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
ContDiff ℝ N (Function.uncurry U) ∧
ContDiff ℝ N (Function.uncurry p) ∧ ContDiff ℝ N (Function.uncurry q) ∧
ContDiff ℝ N (Function.uncurry pr) ∧ ContDiff ℝ N (Function.uncurry pz) ∧
ContDiff ℝ N (Function.uncurry qr) ∧ ContDiff ℝ N (Function.uncurry qz) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) ∧
(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) ∧
(∀ r z : ℝ, pz r z=qr r z) ∧ (∀ z : ℝ, p 0 z=0) ∧
(∀ r z : ℝ, 2≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0) ∧
(∀ r z : ℝ, 0<r → L5 U r z=deriv (Omega r) z)
) →
(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
∃ C : ℝ, 1≤C ∧
let W : ℝ → ℝ := fun z => 2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))
(∀ z : ℝ, 0≤W z) ∧ MeasureTheory.MemLp W 2 MeasureTheory.volume ∧
(∀ r ∈ Set.Icc (0:ℝ) 2, ∀ z : ℝ,
 |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧
 |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z)
) →
(∀ p q : ℝ → ℝ → ℝ,
let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
∀ R : ℝ, ∀ W : ℝ → ℝ, 0<R → (∀ z : ℝ, 0≤W z) →
MeasureTheory.MemLp W 2 MeasureTheory.volume →
Continuous (Function.uncurry p) → Continuous (Function.uncurry q) →
Continuous (Function.uncurry pr) → Continuous (Function.uncurry pz) →
Continuous (Function.uncurry qr) → Continuous (Function.uncurry qz) →
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => p s z) r) →
(∀ r z : ℝ, DifferentiableAt ℝ (p r) z) →
(∀ r z : ℝ, DifferentiableAt ℝ (fun s : ℝ => q s z) r) →
(∀ r z : ℝ, DifferentiableAt ℝ (q r) z) →
(∀ r z : ℝ, pz r z=qr r z) → (∀ z : ℝ, p 0 z=0) →
(∀ r z : ℝ, R≤r → p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0) →
(∀ r ∈ Set.Icc 0 R, ∀ z : ℝ,
 |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧ |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z) →
let A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z
let L5 : ℝ → ℝ → ℝ := fun r z => pr r z+3*p r z/r+qz r z
let FL : (ℝ×ℝ) → ℝ := fun x => x.1*(L5 x.1 x.2)^2
let FA : (ℝ×ℝ) → ℝ := fun x => x.1*(A3 x.1 x.2)^2
let FC : (ℝ×ℝ) → ℝ := fun x => (p x.1 x.2)^2/x.1
let mr : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioc 0 R)
let mu : MeasureTheory.Measure (ℝ×ℝ) := mr.prod MeasureTheory.volume
let Lsq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FL (r,z)
let Asq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FA (r,z)
let Csq : ℝ := ∫ z : ℝ, ∫ r in Set.Ioi (0:ℝ), FC (r,z)
let Tr : ℝ := ∫ z : ℝ, (q 0 z)^2
MeasureTheory.Integrable FL mu ∧ MeasureTheory.Integrable FA mu ∧
MeasureTheory.Integrable FC mu ∧ MeasureTheory.Integrable (fun z : ℝ => (q 0 z)^2) ∧
Lsq=Asq+8*Csq+2*Tr ∧ 0≤Asq ∧ 0≤Csq ∧ 0≤Tr ∧ 8*Csq≤Lsq ∧
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let phys : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 phys).toReal
let LL : (ℝ×ℝ) → ℝ := Function.uncurry L5
let AA : (ℝ×ℝ) → ℝ := Function.uncurry A3
let CC : (ℝ×ℝ) → ℝ := fun x => p x.1 x.2/x.1
MeasureTheory.MemLp LL 2 phys ∧ MeasureTheory.MemLp AA 2 phys ∧ MeasureTheory.MemLp CC 2 phys ∧
n2 LL^2=Lsq ∧ n2 AA^2=Asq ∧ n2 CC^2=Csq ∧
n2 LL^2=n2 AA^2+8*n2 CC^2+2*Tr ∧
8*n2 CC^2≤n2 LL^2 ∧ n2 CC≤n2 LL/Real.sqrt 8
) →
(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
 iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
let A3 : ℝ → ℝ → ℝ := fun r z => pr r z+p r z/r+qz r z
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let phys : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun f => (MeasureTheory.eLpNorm f 2 phys).toReal
let Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2
let AA : (ℝ×ℝ) → ℝ := Function.uncurry A3
let CC : (ℝ×ℝ) → ℝ := fun x => p x.1 x.2/x.1
let Tr : ℝ := ∫ z : ℝ, (q 0 z)^2
((fun x : ℝ×ℝ => L5 U x.1 x.2)=ᵐ[phys] Oz) ∧
MeasureTheory.MemLp Oz 2 phys ∧ MeasureTheory.MemLp AA 2 phys ∧ MeasureTheory.MemLp CC 2 phys ∧
MeasureTheory.Integrable (fun z : ℝ => (q 0 z)^2) ∧ 0≤Tr ∧
n2 Oz^2=n2 AA^2+8*n2 CC^2+2*Tr ∧
8*n2 CC^2≤n2 Oz^2 ∧ n2 CC≤n2 Oz/Real.sqrt 8
))
end BRKWorkspace
