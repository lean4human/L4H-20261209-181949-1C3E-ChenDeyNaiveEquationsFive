-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Matrix.ChenDeyNaiveEquationsFive

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, ChenDeyNaiveFive.SatisfiesNaive,
    ChenDeyNaiveFive.ColumnNaive, ChenDeyNaiveFive.RowNaive,
    ChenDeyNaiveFive.IsOrthostochastic, D5.S3.Quantum.Matrix.ChenDeyNaiveEquationsFive.claim,
    D5.S3.Quantum.Matrix.ChenDeyNaiveEquationsFive.SatisfiesNaive, D5.S3.Quantum.Matrix.ChenDeyNaiveEquationsFive.ColumnNaive,
    D5.S3.Quantum.Matrix.ChenDeyNaiveEquationsFive.RowNaive, D5.S3.Quantum.Matrix.ChenDeyNaiveEquationsFive.IsOrthostochastic,
    RHLinalg.normSqMatrix, Real.norm_eq_abs, sq_abs] using
    D5.S3.Quantum.Matrix.ChenDeyNaiveEquationsFive.result
