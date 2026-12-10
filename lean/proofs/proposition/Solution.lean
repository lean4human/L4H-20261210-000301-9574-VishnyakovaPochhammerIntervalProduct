-- trureturing-ref: 8dcedb32514fc4d738a2543f95db90d5683326f2
import Target
import D5.S3.Zeros.PochhammerDeformation.TwoFactor

open Polynomial

private theorem imported_lOp_eq (a : ℝ) :
    VishnyakovaIntervalProduct.lOp a =
      D5.S3.Zeros.PochhammerDeformation.QuadraticInterval.lOp a := by
  rfl

private theorem imported_roots_eq (p : ℝ[X]) :
    VishnyakovaIntervalProduct.RealRootsInUnitInterval p =
      D5.S3.Zeros.PochhammerDeformation.QuadraticInterval.RealRootsInUnitInterval p := by
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro a ha f g hf hg hF hG
  have hF' : D5.S3.Zeros.PochhammerDeformation.QuadraticInterval.RealRootsInUnitInterval
      (D5.S3.Zeros.PochhammerDeformation.QuadraticInterval.lOp a f) := by
    simpa only [imported_lOp_eq, imported_roots_eq] using hF
  have hG' : D5.S3.Zeros.PochhammerDeformation.QuadraticInterval.RealRootsInUnitInterval
      (D5.S3.Zeros.PochhammerDeformation.QuadraticInterval.lOp a g) := by
    simpa only [imported_lOp_eq, imported_roots_eq] using hG
  simpa only [imported_lOp_eq, imported_roots_eq] using
    (D5.S3.Zeros.PochhammerDeformation.TwoFactor.lOp_mul_preserves_unit_interval
      a ha f g hf hg hF' hG')
