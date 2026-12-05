import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro HS HC
  let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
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
  let a : ℝ := 1/4
  let b : ℝ := 1/2
  change ∀ chi : ℝ → ℝ, _
  intro chi hchi chiEven chiInner chiOuter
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
  let FS : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma s r z =>
   gamma*(chi r/(r^2+d^2)*Real.exp (-((z/((d^4)⁻¹))^2))+s*(-(chi r*Real.log (r^2+d^2))/2)*(-2*z*Real.exp (-(z^2))))
  change ∀ d : ℝ,0<d → d≤(1/4:ℝ) → ∀ gamma s : ℝ,
  Geo (FS d gamma s) ∧ (∀ r z : ℝ,0≤r → (r<1 ∨ 2<r) → Omega r z=0)
  
  classical
  have id2 (f : ℝ → ℝ) : iteratedDeriv 2 f=deriv (deriv f) := by
   rw [show (2:ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one]
  have coord (H : ℝ → ℝ → ℝ) (r z : ℝ) (hr : 0≤r) :
   Cart H ((r,0),z)=((br r z,r*H r z),bz r z) := by
   have rr : Rad r 0=r := by
    change Real.sqrt (r^2+(0:ℝ)^2)=r
    have hz : (0:ℝ)^2=0 := by norm_num
    rw [hz,add_zero,Real.sqrt_sq_eq_abs,abs_of_nonneg hr]
   dsimp only [Cart,Fc]
   rw [rr]
   dsimp only [br,bz,U]
   ext <;> dsimp only <;> ring
  have geo (d : ℝ) (hd : 0<d) (hdmax : d≤(1/4:ℝ)) (gamma s : ℝ) : Geo (FS d gamma s) := by
   let bc : ((ℝ×ℝ)×ℝ) → ((ℝ×ℝ)×ℝ) := fun x =>
    ((-x.1.1*deriv (y (Rad x.1.1 x.1.2)) x.2,-x.1.2*deriv (y (Rad x.1.1 x.1.2)) x.2),
     2*y (Rad x.1.1 x.1.2) x.2+Rad x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (Rad x.1.1 x.1.2))
   let wc : ((ℝ×ℝ)×ℝ) → ((ℝ×ℝ)×ℝ) := fun x => ((-x.1.2*Fc (FS d gamma s) x,x.1.1*Fc (FS d gamma s) x),0)
   let uc : ((ℝ×ℝ)×ℝ) → ((ℝ×ℝ)×ℝ) := fun x => bc x+wc x
   have heq : uc=Cart (FS d gamma s) := by
    funext x
    ext <;> dsimp only [uc,bc,wc,Cart,Fc,Prod.fst_add,Prod.snd_add] <;> ring
   rcases HS rho hrho rhoEven rhoInner rhoOuter chi hchi chiEven chiInner chiOuter d hd hdmax gamma s with
    ⟨sf,sw,su,so,fs,ws,us,os,rest⟩
   rcases HC rho hrho rhoEven rhoInner rhoOuter chi hchi chiEven chiInner chiOuter d hd hdmax gamma s with
    ⟨smooth,dc,recovery,suppF,suppO,axis,rot⟩
   simp only [id2] at os recovery suppO axis
   dsimp only [Geo,u1,u2,u3,curl1,curl2,curl3]
   rw [←heq]
   refine ⟨⟨su,us⟩,⟨so,os⟩,(fun a b z => (dc a b z).1),recovery,suppF,suppO,axis,rot,?_⟩
   intro r z hr
   rw [heq]
   exact coord (FS d gamma s) r z hr
  intro d hd hdmax gamma s
  have hg := geo d hd hdmax gamma s
  refine ⟨hg,?_⟩
  have ho : ∀ r z : ℝ,0≤r → (r<1 ∨ 2<r) → Omega r z=0 := by
    intro r z hr houtside
    have rr : Rad r 0=r := by
     change Real.sqrt (r^2+(0:ℝ)^2)=r
     have hz : (0:ℝ)^2=0 := by norm_num
     rw [hz,add_zero,Real.sqrt_sq_eq_abs,abs_of_nonneg hr]
    by_contra hn
    have hn' : Oc ((r,0),z)≠0 := by simpa only [Oc,rr] using hn
    have ht : ((r,0),z)∈tsupport Oc := subset_closure hn'
    have hp := hg.2.2.2.2.2.1 ht
    change 1≤Rad r 0 ∧ Rad r 0≤2 at hp
    rw [rr] at hp
    rcases houtside with h | h <;> linarith only [hp.1,hp.2,h]
  exact ho
end BRKWorkspace
