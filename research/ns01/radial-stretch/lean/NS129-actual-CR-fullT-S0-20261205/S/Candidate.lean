import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro JN HN RN CTN
  have HH : (∀ E : Type, ∀ [NormedAddCommGroup E] [InnerProductSpace ℝ E],
  ∀ x y : E, ∀ sigma m S Cj Ch CR CT e : ℝ,
  (sigma=1 ∨ sigma=-1) → 0 < m →
  0 ≤ Cj → 0 ≤ Ch → 0 ≤ CR → 0 ≤ CT →
  |‖x‖^2-m*S| ≤ Cj → |‖y‖^2-m*S| ≤ Ch →
  ‖x+sigma • y‖^2 ≤ CR → |e| ≤ CT →
  let S0 : ℝ := max (max 1 (Real.log 4))
    (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))
  S0 ≤ S →
  |sigma*(e-inner ℝ x y)-m*S| ≤ (Cj+Ch+CR)/2+CT ∧
  m*S/2 ≤ ‖x‖^2 ∧ m*S/2 ≤ ‖y‖^2 ∧
  0 < ‖x‖ ∧ 0 < ‖y‖ ∧
  m*S/2 ≤ sigma*(e-inner ℝ x y) ∧
  (1-CR/(m*S) ≤ |inner ℝ x y|/(‖x‖*‖y‖) ∧
   |inner ℝ x y|/(‖x‖*‖y‖) ≤ 1) ∧
  (∀ eta : ℝ, 0 < eta → CR/(m*eta) ≤ S →
   1-eta ≤ |inner ℝ x y|/(‖x‖*‖y‖))
  ) := by
   as_aux_lemma =>
     intro E instN instI x y sigma m S Cj Ch CR CT e hsigma hm hCj hCh hCR hCT hj hh hR he
     dsimp only
     intro hS
     have hS1 : 1 ≤ S := (le_trans (le_max_left 1 (Real.log 4)) (le_max_left _ _)).trans hS
     have hSN : 2*max Cj Ch/m ≤ S := (le_trans (le_max_left _ _) (le_max_right _ _)).trans hS
     have hST : (Cj+Ch+CR+2*CT)/m ≤ S := (le_trans (le_max_right _ _) (le_max_right _ _)).trans hS
     have hN : 2*max Cj Ch ≤ m*S := by simpa only [mul_comm] using (div_le_iff₀ hm).1 hSN
     have hT : Cj+Ch+CR+2*CT ≤ m*S := by simpa only [mul_comm] using (div_le_iff₀ hm).1 hST
     have hms : 0 < m*S := mul_pos hm (lt_of_lt_of_le (by norm_num : (0:ℝ)<1) hS1)
     have hj0 := (abs_le.mp hj).1
     have hj1 := (abs_le.mp hj).2
     have hh0 := (abs_le.mp hh).1
     have hh1 := (abs_le.mp hh).2
     have he' : |sigma*e| ≤ CT := by
       rcases hsigma with h|h <;> simp only [h,one_mul,neg_mul,one_mul,abs_neg] <;> exact he
     have he0 := (abs_le.mp he').1
     have he1 := (abs_le.mp he').2
     have hpol : ‖x+sigma • y‖^2=‖x‖^2+‖y‖^2+2*sigma*inner ℝ x y := by
       rcases hsigma with h|h <;> simp [h,norm_add_sq_real] <;> ring
     have hR0 : 0 ≤ ‖x+sigma • y‖^2 := sq_nonneg _
     have hfull : |sigma*(e-inner ℝ x y)-m*S| ≤ (Cj+Ch+CR)/2+CT := by
       apply abs_le.mpr
       constructor <;> nlinarith only [hj0,hj1,hh0,hh1,hpol,hR,hR0,he0,he1,hCR]
     have hx2 : m*S/2 ≤ ‖x‖^2 := by nlinarith only [hj0,hN,le_max_left Cj Ch]
     have hy2 : m*S/2 ≤ ‖y‖^2 := by nlinarith only [hh0,hN,le_max_right Cj Ch]
     have hx : 0 < ‖x‖ := by nlinarith only [hx2,norm_nonneg x,hms]
     have hy : 0 < ‖y‖ := by nlinarith only [hy2,norm_nonneg y,hms]
     have hsign : m*S/2 ≤ sigma*(e-inner ℝ x y) := by nlinarith only [hj0,hh0,hpol,hR,he0,hT]
     have productLower (a b p : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hp : 0 ≤ p)
         (hpa : p ≤ a^2) (hpb : p ≤ b^2) : p ≤ a*b := by
       apply (sq_le_sq₀ hp (mul_nonneg ha hb)).1
       calc
         p^2 = p*p := by ring
         _ ≤ a^2*b^2 := mul_le_mul hpa hpb hp (sq_nonneg a)
         _ = (a*b)^2 := by ring
     have hprod : m*S/2 ≤ ‖x‖*‖y‖ := productLower _ _ _ (norm_nonneg x) (norm_nonneg y) (by positivity) hx2 hy2
     have hp : 0 < ‖x‖*‖y‖ := mul_pos hx hy
     have hP : ‖x‖*‖y‖-CR/2 ≤ -sigma*inner ℝ x y := by
       nlinarith only [hpol,hR,sq_nonneg (‖x‖-‖y‖)]
     have hAbs : -sigma*inner ℝ x y ≤ |inner ℝ x y| := by
       rcases hsigma with h|h
       · simpa only [h,neg_mul,one_mul] using neg_le_abs (inner ℝ x y)
       · simpa only [h,neg_neg,one_mul] using le_abs_self (inner ℝ x y)
     have hCmp : CR/2 ≤ (CR/(m*S))*(‖x‖*‖y‖) := by
       rw [div_mul_eq_mul_div]
       apply (le_div_iff₀ hms).2
       have hm := mul_le_mul_of_nonneg_left hprod hCR
       convert hm using 1 <;> ring
     have hlo : 1-CR/(m*S) ≤ |inner ℝ x y|/(‖x‖*‖y‖) := by
       apply (le_div_iff₀ hp).2
       nlinarith only [hP,hAbs,hCmp]
     have hhi : |inner ℝ x y|/(‖x‖*‖y‖) ≤ 1 := by
       apply (div_le_iff₀ hp).2
       simpa only [one_mul] using abs_real_inner_le_norm x y
     refine ⟨hfull,hx2,hy2,hx,hy,hsign,⟨hlo,hhi⟩,?_⟩
     intro eta heta hEtaS
     have heq : CR/(m*S) ≤ eta := by
       apply (div_le_iff₀ hms).2
       have ht := (div_le_iff₀ (mul_pos hm heta)).1 hEtaS
       convert ht using 1 <;> ring
     linarith only [hlo,heq]
  have INT (mu : MeasureTheory.Measure (ℝ×ℝ)) (f g : (ℝ×ℝ) → ℝ)
   (hf : MeasureTheory.MemLp f 2 mu) (hg : MeasureTheory.MemLp g 2 mu) :
   (∫ z : ℝ×ℝ,f z*g z ∂mu)=inner ℝ (hf.toLp f) (hg.toLp g) := by
   rw [MeasureTheory.L2.inner_def]
   apply MeasureTheory.integral_congr_ae
   filter_upwards [hf.coeFn_toLp,hg.coeFn_toLp] with z hz1 hz2
   simp [hz1,hz2,mul_comm]
  let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
  let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
  let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
  let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
  let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
  let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
  let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
  let Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
  let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
  let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
  let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z =>
   iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z
  change ∀ rho : ℝ → ℝ, _
  intro rho hrho rhoEven rhoInner rhoOuter
  let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
  let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
  let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
  let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
  let Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2
  let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun v => (MeasureTheory.eLpNorm v 2 mu).toReal
  let O : ℝ := n2 Oz
  change ∀ chi : ℝ → ℝ, _
  intro chi hchi chiEven chiInner chiOuter C0 C1 C0n C1n chiBound dchiBound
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
  change ∀ d : ℝ, _
  intro d hd hdmax gamma hg sigma hs
  let ell : ℝ := (d^4)⁻¹
  let Al : ℝ → ℝ := fun z => A (z/ell)
  let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
  let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
  let e : ℝ → ℝ := fun r => deriv g r+r*f r
  let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)
  let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
  let j : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1
  let h : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*V x.1 x.2
  let R : (ℝ×ℝ) → ℝ := fun x => j x+sigma*h x
  let S : ℝ := -Real.log d
  let Jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2
  let Ur : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => U t x.2) x.1
  let Tfun : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*(Jz x*Ur x-j x*V x.1 x.2)
  let T : ℝ := ∫ x : ℝ×ℝ, Tfun x ∂mu
  let cross : ℝ := ∫ x : ℝ×ℝ, j x*h x ∂mu
  change S0≤S → _
  intro hS
  let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
   ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc (0:ℝ) (1/4:ℝ),chi r=1) ∧ (∀ r,(1/2:ℝ)≤r → chi r=0) ∧
   0≤C0 ∧ 0≤C1 ∧ (∀ r,0≤r → |chi r|≤C0) ∧ (∀ r,0≤r → |deriv chi r|≤C1)
  have hc : Hyp chi C0 C1 := by
   refine ⟨hchi.of_le (by simp [N]),?_,?_,C0n,C1n,chiBound,dchiBound⟩
   · intro r hr;exact chiInner r (by rw [abs_of_nonneg hr.1];exact hr.2)
   · intro r hr;exact chiOuter r (hr.trans (le_abs_self r))
  have hs2 : sigma^2=1 := by rcases hs with hs|hs <;> simp [hs]
  obtain ⟨mj,bj,pj⟩ := JN chi C0 C1 hc d hd hdmax gamma sigma hs2
  obtain ⟨mh,bh,ph⟩ := HN rho hrho rhoEven rhoInner rhoOuter chi C0 C1 hc d hd hdmax gamma sigma hs2
  obtain ⟨cr0,mr,br⟩ := RN rho hrho rhoEven rhoInner rhoOuter chi hchi chiEven chiInner chiOuter C0 C1 C0n C1n chiBound dchiBound d hd hdmax gamma hg sigma hs
  have ct := CTN rho hrho rhoEven rhoInner rhoOuter chi C0 C1 hc
  obtain ⟨ie,be⟩ := ct.2 d hd hdmax gamma sigma hs2
  let errfun : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*Jz x*Ur x
  let err : ℝ := ∫ x : ℝ×ℝ,errfun x ∂mu
  have ierr : MeasureTheory.Integrable errfun mu := ie
  have berr : |err|≤gamma^2*CT := be
  let x : MeasureTheory.Lp ℝ 2 mu := mj.toLp j
  let y : MeasureTheory.Lp ℝ 2 mu := mh.toLp h
  have nx : ‖x‖=n2 j := MeasureTheory.Lp.norm_toLp j mj
  have ny : ‖y‖=n2 h := MeasureTheory.Lp.norm_toLp h mh
  have sm : x+sigma • y=mr.toLp R := rfl
  have rnorm : ‖x+sigma • y‖^2≤gamma^2*CR := by
   rw [sm,MeasureTheory.Lp.norm_toLp R mr]
   exact br
  have crossEq : cross=inner ℝ x y := by
   exact INT mu j h mj mh
  have icross : MeasureTheory.Integrable (fun z => j z*h z) mu := mj.integrable_mul mh
  have tpoint : Tfun=(fun z => errfun z-j z*h z) := by
   funext z
   dsimp only [Tfun,errfun,h]
   ring
  have iT : MeasureTheory.Integrable Tfun mu := by
   rw [tpoint]
   exact ierr.sub icross
  have TE : T=err-inner ℝ x y := by
   dsimp only [T]
   rw [tpoint]
   have he := MeasureTheory.integral_sub ierr icross
   simpa only [Pi.sub_apply,err,cross,crossEq] using! he
  have mp : 0<m := by dsimp only [m,I0];positivity
  have gp : 0<gamma^2 := sq_pos_of_pos hg
  have l4 : 0≤Real.log 4 := Real.log_nonneg (by norm_num)
  have l2 : 0≤Real.log 2 := Real.log_nonneg (by norm_num)
  have cj0 : 0≤Cj := by dsimp only [Cj,Bf,m,I0,E2];positivity
  have ch0 : 0≤Ch := by dsimp only [Ch,m,I0,E3,KDV,Z,KB];positivity
  have cmax : max (gamma^2*Cj) (gamma^2*Ch)=gamma^2*max Cj Ch := by
   rcases le_total Cj Ch with hh|hh
   · rw [max_eq_right hh,max_eq_right (mul_le_mul_of_nonneg_left hh gp.le)]
   · rw [max_eq_left hh,max_eq_left (mul_le_mul_of_nonneg_left hh gp.le)]
  have rn : 2*max (gamma^2*Cj) (gamma^2*Ch)/(gamma^2*m)=2*max Cj Ch/m := by
   rw [cmax]
   field_simp [hg.ne',mp.ne']
   <;> ring
  have rt : (gamma^2*Cj+gamma^2*Ch+gamma^2*CR+2*(gamma^2*CT))/(gamma^2*m)=(Cj+Ch+CR+2*CT)/m := by
   field_simp [hg.ne',mp.ne']
   <;> ring
  have hsScaled : max (max 1 (Real.log 4)) (max (2*max (gamma^2*Cj) (gamma^2*Ch)/(gamma^2*m)) ((gamma^2*Cj+gamma^2*Ch+gamma^2*CR+2*(gamma^2*CT))/(gamma^2*m)))≤S := by
   rw [rn,rt]
   exact hS
  have jabs : |‖x‖^2-(gamma^2*m)*S|≤gamma^2*Cj := by simpa only [nx] using! bj
  have habs : |‖y‖^2-(gamma^2*m)*S|≤gamma^2*Ch := by simpa only [ny] using! bh
  obtain ⟨bfull,bx,byy,px,py,bsign,ratio,etas⟩ := HH (MeasureTheory.Lp ℝ 2 mu) x y sigma (gamma^2*m) S
   (gamma^2*Cj) (gamma^2*Ch) (gamma^2*CR) (gamma^2*CT) err hs (mul_pos gp mp)
   (mul_nonneg gp.le cj0) (mul_nonneg gp.le ch0) (mul_nonneg gp.le cr0) (mul_nonneg gp.le ct.1)
   jabs habs rnorm berr hsScaled
  have bT : |sigma*T-gamma^2*m*S|≤gamma^2*((Cj+Ch+CR)/2+CT) := by
   rw [TE]
   convert bfull using 1 <;> ring
  have bx' : gamma^2*m*S/2≤n2 j^2 := by rwa [nx] at bx
  have by' : gamma^2*m*S/2≤n2 h^2 := by rwa [ny] at byy
  have px' : 0<n2 j := by rwa [nx] at px
  have py' : 0<n2 h := by rwa [ny] at py
  have sign' : gamma^2*m*S/2≤sigma*T := by rw [TE];exact bsign
  have normalized : m*S/2≤sigma*T/gamma^2 := by
   apply (le_div_iff₀ gp).mpr
   convert sign' using 1 <;> ring
  have s1 : 1≤S := (le_trans (le_max_left 1 (Real.log 4)) (le_max_left _ _)).trans hS
  have sp : 0<S := lt_of_lt_of_le (by norm_num : (0:ℝ)<1) s1
  have rq : (gamma^2*CR)/((gamma^2*m)*S)=CR/(m*S) := by
   field_simp [hg.ne',mp.ne',sp.ne']
   <;> ring
  have ratEq : |inner ℝ x y|/(‖x‖*‖y‖)=|cross|/(n2 j*n2 h) := by rw [← crossEq,nx,ny]
  have rlo : 1-CR/(m*S)≤|cross|/(n2 j*n2 h) := by
   have hl := ratio.1
   rwa [rq,ratEq] at hl
  have rhi : |cross|/(n2 j*n2 h)≤1 := by
   have hh := ratio.2
   rwa [ratEq] at hh
  refine ⟨iT,bT,bx',by',px',py',mul_pos px' py',sign',normalized,⟨rlo,rhi⟩,?_⟩
  intro eta heta ht
  have heq : (gamma^2*CR)/((gamma^2*m)*eta)=CR/(m*eta) := by
   field_simp [hg.ne',mp.ne',heta.ne']
   <;> ring
  have hh := etas eta heta (by rw [heq];exact ht)
  rwa [ratEq] at hh
end BRKWorkspace
