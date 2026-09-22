import ConjectureD.Contract
import Mathlib.Topology.Algebra.Order.Field

/-!
# Public statement of the two gap families

The charge sequence and quantifiers are those of Theorem 2.2 at upstream
commit `c4e141e2159d44db5008f6993bbd9e0cd71212c9`. These definitions are the
target, not an assertion that the construction has already been completed.
The separate vacuum term and the full character expansion are inherited
unchanged from `Contract`.
-/

noncomputable section

namespace ConjectureD

/-- The paper's exact shift, for every natural index (positive indices are used). -/
def gapFamilyShift (K : ℕ) : ℝ := 100 * (K : ℝ) / 31

/-- Equal left and right central charge; the total central charge is twice this. -/
def gapFamilyCharge (K : ℕ) : ℝ := 12 * gapFamilyShift K + 1

/-- The shifted first energy, as opposed to cylinder energy. -/
def firstShiftedEnergy (c : ℝ) (s : Spectrum) : ℝ := firstDimension s - shift c

/-- An attained gap whose first level contains exactly one scalar occurrence.
Multiplicity is the same natural multiplicity used in the character expansion. -/
structure HasUnitScalarGap (s : Spectrum) (d : ℝ) : Prop where
  hasGap : HasGap s d
  scalar_mem : (d / 2, d / 2) ∈ s.support
  multiplicity_one : s.multiplicity (d / 2, d / 2) = 1
  eq_scalar : ∀ p ∈ s.support, dimension p = d → p = (d / 2, d / 2)

/-- The actual spectrum at one prescribed shifted gap. -/
def RealizesGap (K : ℕ) (g : ℝ) (s : Spectrum) : Prop :=
  PureAdmissible (gapFamilyCharge K) s ∧
    HasUnitScalarGap s (gapFamilyShift K + g)

/-- Part (i), with every sufficiently large integer index and every real ratio
in one fixed positive interval. The family is total only to state its limit;
no admissibility is imposed on the irrelevant finite prefix below `K₀`. -/
def ProportionalGapFamilyExists : Prop :=
  ∃ κ₀ : ℝ, 0 < κ₀ ∧ ∀ κ : ℝ, 0 < κ → κ < κ₀ →
    ∃ K₀ : ℕ, 1 ≤ K₀ ∧ ∃ family : ℕ → Spectrum,
      (∀ K, K₀ ≤ K → RealizesGap K (κ * gapFamilyShift K) (family K)) ∧
      Filter.Tendsto (fun K => firstDimension (family K) / gapFamilyCharge K)
        Filter.atTop (nhds ((1 + κ) / 12)) ∧ 1 / 12 < (1 + κ) / 12

/-- Part (ii), including the scalar threshold primary at `δ = 0`. -/
def FixedGapFamilyExists : Prop :=
  ∀ δ : ℝ, 0 ≤ δ → ∃ K₀ : ℕ, 1 ≤ K₀ ∧ ∃ family : ℕ → Spectrum,
    (∀ K, K₀ ≤ K → RealizesGap K δ (family K)) ∧
    Filter.Tendsto (fun K => firstShiftedEnergy (gapFamilyCharge K) (family K))
      Filter.atTop (nhds δ) ∧
    Filter.Tendsto
      (fun K => firstShiftedEnergy (gapFamilyCharge K) (family K) / gapFamilyShift K)
      Filter.atTop (nhds 0)

@[simp] theorem shift_gapFamilyCharge (K : ℕ) :
    shift (gapFamilyCharge K) = gapFamilyShift K := by
  unfold shift gapFamilyCharge
  ring

theorem gapFamilyShift_pos {K : ℕ} (hK : 1 ≤ K) : 0 < gapFamilyShift K := by
  unfold gapFamilyShift
  positivity

theorem gapFamilyCharge_gt_one {K : ℕ} (hK : 1 ≤ K) : 1 < gapFamilyCharge K := by
  have := gapFamilyShift_pos hK
  unfold gapFamilyCharge
  linarith

theorem RealizesGap.firstDimension_eq {K : ℕ} {g : ℝ} {s : Spectrum}
    (h : RealizesGap K g s) : firstDimension s = gapFamilyShift K + g :=
  h.2.hasGap.firstDimension_eq

theorem RealizesGap.firstShiftedEnergy_eq {K : ℕ} {g : ℝ} {s : Spectrum}
    (h : RealizesGap K g s) : firstShiftedEnergy (gapFamilyCharge K) s = g := by
  simp [firstShiftedEnergy, h.firstDimension_eq]

end ConjectureD
