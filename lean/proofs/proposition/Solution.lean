-- trureturing-ref: b92dd17960b17e45b80ccb88fecbd1a9dcdd73ca
import Target
import D5.S3.Topology.StoneCech.DeletedSquareChromatic

open D5.S3.Topology.StoneCech.DeletedSquareChromatic

theorem wishpool_solution : wishpool_target_prop := by
  let X := DeletedSquare (Ultrafilter ℕ)
  refine ⟨X, inferInstance, ?_⟩
  change BoundedCliqueProperty X ∧ ¬ FiniteOpenChromaticProperty X
  exact result.2
