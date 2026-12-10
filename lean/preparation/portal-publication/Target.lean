import Mathlib.Combinatorics.SimpleGraph.Diam
import Mathlib.Combinatorics.SimpleGraph.Finite

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    (G.Connected ∧
      ∀ d : ℕ, 1 ≤ d →
        let powerAdj : V → V → Prop := fun u v => u ≠ v ∧ G.dist u v ≤ d
        let maximalIndependent : Finset V → Prop := fun I =>
          (∀ u ∈ I, ∀ v ∈ I, u ≠ v → ¬ powerAdj u v) ∧
          (∀ v ∉ I, ∃ u ∈ I, powerAdj v u)
        ∀ I J : Finset V, maximalIndependent I → maximalIndependent J → I.card = J.card) →
    G.diam ≤ 3
