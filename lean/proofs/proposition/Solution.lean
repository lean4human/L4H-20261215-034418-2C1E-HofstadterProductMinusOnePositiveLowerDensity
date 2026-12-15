/- The adapted upstream source is distributed with the Apache License 2.0 text in the repository root LICENSE.
Source: Dominik-O22, erdos424-density, archived revision 880d923260c4553da6747f3893b42eddc36323b5.
-/
import Target
import E424.HofstadterDensity

private theorem hofstadter_rounds_monotone : Monotone hofstadterSequenceSet := by
  apply monotone_nat_of_le_succ
  intro n m hm
  change m ∈ hofstadterSequenceSet n ∪
    hofstadterNextGeneration (hofstadterSequenceSet n)
  exact Or.inl hm

private theorem hofstadter_generated_mem_and_two_le {n : ℕ}
    (hn : Hofstadter.Generated n) : n ∈ hofstadterGeneratedSet ∧ 2 ≤ n := by
  induction hn with
  | two =>
      refine ⟨Set.mem_iUnion.mpr ⟨0, ?_⟩, le_rfl⟩
      change 2 ∈ ({2, 3} : Set ℕ)
      simp
  | three =>
      refine ⟨Set.mem_iUnion.mpr ⟨0, ?_⟩, by decide⟩
      change 3 ∈ ({2, 3} : Set ℕ)
      simp
  | @step a b _ _ hab iha ihb =>
      obtain ⟨i, hi⟩ := Set.mem_iUnion.mp iha.1
      obtain ⟨j, hj⟩ := Set.mem_iUnion.mp ihb.1
      constructor
      · refine Set.mem_iUnion.mpr ⟨max i j + 1, ?_⟩
        change a * b - 1 ∈ hofstadterSequenceSet (max i j) ∪
          hofstadterNextGeneration (hofstadterSequenceSet (max i j))
        exact Or.inr ⟨a, b, hofstadter_rounds_monotone (le_max_left i j) hi,
          hofstadter_rounds_monotone (le_max_right i j) hj, hab, rfl⟩
      · have hprod : 2 * 2 ≤ a * b := Nat.mul_le_mul iha.2 ihb.2
        omega

open Classical in
theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨(1 / 3 : ℝ), by norm_num, ?_⟩
  have hnear : ∀ᶠ y : ℝ in nhds (2 / 3 : ℝ), (1 / 3 : ℝ) < y :=
    Ioi_mem_nhds (show (1 / 3 : ℝ) < 2 / 3 by norm_num)
  have hlarge : ∀ᶠ N : ℕ in Filter.atTop, 1 ≤ N := Filter.eventually_ge_atTop 1
  filter_upwards [Hofstadter.density_eq_two_thirds.eventually hnear, hlarge] with N hN hNlarge
  change (1 / 3 : ℝ) <
    (Set.ncard {n : ℕ | n < N ∧ Hofstadter.Generated n} : ℝ) / (N : ℝ) at hN
  let hits := (Finset.range N).filter fun n => Hofstadter.Generated n
  have hset : {n : ℕ | n < N ∧ Hofstadter.Generated n} = (↑hits : Set ℕ) := by
    ext n
    simp [hits]
  rw [hset, Set.ncard_coe_finset] at hN
  have hNpos : (0 : ℝ) < (N : ℝ) := by
    exact_mod_cast (show 0 < N by omega)
  have hcount : (1 / 3 : ℝ) * (N : ℝ) ≤ (hits.card : ℝ) :=
    le_of_lt ((lt_div_iff₀ hNpos).mp hN)
  have hsubset : hits ⊆ (Finset.Icc 1 N).filter (fun n => n ∈ hofstadterGeneratedSet) := by
    intro n hn
    obtain ⟨hnRange, hnGenerated⟩ := Finset.mem_filter.mp hn
    have hlt : n < N := Finset.mem_range.mp hnRange
    obtain ⟨hnMem, hnTwo⟩ := hofstadter_generated_mem_and_two_le hnGenerated
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_Icc.mpr ⟨by omega, le_of_lt hlt⟩, hnMem⟩
  exact hcount.trans (by exact_mod_cast (Finset.card_le_card hsubset))
