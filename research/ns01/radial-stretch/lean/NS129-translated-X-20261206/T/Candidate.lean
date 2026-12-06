import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro HG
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
  let Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)
  change ∀ d : ℝ,0<d → d≤(1/4:ℝ) → ∀ gamma s L : ℝ,
  Geo (Tau L (FS d gamma s)) ∧ (∀ r z : ℝ,0≤r → (r<1 ∨ 2<r) → Omega r z=0)
  
  have transport (F : ℝ→ℝ→ℝ) (hF : Geo F) (hZ : Geo (fun _ _ : ℝ => 0)) (L : ℝ) : Geo (Tau L F) := by
   as_aux_lemma =>
    classical
    let E := (ℝ×ℝ)×ℝ
    let Z : ℝ→ℝ→ℝ := fun _ _ => 0
    change Geo Z at hZ
    rcases hF with ⟨⟨sf,ef⟩,⟨so,eo⟩,divF,recF,suppF,suppO,axisF,rotF,coordF⟩
    rcases hZ with ⟨⟨sz,ez⟩,oz,divZ,recZ,suppZ,suppOZ,axisZ,rotZ,coordZ⟩
    let S : E → E := fun x => ((x.1.1,x.1.2),x.2-L)
    let c : E := ((0,0),L)
    have se : S=(fun x : E => x-c) := by
     funext x
     apply Prod.ext
     · apply Prod.ext
       · change x.1.1=x.1.1-0;ring
       · change x.1.2=x.1.2-0;ring
     · rfl
    have ht : S.HasTemperateGrowth := by rw [se];fun_prop
    have hu : ∃ k : ℕ,∃ C : ℝ,∀ x : E,‖x‖≤C*(1+‖S x‖)^k := by
     refine ⟨1,1+‖c‖,?_⟩
     intro x
     simp only [pow_one]
     rw [congrFun se x]
     have hn : ‖x‖≤‖x-c‖+‖c‖ := by
      calc
       _ = ‖(x-c)+c‖ := by rw [sub_add_cancel]
       _ ≤ _ := norm_add_le _ _
     nlinarith only [hn,norm_nonneg (x-c),norm_nonneg c,mul_nonneg (norm_nonneg c) (norm_nonneg (x-c))]
    let sh : SchwartzMap E E →L[ℝ] SchwartzMap E E := SchwartzMap.compCLM ℝ ht hu
    let su : SchwartzMap E E := sz+sh (sf-sz)
    have he : Cart (Tau L F)=(fun x : E => Cart Z x+Cart F (S x)-Cart Z (S x)) := by
     funext x
     ext <;> simp only [Cart,Fc,Tau,S,Z,Prod.fst_add,Prod.snd_add,Prod.fst_sub,Prod.snd_sub] <;> ring
    have esu (x : E) : su x=Cart (Tau L F) x := by
     change sz x+(sf (S x)-sz (S x))=Cart (Tau L F) x
     rw [ez x,ef (S x),ez (S x)]
     simpa only [add_sub_assoc] using (congrFun he x).symm
    have df : Differentiable ℝ (Cart F) := by
     have ee : (fun x : E => sf x)=Cart F := funext ef
     rw [←ee]
     exact sf.differentiable
    have dz : Differentiable ℝ (Cart Z) := by
     have ee : (fun x : E => sz x)=Cart Z := funext ez
     rw [←ee]
     exact sz.differentiable
    let v : Fin 3 → (ℝ→ℝ→ℝ) → E → ℝ := fun j H x => ![u1 H x.1.1 x.1.2 x.2,u2 H x.1.1 x.1.2 x.2,u3 H x.1.1 x.1.2 x.2] j
    have dv (j : Fin 3) (H : ℝ→ℝ→ℝ) (dH : Differentiable ℝ (Cart H)) : Differentiable ℝ (v j H) := by
     fin_cases j
     · exact dH.fst.fst
     · exact dH.fst.snd
     · exact dH.snd
    have hv (j : Fin 3) (x : E) : v j (Tau L F) x=v j Z x+v j F (S x)-v j Z (S x) := by
     fin_cases j <;> dsimp only [v,u1,u2,u3]
     all_goals rw [he]
     all_goals rfl
    have PX (f g h : E→ℝ) (df : Differentiable ℝ f) (dg : Differentiable ℝ g) (dh : Differentiable ℝ h) (a b z : ℝ) :
     deriv (fun t : ℝ => f ((t,b),z)+g ((t,b),z-L)-h ((t,b),z-L)) a=
     deriv (fun t : ℝ => f ((t,b),z)) a+deriv (fun t : ℝ => g ((t,b),z-L)) a-deriv (fun t : ℝ => h ((t,b),z-L)) a := by
     have f' : Differentiable ℝ (fun t : ℝ => f ((t,b),z)) := df.comp (by fun_prop)
     have g' : Differentiable ℝ (fun t : ℝ => g ((t,b),z-L)) := dg.comp (by fun_prop)
     have h' : Differentiable ℝ (fun t : ℝ => h ((t,b),z-L)) := dh.comp (by fun_prop)
     exact ((f'.differentiableAt.hasDerivAt.add g'.differentiableAt.hasDerivAt).sub h'.differentiableAt.hasDerivAt).deriv
    have PY (f g h : E→ℝ) (df : Differentiable ℝ f) (dg : Differentiable ℝ g) (dh : Differentiable ℝ h) (a b z : ℝ) :
     deriv (fun t : ℝ => f ((a,t),z)+g ((a,t),z-L)-h ((a,t),z-L)) b=
     deriv (fun t : ℝ => f ((a,t),z)) b+deriv (fun t : ℝ => g ((a,t),z-L)) b-deriv (fun t : ℝ => h ((a,t),z-L)) b := by
     have f' : Differentiable ℝ (fun t : ℝ => f ((a,t),z)) := df.comp (by fun_prop)
     have g' : Differentiable ℝ (fun t : ℝ => g ((a,t),z-L)) := dg.comp (by fun_prop)
     have h' : Differentiable ℝ (fun t : ℝ => h ((a,t),z-L)) := dh.comp (by fun_prop)
     exact ((f'.differentiableAt.hasDerivAt.add g'.differentiableAt.hasDerivAt).sub h'.differentiableAt.hasDerivAt).deriv
    have PZ (f g h : E→ℝ) (df : Differentiable ℝ f) (dg : Differentiable ℝ g) (dh : Differentiable ℝ h) (a b z : ℝ) :
     deriv (fun t : ℝ => f ((a,b),t)+g ((a,b),t-L)-h ((a,b),t-L)) z=
     deriv (fun t : ℝ => f ((a,b),t)) z+deriv (fun t : ℝ => g ((a,b),t)) (z-L)-deriv (fun t : ℝ => h ((a,b),t)) (z-L) := by
     have f' : Differentiable ℝ (fun t : ℝ => f ((a,b),t)) := df.comp (by fun_prop)
     have g' : Differentiable ℝ (fun t : ℝ => g ((a,b),t)) := dg.comp (by fun_prop)
     have h' : Differentiable ℝ (fun t : ℝ => h ((a,b),t)) := dh.comp (by fun_prop)
     have gs := HasDerivAt.comp_sub_const z L (g'.differentiableAt.hasDerivAt)
     have hs := HasDerivAt.comp_sub_const z L (h'.differentiableAt.hasDerivAt)
     exact ((f'.differentiableAt.hasDerivAt.add gs).sub hs).deriv
    have Xj (j : Fin 3) (a b z : ℝ) :
     deriv (fun t : ℝ => v j (Tau L F) ((t,b),z)) a=
     deriv (fun t : ℝ => v j Z ((t,b),z)) a+deriv (fun t : ℝ => v j F ((t,b),z-L)) a-deriv (fun t : ℝ => v j Z ((t,b),z-L)) a := by
     have hh : (fun t : ℝ => v j (Tau L F) ((t,b),z))=(fun t : ℝ => v j Z ((t,b),z)+v j F ((t,b),z-L)-v j Z ((t,b),z-L)) := funext (fun t => hv j ((t,b),z))
     rw [hh]
     exact PX _ _ _ (dv j Z dz) (dv j F df) (dv j Z dz) a b z
    have Yj (j : Fin 3) (a b z : ℝ) :
     deriv (fun t : ℝ => v j (Tau L F) ((a,t),z)) b=
     deriv (fun t : ℝ => v j Z ((a,t),z)) b+deriv (fun t : ℝ => v j F ((a,t),z-L)) b-deriv (fun t : ℝ => v j Z ((a,t),z-L)) b := by
     have hh : (fun t : ℝ => v j (Tau L F) ((a,t),z))=(fun t : ℝ => v j Z ((a,t),z)+v j F ((a,t),z-L)-v j Z ((a,t),z-L)) := funext (fun t => hv j ((a,t),z))
     rw [hh]
     exact PY _ _ _ (dv j Z dz) (dv j F df) (dv j Z dz) a b z
    have Zj (j : Fin 3) (a b z : ℝ) :
     deriv (fun t : ℝ => v j (Tau L F) ((a,b),t)) z=
     deriv (fun t : ℝ => v j Z ((a,b),t)) z+deriv (fun t : ℝ => v j F ((a,b),t)) (z-L)-deriv (fun t : ℝ => v j Z ((a,b),t)) (z-L) := by
     have hh : (fun t : ℝ => v j (Tau L F) ((a,b),t))=(fun t : ℝ => v j Z ((a,b),t)+v j F ((a,b),t-L)-v j Z ((a,b),t-L)) := funext (fun t => hv j ((a,b),t))
     rw [hh]
     exact PZ _ _ _ (dv j Z dz) (dv j F df) (dv j Z dz) a b z
    have v0 (H : ℝ→ℝ→ℝ) (x : E) : v 0 H x=u1 H x.1.1 x.1.2 x.2 := rfl
    have v1 (H : ℝ→ℝ→ℝ) (x : E) : v 1 H x=u2 H x.1.1 x.1.2 x.2 := rfl
    have v2 (H : ℝ→ℝ→ℝ) (x : E) : v 2 H x=u3 H x.1.1 x.1.2 x.2 := rfl
    have dd (a b z : ℝ) : deriv (fun t : ℝ => u1 (Tau L F) t b z) a+deriv (fun t : ℝ => u2 (Tau L F) a t z) b+deriv (u3 (Tau L F) a b) z=0 := by
     have h1 := Xj 0 a b z
     have h2 := Yj 1 a b z
     have h3 := Zj 2 a b z
     simp only [v0,v1,v2] at h1 h2 h3
     linarith only [h1,h2,h3,divZ a b z,divF a b (z-L),divZ a b (z-L)]
    have hc1 (a b z : ℝ) : curl1 (Tau L F) a b z=curl1 Z a b z+curl1 F a b (z-L)-curl1 Z a b (z-L) := by
     have h1 := Yj 2 a b z
     have h2 := Zj 1 a b z
     simp only [v0,v1,v2] at h1 h2
     dsimp only [curl1]
     linarith only [h1,h2]
    have hc2 (a b z : ℝ) : curl2 (Tau L F) a b z=curl2 Z a b z+curl2 F a b (z-L)-curl2 Z a b (z-L) := by
     have h1 := Zj 0 a b z
     have h2 := Xj 2 a b z
     simp only [v0,v1,v2] at h1 h2
     dsimp only [curl2]
     linarith only [h1,h2]
    have hc3 (a b z : ℝ) : curl3 (Tau L F) a b z=curl3 Z a b z+curl3 F a b (z-L)-curl3 Z a b (z-L) := by
     have h1 := Xj 1 a b z
     have h2 := Yj 0 a b z
     simp only [v0,v1,v2] at h1 h2
     dsimp only [curl3]
     linarith only [h1,h2]
    have recovery (a b z : ℝ) (hr : 0<Rad a b) : (a*curl2 (Tau L F) a b z-b*curl1 (Tau L F) a b z)/(Rad a b)^2=Oc ((a,b),z) := by
     calc
      _ = (a*curl2 Z a b z-b*curl1 Z a b z)/(Rad a b)^2+(a*curl2 F a b (z-L)-b*curl1 F a b (z-L))/(Rad a b)^2-(a*curl2 Z a b (z-L)-b*curl1 Z a b (z-L))/(Rad a b)^2 := by rw [hc1,hc2];ring
      _ = Oc ((a,b),z)+Oc ((a,b),z-L)-Oc ((a,b),z-L) := by rw [recZ a b z hr,recF a b (z-L) hr,recZ a b (z-L) hr]
      _ = _ := by ring
    have suppTau : tsupport (Fc (Tau L F)) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)} := by
     change closure (Function.support (Fc (Tau L F))) ⊆ _
     apply closure_minimal
     · intro x hx
       by_contra hn
       have hh : Fc F (S x)=0 := by
        by_contra hne
        have hp := suppF (subset_closure hne)
        exact hn hp
       exact hx hh
     · exact isClosed_le (by dsimp only [Rad];fun_prop) continuous_const
    have axZ (z : ℝ) : curl1 Z 0 0 z=0 ∧ curl2 Z 0 0 z=0 ∧ curl3 Z 0 0 z=0 := by
     refine ⟨(axisZ z).2.1,(axisZ z).2.2.1,?_⟩
     simpa only [Z,mul_zero] using (axisZ z).2.2.2
    have axes (z : ℝ) : Oc ((0,0),z)=0 ∧ curl1 (Tau L F) 0 0 z=0 ∧ curl2 (Tau L F) 0 0 z=0 ∧ curl3 (Tau L F) 0 0 z=2*Tau L F 0 z := by
     refine ⟨(axisZ z).1,?_,?_,?_⟩
     · rw [hc1,(axZ z).1,(axisF (z-L)).2.1,(axZ (z-L)).1];ring
     · rw [hc2,(axZ z).2.1,(axisF (z-L)).2.2.1,(axZ (z-L)).2.1];ring
     · rw [hc3,(axZ z).2.2,(axisF (z-L)).2.2.2,(axZ (z-L)).2.2]
       dsimp only [Tau]
       ring
    let Rot : ℝ → E → E := fun t x => ((x.1.1*Real.cos t-x.1.2*Real.sin t,x.1.1*Real.sin t+x.1.2*Real.cos t),x.2)
    have rF (x : E) (t : ℝ) : Cart F (Rot t x)=Rot t (Cart F x) := rotF x.1.1 x.1.2 x.2 t
    have rZ (x : E) (t : ℝ) : Cart Z (Rot t x)=Rot t (Cart Z x) := rotZ x.1.1 x.1.2 x.2 t
    have rotations (a b z t : ℝ) : Cart (Tau L F) ((a*Real.cos t-b*Real.sin t,a*Real.sin t+b*Real.cos t),z)=
     (((Cart (Tau L F) ((a,b),z)).1.1*Real.cos t-(Cart (Tau L F) ((a,b),z)).1.2*Real.sin t,
       (Cart (Tau L F) ((a,b),z)).1.1*Real.sin t+(Cart (Tau L F) ((a,b),z)).1.2*Real.cos t),(Cart (Tau L F) ((a,b),z)).2) := by
     let x : E := ((a,b),z)
     change Cart (Tau L F) (Rot t x)=Rot t (Cart (Tau L F) x)
     calc
      _ = Cart Z (Rot t x)+Cart F (S (Rot t x))-Cart Z (S (Rot t x)) := congrFun he _
      _ = Rot t (Cart Z x)+Rot t (Cart F (S x))-Rot t (Cart Z (S x)) := by
       change Cart Z (Rot t x)+Cart F (Rot t (S x))-Cart Z (Rot t (S x))=_
       rw [rZ x t,rF (S x) t,rZ (S x) t]
      _ = Rot t (Cart Z x+Cart F (S x)-Cart Z (S x)) := by
       let p : E := Cart Z x
       let q : E := Cart F (S x)
       let r : E := Cart Z (S x)
       change Rot t p+Rot t q-Rot t r=Rot t (p+q-r)
       apply Prod.ext
       · apply Prod.ext
         · change (p.1.1*Real.cos t-p.1.2*Real.sin t)+(q.1.1*Real.cos t-q.1.2*Real.sin t)-(r.1.1*Real.cos t-r.1.2*Real.sin t)=
            (p.1.1+q.1.1-r.1.1)*Real.cos t-(p.1.2+q.1.2-r.1.2)*Real.sin t
           ring
         · change (p.1.1*Real.sin t+p.1.2*Real.cos t)+(q.1.1*Real.sin t+q.1.2*Real.cos t)-(r.1.1*Real.sin t+r.1.2*Real.cos t)=
            (p.1.1+q.1.1-r.1.1)*Real.sin t+(p.1.2+q.1.2-r.1.2)*Real.cos t
           ring
       · rfl
      _ = _ := congrArg (Rot t) (congrFun he x).symm
    have coordinates (r z : ℝ) (hr : 0≤r) : Cart (Tau L F) ((r,0),z)=((br r z,r*Tau L F r z),bz r z) := by
     have rr : Rad r 0=r := by
      change Real.sqrt (r^2+(0:ℝ)^2)=r
      have hz : (0:ℝ)^2=0 := by norm_num
      rw [hz,add_zero,Real.sqrt_sq_eq_abs,abs_of_nonneg hr]
     dsimp only [Cart,Fc]
     rw [rr]
     dsimp only [br,bz,U]
     ext <;> dsimp only <;> ring
    exact ⟨⟨su,esu⟩,⟨so,eo⟩,dd,recovery,suppTau,suppO,axes,rotations,coordinates⟩
  
  have family := HG rho hrho rhoEven rhoInner rhoOuter chi hchi chiEven chiInner chiOuter
  intro d hd hdmax gamma s L
  have hF := (family d hd hdmax gamma s).1
  have hZ : Geo (fun _ _ : ℝ => 0) := by
   have hh := (family d hd hdmax 0 s).1
   change Geo (FS d 0 s) at hh
   simpa only [FS,zero_mul] using hh
  exact ⟨transport (FS d gamma s) hF hZ L,(family d hd hdmax gamma s).2⟩
end BRKWorkspace
