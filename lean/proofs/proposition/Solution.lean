-- trureturing-ref: 2669ea7fe350f815b9d84bfff3eb4e33f3a22f6a
import Target
import D5.S3.Combinatorics.EdgeLabeling.DDMOGWeightedThreeSites.Scaled

/-- Reuse the frozen trureturing theorem for arXiv:2611.10196v1, Question 1.11. -/
theorem wishpool_solution : wishpool_target_prop :=
  D5.S3.Combinatorics.EdgeLabeling.DDMOGWeightedThreeSites.Scaled.scaled_site_counts
