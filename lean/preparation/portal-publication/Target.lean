import Mathlib

open scoped BigOperators

/-- Only entries with `i < j` represent prescribed pair marginals. -/
def HalliwellMawby.PairTables (n : ℕ) := Fin n → Fin n → Bool → Bool → ℝ

def HalliwellMawby.IsPairFamily {n : ℕ} (p : HalliwellMawby.PairTables n) : Prop :=
  (∀ i j, i < j → (∀ a b, 0 ≤ p i j a b) ∧ (∑ a, ∑ b, p i j a b = 1)) ∧
  ∃ m : Fin n → Bool → ℝ,
    ∀ i j, i < j →
      (∀ a, ∑ b, p i j a b = m i a) ∧
      (∀ b, ∑ a, p i j a b = m j b)

noncomputable def HalliwellMawby.sign (a : Bool) : ℝ := if a then 1 else -1

noncomputable def HalliwellMawby.corr {n : ℕ}
    (p : HalliwellMawby.PairTables n) (i j : Fin n) : ℝ :=
  ∑ a, ∑ b, HalliwellMawby.sign a * HalliwellMawby.sign b * p i j a b

def HalliwellMawby.NGonInequalities {n : ℕ} (p : HalliwellMawby.PairTables n) : Prop :=
  ∀ s : Fin n → Bool,
    (if Odd n then (1 : ℝ) else 0) ≤
      n + 2 * ∑ i, ∑ j, if i < j then
        HalliwellMawby.sign (s i) * HalliwellMawby.sign (s j) * HalliwellMawby.corr p i j
      else 0

def HalliwellMawby.ThreeTimeLG {n : ℕ} (p : HalliwellMawby.PairTables n) : Prop :=
  ∀ i j k, i < j → j < k → ∀ a b c : Bool,
    0 ≤ 1 + HalliwellMawby.sign a * HalliwellMawby.sign b * HalliwellMawby.corr p i j +
      HalliwellMawby.sign a * HalliwellMawby.sign c * HalliwellMawby.corr p i k +
      HalliwellMawby.sign b * HalliwellMawby.sign c * HalliwellMawby.corr p j k

/-- The normalized pair marginals force the joint mass to sum to one for `3 ≤ n`. -/
def HalliwellMawby.HasJointDistribution {n : ℕ}
    (p : HalliwellMawby.PairTables n) : Prop :=
  ∃ μ : (Fin n → Bool) → ℝ,
    (∀ x, 0 ≤ μ x) ∧
    ∀ i j, i < j → ∀ a b,
      (∑ x with x i = a ∧ x j = b, μ x) = p i j a b

/-- Halliwell and Mawby, arXiv:1906.04865v2, §4.B, p. 15. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (p : HalliwellMawby.PairTables n), 3 ≤ n → HalliwellMawby.IsPairFamily p →
    HalliwellMawby.NGonInequalities p → HalliwellMawby.ThreeTimeLG p →
    HalliwellMawby.HasJointDistribution p
