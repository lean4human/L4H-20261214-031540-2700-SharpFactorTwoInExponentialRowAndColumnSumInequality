-- trureturing-ref: 3b461d0bd2ce2178c3804e4a5ae7a24deeaac162
import Target
import D5.S3.Analytic.QiGuoMatrixParameters.Result

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  constructor
  · simpa only [D5.S3.Analytic.QiGuoMatrixParameters.Result.summand, Real.rpow_zero] using
      (D5.S3.Analytic.QiGuoMatrixParameters.Result.result 0 2).mpr
        (Or.inr ⟨le_refl (0 : ℝ), le_refl (2 : ℝ)⟩)
  · intro coefficient hlarge hadmissible
    have hrange := (D5.S3.Analytic.QiGuoMatrixParameters.Result.result 0 coefficient).mp
      (by simpa only [D5.S3.Analytic.QiGuoMatrixParameters.Result.summand, Real.rpow_zero] using hadmissible)
    rcases hrange with hnonpositive | ⟨_, hupper⟩
    · have hzero : (0 : ℝ) ≤ 2 := by norm_num
      exact (not_le_of_gt hlarge) (hnonpositive.trans hzero)
    · exact (not_le_of_gt hlarge) hupper
