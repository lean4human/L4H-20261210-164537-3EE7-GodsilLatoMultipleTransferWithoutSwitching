import Mathlib

open scoped Matrix.Norms.Operator

/-- The real skew adjacency matrix of a finite simple unweighted oriented graph. -/
def GodsilLato.IsOrientedAdjacency {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  (∀ a, A a a = 0) ∧
  (∀ a b, A b a = -A a b) ∧
  ∀ a b, A a b = 0 ∨ A a b = 1 ∨ A a b = -1

/-- Perfect state transfer from a to b under the skew-adjacency evolution.
For a skew adjacency matrix, the evolution is orthogonal. -/
def GodsilLato.HasPST {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (a b : Fin n) : Prop :=
  ∃ t : ℝ, ‖(NormedSpace.exp (t • A)) b a‖ = 1

/-- A signed permutation commuting with A sends a to b on coordinate lines. -/
def GodsilLato.Switches {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (a b : Fin n) : Prop :=
  ∃ (σ : Equiv.Perm (Fin n)) (s : Fin n → ℝ),
    σ a = b ∧ (∀ x, s x = 1 ∨ s x = -1) ∧
      ∀ x y, A (σ x) (σ y) = s x * s y * A x y

/-- Godsil and Lato, Section 8, final question. -/
def wishpool_target_prop : Prop :=
  ∃ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (C : Finset (Fin n)),
    GodsilLato.IsOrientedAdjacency A ∧ 3 ≤ C.card ∧
      ∀ a ∈ C, ∀ b ∈ C, a ≠ b →
        GodsilLato.HasPST A a b ∧ ¬ GodsilLato.Switches A a b
