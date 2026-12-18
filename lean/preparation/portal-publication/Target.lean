import Mathlib

open scoped BigOperators

/-- An injective generalized triangle whose three selected edge copies use exactly two colors. -/
def WangWangYang.hasTwoColoredF5 {n p : ℕ} (H : Fin p → Finset (Finset (Fin n))) : Prop :=
  ∃ (f : Fin 5 ↪ Fin n) (i j k : Fin p),
    ({i, j, k} : Finset (Fin p)).card = 2 ∧
    ({0, 1, 2} : Finset (Fin 5)).map f ∈ H i ∧
    ({0, 1, 3} : Finset (Fin 5)).map f ∈ H j ∧
    ({2, 3, 4} : Finset (Fin 5)).map f ∈ H k

/-- Wang–Wang–Yang, arXiv:2507.04579v2, Conjecture 5.2 (EJC Conjecture 23). -/
def wishpool_target_prop : Prop :=
  ∀ (n p : ℕ), 0 < n → 2 ≤ p →
    ∀ H : Fin p → Finset (Finset (Fin n)),
      (∀ i, ∀ e ∈ H i, e.card = 3) →
      ¬ WangWangYang.hasTwoColoredF5 H →
      (∑ i, (H i).card) ≤ max (n.choose 3) (p * (n / 3) * ((n + 1) / 3) * ((n + 2) / 3))
