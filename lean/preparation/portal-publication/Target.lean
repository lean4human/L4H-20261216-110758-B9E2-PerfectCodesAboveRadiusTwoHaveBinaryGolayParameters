import Mathlib.InformationTheory.Hamming

abbrev Word37196 (q n : ℕ) := Fin n → Fin q
abbrev Code37196 (q n : ℕ) := Finset (Word37196 q n)

def perfect37196 {q n : ℕ} (t : ℕ) (C : Code37196 q n) : Prop :=
  ∀ y, ∃! c, c ∈ C ∧ hammingDist y c ≤ t

def nontrivial37196 {q n : ℕ} (C : Code37196 q n) : Prop :=
  2 < C.card ∧ C.card < q ^ n

def wishpool_target_prop : Prop :=
  ∀ q n t : ℕ, 2 ≤ q → 0 < n → 2 < t →
    ∀ C : Code37196 q n, nontrivial37196 C → perfect37196 t C →
      q = 2 ∧ n = 23 ∧ t = 3 ∧ C.card = 2 ^ 12