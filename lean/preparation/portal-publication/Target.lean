import Mathlib

open Matrix
open scoped BigOperators

/-- The average maximum absolute coordinate of the image of a uniform sign vector. -/
noncomputable def AlborsBadScienceFive.beta {n : ℕ}
    (A : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  ((2 : ℝ) ^ n)⁻¹ * ∑ x : Fin n → Bool, ‖A *ᵥ (fun j => if x j then 1 else -1)‖

/-- Each row has Euclidean length one. -/
def AlborsBadScienceFive.UnitRows {n : ℕ}
    (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∀ i, ∑ j, A i j ^ 2 = 1

/-- The five-dimensional candidate of Albors et al. -/
noncomputable def AlborsBadScienceFive.Astar : Matrix (Fin 5) (Fin 5) ℝ :=
  (1 / (2 * Real.sqrt 3)) • !![2, 2, 0, 0, 2;
    -2, 2, 0, 2, 0;
    -2, 0, 0, -2, 2;
    0, -Real.sqrt 3, Real.sqrt 3, Real.sqrt 3, Real.sqrt 3;
    0, Real.sqrt 3, Real.sqrt 3, -Real.sqrt 3, -Real.sqrt 3]

def wishpool_target_prop : Prop :=
  ∀ A : Matrix (Fin 5) (Fin 5) ℝ,
    AlborsBadScienceFive.UnitRows A →
      AlborsBadScienceFive.beta A ≤ AlborsBadScienceFive.beta AlborsBadScienceFive.Astar
