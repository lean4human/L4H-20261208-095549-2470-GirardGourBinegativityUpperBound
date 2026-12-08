import Mathlib.Analysis.Matrix.HermitianFunctionalCalculus
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.PosPart.Basic

open Matrix
open scoped ComplexOrder MatrixOrder

abbrev BinegativityUpperBound.TwoQubitMatrix := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ

open BinegativityUpperBound

/-- Partial transpose on the second qubit, in the computational basis. -/
def BinegativityUpperBound.partialTranspose (ρ : TwoQubitMatrix) : TwoQubitMatrix :=
  fun (i, j) (k, l) => ρ (i, l) (k, j)

def BinegativityUpperBound.IsDensity (ρ : TwoQubitMatrix) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

noncomputable def BinegativityUpperBound.negativity (ρ : TwoQubitMatrix) : ℝ :=
  2 * ((partialTranspose ρ)⁻).trace.re

noncomputable def BinegativityUpperBound.binegativity (ρ : TwoQubitMatrix) : ℝ :=
  ((partialTranspose ρ)⁻).trace.re +
    2 * ((partialTranspose ((partialTranspose ρ)⁻))⁻).trace.re

noncomputable def BinegativityUpperBound.pureConcurrence (ψ : Fin 2 × Fin 2 → ℂ) : ℝ :=
  2 * ‖ψ (0, 0) * ψ (1, 1) - ψ (0, 1) * ψ (1, 0)‖

/-- The convex roof over finite pure-state ensembles. Unit vectors and trace one
make the total weight one. -/
noncomputable def BinegativityUpperBound.concurrence (ρ : TwoQubitMatrix) : ℝ :=
  sInf {s | ∃ (k : ℕ) (p : Fin k → ℝ) (ψ : Fin k → Fin 2 × Fin 2 → ℂ),
    (∀ i, 0 ≤ p i) ∧ (∀ i, ∑ x, ‖ψ i x‖ ^ 2 = 1) ∧
      ρ = ∑ i, (p i : ℂ) • vecMulVec (ψ i) (star (ψ i)) ∧
      s = ∑ i, p i * pureConcurrence (ψ i)}

/-- The upper inequality of Girard and Gour's Eq. (9), wherever its quotient is defined. -/
def wishpool_target_prop : Prop :=
  ∀ ρ : TwoQubitMatrix, IsDensity ρ → ∀ ν c : ℝ,
    negativity ρ = ν → concurrence ρ = c → 0 < c ^ 2 + ν ^ 2 →
    binegativity ρ ≤ ν / 2 * (c + ν) ^ 2 / (c ^ 2 + ν ^ 2)
