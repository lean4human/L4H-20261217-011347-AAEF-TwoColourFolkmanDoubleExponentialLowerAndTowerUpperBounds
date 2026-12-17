import Mathlib

def erdos531Forces (k N : ℕ) : Prop :=
  ∀ colour : ℕ → Bool,
    ∃ A : Finset ℕ,
      A ⊆ Finset.Icc 1 N ∧ A.card = k ∧
        ∃ c : Bool, ∀ B : Finset ℕ, B ⊆ A → B.Nonempty →
          Finset.sum B id ∈ Finset.Icc 1 N ∧ colour (Finset.sum B id) = c

def erdos531Tower : ℕ → ℕ
  | 0 => 1
  | Nat.succ i => 2 ^ (3 ^ erdos531Tower i)

def wishpool_target_prop : Prop :=
  IsLeast {N : ℕ | erdos531Forces 1 N} 1 ∧
  IsLeast {N : ℕ | erdos531Forces 2 N} 9 ∧
    ∀ k : ℕ, 2 ≤ k →
      ∃ N : ℕ, IsLeast {n : ℕ | erdos531Forces k n} N ∧
        Real.rpow 2 (((2 : ℝ) ^ (k - 1)) / (k : ℝ)) ≤ (N : ℝ) ∧
        N ≤ 2 ^ erdos531Tower (2 * (k - 1))
