import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Data.Set.Card
import Mathlib.Topology.Constructions

/-- Each closed orthogonality has its own finite bound on all clique sizes. -/
def FeldmanWilceQ2.BoundedCliqueProperty (X : Type) [TopologicalSpace X] : Prop :=
  ∀ G : SimpleGraph X, IsClosed {p : X × X | G.Adj p.1 p.2} →
    ∃ N : ℕ, ∀ S : Set X, G.IsClique S → S.Finite ∧ S.ncard ≤ N

/-- Each closed orthogonality admits a finite cover by open independent sets. -/
def FeldmanWilceQ2.FiniteOpenChromaticProperty (X : Type) [TopologicalSpace X] : Prop :=
  ∀ G : SimpleGraph X, IsClosed {p : X × X | G.Adj p.1 p.2} →
    ∃ m : ℕ, ∃ U : Fin m → Set X, (∀ i, IsOpen (U i)) ∧
      (∀ x, ∃ i, x ∈ U i) ∧
      ∀ i x, x ∈ U i → ∀ y, y ∈ U i → ¬ G.Adj x y

/-- Feldman–Wilce Question 2, the strictness of finite open chromatic number
implying bounded cliques. -/
def wishpool_target_prop : Prop :=
  ∃ (X : Type) (t : TopologicalSpace X),
    @FeldmanWilceQ2.BoundedCliqueProperty X t ∧
      ¬ @FeldmanWilceQ2.FiniteOpenChromaticProperty X t
