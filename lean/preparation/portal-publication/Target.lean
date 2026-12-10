import Mathlib

/-- The positive-length blocks around the cut after position i have equal letter counts. -/
def akpCenteredAbelianPower {r : ℕ} (w : ℤ → Fin r) (k l : ℕ) (i : ℤ) : Prop :=
  0 < l ∧ ∀ j : ℕ, j < 2 * k → ∀ a : Fin r,
    (List.ofFn fun t : Fin l => w ((i - l * k + 1 + j * l) + t)).count a =
      (List.ofFn fun t : Fin l => w ((i - l * k + 1) + t)).count a

/-- Ordinary periodicity of a bi-infinite word. -/
def akpOrdinaryPeriodic {r : ℕ} (w : ℤ → Fin r) : Prop :=
  ∃ p : ℕ, 0 < p ∧ ∀ n : ℤ, w (n + p) = w n

/-- A nonperiodic word witnessing the two-length condition for exponent 2k. -/
def akpTwoLengthWitness (k : ℕ) : Prop :=
  ∃ (r : ℕ) (w : ℤ → Fin r) (l₁ l₂ : ℕ),
    0 < l₁ ∧ 0 < l₂ ∧
      (∀ i : ℤ, akpCenteredAbelianPower w k l₁ i ∨ akpCenteredAbelianPower w k l₂ i) ∧
      ¬ akpOrdinaryPeriodic w

/-- The affirmative assertion in Open problem 6.2. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k → akpTwoLengthWitness k
