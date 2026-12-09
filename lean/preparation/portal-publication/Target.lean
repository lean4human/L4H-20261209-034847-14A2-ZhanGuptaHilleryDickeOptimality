import Mathlib.Analysis.Complex.Order
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

open Matrix

open scoped ComplexOrder

/-- A word labels a tensor product of the two eigenvectors of the firing unitary. -/
abbrev DetectorWord (n : ℕ) := Fin n → Bool

/-- Each outcome names one sensor. Effects act on the full tensor space. -/
structure DetectorPOVM (n : ℕ) where
  effect : Fin n → Matrix (DetectorWord n) (DetectorWord n) ℂ
  positive : ∀ i, (effect i).PosSemidef
  complete : ∑ i, effect i = 1

def detectorWeight {n : ℕ} (x : DetectorWord n) : ℕ :=
  (Finset.univ.filter (fun i => x i = true)).card

def detectorR {n : ℕ} (i j : Fin n) (k : ℕ) : ℕ :=
  (Finset.univ.filter (fun x : DetectorWord n => detectorWeight x = k ∧ x i = x j)).card

def detectorL {n : ℕ} (i j : Fin n) (k : ℕ) : ℕ :=
  (Finset.univ.filter (fun x : DetectorWord n => detectorWeight x = k ∧ x i ≠ x j)).card

noncomputable def detectorLayerOverlap {n : ℕ} (θ : ℝ) (i j : Fin n) (k : ℕ) : ℝ :=
  ((detectorR i j k : ℝ) + Real.cos (2 * θ) * detectorL i j k) /
    ((detectorR i j k : ℝ) + detectorL i j k)

/-- Theorem 2's threshold, in radians. -/
noncomputable def detectorThreshold (n : ℕ) : ℝ :=
  let q := (n + 1) / 2
  Real.arccos (-(((q : ℝ) - 1) / q)) / 2

/-- Applying the same qubit unitary at sensor i in its eigenbasis. -/
noncomputable def detectorFire {n : ℕ} (θ : ℝ) (i : Fin n) (ψ : DetectorWord n → ℂ) :
    DetectorWord n → ℂ :=
  fun x => Complex.exp ((if x i then 1 else -1) * (θ : ℂ) * Complex.I) * ψ x

noncomputable def detectorSuccess {n : ℕ} (θ : ℝ) (ψ : DetectorWord n → ℂ) (M : DetectorPOVM n) : ℝ :=
  (1 / (n : ℝ)) * ∑ i, (star (detectorFire θ i ψ) ⬝ᵥ (M.effect i *ᵥ detectorFire θ i ψ)).re

/-- The minimum error in Section 2, expressed using optimal success. -/
noncomputable def detectorMinimumError {n : ℕ} (θ : ℝ) (ψ : DetectorWord n → ℂ) : ℝ :=
  1 - ⨆ M : DetectorPOVM n, detectorSuccess θ ψ M

def detectorDickeSquares {n : ℕ} (l : ℕ) (φ : DetectorWord n → ℂ) : Prop :=
  ∀ x, Complex.normSq (φ x) =
    if detectorWeight x = l then 1 / (n.choose l : ℝ) else 0

/-- Zhan, Gupta and Hillery, arXiv:2306.17401v6, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (hn : 3 ≤ n) (θ : ℝ),
    ((0 < θ ∧ θ ≤ detectorThreshold n) ∨
      (Real.pi - detectorThreshold n ≤ θ ∧ θ < Real.pi)) →
    ∀ l : ℕ, l ≤ n →
      IsMinOn (detectorLayerOverlap (n := n) θ ⟨0, by omega⟩ ⟨1, by omega⟩) (Set.Iic n) l →
      ∀ φ : DetectorWord n → ℂ, detectorDickeSquares l φ →
        ∀ ψ : DetectorWord n → ℂ, (∑ x, Complex.normSq (ψ x)) = 1 →
          detectorMinimumError θ φ ≤ detectorMinimumError θ ψ
