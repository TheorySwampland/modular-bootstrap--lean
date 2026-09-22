import ConjectureD.Analytic.CuspCoordinateDeriv

noncomputable section
namespace Scratch
open Set Filter ConjectureD.Analytic
open scoped Topology ContDiff

theorem cuspLift_contDiff_of_tsupport {f : ℝ → ℂ}
    (hf : ContDiff ℝ ∞ f) (hs : tsupport (cuspLift f) ⊆ Ioi (1 : ℝ)) :
    ContDiff ℝ ∞ (cuspLift f) := by
  apply contDiff_iff_contDiffAt.mpr
  intro y
  by_cases hy : 0 < y
  · exact (Real.contDiffAt_sqrt (ne_of_gt hy)).smul
      (hf.contDiffAt.comp y (Real.contDiffAt_log.mpr (ne_of_gt hy)))
  · have hys : y ∉ tsupport (cuspLift f) := by
      intro h
      have hy1 : (1 : ℝ) < y := hs h
      exact hy (lt_trans (by norm_num : (0 : ℝ) < 1) hy1)
    apply (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq
    exact notMem_tsupport_iff_eventuallyEq.mp hys

end Scratch
