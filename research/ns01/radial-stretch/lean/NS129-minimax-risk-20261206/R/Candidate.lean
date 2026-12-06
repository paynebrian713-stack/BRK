import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  intro X Y hn f read
  letI : Nonempty X := hn
  let risk : (Y → ℝ) → ENNReal := fun G => ⨆ x : X,ENNReal.ofReal (|f x-G (read x)|)
  let mm : ENNReal := ⨅ G : Y → ℝ,risk G
  let clip : ℝ → ℝ → ℝ := fun B g => max (-B) (min B g)
  let Pred : ℝ → Type := fun B => {G : Y → ℝ // ∀ y,|G y|≤B}
  let rm : ℝ → ℝ := fun B => ⨅ G : Pred B,⨆ x : X,|f x-G.val (read x)|
  change (∀ ell : ℝ,∀ x0 x1 : X,(∀ G : Y → ℝ,ell≤max (|f x0-G (read x0)|) (|f x1-G (read x1)|)) → ENNReal.ofReal ell≤mm) ∧ _
  constructor
  · intro ell x0 x1 H
    apply le_iInf
    intro G
    rcases le_max_iff.mp (H G) with h0 | h1
    · exact (ENNReal.ofReal_le_ofReal h0).trans (le_iSup (fun x : X => ENNReal.ofReal (|f x-G (read x)|)) x0)
    · exact (ENNReal.ofReal_le_ofReal h1).trans (le_iSup (fun x : X => ENNReal.ofReal (|f x-G (read x)|)) x1)
  · intro B hB hf
    have scalar (a g : ℝ) (ha : |a|≤B) : |clip B g|≤B ∧ |a-clip B g|≤|a-g| := by
     obtain ⟨hla,hua⟩ := abs_le.mp ha
     by_cases hg : g≤B
     · by_cases hlg : -B≤g
       · simp only [clip,min_eq_right hg,max_eq_right hlg]
         exact ⟨abs_le.mpr ⟨hlg,hg⟩,le_rfl⟩
       · have gl : g≤ -B := le_of_not_ge hlg
         simp only [clip,min_eq_right hg,max_eq_left gl,abs_neg,abs_of_nonneg hB]
         constructor
         · exact le_rfl
         · rw [abs_of_nonneg (by linarith : 0≤a-(-B)),abs_of_nonneg (by linarith : 0≤a-g)]
           linarith
     · have gb : B≤g := le_of_not_ge hg
       have bn : -B≤B := by linarith
       simp only [clip,min_eq_left gb,max_eq_right bn,abs_of_nonneg hB]
       constructor
       · exact le_rfl
       · rw [abs_of_nonpos (by linarith : a-B≤0),abs_of_nonpos (by linarith : a-g≤0)]
         linarith
    have clp (G : Y → ℝ) : (∀ y : Y,|clip B (G y)|≤B) ∧ (∀ x : X,|f x-clip B (G (read x))|≤|f x-G (read x)|) := by
     constructor
     · intro y
       exact (scalar 0 (G y) (by simpa using hB)).1
     · intro x;exact (scalar (f x) (G (read x)) (hf x)).2
    have rc (G : Y → ℝ) : risk (fun y => clip B (G y))≤risk G := by
     apply iSup_mono
     intro x
     exact ENNReal.ofReal_le_ofReal ((clp G).2 x)
    have eqb : mm=(⨅ G : Pred B,risk G.val) := by
     apply le_antisymm
     · apply le_iInf
       intro G
       exact iInf_le risk G.val
     · apply le_iInf
       intro G
       let H : Pred B := ⟨fun y => clip B (G y),(clp G).1⟩
       exact (iInf_le (fun H : Pred B => risk H.val) H).trans (rc G)
    have upper : mm≤ENNReal.ofReal B := by
     apply le_trans (iInf_le risk (fun _ => 0))
     apply iSup_le
     intro x
     simpa only [sub_zero] using ENNReal.ofReal_le_ofReal (hf x)
    have finite : mm≠⊤ := ne_top_of_le_ne_top ENNReal.ofReal_ne_top upper
    let Z : Pred B := ⟨fun _ => 0,fun _ => by simpa using hB⟩
    letI : Nonempty (Pred B) := ⟨Z⟩
    let rr : (Y → ℝ) → ℝ := fun G => ⨆ x : X,|f x-G (read x)|
    have eb (G : Pred B) (x : X) : |f x-G.val (read x)|≤2*B := by
     calc
      |f x-G.val (read x)|≤|f x|+|G.val (read x)| := abs_sub _ _
      _≤B+B := add_le_add (hf x) (G.property (read x))
      _=2*B := by ring
    have rbd (G : Pred B) : BddAbove (Set.range (fun x : X => |f x-G.val (read x)|)) := by
     refine ⟨2*B,?_⟩
     rintro a ⟨x,rfl⟩
     exact eb G x
    have rn (G : Pred B) : 0≤rr G.val := by
     let x : X := Classical.choice hn
     exact (abs_nonneg (f x-G.val (read x))).trans (le_ciSup (rbd G) x)
    have rf (G : Pred B) : risk G.val≠⊤ := by
     apply ne_top_of_le_ne_top ENNReal.ofReal_ne_top
     apply iSup_le
     intro x
     exact ENNReal.ofReal_le_ofReal (eb G x)
    have tr (G : Pred B) : (risk G.val).toReal=rr G.val := by
     change (⨆ x : X,ENNReal.ofReal (|f x-G.val (read x)|)).toReal=rr G.val
     rw [ENNReal.toReal_iSup (fun _ => ENNReal.ofReal_ne_top)]
     simp only [ENNReal.toReal_ofReal (abs_nonneg _)]
     rfl
    have ore (G : Pred B) : ENNReal.ofReal (rr G.val)=risk G.val := by
     rw [←tr G]
     exact ENNReal.ofReal_toReal (rf G)
    have rmnon : 0≤rm B := le_ciInf (fun G : Pred B => rn G)
    have re : ENNReal.ofReal (rm B)=mm := by
     change ENNReal.ofReal (⨅ G : Pred B,rr G.val)=mm
     rw [ENNReal.ofReal_iInf]
     simp_rw [ore]
     exact eqb.symm
    have rupper : rm B≤B := (ENNReal.ofReal_le_ofReal_iff hB).1 (by rw [re];exact upper)
    have tre : mm.toReal=rm B := by rw [←re,ENNReal.toReal_ofReal rmnon]
    refine ⟨clp,eqb,upper,finite,rmnon,rupper,re,tre,?_⟩
    intro ell h
    change ell≤rm B
    rw [←tre]
    exact (ENNReal.ofReal_le_iff_le_toReal finite).1 h
end BRKWorkspace
