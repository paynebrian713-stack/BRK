import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
    let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
    let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
    let P : ℕ → Polynomial ℂ := Nat.rec 1 (fun _ A => A.derivative+Polynomial.C 2*Polynomial.X*A)
    let D : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j s z => iteratedDeriv i (fun t : ℝ => iteratedDeriv j (q t) z) s
    let A : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j r z =>
     (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^i*D i j (r*Real.cos θ) z)
    let S : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j r z => iteratedDeriv i (fun t : ℝ => iteratedDeriv j (Y t) z) r
    let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
    let YC : ℝ → ℝ → ℝ → ℝ := fun a b z => Y (R a b) z
    let G : ℕ → ℕ → ℕ → ℝ → ℝ → ℝ → ℝ := fun p v j a b z =>
     (2/Real.pi)*(∫ t in (0:ℝ)..1, t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,
      (Real.cos θ)^p*(Real.sin θ)^v*D (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z))
    let H : ℕ → ℕ → ℕ → ℝ → ℝ → ℝ → ℝ := fun p v j a b z =>
     iteratedDeriv p (fun x : ℝ => iteratedDeriv v (fun y : ℝ => iteratedDeriv j (YC x y) z) b) a
    change ContDiff ℝ N (Function.uncurry Y) ∧
    ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => YC x.1.1 x.1.2 x.2) ∧
    (∀ i j : ℕ, ∀ r z : ℝ, S i j r z = A i j r z ∧
     iteratedDeriv j (fun t : ℝ => iteratedDeriv i (fun u : ℝ => Y u t) r) z = A i j r z) ∧
    (∀ i j k : ℕ, ∀ L : ℝ, 0 ≤ L → ∃ C : ℝ, 0 < C ∧
     (∀ s z : ℝ, |s| ≤ L → (1+|z|)^k*|D i j s z| ≤ C*Real.exp (-(z^2)/2)) ∧
     (∀ r z : ℝ, |r| ≤ L → (1+|z|)^k*|S i j r z| ≤ C*Real.exp (-(z^2)/2))) ∧
    (∀ p v j : ℕ, ∀ a b z : ℝ, H p v j a b z = G p v j a b z) ∧
    (∀ p v j k : ℕ, ∀ L : ℝ, 0 ≤ L → ∃ C : ℝ, 0 < C ∧
     (∀ s z : ℝ, |s| ≤ L → (1+|z|)^k*|D (p+v) j s z| ≤ C*Real.exp (-(z^2)/2)) ∧
     (∀ a b z : ℝ, R a b ≤ L → (1+|z|)^k*|H p v j a b z| ≤
       (2/(((p+v:ℕ):ℝ)+2))*C*Real.exp (-(z^2)/2))) ∧
    (∀ i : ℕ, ∀ r : ℝ, ∃ f : SchwartzMap ℝ ℝ,
     ∀ z : ℝ, f z = iteratedDeriv i (fun t : ℝ => Y t z) r)
  
    have p0 : P 0 = 1 := rfl
    have ps (n : ℕ) : P (n+1) = (P n).derivative+Polynomial.C 2*Polynomial.X*(P n) := rfl
    let E : ℕ → ℂ → ℂ := fun n w => (P n).eval w*Complex.exp (w^2)
    have dpoly (A : Polynomial ℂ) (w : ℂ) :
        HasDerivAt (fun v : ℂ => A.eval v*Complex.exp (v^2))
          ((A.derivative+Polynomial.C 2*Polynomial.X*A).eval w*Complex.exp (w^2)) w := by
      as_aux_lemma =>
        have he : HasDerivAt (fun v : ℂ => Complex.exp (v^2))
            (Complex.exp (w^2)*(2*w)) w := by
          simpa only [Pi.pow_apply,id_eq,Nat.reduceSub,pow_one,mul_one] using! ((hasDerivAt_id w).pow 2).cexp
        apply ((A.hasDerivAt w).mul he).congr_deriv
        simp only [Polynomial.eval_add,Polynomial.eval_mul,Polynomial.eval_C,Polynomial.eval_X]
        ring
    have dE (n : ℕ) (w : ℂ) : HasDerivAt (E n) (E (n+1) w) w := by
      simpa only [E,ps] using! dpoly (P n) w
    have realS : ∀ n : ℕ, ∀ c : ℂ, ∀ s z : ℝ,
        HasDerivAt (fun t : ℝ => (c*E n ((t:ℂ)+(z:ℂ)*Complex.I)).re)
          (c*E (n+1) ((s:ℂ)+(z:ℂ)*Complex.I)).re s := by
      intro n c s z
      have hl : HasDerivAt (fun t : ℂ => t+(z:ℂ)*Complex.I) 1 (s:ℂ) :=
        (hasDerivAt_id (s:ℂ)).add_const _
      have hh := HasDerivAt.comp (𝕜 := ℂ) (𝕜' := ℂ) (h₂ := E n)
        (h := fun t : ℂ => t+(z:ℂ)*Complex.I) (s:ℂ)
        (dE n ((s:ℂ)+(z:ℂ)*Complex.I)) hl
      simpa only [Function.comp_def,mul_one] using! (hh.const_mul c).real_of_complex
    have realZ : ∀ n : ℕ, ∀ c : ℂ, ∀ s z : ℝ,
        HasDerivAt (fun t : ℝ => (c*E n ((s:ℂ)+(t:ℂ)*Complex.I)).re)
          ((c*Complex.I)*E (n+1) ((s:ℂ)+(z:ℂ)*Complex.I)).re z := by
      intro n c s z
      have hl : HasDerivAt (fun t : ℂ => (s:ℂ)+t*Complex.I) Complex.I (z:ℂ) := by
        simpa only [one_mul,id_eq] using! ((hasDerivAt_id (z:ℂ)).mul_const Complex.I).const_add (s:ℂ)
      have hh := HasDerivAt.comp (𝕜 := ℂ) (𝕜' := ℂ) (h₂ := E n)
        (h := fun t : ℂ => (s:ℂ)+t*Complex.I) (z:ℂ)
        (dE n ((s:ℂ)+(z:ℂ)*Complex.I)) hl
      have he : c*(E (n+1) ((s:ℂ)+(z:ℂ)*Complex.I)*Complex.I) =
          (c*Complex.I)*E (n+1) ((s:ℂ)+(z:ℂ)*Complex.I) := by ring
      have hd := hh.const_mul c
      rw [he] at hd
      simpa only [Function.comp_def] using! hd.real_of_complex
    have rs : ∀ k m : ℕ, ∀ c : ℂ, ∀ s z : ℝ,
        iteratedDeriv k (fun t : ℝ => (c*E m ((t:ℂ)+(z:ℂ)*Complex.I)).re) s =
          (c*E (m+k) ((s:ℂ)+(z:ℂ)*Complex.I)).re := by
      intro k
      induction k with
      | zero => intro m c s z; simp
      | succ k ih =>
        intro m c s z
        rw [iteratedDeriv_succ]
        rw [show iteratedDeriv k (fun t : ℝ => (c*E m ((t:ℂ)+(z:ℂ)*Complex.I)).re) =
          (fun t : ℝ => (c*E (m+k) ((t:ℂ)+(z:ℂ)*Complex.I)).re) from funext (fun t => ih m c t z)]
        simpa only [Nat.add_succ] using (realS (m+k) c s z).deriv
    have rz : ∀ k m : ℕ, ∀ c : ℂ, ∀ s z : ℝ,
        iteratedDeriv k (fun t : ℝ => (c*E m ((s:ℂ)+(t:ℂ)*Complex.I)).re) z =
          ((c*Complex.I^k)*E (m+k) ((s:ℂ)+(z:ℂ)*Complex.I)).re := by
      intro k
      induction k with
      | zero => intro m c s z; simp
      | succ k ih =>
        intro m c s z
        rw [iteratedDeriv_succ]
        rw [show iteratedDeriv k (fun t : ℝ => (c*E m ((s:ℂ)+(t:ℂ)*Complex.I)).re) =
          (fun t : ℝ => ((c*Complex.I^k)*E (m+k) ((s:ℂ)+(t:ℂ)*Complex.I)).re) from funext (fun t => ih m c s t)]
        simpa only [Nat.add_succ,pow_succ,mul_assoc] using (realZ (m+k) (c*Complex.I^k) s z).deriv
    have dzq (j : ℕ) (s z : ℝ) : iteratedDeriv j (q s) z =
        (Complex.I^j*E j ((s:ℂ)+(z:ℂ)*Complex.I)).re := by
      simpa only [E,p0,Polynomial.eval_one,one_mul,Nat.zero_add,q] using! rz j 0 1 s z
    have dsq (i : ℕ) (s z : ℝ) : iteratedDeriv i (fun t : ℝ => q t z) s =
        (E i ((s:ℂ)+(z:ℂ)*Complex.I)).re := by
      simpa only [E,p0,Polynomial.eval_one,one_mul,Nat.zero_add,q] using! rs i 0 1 s z
    have mixed (i j : ℕ) (s z : ℝ) : D i j s z =
        (Complex.I^j*E (i+j) ((s:ℂ)+(z:ℂ)*Complex.I)).re := by
      dsimp only [D]
      rw [show (fun t : ℝ => iteratedDeriv j (q t) z) =
        (fun t : ℝ => (Complex.I^j*E j ((t:ℂ)+(z:ℂ)*Complex.I)).re) from funext (fun t => dzq j t z)]
      simpa only [Nat.add_comm] using! rs i j (Complex.I^j) s z
    have qcommute (i j : ℕ) (s z : ℝ) :
        iteratedDeriv j (fun t : ℝ => iteratedDeriv i (fun u : ℝ => q u t) s) z = D i j s z := by
      rw [mixed]
      rw [show (fun t : ℝ => iteratedDeriv i (fun u : ℝ => q u t) s) =
        (fun t : ℝ => (E i ((s:ℂ)+(t:ℂ)*Complex.I)).re) from funext (fun t => dsq i s t)]
      simpa only [one_mul] using! rz j i 1 s z
  
    have polybound : ∀ A : Polynomial ℂ, ∀ R : ℝ, 0 ≤ R →
        ∃ C : ℝ, 0 < C ∧ ∃ d : ℕ, ∀ s z : ℝ, |s| ≤ R →
          ‖A.eval ((s:ℂ)+(z:ℂ)*Complex.I)‖ ≤ C*(1+|z|)^d := by
      as_aux_lemma =>
        intro A
        induction A using Polynomial.induction_on' with
        | monomial n c =>
          intro R hR
          refine ⟨(‖c‖+1)*(1+R)^n,by positivity,n,?_⟩
          intro s z hs
          have hw : ‖(s:ℂ)+(z:ℂ)*Complex.I‖ ≤ (1+R)*(1+|z|) := by
            calc
              _ ≤ ‖(s:ℂ)‖+‖(z:ℂ)*Complex.I‖ := norm_add_le _ _
              _ = |s|+|z| := by simp
              _ ≤ _ := by nlinarith only [hs,mul_nonneg hR (abs_nonneg z)]
          simp only [Polynomial.eval_monomial,norm_mul,norm_pow]
          calc
            _ ≤ (‖c‖+1)*((1+R)*(1+|z|))^n := by
              exact mul_le_mul (by linarith only [norm_nonneg c])
                (pow_le_pow_left₀ (norm_nonneg _) hw n) (pow_nonneg (norm_nonneg _) n) (by positivity)
            _ = _ := by rw [mul_pow]; ring
        | add A B hA hB =>
          intro R hR
          obtain ⟨C,hC,d,ha⟩ := hA R hR
          obtain ⟨K,hK,e,hb⟩ := hB R hR
          refine ⟨C+K,add_pos hC hK,d+e,?_⟩
          intro s z hs
          have ht : (1:ℝ) ≤ 1+|z| := by linarith only [abs_nonneg z]
          have hd : (1+|z|)^d ≤ (1+|z|)^(d+e) := pow_le_pow_right₀ ht (Nat.le_add_right d e)
          have he : (1+|z|)^e ≤ (1+|z|)^(d+e) := pow_le_pow_right₀ ht (Nat.le_add_left e d)
          calc
            _ ≤ ‖A.eval ((s:ℂ)+(z:ℂ)*Complex.I)‖+‖B.eval ((s:ℂ)+(z:ℂ)*Complex.I)‖ := by
              rw [Polynomial.eval_add]; exact norm_add_le _ _
            _ ≤ C*(1+|z|)^d+K*(1+|z|)^e := add_le_add (ha s z hs) (hb s z hs)
            _ ≤ C*(1+|z|)^(d+e)+K*(1+|z|)^(d+e) :=
              add_le_add (mul_le_mul_of_nonneg_left hd hC.le) (mul_le_mul_of_nonneg_left he hK.le)
            _ = _ := by ring
    have gaussian_absorb : ∀ k : ℕ, ∃ B : ℝ, 0 < B ∧ ∀ z : ℝ,
        (1+|z|)^k*Real.exp (-(z^2)) ≤ B*Real.exp (-(z^2)/2) := by
      as_aux_lemma =>
        intro k
        refine ⟨4^k*(k.factorial:ℝ)*Real.exp (1/2),by positivity,?_⟩
        intro z
        let x : ℝ := (1+z^2)/2
        have hx : 0 ≤ x := by dsimp [x]; positivity
        have ht : 1+|z| ≤ 4*x := by
          dsimp [x]
          nlinarith only [sq_nonneg (|z|-1),sq_abs z,sq_nonneg z]
        have hf : (0:ℝ) < (k.factorial:ℝ) := by exact_mod_cast Nat.factorial_pos k
        have hp : x^k ≤ Real.exp x*(k.factorial:ℝ) :=
          (div_le_iff₀ hf).mp (Real.pow_div_factorial_le_exp x hx k)
        have he : Real.exp x*Real.exp (-(z^2)) = Real.exp (1/2)*Real.exp (-(z^2)/2) := by
          rw [← Real.exp_add,← Real.exp_add]
          congr 1
          dsimp [x]
          ring
        calc
          _ ≤ (4*x)^k*Real.exp (-(z^2)) :=
            mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) ht k) (Real.exp_pos _).le
          _ = 4^k*x^k*Real.exp (-(z^2)) := by rw [mul_pow]
          _ ≤ 4^k*(Real.exp x*(k.factorial:ℝ))*Real.exp (-(z^2)) :=
            mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hp (by positivity)) (Real.exp_pos _).le
          _ = 4^k*(k.factorial:ℝ)*(Real.exp x*Real.exp (-(z^2))) := by ring
          _ = _ := by rw [he]; ring
    have normE (n : ℕ) (s z : ℝ) : ‖E n ((s:ℂ)+(z:ℂ)*Complex.I)‖ =
        ‖(P n).eval ((s:ℂ)+(z:ℂ)*Complex.I)‖*Real.exp (s^2-z^2) := by
      have hr : (((s:ℂ)+(z:ℂ)*Complex.I)^2).re = s^2-z^2 := by
        simp only [pow_two,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
          Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im]
        ring
      simp only [E,norm_mul,Complex.norm_exp,hr]
    have kernel_weighted : ∀ i j k : ℕ, ∀ R : ℝ, 0 ≤ R → ∃ C : ℝ, 0 < C ∧
        ∀ s z : ℝ, |s| ≤ R →
        (1+|z|)^k*|D i j s z| ≤ C*Real.exp (-(z^2)/2) := by
      intro i j k R hR
      obtain ⟨C,hC,d,hpoly⟩ := polybound (P (i+j)) R hR
      obtain ⟨B,hB,hgauss⟩ := gaussian_absorb (k+d)
      refine ⟨C*Real.exp (R^2)*B,by positivity,?_⟩
      intro s z hs
      have hr : s^2 ≤ R^2 := by nlinarith only [(abs_le.mp hs).1,(abs_le.mp hs).2,sq_abs s]
      have hd : |D i j s z| ≤ C*(1+|z|)^d*Real.exp (R^2-z^2) := by
        calc
          _ ≤ ‖Complex.I^j*E (i+j) ((s:ℂ)+(z:ℂ)*Complex.I)‖ := by rw [mixed]; exact Complex.abs_re_le_norm _
          _ = ‖E (i+j) ((s:ℂ)+(z:ℂ)*Complex.I)‖ := by simp only [norm_mul,norm_pow,Complex.norm_I,one_pow,one_mul]
          _ = _ := normE _ _ _
          _ ≤ _ := mul_le_mul (hpoly s z hs) (Real.exp_le_exp.mpr (sub_le_sub_right hr (z^2)))
            (Real.exp_pos _).le (by positivity)
      have he : Real.exp (R^2-z^2) = Real.exp (R^2)*Real.exp (-(z^2)) := by
        simpa only [sub_eq_add_neg] using (Real.exp_add (R^2) (-(z^2)))
      calc
        _ ≤ (1+|z|)^k*(C*(1+|z|)^d*Real.exp (R^2-z^2)) :=
          mul_le_mul_of_nonneg_left hd (by positivity)
        _ = C*Real.exp (R^2)*((1+|z|)^(k+d)*Real.exp (-(z^2))) := by rw [he,pow_add]; ring
        _ ≤ C*Real.exp (R^2)*(B*Real.exp (-(z^2)/2)) :=
          mul_le_mul_of_nonneg_left (hgauss z) (by positivity)
        _ = _ := by ring
  
    have smooth_slice (i : ℕ) (s : ℝ) :
        ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞)
          (fun z : ℝ => (E i ((s:ℂ)+(z:ℂ)*Complex.I)).re) := by
      have cp : ContDiff ℂ (↑(⊤ : ℕ∞) : WithTop ℕ∞) (fun w : ℂ => (P i).eval w) := by
        simpa only [Polynomial.coe_aeval_eq_eval] using!
          (P i).contDiff_aeval (𝕜 := ℂ) (↑(⊤ : ℕ∞) : WithTop ℕ∞)
      have ce : ContDiff ℂ (↑(⊤ : ℕ∞) : WithTop ℕ∞) (E i) := by
        exact cp.mul (Complex.contDiff_exp.comp (contDiff_id.pow 2))
      have cl : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞)
          (fun z : ℝ => (s:ℂ)+(z:ℂ)*Complex.I) := by
        have co : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) (fun z : ℝ => (z:ℂ)) := Complex.ofRealCLM.contDiff
        exact (contDiff_const (c := (s:ℂ))).add (co.mul (contDiff_const (c := Complex.I)))
      have cer : ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) (E i) := ce.restrict_scalars ℝ
      simpa only [Function.comp_def] using! Complex.reCLM.contDiff.comp (cer.comp cl)
  
    have under (l u : ℝ) (f g : ℝ → ℝ → ℝ)
        (hf : ContDiff ℝ 1 (Function.uncurry f))
        (hfg : ∀ x θ : ℝ, HasDerivAt (fun t => f t θ) (g x θ) x)
        (x : ℝ) : HasDerivAt (fun t => ∫ θ in l..u, f t θ) (∫ θ in l..u, g x θ) x := by
      as_aux_lemma =>
        have hd := intervalIntegral.hasFDerivAt_integral_of_contDiffOn
          (μ := MeasureTheory.volume) (f := f) (u := Set.univ)
          (a := l) (b := u) (x₀ := x) Filter.univ_mem hf.contDiffOn
        have he : (fun θ => fderiv ℝ (fun t => f t θ) x) =
            fun θ => g x θ • (1 : ℝ →L[ℝ] ℝ) := by
          funext θ
          ext t
          simp only [fderiv_eq_deriv_mul,(hfg x θ).deriv,
            ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,smul_eq_mul]
        rw [he,intervalIntegral.integral_smul_const] at hd
        simpa using! hd.hasDerivAt
    have under2 (f g : ℝ → ℝ → ℝ → ℝ)
        (hf : ContDiff ℝ 1 (fun x : (ℝ×ℝ)×ℝ => f x.1.1 x.1.2 x.2))
        (hfg : ∀ x t θ : ℝ, HasDerivAt (fun v => f v t θ) (g x t θ) x)
        (x : ℝ) : HasDerivAt
        (fun v => ∫ t in (0:ℝ)..1, ∫ θ in (0:ℝ)..Real.pi, f v t θ)
        (∫ t in (0:ℝ)..1, ∫ θ in (0:ℝ)..Real.pi, g x t θ) x := by
      as_aux_lemma =>
        have ci : ContDiff ℝ 1 (fun p : ℝ×ℝ => ∫ θ in (0:ℝ)..Real.pi, f p.1 p.2 θ) :=
          hf.parametric_intervalIntegral (μ := MeasureTheory.volume) (a := (0:ℝ)) (b := Real.pi)
        exact under 0 1 (fun v t => ∫ θ in (0:ℝ)..Real.pi, f v t θ)
          (fun v t => ∫ θ in (0:ℝ)..Real.pi, g v t θ) ci
          (fun v t => by
            have hc : ContDiff ℝ 1 (Function.uncurry (fun a θ : ℝ => f a t θ)) := by
              have hm : ContDiff ℝ 1 (fun p : ℝ×ℝ => ((p.1,t),p.2)) := by fun_prop
              exact hf.comp hm
            exact under 0 Real.pi _ _ hc (fun a θ => hfg a t θ) v) x
    have iterchain (F : ℕ → ℝ → ℝ)
        (hF : ∀ n x, HasDerivAt (F n) (F (n+1) x) x) :
        ∀ n m : ℕ, ∀ x : ℝ, iteratedDeriv n (F m) x = F (m+n) x := by
      as_aux_lemma =>
        intro n
        induction n with
        | zero => intro m x; simp
        | succ n ih =>
          intro m x
          rw [iteratedDeriv_succ,show iteratedDeriv n (F m) = F (m+n) from funext (ih m)]
          simpa only [Nat.add_succ] using (hF (m+n) x).deriv
  
    have makeSchwartz (f : ℝ → ℝ) (cf : ContDiff ℝ N f)
        (hb : ∀ k n : ℕ, ∃ C : ℝ, ∀ z : ℝ, |z|^k*|iteratedDeriv n f z| ≤ C) :
        ∃ g : SchwartzMap ℝ ℝ, ∀ z : ℝ, g z = f z := by
      dsimp only [N] at cf ⊢
      as_aux_lemma =>
        refine ⟨⟨f,cf,?_⟩,?_⟩
        · intro k n
          obtain ⟨C,hC⟩ := hb k n
          refine ⟨C,?_⟩
          intro z
          rw [norm_iteratedFDeriv_eq_norm_iteratedDeriv]
          simpa only [Real.norm_eq_abs] using hC z
        · intro z
          rfl
    have smooth_second_slice (f : ℝ×ℝ → ℝ) (cf : ContDiff ℝ N f) (r : ℝ) :
        ContDiff ℝ N (fun z : ℝ => f (r,z)) := by
      as_aux_lemma =>
        have hl : ContDiff ℝ N (fun z : ℝ => (r,z)) := by fun_prop
        exact cf.comp hl
  
    have smoothE (n : ℕ) : ContDiff ℂ N (E n) := by
      have cp : ContDiff ℂ N (fun w : ℂ => (P n).eval w) := by
        simpa only [Polynomial.coe_aeval_eq_eval] using! (P n).contDiff_aeval (𝕜 := ℂ) N
      exact cp.mul (Complex.contDiff_exp.comp (contDiff_id.pow 2))
    have smoothD (i j : ℕ) : ContDiff ℝ N (Function.uncurry (D i j)) := by
      have co1 : ContDiff ℝ N (fun x : ℝ×ℝ => (x.1:ℂ)) := Complex.ofRealCLM.contDiff.comp contDiff_fst
      have co2 : ContDiff ℝ N (fun x : ℝ×ℝ => (x.2:ℂ)) := Complex.ofRealCLM.contDiff.comp contDiff_snd
      have cw : ContDiff ℝ N (fun x : ℝ×ℝ => (x.1:ℂ)+(x.2:ℂ)*Complex.I) :=
        co1.add (co2.mul (contDiff_const (c := Complex.I)))
      have ce : ContDiff ℝ N (E (i+j)) := (smoothE (i+j)).restrict_scalars ℝ
      have hc := Complex.reCLM.contDiff.comp
        ((contDiff_const (c := Complex.I^j)).mul (ce.comp cw))
      have he : Function.uncurry (D i j) =
          (fun x : ℝ×ℝ => (Complex.I^j*E (i+j) ((x.1:ℂ)+(x.2:ℂ)*Complex.I)).re) := by
        funext x
        exact mixed i j x.1 x.2
      rw [he]
      exact hc
    have dsD (i j : ℕ) (s z : ℝ) : HasDerivAt (fun t : ℝ => D i j t z) (D (i+1) j s z) s := by
      rw [show (fun t : ℝ => D i j t z) =
        (fun t : ℝ => (Complex.I^j*E (i+j) ((t:ℂ)+(z:ℂ)*Complex.I)).re) from funext (fun t => mixed i j t z)]
      have he : (i+1)+j = (i+j)+1 := by omega
      simpa only [mixed,he] using! realS (i+j) (Complex.I^j) s z
    have dzD (i j : ℕ) (s z : ℝ) : HasDerivAt (D i j s) (D i (j+1) s z) z := by
      rw [show D i j s =
        (fun t : ℝ => (Complex.I^j*E (i+j) ((s:ℂ)+(t:ℂ)*Complex.I)).re) from funext (fun t => mixed i j s t)]
      simpa only [mixed,Nat.add_succ,pow_succ,mul_assoc] using! realZ (i+j) (Complex.I^j) s z
    have d00 (s z : ℝ) : D 0 0 s z = q s z := by simp [D]
    have a00 (r z : ℝ) : A 0 0 r z = Y r z := by simp only [A,Y,d00,pow_zero,mul_one]
  
    have angular_integrand (i : ℕ) (f : ℝ×ℝ → ℝ) (hf : ContDiff ℝ N f) :
        ContDiff ℝ N (fun p : (ℝ×ℝ)×ℝ =>
          (Real.sin p.2)^2*(Real.cos p.2)^i*f (p.1.1*Real.cos p.2,p.1.2)) := by
      as_aux_lemma =>
        have hm : ContDiff ℝ N (fun p : (ℝ×ℝ)×ℝ => (p.1.1*Real.cos p.2,p.1.2)) := by fun_prop
        have hw : ContDiff ℝ N (fun p : (ℝ×ℝ)×ℝ => (Real.sin p.2)^2*(Real.cos p.2)^i) := by fun_prop
        exact hw.mul (hf.comp hm)
    have disk_integrand (p v : ℕ) (f : ℝ×ℝ → ℝ) (hf : ContDiff ℝ N f) :
        ContDiff ℝ N (fun x : (((ℝ×ℝ)×ℝ)×ℝ)×ℝ =>
          x.1.2^(p+v+1)*((Real.cos x.2)^p*(Real.sin x.2)^v*
          f (x.1.2*(x.1.1.1.1*Real.cos x.2+x.1.1.1.2*Real.sin x.2),x.1.1.2))) := by
      as_aux_lemma =>
        have hm : ContDiff ℝ N (fun x : (((ℝ×ℝ)×ℝ)×ℝ)×ℝ =>
          (x.1.2*(x.1.1.1.1*Real.cos x.2+x.1.1.1.2*Real.sin x.2),x.1.1.2)) := by fun_prop
        have hw : ContDiff ℝ N (fun x : (((ℝ×ℝ)×ℝ)×ℝ)×ℝ =>
          x.1.2^(p+v+1)*((Real.cos x.2)^p*(Real.sin x.2)^v)) := by fun_prop
        simpa only [mul_assoc] using! hw.mul (hf.comp hm)
    have cA (i j : ℕ) : ContDiff ℝ N (Function.uncurry (A i j)) := by
      have hi := (angular_integrand i _ (smoothD i j)).parametric_intervalIntegral
        (μ := MeasureTheory.volume) (a := (0:ℝ)) (b := Real.pi)
      exact (contDiff_const (c := 2/Real.pi)).mul hi
    have cG (p v j : ℕ) : ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => G p v j x.1.1 x.1.2 x.2) := by
      have hi := (disk_integrand p v _ (smoothD (p+v) j)).parametric_intervalIntegral
        (μ := MeasureTheory.volume) (a := (0:ℝ)) (b := Real.pi)
      have ho := hi.parametric_intervalIntegral
        (μ := MeasureTheory.volume) (a := (0:ℝ)) (b := (1:ℝ))
      have he : (fun x : ((ℝ×ℝ)×ℝ)×ℝ => ∫ θ in (0:ℝ)..Real.pi,
          x.2^(p+v+1)*((Real.cos θ)^p*(Real.sin θ)^v*
          D (p+v) j (x.2*(x.1.1.1*Real.cos θ+x.1.1.2*Real.sin θ)) x.1.2)) =
        (fun x : ((ℝ×ℝ)×ℝ)×ℝ => x.2^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,
          (Real.cos θ)^p*(Real.sin θ)^v*D (p+v) j
          (x.2*(x.1.1.1*Real.cos θ+x.1.1.2*Real.sin θ)) x.1.2)) := by
        funext x
        exact intervalIntegral.integral_const_mul _ _
      dsimp only [Function.uncurry] at ho
      simp_rw [intervalIntegral.integral_const_mul] at ho
      exact (contDiff_const (c := 2/Real.pi)).mul ho
  
    have drA (i j : ℕ) (r z : ℝ) : HasDerivAt (fun x : ℝ => A i j x z) (A (i+1) j r z) r := by
      dsimp only [A]
      as_aux_lemma =>
        have hc := angular_integrand i _ (smoothD i j)
        have hm : ContDiff ℝ N (fun x : ℝ×ℝ => ((x.1,z),x.2)) := by fun_prop
        have hf : ContDiff ℝ 1 (Function.uncurry (fun x θ : ℝ =>
          (Real.sin θ)^2*(Real.cos θ)^i*D i j (x*Real.cos θ) z)) :=
          (hc.comp hm).of_le (by simp [N])
        have hd := under 0 Real.pi _
          (fun x θ => (Real.sin θ)^2*(Real.cos θ)^(i+1)*D (i+1) j (x*Real.cos θ) z)
          hf (fun x θ => by
            have harg : HasDerivAt (fun x : ℝ => x*Real.cos θ) (Real.cos θ) x :=
              by simpa using (hasDerivAt_id x).mul_const (Real.cos θ)
            have h := HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s : ℝ => D i j s z)
              (h := fun x : ℝ => x*Real.cos θ) x (dsD i j (x*Real.cos θ) z) harg
            apply (h.const_mul ((Real.sin θ)^2*(Real.cos θ)^i)).congr_deriv
            simp only [pow_succ]
            ring) r
        exact hd.const_mul (2/Real.pi)
    have dzA (i j : ℕ) (r z : ℝ) : HasDerivAt (A i j r) (A i (j+1) r z) z := by
      dsimp only [A]
      as_aux_lemma =>
        have hc := angular_integrand i _ (smoothD i j)
        have hm : ContDiff ℝ N (fun x : ℝ×ℝ => ((r,x.1),x.2)) := by fun_prop
        have hf : ContDiff ℝ 1 (Function.uncurry (fun x θ : ℝ =>
          (Real.sin θ)^2*(Real.cos θ)^i*D i j (r*Real.cos θ) x)) :=
          (hc.comp hm).of_le (by simp [N])
        have hd := under 0 Real.pi _ _ hf (fun x θ =>
          (dzD i j (r*Real.cos θ) x).const_mul ((Real.sin θ)^2*(Real.cos θ)^i)) z
        exact hd.const_mul (2/Real.pi)
    have az (i n : ℕ) (r z : ℝ) : iteratedDeriv n (A i 0 r) z = A i n r z := by
      simpa using iterchain (fun j => A i j r) (fun j x => dzA i j r x) n 0 z
    have ar (n j : ℕ) (r z : ℝ) : iteratedDeriv n (fun t => A 0 j t z) r = A n j r z := by
      simpa using iterchain (fun i t => A i j t z) (fun i t => drA i j t z) n 0 r
    have sy (i j : ℕ) (r z : ℝ) : S i j r z = A i j r z := by
      have hz : (fun t => iteratedDeriv j (Y t) z) = (fun t => A 0 j t z) := by
        funext t
        rw [show Y t = A 0 0 t from funext (fun z => (a00 t z).symm)]
        exact az 0 j t z
      dsimp only [S]
      rw [hz]
      exact ar i j r z
    have ys (i j : ℕ) (r z : ℝ) :
        iteratedDeriv j (fun t => iteratedDeriv i (fun u => Y u t) r) z = A i j r z := by
      have hr : (fun t => iteratedDeriv i (fun u => Y u t) r) = A i 0 r := by
        funext t
        rw [show (fun u => Y u t) = (fun u => A 0 0 u t) from funext (fun u => (a00 u t).symm)]
        exact ar i 0 r t
      rw [hr]
      exact az i j r z
  
    have gflat (p v j : ℕ) (a b z : ℝ) : G p v j a b z =
        (2/Real.pi)*(∫ t in (0:ℝ)..1, ∫ θ in (0:ℝ)..Real.pi,
          t^(p+v+1)*((Real.cos θ)^p*(Real.sin θ)^v*
          D (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z)) := by
      dsimp only [G]
      congr 1
      apply intervalIntegral.integral_congr
      intro t _
      exact (intervalIntegral.integral_const_mul _ _).symm
    have daG (p v j : ℕ) (a b z : ℝ) :
        HasDerivAt (fun x : ℝ => G p v j x b z) (G (p+1) v j a b z) a := by
      simp only [gflat]
      as_aux_lemma =>
        have hc := disk_integrand p v _ (smoothD (p+v) j)
        have hm : ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => ((((x.1.1,b),z),x.1.2),x.2)) := by fun_prop
        have hf : ContDiff ℝ 1 (fun x : (ℝ×ℝ)×ℝ =>
            x.1.2^(p+v+1)*((Real.cos x.2)^p*(Real.sin x.2)^v*
            D (p+v) j (x.1.2*(x.1.1*Real.cos x.2+b*Real.sin x.2)) z)) :=
          (hc.comp hm).of_le (by simp [N])
        have hd := under2 _
          (fun x t θ => t^((p+1)+v+1)*((Real.cos θ)^(p+1)*(Real.sin θ)^v*
            D ((p+1)+v) j (t*(x*Real.cos θ+b*Real.sin θ)) z)) hf
          (fun x t θ => by
            have harg : HasDerivAt (fun x : ℝ => t*(x*Real.cos θ+b*Real.sin θ)) (t*Real.cos θ) x := by
              simpa only [one_mul,mul_comm] using!
                (((hasDerivAt_id x).mul_const (Real.cos θ)).add_const (b*Real.sin θ)).const_mul t
            have hc := HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s : ℝ => D (p+v) j s z)
              (h := fun x : ℝ => t*(x*Real.cos θ+b*Real.sin θ)) x
              (dsD (p+v) j (t*(x*Real.cos θ+b*Real.sin θ)) z) harg
            have h := (hc.const_mul ((Real.cos θ)^p*(Real.sin θ)^v)).const_mul (t^(p+v+1))
            have he : (p+1)+v = p+v+1 := by omega
            rw [he]
            apply h.congr_deriv
            simp only [pow_succ]
            ring) a
        exact hd.const_mul (2/Real.pi)
    have dbG (p v j : ℕ) (a b z : ℝ) :
        HasDerivAt (fun y : ℝ => G p v j a y z) (G p (v+1) j a b z) b := by
      simp only [gflat]
      as_aux_lemma =>
        have hc := disk_integrand p v _ (smoothD (p+v) j)
        have hm : ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => ((((a,x.1.1),z),x.1.2),x.2)) := by fun_prop
        have hf : ContDiff ℝ 1 (fun x : (ℝ×ℝ)×ℝ =>
            x.1.2^(p+v+1)*((Real.cos x.2)^p*(Real.sin x.2)^v*
            D (p+v) j (x.1.2*(a*Real.cos x.2+x.1.1*Real.sin x.2)) z)) :=
          (hc.comp hm).of_le (by simp [N])
        have hd := under2 _
          (fun y t θ => t^(p+(v+1)+1)*((Real.cos θ)^p*(Real.sin θ)^(v+1)*
            D (p+(v+1)) j (t*(a*Real.cos θ+y*Real.sin θ)) z)) hf
          (fun y t θ => by
            have harg : HasDerivAt (fun y : ℝ => t*(a*Real.cos θ+y*Real.sin θ)) (t*Real.sin θ) y := by
              simpa only [one_mul,mul_comm] using!
                (((hasDerivAt_id y).mul_const (Real.sin θ)).const_add (a*Real.cos θ)).const_mul t
            have hc := HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := fun s : ℝ => D (p+v) j s z)
              (h := fun y : ℝ => t*(a*Real.cos θ+y*Real.sin θ)) y
              (dsD (p+v) j (t*(a*Real.cos θ+y*Real.sin θ)) z) harg
            have h := (hc.const_mul ((Real.cos θ)^p*(Real.sin θ)^v)).const_mul (t^(p+v+1))
            rw [show p+(v+1) = p+v+1 by omega]
            apply h.congr_deriv
            simp only [pow_succ]
            ring) b
        exact hd.const_mul (2/Real.pi)
    have dzG (p v j : ℕ) (a b z : ℝ) :
        HasDerivAt (G p v j a b) (G p v (j+1) a b z) z := by
      rw [show G p v j a b = (fun z : ℝ => (2/Real.pi)*
          (∫ t in (0:ℝ)..1, ∫ θ in (0:ℝ)..Real.pi,
          t^(p+v+1)*((Real.cos θ)^p*(Real.sin θ)^v*
          D (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z))) from
        funext (fun z => gflat p v j a b z)]
      simp only [gflat]
      as_aux_lemma =>
        have hc := disk_integrand p v _ (smoothD (p+v) j)
        have hm : ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => ((((a,b),x.1.1),x.1.2),x.2)) := by fun_prop
        have hf : ContDiff ℝ 1 (fun x : (ℝ×ℝ)×ℝ =>
            x.1.2^(p+v+1)*((Real.cos x.2)^p*(Real.sin x.2)^v*
            D (p+v) j (x.1.2*(a*Real.cos x.2+b*Real.sin x.2)) x.1.1)) :=
          (hc.comp hm).of_le (by simp [N])
        have hd := under2 _ _ hf (fun x t θ =>
          ((dzD (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) x).const_mul
            ((Real.cos θ)^p*(Real.sin θ)^v)).const_mul (t^(p+v+1))) z
        exact hd.const_mul (2/Real.pi)
  
    have radial : ∀ f : ℝ → ℝ, ContDiff ℝ 1 f → ∀ r : ℝ,
        (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*f (r*Real.cos θ)) =
        (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,
          f ((r*t)*Real.cos θ))) := by
      as_aux_lemma =>
        intro f hf
        let Z : ℝ → ℝ := fun r => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
          (Real.sin θ)^2*f (r*Real.cos θ))
        let I : ℝ → ℝ := fun r => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
          (Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ))
        let K : ℝ → ℝ := fun r => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
          f (r*Real.cos θ))
        have cf : Continuous f := hf.continuous
        have cdf : Continuous (deriv f) := hf.continuous_deriv_one
        have df (x : ℝ) : HasDerivAt f (deriv f x) x :=
          (hf.differentiable (by norm_num) x).hasDerivAt
        have hm (x c : ℝ) : HasDerivAt (fun t : ℝ => t*c) c x := by
          convert (hasDerivAt_id x).mul_const c using 1 <;>
            (try ext t) <;> (try simp only [id_eq]) <;> ring
        have dZ (r : ℝ) : HasDerivAt Z (I r) r := by
          have hc : ContDiff ℝ 1 (Function.uncurry (fun r θ : ℝ =>
              (Real.sin θ)^2*f (r*Real.cos θ))) := by
            try dsimp only [Function.uncurry]
            fun_prop
          have dh (r θ : ℝ) : HasDerivAt (fun t : ℝ => (Real.sin θ)^2*f (t*Real.cos θ))
              ((Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) r := by
            have hd := HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := f)
              (h := fun t : ℝ => t*Real.cos θ) r (df (r*Real.cos θ)) (hm r (Real.cos θ))
            convert hd.const_mul ((Real.sin θ)^2) using 1 <;> (try ext t) <;>
              (try simp only [Function.comp_def, Pi.mul_apply, id_eq]) <;> ring
          have hd := intervalIntegral.hasFDerivAt_integral_of_contDiffOn
            (μ := MeasureTheory.volume) (f := fun r θ : ℝ => (Real.sin θ)^2*f (r*Real.cos θ))
            (u := Set.univ) (a := 0) (b := Real.pi) (x₀ := r) Filter.univ_mem hc.contDiffOn
          have he : (fun θ => fderiv ℝ (fun t : ℝ => (Real.sin θ)^2*f (t*Real.cos θ)) r) =
              fun θ => ((Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) • (1 : ℝ →L[ℝ] ℝ) := by
            funext θ
            ext v
            simp only [fderiv_eq_deriv_mul, (dh r θ).deriv,
              ContinuousLinearMap.smul_apply, ContinuousLinearMap.one_apply, smul_eq_mul]
          rw [he, intervalIntegral.integral_smul_const] at hd
          have hh : HasDerivAt (fun r : ℝ => ∫ θ in (0:ℝ)..Real.pi,
              (Real.sin θ)^2*f (r*Real.cos θ))
              (∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) r := by
            simpa using hd.hasDerivAt
          exact hh.const_mul (2/Real.pi)
        have euler (r : ℝ) : 2*Z r+r*I r = K r := by
          let A : ℝ → ℝ := fun θ => f (r*Real.cos θ)
          let B : ℝ → ℝ := fun θ => (Real.sin θ)^2*f (r*Real.cos θ)
          let C : ℝ → ℝ := fun θ => (Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)
          have cA : Continuous A := by dsimp [A]; fun_prop
          have cB : Continuous B := by dsimp [B]; fun_prop
          have cC : Continuous C := by dsimp [C]; fun_prop
          have hd (θ : ℝ) : HasDerivAt (fun s : ℝ => Real.sin s*Real.cos s*f (r*Real.cos s))
              (((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
                r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) θ := by
            have hg : HasDerivAt (fun s : ℝ => r*Real.cos s) (-r*Real.sin θ) θ := by
              convert (Real.hasDerivAt_cos θ).const_mul r using 1 <;> ring
            have hq := HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := f)
              (h := fun s : ℝ => r*Real.cos s) θ (df (r*Real.cos θ)) hg
            convert (((Real.hasDerivAt_sin θ).mul (Real.hasDerivAt_cos θ)).mul hq) using 1 <;>
              (try ext t) <;> (try simp only [Function.comp_def, Pi.mul_apply, id_eq]) <;> ring
          have hp (θ : ℝ) : ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
              r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ) = A θ-2*B θ-r*C θ := by
            dsimp [A,B,C]
            rw [show (Real.cos θ)^2=1-(Real.sin θ)^2 by nlinarith [Real.sin_sq_add_cos_sq θ]]
            ring
          have cD : Continuous (fun θ => ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
              r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) := by fun_prop
          have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun θ _ => hd θ)
            (a := (0:ℝ)) (b := Real.pi) (cD.intervalIntegrable 0 Real.pi)
          have h0 : (∫ θ in (0:ℝ)..Real.pi,
              ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
              r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) = 0 := by
            simpa only [Real.sin_pi, Real.sin_zero, zero_mul, sub_self] using hh
          have he : (∫ θ in (0:ℝ)..Real.pi,
              ((Real.cos θ)^2-(Real.sin θ)^2)*f (r*Real.cos θ)-
              r*(Real.sin θ)^2*Real.cos θ*deriv f (r*Real.cos θ)) =
              (∫ θ in (0:ℝ)..Real.pi, A θ)-2*(∫ θ in (0:ℝ)..Real.pi, B θ)-
              r*(∫ θ in (0:ℝ)..Real.pi, C θ) := by
            calc
              _ = ∫ θ in (0:ℝ)..Real.pi, A θ-2*B θ-r*C θ :=
                intervalIntegral.integral_congr (fun θ _ => hp θ)
              _ = _ := by
                rw [intervalIntegral.integral_sub
                  ((cA.intervalIntegrable 0 Real.pi).sub ((cB.intervalIntegrable 0 Real.pi).const_mul 2))
                  ((cC.intervalIntegrable 0 Real.pi).const_mul r),
                  intervalIntegral.integral_sub (cA.intervalIntegrable 0 Real.pi)
                    ((cB.intervalIntegrable 0 Real.pi).const_mul 2),
                  intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
          rw [he] at h0
          dsimp [Z,I,K]
          dsimp [A,B,C] at h0
          linear_combination -(2/Real.pi)*h0
        have cK : Continuous K := by
          have hc : ContDiff ℝ 1 (fun p : ℝ × ℝ => f (p.1*Real.cos p.2)) := by fun_prop
          exact ((contDiff_const : ContDiff ℝ 1 (fun _ : ℝ => (2/Real.pi))).mul
            (hc.parametric_intervalIntegral (μ := MeasureTheory.volume) (a := (0:ℝ))
              (b := Real.pi))).continuous
        intro r
        have hd (t : ℝ) : HasDerivAt (fun s : ℝ => s^2*Z (r*s)) (t*K (r*t)) t := by
          have hr : HasDerivAt (fun s : ℝ => r*s) r t := by
            convert (hasDerivAt_id t).const_mul r using 1 <;> (try ext s) <;>
              (try simp only [id_eq]) <;> ring
          have hz := HasDerivAt.comp (𝕜 := ℝ) (𝕜' := ℝ) (h₂ := Z)
            (h := fun s : ℝ => r*s) t (dZ (r*t)) hr
          have hh : HasDerivAt (fun s : ℝ => s^2*Z (r*s))
              (2*t*Z (r*t)+t^2*(I (r*t)*r)) t := by
            convert ((hasDerivAt_id t).pow 2).mul hz using 1 <;>
              (try ext s) <;> (try simp only [Function.comp_def, Pi.mul_apply, Pi.pow_apply, id_eq]) <;> ring
          have he : 2*t*Z (r*t)+t^2*(I (r*t)*r) = t*K (r*t) := by
            calc
              _ = t*(2*Z (r*t)+(r*t)*I (r*t)) := by ring
              _ = _ := by rw [euler]
          rwa [he] at hh
        have hc : Continuous (fun t : ℝ => t*K (r*t)) := by fun_prop
        have hh := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hd t)
          (a := (0:ℝ)) (b := 1) (hc.intervalIntegrable 0 1)
        simp only [one_pow, mul_one, one_mul, zero_pow (by norm_num : (2:ℕ) ≠ 0), zero_mul,
          sub_zero] at hh
        dsimp [K] at hh
        have he : (∫ t in (0:ℝ)..1, t*((2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
            f ((r*t)*Real.cos θ)))) =
            (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,
              f ((r*t)*Real.cos θ))) := by
          rw [← intervalIntegral.integral_const_mul]
          apply intervalIntegral.integral_congr
          intro t _
          ring
        rw [he] at hh
        exact hh.symm
    have rotation : ∀ f : ℝ → ℝ, Function.Even f → ∀ a b t : ℝ,
        (∫ θ in (0:ℝ)..Real.pi, f (t*(a*Real.cos θ+b*Real.sin θ))) =
        ∫ θ in (0:ℝ)..Real.pi, f ((Real.sqrt (a^2+b^2)*t)*Real.cos θ) := by
      as_aux_lemma =>
        intro f heven a b t
        let c : ℂ := ⟨a,b⟩
        let r : ℝ := Real.sqrt (a^2+b^2)
        let φ : ℝ := Complex.arg c
        have hn : ‖c‖ = r := by simp [c,r,Complex.norm_def,Complex.normSq_apply,pow_two]
        have ha : r*Real.cos φ = a := by
          rw [← hn]
          exact Complex.norm_mul_cos_arg c
        have hb : r*Real.sin φ = b := by
          rw [← hn]
          exact Complex.norm_mul_sin_arg c
        let g : ℝ → ℝ := fun θ => f ((r*t)*Real.cos θ)
        have hg : Function.Periodic g Real.pi := by
          intro θ
          dsimp [g]
          rw [Real.cos_add_pi, mul_neg, heven]
        have hs : (∫ θ in (0:ℝ)..Real.pi, g (θ-φ)) =
            ∫ θ in (0:ℝ)..Real.pi, g θ := by
          rw [intervalIntegral.integral_comp_sub_right]
          simpa only [zero_sub, zero_add, add_zero, sub_eq_add_neg, add_comm] using
            hg.intervalIntegral_add_eq (-φ) 0
        calc
          _ = ∫ θ in (0:ℝ)..Real.pi, g (θ-φ) := by
            apply intervalIntegral.integral_congr
            intro θ _
            apply congrArg f
            try dsimp [g]
            rw [Real.cos_sub, ← ha, ← hb]
            ring
          _ = _ := hs
    have representation : ∀ f : ℝ → ℝ, ContDiff ℝ 1 f → Function.Even f → ∀ a b : ℝ,
        (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,
          (Real.sin θ)^2*f (Real.sqrt (a^2+b^2)*Real.cos θ)) =
        (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,
          f (t*(a*Real.cos θ+b*Real.sin θ)))) := by
      as_aux_lemma =>
        intro f hf he a b
        have hh := radial f hf (Real.sqrt (a^2+b^2))
        apply hh.trans
        apply congrArg (fun x : ℝ => (2/Real.pi)*x)
        apply intervalIntegral.integral_congr
        intro t _
        apply congrArg (fun x : ℝ => t*x)
        exact (rotation f he a b t).symm
    have slicing_smooth :
        let n : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
        ∀ f : ℝ × ℝ → ℝ, ContDiff ℝ n f → ∀ z : ℝ,
          ContDiff ℝ 1 (fun s : ℝ => f (s,z)) := by
      as_aux_lemma =>
        dsimp only
        intro f hf z
        have hc : ContDiff ℝ 1 f := hf.of_le (by simp)
        have hl : ContDiff ℝ 1 (fun s : ℝ => (s,z)) := by fun_prop
        exact hc.comp hl
    have qreal (s z : ℝ) : q s z = Real.exp (s^2-z^2)*Real.cos (2*s*z) := by
      have hr : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).re = s^2-z^2 := by
        simp only [pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
        ring
      have hi : ((((s:ℂ)+(z:ℂ)*Complex.I)^2)).im = 2*s*z := by
        simp only [pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
          Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
        ring
      dsimp [q]
      rw [Complex.exp_re, hr, hi]
    have qe (s z : ℝ) : q (-s) z = q s z := by
      simp only [qreal, neg_sq, mul_neg, neg_mul, Real.cos_neg]
  
    have ycg (a b z : ℝ) : YC a b z = G 0 0 0 a b z := by
      have cq : ContDiff ℝ N (Function.uncurry q) := by
        have he : D 0 0 = q := funext (fun s => funext (fun z => d00 s z))
        simpa only [he] using smoothD 0 0
      have cs : ContDiff ℝ 1 (fun s : ℝ => q s z) := slicing_smooth _ cq z
      simpa only [YC,Y,R,G,d00,zero_add,add_zero,pow_one,pow_zero,one_mul] using
        representation (fun s => q s z) cs (fun s => qe s z) a b
    have hy (p v j : ℕ) (a b z : ℝ) : H p v j a b z = G p v j a b z := by
      have hz (x y : ℝ) : iteratedDeriv j (YC x y) z = G 0 0 j x y z := by
        rw [show YC x y = G 0 0 0 x y from funext (fun z => ycg x y z)]
        simpa using iterchain (fun k => G 0 0 k x y) (fun k z => dzG 0 0 k x y z) j 0 z
      have hv (x : ℝ) : iteratedDeriv v (fun y => iteratedDeriv j (YC x y) z) b = G 0 v j x b z := by
        simp_rw [hz]
        simpa using iterchain (fun k y => G 0 k j x y z) (fun k y => dbG 0 k j x y z) v 0 b
      dsimp only [H]
      simp_rw [hv]
      simpa using iterchain (fun k x => G k v j x b z) (fun k x => daG k v j x b z) p 0 a
  
    have integral_budget (l u w : ℝ) (f g : ℝ → ℝ) (hab : l ≤ u) (hw : 0 ≤ w)
        (cg : Continuous g) (hfg : ∀ x ∈ Set.Icc l u, w*|f x| ≤ g x) :
        w*|∫ x in l..u, f x| ≤ ∫ x in l..u, g x := by
      as_aux_lemma =>
        have hh := intervalIntegral.norm_integral_le_of_norm_le (μ := MeasureTheory.volume) (f := fun x => w*f x)
          hab (Filter.Eventually.of_forall (fun x hx => by
            simpa only [Real.norm_eq_abs,abs_mul,abs_of_nonneg hw] using
              hfg x ⟨le_of_lt hx.1,hx.2⟩)) (cg.intervalIntegrable l u)
        simpa only [intervalIntegral.integral_const_mul,Real.norm_eq_abs,abs_mul,abs_of_nonneg hw] using hh
    have angular_budget (i : ℕ) (w B : ℝ) (f : ℝ → ℝ) (hw : 0 ≤ w)
        (hf : ∀ θ : ℝ, w*|f θ| ≤ B) :
        w*|(2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^i*f θ)| ≤ B := by
      as_aux_lemma =>
        have hb := integral_budget 0 Real.pi w
          (fun θ => (Real.sin θ)^2*(Real.cos θ)^i*f θ)
          (fun θ => (Real.sin θ)^2*B) Real.pi_pos.le hw (by fun_prop)
          (fun θ _ => by
            have hc : |Real.cos θ|^i ≤ 1 := pow_le_one₀ (abs_nonneg _) (Real.abs_cos_le_one θ)
            rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg _),abs_pow]
            calc
              _ = (Real.sin θ)^2*(|Real.cos θ|^i*(w*|f θ|)) := by ring
              _ ≤ (Real.sin θ)^2*(1*B) := mul_le_mul_of_nonneg_left
                (mul_le_mul hc (hf θ) (mul_nonneg hw (abs_nonneg _)) zero_le_one) (sq_nonneg _)
              _ = _ := by ring)
        have hm : (∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*B) = (Real.pi/2)*B := by
          rw [intervalIntegral.integral_mul_const,integral_sin_sq]
          simp only [Real.sin_zero,Real.sin_pi,zero_mul,zero_sub,add_zero,sub_zero,zero_add]
        rw [hm] at hb
        rw [abs_mul,abs_of_nonneg (div_nonneg (by norm_num) Real.pi_pos.le)]
        calc
          _ = (2/Real.pi)*(w*|∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^i*f θ|) := by ring
          _ ≤ (2/Real.pi)*((Real.pi/2)*B) := mul_le_mul_of_nonneg_left hb (by positivity)
          _ = B := by field_simp [Real.pi_ne_zero] <;> ring
    have disk_budget (p v : ℕ) (w B : ℝ) (F : ℝ → ℝ → ℝ) (hw : 0 ≤ w)
        (hf : ∀ t ∈ Set.Icc (0:ℝ) 1, ∀ θ : ℝ, w*|F t θ| ≤ B) :
        w*|(2/Real.pi)*(∫ t in (0:ℝ)..1, t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,
          (Real.cos θ)^p*(Real.sin θ)^v*F t θ))| ≤ (2/(((p+v:ℕ):ℝ)+2))*B := by
      as_aux_lemma =>
        have hi (t : ℝ) (ht : t ∈ Set.Icc (0:ℝ) 1) :
            w*|∫ θ in (0:ℝ)..Real.pi, (Real.cos θ)^p*(Real.sin θ)^v*F t θ| ≤ Real.pi*B := by
          have hh := integral_budget 0 Real.pi w
            (fun θ => (Real.cos θ)^p*(Real.sin θ)^v*F t θ)
            (fun _ => B) Real.pi_pos.le hw continuous_const (fun θ _ => by
              have hc : |Real.cos θ|^p ≤ 1 := pow_le_one₀ (abs_nonneg _) (Real.abs_cos_le_one θ)
              have hs : |Real.sin θ|^v ≤ 1 := pow_le_one₀ (abs_nonneg _) (Real.abs_sin_le_one θ)
              have hcs : |Real.cos θ|^p*|Real.sin θ|^v ≤ 1 := by
                simpa using mul_le_mul hc hs (pow_nonneg (abs_nonneg _) _) zero_le_one
              rw [abs_mul,abs_mul,abs_pow,abs_pow]
              calc
                _ = (|Real.cos θ|^p*|Real.sin θ|^v)*(w*|F t θ|) := by ring
                _ ≤ 1*B := mul_le_mul hcs (hf t ht θ) (mul_nonneg hw (abs_nonneg _)) zero_le_one
                _ = B := one_mul B)
          simpa only [intervalIntegral.integral_const,sub_zero,smul_eq_mul] using hh
        have ho := integral_budget 0 1 w
          (fun t => t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi, (Real.cos θ)^p*(Real.sin θ)^v*F t θ))
          (fun t => t^(p+v+1)*(Real.pi*B)) (by norm_num) hw (by fun_prop) (fun t ht => by
            rw [abs_mul,abs_of_nonneg (pow_nonneg ht.1 _)]
            calc
              _ = t^(p+v+1)*(w*|∫ θ in (0:ℝ)..Real.pi, (Real.cos θ)^p*(Real.sin θ)^v*F t θ|) := by ring
              _ ≤ _ := mul_le_mul_of_nonneg_left (hi t ht) (pow_nonneg ht.1 _))
        have hm : (∫ t in (0:ℝ)..1, t^(p+v+1)) = 1/(((p+v:ℕ):ℝ)+2) := by
          rw [integral_pow]
          simp only [one_pow,zero_pow (by omega : p+v+1+1 ≠ 0),sub_zero,Nat.cast_add,Nat.cast_one]
          ring
        rw [intervalIntegral.integral_mul_const,hm] at ho
        rw [abs_mul,abs_of_nonneg (div_nonneg (by norm_num) Real.pi_pos.le)]
        calc
          _ = (2/Real.pi)*(w*|∫ t in (0:ℝ)..1, t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,
            (Real.cos θ)^p*(Real.sin θ)^v*F t θ)|) := by ring
          _ ≤ (2/Real.pi)*((1/(((p+v:ℕ):ℝ)+2))*(Real.pi*B)) :=
            mul_le_mul_of_nonneg_left ho (by positivity)
          _ = (2/(((p+v:ℕ):ℝ)+2))*B := by field_simp [Real.pi_ne_zero] <;> ring
    have disk_argument (a b t θ : ℝ) (ht : t ∈ Set.Icc (0:ℝ) 1) :
        |t*(a*Real.cos θ+b*Real.sin θ)| ≤ R a b := by
      dsimp only [R]
      as_aux_lemma =>
        have hs : (a*Real.cos θ+b*Real.sin θ)^2+(a*Real.sin θ-b*Real.cos θ)^2 = a^2+b^2 := by
          linear_combination (a^2+b^2)*(Real.sin_sq_add_cos_sq θ)
        have hr : (Real.sqrt (a^2+b^2))^2 = a^2+b^2 := Real.sq_sqrt (by positivity)
        have hx : |a*Real.cos θ+b*Real.sin θ| ≤ Real.sqrt (a^2+b^2) := by
          apply (sq_le_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).mp
          rw [sq_abs,hr]
          calc
            _ ≤ (a*Real.cos θ+b*Real.sin θ)^2+(a*Real.sin θ-b*Real.cos θ)^2 :=
              le_add_of_nonneg_right (sq_nonneg _)
            _ = a^2+b^2 := hs
        rw [abs_mul,abs_of_nonneg ht.1]
        simpa only [one_mul] using mul_le_mul ht.2 hx (abs_nonneg _) (by norm_num : (0:ℝ) ≤ 1)
  
    have signed_budget (i j k : ℕ) (L : ℝ) (hL : 0 ≤ L) :
        ∃ C : ℝ, 0 < C ∧
          (∀ s z : ℝ, |s| ≤ L → (1+|z|)^k*|D i j s z| ≤ C*Real.exp (-z^2/2)) ∧
          (∀ r z : ℝ, |r| ≤ L → (1+|z|)^k*|S i j r z| ≤ C*Real.exp (-z^2/2)) := by
      obtain ⟨C,hC,hk⟩ := kernel_weighted i j k L hL
      refine ⟨C,hC,hk,?_⟩
      intro r z hr
      rw [sy]
      apply angular_budget i ((1+|z|)^k) (C*Real.exp (-z^2/2)) (fun θ => D i j (r*Real.cos θ) z) (by positivity)
      intro θ
      apply hk
      calc
        |r*Real.cos θ| = |r| *|Real.cos θ| := abs_mul _ _
        _ ≤ |r| *1 := mul_le_mul_of_nonneg_left (Real.abs_cos_le_one θ) (abs_nonneg _)
        _ ≤ L := by simpa using hr
    have cartesian_budget (p v j k : ℕ) (L : ℝ) (hL : 0 ≤ L) :
        ∃ C : ℝ, 0 < C ∧
          (∀ s z : ℝ, |s| ≤ L → (1+|z|)^k*|D (p+v) j s z| ≤ C*Real.exp (-z^2/2)) ∧
          (∀ a b z : ℝ, R a b ≤ L →
            (1+|z|)^k*|H p v j a b z| ≤ (2/(((p+v:ℕ):ℝ)+2))*C*Real.exp (-z^2/2)) := by
      obtain ⟨C,hC,hk⟩ := kernel_weighted (p+v) j k L hL
      refine ⟨C,hC,hk,?_⟩
      intro a b z hr
      rw [hy]
      have hh := disk_budget p v ((1+|z|)^k) (C*Real.exp (-z^2/2))
        (fun t θ => D (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z) (by positivity)
        (fun t ht θ => hk _ z ((disk_argument a b t θ ht).trans hr))
      simpa only [G,mul_assoc] using hh
  
    have cy : ContDiff ℝ N (Function.uncurry Y) := by
      have he : Function.uncurry Y = Function.uncurry (A 0 0) := by
        funext x
        exact (a00 x.1 x.2).symm
      rw [he]
      exact cA 0 0
    have cyc : ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => YC x.1.1 x.1.2 x.2) := by
      have he : (fun x : (ℝ×ℝ)×ℝ => YC x.1.1 x.1.2 x.2) =
          (fun x : (ℝ×ℝ)×ℝ => G 0 0 0 x.1.1 x.1.2 x.2) := by
        funext x
        exact ycg x.1.1 x.1.2 x.2
      rw [he]
      exact cG 0 0 0
    refine ⟨cy,cyc,(fun i j r z => ⟨sy i j r z,ys i j r z⟩),signed_budget,hy,cartesian_budget,?_⟩
    intro i r
    have hr (z : ℝ) : iteratedDeriv i (fun t : ℝ => Y t z) r = A i 0 r z := by
      rw [show (fun t : ℝ => Y t z) = (fun t : ℝ => A 0 0 t z) from funext (fun t => (a00 t z).symm)]
      exact ar i 0 r z
    have cf : ContDiff ℝ N (A i 0 r) := smooth_second_slice _ (cA i 0) r
    have hb : ∀ k n : ℕ, ∃ C : ℝ, ∀ z : ℝ, |z|^k*|iteratedDeriv n (A i 0 r) z| ≤ C := by
      intro k n
      obtain ⟨C,hC,_,hbound⟩ := signed_budget i n k |r| (abs_nonneg r)
      refine ⟨C,?_⟩
      intro z
      rw [az i n r z]
      calc
        _ ≤ (1+|z|)^k*|A i n r z| := mul_le_mul_of_nonneg_right
          (pow_le_pow_left₀ (abs_nonneg z) (by linarith only [abs_nonneg z]) k) (abs_nonneg _)
        _ ≤ C*Real.exp (-z^2/2) := by
          have hh := hbound r z le_rfl
          rw [sy i n r z] at hh
          exact hh
        _ ≤ C*1 := mul_le_mul_of_nonneg_left
          (Real.exp_le_one_iff.mpr (by nlinarith only [sq_nonneg z])) hC.le
        _ = C := mul_one C
    obtain ⟨f,hf⟩ := makeSchwartz (A i 0 r) cf hb
    exact ⟨f,fun z => (hf z).trans (hr z).symm⟩
end BRKWorkspace
