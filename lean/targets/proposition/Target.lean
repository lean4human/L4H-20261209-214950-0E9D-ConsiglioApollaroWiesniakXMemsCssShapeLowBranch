import Mathlib

open Matrix
open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

/-- A one-qubit density matrix, represented in the C-star matrix order. -/
def xmemsLocalDensity :=
  {rho : CStarMatrix (Fin 2) (Fin 2) ℂ // 0 ≤ rho ∧ Matrix.trace rho = 1}

/-- Finite convex mixtures of products of one-qubit density matrices. -/
def xmemsFullySeparable {n : ℕ} (ρ : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ) : Prop :=
  ∃ (k : ℕ) (p : Fin k → ℝ) (σ : Fin k → Fin n → xmemsLocalDensity),
    (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
      ∀ x y, ρ x y = ∑ j, (p j : ℂ) * ∏ v, (σ j v).val (x v) (y v)

/-- Equation (A1) on the low branch of (A2), with the first qubit most significant. -/
noncomputable def xmemsLow (n : ℕ) (γ : ℂ) : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
  fun x y => if x = y then
    if x = (fun _ => 1) ∨ (∃ k : Fin n, k.val = 0 ∧ x k = 0) then
      1 / ((2 : ℂ) ^ (n - 1) + 1) else 0
    else if x = (fun _ => 0) ∧ y = (fun _ => 1) then γ
    else if x = (fun _ => 1) ∧ y = (fun _ => 0) then star γ else 0

/-- The proposed form of the closest separable state in equation (A11). -/
noncomputable def xmemsCssShape (n : ℕ) (a b : ℝ) (d : ℂ) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
  fun x y => if x = y then
    if x = (fun _ => 0) ∨ x = (fun _ => 1) then (a / 2 : ℝ)
    else if ∃ k : Fin n, k.val = 0 ∧ x k = 0 then
      (b / ((2 : ℝ) ^ (n - 1) - 1) : ℝ)
    else ((1 - a - b) / ((2 : ℝ) ^ (n - 1) - 1) : ℝ)
    else if x = (fun _ => 0) ∧ y = (fun _ => 1) then d
    else if x = (fun _ => 1) ∧ y = (fun _ => 0) then star d else 0

/-- The parameters in (A11) satisfy the source's density-matrix restrictions. -/
def xmemsIsCssShape {n : ℕ} (σ : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ) : Prop :=
  ∃ (a b : ℝ) (d : ℂ), 0 ≤ a ∧ a ≤ 1 ∧ 0 ≤ b ∧ b ≤ 1 ∧
    a + b ≤ 1 ∧ ‖d‖ ≤ a / 2 ∧ σ = xmemsCssShape n a b d

/-- Squared Hilbert–Schmidt distance, as in equation (1) for density matrices. -/
noncomputable def xmemsHsSq {n : ℕ} (ρ σ : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ) : ℝ :=
  (Matrix.trace ((ρ - σ)ᴴ * (ρ - σ))).re

/-- Every low-branch X-MEMS admits a closest fully separable state of form (A11). -/
def wishpool_target_prop : Prop := ∀ n : ℕ, 2 ≤ n → ∀ γ : ℂ,
  ‖γ‖ ≤ 1 / ((2 : ℝ) ^ (n - 1) + 1) →
  ∃ σ, xmemsFullySeparable σ ∧ xmemsIsCssShape σ ∧
    ∀ τ, xmemsFullySeparable τ → xmemsHsSq (xmemsLow n γ) σ ≤ xmemsHsSq (xmemsLow n γ) τ
