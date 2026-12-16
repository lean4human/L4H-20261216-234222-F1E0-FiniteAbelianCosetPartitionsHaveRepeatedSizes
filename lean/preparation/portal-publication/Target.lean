import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (G : Type*) [CommGroup G] [Finite G] (k : ℕ)
    (H : Fin k → Subgroup G) (a : Fin k → G),
    2 ≤ k →
    (∀ x : G, ∃! i : Fin k, (a i)⁻¹ * x ∈ H i) →
    ¬ Pairwise (fun i j : Fin k =>
      Nat.card {x : G // (a i)⁻¹ * x ∈ H i} ≠
      Nat.card {x : G // (a j)⁻¹ * x ∈ H j})
