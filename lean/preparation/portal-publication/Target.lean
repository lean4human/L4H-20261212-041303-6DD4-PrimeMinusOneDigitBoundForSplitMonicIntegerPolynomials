import Mathlib

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, Nat.Prime p →
    ∀ f : Polynomial ℤ,
      f.Monic →
      (∃ roots : List ℚ,
        f.map (Int.castRingHom ℚ) =
          (roots.map fun r => (Polynomial.X : Polynomial ℚ) - Polynomial.C r).prod) →
      (∀ k : ℕ, k ≤ f.natDegree → ¬ ((p : ℤ) ∣ f.coeff k)) →
      ((Nat.digits p (f.natDegree + 1)).filter fun digit => digit != 0).length ≤ p - 1
