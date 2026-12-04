import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
  let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
  let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
   iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z
  change ∀ rho : ℝ → ℝ, _
  have qreal (s z : ℝ) : qker s z=Real.exp (s^2-z^2)*Real.cos (2*s*z) := by
   have hr : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).re=s^2-z^2 := by
    simp only [pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
     Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
    ring
   have hi : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).im=2*s*z := by
    simp only [pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
     Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
    ring
   dsimp only [qker]
   rw [Complex.exp_re,hr,hi]
  have cY : ContDiff ℝ N (Function.uncurry Y) := by
   have ci : ContDiff ℝ N (fun a : (ℝ×ℝ)×ℝ => (Real.sin a.2)^2*qker (a.1.1*Real.cos a.2) a.1.2) := by
    have hr : ContDiff ℝ N (fun a : (ℝ×ℝ)×ℝ => a.1.1) := contDiff_fst.comp contDiff_fst
    have hz : ContDiff ℝ N (fun a : (ℝ×ℝ)×ℝ => a.1.2) := contDiff_snd.comp contDiff_fst
    have ht : ContDiff ℝ N (fun a : (ℝ×ℝ)×ℝ => a.2) := contDiff_snd
    have hrc := ContDiff.mul hr (ContDiff.cos ht)
    simpa only [qreal] using!
     ContDiff.mul (ContDiff.pow (ContDiff.sin ht) 2)
      (ContDiff.mul (ContDiff.exp (ContDiff.sub (ContDiff.pow hrc 2) (ContDiff.pow hz 2)))
       (ContDiff.cos (ContDiff.mul (ContDiff.mul contDiff_const hrc) hz)))
   have cj : ContDiff ℝ N (fun x : ℝ×ℝ => ∫ θ in (0:ℝ)..Real.pi,
     (Real.sin θ)^2*qker (x.1*Real.cos θ) x.2) :=
    ContDiff.parametric_intervalIntegral (μ:=MeasureTheory.volume) (a:=0) (b:=Real.pi) (n:=(⊤:ℕ∞)) ci
   simpa only [Y,Function.uncurry] using!
    (ContDiff.mul (contDiff_const (c:=(2/Real.pi))) cj)
  have qEven (s z : ℝ) : qker (-s) z=qker s z := by
   rw [qreal (-s) z,qreal s z]
   simp only [neg_sq,mul_neg,neg_mul,Real.cos_neg]
  have evenY (r z : ℝ) : Y (-r) z=Y r z := by
   have he : (fun θ : ℝ => (Real.sin θ)^2*qker (-r*Real.cos θ) z)=
    (fun θ : ℝ => (Real.sin θ)^2*qker (r*Real.cos θ) z) := by
    funext θ
    rw [neg_mul,qEven (r*Real.cos θ) z]
   dsimp only [Y]
   rw [he]
  let RD : ((ℝ×ℝ) → ℝ) → (ℝ×ℝ) → ℝ := fun f x => deriv (fun r : ℝ => f (r,x.2)) x.1
  let ZD : ((ℝ×ℝ) → ℝ) → (ℝ×ℝ) → ℝ := fun f x => deriv (fun z : ℝ => f (x.1,z)) x.2
  have DI (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) : Differentiable ℝ f :=
   (hf.of_le (by simp [N]) : ContDiff ℝ 1 f).differentiable_one
  have RP (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) (r z : ℝ) :
   HasDerivAt (fun t : ℝ => f (t,z)) ((fderiv ℝ f (r,z)) (1,0)) r := by
   simpa only [Function.comp_def] using!
    (DI f hf (r,z)).hasFDerivAt.comp_hasDerivAt r ((hasDerivAt_id r).prodMk (hasDerivAt_const r z))
  have ZP (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) (r z : ℝ) :
   HasDerivAt (fun t : ℝ => f (r,t)) ((fderiv ℝ f (r,z)) (0,1)) z := by
   simpa only [Function.comp_def] using!
    (DI f hf (r,z)).hasFDerivAt.comp_hasDerivAt z ((hasDerivAt_const z r).prodMk (hasDerivAt_id z))
  have rEq (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) : RD f=(fun x => fderiv ℝ f x (1,0)) :=
   funext (fun x => (RP f hf x.1 x.2).deriv)
  have zEq (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) : ZD f=(fun x => fderiv ℝ f x (0,1)) :=
   funext (fun x => (ZP f hf x.1 x.2).deriv)
  have DF (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) : ContDiff ℝ N (fderiv ℝ f) :=
   (contDiff_infty_iff_fderiv.mp hf).2
  have rs (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) : ContDiff ℝ N (RD f) := by
   rw [rEq f hf]
   exact (DF f hf).clm_apply contDiff_const
  have zs (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) : ContDiff ℝ N (ZD f) := by
   rw [zEq f hf]
   exact (DF f hf).clm_apply contDiff_const
  have RHD (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) (r z : ℝ) :
   HasDerivAt (fun t : ℝ => f (t,z)) (RD f (r,z)) r := (RP f hf r z).differentiableAt.hasDerivAt
  have ZHD (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) (r z : ℝ) :
   HasDerivAt (fun t : ℝ => f (r,t)) (ZD f (r,z)) z := (ZP f hf r z).differentiableAt.hasDerivAt
  have rNeg (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) : RD (fun x => -f x)=(fun x => -RD f x) :=
   funext (fun x => (RHD f hf x.1 x.2).neg.deriv)
  have zNeg (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) : ZD (fun x => -f x)=(fun x => -ZD f x) :=
   funext (fun x => (ZHD f hf x.1 x.2).neg.deriv)
  have EV (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) (x v : ℝ×ℝ) :
   fderiv ℝ (fun a => fderiv ℝ f a v) x=
    (ContinuousLinearMap.apply ℝ ℝ v).comp (fderiv ℝ (fderiv ℝ f) x) := by
   have hd : Differentiable ℝ (fderiv ℝ f) :=
    ((DF f hf).of_le (by simp [N]) : ContDiff ℝ 1 (fderiv ℝ f)).differentiable_one
   exact ((ContinuousLinearMap.apply ℝ ℝ v).hasFDerivAt.comp x (hd x).hasFDerivAt).fderiv
  have COMM (f : (ℝ×ℝ) → ℝ) (hf : ContDiff ℝ N f) : RD (ZD f)=ZD (RD f) := by
   rw [rEq (ZD f) (zs f hf),zEq (RD f) (rs f hf),zEq f hf,rEq f hf]
   funext x
   rw [EV f hf x (0,1),EV f hf x (1,0)]
   simp only [ContinuousLinearMap.comp_apply,ContinuousLinearMap.apply_apply]
   exact (hf.contDiffAt.isSymmSndFDerivAt (by simp [N])).eq (1,0) (0,1)
  intro rho hrho heven hinner houter
  let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
  let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
  let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
  let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
  let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
  let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
  let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
  let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
  let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
  change ContDiff ℝ N (Function.uncurry U) ∧ _
  let yy : (ℝ×ℝ) → ℝ := Function.uncurry y
  let uu : (ℝ×ℝ) → ℝ := Function.uncurry U
  have cy : ContDiff ℝ N yy := (hrho.comp contDiff_fst).mul cY
  have cu : ContDiff ℝ N uu := (zs yy cy).neg
  have cp : ContDiff ℝ N (Function.uncurry p) := rs uu cu
  have cq : ContDiff ℝ N (Function.uncurry q) := zs uu cu
  have cpr : ContDiff ℝ N (Function.uncurry pr) := rs (RD uu) cp
  have cpz : ContDiff ℝ N (Function.uncurry pz) := zs (RD uu) cp
  have cqr : ContDiff ℝ N (Function.uncurry qr) := rs (ZD uu) cq
  have cqz : ContDiff ℝ N (Function.uncurry qz) := zs (ZD uu) cq
  have hpR (r z : ℝ) : DifferentiableAt ℝ (fun s : ℝ => p s z) r := (RHD (RD uu) cp r z).differentiableAt
  have hpZ (r z : ℝ) : DifferentiableAt ℝ (p r) z := (ZHD (RD uu) cp r z).differentiableAt
  have hqR (r z : ℝ) : DifferentiableAt ℝ (fun s : ℝ => q s z) r := (RHD (ZD uu) cq r z).differentiableAt
  have hqZ (r z : ℝ) : DifferentiableAt ℝ (q r) z := (ZHD (ZD uu) cq r z).differentiableAt
  have mixed (r z : ℝ) : pz r z=qr r z := congrFun (COMM uu cu).symm (r,z)
  have ye (r : ℝ) : y (-r)=y r := by
   funext z
   dsimp only [y]
   rw [heven r,evenY]
  have ue (r z : ℝ) : U (-r) z=U r z := by dsimp only [U];rw [ye r]
  have axis (z : ℝ) : p 0 z=0 := by
   have dh := RHD uu cu 0 z
   have dh' : HasDerivAt (fun r : ℝ => U r z) (p 0 z) (-(0:ℝ)) := dh
   have hn := dh'.comp (0:ℝ) (hasDerivAt_neg (0:ℝ))
   have he : (fun r : ℝ => U (-r) z)=(fun r => U r z) := funext (fun r => ue r z)
   have hh : HasDerivAt (fun r : ℝ => U r z) (-p 0 z) 0 := by
    simpa only [Function.comp_def,neg_zero,mul_neg,mul_one,he] using! hn
   have eqd : p 0 z= -p 0 z := dh.unique hh
   linarith only [eqd]
  have zeroD (f : ℝ → ℝ) (hf : ∀ r : ℝ, (2:ℝ)≤r → f r=0) (r : ℝ) (hr : 2≤r) : deriv f r=0 := by
   have hc : ∀ x ∈ Set.Icc (2:ℝ) (r+1),f x=(0:ℝ) := fun x hx => hf x hx.1
   have hh := (hasDerivWithinAt_const r (Set.Icc (2:ℝ) (r+1)) (0:ℝ)).congr_of_mem hc ⟨hr,by linarith⟩
   exact hh.deriv_eq_zero (uniqueDiffOn_Icc (by linarith : (2:ℝ)<r+1) r ⟨hr,by linarith⟩)
  have yz0 (r : ℝ) (hr : 2≤r) : y r=fun _ => 0 := by
   funext z
   dsimp only [y]
   rw [houter r (hr.trans (le_abs_self r)),zero_mul]
  have uz0 (r : ℝ) (hr : 2≤r) : U r=fun _ => 0 := by funext z;dsimp only [U];rw [yz0 r hr];simp
  have p0 (r z : ℝ) (hr : 2≤r) : p r z=0 := zeroD (fun s => U s z) (fun s hs => congrFun (uz0 s hs) z) r hr
  have q0 (r z : ℝ) (hr : 2≤r) : q r z=0 := by dsimp only [q];rw [uz0 r hr];simp
  have support (r z : ℝ) (hr : 2≤r) : p r z=0 ∧ q r z=0 ∧ pr r z=0 ∧ pz r z=0 ∧ qr r z=0 ∧ qz r z=0 := by
   refine ⟨p0 r z hr,q0 r z hr,zeroD (fun s => p s z) (fun s hs => p0 s z hs) r hr,?_,zeroD (fun s => q s z) (fun s hs => q0 s z hs) r hr,?_⟩
   · change deriv (p r) z=0
     rw [show p r=(fun _ : ℝ => 0) from funext (fun z => p0 r z hr)]
     simp
   · change deriv (q r) z=0
     rw [show q r=(fun _ : ℝ => 0) from funext (fun z => q0 r z hr)]
     simp
  have cyR : ContDiff ℝ N (RD yy) := rs yy cy
  have cyZ : ContDiff ℝ N (ZD yy) := zs yy cy
  have pExpr : RD uu=(fun x => -ZD (RD yy) x) := by
   change RD (fun x => -ZD yy x)=_
   rw [rNeg (ZD yy) cyZ,COMM yy cy]
  have prExpr : RD (RD uu)=(fun x => -ZD (RD (RD yy)) x) := by
   rw [pExpr,rNeg (ZD (RD yy)) (zs (RD yy) cyR),COMM (RD yy) cyR]
  have qExpr : ZD uu=(fun x => -ZD (ZD yy) x) := by
   change ZD (fun x => -ZD yy x)=_
   rw [zNeg (ZD yy) cyZ]
  have qzExpr : ZD (ZD uu)=(fun x => -ZD (ZD (ZD yy)) x) := by
   rw [qExpr,zNeg (ZD (ZD yy)) (zs (ZD yy) cyZ)]
  have D2 (f : ℝ → ℝ) : iteratedDeriv 2 f=deriv (deriv f) := by
   rw [show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one]
  have link (r z : ℝ) (hr : 0<r) : L5 U r z=deriv (Omega r) z := by
   have oz : Omega r=(fun z : ℝ => -(RD (RD yy) (r,z)+(3/r)*RD yy (r,z)+ZD (ZD yy) (r,z))) := by
    funext z
    dsimp only [Omega]
    rw [if_neg hr.ne']
    simp only [L5,D2]
    rfl
   have hd := (((ZHD (RD (RD yy)) (rs (RD yy) cyR) r z).add
    ((ZHD (RD yy) cyR r z).const_mul (3/r))).add
    (ZHD (ZD (ZD yy)) (zs (ZD yy) cyZ) r z)).neg
   have hd' : HasDerivAt
     (fun t : ℝ => -(RD (RD yy) (r,t)+(3/r)*RD yy (r,t)+ZD (ZD yy) (r,t)))
     (-(ZD (RD (RD yy)) (r,z)+(3/r)*ZD (RD yy) (r,z)+ZD (ZD (ZD yy)) (r,z))) z := hd
   rw [oz,hd'.deriv]
   simp only [L5,D2]
   change RD (RD uu) (r,z)+(3/r)*RD uu (r,z)+ZD (ZD uu) (r,z)=_
   rw [prExpr,pExpr,qzExpr]
   ring
  exact ⟨cu,cp,cq,cpr,cpz,cqr,cqz,hpR,hpZ,hqR,hqZ,mixed,axis,support,link⟩
end BRKWorkspace
