import ConjectureD.Analytic.Spatial.SpatialPointFourierLaplaceBasic

/-! The ordinary point Fourier–Laplace transform. -/

noncomputable section
namespace ConjectureD.Analytic.SpatialPoint
open Set MeasureTheory PoincareFourier

/-- **CAS computation axiom.** This is only the scalar Fourier transform of
the literal point kernel at one complex parameter, in its convergence region.
Both ordinary integrability premises are proved separately below.

Source: `cas/SpatialPointFourierLaplace/ScalarFormula.wl`, with complete
Wolfram 15.0 results in the adjacent `ScalarFormula.json`. The script directly
evaluates the centered Fourier and cone Laplace integrals for positive and
zero frequency, checks the coefficient using Gamma duplication, and checks
the geometric normalization, translation phase and frequency reflection.
The latter checks are algebraic; the whole scalar identity is retained here
as a disclosed computational assumption. No orbit sum, continuation, or
positivity assertion is assumed.
-/
axiom pointKernel_fourierLaplace_cas (s : ℂ) (hs : 1 < s.re)
    (y : ℝ) (hy : 0 < y) (w : UpperHalfPlane) (J : ℝ)
    (hF : Integrable (fun x : ℝ =>
      Complex.exp (-2 * (Real.pi : ℂ) * Complex.I * (J : ℂ) * (x : ℂ)) *
        pointKernel s (rowPoint y hy x) w))
    (hE : IntegrableOn (pointFourierLaplaceDensity s (y + w.im) J) (Ioi |J|)) :
    (∫ x : ℝ,
      Complex.exp (-2 * (Real.pi : ℂ) * Complex.I * (J : ℂ) * (x : ℂ)) *
        pointKernel s (rowPoint y hy x) w) =
      spatialLaplaceConstantComplex s * ((y * w.im : ℝ) : ℂ) ^ s *
        Complex.exp (-2 * (Real.pi : ℂ) * Complex.I * (J : ℂ) * (w.re : ℂ)) *
        ∫ E : ℝ in Ioi |J|, pointFourierLaplaceDensity s (y + w.im) J E

/-- The scalar CAS identity with all ordinary convergence premises discharged
by Lean, for any real Fourier frequency. -/
theorem pointKernel_real_fourier_eq_laplace (s : ℂ) (hs : 1 < s.re)
    (y : ℝ) (hy : 0 < y) (w : UpperHalfPlane) (J : ℝ) :
    (∫ x : ℝ,
      Complex.exp (-2 * (Real.pi : ℂ) * Complex.I * (J : ℂ) * (x : ℂ)) *
        pointKernel s (rowPoint y hy x) w) =
      spatialLaplaceConstantComplex s * ((y * w.im : ℝ) : ℂ) ^ s *
        Complex.exp (-2 * (Real.pi : ℂ) * Complex.I * (J : ℂ) * (w.re : ℂ)) *
        ∫ E : ℝ in Ioi |J|, pointFourierLaplaceDensity s (y + w.im) J E :=
  pointKernel_fourierLaplace_cas s hs y hy w J
    (integrable_pointKernel_fourier s hs y hy w J)
    (integrableOn_pointFourierLaplaceDensity hs (add_pos hy w.im_pos) J)

/-- Integer Fourier projection in the convention used by the actual
horizontal periodization theorem. -/
theorem pointKernel_fourier_eq_laplace (s : ℂ) (hs : 1 < s.re)
    (y : ℝ) (hy : 0 < y) (w : UpperHalfPlane) (J : ℤ) :
    (∫ x : ℝ, cuspFourierMode (-J) x * pointKernel s (rowPoint y hy x) w) =
      spatialLaplaceConstantComplex s * ((y * w.im : ℝ) : ℂ) ^ s *
        cuspFourierMode (-J) w.re *
        ∫ E : ℝ in Ioi |(J : ℝ)|, pointFourierLaplaceDensity s (y + w.im) J E := by
  have hphase (x : ℝ) : cuspFourierMode (-J) x =
      Complex.exp (-2 * (Real.pi : ℂ) * Complex.I * ((J : ℝ) : ℂ) * (x : ℂ)) := by
    unfold cuspFourierMode
    congr 1
    push_cast
    ring
  simp_rw [hphase]
  exact pointKernel_real_fourier_eq_laplace s hs y hy w J

/-- The normally convergent translation sum has the same-parameter ordinary
cone Laplace coefficient, with its exact scalar normalization. -/
theorem pointHorizontalKernel_periodization_eq_laplace (s : ℂ) (hs : 1 < s.re)
    (y : ℝ) (hy : 0 < y) (w : UpperHalfPlane) (J : ℤ) :
    (∫ x : ℝ in 0..1, cuspFourierMode (-J) x *
      ∑' n : ℤ, pointKernel s (rowPoint y hy (x + n)) w) =
      spatialLaplaceConstantComplex s * ((y * w.im : ℝ) : ℂ) ^ s *
        cuspFourierMode (-J) w.re *
        ∫ E : ℝ in Ioi |(J : ℝ)|, pointFourierLaplaceDensity s (y + w.im) J E := by
  rw [pointHorizontalKernel_periodization_fourier_integral s hs y hy w J]
  exact pointKernel_fourier_eq_laplace s hs y hy w J

end ConjectureD.Analytic.SpatialPoint
