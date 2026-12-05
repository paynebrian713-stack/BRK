import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  have NORMAL (m Cj Z c0 eps O S L nj nz T sigma : ℝ)
   (hm : 0<m) (hcj : 0≤Cj) (hz : 0≤Z) (hc0 : 0<c0) (he : 0<eps) (ho : 0<O)
   (hs : 1≤S) (hl : 0≤L) (hsl : L/3≤S) (hnj : 0≤nj) (hnz : 0≤nz)
   (hj : nj^2≤(c0*eps)^2*(m*S+Cj)) (hzbound : nz≤(c0*eps)*Z)
   (ht : (c0*eps)^2*m*S/2≤sigma*T) (hd : 0<eps*(nj+nz)*O) :
   let W : ℝ := Real.sqrt (m+Cj)+Z
   let D : ℝ := eps*(nj+nz)*O
   D≤eps*(c0*eps)*O*W*Real.sqrt S ∧
   (c0*m/(2*O*W))*Real.sqrt S≤sigma*(T/D) ∧
   (c0*m/(2*Real.sqrt 3*O*W))*Real.sqrt L≤sigma*(T/D) := by
   as_aux_lemma =>
   let W : ℝ := Real.sqrt (m+Cj)+Z
   let D : ℝ := eps*(nj+nz)*O
   let a : ℝ := c0*m/(2*O*W)
   change D≤eps*(c0*eps)*O*W*Real.sqrt S ∧ a*Real.sqrt S≤sigma*(T/D) ∧ _
   have sp : 0<S := lt_of_lt_of_le (by norm_num : (0:ℝ)<1) hs
   have mp : 0<m+Cj := add_pos_of_pos_of_nonneg hm hcj
   have wp : 0<W := add_pos_of_pos_of_nonneg (Real.sqrt_pos.2 mp) hz
   have gp : 0<c0*eps := mul_pos hc0 he
   have ap : 0<a := div_pos (mul_pos hc0 hm) (by positivity)
   have ss : (Real.sqrt S)^2=S := Real.sq_sqrt sp.le
   have mm : (Real.sqrt (m+Cj))^2=m+Cj := Real.sq_sqrt mp.le
   have sr : 1≤Real.sqrt S := by
    have h := Real.sqrt_le_sqrt hs
    simpa only [Real.sqrt_one] using h
   have jb : nj≤(c0*eps)*Real.sqrt (m+Cj)*Real.sqrt S := by
    have q : ((c0*eps)*Real.sqrt (m+Cj)*Real.sqrt S)^2=(c0*eps)^2*(m+Cj)*S := by
     rw [mul_pow,mul_pow,mm,ss]
    have bb : nj^2≤((c0*eps)*Real.sqrt (m+Cj)*Real.sqrt S)^2 := by
     rw [q]
     have h := mul_le_mul_of_nonneg_left (mul_nonneg hcj (sub_nonneg.mpr hs)) (sq_nonneg (c0*eps))
     nlinarith only [hj,h]
    exact (sq_le_sq₀ hnj (by positivity)).mp bb
   have zb : nz≤(c0*eps)*Z*Real.sqrt S :=
    hzbound.trans (by nlinarith only [mul_nonneg (mul_nonneg gp.le hz) (sub_nonneg.mpr sr)])
   have sum : nj+nz≤(c0*eps)*W*Real.sqrt S := by
    dsimp only [W]
    nlinarith only [jb,zb]
   have db : D≤eps*(c0*eps)*O*W*Real.sqrt S := by
    have h := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left sum he.le) ho.le
    dsimp only [D]
    nlinarith only [h]
   have product : (a*Real.sqrt S)*(eps*(c0*eps)*O*W*Real.sqrt S)=(c0*eps)^2*m*S/2 := by
    calc
     _ = (c0*eps)^2*m/2*(Real.sqrt S)^2 := by
      dsimp only [a]
      field_simp [ho.ne',wp.ne']
      <;> ring
     _ = _ := by rw [ss];ring
   have signed : a*Real.sqrt S≤sigma*(T/D) := by
    rw [← mul_div_assoc]
    apply (le_div_iff₀ hd).mpr
    calc
     _ ≤ (a*Real.sqrt S)*(eps*(c0*eps)*O*W*Real.sqrt S) :=
      mul_le_mul_of_nonneg_left db (mul_nonneg ap.le (Real.sqrt_nonneg S))
     _ = (c0*eps)^2*m*S/2 := product
     _ ≤ sigma*T := ht
   have root3 : 0<Real.sqrt (3:ℝ) := Real.sqrt_pos.2 (by norm_num)
   have roots : Real.sqrt L≤Real.sqrt 3*Real.sqrt S := by
    have q : (Real.sqrt 3*Real.sqrt S)^2=3*S := by
     rw [mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ)≤3),ss]
    apply (sq_le_sq₀ (Real.sqrt_nonneg L) (mul_nonneg root3.le (Real.sqrt_nonneg S))).mp
    rw [Real.sq_sqrt hl,q]
    linarith only [hsl]
   have coeff : c0*m/(2*Real.sqrt 3*O*W)=a/Real.sqrt 3 := by
    dsimp only [a]
    field_simp [ho.ne',wp.ne',root3.ne']
    <;> ring
   refine ⟨db,signed,?_⟩
   rw [coeff]
   calc
    _ ≤ (a/Real.sqrt 3)*(Real.sqrt 3*Real.sqrt S) :=
     mul_le_mul_of_nonneg_left roots (div_nonneg ap.le root3.le)
    _ = a*Real.sqrt S := by field_simp [root3.ne']
    _ ≤ sigma*(T/D) := signed
  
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
  let CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)
  let CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)
  let CL : ℝ := Real.sqrt (CF*CJ)
  let c0 : ℝ := (2*C0)⁻¹
  let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))
  let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))
  let csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))
  let ell : ℝ → ℝ := fun d => (d^4)⁻¹
  let ff : ℝ → ℝ → ℝ := fun d r => chi r/(r^2+d^2)
  let gg : ℝ → ℝ → ℝ := fun d r => -(chi r*Real.log (r^2+d^2))/2
  let FF : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff d r*A (z/ell d)+sigma*gg d r*B z)
  let JJ : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (FF d gamma sigma r) z
  let JR : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => deriv (fun r : ℝ => JJ d gamma sigma r x.2) x.1
  let JZ : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => deriv (JJ d gamma sigma x.1) x.2
  let GGam : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => (x.1 : ℝ)^(2:ℕ)*FF d gamma sigma x.1 x.2
  let MM : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => (MeasureTheory.eLpNorm (GGam d gamma sigma) ⊤ mu).toReal
  let LL : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => Real.sqrt (n2 (fun x : ℝ×ℝ => FF d gamma sigma x.1 x.2)*n2 (fun x : ℝ×ℝ => JJ d gamma sigma x.1 x.2))
  let TF : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) =>
   (x.1*FF d gamma sigma x.1 x.2)*(JZ d gamma sigma x*deriv (fun r : ℝ => U r x.2) x.1-JR d gamma sigma x*V x.1 x.2)
  let TT : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => ∫ x : ℝ×ℝ,TF d gamma sigma x ∂mu
  change (1<K0 ∧ ∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K → ∀ sigma : ℝ, sigma^2=1 →
   let S : ℝ := (2/3)*Real.log K-Cs
   let d : ℝ := Real.exp (-S)
   let gamma : ℝ := c0*eps
   0<d ∧ d≤(1/4:ℝ) ∧ S0≤S ∧ (Real.log K)/3≤S ∧ MM d gamma sigma≤eps ∧ LL d gamma sigma≤eps*K
  ) →
  (MeasureTheory.MemLp Oz 2 mu ∧ 0<O
  ) →
  (∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma sigma : ℝ, sigma^2=1 →
   MeasureTheory.MemLp (JR d gamma sigma) 2 mu ∧
   |n2 (JR d gamma sigma)^2-gamma^2*m*(-Real.log d)|≤gamma^2*Cj
  ) →
  (∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma sigma : ℝ, sigma^2=1 →
   MeasureTheory.MemLp (JZ d gamma sigma) 2 mu ∧ n2 (JZ d gamma sigma)≤|gamma| *CJz
  ) →
  (∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma : ℝ, 0<gamma → ∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) → S0≤ -Real.log d →
   MeasureTheory.Integrable (TF d gamma sigma) mu ∧ 0<n2 (JR d gamma sigma) ∧ gamma^2*m*(-Real.log d)/2≤sigma*TT d gamma sigma
  ) →
  _
  intro HK HO HJ HZ HT
  have C01 : 1≤C0 := by
   have hh := chiBound 0 (by norm_num)
   rw [chiInner 0 (by norm_num),abs_one] at hh
   exact hh
  have C0p : 0<C0 := lt_of_lt_of_le (by norm_num : (0:ℝ)<1) C01
  have c0p : 0<c0 := by dsimp only [c0];positivity
  have mp : 0<m := by dsimp only [m,I0];positivity
  have l4 : 0≤Real.log 4 := Real.log_nonneg (by norm_num)
  have cj0 : 0≤Cj := by dsimp only [Cj,Bf,m,I0,E2];positivity
  have z0 : 0≤CJz := Real.sqrt_nonneg _
  have Wp : 0<Real.sqrt (m+Cj)+CJz := add_pos_of_pos_of_nonneg (Real.sqrt_pos.2 (add_pos_of_pos_of_nonneg mp cj0)) z0
  obtain ⟨mo,op⟩ := HO
  have cp : 0<csharp := by
   dsimp only [csharp]
   exact div_pos (mul_pos c0p mp) (mul_pos (mul_pos (mul_pos (by norm_num) (Real.sqrt_pos.2 (by norm_num))) op) Wp)
  obtain ⟨kp,selectK⟩ := HK
  change 0<O ∧ 0<csharp ∧ 1<K0 ∧ _
  refine ⟨op,cp,kp,?_⟩
  intro eps ep e1 K hK sigma hs
  let S : ℝ := (2/3)*Real.log K-Cs
  let d : ℝ := Real.exp (-S)
  let gamma : ℝ := c0*eps
  let D : ℝ := eps*(n2 (JR d gamma sigma)+n2 (JZ d gamma sigma))*O
  let Ceps : ℝ := TT d gamma sigma/D
  change MeasureTheory.MemLp Oz 2 mu ∧ MeasureTheory.MemLp (JR d gamma sigma) 2 mu ∧ MeasureTheory.MemLp (JZ d gamma sigma) 2 mu ∧ _
  have hs2 : sigma^2=1 := by rcases hs with hs|hs <;> simp [hs]
  obtain ⟨dp,da,sge,slog,mb,lb⟩ := selectK eps ep e1 K hK sigma hs2
  have gp : 0<gamma := mul_pos c0p ep
  have geq : gamma=eps/(2*C0) := by dsimp only [gamma,c0];field_simp <;> ring
  have logd : -Real.log d=S := by dsimp only [d];rw [Real.log_exp];ring
  have k1 : 1≤K := kp.le.trans hK
  have kl : 0≤Real.log K := Real.log_nonneg k1
  have base : max 1 (Real.log 4)≤S0 := le_max_left _ _
  have s1 : 1≤S := ((le_max_left 1 (Real.log 4)).trans base).trans sge
  obtain ⟨mj,jabs⟩ := HJ d dp da gamma sigma hs2
  obtain ⟨mz,zb⟩ := HZ d dp da gamma sigma hs2
  have jabs' : |n2 (JR d gamma sigma)^2-gamma^2*m*S|≤gamma^2*Cj := by rwa [logd] at jabs
  have jb : n2 (JR d gamma sigma)^2≤gamma^2*(m*S+Cj) := by
   have hh := (abs_le.mp jabs').2
   nlinarith only [hh]
  have zbound : n2 (JZ d gamma sigma)≤gamma*CJz := by rwa [abs_of_pos gp] at zb
  obtain ⟨it,jpositive,bt⟩ := HT d dp da gamma gp sigma hs (by rw [logd];exact sge)
  have dpositive : 0<D := mul_pos (mul_pos ep (add_pos_of_pos_of_nonneg jpositive ENNReal.toReal_nonneg)) op
  have tbound : gamma^2*m*S/2≤sigma*TT d gamma sigma := by rwa [logd] at bt
  obtain ⟨du,rs,rk⟩ := NORMAL m Cj CJz c0 eps O S (Real.log K) (n2 (JR d gamma sigma)) (n2 (JZ d gamma sigma)) (TT d gamma sigma) sigma
   mp cj0 z0 c0p ep op s1 kl slog ENNReal.toReal_nonneg ENNReal.toReal_nonneg jb zbound tbound dpositive
  refine ⟨mo,mj,mz,it,gp,geq,dp,da,sge,slog,mb,lb,dpositive,du,rs,rk,?_⟩
  have signabs : sigma*Ceps≤|Ceps| := by
   rcases hs with hs|hs
   · simpa only [hs,one_mul] using le_abs_self Ceps
   · simpa only [hs,neg_one_mul] using neg_le_abs Ceps
  exact rk.trans signabs
end BRKWorkspace
