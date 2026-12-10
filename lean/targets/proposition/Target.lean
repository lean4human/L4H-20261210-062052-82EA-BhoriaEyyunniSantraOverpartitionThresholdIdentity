import Mathlib

open scoped BigOperators

abbrev besOverpartition (n : ℕ) := Σ p : Nat.Partition n, ↥p.parts.toFinset.powerset

def besMultiplicity {n : ℕ} (o : besOverpartition n) (r : ℕ) : ℕ :=
  o.1.parts.count r

def besLargest {n : ℕ} (o : besOverpartition n) : ℕ :=
  o.1.parts.toFinset.sup id

noncomputable def besBelowThreshold (k n : ℕ) : ℤ :=
  ∑ o : besOverpartition n,
    (((Finset.Icc 1 (besLargest o)).filter (fun r => besMultiplicity o r < k)).card : ℤ)

noncomputable def besTotalParts (n : ℕ) : ℤ :=
  ∑ o : besOverpartition n, (o.1.parts.card : ℤ)

noncomputable def besNonoverlinedFrequency (j n : ℕ) : ℤ :=
  ∑ o : besOverpartition n,
    ((besMultiplicity o j : ℤ) - if j ∈ o.2.1 then 1 else 0)

def wishpool_target_prop : Prop :=
  ∀ (k n : ℕ), 0 < k →
    besBelowThreshold k n =
      besTotalParts n -
        2 * ∑ j ∈ Finset.Icc k n, (-1 : ℤ) ^ (j - k) * besNonoverlinedFrequency j n
