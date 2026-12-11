-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Words.TwoBlockSubstitution.ThueMorseFrequency

open D5.S1.Words.TwoBlockSubstitution.ThueMorseFrequency (kappaTM result tmFixed)

private theorem kappaTM_eq (a b : Bool) (r : Fin 3) :
    DekkingKeaneTwoBlockTM.kappaTM a b r = kappaTM a b r := by
  cases a <;> cases b <;> rfl

private theorem tmFixed_eq (n : ℕ) :
    DekkingKeaneTwoBlockTM.tmFixed n = tmFixed n := by
  refine Nat.strongRecOn (motive := fun i => DekkingKeaneTwoBlockTM.tmFixed i = tmFixed i) n ?_
  intro m
  match m with
  | 0 =>
    intro _
    simp only [DekkingKeaneTwoBlockTM.tmFixed, tmFixed]
  | 1 =>
    intro _
    simp only [DekkingKeaneTwoBlockTM.tmFixed, tmFixed]
  | n + 2 =>
    intro ih
    rw [DekkingKeaneTwoBlockTM.tmFixed, tmFixed]
    split_ifs with h
    · exact ih (2 * ((n + 2) / 3)) (by omega)
    · have hFirst := ih (2 * ((n + 2) / 3)) (by omega)
      have hSecond := ih (2 * ((n + 2) / 3) + 1) (by omega)
      simp only [hFirst, hSecond, kappaTM_eq]

theorem wishpool_solution : wishpool_target_prop := by
  have hFixed : DekkingKeaneTwoBlockTM.tmFixed = tmFixed := funext tmFixed_eq
  unfold wishpool_target_prop
  rw [hFixed]
  exact result
