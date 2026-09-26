import ConjectureD.Analytic.Cusp.MeanZero.CuspMeanZeroFormTruncation
import ConjectureD.Analytic.Modular.Geometry.ModularCoordinate
import Supplement.ConjectureD.Analytic.Modular.Geometry.ModularCoordinateWindowMeasure

noncomputable section
namespace ConjectureD.Analytic.MeanZeroCuspEuclideanWindow
open Set Filter MeasureTheory ModularGradient ModularCoordinateWindowMeasure

/-- The coordinate tail is the literal high-height indicator of the actual
coordinate representative; no extension outside the fundamental region is used. -/
theorem meanZeroCusp_coordinate_tail_ae (H : ℝ) (hH : 1 ≤ H) (u : cuspMeanZeroForm) :
    modularCoordinateEquiv.symm (meanZeroCuspTail H hH u) =ᵐ[modularCoordinateMeasure]
      {z : ℂ | H < z.im}.indicator
        (modularCoordinateEquiv.symm (meanZeroCuspEmbedding u)) := by
  change ∀ᵐ z ∂modularCoordinateMeasure,
    modularCoordinateEquiv.symm (meanZeroCuspTail H hH u) z =
      {z : ℂ | H < z.im}.indicator
        (modularCoordinateEquiv.symm (meanZeroCuspEmbedding u)) z
  rw [ae_modularCoordinate_iff]
  have ht := modularCoordinateEquiv_apply_ae
    (modularCoordinateEquiv.symm (meanZeroCuspTail H hH u))
  have hu := modularCoordinateEquiv_apply_ae
    (modularCoordinateEquiv.symm (meanZeroCuspEmbedding u))
  simp only [LinearIsometryEquiv.apply_symm_apply] at ht hu
  filter_upwards [ht, hu, meanZeroCuspTail_ae H hH u] with τ ht hu he
  rw [← ht, he]
  by_cases hh : H < τ.im
  · rw [Set.indicator_of_mem (show τ ∈ {τ : UpperHalfPlane | H < τ.im} from hh),
      Set.indicator_of_mem (show (τ : ℂ) ∈ {z : ℂ | H < z.im} from hh)]
    exact hu
  · rw [Set.indicator_of_notMem (show τ ∉ {τ : UpperHalfPlane | H < τ.im} from hh),
      Set.indicator_of_notMem (show (τ : ℂ) ∉ {z : ℂ | H < z.im} from hh)]

/-- On any measurable fundamental-domain window above H, the coordinate tail
and the full constrained value have the same ordinary-area representative. -/
theorem meanZeroCusp_coordinate_tail_window_ae (H : ℝ) (hH : 1 ≤ H)
    (u : cuspMeanZeroForm) {K : Set ℂ} (hK : MeasurableSet K)
    (hKU : K ⊆ modularInterior) (hheight : ∀ z ∈ K, H < z.im) :
    modularCoordinateEquiv.symm (meanZeroCuspTail H hH u) =ᵐ[volume.restrict K]
      modularCoordinateEquiv.symm (meanZeroCuspEmbedding u) := by
  have hae := (ae_modularCoordinate_iff_restrict _).mp
    (meanZeroCusp_coordinate_tail_ae H hH u)
  have haK := ae_restrict_of_ae_restrict_of_subset hKU hae
  filter_upwards [haK, ae_restrict_mem hK] with z hz hzK
  exact hz.trans (Set.indicator_of_mem
    (show z ∈ {z : ℂ | H < z.im} from hheight z hzK) _)

/-- The actual constrained value has finite ordinary Euclidean mass on every
fundamental-domain window between heights H and Y. -/
theorem meanZeroCusp_coordinate_window_integrable_norm_sq (H : ℝ) (hH : 1 ≤ H)
    (u : cuspMeanZeroForm) {K : Set ℂ} (hK : MeasurableSet K)
    (hKU : K ⊆ modularInterior) {Y : ℝ} (hY : 0 ≤ Y)
    (hlo : ∀ z ∈ K, H < z.im) (hhi : ∀ z ∈ K, z.im ≤ Y) :
    IntegrableOn (fun z => ‖modularCoordinateEquiv.symm (meanZeroCuspEmbedding u) z‖ ^ 2)
      K volume := by
  have hi := modularCoordinate_window_integrable_norm_sq
    (modularCoordinateEquiv.symm (meanZeroCuspTail H hH u)) hK hKU hY hhi
  apply hi.congr
  exact (meanZeroCusp_coordinate_tail_window_ae H hH u hK hKU hlo).mono
    fun z hz => congrArg (fun w : ℂ => ‖w‖ ^ 2) hz

/-- Ordinary area mass cancels precisely the hyperbolic height density.
The estimate is for the genuine completed constrained form vector on one
fundamental-domain window, using its actual closed-gradient energy. -/
theorem meanZeroCusp_coordinate_window_integral_norm_sq_le (H : ℝ) (hH : 1 ≤ H)
    (u : cuspMeanZeroForm) {K : Set ℂ} (hK : MeasurableSet K)
    (hKU : K ⊆ modularInterior) {Y : ℝ} (hY : 0 ≤ Y)
    (hlo : ∀ z ∈ K, H < z.im) (hhi : ∀ z ∈ K, z.im ≤ Y) :
    (∫ z in K, ‖modularCoordinateEquiv.symm (meanZeroCuspEmbedding u) z‖ ^ 2) ≤
      (Y ^ 2 / H ^ 2) * ‖formGradient (u : FormDomain)‖ ^ 2 := by
  have heq := meanZeroCusp_coordinate_tail_window_ae H hH u hK hKU hlo
  calc
    (∫ z in K, ‖modularCoordinateEquiv.symm (meanZeroCuspEmbedding u) z‖ ^ 2) =
        ∫ z in K, ‖modularCoordinateEquiv.symm (meanZeroCuspTail H hH u) z‖ ^ 2 :=
      integral_congr_ae (heq.symm.mono fun z hz => congrArg (fun w : ℂ => ‖w‖ ^ 2) hz)
    _ ≤ Y ^ 2 * (∫ z, ‖modularCoordinateEquiv.symm (meanZeroCuspTail H hH u) z‖ ^ 2
          ∂modularCoordinateMeasure) :=
      modularCoordinate_window_integral_norm_sq_le _ hK hKU hY hhi
    _ = Y ^ 2 * ‖meanZeroCuspTail H hH u‖ ^ 2 := by
      rw [← cuspMean_l2_norm_sq, LinearIsometryEquiv.norm_map]
    _ ≤ Y ^ 2 * ((1 / H ^ 2) * ‖formGradient (u : FormDomain)‖ ^ 2) :=
      mul_le_mul_of_nonneg_left (meanZeroCuspTail_energy_bound H hH u) (sq_nonneg Y)
    _ = (Y ^ 2 / H ^ 2) * ‖formGradient (u : FormDomain)‖ ^ 2 := by ring

/-- A literal fundamental-domain band, with no representative asserted outside it. -/
def fundamentalHeightBand (H c : ℝ) : Set ℂ :=
  {z | z ∈ modularInterior ∧ H < z.im ∧ z.im ≤ H + c}

theorem fundamentalHeightBand_measurableSet (H c : ℝ) :
    MeasurableSet (fundamentalHeightBand H c) :=
  measurableSet_modularInterior.inter
    ((measurableSet_lt measurable_const Complex.measurable_im).inter
      (measurableSet_le Complex.measurable_im measurable_const))

/-- Above height one the fundamental-domain band is literally the width-one
vertical strip, with lower height open and upper height closed. -/
theorem fundamentalHeightBand_eq_strip (H : ℝ) (hH : 1 ≤ H) (c : ℝ) :
    fundamentalHeightBand H c =
      {z : ℂ | |z.re| < (1 / 2 : ℝ) ∧ H < z.im ∧ z.im ≤ H + c} := by
  ext z
  constructor
  · rintro ⟨⟨τ, hτ, rfl⟩, hlo, hhi⟩
    exact ⟨hτ.2, hlo, hhi⟩
  · rintro ⟨hx, hlo, hhi⟩
    have hy : 0 < z.im := by linarith
    refine ⟨⟨⟨z, hy⟩, ?_, rfl⟩, hlo, hhi⟩
    change 1 < Complex.normSq z ∧ |z.re| < (1 / 2 : ℝ)
    refine ⟨?_, hx⟩
    rw [Complex.normSq_apply]
    nlinarith [sq_nonneg z.re]

/-- On the actual height-H, width-c band, ordinary Euclidean mass is bounded
by (H+c)²/H² times the actual constrained energy; integrability is explicit. -/
theorem meanZeroCusp_fundamentalHeightBand_mass (H : ℝ) (hH : 1 ≤ H)
    (c : ℝ) (hc : 0 ≤ c) (u : cuspMeanZeroForm) :
    IntegrableOn (fun z => ‖modularCoordinateEquiv.symm (meanZeroCuspEmbedding u) z‖ ^ 2)
      (fundamentalHeightBand H c) volume ∧
    (∫ z in fundamentalHeightBand H c,
      ‖modularCoordinateEquiv.symm (meanZeroCuspEmbedding u) z‖ ^ 2) ≤
      ((H + c) ^ 2 / H ^ 2) * ‖formGradient (u : FormDomain)‖ ^ 2 := by
  have hY : 0 ≤ H + c := by linarith
  have hKU : fundamentalHeightBand H c ⊆ modularInterior := fun _ hz => hz.1
  have hlo : ∀ z ∈ fundamentalHeightBand H c, H < z.im := fun _ hz => hz.2.1
  have hhi : ∀ z ∈ fundamentalHeightBand H c, z.im ≤ H + c := fun _ hz => hz.2.2
  exact ⟨meanZeroCusp_coordinate_window_integrable_norm_sq H hH u
      (fundamentalHeightBand_measurableSet H c) hKU hY hlo hhi,
    meanZeroCusp_coordinate_window_integral_norm_sq_le H hH u
      (fundamentalHeightBand_measurableSet H c) hKU hY hlo hhi⟩

end ConjectureD.Analytic.MeanZeroCuspEuclideanWindow
