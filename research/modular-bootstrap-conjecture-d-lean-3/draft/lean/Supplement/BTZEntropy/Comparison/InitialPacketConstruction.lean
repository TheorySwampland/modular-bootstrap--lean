import BTZEntropy.Comparison.InitialPacketSubexponential
import BTZEntropy.Construction.FixedBandInitialMass

/-!
# The actual fixed-band initial packet

The indices below are the literal unit-node occurrences of the actual initial
cells, including repeated nodes. Their count is bounded using the proved
reference-density mass estimate, then the complete descendant estimate is
applied. No additional mass bound or node-selection hypothesis is assumed.
Existence of the actual fixed-band cells is a separate construction theorem.
-/

noncomputable section

open Real
open ConjectureD.Analytic ConjectureD.Construction
open scoped BigOperators

namespace BTZEntropy.Comparison

/-- All descendants of the actual unit-node occurrences chosen by the finite
initial cells. Repeated nodes remain separate, so multiplicities are retained. -/
def initialCellSmoothCount {S : Finset ℤ} {b U : ℝ} {k : ℕ} {q : ℤ → ℝ → ℝ}
    (φ : SmoothKernel)
    (cells : ∀ J : S, InitialReferenceCell J (max b |(J : ℝ)|) U k (q J))
    (E : ℝ) : ℝ :=
  initialPacketSmoothCount φ
    (fun v : (Σ J : S, Fin (cells J).count) => (cells v.1).node v.2)
    (fun _ => 1) E

/-- Every actual fixed-band initial packet and all its descendants have a
uniform root-exponential bound. All constants depend only on the fixed row
window, endpoint, kernel and energy-ratio upper bound; they do not depend on
the marker position, moment degree or selected node locations. -/
theorem initialCellSmoothCount_le_sqrt
    {S : Finset ℤ} {a b δ U c x X R H : ℝ} {k : ℕ} {ha : 2 ≤ a} {hb : 1 ≤ b}
    (φ : SmoothKernel)
    (cells : ∀ J : S, InitialReferenceCell J (max b |(J : ℝ)|) U k
      (fixedCutoffReferenceDensity a b δ ha hb J))
    (hδ : 0 ≤ δ) (hδb : δ ≤ b)
    (Q : ℝ) (hQ : 1 ≤ Q) (hba : b ≤ a) (hQU : U = Q * b)
    (hc : 1 ≤ c) (hac : a ≤ c) (hx : x ≤ X) (hR0 : 0 ≤ R) (hH : 0 ≤ H)
    (hR : ∀ u, φ u ≠ 0 → u ≤ R) (hφ : ∀ u, φ u ≤ H) :
    initialCellSmoothCount φ cells (x * c) ≤
      ((S.card : ℝ) * fixedCutoffReferenceCompactMassCoefficient (Q + 1)) * H *
        exp ((18 + fixedCutoffReferenceCompactMassExponent 2 * sqrt U +
          X + R + 1 / 12 + 4) * sqrt c) := by
  have hC := (fixedCutoffReferenceCompactMassCoefficient_pos (Q + 1) (by linarith)).le
  have hD : 0 ≤ fixedCutoffReferenceCompactMassExponent 2 * sqrt U :=
    mul_nonneg (fixedCutoffReferenceCompactMassExponent_pos 2).le (sqrt_nonneg U)
  have he : ∀ v : (Σ J : S, Fin (cells J).count), 0 ≤ (cells v.1).node v.2 := by
    intro v
    exact (abs_nonneg (v.1 : ℝ)).trans
      ((le_max_right _ _).trans ((cells v.1).node_mem v.2).1)
  have hmass : (∑ _ : (Σ J : S, Fin (cells J).count), (1 : ℝ)) ≤
      (S.card : ℝ) * fixedCutoffReferenceCompactMassCoefficient (Q + 1) * (1 + c) ^ 9 *
        exp ((fixedCutoffReferenceCompactMassExponent 2 * sqrt U) * sqrt c) := by
    have hm := Construction.fixedBand_sum_initial_count_le_sqrtCharge cells hδ hδb
      Q hQ hba hQU
    calc
      _ = ∑ J : S, ((cells J).count : ℝ) := by simp
      _ ≤ (S.card : ℝ) * fixedCutoffReferenceCompactMassCoefficient (Q + 1) * (1 + a) ^ 9 *
          exp ((fixedCutoffReferenceCompactMassExponent 2 * sqrt U) * sqrt a) := hm
      _ ≤ _ := by gcongr
  simpa only [initialCellSmoothCount, Nat.cast_one, Nat.cast_ofNat, show (2 : ℝ) * 9 = 18 by norm_num]
    using initialPacketSmoothCount_le_sqrt_of_mass φ
      (fun v : (Σ J : S, Fin (cells J).count) => (cells v.1).node v.2) (fun _ => 1)
      (A := (S.card : ℝ) * fixedCutoffReferenceCompactMassCoefficient (Q + 1))
      (D := fixedCutoffReferenceCompactMassExponent 2 * sqrt U)
      9 hc hx hR0 hH (mul_nonneg (Nat.cast_nonneg S.card) hC) hR hφ he (by simpa using hmass)

end BTZEntropy.Comparison
