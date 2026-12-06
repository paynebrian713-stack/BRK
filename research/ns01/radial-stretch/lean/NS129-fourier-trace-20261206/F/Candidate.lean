import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro f
  let p : SchwartzMap ℝ ℂ := SchwartzMap.derivCLM ℝ ℂ f
  let fh : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ f
  let ph : SchwartzMap ℝ ℂ := SchwartzMap.fourierTransformCLM ℂ p
  let M : ℝ → ℂ := fun xi => ((2*Real.pi*xi:ℝ):ℂ)*fh xi
  let n2 : (ℝ → ℂ) → ℝ := fun g => (MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal
  have fd (xi : ℝ) : ph xi=(2*(Real.pi:ℂ)*Complex.I*(xi:ℂ))*fh xi := by
   have pFun : (p : ℝ → ℂ)=deriv f := rfl
   have hh := congrFun (Real.fourier_deriv f.integrable f.differentiable p.integrable) xi
   rw [←pFun] at hh
   simpa only [ph,fh,SchwartzMap.fourierTransformCLM_apply,SchwartzMap.fourier_coe,smul_eq_mul] using hh
  have point (xi : ℝ) : ph xi=Complex.I*M xi := by
   rw [fd]
   dsimp only [M]
   push_cast
   ring
  have invPoint (xi : ℝ) : M xi=(-Complex.I)*ph xi := by
   rw [point]
   simp only [←mul_assoc,neg_mul,Complex.I_mul_I,neg_neg,one_mul]
  have mM : MeasureTheory.MemLp M 2 MeasureTheory.volume := by
   have eqFun : M=(fun xi : ℝ => (-Complex.I)*ph xi) := funext invPoint
   rw [eqFun]
   exact (ph.memLp 2).const_mul (-Complex.I)
  have iM : MeasureTheory.Integrable (fun xi : ℝ => ‖M xi‖^2) :=
   (MeasureTheory.memLp_two_iff_integrable_sq_norm mM.aestronglyMeasurable).1 mM
  have iph : MeasureTheory.Integrable (fun xi : ℝ => ‖ph xi‖^2) :=
   (MeasureTheory.memLp_two_iff_integrable_sq_norm ph.continuous.aestronglyMeasurable).1 (ph.memLp 2)
  have normPoint (xi : ℝ) : ‖ph xi‖^2=‖M xi‖^2 := by rw [point];simp [norm_mul]
  have ep : (∫ xi : ℝ,‖ph xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) :=
   SchwartzMap.integral_norm_sq_fourier p
  have em : (∫ xi : ℝ,‖M xi‖^2)=(∫ z : ℝ,‖deriv f z‖^2) := by
   calc
    _=∫ xi : ℝ,‖ph xi‖^2 := MeasureTheory.integral_congr_ae (Filter.Eventually.of_forall (fun xi => (normPoint xi).symm))
    _=_ := ep
  have ef : (∫ xi : ℝ,‖fh xi‖^2)=(∫ z : ℝ,‖f z‖^2) :=
   SchwartzMap.integral_norm_sq_fourier f
  have normSq (g : ℝ → ℂ) (hg : MeasureTheory.MemLp g 2 MeasureTheory.volume) :
   n2 g^2=∫ z : ℝ,‖g z‖^2 := by
   rw [show n2 g=(MeasureTheory.eLpNorm g 2 MeasureTheory.volume).toReal by rfl,←MeasureTheory.Lp.norm_toLp g hg]
   calc
    ‖hg.toLp g‖^2=inner ℝ (hg.toLp g) (hg.toLp g) := (real_inner_self_eq_norm_sq _).symm
    _=_ := by
     rw [MeasureTheory.L2.inner_def]
     apply MeasureTheory.integral_congr_ae
     filter_upwards [hg.coeFn_toLp] with z hz
     simp only [hz,real_inner_self_eq_norm_sq]
  have nm : n2 M=n2 p := by
   have hh : n2 M^2=n2 p^2 := by rw [normSq M mM,normSq p (p.memLp 2)];exact em
   have hm : 0≤n2 M := ENNReal.toReal_nonneg
   have hp : 0≤n2 p := ENNReal.toReal_nonneg
   nlinarith only [hh,hm,hp]
  have nf : n2 fh=n2 f := by
   have hh : n2 fh^2=n2 f^2 := by rw [normSq fh (fh.memLp 2),normSq f (f.memLp 2)];exact ef
   have hm : 0≤n2 fh := ENNReal.toReal_nonneg
   have hp : 0≤n2 f := ENNReal.toReal_nonneg
   nlinarith only [hh,hm,hp]
  exact ⟨point,mM,iM,iph,ep,em,ef,nm,nf⟩
end BRKWorkspace
