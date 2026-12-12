-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.MeshPattern.GaoDistributions

open D5.S3.Combinatorics.MeshPattern.SeparableHistogram

theorem wishpool_solution : wishpool_target_prop := by
  let H := signedHistogram GaoConcreteMarkingStates.system
  refine ⟨H, ?_, ?_⟩
  · intro n sign z
    change signedHistogram GaoConcreteMarkingStates.system n sign z =
      GaoSeparableMesh.signedStep H n sign z
    rw [signedHistogram.eq_def] <;> rfl
  · intro p _ n k
    change GaoConcreteMarkingStates.gaoCoefficient p.2 n k = literalCoefficient p.2 n k
    exact GaoConcreteMarkingStates.gaoCoefficient_eq_literal p.2 n k
