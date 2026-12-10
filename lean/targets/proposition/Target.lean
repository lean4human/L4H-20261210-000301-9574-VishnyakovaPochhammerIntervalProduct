import Mathlib

open Polynomial

/-- The sequence of descending Pochhammer polynomials. -/
noncomputable def VishnyakovaIntervalProduct.fallingSequence : Polynomial.Sequence ℝ where
  elems' := descPochhammer ℝ
  degree_eq' k := by
    rw [degree_eq_natDegree (monic_descPochhammer ℝ k).ne_zero,
      descPochhammer_natDegree]

/-- The real polynomial basis given by the descending Pochhammer polynomials. -/
noncomputable def VishnyakovaIntervalProduct.fallingBasis : Module.Basis ℕ ℝ ℝ[X] :=
  VishnyakovaIntervalProduct.fallingSequence.basis (fun k => by
    change IsUnit (descPochhammer ℝ k).leadingCoeff
    rw [(monic_descPochhammer ℝ k).leadingCoeff]
    exact isUnit_one)

/-- Vishnyakova's transform from Definition 1.4, equation (8). -/
noncomputable def VishnyakovaIntervalProduct.lOp (a : ℝ) : ℝ[X] →ₗ[ℝ] ℝ[X] :=
  VishnyakovaIntervalProduct.fallingBasis.constr ℝ
    (fun k => (ascPochhammer ℝ k).eval a • X ^ k)

/-- All complex roots are real and lie in the closed interval [-1, 0]. -/
def VishnyakovaIntervalProduct.RealRootsInUnitInterval (p : ℝ[X]) : Prop :=
  ∀ z ∈ (p.map (algebraMap ℝ ℂ)).roots,
    z.im = 0 ∧ z.re ∈ Set.Icc (-1) 0

/-- Vishnyakova, arXiv:2608.03723v1, Open Problem 1.9. -/
def wishpool_target_prop : Prop :=
  ∀ a : ℝ, 0 < a → ∀ f g : ℝ[X], f ≠ 0 → g ≠ 0 →
    VishnyakovaIntervalProduct.RealRootsInUnitInterval
      (VishnyakovaIntervalProduct.lOp a f) →
    VishnyakovaIntervalProduct.RealRootsInUnitInterval
      (VishnyakovaIntervalProduct.lOp a g) →
    VishnyakovaIntervalProduct.lOp a (f * g) ≠ 0 ∧
      VishnyakovaIntervalProduct.RealRootsInUnitInterval
        (VishnyakovaIntervalProduct.lOp a (f * g))
