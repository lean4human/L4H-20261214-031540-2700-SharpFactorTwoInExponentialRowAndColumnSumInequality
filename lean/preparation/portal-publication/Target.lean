import Mathlib

def wishpool_target_prop : Prop :=
  let admissible : ℝ → Prop := fun coefficient =>
    ∀ (m n : ℕ), 0 < m → 0 < n →
      ∀ (a : Matrix (Fin m) (Fin n) ℝ), (∀ i j, 0 < a i j) →
        ∀ (x : ℝ), 0 < x →
          let term := fun u : ℝ => 1 / (Real.exp (x / u) - 1)
          coefficient * Finset.sum Finset.univ (fun i =>
            Finset.sum Finset.univ (fun j => term (a i j))) ≤
            Finset.sum Finset.univ (fun i => term (Finset.sum Finset.univ (fun j => a i j))) +
              Finset.sum Finset.univ (fun j => term (Finset.sum Finset.univ (fun i => a i j)))
  admissible 2 ∧ ∀ coefficient : ℝ, 2 < coefficient → ¬ admissible coefficient
