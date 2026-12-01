import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  as_aux_lemma =>
    intro X R record c
    dsimp only
    have gap (target : X → ℝ) (x y : X) (hxy : record x=record y) :
        ENNReal.ofReal (|target x-target y|/2) ≤
          ⨅ G : R → ℝ, ⨆ u : X, ENNReal.ofReal |target u-G (record u)| := by
      apply le_iInf
      intro G
      have ht : |target x-target y| ≤ |target x-G (record x)|+|target y-G (record y)| := by
        rw [← hxy]
        calc
          _ = |(target x-G (record x))-(target y-G (record x))| := by congr 1 <;> ring
          _ ≤ _ := abs_sub _ _
      rcases le_total |target x-G (record x)| |target y-G (record y)| with h|h
      · have hb : |target x-target y|/2 ≤ |target y-G (record y)| := by linarith only [ht,h]
        exact (ENNReal.ofReal_le_ofReal hb).trans (le_iSup (fun u : X => ENNReal.ofReal |target u-G (record u)|) y)
      · have hb : |target x-target y|/2 ≤ |target x-G (record x)| := by linarith only [ht,h]
        exact (ENNReal.ofReal_le_ofReal hb).trans (le_iSup (fun u : X => ENNReal.ofReal |target u-G (record u)|) x)
    refine ⟨gap c,?_,?_,?_⟩
    · intro B hB
      apply le_trans (iInf_le _ (fun _ : R => (0:ℝ)))
      apply iSup_le
      intro u
      apply ENNReal.ofReal_le_ofReal
      simpa only [sub_zero] using hB u
    · intro x y hxy hcy
      have he : |c x-c y|/2=|c x| := by
        rw [hcy,sub_neg_eq_add,← two_mul,abs_mul]
        norm_num
      rw [← he]
      exact gap c x y hxy
    · intro x y hxy hsmall
      have hb : |c x|/4 ≤ abs (abs (c x)-abs (c y))/2 := by
        have ht := le_abs_self (|c x|-|c y|)
        linarith only [ht,hsmall]
      exact (ENNReal.ofReal_le_ofReal hb).trans (gap (fun u => |c u|) x y hxy)
end BRKWorkspace
