import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro HB HS HR HI HL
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
  change ∀ rho : ℝ → ℝ, _
  intro rho hrho rhoEven rhoInner rhoOuter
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
  change ∀ chi : ℝ → ℝ, _
  intro chi hchi chiEven chiInner chiOuter C0 C1 hC0 hC1 bC0 bC1 d hd hdmax gamma sigma
  let ell : ℝ := (d^4)⁻¹
  let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
  let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
  let Al : ℝ → ℝ := fun z => A (z/ell)
  let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
  let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
  let FS : ℝ → ℝ → ℝ → ℝ := fun s r z => gamma*(f r*Al z+s*g r*B z)
  let Fp : ℝ → ℝ → ℝ := FS sigma
  let Fm : ℝ → ℝ → ℝ := FS (-sigma)
  let Legit : (ℝ → ℝ → ℝ) → Prop := fun G =>
   MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jz G x.1 x.2*P x.1 x.2) mu ∧
   MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jr G x.1 x.2*V x.1 x.2) mu ∧
   MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*(jz G x.1 x.2*P x.1 x.2-jr G x.1 x.2*V x.1 x.2)) mu ∧
   MeasureTheory.MemLp (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*V x.1 x.2) 2 mu ∧
   (∀ radius : ℝ, 0<radius → MeasureTheory.Integrable (fun x : ℝ×ℝ => if x.1<radius then ((x.1*G x.1 x.2)*V x.1 x.2)^2 else 0) mu)
  change R Fp=Fm ∧ Valid Fp ∧
  (∀ r : ℝ, 0≤r → BddAbove (Set.range (fun z : ℝ => |r^2*Fp r z|))) ∧
  (∀ r : ℝ, 0≤r → BddAbove (Set.range (fun z : ℝ => |r^2*Fm r z|))) ∧
  MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity Fp x.1 x.2 i)^2) mu ∧
  MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity Fm x.1 x.2 i)^2) mu ∧
  Legit Fp ∧ Legit Fm ∧
  (Valid Fm ∧ energy Fm=energy Fp ∧ N Fm=N Fp ∧
  Pi Fm=Pi Fp ∧ PiQ Fm=PiQ Fp ∧ T Fm= -T Fp ∧
  (∀ eps K : ℝ, D eps Fm=D eps Fp ∧ C eps Fm= -C eps Fp ∧
   (Budget eps K Fm ↔ Budget eps K Fp)) ∧
  (∀ eps : ℝ, ∀ G : Rec → ℝ,
   |C eps Fp| ≤ max (|C eps Fp-G (Pi Fp)|) (|C eps Fm-G (Pi Fm)|)) ∧
  (∀ eps : ℝ, ∀ G : RecQ → ℝ,
   |C eps Fp| ≤ max (|C eps Fp-G (PiQ Fp)|) (|C eps Fm-G (PiQ Fm)|))) ∧
  (∀ L : ℝ, Valid (Tau L Fp) ∧
  MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3, (velocity (Tau L Fp) x.1 x.2 i)^2) mu ∧
  energy (Tau L Fp)=energy Fp ∧ N (Tau L Fp)=N Fp ∧ Pi (Tau L Fp)=Pi Fp ∧
  (∀ eps K : ℝ, D eps (Tau L Fp)=D eps Fp ∧ (Budget eps K (Tau L Fp) ↔ Budget eps K Fp)) ∧
  T (Tau L Fp)=(∫ x : ℝ×ℝ, (x.1*Fp x.1 x.2)*(jz Fp x.1 x.2*P x.1 (x.2+L)-jr Fp x.1 x.2*V x.1 (x.2+L)) ∂mu) ∧
  (∀ radius : ℝ, Q radius (Tau L Fp)=(∫ x : ℝ×ℝ, if x.1<radius then ((x.1*Fp x.1 x.2)*V x.1 (x.2+L))^2 else 0 ∂mu)))
  
  have hyp : Hyp chi C0 C1 := by
   refine ⟨hchi.of_le (by norm_num),?_,?_,hC0,hC1,bC0,bC1⟩
   · intro r hr
     exact chiInner r (by rw [abs_of_nonneg hr.1];exact hr.2)
   · intro r hr
     exact chiOuter r (hr.trans (le_abs_self r))
  obtain ⟨hbr,hbz,ibg⟩ := HB rho hrho rhoEven rhoInner rhoOuter
  have SW (s : ℝ) : Valid (FS s) ∧ (∀ r z : ℝ,0≤r → |r^2*FS s r z| ≤ |gamma| * C0 * (1+|s|)) := by
   obtain ⟨hf,hj,hr,hz,hu,hgam,hl1,bound⟩ := HS chi C0 C1 hyp d hd hdmax gamma s
   exact ⟨⟨hf,hj,hr,hz,hu,hgam,hl1⟩,bound⟩
  have boundedW (s r : ℝ) (hr : 0≤r) : BddAbove (Set.range (fun z : ℝ => |r^2*FS s r z|)) := by
   refine ⟨|gamma| * C0 * (1+|s|),?_⟩
   rintro a ⟨z,rfl⟩
   exact (SW s).2 r z hr
  have legit (s : ℝ) : Legit (FS s) := by
   obtain ⟨hu,ht1,ht2,ht,hh,hsq,he,hq⟩ := HI rho hrho rhoEven rhoInner rhoOuter chi C0 C1 hyp d hd hdmax gamma s
   exact ⟨ht1,ht2,ht,hh,fun radius hr => (hq radius hr).1⟩
  have energyInt (G : ℝ → ℝ → ℝ) (hv : Valid G) :
   MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity G x.1 x.2 i)^2) mu := by
   have hh := (HL rho hbr hbz G hv 0).2.1
   simpa only [Tau,sub_zero] using hh
  have alEven (z : ℝ) : Al (-z)=Al z := by
   dsimp only [Al,A]
   rw [neg_div,neg_sq]
  have bOdd (z : ℝ) : B (-z)= -B z := by
   dsimp only [B]
   rw [neg_sq]
   ring
  have refEq : R Fp=Fm := by
   funext r z
   change gamma*(f r*Al (-z)+sigma*g r*B (-z))=gamma*(f r*Al z+(-sigma)*g r*B z)
   rw [alEven,bOdd]
   ring
  let Pair : (ℝ → ℝ → ℝ) → Prop := fun otherSwirl => Valid otherSwirl ∧ energy otherSwirl=energy Fp ∧ N otherSwirl=N Fp ∧
  Pi otherSwirl=Pi Fp ∧ PiQ otherSwirl=PiQ Fp ∧ T otherSwirl= -T Fp ∧
  (∀ eps K : ℝ, D eps otherSwirl=D eps Fp ∧ C eps otherSwirl= -C eps Fp ∧
   (Budget eps K otherSwirl ↔ Budget eps K Fp)) ∧
  (∀ eps : ℝ, ∀ G : Rec → ℝ,
   |C eps Fp| ≤ max (|C eps Fp-G (Pi Fp)|) (|C eps otherSwirl-G (Pi otherSwirl)|)) ∧
  (∀ eps : ℝ, ∀ G : RecQ → ℝ,
   |C eps Fp| ≤ max (|C eps Fp-G (PiQ Fp)|) (|C eps otherSwirl-G (PiQ otherSwirl)|))
  have hPair : Pair (R Fp) := HR rho hbr hbz Fp (SW sigma).1
  have refResult : Pair Fm := Eq.mp (congrArg Pair refEq) hPair
  exact ⟨refEq,(SW sigma).1,boundedW sigma,boundedW (-sigma),
   energyInt Fp (SW sigma).1,energyInt Fm (SW (-sigma)).1,legit sigma,legit (-sigma),
   refResult,fun L => HL rho hbr hbz Fp (SW sigma).1 L⟩
end BRKWorkspace
