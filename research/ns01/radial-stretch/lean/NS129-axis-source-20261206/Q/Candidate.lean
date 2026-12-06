import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  classical
  intro G ha
  dsimp only
  let P : SchwartzMap (ℝ×ℝ) ℂ :=
   SchwartzMap.evalCLM ℝ (ℝ×ℝ) ℂ (1,0) (SchwartzMap.fderivCLM ℝ (ℝ×ℝ) ℂ G)
  let Q : ℝ×ℝ → ℂ := fun x => if x.1=0 then P x else G x/(x.1:ℂ)
  let I : ℝ×ℝ → ℂ := fun x => ∫ t in Set.Icc (0:ℝ) 1,P (t*x.1,x.2)
  have drow (r z : ℝ) : HasDerivAt (fun s : ℝ => G (s,z)) (P (r,z)) r := by
   have hp : HasDerivAt (fun s : ℝ => (s,z)) (1,0) r := (hasDerivAt_id r).prodMk (hasDerivAt_const r z)
   exact G.differentiableAt.hasFDerivAt.comp_hasDerivAt r hp
  have qi (r z : ℝ) : Q (r,z)=I (r,z) := by
   by_cases hr : r=0
   · subst r
     simp [Q,I]
   · have hi : r • I (r,z)=G (r,z) := by
      have hh := intervalIntegral.integral_unitInterval_deriv_eq_sub (𝕜:=ℝ)
       (f:=fun s : ℝ => G (s,z)) (f':=fun s : ℝ => P (s,z)) (z₀:=0) (z₁:=r)
       (by fun_prop)
       (fun t ht => by simpa only [zero_add,smul_eq_mul] using drow (t*r) z)
      rw [intervalIntegral.integral_of_le (by norm_num : (0:ℝ)≤1),←MeasureTheory.integral_Icc_eq_integral_Ioc] at hh
      simpa only [zero_add,smul_eq_mul,ha,sub_zero,add_zero] using hh
     have hc : (r:ℂ)*I (r,z)=G (r,z) := by simpa [Algebra.smul_def] using hi
     have rn : (r:ℂ)≠0 := by exact_mod_cast hr
     dsimp only [Q]
     rw [if_neg hr]
     exact (div_eq_iff rn).2 (by simpa only [mul_comm] using hc.symm)
  have he : Q=I := funext (fun x => qi x.1 x.2)
  have smoothI : ContDiff ℝ (↑(⊤:ℕ∞)) I := by
   have sm : ContDiff ℝ (↑(⊤:ℕ∞)) (Function.uncurry (fun (x : ℝ×ℝ) (t : ℝ) => P (t*x.1,x.2))) := by
    apply (P.smooth ⊤).comp
    fun_prop
   exact ContDiff.parametric_integral (μ:=MeasureTheory.volume) (k:=Set.Icc (0:ℝ) 1)
    isCompact_Icc (by exact Set.Subset.rfl) (by simp) sm
  have rapid (k : ℕ) : ∃ C : ℝ,0≤C ∧ ∀ x : ℝ×ℝ,‖x‖^k*‖Q x‖≤C := by
   let A : ℝ := 2^k*(Finset.Iic (k,0)).sup (fun m => SchwartzMap.seminorm ℝ m.1 m.2) P
   let C : ℝ := |A|+1
   have cp : 0≤C := by positivity
   have hp (x : ℝ×ℝ) : (1+‖x‖)^k*‖P x‖≤C := by
    have hh : (1+‖x‖)^k*‖P x‖≤A := by
     simpa only [A,norm_iteratedFDeriv_zero] using
      SchwartzMap.one_add_le_sup_seminorm_apply (𝕜:=ℝ) (m:=(k,0)) (k:=k) (n:=0) le_rfl le_rfl P x
    exact hh.trans ((le_abs_self A).trans (by dsimp only [C];linarith))
   obtain ⟨B,bp,hb⟩ := G.decay k 0
   have hb' (x : ℝ×ℝ) : ‖x‖^k*‖G x‖≤B := by simpa only [norm_iteratedFDeriv_zero] using hb x
   refine ⟨C+B,by linarith,?_⟩
   intro x
   by_cases hs : ‖x.1‖≤1
   · have hf (t : ℝ) : ‖x‖^k*‖P (t*x.1,x.2)‖≤C := by
      have hn : ‖x‖≤1+‖(t*x.1,x.2)‖ := by
       rw [Prod.norm_def]
       apply max_le
       · exact hs.trans (by have := norm_nonneg (t*x.1,x.2);linarith)
       · exact (le_max_right ‖t*x.1‖ ‖x.2‖).trans (by simp [Prod.norm_def])
      exact (by gcongr : ‖x‖^k*‖P (t*x.1,x.2)‖≤(1+‖(t*x.1,x.2)‖)^k*‖P (t*x.1,x.2)‖).trans (hp _)
     have hh := MeasureTheory.norm_setIntegral_le_of_norm_le_const
      (μ:=MeasureTheory.volume) (s:=Set.Icc (0:ℝ) 1)
      (f:=fun t : ℝ => (‖x‖^k) • P (t*x.1,x.2)) (C:=C) (by simp)
      (fun t ht => by simpa only [norm_smul,norm_pow,norm_norm] using hf t)
     have hq : ‖x‖^k*‖Q x‖≤C := by
      rw [he]
      rw [MeasureTheory.integral_smul] at hh
      have hh' : ‖(‖x‖^k) • I x‖≤C := by simpa [I,MeasureTheory.measureReal_def] using hh
      simpa only [norm_smul,norm_pow,norm_norm] using hh'
     exact hq.trans (by linarith)
   · have hn : 1<‖x.1‖ := lt_of_not_ge hs
     have hr : x.1≠0 := by intro h;rw [h,norm_zero] at hn;linarith
     have hq : ‖Q x‖≤‖G x‖ := by
      dsimp only [Q]
      rw [if_neg hr,norm_div,Complex.norm_real]
      exact div_le_self (norm_nonneg _) hn.le
     exact (mul_le_mul_of_nonneg_left hq (by positivity)).trans ((hb' x).trans (by linarith))
  refine ⟨?_,?_,?_,rapid⟩
  · change ContDiff ℝ (↑(⊤:ℕ∞)) Q
    rw [he];exact smoothI
  · exact qi
  · intro z;simp only [Q,ite_true]
end BRKWorkspace
