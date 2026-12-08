-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Quantum.Subentropy.Subadditivity

open scoped ComplexOrder MatrixOrder

theorem wishpool_solution : wishpool_target_prop := by
  intro A B _ _ _ _ ρ hPositive hTrace
  let state : D5.S3.Quantum.Foundation.FiniteStateChannel.DensityState (A × B) :=
    ⟨CStarMatrix.ofMatrix ρ, map_nonneg CStarMatrix.ofMatrixStarAlgEquiv hPositive.nonneg,
      hTrace⟩
  exact D5.S3.Quantum.Subentropy.Subadditivity.subentropy_subadditive state
