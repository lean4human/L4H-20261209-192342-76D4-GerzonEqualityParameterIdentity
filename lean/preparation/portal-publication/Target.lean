import Mathlib

/-- The parameter identity at Gerzon equality in Example 5.8, for dimensions at least two. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [Fintype F], ringChar F ≠ 2 →
    ∀ d : ℕ, 2 ≤ d →
      ∀ B : LinearMap.BilinForm F (Fin d → F), B.IsSymm → B.Nondegenerate →
        ∀ (φ : Fin ((d + 1).choose 2) → Fin d → F) (a b : F),
          ((∀ j, B (φ j) (φ j) = a) ∧ (∀ i j, i ≠ j → B (φ i) (φ j) ^ 2 = b)) →
          a ^ 2 ≠ b →
          a ^ 2 = ((d : F) + 2) * b
