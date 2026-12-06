import FrozenBase
namespace BRKWorkspace
theorem candidate : BRKWorkspace.target := by
  let X : Type := ℕ×Bool
  let f : X → ℝ := fun x => if x.2 then 1 else -1
  let read : X → ℕ := fun x => x.1
  let risk : (ℕ → ℝ) → ENNReal := fun G => ⨆ x : X,ENNReal.ofReal (|f x-G (read x)|)
  let raw : (ℕ → ℝ) → ℝ := fun G => ⨆ x : X,|f x-G (read x)|
  let Gnat : ℕ → ℝ := fun n => (n:ℝ)
  change (⨅ G : ℕ → ℝ,risk G)=1 ∧ (⨅ G : ℕ → ℝ,raw G)=0 ∧ risk Gnat=⊤ ∧ raw Gnat=0
  have ones (x : X) : |f x|=1 := by cases h : x.2 <;> simp [f,h]
  have two (g : ℝ) : 1≤max (|1-g|) (|-1-g|) := by
   apply le_max_iff.mpr
   by_cases hg : 0≤g
   · right
     rw [abs_of_nonpos (by linarith : -1-g≤0)]
     linarith
   · left
     rw [abs_of_nonneg (by linarith : 0≤1-g)]
     linarith
  have lower : (1:ENNReal)≤⨅ G : ℕ → ℝ,risk G := by
   apply le_iInf
   intro G
   rcases le_max_iff.mp (two (G 0)) with h | h
   · have hp : ENNReal.ofReal (1:ℝ)≤risk G := (ENNReal.ofReal_le_ofReal h).trans (le_iSup (fun x : X => ENNReal.ofReal (|f x-G (read x)|)) (0,true))
     simpa [f,read] using hp
   · have hp : ENNReal.ofReal (1:ℝ)≤risk G := (ENNReal.ofReal_le_ofReal h).trans (le_iSup (fun x : X => ENNReal.ofReal (|f x-G (read x)|)) (0,false))
     simpa [f,read] using hp
  have upper : (⨅ G : ℕ → ℝ,risk G)≤1 := by
   apply le_trans (iInf_le risk (fun _ => 0))
   apply iSup_le
   intro x
   simp only [sub_zero,ones x,ENNReal.ofReal_one]
   exact le_rfl
  have notbdd : ¬BddAbove (Set.range (fun x : X => |f x-Gnat (read x)|)) := by
   rintro ⟨a,ha⟩
   obtain ⟨n,hn⟩ := exists_nat_gt a
   have hh := ha (Set.mem_range_self (n,false))
   change |-1-(n:ℝ)|≤a at hh
   have nh : (0:ℝ)≤(n:ℝ) := Nat.cast_nonneg n
   rw [abs_of_nonpos (by linarith : -1-(n:ℝ)≤0)] at hh
   linarith
  have rz : raw Gnat=0 := by
   change (⨆ x : X,|f x-Gnat (read x)|)=0
   rw [ciSup_of_not_bddAbove notbdd]
   simp
  have topRisk : risk Gnat=⊤ := by
   have hn (n : ℕ) : (n:ENNReal)≤risk Gnat := by
    have nh : (0:ℝ)≤(n:ℝ) := Nat.cast_nonneg n
    have hh : ENNReal.ofReal (n:ℝ)≤risk Gnat := by
     apply le_trans (ENNReal.ofReal_le_ofReal (show (n:ℝ)≤|-1-(n:ℝ)| by rw [abs_of_nonpos (by linarith)];linarith))
     exact le_iSup (fun x : X => ENNReal.ofReal (|f x-Gnat (read x)|)) (n,false)
    simpa using hh
   have hh : (⨆ n : ℕ,(n:ENNReal))≤risk Gnat := iSup_le hn
   simpa only [ENNReal.iSup_natCast,top_le_iff] using hh
  have rn (G : ℕ → ℝ) : 0≤raw G := by
   by_cases hb : BddAbove (Set.range (fun x : X => |f x-G (read x)|))
   · exact (abs_nonneg (f (0,true)-G 0)).trans (le_ciSup hb (0,true))
   · change 0≤⨆ x : X,|f x-G (read x)|
     rw [ciSup_of_not_bddAbove hb]
     simp
  have rawlower : (0:ℝ)≤⨅ G : ℕ → ℝ,raw G := le_ciInf rn
  have rb : BddBelow (Set.range raw) := by
   refine ⟨0,?_⟩
   rintro a ⟨G,rfl⟩
   exact rn G
  have rawupper : (⨅ G : ℕ → ℝ,raw G)≤0 := (ciInf_le rb Gnat).trans (le_of_eq rz)
  exact ⟨le_antisymm upper lower,le_antisymm rawupper rawlower,topRisk,rz⟩
end BRKWorkspace
