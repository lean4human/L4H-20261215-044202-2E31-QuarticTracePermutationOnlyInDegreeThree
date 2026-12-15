-- trureturing-ref: e6b7d56fa9559f9bb69902f93f2128ae2324009c
import Target
import D5.S3.Arith.FiniteFields.QuarticTraceDegreeThree

theorem wishpool_solution : wishpool_target_prop := by
  intro K _ _ e he hcard
  change Function.Bijective (D5.S3.Arith.FiniteFields.QuarticTraceDegreeThree.displayedPolynomial K e).eval ↔ e = 3
  exact D5.S3.Arith.FiniteFields.QuarticTraceDegreeThree.displayed_bijective_iff he hcard
