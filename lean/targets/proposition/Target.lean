import Mathlib

def wishpool_target_prop : Prop :=
  ∃ C : ℕ, 0 < C ∧
    ∀ k : ℕ, 0 < k →
      ∃ (x : ℕ → ℕ) (d : ℕ), 0 < d ∧
        (∀ i : ℕ, i < k → IsSquare (x i)) ∧
        ∀ i : ℕ, i + 1 < k →
          x i + d ≤ x (i + 1) ∧ x (i + 1) ≤ x i + d + C
