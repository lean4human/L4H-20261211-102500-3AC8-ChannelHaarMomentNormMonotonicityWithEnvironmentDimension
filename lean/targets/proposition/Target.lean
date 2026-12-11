import Mathlib

open MeasureTheory TopologicalSpace
open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ (d t k e e' : ℕ), 0 < d → 0 < t → 0 < k →
    ∀ (he : 0 < e) (he' : 0 < e'), e ≤ e' →
      let momentOp (n : ℕ) (hn : 0 < n) :
          Matrix ((Fin t → Fin d) × (Fin t → Fin d))
            ((Fin t → Fin d) × (Fin t → Fin d)) ℂ :=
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
