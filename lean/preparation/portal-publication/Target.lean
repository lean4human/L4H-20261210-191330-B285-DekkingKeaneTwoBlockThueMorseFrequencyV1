import Mathlib

/-- The two-block substitution in Section 4 of arXiv:2202.13548v1. -/
def DekkingKeaneTwoBlockTM.kappaTM : Bool → Bool → Fin 3 → Bool
  | false, false => ![false, false, true]
  | false, true => ![false, true, false]
  | true, false => ![true, false, true]
  | true, true => ![true, true, false]

/-- Its fixed point with the initial pair 00, with positions indexed from zero. -/
def DekkingKeaneTwoBlockTM.tmFixed : ℕ → Bool
  | 0 => false
  | 1 => false
  | n + 2 =>
    if h : (n + 2) % 3 = 0 then DekkingKeaneTwoBlockTM.tmFixed (2 * ((n + 2) / 3))
    else DekkingKeaneTwoBlockTM.kappaTM (DekkingKeaneTwoBlockTM.tmFixed (2 * ((n + 2) / 3))) (DekkingKeaneTwoBlockTM.tmFixed (2 * ((n + 2) / 3) + 1))
      ⟨(n + 2) % 3, Nat.mod_lt _ (by decide)⟩
termination_by n => n
decreasing_by all_goals omega

/-- Dekking–Keane Conjecture 4 for the substitution in arXiv:2202.13548v1. -/
def wishpool_target_prop : Prop := Filter.Tendsto
    (fun N : ℕ => (((Finset.range N).filter (fun n => DekkingKeaneTwoBlockTM.tmFixed n = true)).card : ℝ) / N)
    Filter.atTop (nhds (1 / 2))
