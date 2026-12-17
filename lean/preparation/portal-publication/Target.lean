import Mathlib

def wishpool_target_prop : Prop := (
  let ramsey : ℕ → ℕ → ℕ := fun u v =>
    sInf {m : ℕ | ∀ G : SimpleGraph (Fin m),
      (∃ S : Finset (Fin m), S.card = u ∧ SimpleGraph.IsClique G (↑S : Set (Fin m))) ∨
      (∃ T : Finset (Fin m), T.card = v ∧ SimpleGraph.IsClique (Gᶜ) (↑T : Set (Fin m)))}
  Filter.Tendsto
    (fun k : ℕ => (ramsey 3 k : ℝ) * Real.log (k : ℝ) / (k : ℝ) ^ 2)
    Filter.atTop (nhds (1 / 4 : ℝ))
)
