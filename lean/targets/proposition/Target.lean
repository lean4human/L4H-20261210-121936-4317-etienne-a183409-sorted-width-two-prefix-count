import Mathlib

open Finset

/-- Actual labeled binary matrices; there is no quotient by row or column permutations. -/
abbrev EtienneA183409.Matrix (n : ℕ) := Fin n → Fin 2 → Bool

/-- The increasing lexicographic row ranks are exactly 00,01,10,11. -/
def EtienneA183409.rank (r : Fin 2 → Bool) : ℕ := 2 * (r 0).toNat + (r 1).toNat

/-- Column words are compared at their first unequal entry, with false before true. -/
def EtienneA183409.ColumnsLE {n : ℕ} (M : EtienneA183409.Matrix n) : Prop :=
  (∀ i, M i 0 = M i 1) ∨
    ∃ i, M i 0 = false ∧ M i 1 = true ∧ ∀ k, k < i → M k 0 = M k 1

/-- Zero extension is used only to write finite rectangle sums with natural endpoints. -/
def EtienneA183409.cell {n : ℕ} (M : EtienneA183409.Matrix n) (r c : ℕ) : ℕ :=
  if hr : r < n then if hc : c < 2 then (M ⟨r, hr⟩ ⟨c, hc⟩).toNat else 0 else 0

/-- Number of ones in the literal top-left i by j rectangle. -/
def EtienneA183409.ones {n : ℕ} (M : EtienneA183409.Matrix n) (i j : ℕ) : ℕ :=
  ∑ r ∈ range i, ∑ c ∈ range j, EtienneA183409.cell M r c

/-- Every nonempty in-bounds rectangle prefix has at most half ones. -/
def EtienneA183409.PrefixBound {n : ℕ} (M : EtienneA183409.Matrix n) : Prop :=
  ∀ i, 1 ≤ i → i ≤ n → ∀ j, 1 ≤ j → j ≤ 2 → 2 * EtienneA183409.ones M i j ≤ i * j

/-- Both lexicographic constraints and all rectangle-prefix constraints on actual matrices. -/
def EtienneA183409.Admissible {n : ℕ} (M : EtienneA183409.Matrix n) : Prop :=
  Monotone (fun i => EtienneA183409.rank (M i)) ∧ EtienneA183409.ColumnsLE M ∧ EtienneA183409.PrefixBound M

/-- The literal admissible-matrix subtype. -/
abbrev EtienneA183409.Arrays (n : ℕ) :=
  {M : EtienneA183409.Matrix n // EtienneA183409.Admissible M}

/-- The sequence is defined by its literal matrix subtype, independently of any formula. -/
noncomputable def EtienneA183409.a (n : ℕ) : ℕ := Nat.card (EtienneA183409.Arrays n)

/-- The complete integer form of Etienne's conjecture, for every original positive height. -/
def wishpool_target_prop : Prop := ∀ n : ℕ, 1 ≤ n →
  32 * (EtienneA183409.a n : ℤ) = 2 * (n : ℤ) ^ 3 + 11 * (n : ℤ) ^ 2 + 31 * n + 27 +
    ((n : ℤ) ^ 2 + n + 5) * (-1 : ℤ) ^ n
