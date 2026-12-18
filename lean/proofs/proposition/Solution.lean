-- trureturing-ref: f756fd7a6fd9869b09ad875b9114a42b6a8d663d
import Target
import D5.S3.Combinatorics.Hypergraphs.WangWangYangF5Refutation

open D5.S3.Combinatorics.Hypergraphs.ZhangThresholdIndependenceRefutation (KHypergraph)
open D5.S3.Combinatorics.Hypergraphs.WangWangYangF5Refutation (fixedSupportMaximum unusedEdges)
open scoped BigOperators

private def starEdges : Finset (Finset (Fin 5)) :=
  {{0, 1, 2}, {0, 1, 3}, {0, 1, 4}, {0, 2, 3}, {0, 2, 4}, {0, 3, 4}}

private def star : KHypergraph 3 (Fin 5) where
  edges := starEdges
  uniform := by decide

private theorem starHasNoCopy (f : Fin 5 ↪ Fin 5)
    (ha : ({0, 1, 2} : Finset (Fin 5)).map f ∈ starEdges)
    (hb : ({0, 1, 3} : Finset (Fin 5)).map f ∈ starEdges)
    (hc : ({2, 3, 4} : Finset (Fin 5)).map f ∈ starEdges) : False := by
  have center : ∀ e ∈ starEdges, (0 : Fin 5) ∈ e := by decide
  obtain ⟨a, hma, hfa⟩ := Finset.mem_map.mp (center _ ha)
  obtain ⟨b, hmb, hfb⟩ := Finset.mem_map.mp (center _ hb)
  obtain ⟨c, hmc, hfc⟩ := Finset.mem_map.mp (center _ hc)
  have hab : a = b := f.injective (hfa.trans hfb.symm)
  have hac : a = c := f.injective (hfa.trans hfc.symm)
  subst b
  subst c
  have emptyIntersection : ∀ x : Fin 5,
      x ∈ ({0, 1, 2} : Finset (Fin 5)) →
      x ∈ ({0, 1, 3} : Finset (Fin 5)) →
      x ∈ ({2, 3, 4} : Finset (Fin 5)) → False := by decide
  exact emptyIntersection a hma hmb hmc

private theorem starUnused : unusedEdges star = starEdges := by
  classical
  unfold unusedEdges
  apply Finset.filter_eq_self.mpr
  intro e _
  rintro ⟨f, hCopy, _⟩
  have imageEdges :
      ({0, 1, 2} : Finset (Fin 5)).map f ∈ starEdges ∧
      ({0, 1, 3} : Finset (Fin 5)).map f ∈ starEdges ∧
      ({2, 3, 4} : Finset (Fin 5)).map f ∈ starEdges := hCopy
  exact starHasNoCopy f imageEdges.1 imageEdges.2.1 imageEdges.2.2

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro claim
  unfold wishpool_target_prop at claim
  obtain ⟨H, _, hFree, hTotal⟩ := (fixedSupportMaximum star).1
  have hBound := claim 5 2 (by decide) (by decide) (fun i => (H i).edges)
    (fun i => (H i).uniform) hFree
  change (∑ i, (H i).edges.card) ≤ 10 at hBound
  rw [hTotal, starUnused] at hBound
  exact (by decide : ¬ (star.edges.card + starEdges.card ≤ 10)) hBound
