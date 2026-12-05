import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro RA RB RC RD1 RD2
  have MOM : (let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
  let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
  let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
  let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
  let Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
  let I0 : ℝ := Real.sqrt (Real.pi/2)
  (∫ z : ℝ,(deriv A z)^2)=I0 ∧ (∫ z : ℝ,(H z)^2)=3*I0 ∧
  (∫ z : ℝ,(Ds z)^2)=647*Real.exp (1/2)*I0 ∧
  (∫ z : ℝ,(z^2*H z)^2)=(57/16:ℝ)*I0 ∧
  (∫ z : ℝ,(B z*Vs z)^2)=(87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)
  ) := by
   as_aux_lemma =>
    have G:(∀ b:ℝ,0<b → ∀ n:ℕ,
      MeasureTheory.Integrable (fun z:ℝ=>z^n*Real.exp (-b*z^2)) ∧
      2*b*(∫ z:ℝ,z^(n+2) * Real.exp (-b*z^2)) =
      ((n+1:ℕ):ℝ) * (∫ z:ℝ,z^n*Real.exp (-b*z^2))):=by
     have hi (b:ℝ) (hb:0<b) (n:ℕ) :
       MeasureTheory.Integrable (fun z:ℝ=>z^n*Real.exp (-b*z^2)):=by
      simpa only [Real.rpow_natCast] using
       (integrable_rpow_mul_exp_neg_mul_sq (b:=b) hb
        (s:=(n:ℝ)) (lt_of_lt_of_le (by norm_num:(-1:ℝ) < 0) (Nat.cast_nonneg n)))
     let I (b:ℝ) (n:ℕ):ℝ:=∫ z:ℝ,z^n*Real.exp (-b*z^2)
     have hr (b:ℝ) (hb:0<b) (n:ℕ) :
       2*b*I b (n+2) = ((n+1:ℕ):ℝ) * I b n:=by
      let f:ℝ → ℝ:=fun z=>z^(n+1) * Real.exp (-b*z^2)
      let g:ℝ → ℝ:=fun z=>((n+1:ℕ):ℝ) * (z^n*Real.exp (-b*z^2)) - 2*b*(z^(n+2) * Real.exp (-b*z^2))
      have hd (x:ℝ):HasDerivAt f (g x) x:=by
       have hp:=(hasDerivAt_id x).pow (n+1)
       have hq:HasDerivAt (fun z:ℝ=>-b*z^2) (-2*b*x) x:=by
        convert ((hasDerivAt_id x).pow 2).const_mul (-b) using 1 <;> (try ext z) <;> simp only [Pi.pow_apply,id_eq] <;> ring
       convert hp.mul hq.exp using 1 <;> (try ext z) <;> simp only [f,g,Nat.add_sub_cancel,pow_succ,Pi.mul_apply,Pi.pow_apply,id_eq] <;> ring
      have hg:MeasureTheory.Integrable g:=((hi b hb n).const_mul ((n+1:ℕ):ℝ)).sub ((hi b hb (n+2)).const_mul (2*b))
      have hz:=MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable hd hg (hi b hb (n+1))
      have he:(∫ z:ℝ,g z) = ((n+1:ℕ):ℝ) * I b n - 2*b*I b (n+2):=by
       dsimp [g,I]
       rw [MeasureTheory.integral_sub ((hi b hb n).const_mul _) ((hi b hb (n+2)).const_mul _)]
       rw [MeasureTheory.integral_const_mul,MeasureTheory.integral_const_mul]
      linarith
     exact fun b hb n=>⟨hi b hb n,hr b hb n⟩
    let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
    let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
    let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
    let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
    let Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
    let I0 : ℝ := Real.sqrt (Real.pi/2)
    let I (b : ℝ) (n : ℕ) : ℝ := ∫ z : ℝ,z^n*Real.exp (-b*z^2)
    let P (b a c d e k z : ℝ) : ℝ := a*(z^0*Real.exp (-b*z^2))+c*(z^2*Real.exp (-b*z^2))+d*(z^4*Real.exp (-b*z^2))+e*(z^6*Real.exp (-b*z^2))+k*(z^8*Real.exp (-b*z^2))
    have hi (b : ℝ) (hb : 0<b) (n : ℕ) : MeasureTheory.Integrable (fun z : ℝ => z^n*Real.exp (-b*z^2)) := (G b hb n).1
    have POLY (b : ℝ) (hb : 0<b) (a c d e k : ℝ) :
     MeasureTheory.Integrable (P b a c d e k) ∧
     (∫ z : ℝ,P b a c d e k z)=a*I b 0+c*I b 2+d*I b 4+e*I b 6+k*I b 8 := by
     have h02 : MeasureTheory.Integrable (fun z : ℝ => a*(z^0*Real.exp (-b*z^2))+c*(z^2*Real.exp (-b*z^2))) :=
      ((hi b hb 0).const_mul a).add ((hi b hb 2).const_mul c)
     have h04 : MeasureTheory.Integrable (fun z : ℝ => a*(z^0*Real.exp (-b*z^2))+c*(z^2*Real.exp (-b*z^2))+d*(z^4*Real.exp (-b*z^2))) := h02.add ((hi b hb 4).const_mul d)
     have h06 : MeasureTheory.Integrable (fun z : ℝ => a*(z^0*Real.exp (-b*z^2))+c*(z^2*Real.exp (-b*z^2))+d*(z^4*Real.exp (-b*z^2))+e*(z^6*Real.exp (-b*z^2))) := h04.add ((hi b hb 6).const_mul e)
     refine ⟨h06.add ((hi b hb 8).const_mul k),?_⟩
     dsimp only [P,I]
     rw [MeasureTheory.integral_add h06 ((hi b hb 8).const_mul k),MeasureTheory.integral_add h04 ((hi b hb 6).const_mul e),MeasureTheory.integral_add h02 ((hi b hb 4).const_mul d),MeasureTheory.integral_add ((hi b hb 0).const_mul a) ((hi b hb 2).const_mul c)]
     simp only [MeasureTheory.integral_const_mul]
    have h20 : I 2 0=I0 := by dsimp only [I,I0];simpa only [pow_zero,one_mul] using integral_gaussian (2:ℝ)
    have h40 : I 4 0=Real.sqrt (Real.pi/4) := by dsimp only [I];simpa only [pow_zero,one_mul] using integral_gaussian (4:ℝ)
    have r2 := (G 2 (by norm_num) 0).2
    have r4 := (G 2 (by norm_num) 2).2
    have r6 := (G 2 (by norm_num) 4).2
    have r8 := (G 2 (by norm_num) 6).2
    have s2 := (G 4 (by norm_num) 0).2
    have s4 := (G 4 (by norm_num) 2).2
    have s6 := (G 4 (by norm_num) 4).2
    norm_num at r2 r4 r6 r8 s2 s4 s6
    simp only [← neg_mul] at r2 r4 r6 r8 s2 s4 s6
    rw [show (fun z : ℝ => Real.exp (-2*z^2))=(fun z => z^0*Real.exp (-2*z^2)) by funext z;simp] at r2
    rw [show (fun z : ℝ => Real.exp (-4*z^2))=(fun z => z^0*Real.exp (-4*z^2)) by funext z;simp] at s2
    change 4*I 2 2=I 2 0 at r2
    change 4*I 2 4=3*I 2 2 at r4
    change 4*I 2 6=5*I 2 4 at r6
    change 4*I 2 8=7*I 2 6 at r8
    change 8*I 4 2=I 4 0 at s2
    change 8*I 4 4=3*I 4 2 at s4
    change 8*I 4 6=5*I 4 4 at s6
    have i22 : I 2 2=I0/4 := by linarith only [r2,h20]
    have i24 : I 2 4=3*I0/16 := by linarith only [r4,i22]
    have i26 : I 2 6=15*I0/64 := by linarith only [r6,i24]
    have i28 : I 2 8=105*I0/256 := by linarith only [r8,i26]
    have i42 : I 4 2=Real.sqrt (Real.pi/4)/8 := by linarith only [s2,h40]
    have i44 : I 4 4=3*Real.sqrt (Real.pi/4)/64 := by linarith only [s4,i42]
    have i46 : I 4 6=15*Real.sqrt (Real.pi/4)/512 := by linarith only [s6,i44]
    have p2 (a c d e k : ℝ) : (∫ z : ℝ,P 2 a c d e k z)=(a+c/4+3*d/16+15*e/64+105*k/256)*I0 := by
     rw [(POLY 2 (by norm_num) a c d e k).2,h20,i22,i24,i26,i28]
     ring
    have p4 (a c d e : ℝ) : (∫ z : ℝ,P 4 a c d e 0 z)=(a+c/8+3*d/64+15*e/512)*Real.sqrt (Real.pi/4) := by
     rw [(POLY 4 (by norm_num) a c d e 0).2,h40,i42,i44,i46]
     ring
    have Zy (z : ℝ) : Real.exp (-(z^2))^2=Real.exp (-2*z^2) := by rw [pow_two,← Real.exp_add];congr 1 <;> ring
    have Zx (z : ℝ) : Real.exp (1/4-z^2)^2=Real.exp (1/2)*Real.exp (-2*z^2) := by rw [pow_two,← Real.exp_add,← Real.exp_add];congr 1 <;> ring
    have da (z : ℝ) : HasDerivAt A (B z) z := by
     convert (((hasDerivAt_id z).pow 2).neg.exp) using 1 <;> (try (apply funext;intro t)) <;> dsimp [A,B] <;> ring
    have eB (z : ℝ) : (B z)^2=P 2 0 4 0 0 0 z := by
     dsimp only [B,P];rw [mul_pow,mul_pow,Zy];simp only [zero_mul,zero_add,add_zero];ring
    have eH (z : ℝ) : (H z)^2=P 2 4 (-16) 16 0 0 z := by
     dsimp only [H,P];rw [mul_pow,Zy];simp only [pow_zero,one_mul,zero_mul,add_zero];ring
    have eD (z : ℝ) : (Ds z)^2=Real.exp (1/2)*P 2 (625/4) 700 984 448 64 z := by
     have de : Ds z=((25/2:ℝ)+28*z^2+8*z^4)*Real.exp (1/4-z^2) := by dsimp only [Ds];ring
     rw [de,mul_pow,Zx];dsimp only [P];simp only [pow_zero,one_mul];ring
    have eZ (z : ℝ) : (z^2*H z)^2=P 2 0 0 4 (-16) 16 z := by
     rw [mul_pow,eH];dsimp only [P];simp only [zero_mul,zero_add,add_zero,pow_zero,one_mul];ring
    have eBV (z : ℝ) : (B z*Vs z)^2=Real.exp (1/2)*P 4 0 36 96 64 0 z := by
     have he : Real.exp (-(z^2))^2*Real.exp (1/4-z^2)^2=Real.exp (1/2)*Real.exp (-4*z^2) := by
      rw [Zy,Zx,← Real.exp_add,← Real.exp_add,← Real.exp_add];congr 1 <;> ring
     calc
      _ = (36*z^2+96*z^4+64*z^6)*(Real.exp (-(z^2))^2*Real.exp (1/4-z^2)^2) := by dsimp only [B,Vs];ring
      _ = _ := by rw [he];dsimp only [P];simp only [zero_mul,zero_add,add_zero];ring
    have bval : (∫ z : ℝ,(deriv A z)^2)=I0 := by
     simp_rw [(da _).deriv,eB];rw [p2];ring
    have hval : (∫ z : ℝ,(H z)^2)=3*I0 := by simp_rw [eH];rw [p2];ring
    have dval : (∫ z : ℝ,(Ds z)^2)=647*Real.exp (1/2)*I0 := by
     simp_rw [eD];rw [MeasureTheory.integral_const_mul,p2];ring
    have zval : (∫ z : ℝ,(z^2*H z)^2)=(57/16:ℝ)*I0 := by simp_rw [eZ];rw [p2];ring
    have bvval : (∫ z : ℝ,(B z*Vs z)^2)=(87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4) := by
     simp_rw [eBV];rw [MeasureTheory.integral_const_mul,p4];ring
    exact ⟨bval,hval,dval,zval,bvval⟩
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
  change ∀ rho : ℝ → ℝ, _
  intro rho hrho rhoEven rhoInner rhoOuter
  let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
  let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
  let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
  change ∀ chi : ℝ → ℝ, _
  intro chi hchi chiEven chiInner chiOuter C0 C1 C0n C1n chiBound dchiBound
  let I0 : ℝ := Real.sqrt (Real.pi/2)
  let m : ℝ := 3*I0
  let Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2
  let KD : ℝ := 647*Real.exp (1/2)*I0
  let KZ : ℝ := (57/16:ℝ)*I0
  let KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)
  let CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)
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
  change 0≤CR ∧ _
  let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
   ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc (0:ℝ) (1/4:ℝ),chi r=1) ∧ (∀ r,(1/2:ℝ)≤r → chi r=0) ∧
   0≤C0 ∧ 0≤C1 ∧ (∀ r,0≤r → |chi r|≤C0) ∧ (∀ r,0≤r → |deriv chi r|≤C1)
  have hc : Hyp chi C0 C1 := by
   refine ⟨hchi.of_le (by simp [N]),?_,?_,C0n,C1n,chiBound,dchiBound⟩
   · intro r hr;exact chiInner r (by rw [abs_of_nonneg hr.1];exact hr.2)
   · intro r hr;exact chiOuter r (hr.trans (le_abs_self r))
  obtain ⟨residIdentity,vanish,dom,nonneg,meas⟩ := RA rho hrho rhoEven rhoInner rhoOuter chi hchi chiEven chiInner chiOuter C0 C1 C0n C1n chiBound dchiBound d hd hdmax gamma hg sigma hs
  obtain ⟨mDF,bDF⟩ := RD1 chi C0 C1 hc d hd hdmax
  obtain ⟨⟨mE,bE⟩,⟨mR3,bR3⟩,⟨mRF,bRF⟩,⟨mRG,bRG⟩⟩ := RD2 chi C0 C1 hc d hd hdmax
  let G : (ℝ×ℝ) → ℝ := fun x => R x/gamma
  let pv : Fin 5 → ℝ → ℝ := ![fun r => d^2*|deriv f r|,fun r => |e r|,fun r => |r|^3*|f r|,fun r => d^8*|r| *|f r|,fun r => |r| *|g r|]
  let vv : Fin 5 → ℝ → ℝ := ![fun z => (d^2)⁻¹*|deriv Al z|,fun z => |H z|,Ds,fun z => z^2*|H z|,fun z => |B z| *Vs z]
  let alpha : Fin 5 → ℝ := ![Bf,(3/8:ℝ)*C1^2,C0^2/64,C0^2/64,C0^2/8]
  let beta : Fin 5 → ℝ := ![(∫ z : ℝ,(deriv A z)^2),(∫ z : ℝ,(H z)^2),(∫ z : ℝ,(Ds z)^2),(∫ z : ℝ,(z^2*H z)^2),(∫ z : ℝ,(B z*Vs z)^2)]
  have mpv (i : Fin 5) : MeasureTheory.MemLp (pv i) 2 radial := by
   have md : MeasureTheory.MemLp (deriv f) 2 radial := mDF
   have me : MeasureTheory.MemLp e 2 radial := mE
   have mr3 : MeasureTheory.MemLp (fun r : ℝ => r^3*f r) 2 radial := mR3
   have mrf : MeasureTheory.MemLp (fun r : ℝ => r*f r) 2 radial := mRF
   have mrg : MeasureTheory.MemLp (fun r : ℝ => r*g r) 2 radial := mRG
   have absMem (v : ℝ → ℝ) (hv : MeasureTheory.MemLp v 2 radial) : MeasureTheory.MemLp (fun r => |v r|) 2 radial := by
    simpa only [Real.norm_eq_abs] using hv.norm
   fin_cases i
   · change MeasureTheory.MemLp (fun r => d^2*|deriv f r|) 2 radial
     exact (absMem (deriv f) md).const_mul (d^2)
   · change MeasureTheory.MemLp (fun r => |e r|) 2 radial
     exact absMem e me
   · change MeasureTheory.MemLp (fun r => |r|^3*|f r|) 2 radial
     have he : (fun r : ℝ => |r|^3*|f r|)=(fun r => |r^3*f r|) := by funext r;rw [abs_mul,abs_pow]
     rw [he]
     exact absMem (fun r => r^3*f r) mr3
   · change MeasureTheory.MemLp (fun r => d^8*|r| *|f r|) 2 radial
     have he : (fun r : ℝ => d^8*|r| *|f r|)=(fun r => d^8*|r*f r|) := by funext r;rw [abs_mul];ring
     rw [he]
     exact (absMem (fun r => r*f r) mrf).const_mul (d^8)
   · change MeasureTheory.MemLp (fun r => |r| *|g r|) 2 radial
     have he : (fun r : ℝ => |r| *|g r|)=(fun r => |r*g r|) := by funext r;rw [abs_mul]
     rw [he]
     exact absMem (fun r => r*g r) mrg
  have sqmul (c : ℝ) (v : ℝ → ℝ) : (∫ r : ℝ,(c*|v r|)^2 ∂radial)=c^2*(∫ r : ℝ,(v r)^2 ∂radial) := by
   simp_rw [mul_pow,sq_abs];rw [MeasureTheory.integral_const_mul]
  have pa (i : Fin 5) : (∫ r : ℝ,(pv i r)^2 ∂radial)≤alpha i := by
   fin_cases i
   · change (∫ r : ℝ,(d^2*|deriv f r|)^2 ∂radial)≤Bf
     rw [sqmul];convert bDF using 1 <;> ring
   · change (∫ r : ℝ,|e r|^2 ∂radial)≤(3/8:ℝ)*C1^2
     simpa only [sq_abs] using bE
   · change (∫ r : ℝ,(|r|^3*|f r|)^2 ∂radial)≤C0^2/64
     have he : (fun r : ℝ => (|r|^3*|f r|)^2)=(fun r => (r^3*f r)^2) := by
      funext r
      rw [show |r|^3*|f r|=|r^3*f r| by rw [abs_mul,abs_pow],sq_abs]
     rw [he]
     exact bR3
   · change (∫ r : ℝ,(d^8*|r| *|f r|)^2 ∂radial)≤C0^2/64
     have he : (fun r : ℝ => (d^8*|r| *|f r|)^2)=fun r => (d^8*|r*f r|)^2 := by funext r;rw [abs_mul];ring
     rw [he,sqmul];convert bRF using 1 <;> ring
   · change (∫ r : ℝ,(|r| *|g r|)^2 ∂radial)≤C0^2/8
     have he : (fun r : ℝ => (|r| *|g r|)^2)=(fun r => (r*g r)^2) := by funext r;rw [← abs_mul,sq_abs]
     rw [he]
     exact bRG
  have hb := RB d hd hdmax
  have aeDom : ∀ᵐ x ∂mu, |G x|≤∑ i : Fin 5,pv i x.1*vv i x.2 := by
   let m0 : MeasureTheory.Measure ℝ := MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))
   let nu : MeasureTheory.Measure (ℝ×ℝ) := m0.prod MeasureTheory.volume
   have ar : ∀ᵐ r : ℝ ∂m0,0<r := MeasureTheory.ae_restrict_mem measurableSet_Ioi
   have an : ∀ᵐ x : ℝ×ℝ ∂nu,0<x.1 := by
    apply (MeasureTheory.Measure.ae_prod_iff_ae_ae (μ:=m0) (ν:=MeasureTheory.volume) (p:=fun x : ℝ×ℝ => 0<x.1) (isOpen_lt continuous_const continuous_fst).measurableSet).2
    filter_upwards [ar] with r hr;exact Filter.Eventually.of_forall (fun _ : ℝ => hr)
   have eqm : mu=nu.withDensity (fun x : ℝ×ℝ => ENNReal.ofReal x.1) := MeasureTheory.prod_withDensity_left (by fun_prop : Measurable (fun r : ℝ => ENNReal.ofReal r))
   have ap : ∀ᵐ x : ℝ×ℝ ∂mu,0<x.1 := by
    rw [eqm,MeasureTheory.ae_withDensity_iff (by fun_prop : Measurable (fun x : ℝ×ℝ => ENNReal.ofReal x.1))]
    filter_upwards [an] with x hx;exact fun _ => hx
   filter_upwards [ap] with x hx
   exact dom x.1 x.2 hx
  obtain ⟨mG,mR,ib,nb,rb⟩ := RC pv vv G alpha beta mpv (fun i => (hb i).2.1)
   (fun i r => (nonneg i).1 r) (fun i z => (nonneg i).2 z) meas aeDom pa
   (fun i => (hb i).2.2.1) (fun i => (hb i).2.2.2) gamma R
   (fun x => by dsimp only [G];field_simp [hg.ne'])
  obtain ⟨ab,ah,ad,az,abv⟩ := MOM
  have beq : beta= ![I0,m,KD,KZ,KB] := by
   funext i
   fin_cases i
   · change (∫ z : ℝ,(deriv A z)^2)=I0
     exact ab
   · change (∫ z : ℝ,(H z)^2)=m
     exact ah
   · change (∫ z : ℝ,(Ds z)^2)=KD
     exact ad
   · change (∫ z : ℝ,(z^2*H z)^2)=KZ
     exact az
   · change (∫ z : ℝ,(B z*Vs z)^2)=KB
     exact abv
  have ce : 5*∑ i : Fin 5,alpha i*beta i=CR := by
   rw [beq]
   simp [alpha,Fin.sum_univ_succ,CR]
   <;> ring
  refine ⟨by dsimp only [CR,Bf,m,I0,KD,KZ,KB];positivity,mR,?_⟩
  rw [← MeasureTheory.Lp.norm_toLp R mR]
  exact rb.trans_eq (by rw [ce])
end BRKWorkspace
