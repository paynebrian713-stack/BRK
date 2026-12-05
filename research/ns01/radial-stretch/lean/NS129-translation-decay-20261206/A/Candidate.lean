import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro HJ HE HA HG
  have GAUSS (c : ℝ) (hc : 1≤c) :
   let W : ℝ → ℝ := fun z => 2048*c*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))
   ∃ M : ℝ,0<M ∧ (∀ z : ℝ,W z≤M) ∧
   (∀ z : ℝ,Filter.Tendsto (fun L : ℝ => W (z+L)) Filter.atTop (nhds 0)) := by
   as_aux_lemma =>
    let W : ℝ → ℝ := fun z => 2048*c*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))
    let H : ℝ → ℝ := fun t => (1+t)^3*Real.exp (-t)
    let coef : ℝ := 2048*c*Real.exp 4
    have hc0 : 0<c := lt_of_lt_of_le zero_lt_one hc
    have hp : 0<coef := by dsimp only [coef];positivity
    have he : H=(fun t : ℝ => t^0*Real.exp (-t)+3*(t^1*Real.exp (-t))+3*(t^2*Real.exp (-t))+t^3*Real.exp (-t)) := by
     funext t
     dsimp only [H]
     ring
    have ht : Filter.Tendsto H Filter.atTop (nhds (0:ℝ)) := by
     rw [he]
     simpa only [mul_zero,add_zero] using
      (((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 0).add
       ((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).const_mul 3)).add
       ((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 2).const_mul 3)).add
       (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 3)
    have hcont : Continuous H := by dsimp only [H];fun_prop
    obtain ⟨T,hT⟩ := Filter.eventually_atTop.1 (ht.eventually (Iio_mem_nhds (by norm_num : (0:ℝ)<1)))
    have bdd : BddAbove (H '' Set.Icc (0:ℝ) (max 0 T)) := isCompact_Icc.bddAbove_image hcont.continuousOn
    obtain ⟨B,hB⟩ := bdd
    have bound (t : ℝ) (ht0 : 0≤t) : H t≤max 1 B := by
     by_cases hh : t≤max 0 T
     · exact (hB (Set.mem_image_of_mem H ⟨ht0,hh⟩)).trans (le_max_right 1 B)
     · exact (hT t (le_trans (le_max_right 0 T) (le_of_not_ge hh))).le.trans (le_max_left 1 B)
    refine ⟨coef*max 1 B,mul_pos hp (lt_of_lt_of_le zero_lt_one (le_max_left 1 B)),?_,?_⟩
    · intro z
      calc
       _ = coef*H (z^2) := by dsimp only [W,H,coef];ring
       _ ≤ coef*max 1 B := mul_le_mul_of_nonneg_left (bound (z^2) (sq_nonneg z)) hp.le
    · intro z
      have hz : Filter.Tendsto (fun L : ℝ => z+L) Filter.atTop Filter.atTop :=
       (show Filter.Tendsto (fun _ : ℝ => z) Filter.atTop (nhds z) from tendsto_const_nhds).add_atTop Filter.tendsto_id
      have hz2 : Filter.Tendsto (fun L : ℝ => (z+L)^2) Filter.atTop Filter.atTop :=
       (Filter.tendsto_pow_atTop (by decide : (2:ℕ)≠0)).comp hz
      have heq : (fun L : ℝ => W (z+L))=(fun L : ℝ => coef*H ((z+L)^2)) := by funext L;dsimp only [W,H,coef];ring
      rw [heq]
      simpa only [mul_zero,Function.comp_def] using (ht.comp hz2).const_mul coef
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
  let TF : ℝ → (ℝ×ℝ) → ℝ := fun L x => (x.1*Tau L Fp x.1 x.2)*(jz (Tau L Fp) x.1 x.2*P x.1 x.2-jr (Tau L Fp) x.1 x.2*V x.1 x.2)
  let QF : ℝ → ℝ → (ℝ×ℝ) → ℝ := fun R L x => if x.1<R then ((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2 else 0
  let Qinf : ℝ → ℝ := fun L => ∫ x : ℝ×ℝ,((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2 ∂mu
  change (∀ L : ℝ, MeasureTheory.Integrable (TF L) mu ∧
   MeasureTheory.Integrable (fun x : ℝ×ℝ => ((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2) mu ∧
   (∀ R : ℝ, MeasureTheory.Integrable (QF R L) mu ∧ 0≤Q R (Tau L Fp) ∧ Q R (Tau L Fp)≤Qinf L)) ∧
  Filter.Tendsto (fun L : ℝ => T (Tau L Fp)) Filter.atTop (nhds 0) ∧
  Filter.Tendsto Qinf Filter.atTop (nhds 0) ∧
  (∀ R : ℝ, Filter.Tendsto (fun L : ℝ => Q R (Tau L Fp)) Filter.atTop (nhds 0)) ∧
  (∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →
   |T (Tau L Fp)| <eta ∧ ∀ R : ℝ,Q R (Tau L Fp)<eta) ∧
  (∀ eps : ℝ, 0<D eps Fp →
   Filter.Tendsto (fun L : ℝ => C eps (Tau L Fp)) Filter.atTop (nhds 0) ∧
   (∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →
   |C eps (Tau L Fp)| <eta ∧ ∀ R : ℝ,Q R (Tau L Fp)<eta)) ∧
  (∀ eps : ℝ, 0<D eps Fp → C eps Fp≠0 → 0<Q 1 Fp →
   ∃ L0 : ℝ, ∀ L : ℝ, L0≤L → Pi (Tau L Fp)=Pi Fp ∧
   |C eps (Tau L Fp)| < |C eps Fp| /2 ∧ Q 1 (Tau L Fp)<Q 1 Fp/2 ∧ PiQ (Tau L Fp)≠PiQ Fp)
  
  obtain ⟨refeq,validFp,wbp,wbm,eip,eim,legp,legm,reflpair,trans⟩ :=
   HA rho hrho rhoEven rhoInner rhoOuter chi hchi chiEven chiInner chiOuter C0 C1 hC0 hC1 bC0 bC1 d hd hdmax gamma sigma
  have jrdata := HJ rho hrho rhoEven rhoInner rhoOuter
  have cP : Continuous (fun x : ℝ×ℝ => P x.1 x.2) := jrdata.2.1.continuous
  have cV : Continuous (fun x : ℝ×ℝ => V x.1 x.2) := jrdata.2.2.1.continuous
  obtain ⟨cenv,hcenv,wpositive,wmem,wbound⟩ := HE rho hrho rhoEven rhoInner rhoOuter
  let Wenv : ℝ → ℝ := fun z => 2048*cenv*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))
  obtain ⟨Kdom,hK,bW,lW⟩ := GAUSS cenv hcenv
  let win : Set (ℝ×ℝ) := {x | x.1 ∈ Set.Icc (0:ℝ) (1/2:ℝ)}
  have mw : MeasurableSet win := measurableSet_Icc.preimage measurable_fst
  let PP : ℝ → (ℝ×ℝ) → ℝ := fun L => win.indicator (fun x => P x.1 (x.2+L))
  let VV : ℝ → (ℝ×ℝ) → ℝ := fun L => win.indicator (fun x => V x.1 (x.2+L))
  have shiftCont (L : ℝ) : Continuous (fun x : ℝ×ℝ => (x.1,x.2+L)) := by fun_prop
  have ppmeas (L : ℝ) : MeasureTheory.AEStronglyMeasurable (PP L) mu :=
   ((cP.comp (shiftCont L)).aestronglyMeasurable).indicator mw
  have vvmeas (L : ℝ) : MeasureTheory.AEStronglyMeasurable (VV L) mu :=
   ((cV.comp (shiftCont L)).aestronglyMeasurable).indicator mw
  have pb (r z : ℝ) (hr : r ∈ Set.Icc (0:ℝ) (1/2:ℝ)) : abs (P r z)≤Wenv z ∧ abs (V r z)≤Wenv z := by
   have hh := wbound r ⟨hr.1,le_trans hr.2 (by norm_num : (1/2:ℝ)≤2)⟩ z
   exact ⟨hh.1,hh.2.1⟩
  have clipBound (L : ℝ) (x : ℝ×ℝ) : abs (PP L x)≤Kdom ∧ abs (VV L x)≤Kdom := by
   by_cases hx : x ∈ win
   · simp only [PP,VV,Set.indicator_of_mem hx]
     exact ⟨((pb x.1 (x.2+L) hx).1).trans (bW (x.2+L)),((pb x.1 (x.2+L) hx).2).trans (bW (x.2+L))⟩
   · simp only [PP,VV,Set.indicator_of_notMem hx,abs_zero]
     exact ⟨hK.le,hK.le⟩
  have clipLimit (x : ℝ×ℝ) :
   Filter.Tendsto (fun L : ℝ => PP L x) Filter.atTop (nhds (0:ℝ)) ∧
   Filter.Tendsto (fun L : ℝ => VV L x) Filter.atTop (nhds (0:ℝ)) := by
   by_cases hx : x ∈ win
   · constructor
     · apply squeeze_zero_norm' _ (lW x.2)
       exact Filter.Eventually.of_forall (fun L => by simpa only [Real.norm_eq_abs,PP,Set.indicator_of_mem hx] using (pb x.1 (x.2+L) hx).1)
     · apply squeeze_zero_norm' _ (lW x.2)
       exact Filter.Eventually.of_forall (fun L => by simpa only [Real.norm_eq_abs,VV,Set.indicator_of_mem hx] using (pb x.1 (x.2+L) hx).2)
   · constructor <;> simp only [PP,VV,Set.indicator_of_notMem hx] <;> exact tendsto_const_nhds
  letI : MeasureTheory.SigmaFinite radial := MeasureTheory.SigmaFinite.withDensity_ofReal (μ:=MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))) id
  have aeRad : ∀ᵐ r : ℝ ∂radial,0<r := by
   dsimp only [radial]
   rw [MeasureTheory.ae_withDensity_iff (by fun_prop)]
   filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with r hr
   exact fun _ => hr
  have aePos : ∀ᵐ x : ℝ×ℝ ∂mu,0<x.1 := by
   apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (isOpen_lt continuous_const continuous_fst).measurableSet).2
   filter_upwards [aeRad] with r hr
   exact Filter.Eventually.of_forall (fun _ : ℝ => hr)
  have zeroF (r z : ℝ) (hr : (1/2:ℝ)<r) : Fp r z=0 := by
   have hh := chiOuter r (hr.le.trans (le_abs_self r))
   change gamma*(chi r/(r^2+d^2)*Al z+sigma*(-(chi r*Real.log (r^2+d^2))/2)*B z)=0
   rw [hh]
   simp only [zero_div,zero_mul,neg_zero,mul_zero,zero_add]
  have zeroTau (L r z : ℝ) (hr : (1/2:ℝ)<r) : Tau L Fp r z=0 := zeroF r (z-L) hr
  let aa : (ℝ → ℝ → ℝ) → (ℝ×ℝ) → ℝ := fun H x => x.1*H x.1 x.2
  let bb : (ℝ → ℝ → ℝ) → (ℝ×ℝ) → ℝ := fun H x => jz H x.1 x.2
  let cc : (ℝ → ℝ → ℝ) → (ℝ×ℝ) → ℝ := fun H x => jr H x.1 x.2
  have RUN (H : ℝ → ℝ → ℝ) (hv : Valid H) :=
   HG mu (aa H) (bb H) (cc H) hv.2.2.2.2.1 hv.2.2.2.1 hv.2.2.1 PP VV ppmeas vvmeas Kdom hK.le
    (fun L => Filter.Eventually.of_forall (clipBound L)) (Filter.Eventually.of_forall clipLimit)
  have mask (H : ℝ → ℝ → ℝ) (hz : ∀ r z : ℝ,(1/2:ℝ)<r → H r z=0) (L : ℝ) : ∀ᵐ x ∂mu,
   aa H x*(bb H x*PP L x-cc H x*VV L x)=aa H x*(bb H x*P x.1 (x.2+L)-cc H x*V x.1 (x.2+L)) ∧
   (aa H x*VV L x)^2=(aa H x*V x.1 (x.2+L))^2 := by
   filter_upwards [aePos] with x hx
   by_cases hh : x ∈ win
   · simp only [PP,VV,Set.indicator_of_mem hh,and_self]
   · have hr : (1/2:ℝ)<x.1 := lt_of_not_ge (fun ht => hh ⟨hx.le,ht⟩)
     have ha : aa H x=0 := by dsimp only [aa];rw [hz x.1 x.2 hr,mul_zero]
     simp only [ha,zero_mul,and_self]
  let Se (t : ℝ) : (ℝ×ℝ) ≃ᵐ (ℝ×ℝ) := (MeasurableEquiv.refl ℝ).prodCongr (MeasurableEquiv.addRight t)
  have mpS (t : ℝ) : MeasureTheory.MeasurePreserving (Se t) mu mu :=
   (MeasureTheory.MeasurePreserving.id radial).prod (MeasureTheory.measurePreserving_add_right MeasureTheory.volume t)
  have see (t : ℝ) (x : ℝ×ℝ) : Se t x=(x.1,x.2+t) := rfl
  have intShift (g : (ℝ×ℝ) → ℝ) (t : ℝ) :
   (∫ x : ℝ×ℝ,g (x.1,x.2+t) ∂mu)=(∫ x : ℝ×ℝ,g x ∂mu) := by
   simpa only [see] using (mpS t).integral_comp' g
  have translate (L : ℝ) :
   Pi (Tau L Fp)=Pi Fp ∧ (∀ eps : ℝ,D eps (Tau L Fp)=D eps Fp) ∧
   T (Tau L Fp)=(∫ x : ℝ×ℝ,aa Fp x*(bb Fp x*P x.1 (x.2+L)-cc Fp x*V x.1 (x.2+L)) ∂mu) ∧
   (∀ R : ℝ,Q R (Tau L Fp)=(∫ x : ℝ×ℝ,if x.1<R then (aa Fp x*V x.1 (x.2+L))^2 else 0 ∂mu)) := by
   rcases trans L with ⟨hv,ie,ee,nn,pi,bu,tt,qq⟩
   exact ⟨pi,fun eps => (bu eps 0).1,tt,qq⟩
  let tclip : ℝ → (ℝ×ℝ) → ℝ := fun L x => aa Fp x*(bb Fp x*PP L x-cc Fp x*VV L x)
  let qclip : ℝ → (ℝ×ℝ) → ℝ := fun L x => (aa Fp x*VV L x)^2
  have tMatch (L : ℝ) : T (Tau L Fp)=(∫ x,tclip L x ∂mu) := by
   rw [(translate L).2.2.1]
   exact MeasureTheory.integral_congr_ae ((mask Fp zeroF L).mono (fun _ hx => hx.1.symm))
  have qMatch (L : ℝ) : Qinf L=(∫ x,qclip L x ∂mu) := by
   calc
    _ = ∫ x : ℝ×ℝ,((x.1*Tau L Fp x.1 (x.2+L))*V x.1 (x.2+L))^2 ∂mu :=
     (intShift (fun x : ℝ×ℝ => ((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2) L).symm
    _ = ∫ x : ℝ×ℝ,(aa Fp x*V x.1 (x.2+L))^2 ∂mu := by
     apply MeasureTheory.integral_congr_ae
     filter_upwards [] with x
     simp only [Tau,aa,add_sub_cancel_right]
    _ = _ := MeasureTheory.integral_congr_ae ((mask Fp zeroF L).mono (fun _ hx => hx.2.symm))
  have rMatch (L R : ℝ) : Q R (Tau L Fp)=(∫ x : ℝ×ℝ,if x.1<R then qclip L x else 0 ∂mu) := by
   rw [(translate L).2.2.2]
   apply MeasureTheory.integral_congr_ae
   filter_upwards [mask Fp zeroF L] with x hx
   dsimp only [qclip]
   exact congrArg (fun v : ℝ => if x.1<R then v else 0) hx.2.symm
  rcases RUN Fp validFp with ⟨iDT,iDQ,ints,limT,limQ,cuts,joint⟩
  have physics (L : ℝ) : MeasureTheory.Integrable (TF L) mu ∧
   MeasureTheory.Integrable (fun x : ℝ×ℝ => ((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2) mu ∧
   (∀ R : ℝ,MeasureTheory.Integrable (QF R L) mu ∧ 0≤Q R (Tau L Fp) ∧ Q R (Tau L Fp)≤Qinf L) := by
   rcases RUN (Tau L Fp) (trans L).1 with ⟨id1,id2,il,lt,lq,bcuts,jt⟩
   rcases il 0 with ⟨i1,i2,it,iq,bi⟩
   have itf : MeasureTheory.Integrable (TF L) mu := by
    apply it.congr
    filter_upwards [mask (Tau L Fp) (zeroTau L) 0] with x hx
    simpa only [TF,aa,bb,cc,add_zero] using hx.1
   have iqf : MeasureTheory.Integrable (fun x : ℝ×ℝ => ((x.1*Tau L Fp x.1 x.2)*V x.1 x.2)^2) mu := by
    apply iq.congr
    filter_upwards [mask (Tau L Fp) (zeroTau L) 0] with x hx
    simpa only [aa,add_zero] using hx.2
   refine ⟨itf,iqf,?_⟩
   intro R
   have ir : MeasureTheory.Integrable (QF R L) mu := by
    apply (bcuts 0 R).1.congr
    filter_upwards [mask (Tau L Fp) (zeroTau L) 0] with x hx
    simpa only [QF,aa,add_zero] using congrArg (fun v : ℝ => if x.1<R then v else 0) hx.2
   refine ⟨ir,?_,?_⟩
   · rw [rMatch L R]
     exact (cuts L R).2.1
   · rw [rMatch L R,qMatch L]
     exact (cuts L R).2.2
  have tLim : Filter.Tendsto (fun L : ℝ => T (Tau L Fp)) Filter.atTop (nhds (0:ℝ)) := by
   exact Eq.mp (congrArg (fun f : ℝ → ℝ => Filter.Tendsto f Filter.atTop (nhds (0:ℝ))) (funext tMatch).symm) limT
  have qLim : Filter.Tendsto Qinf Filter.atTop (nhds (0:ℝ)) := by
   exact Eq.mp (congrArg (fun f : ℝ → ℝ => Filter.Tendsto f Filter.atTop (nhds (0:ℝ))) (funext qMatch).symm) limQ
  have rLim (R : ℝ) : Filter.Tendsto (fun L : ℝ => Q R (Tau L Fp)) Filter.atTop (nhds (0:ℝ)) := by
   apply squeeze_zero' _ _ qLim
   · exact Filter.Eventually.of_forall (fun L => ((physics L).2.2 R).2.1)
   · exact Filter.Eventually.of_forall (fun L => ((physics L).2.2 R).2.2)
  have actualJoint (eta : ℝ) (heta : 0<eta) : ∃ L0 : ℝ,∀ L : ℝ,L0≤L →
   abs (T (Tau L Fp))<eta ∧ ∀ R : ℝ,Q R (Tau L Fp)<eta := by
   obtain ⟨L0,hL0⟩ := joint eta heta
   refine ⟨L0,?_⟩
   intro L hL
   refine ⟨?_,fun R => ?_⟩
   · rw [tMatch L]
     exact (hL0 L hL).1
   · rw [rMatch L R]
     exact (hL0 L hL).2 R
  have normalized (eps : ℝ) (hdpos : 0<D eps Fp) :
   Filter.Tendsto (fun L : ℝ => C eps (Tau L Fp)) Filter.atTop (nhds (0:ℝ)) ∧
   (∀ eta : ℝ,0<eta → ∃ L0 : ℝ,∀ L : ℝ,L0≤L →
   abs (C eps (Tau L Fp))<eta ∧ ∀ R : ℝ,Q R (Tau L Fp)<eta) := by
   have ceq (L : ℝ) : C eps (Tau L Fp)=T (Tau L Fp)/D eps Fp := by
    dsimp only [C]
    rw [(translate L).2.1 eps]
   constructor
   · have hh : Filter.Tendsto (fun L : ℝ => T (Tau L Fp)/D eps Fp) Filter.atTop (nhds (0:ℝ)) := by
      simpa only [zero_div] using tLim.div_const (D eps Fp)
     exact Eq.mp (congrArg (fun f : ℝ → ℝ => Filter.Tendsto f Filter.atTop (nhds (0:ℝ))) (funext ceq).symm) hh
   · intro eta heta
     have hsmall : 0<min (eta*D eps Fp) eta := lt_min (mul_pos heta hdpos) heta
     obtain ⟨L0,hL0⟩ := actualJoint (min (eta*D eps Fp) eta) hsmall
     refine ⟨L0,?_⟩
     intro L hL
     refine ⟨?_,fun R => ((hL0 L hL).2 R).trans_le (min_le_right _ _)⟩
     rw [ceq L,abs_div,abs_of_pos hdpos]
     exact (div_lt_iff₀ hdpos).2 (((hL0 L hL).1).trans_le (min_le_left _ _))
  refine ⟨physics,tLim,qLim,rLim,actualJoint,normalized,?_⟩
  intro eps hdpos hcne hqpos
  have hcpos : 0<abs (C eps Fp)/2 := div_pos (abs_pos.mpr hcne) (by norm_num)
  have hqhalf : 0<Q 1 Fp/2 := div_pos hqpos (by norm_num)
  obtain ⟨L0,hL0⟩ := (normalized eps hdpos).2 (min (abs (C eps Fp)/2) (Q 1 Fp/2)) (lt_min hcpos hqhalf)
  refine ⟨L0,?_⟩
  intro L hL
  have hcsmall : abs (C eps (Tau L Fp))<abs (C eps Fp)/2 := ((hL0 L hL).1).trans_le (min_le_left _ _)
  have hqsmall : Q 1 (Tau L Fp)<Q 1 Fp/2 := ((hL0 L hL).2 1).trans_le (min_le_right _ _)
  refine ⟨(translate L).1,hcsmall,hqsmall,?_⟩
  intro heq
  have hh := congrArg (fun rec : RecQ => rec.2 ⟨1,by norm_num⟩) heq
  change Q 1 (Tau L Fp)=Q 1 Fp at hh
  rw [hh] at hqsmall
  linarith only [hqsmall,hqpos]
end BRKWorkspace
