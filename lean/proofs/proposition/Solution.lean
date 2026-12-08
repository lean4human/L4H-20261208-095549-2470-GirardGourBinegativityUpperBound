-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Quantum.Entanglement.TwoQubitBinegativityUpperBoundRefutation

open D5.S3.Quantum.Entanglement.TwoQubitBinegativityUpperBoundRefutation
  (result concurrence)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro htarget
  apply result
  intro ρ hρ ν hν
  exact htarget ρ hρ ν (concurrence ρ) rfl rfl (by positivity)
