import Mathlib

open scoped BigOperators

/-- The entrywise square of a real orthogonal matrix. -/
def ChenDeyNaiveFive.IsOrthostochastic {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∃ U ∈ Matrix.orthogonalGroup (Fin n) ℝ, A = Matrix.of (fun i j => U i j ^ 2)

/-- The signed radical condition for a pair of columns. -/
def ChenDeyNaiveFive.ColumnNaive {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (i j : Fin n) : Prop :=
  ∃ ε : Fin n → ℝ, (∀ k, ε k = 1 ∨ ε k = -1) ∧
    ∑ k, ε k * Real.sqrt (A k i * A k j) = 0

/-- The signed radical condition for a pair of rows. -/
def ChenDeyNaiveFive.RowNaive {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (i j : Fin n) : Prop :=
  ∃ ε : Fin n → ℝ, (∀ k, ε k = 1 ∨ ε k = -1) ∧
    ∑ k, ε k * Real.sqrt (A i k * A j k) = 0

/-- All row and column conditions, with local signs for each pair. -/
def ChenDeyNaiveFive.SatisfiesNaive {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∀ i j : Fin n, i < j →
    ChenDeyNaiveFive.ColumnNaive A i j ∧ ChenDeyNaiveFive.RowNaive A i j

/-- Chen–Dey, Question 5 at order five, stated in the affirmative. -/
def wishpool_target_prop : Prop :=
  ∀ A : Matrix (Fin 5) (Fin 5) ℝ,
    A ∈ doublyStochastic ℝ (Fin 5) →
    ChenDeyNaiveFive.SatisfiesNaive A →
    ChenDeyNaiveFive.IsOrthostochastic A
