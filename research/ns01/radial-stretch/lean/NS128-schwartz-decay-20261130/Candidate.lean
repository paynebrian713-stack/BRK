import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
    let P : ℕ → Polynomial ℂ := Nat.rec 1 (fun _ A => A.derivative+Polynomial.C 2*Polynomial.X*A)
    let D : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j s z =>
     iteratedDeriv i (fun t : ℝ => iteratedDeriv j (q t) z) s
    change (∀ i j : ℕ, ∀ s z : ℝ,
     D i j s z = (Complex.I^j*(P (i+j)).eval ((s:ℂ)+(z:ℂ)*Complex.I)*
       Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re ∧
     iteratedDeriv j (fun t : ℝ => iteratedDeriv i (fun u : ℝ => q u t) s) z = D i j s z) ∧
    (∀ i j k : ℕ, ∀ R : ℝ, 0 ≤ R → ∃ C : ℝ, 0 < C ∧
     ∀ s z : ℝ, |s| ≤ R →
     (1+|z|)^k*|D i j s z| ≤ C*Real.exp (-(z^2)/2)) ∧
    (∀ i : ℕ, ∀ s : ℝ, ∃ f : SchwartzMap ℝ ℝ,
     ∀ z : ℝ, f z = iteratedDeriv i (fun t : ℝ => q t z) s)
  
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
    have commute (i j : ℕ) (s z : ℝ) :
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
    have weighted : ∀ i j k : ℕ, ∀ R : ℝ, 0 ≤ R → ∃ C : ℝ, 0 < C ∧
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
    refine ⟨?_,weighted,?_⟩
    · intro i j s z
      refine ⟨?_,commute i j s z⟩
      simpa only [E,mul_assoc] using! mixed i j s z
    · intro i s
      have he : (fun z : ℝ => iteratedDeriv i (fun t : ℝ => q t z) s) =
          (fun z : ℝ => (E i ((s:ℂ)+(z:ℂ)*Complex.I)).re) := funext (fun z => dsq i s z)
      refine ⟨⟨(fun z : ℝ => iteratedDeriv i (fun t : ℝ => q t z) s),?_,?_⟩,?_⟩
      · rw [he]
        exact smooth_slice i s
      · intro k n
        obtain ⟨C,hC,hbound⟩ := weighted i n k |s| (abs_nonneg s)
        refine ⟨C,?_⟩
        intro z
        rw [norm_iteratedFDeriv_eq_norm_iteratedDeriv]
        change |z|^k*|iteratedDeriv n (fun t : ℝ => iteratedDeriv i (fun u : ℝ => q u t) s) z| ≤ C
        rw [commute]
        calc
          _ ≤ (1+|z|)^k*|D i n s z| := mul_le_mul_of_nonneg_right
            (pow_le_pow_left₀ (abs_nonneg z) (by linarith only [abs_nonneg z]) k) (abs_nonneg _)
          _ ≤ C*Real.exp (-(z^2)/2) := hbound s z le_rfl
          _ ≤ C*1 := mul_le_mul_of_nonneg_left (Real.exp_le_one_iff.mpr (by nlinarith only [sq_nonneg z])) hC.le
          _ = C := mul_one C
      · intro z
        rfl
end BRKWorkspace
