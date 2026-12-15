import Mathlib

def hofstadterNextGeneration (A : Set ℕ) : Set ℕ :=
  {z : ℕ | ∃ x y, x ∈ A ∧ y ∈ A ∧ x ≠ y ∧ z = x * y - 1}

def hofstadterSequenceSet (n : ℕ) : Set ℕ :=
  Nat.rec {2, 3} (fun _ previous => previous ∪ hofstadterNextGeneration previous) n

def hofstadterGeneratedSet : Set ℕ :=
  ⋃ n : ℕ, hofstadterSequenceSet n

open Classical in
def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ᶠ x : ℕ in Filter.atTop,
    c * (x : ℝ) ≤
      (((Finset.Icc 1 x).filter fun n ↦ n ∈ hofstadterGeneratedSet).card : ℝ)
