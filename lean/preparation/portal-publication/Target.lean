import Mathlib

open Matrix
open scoped MatrixOrder ComplexOrder Kronecker

abbrev GirardGourTwoQubitMatrix := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ

def girardGourPartialTransposeB (σ : GirardGourTwoQubitMatrix) :
    GirardGourTwoQubitMatrix :=
  fun (i, j) (k, l) => σ (i, l) (k, j)

/-- Equation (1) of Girard–Gour, with negative parts taken as positive matrices. -/
noncomputable def girardGourBinegativity (σ : GirardGourTwoQubitMatrix) : ℝ :=
  ((girardGourPartialTransposeB σ)⁻).trace.re +
    2 * ((girardGourPartialTransposeB ((girardGourPartialTransposeB σ)⁻))⁻).trace.re

/-- A complete Alice-to-Bob instrument followed by Bob's conditional channel.
Summing all outcomes gives a deterministic channel on two qubits. -/
def girardGourIsOneWayLOCC
    (E : GirardGourTwoQubitMatrix → GirardGourTwoQubitMatrix) : Prop :=
  ∃ (n : ℕ) (m : Fin n → ℕ)
    (A : Fin n → Matrix (Fin 2) (Fin 2) ℂ)
    (B : (i : Fin n) → Fin (m i) → Matrix (Fin 2) (Fin 2) ℂ),
    (∑ i, (A i)ᴴ * A i) = 1 ∧
    (∀ i, (∑ j, (B i j)ᴴ * B i j) = 1) ∧
    ∀ σ, E σ = ∑ i, ∑ j, (A i ⊗ₖ B i j) * σ * (A i ⊗ₖ B i j)ᴴ

/-- The finite one-way restriction of the page 1 deterministic LOCC conjecture. -/
def wishpool_target_prop : Prop :=
  ∀ σ : GirardGourTwoQubitMatrix, (σ.PosSemidef ∧ σ.trace = 1) →
    ∀ E, girardGourIsOneWayLOCC E →
      girardGourBinegativity (E σ) ≤ girardGourBinegativity σ
