import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro mu a b c ha hb hc P V hP hV M hM hbound hlimit
  let t1 : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*b x*P L x
  let t2 : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*c x*V L x
  let tt : ℝ → (ℝ×ℝ) → ℝ := fun L x => a x*(b x*P L x-c x*V L x)
  let qi : ℝ → (ℝ×ℝ) → ℝ := fun L x => (a x*V L x)^2
  let qr : ℝ → ℝ → (ℝ×ℝ) → ℝ := fun R L x => if x.1<R then qi L x else 0
  let DT : (ℝ×ℝ) → ℝ := fun x => M*(|a x*b x| + |a x*c x|)
  let DQ : (ℝ×ℝ) → ℝ := fun x => M^2*(a x)^2
  change MeasureTheory.Integrable DT mu ∧ MeasureTheory.Integrable DQ mu ∧
  (∀ L : ℝ, MeasureTheory.Integrable (t1 L) mu ∧ MeasureTheory.Integrable (t2 L) mu ∧
   MeasureTheory.Integrable (tt L) mu ∧ MeasureTheory.Integrable (qi L) mu ∧
   (∀ᵐ x ∂mu, |t1 L x| + |t2 L x|≤DT x ∧ |tt L x|≤DT x ∧ |qi L x|≤DQ x)) ∧
  Filter.Tendsto (fun L : ℝ => ∫ x,tt L x ∂mu) Filter.atTop (nhds 0) ∧
  Filter.Tendsto (fun L : ℝ => ∫ x,qi L x ∂mu) Filter.atTop (nhds 0) ∧
  (∀ L R : ℝ, MeasureTheory.Integrable (qr R L) mu ∧
   0≤(∫ x,qr R L x ∂mu) ∧ (∫ x,qr R L x ∂mu)≤(∫ x,qi L x ∂mu)) ∧
  (∀ eta : ℝ, 0<eta → ∃ L0 : ℝ, ∀ L : ℝ, L0≤L →
   |∫ x,tt L x ∂mu| <eta ∧ ∀ R : ℝ,(∫ x,qr R L x ∂mu)<eta)
  
  have iab : MeasureTheory.Integrable (fun x => abs (a x*b x)) mu := by
   simpa only [Real.norm_eq_abs,Pi.mul_apply] using (ha.integrable_mul hb).norm
  have iac : MeasureTheory.Integrable (fun x => abs (a x*c x)) mu := by
   simpa only [Real.norm_eq_abs,Pi.mul_apply] using (ha.integrable_mul hc).norm
  have iDT : MeasureTheory.Integrable DT mu := (iab.add iac).const_mul M
  have iDQ : MeasureTheory.Integrable DQ mu := ha.integrable_sq.const_mul (M^2)
  have tteq (L : ℝ) : tt L=t1 L-t2 L := by funext x;dsimp only [tt,t1,t2,Pi.sub_apply];ring
  have pointBounds (L : ℝ) (x : ℝ×ℝ) (hp : abs (P L x)≤M) (hv : abs (V L x)≤M) :
   abs (t1 L x)≤M*abs (a x*b x) ∧ abs (t2 L x)≤M*abs (a x*c x) ∧
   abs (t1 L x) + abs (t2 L x)≤DT x ∧ abs (tt L x)≤DT x ∧ abs (qi L x)≤DQ x := by
   have h1 : abs (t1 L x)≤M*abs (a x*b x) := by
    calc
     _ = abs (a x*b x) * abs (P L x) := abs_mul _ _
     _ ≤ abs (a x*b x)*M := mul_le_mul_of_nonneg_left hp (abs_nonneg _)
     _ = _ := mul_comm _ _
   have h2 : abs (t2 L x)≤M*abs (a x*c x) := by
    calc
     _ = abs (a x*c x) * abs (V L x) := abs_mul _ _
     _ ≤ abs (a x*c x)*M := mul_le_mul_of_nonneg_left hv (abs_nonneg _)
     _ = _ := mul_comm _ _
   have hsum : abs (t1 L x) + abs (t2 L x)≤DT x := by
    calc
     _ ≤ M*abs (a x*b x)+M*abs (a x*c x) := add_le_add h1 h2
     _ = _ := by dsimp only [DT];ring
   refine ⟨h1,h2,hsum,?_,?_⟩
   · rw [tteq]
     exact (abs_sub _ _).trans hsum
   · have hs := pow_le_pow_left₀ (abs_nonneg (V L x)) hv 2
     calc
      _ = (a x)^2 * abs (V L x)^2 := by dsimp only [qi];rw [abs_of_nonneg (sq_nonneg _),mul_pow,sq_abs]
      _ ≤ (a x)^2*M^2 := mul_le_mul_of_nonneg_left hs (sq_nonneg _)
      _ = _ := by dsimp only [DQ];ring
  have bnd (L : ℝ) : ∀ᵐ x ∂mu, abs (t1 L x) + abs (t2 L x)≤DT x ∧ abs (tt L x)≤DT x ∧ abs (qi L x)≤DQ x := by
   filter_upwards [hbound L] with x hx
   exact (pointBounds L x hx.1 hx.2).2.2
  have it1 (L : ℝ) : MeasureTheory.Integrable (t1 L) mu := by
   apply (iab.const_mul M).mono' ((ha.aestronglyMeasurable.mul hb.aestronglyMeasurable).mul (hP L))
   filter_upwards [hbound L] with x hx
   simpa only [Real.norm_eq_abs,t1,Pi.mul_apply] using (pointBounds L x hx.1 hx.2).1
  have it2 (L : ℝ) : MeasureTheory.Integrable (t2 L) mu := by
   apply (iac.const_mul M).mono' ((ha.aestronglyMeasurable.mul hc.aestronglyMeasurable).mul (hV L))
   filter_upwards [hbound L] with x hx
   simpa only [Real.norm_eq_abs,t2,Pi.mul_apply] using (pointBounds L x hx.1 hx.2).2.1
  have itt (L : ℝ) : MeasureTheory.Integrable (tt L) mu := by
   rw [tteq]
   exact (it1 L).sub (it2 L)
  have iqi (L : ℝ) : MeasureTheory.Integrable (qi L) mu := by
   apply iDQ.mono' ((ha.aestronglyMeasurable.mul (hV L)).pow 2)
   filter_upwards [bnd L] with x hx
   simpa only [Real.norm_eq_abs,qi,Pi.pow_apply,Pi.mul_apply] using hx.2.2
  have limT : Filter.Tendsto (fun L : ℝ => ∫ x,tt L x ∂mu) Filter.atTop (nhds (0:ℝ)) := by
   have hh := MeasureTheory.tendsto_integral_filter_of_dominated_convergence (μ:=mu) (F:=tt) (f:=fun _ => (0:ℝ)) DT
    (Filter.Eventually.of_forall (fun L => (itt L).aestronglyMeasurable))
    (Filter.Eventually.of_forall (fun L => by
     filter_upwards [bnd L] with x hx
     simpa only [Real.norm_eq_abs] using hx.2.1)) iDT
    (by
     filter_upwards [hlimit] with x hx
     have hh := (hx.1.const_mul (a x*b x)).sub (hx.2.const_mul (a x*c x))
     have he : (fun L : ℝ => tt L x)=(fun L : ℝ => a x*b x*P L x-a x*c x*V L x) := by funext L;dsimp only [tt];ring
     rw [he]
     simpa only [mul_zero,sub_zero] using hh)
   simpa only [MeasureTheory.integral_zero] using hh
  have limQ : Filter.Tendsto (fun L : ℝ => ∫ x,qi L x ∂mu) Filter.atTop (nhds (0:ℝ)) := by
   have hh := MeasureTheory.tendsto_integral_filter_of_dominated_convergence (μ:=mu) (F:=qi) (f:=fun _ => (0:ℝ)) DQ
    (Filter.Eventually.of_forall (fun L => (iqi L).aestronglyMeasurable))
    (Filter.Eventually.of_forall (fun L => by
     filter_upwards [bnd L] with x hx
     simpa only [Real.norm_eq_abs] using hx.2.2)) iDQ
    (by
     filter_upwards [hlimit] with x hx
     simpa only [mul_zero,zero_pow (by decide : (2:ℕ)≠0)] using ((hx.2.const_mul (a x)).pow 2))
   simpa only [MeasureTheory.integral_zero] using hh
  have cut (L R : ℝ) : MeasureTheory.Integrable (qr R L) mu ∧
   0≤(∫ x,qr R L x ∂mu) ∧ (∫ x,qr R L x ∂mu)≤(∫ x,qi L x ∂mu) := by
   have hs : MeasurableSet {x : ℝ×ℝ | x.1<R} := measurableSet_lt measurable_fst measurable_const
   have hi : MeasureTheory.Integrable (qr R L) mu := (iqi L).indicator hs
   refine ⟨hi,?_,?_⟩
   · apply MeasureTheory.integral_nonneg
     intro x
     dsimp only [qr,qi]
     split <;> positivity
   · apply MeasureTheory.integral_mono hi (iqi L)
     intro x
     dsimp only [qr,qi]
     split <;> (first | exact le_rfl | positivity)
  refine ⟨iDT,iDQ,(fun L => ⟨it1 L,it2 L,itt L,iqi L,bnd L⟩),limT,limQ,cut,?_⟩
  intro eta heta
  have hta : Filter.Tendsto (fun L : ℝ => abs (∫ x,tt L x ∂mu)) Filter.atTop (nhds (0:ℝ)) := by simpa only [abs_zero] using limT.abs
  have ht := hta.eventually (Iio_mem_nhds heta)
  have hq := limQ.eventually (Iio_mem_nhds heta)
  obtain ⟨L0,hL0⟩ := Filter.eventually_atTop.1 (ht.and hq)
  refine ⟨L0,?_⟩
  intro L hL
  exact ⟨(hL0 L hL).1,fun R => (cut L R).2.2.trans_lt (hL0 L hL).2⟩
end BRKWorkspace
