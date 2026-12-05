import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro GD SW
  let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
  let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ theta in (0:ℝ)..Real.pi,(Real.sin theta)^2*q (r*Real.cos theta) z)
  let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
  let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z => iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z
  have SA (f : (ℝ×ℝ)×ℝ → ℝ) (cf : ContDiff ℝ N f) (a b z : ℝ) :
   HasDerivAt (fun t : ℝ => f ((t,b),z)) (deriv (fun t : ℝ => f ((t,b),z)) a) a := by
   have cc := cf.comp (show ContDiff ℝ N (fun t : ℝ => ((t,b),z)) by fun_prop)
   exact (cc.differentiable (by simp [N]) a).hasDerivAt
  have SB (f : (ℝ×ℝ)×ℝ → ℝ) (cf : ContDiff ℝ N f) (a b z : ℝ) :
   HasDerivAt (fun t : ℝ => f ((a,t),z)) (deriv (fun t : ℝ => f ((a,t),z)) b) b := by
   have cc := cf.comp (show ContDiff ℝ N (fun t : ℝ => ((a,t),z)) by fun_prop)
   exact (cc.differentiable (by simp [N]) b).hasDerivAt
  have SZ (f : (ℝ×ℝ)×ℝ → ℝ) (cf : ContDiff ℝ N f) (a b z : ℝ) :
   HasDerivAt (fun t : ℝ => f ((a,b),t)) (deriv (fun t : ℝ => f ((a,b),t)) z) z := by
   have cc := cf.comp (show ContDiff ℝ N (fun t : ℝ => ((a,b),t)) by fun_prop)
   exact (cc.differentiable (by simp [N]) z).hasDerivAt
  have ADDa (f g : (ℝ×ℝ)×ℝ → ℝ) (cf : ContDiff ℝ N f) (cg : ContDiff ℝ N g) (a b z : ℝ) :
   deriv (fun t : ℝ => f ((t,b),z)+g ((t,b),z)) a=
   deriv (fun t : ℝ => f ((t,b),z)) a+deriv (fun t : ℝ => g ((t,b),z)) a :=
   ((SA f cf a b z).add (SA g cg a b z)).deriv
  have ADDb (f g : (ℝ×ℝ)×ℝ → ℝ) (cf : ContDiff ℝ N f) (cg : ContDiff ℝ N g) (a b z : ℝ) :
   deriv (fun t : ℝ => f ((a,t),z)+g ((a,t),z)) b=
   deriv (fun t : ℝ => f ((a,t),z)) b+deriv (fun t : ℝ => g ((a,t),z)) b :=
   ((SB f cf a b z).add (SB g cg a b z)).deriv
  have ADDz (f g : (ℝ×ℝ)×ℝ → ℝ) (cf : ContDiff ℝ N f) (cg : ContDiff ℝ N g) (a b z : ℝ) :
   deriv (fun t : ℝ => f ((a,b),t)+g ((a,b),t)) z=
   deriv (fun t : ℝ => f ((a,b),t)) z+deriv (fun t : ℝ => g ((a,b),t)) z :=
   ((SZ f cf a b z).add (SZ g cg a b z)).deriv
  have r2 (a b : ℝ) : (R a b)^2=a^2+b^2 := Real.sq_sqrt (by positivity)
  have Rzero (a b : ℝ) (hr : R a b=0) : a=0 ∧ b=0 := by
   have h := r2 a b
   rw [hr,zero_pow (by norm_num : (2:ℕ)≠0)] at h
   have aa : a^2=0 := by nlinarith only [h,sq_nonneg b]
   have bb : b^2=0 := by nlinarith only [h,sq_nonneg a]
   exact ⟨sq_eq_zero_iff.mp aa,sq_eq_zero_iff.mp bb⟩
  have RA (a b : ℝ) (hr : 0<R a b) : HasDerivAt (fun t : ℝ => R t b) (a/R a b) a := by
   have hn : a^2+b^2≠0 := by intro h;dsimp only [R] at hr;rw [h,Real.sqrt_zero] at hr;exact (lt_irrefl 0) hr
   have hh : HasDerivAt (fun t : ℝ => t^2+b^2) (2*a) a := by
    convert ((hasDerivAt_id a).pow 2).add_const (b^2) using 1 <;> (try ext t) <;> (try simp only [id_eq,Pi.pow_apply]) <;> ring
   convert hh.sqrt hn using 1 <;> dsimp only [R] <;> field_simp <;> ring
  have RB (a b : ℝ) (hr : 0<R a b) : HasDerivAt (fun t : ℝ => R a t) (b/R a b) b := by
   have hn : a^2+b^2≠0 := by intro h;dsimp only [R] at hr;rw [h,Real.sqrt_zero] at hr;exact (lt_irrefl 0) hr
   have hh : HasDerivAt (fun t : ℝ => a^2+t^2) (2*b) b := by
    convert (hasDerivAt_const b (a^2)).add ((hasDerivAt_id b).pow 2) using 1 <;> (try ext t) <;> (try simp only [id_eq,Pi.pow_apply,Pi.add_apply]) <;> ring
   convert hh.sqrt hn using 1 <;> dsimp only [R] <;> field_simp <;> ring
  change ∀ rho : ℝ → ℝ, _
  intro rho hrho rhoEven rhoInner rhoOuter
  let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
  let yc : (ℝ×ℝ)×ℝ → ℝ := fun x => y (R x.1.1 x.1.2) x.2
  let bc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x =>
   ((-x.1.1*deriv (y (R x.1.1 x.1.2)) x.2,-x.1.2*deriv (y (R x.1.1 x.1.2)) x.2),
    2*y (R x.1.1 x.1.2) x.2+R x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (R x.1.1 x.1.2))
  let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
  let Oc : (ℝ×ℝ)×ℝ → ℝ := fun x => Omega (R x.1.1 x.1.2) x.2
  change ∀ chi : ℝ → ℝ, _
  intro chi hchi chiEven chiInner chiOuter d hd hdmax gamma sigma
  let ell : ℝ := (d^4)⁻¹
  let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
  let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
  let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
  let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
  let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*A (z/ell)+sigma*g r*B z)
  let Fc : (ℝ×ℝ)×ℝ → ℝ := fun x => F (R x.1.1 x.1.2) x.2
  let wc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => ((-x.1.2*Fc x,x.1.1*Fc x),0)
  let uc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => bc x+wc x
  let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
  let u1 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).1.1
  let u2 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).1.2
  let u3 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).2
  let curl1 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (fun t : ℝ => u3 a t z) b-deriv (u2 a b) z
  let curl2 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (u1 a b) z-deriv (fun t : ℝ => u3 t b z) a
  let curl3 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (fun t : ℝ => u2 t b z) a-deriv (fun t : ℝ => u1 a t z) b
  change ContDiff ℝ N uc ∧
  (∀ a b z : ℝ,
   deriv (fun t : ℝ => u1 t b z) a+deriv (fun t : ℝ => u2 a t z) b+deriv (u3 a b) z=0 ∧
   curl1 a b z= -b*Oc ((a,b),z)+a*J (R a b) z ∧
   curl2 a b z= a*Oc ((a,b),z)+b*J (R a b) z ∧
   curl3 a b z=2*F (R a b) z+R a b*deriv (fun r : ℝ => F r z) (R a b)) ∧
  (∀ a b z : ℝ, 0<R a b → (a*curl2 a b z-b*curl1 a b z)/(R a b)^2=Oc ((a,b),z)) ∧
  (tsupport Fc ⊆ {x : (ℝ×ℝ)×ℝ | R x.1.1 x.1.2≤(1/2:ℝ)}) ∧
  (tsupport Oc ⊆ {x : (ℝ×ℝ)×ℝ | 1≤R x.1.1 x.1.2 ∧ R x.1.1 x.1.2≤2}) ∧
  (∀ z : ℝ, Oc ((0,0),z)=0 ∧ curl1 0 0 z=0 ∧ curl2 0 0 z=0 ∧ curl3 0 0 z=2*F 0 z) ∧
  (∀ a b z theta : ℝ,
   uc ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
   (((uc ((a,b),z)).1.1*Real.cos theta-(uc ((a,b),z)).1.2*Real.sin theta,
     (uc ((a,b),z)).1.1*Real.sin theta+(uc ((a,b),z)).1.2*Real.cos theta),(uc ((a,b),z)).2))
  
  obtain ⟨sf,sw,su,so,hsf,hsw,hsu,hso,cf,cw,cu,vanish,jets,axis⟩ := SW rho hrho rhoEven rhoInner rhoOuter chi hchi chiEven chiInner chiOuter d hd hdmax gamma sigma
  obtain ⟨cbg,co,ident,supportO,offO,axisO⟩ := GD rho hrho rhoEven rhoInner rhoOuter
  let b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z
  let b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z
  let b3 : ℝ → ℝ → ℝ → ℝ := fun a b z => 2*y (R a b) z+R a b*deriv (fun r : ℝ => y r z) (R a b)
  let w1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*Fc ((a,b),z)
  let w2 : ℝ → ℝ → ℝ → ℝ := fun a b z => a*Fc ((a,b),z)
  have cb : ContDiff ℝ N bc := cbg
  have cb1 : ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => b1 x.1.1 x.1.2 x.2) := contDiff_fst.comp (contDiff_fst.comp cb)
  have cb2 : ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => b2 x.1.1 x.1.2 x.2) := contDiff_snd.comp (contDiff_fst.comp cb)
  have cw1 : ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => w1 x.1.1 x.1.2 x.2) := contDiff_fst.comp (contDiff_fst.comp cw)
  have cw2 : ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => w2 x.1.1 x.1.2 x.2) := contDiff_snd.comp (contDiff_fst.comp cw)
  have ocid (a b z : ℝ) : (if 0<R a b then -L5 y (R a b) z else 0)=Oc ((a,b),z) := by
   dsimp only [Oc,Omega]
   by_cases h : R a b=0
   · simp only [h,lt_self_iff_false,ite_false,ite_true]
   · have hp : 0<R a b := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm h)
     simp only [hp,h,ite_true,ite_false]
  have old (a b z : ℝ) :
   deriv (fun t : ℝ => b1 t b z) a+deriv (fun t : ℝ => b2 a t z) b+deriv (b3 a b) z=0 ∧
   deriv (fun t : ℝ => b3 a t z) b-deriv (b2 a b) z= -b*Oc ((a,b),z) ∧
   deriv (b1 a b) z-deriv (fun t : ℝ => b3 t b z) a=a*Oc ((a,b),z) ∧
   deriv (fun t : ℝ => b2 t b z) a-deriv (fun t : ℝ => b1 a t z) b=0 := by
   have hh := ident a b z
   change _ ∧ _= -b*(if 0<R a b then -L5 y (R a b) z else 0) ∧ _=a*(if 0<R a b then -L5 y (R a b) z else 0) ∧ _ at hh
   rwa [ocid a b z] at hh
  have cd : ContDiff ℝ N (fun r : ℝ => r^2+d^2) := by fun_prop
  have cff : ContDiff ℝ N f := hchi.div cd (fun r => (by positivity : 0<r^2+d^2).ne')
  have cgg : ContDiff ℝ N g := ((hchi.mul (cd.log (fun r => (by positivity : 0<r^2+d^2).ne'))).neg).div_const 2
  have crF (z : ℝ) : ContDiff ℝ N (fun r : ℝ => F r z) := by dsimp only [F];fun_prop
  have da (a b z : ℝ) (hr : 0<R a b) :
   deriv (fun t : ℝ => Fc ((t,b),z)) a=deriv (fun r : ℝ => F r z) (R a b)*(a/R a b) := by
   exact (((crF z).differentiable (by simp [N]) (R a b)).hasDerivAt.comp a (RA a b hr)).deriv
  have db (a b z : ℝ) (hr : 0<R a b) :
   deriv (fun t : ℝ => Fc ((a,t),z)) b=deriv (fun r : ℝ => F r z) (R a b)*(b/R a b) := by
   exact (((crF z).differentiable (by simp [N]) (R a b)).hasDerivAt.comp b (RB a b hr)).deriv
  have wd (a b z : ℝ) :
   -b*deriv (fun t : ℝ => Fc ((t,b),z)) a+a*deriv (fun t : ℝ => Fc ((a,t),z)) b=0 := by
   by_cases hr : R a b=0
   · obtain ⟨ha,hb⟩ := Rzero a b hr
     simp only [ha,hb,neg_zero,zero_mul,add_zero]
   · have hp : 0<R a b := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm hr)
     rw [da a b z hp,db a b z hp]
     ring
  have euler (a b z : ℝ) :
   a*deriv (fun t : ℝ => Fc ((t,b),z)) a+b*deriv (fun t : ℝ => Fc ((a,t),z)) b=
   R a b*deriv (fun r : ℝ => F r z) (R a b) := by
   by_cases hr : R a b=0
   · obtain ⟨ha,hb⟩ := Rzero a b hr
     simp [ha,hb,R]
   · have hp : 0<R a b := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm hr)
     rw [da a b z hp,db a b z hp]
     calc
      _ = deriv (fun r : ℝ => F r z) (R a b)*((a^2+b^2)/R a b) := by ring
      _ = deriv (fun r : ℝ => F r z) (R a b)*((R a b)^2/R a b) := by rw [r2]
      _ = _ := by field_simp [hr] <;> ring
  have w1a (a b z : ℝ) : deriv (fun t : ℝ => w1 t b z) a= -b*deriv (fun t : ℝ => Fc ((t,b),z)) a :=
   ((SA Fc cf a b z).const_mul (-b)).deriv
  have w2b (a b z : ℝ) : deriv (fun t : ℝ => w2 a t z) b=a*deriv (fun t : ℝ => Fc ((a,t),z)) b :=
   ((SB Fc cf a b z).const_mul a).deriv
  have w2a (a b z : ℝ) : deriv (fun t : ℝ => w2 t b z) a=Fc ((a,b),z)+a*deriv (fun t : ℝ => Fc ((t,b),z)) a := by
   have he : (id*(fun t : ℝ => Fc ((t,b),z)))=(fun t : ℝ => t*Fc ((t,b),z)) := rfl
   have h := ((hasDerivAt_id a).mul (SA Fc cf a b z)).deriv
   rw [he] at h
   simpa only [w2,id_eq,one_mul] using h
  have w1b (a b z : ℝ) : deriv (fun t : ℝ => w1 a t z) b= -Fc ((a,b),z)-b*deriv (fun t : ℝ => Fc ((a,t),z)) b := by
   have he : ((-id)*(fun t : ℝ => Fc ((a,t),z)))=(fun t : ℝ => -t*Fc ((a,t),z)) := rfl
   have h := ((hasDerivAt_id b).neg.mul (SB Fc cf a b z)).deriv
   rw [he] at h
   simpa only [w1,id_eq,Pi.neg_apply,neg_one_mul,sub_eq_add_neg,neg_mul,one_mul] using h
  have w1z (a b z : ℝ) : deriv (w1 a b) z=b*J (R a b) z := by
   have h := ((SZ Fc cf a b z).const_mul (-b)).deriv
   simpa only [w1,J,Fc,mul_neg,neg_mul] using h
  have w2z (a b z : ℝ) : deriv (w2 a b) z= -a*J (R a b) z := by
   have h := ((SZ Fc cf a b z).const_mul a).deriv
   simpa only [w2,J,Fc,mul_neg,neg_mul,neg_neg] using h
  have u1eq : u1=(fun a b z : ℝ => b1 a b z+w1 a b z) := rfl
  have u2eq : u2=(fun a b z : ℝ => b2 a b z+w2 a b z) := rfl
  have u3eq : u3=b3 := by funext a b z;simp only [u3,uc,bc,wc,b3,Prod.snd_add,add_zero]
  have u1a (a b z : ℝ) : deriv (fun t : ℝ => u1 t b z) a=deriv (fun t : ℝ => b1 t b z) a+deriv (fun t : ℝ => w1 t b z) a := by rw [u1eq];exact ADDa _ _ cb1 cw1 a b z
  have u2a (a b z : ℝ) : deriv (fun t : ℝ => u2 t b z) a=deriv (fun t : ℝ => b2 t b z) a+deriv (fun t : ℝ => w2 t b z) a := by rw [u2eq];exact ADDa _ _ cb2 cw2 a b z
  have u1b (a b z : ℝ) : deriv (fun t : ℝ => u1 a t z) b=deriv (fun t : ℝ => b1 a t z) b+deriv (fun t : ℝ => w1 a t z) b := by rw [u1eq];exact ADDb _ _ cb1 cw1 a b z
  have u2b (a b z : ℝ) : deriv (fun t : ℝ => u2 a t z) b=deriv (fun t : ℝ => b2 a t z) b+deriv (fun t : ℝ => w2 a t z) b := by rw [u2eq];exact ADDb _ _ cb2 cw2 a b z
  have u1z (a b z : ℝ) : deriv (u1 a b) z=deriv (b1 a b) z+deriv (w1 a b) z := by rw [u1eq];exact ADDz _ _ cb1 cw1 a b z
  have u2z (a b z : ℝ) : deriv (u2 a b) z=deriv (b2 a b) z+deriv (w2 a b) z := by rw [u2eq];exact ADDz _ _ cb2 cw2 a b z
  have full (a b z : ℝ) :
   deriv (fun t : ℝ => u1 t b z) a+deriv (fun t : ℝ => u2 a t z) b+deriv (u3 a b) z=0 ∧
   curl1 a b z= -b*Oc ((a,b),z)+a*J (R a b) z ∧
   curl2 a b z= a*Oc ((a,b),z)+b*J (R a b) z ∧
   curl3 a b z=2*F (R a b) z+R a b*deriv (fun r : ℝ => F r z) (R a b) := by
   have h := old a b z
   refine ⟨?_,?_,?_,?_⟩
   · rw [u1a,u2b,u3eq,w1a,w2b]
     linarith only [h.1,wd a b z]
   · dsimp only [curl1]
     rw [u3eq,u2z,w2z]
     linarith only [h.2.1]
   · dsimp only [curl2]
     rw [u1z,u3eq,w1z]
     linarith only [h.2.2.1]
   · dsimp only [curl3]
     rw [u2a,u1b,w2a,w1b]
     change _=2*Fc ((a,b),z)+_
     linarith only [h.2.2.2,euler a b z]
  have cr : Continuous (fun x : (ℝ×ℝ)×ℝ => R x.1.1 x.1.2) := by dsimp only [R];fun_prop
  have suppF : tsupport Fc ⊆ {x : (ℝ×ℝ)×ℝ | R x.1.1 x.1.2≤(1/2:ℝ)} := by
   apply closure_minimal _ (isClosed_le cr continuous_const)
   intro x hx
   by_contra hn
   exact hx ((vanish x (le_of_not_ge hn)).1)
  have outO (x : (ℝ×ℝ)×ℝ) (hx : R x.1.1 x.1.2<1 ∨ 2<R x.1.1 x.1.2) : Oc x=0 := by
   have hh := supportO x hx
   change (if 0<R x.1.1 x.1.2 then -L5 y (R x.1.1 x.1.2) x.2 else 0)=0 at hh
   rwa [ocid x.1.1 x.1.2 x.2] at hh
  have suppO : tsupport Oc ⊆ {x : (ℝ×ℝ)×ℝ | 1≤R x.1.1 x.1.2 ∧ R x.1.1 x.1.2≤2} := by
   apply closure_minimal _ ((isClosed_le continuous_const cr).inter (isClosed_le cr continuous_const))
   intro x hx
   exact ⟨not_lt.mp (fun hr => hx (outO x (Or.inl hr))),not_lt.mp (fun hr => hx (outO x (Or.inr hr)))⟩
  refine ⟨cu,full,?_,suppF,suppO,?_,?_⟩
  · intro a b z hp
    rw [(full a b z).2.1,(full a b z).2.2.1]
    calc
     _ = ((a^2+b^2)*Oc ((a,b),z))/(R a b)^2 := by ring
     _ = ((R a b)^2*Oc ((a,b),z))/(R a b)^2 := by rw [r2]
     _ = _ := by field_simp [hp.ne']
  · intro z
    have ho : Oc ((0,0),z)=0 := by norm_num [Oc,Omega,R]
    refine ⟨ho,?_,?_,?_⟩
    · rw [(full 0 0 z).2.1];ring
    · rw [(full 0 0 z).2.2.1];ring
    · rw [(full 0 0 z).2.2.2];norm_num [R]
  · intro a b z theta
    have rt : R (a*Real.cos theta-b*Real.sin theta) (a*Real.sin theta+b*Real.cos theta)=R a b := by
     dsimp only [R]
     congr 1
     have hs := Real.sin_sq_add_cos_sq theta
     nlinarith only [congrArg (fun t : ℝ => a^2*t) hs,congrArg (fun t : ℝ => b^2*t) hs]
    have form (a b z : ℝ) : uc ((a,b),z)=
     ((-a*deriv (y (R a b)) z-b*F (R a b) z,-b*deriv (y (R a b)) z+a*F (R a b) z),
      2*y (R a b) z+R a b*deriv (fun r : ℝ => y r z) (R a b)) := by
     simp only [uc,bc,wc,Fc,Prod.fst_add,Prod.snd_add,add_zero]
     ext <;> dsimp only [Prod.fst_add,Prod.snd_add,Prod.fst,Prod.snd] <;> ring
    simp only [form,rt,Prod.fst,Prod.snd]
    ext <;> ring
end BRKWorkspace
