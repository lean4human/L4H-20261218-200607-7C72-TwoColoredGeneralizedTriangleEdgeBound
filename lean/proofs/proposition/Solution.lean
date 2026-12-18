import Mathlib
import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hprop
  let H : Fin 2 → Finset (Finset (Fin 4)) :=
    fun _ => Finset.powersetCard 3 (Finset.univ : Finset (Fin 4))
  have hcard : ∀ i : Fin 2, ∀ e ∈ H i, e.card = 3 := by
    intro i e he
    exact (Finset.mem_powersetCard.mp he).2
  have hnoF5 : ¬ WangWangYang.hasTwoColoredF5 H := by
    rintro ⟨f, _⟩
    have hle := Fintype.card_le_of_injective f f.injective
    simp at hle
  have hbound := hprop 4 2 (by norm_num) (by norm_num) H hcard hnoF5
  have hsum : (∑ i : Fin 2, (H i).card) = 8 := by
    simp [H]
  rw [hsum] at hbound
  norm_num at hbound
