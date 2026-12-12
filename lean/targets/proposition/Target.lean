import Mathlib

open Matrix MeasureTheory TopologicalSpace
open scoped BigOperators Matrix.Norms.Elementwise

private theorem cHaarUnitaryCompactSpace {n : Type*} [Fintype n] [DecidableEq n] :
    CompactSpace (Matrix.unitaryGroup n ℂ) := by
  apply isCompact_iff_compactSpace.mp
  apply Metric.isCompact_of_isClosed_isBounded
  · exact isClosed_unitary (R := Matrix n n ℂ)
  · apply (Metric.isBounded_closedBall (x := (0 : Matrix n n ℂ)) (r := 1)).subset
    intro U hU
    simp only [Metric.mem_closedBall, dist_zero_right]
    rw [Matrix.norm_le_iff (by norm_num : (0 : ℝ) ≤ 1)]
    exact entry_norm_bound_of_unitary hU

def wishpool_target_prop : Prop :=
  ∀ (d t k e e' : ℕ), 0 < d → 0 < t → 0 < k →
    ∀ (he : 0 < e) (he' : 0 < e'), e ≤ e' →
      let momentOp (n : ℕ) (hn : 0 < n) :
          Matrix ((Fin t → Fin d) × (Fin t → Fin d))
            ((Fin t → Fin d) × (Fin t → Fin d)) ℂ :=
        letI : CompactSpace (Matrix.unitaryGroup (Fin d × Fin n) ℂ) :=
          cHaarUnitaryCompactSpace
        letI : MeasurableSpace (Matrix.unitaryGroup (Fin d × Fin n) ℂ) := borel _
        letI : BorelSpace (Matrix.unitaryGroup (Fin d × Fin n) ℂ) := ⟨rfl⟩
        fun r c => ∫ U : Matrix.unitaryGroup (Fin d × Fin n) ℂ,
          (∏ s : Fin t, ∑ a : Fin n,
            U.val (r.1 s, a) (c.1 s, ⟨0, hn⟩) *
              star (U.val (r.2 s, a) (c.2 s, ⟨0, hn⟩)))
            ∂(Measure.haarMeasure ⊤)
      let hsNormSq
          (M : Matrix ((Fin t → Fin d) × (Fin t → Fin d))
            ((Fin t → Fin d) × (Fin t → Fin d)) ℂ) : ℝ :=
        ∑ r, ∑ c, Complex.normSq (M r c)
      hsNormSq ((momentOp e' he') ^ k) ≤ hsNormSq ((momentOp e he) ^ k)
