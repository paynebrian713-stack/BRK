import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Analysis.SpecialFunctions.Log.Basic
-- immutable workspace ws_1e6fa22e5d324abfa5d9efdf8fefde7c
open Lean Elab Command
run_cmd do
  let raw : String := "(∀ X Y : Type, Nonempty X → ∀ f : X → ℝ,∀ read : X → Y,\nlet risk : (Y → ℝ) → ENNReal := fun G => ⨆ x : X,ENNReal.ofReal (|f x-G (read x)|)\nlet mm : ENNReal := ⨅ G : Y → ℝ,risk G\nlet clip : ℝ → ℝ → ℝ := fun B g => max (-B) (min B g)\nlet Pred : ℝ → Type := fun B => {G : Y → ℝ // ∀ y,|G y|≤B}\nlet rm : ℝ → ℝ := fun B => ⨅ G : Pred B,⨆ x : X,|f x-G.val (read x)|\n(∀ ell : ℝ,∀ x0 x1 : X,\n (∀ G : Y → ℝ,ell≤max (|f x0-G (read x0)|) (|f x1-G (read x1)|)) → ENNReal.ofReal ell≤mm) ∧\n(∀ B : ℝ,0≤B → (∀ x : X,|f x|≤B) →\n (∀ G : Y → ℝ,(∀ y : Y,|clip B (G y)|≤B) ∧ (∀ x : X,|f x-clip B (G (read x))|≤|f x-G (read x)|)) ∧\n mm=(⨅ G : Pred B,risk G.val) ∧\n mm≤ENNReal.ofReal B ∧ mm≠⊤ ∧ 0≤rm B ∧ rm B≤B ∧\n ENNReal.ofReal (rm B)=mm ∧ mm.toReal=rm B ∧\n (∀ ell : ℝ,ENNReal.ofReal ell≤mm → ell≤rm B))\n) →\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z\nlet jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r\nlet jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z\nlet R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)\nlet Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)\nlet n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal\nlet FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>\n (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))\nlet W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))\nlet M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal\nlet lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))\nlet Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>\n MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧\n (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)\n∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r\nlet br : ℝ → ℝ → ℝ := fun r z => r*U r z\nlet bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else\n -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+\n   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)\nlet Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z\nlet velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]\nlet energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu\nlet M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)\nlet M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3\nlet N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>\n ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]\nlet Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×\n ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)\nlet Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>\n (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)\nlet T : (ℝ → ℝ → ℝ) → ℝ := fun F =>\n ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu\nlet Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>\n ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu\nlet RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)\nlet PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)\nlet D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz\nlet C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F\nlet Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>\n (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧\n (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧\n M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\n∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →\n(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\nlet O : ℝ := n2 Oz\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet m : ℝ := 3*I0\nlet Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2\nlet KD : ℝ := 647*Real.exp (1/2)*I0\nlet KZ : ℝ := (57/16:ℝ)*I0\nlet KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)\nlet CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)\nlet E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2\nlet Cj : ℝ := Bf*I0+m*E2\nlet E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2\nlet Z : ℝ := (7/4:ℝ)*I0\nlet KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0\nlet Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB\nlet Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)\nlet CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)\nlet CT : ℝ := 2*C0*CJz*O/Real.sqrt 8\nlet S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))\nlet CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)\nlet CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)\nlet CL : ℝ := Real.sqrt (CF*CJ)\nlet c0 : ℝ := (2*C0)⁻¹\nlet Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))\nlet K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))\nlet csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))\nlet Rad : ℝ → ℝ → ℝ := fun x y => Real.sqrt (x^2+y^2)\nlet Fc : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ℝ := fun F x => F (Rad x.1.1 x.1.2) x.2\nlet Oc : ((ℝ×ℝ)×ℝ) → ℝ := fun x => Omega (Rad x.1.1 x.1.2) x.2\nlet Cart : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ((ℝ×ℝ)×ℝ) := fun F x =>\n ((-x.1.1*deriv (y (Rad x.1.1 x.1.2)) x.2-x.1.2*Fc F x,\n   -x.1.2*deriv (y (Rad x.1.1 x.1.2)) x.2+x.1.1*Fc F x),\n  2*y (Rad x.1.1 x.1.2) x.2+Rad x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (Rad x.1.1 x.1.2))\nlet u1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.1\nlet u2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.2\nlet u3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).2\nlet curl1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u3 F a t z) b-deriv (u2 F a b) z\nlet curl2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (u1 F a b) z-deriv (fun t : ℝ => u3 F t b z) a\nlet curl3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u2 F t b z) a-deriv (fun t : ℝ => u1 F a t z) b\nlet Geo : (ℝ → ℝ → ℝ) → Prop := fun F =>\n (∃ su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ), ∀ x, su x=Cart F x) ∧\n (∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ, ∀ x, so x=Oc x) ∧\n (∀ a b z : ℝ,deriv (fun t : ℝ => u1 F t b z) a+deriv (fun t : ℝ => u2 F a t z) b+deriv (u3 F a b) z=0) ∧\n (∀ a b z : ℝ,0<Rad a b → (a*curl2 F a b z-b*curl1 F a b z)/(Rad a b)^2=Oc ((a,b),z)) ∧\n (tsupport (Fc F) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)}) ∧\n (tsupport Oc ⊆ {x | 1≤Rad x.1.1 x.1.2 ∧ Rad x.1.1 x.1.2≤2}) ∧\n (∀ z : ℝ,Oc ((0,0),z)=0 ∧ curl1 F 0 0 z=0 ∧ curl2 F 0 0 z=0 ∧ curl3 F 0 0 z=2*F 0 z) ∧\n (∀ a b z theta : ℝ,Cart F ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=\n  (((Cart F ((a,b),z)).1.1*Real.cos theta-(Cart F ((a,b),z)).1.2*Real.sin theta,\n    (Cart F ((a,b),z)).1.1*Real.sin theta+(Cart F ((a,b),z)).1.2*Real.cos theta),(Cart F ((a,b),z)).2)) ∧\n (∀ r z : ℝ,0≤r → Cart F ((r,0),z)=((br r z,r*F r z),bz r z))\nlet XC : ℝ → ℝ → Type := fun eps K => {F : ℝ → ℝ → ℝ // Valid F ∧ Geo F ∧ Budget eps K F}\nlet PX : (eps K : ℝ) → XC eps K → Rec := fun eps K u => Pi u.val\nlet PQX : (eps K : ℝ) → XC eps K → RecQ := fun eps K u => PiQ u.val\nlet IX : ℝ → ℝ → Type := fun eps K => {rec : Rec // rec ∈ Set.range (PX eps K)}\nlet IQX : ℝ → ℝ → Type := fun eps K => {rec : RecQ // rec ∈ Set.range (PQX eps K)}\nlet ReadX : (eps K : ℝ) → XC eps K → IX eps K := fun eps K u => ⟨PX eps K u,Set.mem_range_self u⟩\nlet ReadQX : (eps K : ℝ) → XC eps K → IQX eps K := fun eps K u => ⟨PQX eps K u,Set.mem_range_self u⟩\nlet FS : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma s r z =>\n gamma*(chi r/(r^2+d^2)*Real.exp (-((z/((d^4)⁻¹))^2))+s*(-(chi r*Real.log (r^2+d^2))/2)*(-2*z*Real.exp (-(z^2))))\nlet Vec : Type := (ℝ×ℝ)×ℝ\nlet Field : Type := Vec → Vec\nlet c1 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => (u ((a,b),z)).1.1\nlet c2 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => (u ((a,b),z)).1.2\nlet c3 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => (u ((a,b),z)).2\nlet w2 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => deriv (c1 u a b) z-deriv (fun t : ℝ => c3 u t b z) a\nlet w3 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => deriv (fun t : ℝ => c2 u t b z) a-deriv (fun t : ℝ => c1 u a t z) b\nlet FP : Field → ℝ → ℝ → ℝ := fun u r z => if r=0 then w3 u 0 0 z/2 else c2 u r 0 z/r\nlet UP : Field → ℝ → ℝ → ℝ := fun u r z => if r=0 then deriv (fun t : ℝ => c1 u t 0 z) 0 else c1 u r 0 z/r\nlet OP : Field → ℝ → ℝ → ℝ := fun u r z => if r=0 then 0 else w2 u r 0 z/r\nlet OPz : Field → ℝ → ℝ → ℝ := fun u r z => deriv (OP u r) z\nlet PP : Field → ℝ → ℝ → ℝ := fun u r z => deriv (fun t : ℝ => UP u t z) r\nlet VP : Field → ℝ → ℝ → ℝ := fun u r z => deriv (UP u r) z\nlet EP : Field → ℝ := fun u => ∫ x : ℝ×ℝ, (c1 u x.1 0 x.2)^2+(c2 u x.1 0 x.2)^2+(c3 u x.1 0 x.2)^2 ∂mu\nlet MP1 : Field → ℝ := fun u => (1+M (FP u))*Real.sqrt (EP u)\nlet MP0 : Field → ℝ := fun u => (n2 (J (FP u))+n2 (OP u))*(MP1 u)^3\nlet NP : Field → Fin 8 → ℝ := fun u =>\n ![EP u,M (FP u),MP0 u,MP1 u,lam (FP u),n2 (jr (FP u)),n2 (jz (FP u)),n2 (OPz u)]\nlet PiP : Field → Rec := fun u =>\n (fun r => W (FP u) r.val,fun r z => OP u r.val z,fun r k => ‖FT (FP u) r.val k‖,NP u)\nlet TP : Field → ℝ := fun u => ∫ x : ℝ×ℝ,\n (c2 u x.1 0 x.2)*(jz (FP u) x.1 x.2*PP u x.1 x.2-jr (FP u) x.1 x.2*VP u x.1 x.2) ∂mu\nlet QP : ℝ → Field → ℝ := fun radius u => ∫ x : ℝ×ℝ,\n (if x.1<radius then ((c2 u x.1 0 x.2)*VP u x.1 x.2)^2 else 0) ∂mu\nlet PiQP : Field → RecQ := fun u => (PiP u,fun radius => QP radius.val u)\nlet DP : ℝ → Field → ℝ := fun eps u => eps*(n2 (jr (FP u))+n2 (jz (FP u)))*n2 (OPz u)\nlet CP : ℝ → Field → ℝ := fun eps u => TP u/DP eps u\nlet Phys : Field → Prop := fun u =>\n (∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) ∧\n (∀ a b z : ℝ,deriv (fun t : ℝ => c1 u t b z) a+deriv (fun t : ℝ => c2 u a t z) b+deriv (c3 u a b) z=0) ∧\n (∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=\n  (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,\n    (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2))\nlet XP : ℝ → ℝ → Type := fun eps K => {u : Field // Phys u ∧\n (tsupport (fun x : Vec => FP u (Rad x.1.1 x.1.2) x.2) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)}) ∧\n (tsupport (fun x : Vec => OP u (Rad x.1.1 x.1.2) x.2) ⊆ {x | 1≤Rad x.1.1 x.1.2 ∧ Rad x.1.1 x.1.2≤2}) ∧\n M (FP u)≤eps ∧ lam (FP u)≤eps*K ∧ 0<DP eps u}\nlet IP : ℝ → ℝ → Type := fun eps K => {rec : Rec // rec ∈ Set.range (fun u : XP eps K => PiP u.val)}\nlet IQP : ℝ → ℝ → Type := fun eps K => {rec : RecQ // rec ∈ Set.range (fun u : XP eps K => PiQP u.val)}\nlet ReadP : (eps K : ℝ) → XP eps K → IP eps K := fun eps K u => ⟨PiP u.val,Set.mem_range_self u⟩\nlet ReadQP : (eps K : ℝ) → XP eps K → IQP eps K := fun eps K u => ⟨PiQP u.val,Set.mem_range_self u⟩\nlet Risk : {X Y : Type} → (X → ℝ) → (X → Y) → (Y → ℝ) → ENNReal := fun {_ _} f read G => ⨆ x,ENNReal.ofReal (|f x-G (read x)|)\nlet MM : {X Y : Type} → (X → ℝ) → (X → Y) → ENNReal := fun {_ _} f read => ⨅ G,Risk f read G\nlet PredB : (Y : Type) → ℝ → Type := fun Y B => {G : Y → ℝ // ∀ y,|G y|≤B}\nlet RM : {X Y : Type} → (X → ℝ) → (X → Y) → ℝ → ℝ := fun {_ Y} f read B => ⨅ G : PredB Y B,⨆ x,|f x-G.val (read x)|\n((∀ eps K : ℝ,\n (Set.range (PX eps K) ⊆ Set.range (fun u : XP eps K => PiP u.val)) ∧\n (Set.range (PQX eps K) ⊆ Set.range (fun u : XP eps K => PiQP u.val)) ∧\n ∃ inc : IX eps K → IP eps K, ∃ incQ : IQX eps K → IQP eps K,\n  (∀ x, (inc x).val=x.val) ∧ (∀ x,(incQ x).val=x.val) ∧\n  Function.Injective inc ∧ Function.Injective incQ ∧\n  (∀ G : IP eps K → ℝ,∀ x : IX eps K,(G ∘ inc) x=G (inc x)) ∧\n  (∀ G : IQP eps K → ℝ,∀ x : IQX eps K,(G ∘ incQ) x=G (incQ x))) ∧\n ((0<csharp ∧ 1<K0 ∧\n∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →\nlet S : ℝ := (2/3)*Real.log K-Cs\nlet d : ℝ := Real.exp (-S)\nlet gamma : ℝ := c0*eps\nlet Fp : ℝ → ℝ → ℝ := FS d gamma 1\nlet Fm : ℝ → ℝ → ℝ := FS d gamma (-1)\n(∀ s : ℝ,(s=1 ∨ s=-1) → Valid (FS d gamma s) ∧ Geo (FS d gamma s) ∧ Budget eps K (FS d gamma s) ∧\n csharp*Real.sqrt (Real.log K)≤s*C eps (FS d gamma s)) ∧\n∃ xp xm : XC eps K,\n xp.val=Fp ∧ xm.val=Fm ∧\n ReadX eps K xp=ReadX eps K xm ∧ ReadQX eps K xp=ReadQX eps K xm ∧\n C eps xm.val= -C eps xp.val ∧ 0<C eps xp.val ∧\n (∀ G : IX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤\n  max (|C eps xp.val-G (ReadX eps K xp)|) (|C eps xm.val-G (ReadX eps K xm)|)) ∧\n (∀ G : IQX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤\n  max (|C eps xp.val-G (ReadQX eps K xp)|) (|C eps xm.val-G (ReadQX eps K xm)|))\n) → (0<csharp ∧ 1<K0 ∧\n∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →\n∃ u0 : XC eps K,0<C eps u0.val ∧ csharp*Real.sqrt (Real.log K)≤C eps u0.val ∧\n ∃ L0 : ℝ,∀ L : ℝ,L0≤L → ∃ uL : XC eps K,\n uL.val=Tau L u0.val ∧ ReadX eps K uL=ReadX eps K u0 ∧\n |C eps uL.val| < |C eps u0.val| /2 ∧\n (∀ G : IX eps K → ℝ,(csharp/4)*Real.sqrt (Real.log K)≤\n  max (abs (abs (C eps u0.val)-G (ReadX eps K u0))) (abs (abs (C eps uL.val)-G (ReadX eps K uL))))\n) →\n 0<csharp ∧ 1<K0 ∧ ∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →\n (∃ up um : XP eps K,ReadP eps K up=ReadP eps K um ∧ ReadQP eps K up=ReadQP eps K um ∧\n  CP eps um.val= -CP eps up.val ∧ 0<CP eps up.val ∧\n  (∀ G : IP eps K → ℝ,csharp*Real.sqrt (Real.log K)≤\n   max (|CP eps up.val-G (ReadP eps K up)|) (|CP eps um.val-G (ReadP eps K um)|)) ∧\n  (∀ G : IQP eps K → ℝ,csharp*Real.sqrt (Real.log K)≤\n   max (|CP eps up.val-G (ReadQP eps K up)|) (|CP eps um.val-G (ReadQP eps K um)|))) ∧\n (∃ up uq : XP eps K,ReadP eps K up=ReadP eps K uq ∧\n  (∀ G : IP eps K → ℝ,(csharp/4)*Real.sqrt (Real.log K)≤\n   max (abs (abs (CP eps up.val)-G (ReadP eps K up))) (abs (abs (CP eps uq.val)-G (ReadP eps K uq))))))\n) →\n(0<csharp ∧ 1<K0 ∧\n∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →\nlet S : ℝ := (2/3)*Real.log K-Cs\nlet d : ℝ := Real.exp (-S)\nlet gamma : ℝ := c0*eps\nlet Fp : ℝ → ℝ → ℝ := FS d gamma 1\nlet Fm : ℝ → ℝ → ℝ := FS d gamma (-1)\n(∀ s : ℝ,(s=1 ∨ s=-1) → Valid (FS d gamma s) ∧ Geo (FS d gamma s) ∧ Budget eps K (FS d gamma s) ∧\n csharp*Real.sqrt (Real.log K)≤s*C eps (FS d gamma s)) ∧\n∃ xp xm : XC eps K,\n xp.val=Fp ∧ xm.val=Fm ∧\n ReadX eps K xp=ReadX eps K xm ∧ ReadQX eps K xp=ReadQX eps K xm ∧\n C eps xm.val= -C eps xp.val ∧ 0<C eps xp.val ∧\n (∀ G : IX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤\n  max (|C eps xp.val-G (ReadX eps K xp)|) (|C eps xm.val-G (ReadX eps K xm)|)) ∧\n (∀ G : IQX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤\n  max (|C eps xp.val-G (ReadQX eps K xp)|) (|C eps xm.val-G (ReadQX eps K xm)|))\n) →\n(0<csharp ∧ 1<K0 ∧\n∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →\n∃ u0 : XC eps K,0<C eps u0.val ∧ csharp*Real.sqrt (Real.log K)≤C eps u0.val ∧\n ∃ L0 : ℝ,∀ L : ℝ,L0≤L → ∃ uL : XC eps K,\n uL.val=Tau L u0.val ∧ ReadX eps K uL=ReadX eps K u0 ∧\n |C eps uL.val| < |C eps u0.val| /2 ∧\n (∀ G : IX eps K → ℝ,(csharp/4)*Real.sqrt (Real.log K)≤\n  max (abs (abs (C eps u0.val)-G (ReadX eps K u0))) (abs (abs (C eps uL.val)-G (ReadX eps K uL))))\n) →\n0<csharp ∧ 1<K0 ∧\n∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →\nlet f : XP eps K → ℝ := fun u => CP eps u.val\nlet p : XP eps K → IP eps K := ReadP eps K\nlet q : XP eps K → IQP eps K := ReadQP eps K\nlet ell : ℝ := csharp*Real.sqrt (Real.log K)\nNonempty (XP eps K) ∧\n ENNReal.ofReal ell≤MM f p ∧\n ENNReal.ofReal (ell/4)≤MM (fun u => |f u|) p ∧\n ENNReal.ofReal ell≤MM f q ∧\n (∀ B : ℝ,0≤B → (∀ u : XP eps K,|f u|≤B) →\n   MM f p≤ENNReal.ofReal B ∧ MM (fun u => |f u|) p≤ENNReal.ofReal B ∧ MM f q≤ENNReal.ofReal B ∧\n   MM f p≠⊤ ∧ MM (fun u => |f u|) p≠⊤ ∧ MM f q≠⊤ ∧\n   ENNReal.ofReal (RM f p B)=MM f p ∧ ENNReal.ofReal (RM (fun u => |f u|) p B)=MM (fun u => |f u|) p ∧ ENNReal.ofReal (RM f q B)=MM f q ∧\n   ell≤RM f p B ∧ ell/4≤RM (fun u => |f u|) p B ∧ ell≤RM f q B ∧\n   RM f p B≤B ∧ RM (fun u => |f u|) p B≤B ∧ RM f q B≤B)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((∀ X Y : Type, Nonempty X → ∀ f : X → ℝ,∀ read : X → Y,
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
) →
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
let R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)
let Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)
let n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal
let FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>
 (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))
let W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))
let M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal
let lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))
let Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>
 MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧
 (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)
∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r
let br : ℝ → ℝ → ℝ := fun r z => r*U r z
let bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else
 -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+
   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)
let Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z
let velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]
let energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu
let M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)
let M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3
let N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>
 ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]
let Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×
 ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)
let Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>
 (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)
let T : (ℝ → ℝ → ℝ) → ℝ := fun F =>
 ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
let Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>
 ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
let RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)
let PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)
let D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz
let C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F
let Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>
 (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧
 (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧
 M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F
let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →
(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →
∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →
(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →
let O : ℝ := n2 Oz
let I0 : ℝ := Real.sqrt (Real.pi/2)
let m : ℝ := 3*I0
let Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2
let KD : ℝ := 647*Real.exp (1/2)*I0
let KZ : ℝ := (57/16:ℝ)*I0
let KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)
let CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)
let E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2
let Cj : ℝ := Bf*I0+m*E2
let E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2
let Z : ℝ := (7/4:ℝ)*I0
let KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0
let Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB
let Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)
let CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)
let CT : ℝ := 2*C0*CJz*O/Real.sqrt 8
let S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))
let CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)
let CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)
let CL : ℝ := Real.sqrt (CF*CJ)
let c0 : ℝ := (2*C0)⁻¹
let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))
let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))
let csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))
let Rad : ℝ → ℝ → ℝ := fun x y => Real.sqrt (x^2+y^2)
let Fc : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ℝ := fun F x => F (Rad x.1.1 x.1.2) x.2
let Oc : ((ℝ×ℝ)×ℝ) → ℝ := fun x => Omega (Rad x.1.1 x.1.2) x.2
let Cart : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ((ℝ×ℝ)×ℝ) := fun F x =>
 ((-x.1.1*deriv (y (Rad x.1.1 x.1.2)) x.2-x.1.2*Fc F x,
   -x.1.2*deriv (y (Rad x.1.1 x.1.2)) x.2+x.1.1*Fc F x),
  2*y (Rad x.1.1 x.1.2) x.2+Rad x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (Rad x.1.1 x.1.2))
let u1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.1
let u2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.2
let u3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).2
let curl1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u3 F a t z) b-deriv (u2 F a b) z
let curl2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (u1 F a b) z-deriv (fun t : ℝ => u3 F t b z) a
let curl3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u2 F t b z) a-deriv (fun t : ℝ => u1 F a t z) b
let Geo : (ℝ → ℝ → ℝ) → Prop := fun F =>
 (∃ su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ), ∀ x, su x=Cart F x) ∧
 (∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ, ∀ x, so x=Oc x) ∧
 (∀ a b z : ℝ,deriv (fun t : ℝ => u1 F t b z) a+deriv (fun t : ℝ => u2 F a t z) b+deriv (u3 F a b) z=0) ∧
 (∀ a b z : ℝ,0<Rad a b → (a*curl2 F a b z-b*curl1 F a b z)/(Rad a b)^2=Oc ((a,b),z)) ∧
 (tsupport (Fc F) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)}) ∧
 (tsupport Oc ⊆ {x | 1≤Rad x.1.1 x.1.2 ∧ Rad x.1.1 x.1.2≤2}) ∧
 (∀ z : ℝ,Oc ((0,0),z)=0 ∧ curl1 F 0 0 z=0 ∧ curl2 F 0 0 z=0 ∧ curl3 F 0 0 z=2*F 0 z) ∧
 (∀ a b z theta : ℝ,Cart F ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
  (((Cart F ((a,b),z)).1.1*Real.cos theta-(Cart F ((a,b),z)).1.2*Real.sin theta,
    (Cart F ((a,b),z)).1.1*Real.sin theta+(Cart F ((a,b),z)).1.2*Real.cos theta),(Cart F ((a,b),z)).2)) ∧
 (∀ r z : ℝ,0≤r → Cart F ((r,0),z)=((br r z,r*F r z),bz r z))
let XC : ℝ → ℝ → Type := fun eps K => {F : ℝ → ℝ → ℝ // Valid F ∧ Geo F ∧ Budget eps K F}
let PX : (eps K : ℝ) → XC eps K → Rec := fun eps K u => Pi u.val
let PQX : (eps K : ℝ) → XC eps K → RecQ := fun eps K u => PiQ u.val
let IX : ℝ → ℝ → Type := fun eps K => {rec : Rec // rec ∈ Set.range (PX eps K)}
let IQX : ℝ → ℝ → Type := fun eps K => {rec : RecQ // rec ∈ Set.range (PQX eps K)}
let ReadX : (eps K : ℝ) → XC eps K → IX eps K := fun eps K u => ⟨PX eps K u,Set.mem_range_self u⟩
let ReadQX : (eps K : ℝ) → XC eps K → IQX eps K := fun eps K u => ⟨PQX eps K u,Set.mem_range_self u⟩
let FS : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma s r z =>
 gamma*(chi r/(r^2+d^2)*Real.exp (-((z/((d^4)⁻¹))^2))+s*(-(chi r*Real.log (r^2+d^2))/2)*(-2*z*Real.exp (-(z^2))))
let Vec : Type := (ℝ×ℝ)×ℝ
let Field : Type := Vec → Vec
let c1 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => (u ((a,b),z)).1.1
let c2 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => (u ((a,b),z)).1.2
let c3 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => (u ((a,b),z)).2
let w2 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => deriv (c1 u a b) z-deriv (fun t : ℝ => c3 u t b z) a
let w3 : Field → ℝ → ℝ → ℝ → ℝ := fun u a b z => deriv (fun t : ℝ => c2 u t b z) a-deriv (fun t : ℝ => c1 u a t z) b
let FP : Field → ℝ → ℝ → ℝ := fun u r z => if r=0 then w3 u 0 0 z/2 else c2 u r 0 z/r
let UP : Field → ℝ → ℝ → ℝ := fun u r z => if r=0 then deriv (fun t : ℝ => c1 u t 0 z) 0 else c1 u r 0 z/r
let OP : Field → ℝ → ℝ → ℝ := fun u r z => if r=0 then 0 else w2 u r 0 z/r
let OPz : Field → ℝ → ℝ → ℝ := fun u r z => deriv (OP u r) z
let PP : Field → ℝ → ℝ → ℝ := fun u r z => deriv (fun t : ℝ => UP u t z) r
let VP : Field → ℝ → ℝ → ℝ := fun u r z => deriv (UP u r) z
let EP : Field → ℝ := fun u => ∫ x : ℝ×ℝ, (c1 u x.1 0 x.2)^2+(c2 u x.1 0 x.2)^2+(c3 u x.1 0 x.2)^2 ∂mu
let MP1 : Field → ℝ := fun u => (1+M (FP u))*Real.sqrt (EP u)
let MP0 : Field → ℝ := fun u => (n2 (J (FP u))+n2 (OP u))*(MP1 u)^3
let NP : Field → Fin 8 → ℝ := fun u =>
 ![EP u,M (FP u),MP0 u,MP1 u,lam (FP u),n2 (jr (FP u)),n2 (jz (FP u)),n2 (OPz u)]
let PiP : Field → Rec := fun u =>
 (fun r => W (FP u) r.val,fun r z => OP u r.val z,fun r k => ‖FT (FP u) r.val k‖,NP u)
let TP : Field → ℝ := fun u => ∫ x : ℝ×ℝ,
 (c2 u x.1 0 x.2)*(jz (FP u) x.1 x.2*PP u x.1 x.2-jr (FP u) x.1 x.2*VP u x.1 x.2) ∂mu
let QP : ℝ → Field → ℝ := fun radius u => ∫ x : ℝ×ℝ,
 (if x.1<radius then ((c2 u x.1 0 x.2)*VP u x.1 x.2)^2 else 0) ∂mu
let PiQP : Field → RecQ := fun u => (PiP u,fun radius => QP radius.val u)
let DP : ℝ → Field → ℝ := fun eps u => eps*(n2 (jr (FP u))+n2 (jz (FP u)))*n2 (OPz u)
let CP : ℝ → Field → ℝ := fun eps u => TP u/DP eps u
let Phys : Field → Prop := fun u =>
 (∃ su : SchwartzMap Vec Vec,∀ x,su x=u x) ∧
 (∀ a b z : ℝ,deriv (fun t : ℝ => c1 u t b z) a+deriv (fun t : ℝ => c2 u a t z) b+deriv (c3 u a b) z=0) ∧
 (∀ a b z theta : ℝ,u ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
  (((u ((a,b),z)).1.1*Real.cos theta-(u ((a,b),z)).1.2*Real.sin theta,
    (u ((a,b),z)).1.1*Real.sin theta+(u ((a,b),z)).1.2*Real.cos theta),(u ((a,b),z)).2))
let XP : ℝ → ℝ → Type := fun eps K => {u : Field // Phys u ∧
 (tsupport (fun x : Vec => FP u (Rad x.1.1 x.1.2) x.2) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)}) ∧
 (tsupport (fun x : Vec => OP u (Rad x.1.1 x.1.2) x.2) ⊆ {x | 1≤Rad x.1.1 x.1.2 ∧ Rad x.1.1 x.1.2≤2}) ∧
 M (FP u)≤eps ∧ lam (FP u)≤eps*K ∧ 0<DP eps u}
let IP : ℝ → ℝ → Type := fun eps K => {rec : Rec // rec ∈ Set.range (fun u : XP eps K => PiP u.val)}
let IQP : ℝ → ℝ → Type := fun eps K => {rec : RecQ // rec ∈ Set.range (fun u : XP eps K => PiQP u.val)}
let ReadP : (eps K : ℝ) → XP eps K → IP eps K := fun eps K u => ⟨PiP u.val,Set.mem_range_self u⟩
let ReadQP : (eps K : ℝ) → XP eps K → IQP eps K := fun eps K u => ⟨PiQP u.val,Set.mem_range_self u⟩
let Risk : {X Y : Type} → (X → ℝ) → (X → Y) → (Y → ℝ) → ENNReal := fun {_ _} f read G => ⨆ x,ENNReal.ofReal (|f x-G (read x)|)
let MM : {X Y : Type} → (X → ℝ) → (X → Y) → ENNReal := fun {_ _} f read => ⨅ G,Risk f read G
let PredB : (Y : Type) → ℝ → Type := fun Y B => {G : Y → ℝ // ∀ y,|G y|≤B}
let RM : {X Y : Type} → (X → ℝ) → (X → Y) → ℝ → ℝ := fun {_ Y} f read B => ⨅ G : PredB Y B,⨆ x,|f x-G.val (read x)|
((∀ eps K : ℝ,
 (Set.range (PX eps K) ⊆ Set.range (fun u : XP eps K => PiP u.val)) ∧
 (Set.range (PQX eps K) ⊆ Set.range (fun u : XP eps K => PiQP u.val)) ∧
 ∃ inc : IX eps K → IP eps K, ∃ incQ : IQX eps K → IQP eps K,
  (∀ x, (inc x).val=x.val) ∧ (∀ x,(incQ x).val=x.val) ∧
  Function.Injective inc ∧ Function.Injective incQ ∧
  (∀ G : IP eps K → ℝ,∀ x : IX eps K,(G ∘ inc) x=G (inc x)) ∧
  (∀ G : IQP eps K → ℝ,∀ x : IQX eps K,(G ∘ incQ) x=G (incQ x))) ∧
 ((0<csharp ∧ 1<K0 ∧
∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
let S : ℝ := (2/3)*Real.log K-Cs
let d : ℝ := Real.exp (-S)
let gamma : ℝ := c0*eps
let Fp : ℝ → ℝ → ℝ := FS d gamma 1
let Fm : ℝ → ℝ → ℝ := FS d gamma (-1)
(∀ s : ℝ,(s=1 ∨ s=-1) → Valid (FS d gamma s) ∧ Geo (FS d gamma s) ∧ Budget eps K (FS d gamma s) ∧
 csharp*Real.sqrt (Real.log K)≤s*C eps (FS d gamma s)) ∧
∃ xp xm : XC eps K,
 xp.val=Fp ∧ xm.val=Fm ∧
 ReadX eps K xp=ReadX eps K xm ∧ ReadQX eps K xp=ReadQX eps K xm ∧
 C eps xm.val= -C eps xp.val ∧ 0<C eps xp.val ∧
 (∀ G : IX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
  max (|C eps xp.val-G (ReadX eps K xp)|) (|C eps xm.val-G (ReadX eps K xm)|)) ∧
 (∀ G : IQX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
  max (|C eps xp.val-G (ReadQX eps K xp)|) (|C eps xm.val-G (ReadQX eps K xm)|))
) → (0<csharp ∧ 1<K0 ∧
∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
∃ u0 : XC eps K,0<C eps u0.val ∧ csharp*Real.sqrt (Real.log K)≤C eps u0.val ∧
 ∃ L0 : ℝ,∀ L : ℝ,L0≤L → ∃ uL : XC eps K,
 uL.val=Tau L u0.val ∧ ReadX eps K uL=ReadX eps K u0 ∧
 |C eps uL.val| < |C eps u0.val| /2 ∧
 (∀ G : IX eps K → ℝ,(csharp/4)*Real.sqrt (Real.log K)≤
  max (abs (abs (C eps u0.val)-G (ReadX eps K u0))) (abs (abs (C eps uL.val)-G (ReadX eps K uL))))
) →
 0<csharp ∧ 1<K0 ∧ ∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
 (∃ up um : XP eps K,ReadP eps K up=ReadP eps K um ∧ ReadQP eps K up=ReadQP eps K um ∧
  CP eps um.val= -CP eps up.val ∧ 0<CP eps up.val ∧
  (∀ G : IP eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
   max (|CP eps up.val-G (ReadP eps K up)|) (|CP eps um.val-G (ReadP eps K um)|)) ∧
  (∀ G : IQP eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
   max (|CP eps up.val-G (ReadQP eps K up)|) (|CP eps um.val-G (ReadQP eps K um)|))) ∧
 (∃ up uq : XP eps K,ReadP eps K up=ReadP eps K uq ∧
  (∀ G : IP eps K → ℝ,(csharp/4)*Real.sqrt (Real.log K)≤
   max (abs (abs (CP eps up.val)-G (ReadP eps K up))) (abs (abs (CP eps uq.val)-G (ReadP eps K uq))))))
) →
(0<csharp ∧ 1<K0 ∧
∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
let S : ℝ := (2/3)*Real.log K-Cs
let d : ℝ := Real.exp (-S)
let gamma : ℝ := c0*eps
let Fp : ℝ → ℝ → ℝ := FS d gamma 1
let Fm : ℝ → ℝ → ℝ := FS d gamma (-1)
(∀ s : ℝ,(s=1 ∨ s=-1) → Valid (FS d gamma s) ∧ Geo (FS d gamma s) ∧ Budget eps K (FS d gamma s) ∧
 csharp*Real.sqrt (Real.log K)≤s*C eps (FS d gamma s)) ∧
∃ xp xm : XC eps K,
 xp.val=Fp ∧ xm.val=Fm ∧
 ReadX eps K xp=ReadX eps K xm ∧ ReadQX eps K xp=ReadQX eps K xm ∧
 C eps xm.val= -C eps xp.val ∧ 0<C eps xp.val ∧
 (∀ G : IX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
  max (|C eps xp.val-G (ReadX eps K xp)|) (|C eps xm.val-G (ReadX eps K xm)|)) ∧
 (∀ G : IQX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
  max (|C eps xp.val-G (ReadQX eps K xp)|) (|C eps xm.val-G (ReadQX eps K xm)|))
) →
(0<csharp ∧ 1<K0 ∧
∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
∃ u0 : XC eps K,0<C eps u0.val ∧ csharp*Real.sqrt (Real.log K)≤C eps u0.val ∧
 ∃ L0 : ℝ,∀ L : ℝ,L0≤L → ∃ uL : XC eps K,
 uL.val=Tau L u0.val ∧ ReadX eps K uL=ReadX eps K u0 ∧
 |C eps uL.val| < |C eps u0.val| /2 ∧
 (∀ G : IX eps K → ℝ,(csharp/4)*Real.sqrt (Real.log K)≤
  max (abs (abs (C eps u0.val)-G (ReadX eps K u0))) (abs (abs (C eps uL.val)-G (ReadX eps K uL))))
) →
0<csharp ∧ 1<K0 ∧
∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
let f : XP eps K → ℝ := fun u => CP eps u.val
let p : XP eps K → IP eps K := ReadP eps K
let q : XP eps K → IQP eps K := ReadQP eps K
let ell : ℝ := csharp*Real.sqrt (Real.log K)
Nonempty (XP eps K) ∧
 ENNReal.ofReal ell≤MM f p ∧
 ENNReal.ofReal (ell/4)≤MM (fun u => |f u|) p ∧
 ENNReal.ofReal ell≤MM f q ∧
 (∀ B : ℝ,0≤B → (∀ u : XP eps K,|f u|≤B) →
   MM f p≤ENNReal.ofReal B ∧ MM (fun u => |f u|) p≤ENNReal.ofReal B ∧ MM f q≤ENNReal.ofReal B ∧
   MM f p≠⊤ ∧ MM (fun u => |f u|) p≠⊤ ∧ MM f q≠⊤ ∧
   ENNReal.ofReal (RM f p B)=MM f p ∧ ENNReal.ofReal (RM (fun u => |f u|) p B)=MM (fun u => |f u|) p ∧ ENNReal.ofReal (RM f q B)=MM f q ∧
   ell≤RM f p B ∧ ell/4≤RM (fun u => |f u|) p B ∧ ell≤RM f q B ∧
   RM f p B≤B ∧ RM (fun u => |f u|) p B≤B ∧ RM f q B≤B)
)
end BRKWorkspace
