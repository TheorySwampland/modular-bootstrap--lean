# Verification declaration view

Generated from the cleanly rebuilt Lean environment. The complete JSON export also includes generated declaration and dependency records.

**Construction status: incomplete.** The implemented theorem types below expose their hypotheses. No closed construction endpoint is silently inferred from a conditional theorem.

Each custom semantic definition is printed with its actual value; standard concepts resolve in the pinned dependencies. All explicit, implicit, instance and universe parameters are retained in the exported complete types. This compact view uses ordinary application notation; [the JSON export](declaration.json) also prints every implicit application argument and proof term explicitly.

## ConjectureD.shift

[definition declaration](../../ConjectureD/Contract.lean#L22)

```lean
ℝ → ℝ
```

Definition:

```lean
fun (c : ℝ) => HDiv.hDiv.{0, 0, 0} (HSub.hSub.{0, 0, 0} c 1) 12
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.dimension

[definition declaration](../../ConjectureD/Contract.lean#L25)

```lean
Prod.{0, 0} ℝ ℝ → ℝ
```

Definition:

```lean
fun (p : Prod.{0, 0} ℝ ℝ) => HAdd.hAdd.{0, 0, 0} p.1 p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.spin

[definition declaration](../../ConjectureD/Contract.lean#L28)

```lean
Prod.{0, 0} ℝ ℝ → ℝ
```

Definition:

```lean
fun (p : Prod.{0, 0} ℝ ℝ) => HSub.hSub.{0, 0, 0} p.1 p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.energy

[definition declaration](../../ConjectureD/Contract.lean#L31)

```lean
ℝ → Prod.{0, 0} ℝ ℝ → ℝ
```

Definition:

```lean
fun (c : ℝ) (p : Prod.{0, 0} ℝ ℝ) =>
  HSub.hSub.{0, 0, 0} (ConjectureD.dimension p) (ConjectureD.shift c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Spectrum

[inductive declaration](../../ConjectureD/Contract.lean#L34)

```lean
Type
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Spectrum.mk

[constructor declaration](../../ConjectureD/Contract.lean#L35)

```lean
Set.{0} (Prod.{0, 0} ℝ ℝ) → (Prod.{0, 0} ℝ ℝ → ℕ) → ConjectureD.Spectrum
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.qPower

[definition declaration](../../ConjectureD/Contract.lean#L39)

```lean
ℝ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (r : ℝ) (τ : UpperHalfPlane) =>
  Complex.exp
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I) ↑r) ↑τ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.primaryCharacter

[definition declaration](../../ConjectureD/Contract.lean#L43)

```lean
ℝ → ℝ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (c h : ℝ) (τ : UpperHalfPlane) =>
  HDiv.hDiv.{0, 0, 0}
    (ConjectureD.qPower (HSub.hSub.{0, 0, 0} h (HDiv.hDiv.{0, 0, 0} (ConjectureD.shift c) 2)) τ)
    (ModularForm.eta ↑τ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.vacuumCharacter

[definition declaration](../../ConjectureD/Contract.lean#L47)

```lean
ℝ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (c : ℝ) (τ : UpperHalfPlane) =>
  HDiv.hDiv.{0, 0, 0}
    (HMul.hMul.{0, 0, 0}
      (ConjectureD.qPower (HDiv.hDiv.{0, 0, 0} (Neg.neg.{0} (ConjectureD.shift c)) 2) τ)
      (HSub.hSub.{0, 0, 0} 1 (ConjectureD.qPower 1 τ)))
    (ModularForm.eta ↑τ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.partitionFunction

[definition declaration](../../ConjectureD/Contract.lean#L51)

```lean
ℝ → ConjectureD.Spectrum → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (c : ℝ) (s : ConjectureD.Spectrum) (τ : UpperHalfPlane) =>
  HAdd.hAdd.{0, 0, 0}
    (HMul.hMul.{0, 0, 0} (ConjectureD.vacuumCharacter c τ)
      (Star.star.{0} (ConjectureD.vacuumCharacter c τ)))
    (∑' (p : ↑s.support),
      HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (↑(s.multiplicity ↑p)) (ConjectureD.primaryCharacter c (↑p).1 τ))
        (Star.star.{0} (ConjectureD.primaryCharacter c (↑p).2 τ)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible

[inductive declaration](../../ConjectureD/Contract.lean#L57)

```lean
ℝ → ConjectureD.Spectrum → Prop
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.mk

[constructor declaration](../../ConjectureD/Contract.lean#L58)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  LT.lt.{0} 1 c →
    (∀ (p : Prod.{0, 0} ℝ ℝ),
        Membership.mem.{0, 0} s.support p → LT.lt.{0} 0 p.1 ∧ LT.lt.{0} 0 p.2) →
      (∀ (p : Prod.{0, 0} ℝ ℝ),
          Membership.mem.{0, 0} s.support p → LT.lt.{0} 0 (s.multiplicity p)) →
        (∀ (p : Prod.{0, 0} ℝ ℝ),
            Membership.mem.{0, 0} s.support p → ∃ (j : ℤ), Eq.{1} (ConjectureD.spin p) ↑j) →
          (∀ (D : ℝ),
              Set.Finite.{0}
                (Set.ofPred.{0} fun (p : Prod.{0, 0} ℝ ℝ) =>
                  Membership.mem.{0, 0} s.support p ∧ LE.le.{0} (ConjectureD.dimension p) D)) →
            (∀ (y : ℝ),
                LT.lt.{0} 0 y →
                  Summable.{0, 0} fun (p : ↑s.support) =>
                    HMul.hMul.{0, 0, 0} (↑(s.multiplicity ↑p))
                      (Real.exp
                        (HMul.hMul.{0, 0, 0}
                          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
                          (ConjectureD.dimension ↑p)))) →
              (∀ (τ : UpperHalfPlane),
                  Eq.{1}
                    (ConjectureD.partitionFunction c s (HSMul.hSMul.{0, 0, 0} ModularGroup.S τ))
                    (ConjectureD.partitionFunction c s τ)) →
                (∀ (τ : UpperHalfPlane),
                    Eq.{1}
                      (ConjectureD.partitionFunction c s (HSMul.hSMul.{0, 0, 0} ModularGroup.T τ))
                      (ConjectureD.partitionFunction c s τ)) →
                  ConjectureD.TorusAdmissible c s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.PureAdmissible

[definition declaration](../../ConjectureD/Contract.lean#L72)

```lean
ℝ → ConjectureD.Spectrum → Prop
```

Definition:

```lean
fun (c : ℝ) (s : ConjectureD.Spectrum) =>
  ConjectureD.TorusAdmissible c s ∧
    ∀ (p : Prod.{0, 0} ℝ ℝ),
      Membership.mem.{0, 0} s.support p →
        LE.le.{0} (HDiv.hDiv.{0, 0, 0} (ConjectureD.shift c) 2) p.1 ∧
          LE.le.{0} (HDiv.hDiv.{0, 0, 0} (ConjectureD.shift c) 2) p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.HasGap

[definition declaration](../../ConjectureD/Contract.lean#L77)

```lean
ConjectureD.Spectrum → ℝ → Prop
```

Definition:

```lean
fun (s : ConjectureD.Spectrum) (g : ℝ) =>
  (∀ (p : Prod.{0, 0} ℝ ℝ),
      Membership.mem.{0, 0} s.support p → LE.le.{0} g (ConjectureD.dimension p)) ∧
    ∃ (p : Prod.{0, 0} ℝ ℝ), Membership.mem.{0, 0} s.support p ∧ Eq.{1} (ConjectureD.dimension p) g
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.firstDimension

[definition declaration](../../ConjectureD/Contract.lean#L82)

```lean
ConjectureD.Spectrum → ℝ
```

Definition:

```lean
fun (s : ConjectureD.Spectrum) => InfSet.sInf.{0} (Set.image.{0, 0} ConjectureD.dimension s.support)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.UniformConjectureD

[definition declaration](../../ConjectureD/Contract.lean#L85)

```lean
Prop
```

Definition:

```lean
∀ (ε : ℝ),
  LT.lt.{0} 0 ε →
    ∃ (C : ℝ),
      LT.lt.{0} 1 C ∧
        ∀ (c : ℝ),
          LE.le.{0} C c →
            ∀ (s : ConjectureD.Spectrum),
              ConjectureD.PureAdmissible c s →
                LE.le.{0} (ConjectureD.firstDimension s)
                  (HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (1 / 12) ε) c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.MarkerFamilyExists

[definition declaration](../../ConjectureD/Reduction.lean#L14)

```lean
Prop
```

Definition:

```lean
∃ (M : ℕ),
  LT.lt.{0} 100 M ∧
    ∃ (n₀ : ℕ),
      ∀ (n : ℕ),
        LE.le.{0} n₀ n →
          ∃ (s : ConjectureD.Spectrum),
            ConjectureD.PureAdmissible (ConjectureD.familyCharge M n) s ∧
              ConjectureD.HasGap s (ConjectureD.familyGap M n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.markerFamily_refutes_uniform

[theorem declaration](../../ConjectureD/Reduction.lean#L19)

```lean
ConjectureD.MarkerFamilyExists → ¬ConjectureD.UniformConjectureD
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.pure_bound_iff_energy_ge_abs_spin

[theorem declaration](../../ConjectureD/Contract.lean#L94)

```lean
∀ (c : ℝ) (p : Prod.{0, 0} ℝ ℝ),
  LE.le.{0} (HDiv.hDiv.{0, 0, 0} (ConjectureD.shift c) 2) p.1 ∧
      LE.le.{0} (HDiv.hDiv.{0, 0, 0} (ConjectureD.shift c) 2) p.2 ↔
    LE.le.{0} (abs.{0} (ConjectureD.spin p)) (ConjectureD.energy c p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.HasGap.firstDimension_eq

[theorem declaration](../../ConjectureD/Contract.lean#L119)

```lean
∀ {s : ConjectureD.Spectrum} {g : ℝ},
  ConjectureD.HasGap s g → Eq.{1} (ConjectureD.firstDimension s) g
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.familyCharge

[definition declaration](../../ConjectureD/Arithmetic.lean#L18)

```lean
ℕ → ℕ → ℝ
```

Definition:

```lean
fun (M n : ℕ) => HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 12 ↑M) ↑n) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.familyGap

[definition declaration](../../ConjectureD/Arithmetic.lean#L21)

```lean
ℕ → ℕ → ℝ
```

Definition:

```lean
fun (M n : ℕ) => HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑M) 1) ↑n
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.familyMargin

[definition declaration](../../ConjectureD/Arithmetic.lean#L24)

```lean
ℕ → ℝ
```

Definition:

```lean
fun (M : ℕ) => HDiv.hDiv.{0, 0, 0} 1 (HMul.hMul.{0, 0, 0} 24 ↑M)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.family_gap_violation

[theorem declaration](../../ConjectureD/Arithmetic.lean#L48)

```lean
∀ {M n : ℕ},
  LE.le.{0} 1 M →
    LE.le.{0} 1 n →
      LT.lt.{0}
        (HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (1 / 12) (ConjectureD.familyMargin M))
          (ConjectureD.familyCharge M n))
        (ConjectureD.familyGap M n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.exists_family_index

[theorem declaration](../../ConjectureD/Arithmetic.lean#L56)

```lean
∀ (M n₀ : ℕ),
  LE.le.{0} 1 M →
    ∀ (C : ℝ),
      ∃ (n : ℕ), LE.le.{0} n₀ n ∧ LE.le.{0} 1 n ∧ LE.le.{0} C (ConjectureD.familyCharge M n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## brouwer_fixed_point

[theorem declaration](../../vendor/fixed-point/FixedPointTheorems/brouwer.lean#L17)

```lean
∀ {V : Type u_1} [inst : NormedAddCommGroup.{u_1} V] [inst_1 : NormedSpace.{0, u_1} ℝ V]
  [FiniteDimensional.{0, u_1} ℝ V] (s : Set.{u_1} V),
  Convex.{0, u_1} ℝ s →
    IsCompact.{u_1} s →
      Set.Nonempty.{u_1} s →
        ∀ (f : ContinuousMap.{u_1, u_1} ↑s ↑s), ∃ (x : ↑s), Eq.{u_1 + 1} (f x) x
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.coordinateSpectrum

[definition declaration](../../ConjectureD/NodeSpectrum.lean#L21)

```lean
{ι : Type u_1} → (ι → Prod.{0, 0} ℝ ℝ) → ConjectureD.Spectrum
```

Universe parameters: `u_1`.

Definition:

```lean
fun {ι : Type u_1} (coordinate : ι → Prod.{0, 0} ℝ ℝ) =>
  { support := Set.range.{0, u_1 + 1} coordinate,
    multiplicity := fun (p : Prod.{0, 0} ℝ ℝ) =>
      if hp : Membership.mem.{0, 0} (Set.range.{0, u_1 + 1} coordinate) p then
        ConjectureD.Regrouping.multiplicity.{u_1, 0} coordinate (Subtype.mk.{1} p hp)
      else 0 }
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.coordinateSpectrum_locally_finite

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L47)

```lean
∀ {ι : Type u_1} {coordinate : ι → Prod.{0, 0} ℝ ℝ},
  ConjectureD.Regrouping.LocallyFinite.{u_1, 0} coordinate ConjectureD.dimension →
    ∀ (D : ℝ),
      Set.Finite.{0}
        (Set.ofPred.{0} fun (p : Prod.{0, 0} ℝ ℝ) =>
          Membership.mem.{0, 0} (ConjectureD.coordinateSpectrum.{u_1} coordinate).support p ∧
            LE.le.{0} (ConjectureD.dimension p) D)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.coordinateSpectrum_multiplicity

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L33)

```lean
∀ {ι : Type u_1} (coordinate : ι → Prod.{0, 0} ℝ ℝ) (p : ↑(Set.range.{0, u_1 + 1} coordinate)),
  Eq.{1} ((ConjectureD.coordinateSpectrum.{u_1} coordinate).multiplicity ↑p)
    (ConjectureD.Regrouping.multiplicity.{u_1, 0} coordinate p)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.coordinateSpectrum_multiplicity_pos

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L40)

```lean
∀ {ι : Type u_1} {coordinate : ι → Prod.{0, 0} ℝ ℝ},
  ConjectureD.Regrouping.LocallyFinite.{u_1, 0} coordinate ConjectureD.dimension →
    ∀ (p : Prod.{0, 0} ℝ ℝ),
      Membership.mem.{0, 0} (ConjectureD.coordinateSpectrum.{u_1} coordinate).support p →
        LT.lt.{0} 0 ((ConjectureD.coordinateSpectrum.{u_1} coordinate).multiplicity p)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.coordinateSpectrum_summable

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L65)

```lean
∀ {ι : Type u_1} {A : Type u_2} [inst : NormedAddCommGroup.{u_2} A] [CompleteSpace.{u_2} A]
  {coordinate : ι → Prod.{0, 0} ℝ ℝ},
  ConjectureD.Regrouping.LocallyFinite.{u_1, 0} coordinate ConjectureD.dimension →
    ∀ (term : Prod.{0, 0} ℝ ℝ → A),
      (Summable.{u_2, u_1} fun (i : ι) => term (coordinate i)) →
        Summable.{u_2, 0} fun (p : ↑(ConjectureD.coordinateSpectrum.{u_1} coordinate).support) =>
          HSMul.hSMul.{0, u_2, u_2}
            ((ConjectureD.coordinateSpectrum.{u_1} coordinate).multiplicity ↑p) (term ↑p)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.coordinateSpectrum_support

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L29)

```lean
∀ {ι : Type u_1} (coordinate : ι → Prod.{0, 0} ℝ ℝ),
  Eq.{1} (ConjectureD.coordinateSpectrum.{u_1} coordinate).support
    (Set.range.{0, u_1 + 1} coordinate)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.coordinateSpectrum_tsum

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L74)

```lean
∀ {ι : Type u_1} {A : Type u_2} [inst : NormedAddCommGroup.{u_2} A] [CompleteSpace.{u_2} A]
  {coordinate : ι → Prod.{0, 0} ℝ ℝ},
  ConjectureD.Regrouping.LocallyFinite.{u_1, 0} coordinate ConjectureD.dimension →
    ∀ (term : Prod.{0, 0} ℝ ℝ → A),
      (Summable.{u_2, u_1} fun (i : ι) => term (coordinate i)) →
        Eq.{u_2 + 1}
          (∑' (p : ↑(ConjectureD.coordinateSpectrum.{u_1} coordinate).support),
            HSMul.hSMul.{0, u_2, u_2}
              ((ConjectureD.coordinateSpectrum.{u_1} coordinate).multiplicity ↑p) (term ↑p))
          (∑' (i : ι), term (coordinate i))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.dimension_nodeCoordinate

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L93)

```lean
∀ {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ) (i : ι),
  Eq.{1} (ConjectureD.dimension (ConjectureD.nodeCoordinate.{u_1} c E J i))
    (HAdd.hAdd.{0, 0, 0} (ConjectureD.shift c) (E i))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.energy_nodeCoordinate

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L99)

```lean
∀ {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ) (i : ι),
  Eq.{1} (ConjectureD.energy c (ConjectureD.nodeCoordinate.{u_1} c E J i)) (E i)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.eta_ne_zero

[theorem declaration](../../ConjectureD/Contract.lean#L91)

```lean
∀ (τ : UpperHalfPlane), Ne.{1} (ModularForm.eta ↑τ) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.exists_hasGap_of_locally_finite

[theorem declaration](../../ConjectureD/Contract.lean#L126)

```lean
∀ {s : ConjectureD.Spectrum},
  (∀ (D : ℝ),
      Set.Finite.{0}
        (Set.ofPred.{0} fun (p : Prod.{0, 0} ℝ ℝ) =>
          Membership.mem.{0, 0} s.support p ∧ LE.le.{0} (ConjectureD.dimension p) D)) →
    Set.Nonempty.{0} s.support → ∃ (g : ℝ), ConjectureD.HasGap s g
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.familyCharge_gt_one

[theorem declaration](../../ConjectureD/Arithmetic.lean#L32)

```lean
∀ {M n : ℕ}, LE.le.{0} 1 M → LE.le.{0} 1 n → LT.lt.{0} 1 (ConjectureD.familyCharge M n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.familyMargin_pos

[theorem declaration](../../ConjectureD/Arithmetic.lean#L27)

```lean
∀ {M : ℕ}, LE.le.{0} 1 M → LT.lt.{0} 0 (ConjectureD.familyMargin M)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.family_gap_difference

[theorem declaration](../../ConjectureD/Arithmetic.lean#L40)

```lean
∀ {M n : ℕ},
  LE.le.{0} 1 M →
    Eq.{1}
      (HSub.hSub.{0, 0, 0} (ConjectureD.familyGap M n)
        (HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (1 / 12) (ConjectureD.familyMargin M))
          (ConjectureD.familyCharge M n)))
      (HAdd.hAdd.{0, 0, 0}
        (HAdd.hAdd.{0, 0, 0} (3 / 8) (HDiv.hDiv.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑n) 1) 2))
        (HDiv.hDiv.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑M) 1) (HMul.hMul.{0, 0, 0} 24 ↑M)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.hasGap_iff_isLeast

[theorem declaration](../../ConjectureD/Contract.lean#L109)

```lean
∀ (s : ConjectureD.Spectrum) (g : ℝ),
  ConjectureD.HasGap s g ↔ IsLeast.{0} (Set.image.{0, 0} ConjectureD.dimension s.support) g
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.invariant_of_pointwise_tendsto

[theorem declaration](../../ConjectureD/Convergence.lean#L40)

```lean
∀ (transform : UpperHalfPlane → UpperHalfPlane) (F : ℕ → UpperHalfPlane → ℂ)
  (limit : UpperHalfPlane → ℂ),
  (∀ (n : ℕ) (τ : UpperHalfPlane), Eq.{1} (F n (transform τ)) (F n τ)) →
    (∀ (τ : UpperHalfPlane),
        Filter.Tendsto.{0, 0} (fun (n : ℕ) => F n τ) Filter.atTop.{0} (nhds.{0} (limit τ))) →
      ∀ (τ : UpperHalfPlane), Eq.{1} (limit (transform τ)) (limit τ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeCoordinate

[definition declaration](../../ConjectureD/NodeSpectrum.lean#L86)

```lean
{ι : Type u_1} → ℝ → (ι → ℝ) → (ι → ℤ) → ι → Prod.{0, 0} ℝ ℝ
```

Universe parameters: `u_1`.

Definition:

```lean
fun {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ) (i : ι) =>
  Prod.mk.{0, 0}
    (HDiv.hDiv.{0, 0, 0}
      (HAdd.hAdd.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (ConjectureD.shift c) (E i)) ↑(J i)) 2)
    (HDiv.hDiv.{0, 0, 0}
      (HSub.hSub.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (ConjectureD.shift c) (E i)) ↑(J i)) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeCoordinate_locallyFinite

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L110)

```lean
∀ {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ),
  (∀ (B : ℝ), Set.Finite.{u_1} (Set.ofPred.{u_1} fun (i : ι) => LE.le.{0} (E i) B)) →
    ConjectureD.Regrouping.LocallyFinite.{u_1, 0} (ConjectureD.nodeCoordinate.{u_1} c E J)
      ConjectureD.dimension
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeCoordinate_thermal_summable

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L143)

```lean
∀ {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ) (y : ℝ),
  (Summable.{0, u_1} fun (i : ι) =>
      Real.exp
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y) (E i))) →
    Summable.{0, u_1} fun (i : ι) =>
      Real.exp
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
          (ConjectureD.dimension (ConjectureD.nodeCoordinate.{u_1} c E J i)))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeSpectrum

[definition declaration](../../ConjectureD/NodeSpectrum.lean#L90)

```lean
{ι : Type u_1} → ℝ → (ι → ℝ) → (ι → ℤ) → ConjectureD.Spectrum
```

Universe parameters: `u_1`.

Definition:

```lean
fun {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ) =>
  ConjectureD.coordinateSpectrum.{u_1} (ConjectureD.nodeCoordinate.{u_1} c E J)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeSpectrum_hasGap

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L195)

```lean
∀ {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ) (b : ℝ),
  (∀ (i : ι), LE.le.{0} b (E i)) →
    (∃ (i : ι), Eq.{1} (E i) b) →
      ConjectureD.HasGap (ConjectureD.nodeSpectrum.{u_1} c E J)
        (HAdd.hAdd.{0, 0, 0} (ConjectureD.shift c) b)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeSpectrum_pureAdmissible

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L176)

```lean
∀ {ι : Type u_1} {c : ℝ},
  LT.lt.{0} 1 c →
    ∀ (E : ι → ℝ) (J : ι → ℤ),
      (∀ (i : ι), LE.le.{0} (abs.{0} ↑(J i)) (E i)) →
        (∀ (B : ℝ), Set.Finite.{u_1} (Set.ofPred.{u_1} fun (i : ι) => LE.le.{0} (E i) B)) →
          (∀ (y : ℝ),
              LT.lt.{0} 0 y →
                Summable.{0, u_1} fun (i : ι) =>
                  Real.exp
                    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
                      (E i))) →
            (∀ (τ : UpperHalfPlane),
                Eq.{1}
                  (ConjectureD.partitionFunction c (ConjectureD.nodeSpectrum.{u_1} c E J)
                    (HSMul.hSMul.{0, 0, 0} ModularGroup.S τ))
                  (ConjectureD.partitionFunction c (ConjectureD.nodeSpectrum.{u_1} c E J) τ)) →
              (∀ (τ : UpperHalfPlane),
                  Eq.{1}
                    (ConjectureD.partitionFunction c (ConjectureD.nodeSpectrum.{u_1} c E J)
                      (HSMul.hSMul.{0, 0, 0} ModularGroup.T τ))
                    (ConjectureD.partitionFunction c (ConjectureD.nodeSpectrum.{u_1} c E J) τ)) →
                ConjectureD.PureAdmissible c (ConjectureD.nodeSpectrum.{u_1} c E J)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeSpectrum_pureAdmissible_of_pointwise_limit

[theorem declaration](../../ConjectureD/Convergence.lean#L81)

```lean
∀ {ι : Type u_1} {c : ℝ},
  LT.lt.{0} 1 c →
    ∀ (E : ι → ℝ) (J : ι → ℤ),
      (∀ (i : ι), LE.le.{0} (abs.{0} ↑(J i)) (E i)) →
        (∀ (B : ℝ), Set.Finite.{u_1} (Set.ofPred.{u_1} fun (i : ι) => LE.le.{0} (E i) B)) →
          (∀ (y : ℝ),
              LT.lt.{0} 0 y →
                Summable.{0, u_1} fun (i : ι) =>
                  Real.exp
                    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
                      (E i))) →
            ∀ (F : ℕ → UpperHalfPlane → ℂ),
              (∀ (n : ℕ) (τ : UpperHalfPlane),
                  Eq.{1} (F n (HSMul.hSMul.{0, 0, 0} ModularGroup.S τ)) (F n τ)) →
                (∀ (n : ℕ) (τ : UpperHalfPlane),
                    Eq.{1} (F n (HSMul.hSMul.{0, 0, 0} ModularGroup.T τ)) (F n τ)) →
                  (∀ (τ : UpperHalfPlane),
                      Filter.Tendsto.{0, 0} (fun (n : ℕ) => F n τ) Filter.atTop.{0}
                        (nhds.{0}
                          (ConjectureD.reducedNumerator c (ConjectureD.nodeSpectrum.{u_1} c E J)
                            τ))) →
                    ConjectureD.PureAdmissible c (ConjectureD.nodeSpectrum.{u_1} c E J)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeSpectrum_pure_bound

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L122)

```lean
∀ {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ),
  (∀ (i : ι), LE.le.{0} (abs.{0} ↑(J i)) (E i)) →
    ∀ (p : Prod.{0, 0} ℝ ℝ),
      Membership.mem.{0, 0} (ConjectureD.nodeSpectrum.{u_1} c E J).support p →
        LE.le.{0} (HDiv.hDiv.{0, 0, 0} (ConjectureD.shift c) 2) p.1 ∧
          LE.le.{0} (HDiv.hDiv.{0, 0, 0} (ConjectureD.shift c) 2) p.2
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeSpectrum_spin_integral

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L138)

```lean
∀ {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ) (p : Prod.{0, 0} ℝ ℝ),
  Membership.mem.{0, 0} (ConjectureD.nodeSpectrum.{u_1} c E J).support p →
    ∃ (j : ℤ), Eq.{1} (ConjectureD.spin p) ↑j
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeSpectrum_thermal_summable

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L150)

```lean
∀ {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ),
  (∀ (B : ℝ), Set.Finite.{u_1} (Set.ofPred.{u_1} fun (i : ι) => LE.le.{0} (E i) B)) →
    ∀ (y : ℝ),
      (Summable.{0, u_1} fun (i : ι) =>
          Real.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
              (E i))) →
        Summable.{0, 0} fun (p : ↑(ConjectureD.nodeSpectrum.{u_1} c E J).support) =>
          HMul.hMul.{0, 0, 0} (↑((ConjectureD.nodeSpectrum.{u_1} c E J).multiplicity ↑p))
            (Real.exp
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
                (ConjectureD.dimension ↑p)))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeSpectrum_thermal_tsum

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L162)

```lean
∀ {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ),
  (∀ (B : ℝ), Set.Finite.{u_1} (Set.ofPred.{u_1} fun (i : ι) => LE.le.{0} (E i) B)) →
    ∀ (y : ℝ),
      (Summable.{0, u_1} fun (i : ι) =>
          Real.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
              (E i))) →
        Eq.{1}
          (∑' (p : ↑(ConjectureD.nodeSpectrum.{u_1} c E J).support),
            HMul.hMul.{0, 0, 0} (↑((ConjectureD.nodeSpectrum.{u_1} c E J).multiplicity ↑p))
              (Real.exp
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
                  (ConjectureD.dimension ↑p))))
          (∑' (i : ι),
            Real.exp
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
                (HAdd.hAdd.{0, 0, 0} (ConjectureD.shift c) (E i))))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.nodeSpectrum_weight_pos

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L130)

```lean
∀ {ι : Type u_1} {c : ℝ},
  LT.lt.{0} 1 c →
    ∀ (E : ι → ℝ) (J : ι → ℤ),
      (∀ (i : ι), LE.le.{0} (abs.{0} ↑(J i)) (E i)) →
        ∀ (p : Prod.{0, 0} ℝ ℝ),
          Membership.mem.{0, 0} (ConjectureD.nodeSpectrum.{u_1} c E J).support p →
            LT.lt.{0} 0 p.1 ∧ LT.lt.{0} 0 p.2
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.norm_primaryCharacter

[theorem declaration](../../ConjectureD/Character.lean#L25)

```lean
∀ (c h : ℝ) (τ : UpperHalfPlane),
  Eq.{1} (Norm.norm.{0} (ConjectureD.primaryCharacter c h τ))
    (HDiv.hDiv.{0, 0, 0}
      (Real.exp
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi)
            (HSub.hSub.{0, 0, 0} h (HDiv.hDiv.{0, 0, 0} (ConjectureD.shift c) 2)))
          τ.im))
      (Norm.norm.{0} (ModularForm.eta ↑τ)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.norm_primaryNumerator

[theorem declaration](../../ConjectureD/Character.lean#L124)

```lean
∀ (c : ℝ) (p : Prod.{0, 0} ℝ ℝ) (τ : UpperHalfPlane),
  Eq.{1} (Norm.norm.{0} (ConjectureD.primaryNumerator c p τ))
    (Real.exp
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) τ.im)
        (ConjectureD.energy c p)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.norm_primary_term

[theorem declaration](../../ConjectureD/Character.lean#L31)

```lean
∀ (c : ℝ) (p : Prod.{0, 0} ℝ ℝ) (d : ℕ) (τ : UpperHalfPlane),
  Eq.{1}
    (Norm.norm.{0}
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑d) (ConjectureD.primaryCharacter c p.1 τ))
        (Star.star.{0} (ConjectureD.primaryCharacter c p.2 τ))))
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} (↑d)
        (Real.exp
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) τ.im)
            (ConjectureD.dimension p))))
      (HDiv.hDiv.{0, 0, 0}
        (Real.exp
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) τ.im)
            (ConjectureD.shift c)))
        (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta ↑τ)) 2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.norm_qPower

[theorem declaration](../../ConjectureD/Character.lean#L19)

```lean
∀ (r : ℝ) (τ : UpperHalfPlane),
  Eq.{1} (Norm.norm.{0} (ConjectureD.qPower r τ))
    (Real.exp (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) r) τ.im))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.partitionFunction_eq_numerator

[theorem declaration](../../ConjectureD/Character.lean#L113)

```lean
∀ (c : ℝ) (s : ConjectureD.Spectrum) (τ : UpperHalfPlane),
  Eq.{1} (ConjectureD.partitionFunction c s τ)
    (HDiv.hDiv.{0, 0, 0}
      (HAdd.hAdd.{0, 0, 0} (ConjectureD.vacuumNumerator c τ)
        (∑' (p : ↑s.support),
          HMul.hMul.{0, 0, 0} (↑(s.multiplicity ↑p)) (ConjectureD.primaryNumerator c (↑p) τ)))
      (HPow.hPow.{0, 0, 0} (↑(Norm.norm.{0} (ModularForm.eta ↑τ))) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.partitionFunction_eq_reducedNumerator

[theorem declaration](../../ConjectureD/Convergence.lean#L29)

```lean
∀ (c : ℝ) (s : ConjectureD.Spectrum) (τ : UpperHalfPlane),
  Eq.{1} (ConjectureD.partitionFunction c s τ)
    (HDiv.hDiv.{0, 0, 0} (ConjectureD.reducedNumerator c s τ)
      ↑(ConjectureD.Analytic.etaInvariantDenominator τ))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.partitionFunction_invariant_of_reducedNumerator

[theorem declaration](../../ConjectureD/Convergence.lean#L53)

```lean
∀ (c : ℝ) (s : ConjectureD.Spectrum) (transform : UpperHalfPlane → UpperHalfPlane),
  (∀ (τ : UpperHalfPlane),
      Eq.{1} (ConjectureD.reducedNumerator c s (transform τ))
        (ConjectureD.reducedNumerator c s τ)) →
    (∀ (τ : UpperHalfPlane),
        Eq.{1} (ConjectureD.Analytic.etaInvariantDenominator (transform τ))
          (ConjectureD.Analytic.etaInvariantDenominator τ)) →
      ∀ (τ : UpperHalfPlane),
        Eq.{1} (ConjectureD.partitionFunction c s (transform τ))
          (ConjectureD.partitionFunction c s τ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.partitionFunction_modular_of_pointwise_limit

[theorem declaration](../../ConjectureD/Convergence.lean#L64)

```lean
∀ (c : ℝ) (s : ConjectureD.Spectrum) (F : ℕ → UpperHalfPlane → ℂ),
  (∀ (n : ℕ) (τ : UpperHalfPlane), Eq.{1} (F n (HSMul.hSMul.{0, 0, 0} ModularGroup.S τ)) (F n τ)) →
    (∀ (n : ℕ) (τ : UpperHalfPlane),
        Eq.{1} (F n (HSMul.hSMul.{0, 0, 0} ModularGroup.T τ)) (F n τ)) →
      (∀ (τ : UpperHalfPlane),
          Filter.Tendsto.{0, 0} (fun (n : ℕ) => F n τ) Filter.atTop.{0}
            (nhds.{0} (ConjectureD.reducedNumerator c s τ))) →
        (∀ (τ : UpperHalfPlane),
            Eq.{1} (ConjectureD.partitionFunction c s (HSMul.hSMul.{0, 0, 0} ModularGroup.S τ))
              (ConjectureD.partitionFunction c s τ)) ∧
          ∀ (τ : UpperHalfPlane),
            Eq.{1} (ConjectureD.partitionFunction c s (HSMul.hSMul.{0, 0, 0} ModularGroup.T τ))
              (ConjectureD.partitionFunction c s τ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.primaryCharacter_product

[theorem declaration](../../ConjectureD/Character.lean#L81)

```lean
∀ (c : ℝ) (p : Prod.{0, 0} ℝ ℝ) (τ : UpperHalfPlane),
  Eq.{1}
    (HMul.hMul.{0, 0, 0} (ConjectureD.primaryCharacter c p.1 τ)
      (Star.star.{0} (ConjectureD.primaryCharacter c p.2 τ)))
    (HDiv.hDiv.{0, 0, 0} (ConjectureD.primaryNumerator c p τ)
      (HPow.hPow.{0, 0, 0} (↑(Norm.norm.{0} (ModularForm.eta ↑τ))) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.primaryNumerator

[definition declaration](../../ConjectureD/Character.lean#L68)

```lean
ℝ → Prod.{0, 0} ℝ ℝ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (c : ℝ) (p : Prod.{0, 0} ℝ ℝ) (τ : UpperHalfPlane) =>
  Complex.exp
    (HAdd.hAdd.{0, 0, 0}
      (↑(HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) τ.im)
          (ConjectureD.energy c p)))
      (HMul.hMul.{0, 0, 0}
        (↑(HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (ConjectureD.spin p)) τ.re))
        Complex.I))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.qPower_mul_star

[theorem declaration](../../ConjectureD/Character.lean#L73)

```lean
∀ (r s : ℝ) (τ : UpperHalfPlane),
  Eq.{1} (HMul.hMul.{0, 0, 0} (ConjectureD.qPower r τ) (Star.star.{0} (ConjectureD.qPower s τ)))
    (Complex.exp
      (HAdd.hAdd.{0, 0, 0}
        (↑(HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) (HAdd.hAdd.{0, 0, 0} r s))
            τ.im))
        (HMul.hMul.{0, 0, 0}
          (↑(HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (HSub.hSub.{0, 0, 0} r s)) τ.re))
          Complex.I)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.reducedNumerator

[definition declaration](../../ConjectureD/Convergence.lean#L24)

```lean
ℝ → ConjectureD.Spectrum → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (c : ℝ) (s : ConjectureD.Spectrum) (τ : UpperHalfPlane) =>
  HMul.hMul.{0, 0, 0} (↑√τ.im)
    (HAdd.hAdd.{0, 0, 0} (ConjectureD.vacuumNumerator c τ)
      (∑' (p : ↑s.support),
        HMul.hMul.{0, 0, 0} (↑(s.multiplicity ↑p)) (ConjectureD.primaryNumerator c (↑p) τ)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.spin_nodeCoordinate

[theorem declaration](../../ConjectureD/NodeSpectrum.lean#L104)

```lean
∀ {ι : Type u_1} (c : ℝ) (E : ι → ℝ) (J : ι → ℤ) (i : ι),
  Eq.{1} (ConjectureD.spin (ConjectureD.nodeCoordinate.{u_1} c E J i)) ↑(J i)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.vacuumCharacter_product

[theorem declaration](../../ConjectureD/Character.lean#L98)

```lean
∀ (c : ℝ) (τ : UpperHalfPlane),
  Eq.{1}
    (HMul.hMul.{0, 0, 0} (ConjectureD.vacuumCharacter c τ)
      (Star.star.{0} (ConjectureD.vacuumCharacter c τ)))
    (HDiv.hDiv.{0, 0, 0} (ConjectureD.vacuumNumerator c τ)
      (HPow.hPow.{0, 0, 0} (↑(Norm.norm.{0} (ModularForm.eta ↑τ))) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.vacuumNumerator

[definition declaration](../../ConjectureD/Character.lean#L93)

```lean
ℝ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (c : ℝ) (τ : UpperHalfPlane) =>
  HMul.hMul.{0, 0, 0}
    (↑(Real.exp
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) τ.im)
          (ConjectureD.shift c))))
    (HPow.hPow.{0, 0, 0} (↑(Norm.norm.{0} (HSub.hSub.{0, 0, 0} 1 (ConjectureD.qPower 1 τ)))) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.CuspCoset

[definition declaration](../../ConjectureD/Analytic/Poincare.lean#L37)

```lean
Type
```

Definition:

```lean
Quotient.{1} (QuotientGroup.rightRel.{0} ConjectureD.Analytic.cuspInfinity)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.DivisorUnit

[definition declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L16)

```lean
ℕ → Type
```

Definition:

```lean
fun (c : ℕ) =>
  (d : Subtype.{1} fun (d : ℕ) => Dvd.dvd.{0} d c) × Units.{0} (ZMod (HDiv.hDiv.{0, 0, 0} c ↑d))
```

Transitive axioms: `propext`, `Quot.sound`.

## ConjectureD.Analytic.HorizontalInterval

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierAverage.lean#L21)

```lean
Set.{0} ℝ
```

Definition:

```lean
Set.Icc.{0} 0 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.LowBandHilbert

[definition declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L25)

```lean
{ι : Type u_1} → [Fintype.{u_1} ι] → (ι → ℤ) → ℝ → Type u_1
```

Universe parameters: `u_1`.

Definition:

```lean
fun {ι : Type u_1} [Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) =>
  PiLp.{u_1, 0} 2 fun (i : ι) => ConjectureD.Analytic.LowBandRow (j i) B
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.LowBandRow

[definition declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L21)

```lean
ℤ → ℝ → Type
```

Definition:

```lean
fun (j : ℤ) (B : ℝ) =>
  ↥(MeasureTheory.Lp.{0, 0} ℂ 2
      (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
        (Set.Ioo.{0} (abs.{0} ↑j) B)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.ModularHilbert

[definition declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L20)

```lean
AddSubgroup.{0} (MeasureTheory.AEEqFun.{0, 0} UpperHalfPlane ℂ ConjectureD.Analytic.modularMeasure)
```

Definition:

```lean
MeasureTheory.Lp.{0, 0} ℂ 2 ConjectureD.Analytic.modularMeasure
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.PositiveKernelHilbert

[definition declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L59)

```lean
{α : Type u_1} → (K : Matrix.{u_1, u_1, 0} α α ℂ) → Matrix.PosSemidef.{u_1, 0} K → Type u_1
```

Universe parameters: `u_1`.

Definition:

```lean
fun {α : Type u_1} (K : Matrix.{u_1, u_1, 0} α α ℂ) (hK : Matrix.PosSemidef.{u_1, 0} K) =>
  UniformSpace.Completion.{u_1} (ConjectureD.Analytic.PositiveKernelSpan.{u_1} K hK)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.PositiveKernelSpan

[definition declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L22)

```lean
{α : Type u_1} → (K : Matrix.{u_1, u_1, 0} α α ℂ) → Matrix.PosSemidef.{u_1, 0} K → Type (max u_1 0)
```

Universe parameters: `u_1`.

Definition:

```lean
fun {α : Type u_1} (K : Matrix.{u_1, u_1, 0} α α ℂ) (_hK : Matrix.PosSemidef.{u_1, 0} K) =>
  Finsupp.{u_1, 0} α ℂ
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.PrimitiveRow

[definition declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L21)

```lean
Set.{0} (Fin 2 → ℤ)
```

Definition:

```lean
EisensteinSeries.gammaSet 1 1 0
```

Transitive axioms: `propext`, `Quot.sound`.

## ConjectureD.Analytic.abs_exp_neg_sub_exp_neg_le

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L642)

```lean
∀ {x y : ℝ},
  LE.le.{0} 0 x →
    LE.le.{0} 0 y →
      LE.le.{0}
        (abs.{0} (HSub.hSub.{0, 0, 0} (Real.exp (Neg.neg.{0} x)) (Real.exp (Neg.neg.{0} y))))
        (abs.{0} (HSub.hSub.{0, 0, 0} x y))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.ae_mem_fdo

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L99)

```lean
∀ᵐ (τ : UpperHalfPlane) ∂ConjectureD.Analytic.modularMeasure,
  Membership.mem.{0, 0} ModularGroup.fdo τ
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.algebraicSesquilinearForm

[definition declaration](../../ConjectureD/Analytic/LowBandOperatorRiesz.lean#L19)

```lean
{H : Type u_1} →
  [inst : NormedAddCommGroup.{u_1} H] →
    [inst_1 : InnerProductSpace.{0, u_1} ℂ H] →
      (B : H → H → ℂ) →
        (∀ (x y z : H),
            Eq.{1} (B (HAdd.hAdd.{u_1, u_1, u_1} x y) z) (HAdd.hAdd.{0, 0, 0} (B x z) (B y z))) →
          (∀ (c : ℂ) (x y : H),
              Eq.{1} (B (HSMul.hSMul.{0, u_1, u_1} c x) y)
                (HMul.hMul.{0, 0, 0} (Star.star.{0} c) (B x y))) →
            (∀ (x y z : H),
                Eq.{1} (B x (HAdd.hAdd.{u_1, u_1, u_1} y z))
                  (HAdd.hAdd.{0, 0, 0} (B x y) (B x z))) →
              (∀ (c : ℂ) (x y : H),
                  Eq.{1} (B x (HSMul.hSMul.{0, u_1, u_1} c y)) (HMul.hMul.{0, 0, 0} c (B x y))) →
                LinearMap.{0, 0, u_1, u_1} (starRingEnd.{0} ℂ) H
                  (LinearMap.{0, 0, u_1, 0} (RingHom.id.{0} ℂ) H ℂ)
```

Universe parameters: `u_1`.

Definition:

```lean
fun {H : Type u_1} [NormedAddCommGroup.{u_1} H] [InnerProductSpace.{0, u_1} ℂ H] (B : H → H → ℂ)
    (hadd₁ :
      ∀ (x y z : H),
        Eq.{1} (B (HAdd.hAdd.{u_1, u_1, u_1} x y) z) (HAdd.hAdd.{0, 0, 0} (B x z) (B y z)))
    (hsmul₁ :
      ∀ (c : ℂ) (x y : H),
        Eq.{1} (B (HSMul.hSMul.{0, u_1, u_1} c x) y)
          (HMul.hMul.{0, 0, 0} (Star.star.{0} c) (B x y)))
    (hadd₂ :
      ∀ (x y z : H),
        Eq.{1} (B x (HAdd.hAdd.{u_1, u_1, u_1} y z)) (HAdd.hAdd.{0, 0, 0} (B x y) (B x z)))
    (hsmul₂ :
      ∀ (c : ℂ) (x y : H),
        Eq.{1} (B x (HSMul.hSMul.{0, u_1, u_1} c y)) (HMul.hMul.{0, 0, 0} c (B x y))) =>
  LinearMap.mk.{0, 0, u_1, u_1}
    (AddHom.mk.{u_1, u_1}
      (fun (x : H) =>
        LinearMap.mk.{0, 0, u_1, 0} (AddHom.mk.{u_1, 0} (B x) (hadd₂ x)) fun (c : ℂ) (y : H) =>
          hsmul₂ c x y)
      (ConjectureD.Analytic.algebraicSesquilinearForm._proof_4.{u_1} B hadd₁ hadd₂ hsmul₂))
    (ConjectureD.Analytic.algebraicSesquilinearForm._proof_7.{u_1} B hsmul₁ hadd₂ hsmul₂)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.arcsin_half

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L149)

```lean
Eq.{1} (Real.arcsin (1 / 2)) (HDiv.hDiv.{0, 0, 0} Real.pi 6)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0

[definition declaration](../../ConjectureD/Analytic/BesselBasic.lean#L20)

```lean
ℝ → ℝ
```

Definition:

```lean
fun (t : ℝ) => ∫ (v : ℝ) in Set.Ioi.{0} 1, ConjectureD.Analytic.besselK0Integrand t v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0Integrand

[definition declaration](../../ConjectureD/Analytic/BesselBasic.lean#L16)

```lean
ℝ → ℝ → ℝ
```

Definition:

```lean
fun (t v : ℝ) =>
  HDiv.hDiv.{0, 0, 0} (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} t) v))
    √(HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} v 2) 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0Integrand_add_one

[theorem declaration](../../ConjectureD/Analytic/BesselBasic.lean#L27)

```lean
∀ (t w : ℝ),
  Eq.{1} (ConjectureD.Analytic.besselK0Integrand t (HAdd.hAdd.{0, 0, 0} w 1))
    (HMul.hMul.{0, 0, 0} (Real.exp (Neg.neg.{0} t))
      (ConjectureD.Analytic.besselK0ShiftIntegrand t w))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0ShiftIntegrand

[definition declaration](../../ConjectureD/Analytic/BesselBasic.lean#L23)

```lean
ℝ → ℝ → ℝ
```

Definition:

```lean
fun (t w : ℝ) =>
  HDiv.hDiv.{0, 0, 0} (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} t) w))
    √(HMul.hMul.{0, 0, 0} w (HAdd.hAdd.{0, 0, 0} w 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0ShiftIntegrand_integrable

[theorem declaration](../../ConjectureD/Analytic/BesselUpper.lean#L61)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    MeasureTheory.IntegrableOn.{0, 0} (ConjectureD.Analytic.besselK0ShiftIntegrand t)
      (Set.Ioi.{0} 0) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0ShiftIntegrand_le_gamma

[theorem declaration](../../ConjectureD/Analytic/BesselUpper.lean#L16)

```lean
∀ (t w : ℝ),
  LT.lt.{0} 0 w →
    LE.le.{0} (ConjectureD.Analytic.besselK0ShiftIntegrand t w)
      (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 √2)
        (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} w (Neg.neg.{0} (1 / 2)))
          (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} t) w))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0ShiftIntegrand_lower

[theorem declaration](../../ConjectureD/Analytic/BesselLower.lean#L16)

```lean
∀ {t w : ℝ},
  LE.le.{0} 1 t →
    Membership.mem.{0, 0} (Set.Ioc.{0} 0 (HDiv.hDiv.{0, 0, 0} 1 t)) w →
      LE.le.{0} (HDiv.hDiv.{0, 0, 0} (Real.exp (-1)) √(HDiv.hDiv.{0, 0, 0} 3 t))
        (ConjectureD.Analytic.besselK0ShiftIntegrand t w)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0Shift_integral_ge

[theorem declaration](../../ConjectureD/Analytic/Bessel.lean#L23)

```lean
∀ {t : ℝ},
  LE.le.{0} 1 t →
    LE.le.{0} (HDiv.hDiv.{0, 0, 0} (Real.exp (-1)) (HMul.hMul.{0, 0, 0} √3 √t))
      (∫ (w : ℝ) in Set.Ioi.{0} 0, ConjectureD.Analytic.besselK0ShiftIntegrand t w)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0Shift_integral_le

[theorem declaration](../../ConjectureD/Analytic/BesselUpper.lean#L75)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    LE.le.{0} (∫ (w : ℝ) in Set.Ioi.{0} 0, ConjectureD.Analytic.besselK0ShiftIntegrand t w)
      (HDiv.hDiv.{0, 0, 0} (√Real.pi) (HMul.hMul.{0, 0, 0} √2 √t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0Shift_lower_constant_integral

[theorem declaration](../../ConjectureD/Analytic/BesselLower.lean#L38)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    Eq.{1}
      (∫ (x : ℝ) in Set.Ioc.{0} 0 (HDiv.hDiv.{0, 0, 0} 1 t),
        HDiv.hDiv.{0, 0, 0} (Real.exp (-1)) √(HDiv.hDiv.{0, 0, 0} 3 t))
      (HDiv.hDiv.{0, 0, 0} (Real.exp (-1)) (HMul.hMul.{0, 0, 0} √3 √t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0_bounds

[theorem declaration](../../ConjectureD/Analytic/Bessel.lean#L59)

```lean
∀ {t : ℝ},
  LE.le.{0} 1 t →
    LE.le.{0}
        (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (Real.exp (-1)) √3)
          (HDiv.hDiv.{0, 0, 0} (Real.exp (Neg.neg.{0} t)) √t))
        (ConjectureD.Analytic.besselK0 t) ∧
      LE.le.{0} (ConjectureD.Analytic.besselK0 t)
        (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} √Real.pi √2)
          (HDiv.hDiv.{0, 0, 0} (Real.exp (Neg.neg.{0} t)) √t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0_eq_shiftIntegral

[theorem declaration](../../ConjectureD/Analytic/BesselShift.lean#L23)

```lean
∀ (t : ℝ),
  Eq.{1} (ConjectureD.Analytic.besselK0 t)
    (HMul.hMul.{0, 0, 0} (Real.exp (Neg.neg.{0} t))
      (∫ (w : ℝ) in Set.Ioi.{0} 0, ConjectureD.Analytic.besselK0ShiftIntegrand t w))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0_ge

[theorem declaration](../../ConjectureD/Analytic/Bessel.lean#L51)

```lean
∀ {t : ℝ},
  LE.le.{0} 1 t →
    LE.le.{0}
      (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (Real.exp (-1)) √3)
        (HDiv.hDiv.{0, 0, 0} (Real.exp (Neg.neg.{0} t)) √t))
      (ConjectureD.Analytic.besselK0 t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0_integrable

[theorem declaration](../../ConjectureD/Analytic/Bessel.lean#L18)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    MeasureTheory.IntegrableOn.{0, 0} (ConjectureD.Analytic.besselK0Integrand t) (Set.Ioi.{0} 1)
      MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0_le

[theorem declaration](../../ConjectureD/Analytic/Bessel.lean#L41)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    LE.le.{0} (ConjectureD.Analytic.besselK0 t)
      (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} √Real.pi √2)
        (HDiv.hDiv.{0, 0, 0} (Real.exp (Neg.neg.{0} t)) √t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0_majorant_integrable

[theorem declaration](../../ConjectureD/Analytic/BesselUpper.lean#L36)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    MeasureTheory.IntegrableOn.{0, 0}
      (fun (w : ℝ) =>
        HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 √2)
          (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} w (Neg.neg.{0} (1 / 2)))
            (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} t) w))))
      (Set.Ioi.{0} 0) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0_majorant_integral

[theorem declaration](../../ConjectureD/Analytic/BesselUpper.lean#L47)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    Eq.{1}
      (∫ (w : ℝ) in Set.Ioi.{0} 0,
        HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 √2)
          (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} w (Neg.neg.{0} (1 / 2)))
            (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} t) w))))
      (HDiv.hDiv.{0, 0, 0} (√Real.pi) (HMul.hMul.{0, 0, 0} √2 √t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.besselK0_pos

[theorem declaration](../../ConjectureD/Analytic/Bessel.lean#L66)

```lean
∀ {t : ℝ}, LE.le.{0} 1 t → LT.lt.{0} 0 (ConjectureD.Analytic.besselK0 t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.boundedSesquilinearForm

[definition declaration](../../ConjectureD/Analytic/LowBandOperatorRiesz.lean#L37)

```lean
{H : Type u_1} →
  [inst : NormedAddCommGroup.{u_1} H] →
    [inst_1 : InnerProductSpace.{0, u_1} ℂ H] →
      (B : H → H → ℂ) →
        (∀ (x y z : H),
            Eq.{1} (B (HAdd.hAdd.{u_1, u_1, u_1} x y) z) (HAdd.hAdd.{0, 0, 0} (B x z) (B y z))) →
          (∀ (c : ℂ) (x y : H),
              Eq.{1} (B (HSMul.hSMul.{0, u_1, u_1} c x) y)
                (HMul.hMul.{0, 0, 0} (Star.star.{0} c) (B x y))) →
            (∀ (x y z : H),
                Eq.{1} (B x (HAdd.hAdd.{u_1, u_1, u_1} y z))
                  (HAdd.hAdd.{0, 0, 0} (B x y) (B x z))) →
              (∀ (c : ℂ) (x y : H),
                  Eq.{1} (B x (HSMul.hSMul.{0, u_1, u_1} c y)) (HMul.hMul.{0, 0, 0} c (B x y))) →
                (M : ℝ) →
                  (∀ (x y : H),
                      LE.le.{0} (Norm.norm.{0} (B x y))
                        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} M (Norm.norm.{u_1} x))
                          (Norm.norm.{u_1} y))) →
                    ContinuousLinearMap.{0, 0, u_1, u_1} (starRingEnd.{0} ℂ) H
                      (ContinuousLinearMap.{0, 0, u_1, 0} (RingHom.id.{0} ℂ) H ℂ)
```

Universe parameters: `u_1`.

Definition:

```lean
fun {H : Type u_1} [NormedAddCommGroup.{u_1} H] [InnerProductSpace.{0, u_1} ℂ H] (B : H → H → ℂ)
    (hadd₁ :
      ∀ (x y z : H),
        Eq.{1} (B (HAdd.hAdd.{u_1, u_1, u_1} x y) z) (HAdd.hAdd.{0, 0, 0} (B x z) (B y z)))
    (hsmul₁ :
      ∀ (c : ℂ) (x y : H),
        Eq.{1} (B (HSMul.hSMul.{0, u_1, u_1} c x) y)
          (HMul.hMul.{0, 0, 0} (Star.star.{0} c) (B x y)))
    (hadd₂ :
      ∀ (x y z : H),
        Eq.{1} (B x (HAdd.hAdd.{u_1, u_1, u_1} y z)) (HAdd.hAdd.{0, 0, 0} (B x y) (B x z)))
    (hsmul₂ :
      ∀ (c : ℂ) (x y : H),
        Eq.{1} (B x (HSMul.hSMul.{0, u_1, u_1} c y)) (HMul.hMul.{0, 0, 0} c (B x y)))
    (M : ℝ)
    (hbound :
      ∀ (x y : H),
        LE.le.{0} (Norm.norm.{0} (B x y))
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} M (Norm.norm.{u_1} x)) (Norm.norm.{u_1} y))) =>
  LinearMap.mkContinuous₂.{0, 0, 0, u_1, u_1, 0}
    (ConjectureD.Analytic.algebraicSesquilinearForm.{u_1} B hadd₁ hsmul₁ hadd₂ hsmul₂) M hbound
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.boundedSesquilinearForm_apply

[theorem declaration](../../ConjectureD/Analytic/LowBandOperatorRiesz.lean#L47)

```lean
∀ {H : Type u_1} [inst : NormedAddCommGroup.{u_1} H] [inst_1 : InnerProductSpace.{0, u_1} ℂ H]
  (B : H → H → ℂ)
  (hadd₁ :
    ∀ (x y z : H),
      Eq.{1} (B (HAdd.hAdd.{u_1, u_1, u_1} x y) z) (HAdd.hAdd.{0, 0, 0} (B x z) (B y z)))
  (hsmul₁ :
    ∀ (c : ℂ) (x y : H),
      Eq.{1} (B (HSMul.hSMul.{0, u_1, u_1} c x) y) (HMul.hMul.{0, 0, 0} (Star.star.{0} c) (B x y)))
  (hadd₂ :
    ∀ (x y z : H),
      Eq.{1} (B x (HAdd.hAdd.{u_1, u_1, u_1} y z)) (HAdd.hAdd.{0, 0, 0} (B x y) (B x z)))
  (hsmul₂ :
    ∀ (c : ℂ) (x y : H),
      Eq.{1} (B x (HSMul.hSMul.{0, u_1, u_1} c y)) (HMul.hMul.{0, 0, 0} c (B x y)))
  (M : ℝ)
  (hbound :
    ∀ (x y : H),
      LE.le.{0} (Norm.norm.{0} (B x y))
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} M (Norm.norm.{u_1} x)) (Norm.norm.{u_1} y)))
  (x y : H),
  Eq.{1}
    (((ConjectureD.Analytic.boundedSesquilinearForm.{u_1} B hadd₁ hsmul₁ hadd₂ hsmul₂ M hbound) x)
      y)
    (B x y)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.chebyshev_eval_abs_le_twenty_one_pow

[theorem declaration](../../ConjectureD/Analytic/PolynomialExtrapolation.lean#L21)

```lean
∀ (k : ℕ) (t : ℝ),
  LE.le.{0} (abs.{0} t) 10 →
    LE.le.{0} (abs.{0} (Polynomial.eval.{0} t (Polynomial.Chebyshev.T.{0} ℝ ↑k)))
      (HPow.hPow.{0, 0, 0} 21 k)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.coe_fd_sdiff_fdo_subset

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L37)

```lean
Set.image.{0, 0} UpperHalfPlane.coe (SDiff.sdiff.{0} ModularGroup.fd ModularGroup.fdo) ⊆
  Union.union.{0} (Metric.sphere.{0} 0 1)
    (Union.union.{0} (Set.ofPred.{0} fun (z : ℂ) => Eq.{1} z.re (1 / 2))
      (Set.ofPred.{0} fun (z : ℂ) => Eq.{1} z.re (Neg.neg.{0} (1 / 2))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein

[definition declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L57)

```lean
UpperHalfPlane → ℂ → ℂ
```

Definition:

```lean
fun (z : UpperHalfPlane) (s : ℂ) =>
  HDiv.hDiv.{0, 0, 0} (WeakFEPair.Λ.{0} (ConjectureD.Analytic.latticeThetaFEPair z) s) 2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein_analyticAt

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L73)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  Ne.{1} s 0 →
    Ne.{1} s 1 → AnalyticAt.{0, 0, 0} ℂ (ConjectureD.Analytic.completedLatticeEisenstein z) s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein_eq

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L65)

```lean
∀ (z : UpperHalfPlane) (s : ℂ),
  Eq.{1} (ConjectureD.Analytic.completedLatticeEisenstein z s)
    (HSub.hSub.{0, 0, 0}
      (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.completedLatticeEisenstein₀ z s)
        (HDiv.hDiv.{0, 0, 0} 1 (HMul.hMul.{0, 0, 0} 2 s)))
      (HDiv.hDiv.{0, 0, 0} 1 (HMul.hMul.{0, 0, 0} 2 (HSub.hSub.{0, 0, 0} 1 s))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein_eq_completedZeta_mul_poincare

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L155)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Eq.{1} (ConjectureD.Analytic.completedLatticeEisenstein z s)
      (HMul.hMul.{0, 0, 0} (completedRiemannZeta (HMul.hMul.{0, 0, 0} 2 s))
        (ConjectureD.Analytic.complexPoincareSeries 0 0 s z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein_eq_latticeDirichletSeries

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L147)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Eq.{1} (ConjectureD.Analytic.completedLatticeEisenstein z s)
      (HDiv.hDiv.{0, 0, 0}
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑Real.pi) (Neg.neg.{0} s)) (Complex.Gamma s))
          (ConjectureD.Analytic.latticeDirichletSeries z s))
        2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein_functional_equation

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L84)

```lean
∀ (z : UpperHalfPlane) (s : ℂ),
  Eq.{1} (ConjectureD.Analytic.completedLatticeEisenstein z (HSub.hSub.{0, 0, 0} 1 s))
    (ConjectureD.Analytic.completedLatticeEisenstein z s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein_hasMellin

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L104)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    HasMellin.{0} (fun (t : ℝ) => HSub.hSub.{0, 0, 0} (↑(ConjectureD.Analytic.latticeTheta z t)) 1)
      s (HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.completedLatticeEisenstein z s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein_residue_one

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L91)

```lean
∀ (z : UpperHalfPlane),
  Filter.Tendsto.{0, 0}
    (fun (s : ℂ) =>
      HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} s 1)
        (ConjectureD.Analytic.completedLatticeEisenstein z s))
    (nhdsWithin.{0} 1 (Compl.compl.{0} (Singleton.singleton.{0, 0} 1))) (nhds.{0} (1 / 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein_residue_zero

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L98)

```lean
∀ (z : UpperHalfPlane),
  Filter.Tendsto.{0, 0}
    (fun (s : ℂ) => HMul.hMul.{0, 0, 0} s (ConjectureD.Analytic.completedLatticeEisenstein z s))
    (nhdsWithin.{0} 0 (Compl.compl.{0} (Singleton.singleton.{0, 0} 0)))
    (nhds.{0} (Neg.neg.{0} (1 / 2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein_smul

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L183)

```lean
∀ (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (z : UpperHalfPlane) (s : ℂ),
  Eq.{1} (ConjectureD.Analytic.completedLatticeEisenstein (HSMul.hSMul.{0, 0, 0} g z) s)
    (ConjectureD.Analytic.completedLatticeEisenstein z s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedLatticeEisenstein₀

[definition declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L53)

```lean
UpperHalfPlane → ℂ → ℂ
```

Definition:

```lean
fun (z : UpperHalfPlane) (s : ℂ) =>
  HDiv.hDiv.{0, 0, 0} (WeakFEPair.Λ₀.{0} (ConjectureD.Analytic.latticeThetaFEPair z) s) 2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.completedZeta_scattering_quotient_tendsto_half

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L185)

```lean
Filter.Tendsto.{0, 0}
  (fun (s : ℂ) =>
    HDiv.hDiv.{0, 0, 0} (completedRiemannZeta (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 s) 1))
      (completedRiemannZeta (HMul.hMul.{0, 0, 0} 2 s)))
  (nhdsWithin.{0} (1 / 2) (Compl.compl.{0} (Singleton.singleton.{0, 0} (1 / 2)))) (nhds.{0} (-1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareDifferenceTerm

[definition declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L85)

```lean
ℂ → ℤ → ℂ → UpperHalfPlane → ConjectureD.Analytic.CuspCoset → ℂ
```

Definition:

```lean
fun (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset) =>
  HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.complexPoincareTerm E J s z q)
    (ConjectureD.Analytic.complexPoincareTerm 0 J s z q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareDifferenceTerm_normal_on_compact

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L428)

```lean
∀ (J : ℤ) (z : UpperHalfPlane) {K : Set.{0} (Prod.{0, 0} ℂ ℂ)},
  IsCompact.{0} K →
    K ⊆ ConjectureD.Analytic.poincareParameterDomain →
      ∃ (u : ConjectureD.Analytic.CuspCoset → ℝ),
        Summable.{0, 0} u ∧
          ∀ (q : ConjectureD.Analytic.CuspCoset) (p : Prod.{0, 0} ℂ ℂ),
            Membership.mem.{0, 0} K p →
              LE.le.{0}
                (Norm.norm.{0} (ConjectureD.Analytic.complexPoincareDifferenceTerm p.1 J p.2 z q))
                (u q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareDifferenceTerm_normal_on_compact_full

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L470)

```lean
∀ {K : Set.{0} (Prod.{0, 0} (Prod.{0, 0} ℂ ℂ) UpperHalfPlane)},
  IsCompact.{0} K →
    (∀ (p : Prod.{0, 0} (Prod.{0, 0} ℂ ℂ) UpperHalfPlane),
        Membership.mem.{0, 0} K p → LT.lt.{0} 0 p.1.2.re) →
      ∃ (u : ConjectureD.Analytic.CuspCoset → ℝ),
        Summable.{0, 0} u ∧
          ∀ (J : ℤ) (q : ConjectureD.Analytic.CuspCoset)
            (p : Prod.{0, 0} (Prod.{0, 0} ℂ ℂ) UpperHalfPlane),
            Membership.mem.{0, 0} K p →
              LE.le.{0}
                (Norm.norm.{0}
                  (ConjectureD.Analytic.complexPoincareDifferenceTerm p.1.1 J p.1.2 p.2 q))
                (u q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareDifferenceTerm_normal_on_compact_product

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L440)

```lean
∀ {K : Set.{0} (Prod.{0, 0} ℂ ℂ)},
  IsCompact.{0} K →
    K ⊆ ConjectureD.Analytic.poincareParameterDomain →
      ∀ {L : Set.{0} UpperHalfPlane},
        IsCompact.{0} L →
          ∃ (u : ConjectureD.Analytic.CuspCoset → ℝ),
            Summable.{0, 0} u ∧
              ∀ (J : ℤ) (q : ConjectureD.Analytic.CuspCoset) (p : Prod.{0, 0} ℂ ℂ)
                (z : UpperHalfPlane),
                Membership.mem.{0, 0} K p →
                  Membership.mem.{0, 0} L z →
                    LE.le.{0}
                      (Norm.norm.{0}
                        (ConjectureD.Analytic.complexPoincareDifferenceTerm p.1 J p.2 z q))
                      (u q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareDifferenceTerm_ofReal

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L108)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  Eq.{1} (ConjectureD.Analytic.complexPoincareDifferenceTerm (↑E) J (↑s) z q)
    (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.poincareTerm E J s z q)
      (ConjectureD.Analytic.poincareTerm 0 J s z q))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareDifferenceTerm_smul

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L89)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ)
  (q : ConjectureD.Analytic.CuspCoset),
  Eq.{1} (ConjectureD.Analytic.complexPoincareDifferenceTerm E J s (HSMul.hSMul.{0, 0, 0} g z) q)
    (ConjectureD.Analytic.complexPoincareDifferenceTerm E J s z
      ((ConjectureD.Analytic.cuspRightEquiv g) q))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareEnergyDifference

[definition declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L364)

```lean
ℂ → ℤ → ℂ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) =>
  ∑' (q : ConjectureD.Analytic.CuspCoset),
    ConjectureD.Analytic.complexPoincareDifferenceTerm E J s z q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareEnergyDifference_analyticAt_energy

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L558)

```lean
∀ (J : ℤ) {s : ℂ},
  LT.lt.{0} 0 s.re →
    ∀ (z : UpperHalfPlane) (E : ℂ),
      AnalyticAt.{0, 0, 0} ℂ
        (fun (E : ℂ) => ConjectureD.Analytic.complexPoincareEnergyDifference E J s z) E
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareEnergyDifference_analyticAt_exponent

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L571)

```lean
∀ (E : ℂ) (J : ℤ) (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 0 s.re →
    AnalyticAt.{0, 0, 0} ℂ
      (fun (s : ℂ) => ConjectureD.Analytic.complexPoincareEnergyDifference E J s z) s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareEnergyDifference_eq_sub

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L398)

```lean
∀ (E : ℂ) (J : ℤ) {s : ℂ},
  LT.lt.{0} 1 s.re →
    ∀ (z : UpperHalfPlane),
      Eq.{1} (ConjectureD.Analytic.complexPoincareEnergyDifference E J s z)
        (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.complexPoincareSeries E J s z)
          (ConjectureD.Analytic.complexPoincareSeries 0 J s z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareEnergyDifference_ofReal

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L407)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.complexPoincareEnergyDifference (↑E) J (↑s) z)
    (ConjectureD.Analytic.poincareEnergyDifference E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareEnergyDifference_smul

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L413)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ),
  Eq.{1} (ConjectureD.Analytic.complexPoincareEnergyDifference E J s (HSMul.hSMul.{0, 0, 0} g z))
    (ConjectureD.Analytic.complexPoincareEnergyDifference E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareEnergyDifference_tendstoLocallyUniformlyOn

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L524)

```lean
∀ (J : ℤ) (z : UpperHalfPlane),
  TendstoLocallyUniformlyOn.{0, 0, 0}
    (fun (A : Finset.{0} ConjectureD.Analytic.CuspCoset) (p : Prod.{0, 0} ℂ ℂ) =>
      ∑ q ∈ A, ConjectureD.Analytic.complexPoincareDifferenceTerm p.1 J p.2 z q)
    (fun (p : Prod.{0, 0} ℂ ℂ) => ConjectureD.Analytic.complexPoincareEnergyDifference p.1 J p.2 z)
    Filter.atTop.{0} ConjectureD.Analytic.poincareParameterDomain
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareEnergyDifference_tendstoLocallyUniformlyOn_full

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L484)

```lean
∀ (J : ℤ),
  TendstoLocallyUniformlyOn.{0, 0, 0}
    (fun (A : Finset.{0} ConjectureD.Analytic.CuspCoset)
        (p : Prod.{0, 0} (Prod.{0, 0} ℂ ℂ) UpperHalfPlane) =>
      ∑ q ∈ A, ConjectureD.Analytic.complexPoincareDifferenceTerm p.1.1 J p.1.2 p.2 q)
    (fun (p : Prod.{0, 0} (Prod.{0, 0} ℂ ℂ) UpperHalfPlane) =>
      ConjectureD.Analytic.complexPoincareEnergyDifference p.1.1 J p.1.2 p.2)
    Filter.atTop.{0}
    (Set.ofPred.{0} fun (p : Prod.{0, 0} (Prod.{0, 0} ℂ ℂ) UpperHalfPlane) => LT.lt.{0} 0 p.1.2.re)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareEnergyDifference_tendstoUniformlyOn_compact

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L513)

```lean
∀ (J : ℤ) (z : UpperHalfPlane) {K : Set.{0} (Prod.{0, 0} ℂ ℂ)},
  IsCompact.{0} K →
    K ⊆ ConjectureD.Analytic.poincareParameterDomain →
      TendstoUniformlyOn.{0, 0, 0}
        (fun (A : Finset.{0} ConjectureD.Analytic.CuspCoset) (p : Prod.{0, 0} ℂ ℂ) =>
          ∑ q ∈ A, ConjectureD.Analytic.complexPoincareDifferenceTerm p.1 J p.2 z q)
        (fun (p : Prod.{0, 0} ℂ ℂ) =>
          ConjectureD.Analytic.complexPoincareEnergyDifference p.1 J p.2 z)
        Filter.atTop.{0} K
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareSeries

[definition declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L369)

```lean
ℂ → ℤ → ℂ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) =>
  ∑' (q : ConjectureD.Analytic.CuspCoset), ConjectureD.Analytic.complexPoincareTerm E J s z q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareSeries_ofReal

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L373)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.complexPoincareSeries (↑E) J (↑s) z)
    (ConjectureD.Analytic.poincareSeries E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareSeries_smul

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L392)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ),
  Eq.{1} (ConjectureD.Analytic.complexPoincareSeries E J s (HSMul.hSMul.{0, 0, 0} g z))
    (ConjectureD.Analytic.complexPoincareSeries E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareTerm

[definition declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L57)

```lean
ℂ → ℤ → ℂ → UpperHalfPlane → ConjectureD.Analytic.CuspCoset → ℂ
```

Definition:

```lean
fun (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset) =>
  Quotient.lift.{1, 1}
    (fun (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) =>
      ConjectureD.Analytic.complexPointSeed E J s (HSMul.hSMul.{0, 0, 0} g z))
    (fun (x x_1 : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (h : HasEquiv.Equiv.{1, 0} x x_1) =>
      ConjectureD.Analytic.complexPointSeed_coset_eq E J s z h)
    q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareTerm_identity

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L67)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.complexPoincareTerm E J s z ConjectureD.Analytic.identityCuspCoset)
    (ConjectureD.Analytic.complexPointSeed E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareTerm_mk

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L62)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ),
  Eq.{1} (ConjectureD.Analytic.complexPoincareTerm E J s z ⟦g⟧)
    (ConjectureD.Analytic.complexPointSeed E J s (HSMul.hSMul.{0, 0, 0} g z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareTerm_ofReal

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L103)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  Eq.{1} (ConjectureD.Analytic.complexPoincareTerm (↑E) J (↑s) z q)
    (ConjectureD.Analytic.poincareTerm E J s z q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareTerm_out

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L72)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  Eq.{1} (ConjectureD.Analytic.complexPoincareTerm E J s z q)
    (ConjectureD.Analytic.complexPointSeed E J s (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPoincareTerm_smul

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L78)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ)
  (q : ConjectureD.Analytic.CuspCoset),
  Eq.{1} (ConjectureD.Analytic.complexPoincareTerm E J s (HSMul.hSMul.{0, 0, 0} g z) q)
    (ConjectureD.Analytic.complexPoincareTerm E J s z ((ConjectureD.Analytic.cuspRightEquiv g) q))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPointSeed

[definition declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L22)

```lean
ℂ → ℤ → ℂ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) =>
  HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑z.im) s)
    (Complex.exp
      (HAdd.hAdd.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) ↑Real.pi) E) ↑z.im)
        (HMul.hMul.{0, 0, 0}
          (↑(HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) ↑J) z.re))
          Complex.I)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPointSeed_coset_eq

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L50)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) {g h : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ},
  (QuotientGroup.rightRel.{0} ConjectureD.Analytic.cuspInfinity) g h →
    Eq.{1} (ConjectureD.Analytic.complexPointSeed E J s (HSMul.hSMul.{0, 0, 0} g z))
      (ConjectureD.Analytic.complexPointSeed E J s (HSMul.hSMul.{0, 0, 0} h z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPointSeed_cusp

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L44)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ),
  Membership.mem.{0, 0} ConjectureD.Analytic.cuspInfinity g →
    ∀ (z : UpperHalfPlane),
      Eq.{1} (ConjectureD.Analytic.complexPointSeed E J s (HSMul.hSMul.{0, 0, 0} g z))
        (ConjectureD.Analytic.complexPointSeed E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPointSeed_ofReal

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L95)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.complexPointSeed (↑E) J (↑s) z)
    (ConjectureD.Analytic.pointSeed E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPointSeed_sub_zero_energy

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L137)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane),
  Eq.{1}
    (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.complexPointSeed E J s z)
      (ConjectureD.Analytic.complexPointSeed 0 J s z))
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑z.im) s)
        (Complex.exp
          (HMul.hMul.{0, 0, 0}
            (↑(HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) ↑J) z.re))
            Complex.I)))
      (HSub.hSub.{0, 0, 0}
        (Complex.exp
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) ↑Real.pi) E) ↑z.im))
        1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPointSeed_translation

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L28)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (n : ℤ) (z : UpperHalfPlane),
  Eq.{1}
    (ConjectureD.Analytic.complexPointSeed E J s
      (HSMul.hSMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} ModularGroup.T n) z))
    (ConjectureD.Analytic.complexPointSeed E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPolynomialOn

[definition declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L23)

```lean
Polynomial.{0} ℝ → Polynomial.{0} ℝ → ContinuousMap.{0, 0} ↑(Set.Icc.{0} 0 1) ℂ
```

Definition:

```lean
fun (p q : Polynomial.{0} ℝ) =>
  ContinuousMap.mk.{0, 0}
    (fun (t : ↑(Set.Icc.{0} 0 1)) =>
      HAdd.hAdd.{0, 0, 0} (↑(Polynomial.eval.{0} (↑t) p))
        (HMul.hMul.{0, 0, 0} Complex.I ↑(Polynomial.eval.{0} (↑t) q)))
    (ConjectureD.Analytic.complexPolynomialOn._proof_1 p q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPolynomialOn_denseRange

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L53)

```lean
DenseRange.{0, 0} fun (pq : Prod.{0, 0} (Polynomial.{0} ℝ) (Polynomial.{0} ℝ)) =>
  ConjectureD.Analytic.complexPolynomialOn pq.1 pq.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexPolynomialOn_toLp_denseRange

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L60)

```lean
∀ (μ : MeasureTheory.Measure.{0} ↑(Set.Icc.{0} 0 1)) [inst : MeasureTheory.IsFiniteMeasure.{0} μ],
  DenseRange.{0, 0} fun (pq : Prod.{0, 0} (Polynomial.{0} ℝ) (Polynomial.{0} ℝ)) =>
    (ContinuousMap.toLp.{0, 0, 0} 2 μ ℂ) (ConjectureD.Analytic.complexPolynomialOn pq.1 pq.2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complexVolume_coe_fd_sdiff_fdo

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L62)

```lean
Eq.{1}
  (MeasureTheory.MeasureSpace.volume.{0}
    (Set.image.{0, 0} UpperHalfPlane.coe (SDiff.sdiff.{0} ModularGroup.fd ModularGroup.fdo)))
  0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complex_cusp_integral

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L67)

```lean
∀ (h : ℝ),
  LT.lt.{0} 0 h →
    Eq.{1}
      (∫⁻ (z : ℂ) in
        Set.ofPred.{0} fun (z : ℂ) => LE.le.{0} (abs.{0} z.re) (1 / 2) ∧ LE.le.{0} h z.im,
        ↑(HPow.hPow.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 (NNNorm.nnnorm.{0} z.im)) 2))
      (ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} 1 h))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complex_shifted_pow_eq_sum

[theorem declaration](../../ConjectureD/Analytic/MomentIntegral.lean#L48)

```lean
∀ (x : ℝ) (c : ℂ) (j : ℕ),
  Eq.{1} (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j)
    (∑ l ∈ Finset.range (HAdd.hAdd.{0, 0, 0} j 1),
      HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (Neg.neg.{0} c) (HSub.hSub.{0, 0, 0} j l))
          ↑(j.choose l))
        (HPow.hPow.{0, 0, 0} (↑x) l))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complex_unitCircle_volume_zero

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L32)

```lean
Eq.{1} (MeasureTheory.MeasureSpace.volume.{0} (Metric.sphere.{0} 0 1)) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.complex_verticalLine_volume_zero

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L21)

```lean
∀ (a : ℝ),
  Eq.{1} (MeasureTheory.MeasureSpace.volume.{0} (Set.ofPred.{0} fun (z : ℂ) => Eq.{1} z.re a)) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.conj_horizontalPhase

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L64)

```lean
∀ (j : ℤ) (x : ℝ),
  Eq.{1} ((starRingEnd.{0} ℂ) (ConjectureD.Analytic.horizontalPhase j x))
    (ConjectureD.Analytic.horizontalPhase (Neg.neg.{0} j) x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.constant_spectral_normalization

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L291)

```lean
Eq.{1}
  (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi)
    (MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0}))
  (-6)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuedScalarSeed

[definition declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L24)

```lean
ℂ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (E : ℂ) (z : UpperHalfPlane) => ConjectureD.Analytic.scalarPoincareContinuation E (1 / 2) z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuedScalarSeed_analyticAt

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L99)

```lean
∀ (E : ℂ) (z : UpperHalfPlane),
  AnalyticAt.{0, 0, 0} ℂ (fun (E : ℂ) => ConjectureD.Analytic.continuedScalarSeed E z) E
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuedScalarSeed_eq_difference

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L59)

```lean
∀ (E : ℂ) (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.continuedScalarSeed E z)
    (ConjectureD.Analytic.complexPoincareEnergyDifference E 0 (1 / 2) z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuedScalarSeed_hasSum

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L64)

```lean
∀ (E : ℂ) (z : UpperHalfPlane),
  HasSum.{0, 0}
    (fun (q : ConjectureD.Analytic.CuspCoset) =>
      ConjectureD.Analytic.complexPoincareDifferenceTerm E 0 (1 / 2) z q)
    (ConjectureD.Analytic.continuedScalarSeed E z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuedScalarSeed_normal_on_compact

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L71)

```lean
∀ {K : Set.{0} (Prod.{0, 0} ℂ UpperHalfPlane)},
  IsCompact.{0} K →
    ∃ (u : ConjectureD.Analytic.CuspCoset → ℝ),
      Summable.{0, 0} u ∧
        ∀ (q : ConjectureD.Analytic.CuspCoset) (p : Prod.{0, 0} ℂ UpperHalfPlane),
          Membership.mem.{0, 0} K p →
            LE.le.{0}
              (Norm.norm.{0}
                (ConjectureD.Analytic.complexPoincareDifferenceTerm p.1 0 (1 / 2) p.2 q))
              (u q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuedScalarSeed_ofReal

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L109)

```lean
∀ (E : ℝ) (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.continuedScalarSeed (↑E) z)
    (ConjectureD.Analytic.poincareEnergyDifference E 0 (1 / 2) z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuedScalarSeed_smul

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L34)

```lean
∀ (E : ℂ) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.continuedScalarSeed E (HSMul.hSMul.{0, 0, 0} g z))
    (ConjectureD.Analytic.continuedScalarSeed E z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuedScalarSeed_tendstoLocallyUniformly

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L84)

```lean
TendstoLocallyUniformly.{0, 0, 0}
  (fun (A : Finset.{0} ConjectureD.Analytic.CuspCoset) (p : Prod.{0, 0} ℂ UpperHalfPlane) =>
    ∑ q ∈ A, ConjectureD.Analytic.complexPoincareDifferenceTerm p.1 0 (1 / 2) p.2 q)
  (fun (p : Prod.{0, 0} ℂ UpperHalfPlane) => ConjectureD.Analytic.continuedScalarSeed p.1 p.2)
  Filter.atTop.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuedScalarSeed_zero

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L104)

```lean
∀ (z : UpperHalfPlane), Eq.{1} (ConjectureD.Analytic.continuedScalarSeed 0 z) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuousOn_deriv_scalarEisenstein_horizontal

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L91)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 →
      ContinuousOn.{0, 0}
        (fun (x : ℝ) =>
          deriv.{0, 0}
            (ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy)) s)
        (Set.Icc.{0} 0 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuousOn_horizontalTheta

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L98)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y),
  ContinuousOn.{0, 0} (ConjectureD.Analytic.horizontalTheta hy) (Set.Ioi.{0} 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuousOn_latticeTheta

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L113)

```lean
∀ (z : UpperHalfPlane), ContinuousOn.{0, 0} (ConjectureD.Analytic.latticeTheta z) (Set.Ioi.{0} 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuousOn_real_interval_of_holomorphic

[theorem declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L111)

```lean
∀ {F : ℂ → ℂ} {c R d : ℝ},
  LT.lt.{0} 0 R →
    LT.lt.{0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R)) 1 →
      DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} (↑c) R) →
        ContinuousOn.{0, 0} (fun (x : ℝ) => F ↑x)
          (Set.Icc.{0} (HSub.hSub.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2))
            (HAdd.hAdd.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuousOn_scalarEisenstein_horizontal

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L29)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (s : ℂ),
  ContinuousOn.{0, 0}
    (fun (x : ℝ) =>
      ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy) s)
    (Set.Icc.{0} 0 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_coordinateTheta

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L57)

```lean
∀ {y t : ℝ},
  LT.lt.{0} 0 y →
    LT.lt.{0} 0 t → Continuous.{0, 0} fun (x : ℝ) => ConjectureD.Analytic.coordinateTheta x y t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_energyExpMap

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L84)

```lean
∀ {a : ℝ} (ha : LE.le.{0} 0 a), Continuous.{0, 0} (ConjectureD.Analytic.energyExpMap ha)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_feature_of_inner

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L81)

```lean
∀ {α : Type u_1} {H : Type u_2} [inst : TopologicalSpace.{u_1} α]
  [inst_1 : NormedAddCommGroup.{u_2} H] [inst_2 : InnerProductSpace.{0, u_2} ℂ H] (φ : α → H)
  (K : α → α → ℂ),
  (∀ (x y : α), Eq.{1} (Inner.inner.{0, u_2} ℂ (φ x) (φ y)) (K x y)) →
    (Continuous.{u_1, 0} fun (p : Prod.{u_1, u_1} α α) => K p.1 p.2) → Continuous.{u_1, u_2} φ
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_fourierHeightFeature

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L93)

```lean
∀ {H : Type u_1} [inst : NormedAddCommGroup.{u_1} H] [inst_1 : NormedSpace.{0, u_1} ℂ H]
  {φ : UpperHalfPlane → H},
  Continuous.{0, u_1} φ →
    ∀ (j : ℤ) (k : ℕ), Continuous.{0, u_1} (ConjectureD.Analytic.fourierHeightFeature.{u_1} φ j k)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_higherKernel

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L139)

```lean
∀ (j J : ℤ),
  Continuous.{0, 0} fun (p : Prod.{0, 0} ℂ ℂ) => ConjectureD.Analytic.higherKernel j J p.1 p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_higherKernelArgMinus

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L64)

```lean
∀ (j J : ℤ),
  Continuous.{0, 0} fun (p : Prod.{0, 0} ℂ ℂ) =>
    ConjectureD.Analytic.higherKernelArgMinus j J p.1 p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_higherKernelArgPlus

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L58)

```lean
∀ (j J : ℤ),
  Continuous.{0, 0} fun (p : Prod.{0, 0} ℂ ℂ) =>
    ConjectureD.Analytic.higherKernelArgPlus j J p.1 p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_higherKernelTerm

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L130)

```lean
∀ (j J : ℤ) (n : ℕ),
  Continuous.{0, 0} fun (p : Prod.{0, 0} ℂ ℂ) => ConjectureD.Analytic.higherKernelTerm j J p.1 p.2 n
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_horizontalFourierPhase

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L129)

```lean
∀ (j : ℤ), Continuous.{0, 0} (ConjectureD.Analytic.horizontalFourierPhase j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_horizontalThetaTerm

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L39)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (v : Fin 2 → ℤ),
  Continuous.{0, 0} fun (t : ℝ) => ConjectureD.Analytic.horizontalThetaTerm hy t v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_laplacePoint

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L84)

```lean
∀ (k : ℕ), Continuous.{0, 0} (ConjectureD.Analytic.laplacePoint k)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_laplaceRegularizer

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L39)

```lean
Continuous.{0, 0} ConjectureD.Analytic.laplaceRegularizer
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_laplaceWeight

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L43)

```lean
Continuous.{0, 0} ConjectureD.Analytic.laplaceWeight
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_latticeTheta_horizontal

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L277)

```lean
∀ {y t : ℝ} (hy : LT.lt.{0} 0 y),
  LT.lt.{0} 0 t →
    Continuous.{0, 0} fun (x : ℝ) =>
      ConjectureD.Analytic.latticeTheta (ConjectureD.Analytic.horizontalPoint x hy) t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_positiveKernelFeature

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L102)

```lean
∀ {α : Type u_1} [inst : TopologicalSpace.{u_1} α] (K : Matrix.{u_1, u_1, 0} α α ℂ)
  (hK : Matrix.PosSemidef.{u_1, 0} K),
  (Continuous.{u_1, 0} fun (p : Prod.{u_1, u_1} α α) => K p.1 p.2) →
    Continuous.{u_1, u_1} (ConjectureD.Analytic.positiveKernelFeature.{u_1} K hK)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_taylorPolynomial_real

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L229)

```lean
∀ (F : ℂ → ℂ) (n : ℕ),
  Continuous.{0, 0} fun (x : ℝ) => ConjectureD.Analytic.taylorPolynomial F 0 n ↑x
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_tsum_twistedGaussian

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L51)

```lean
∀ {a b : ℝ},
  LT.lt.{0} 0 a →
    LT.lt.{0} 0 b →
      Continuous.{0, 0} fun (x : ℝ) =>
        ∑' (p : Prod.{0, 0} ℤ ℤ), ConjectureD.Analytic.twistedGaussian a b x p.1 p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.continuous_twistedGaussian

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L46)

```lean
∀ (a b : ℝ) (m n : ℤ),
  Continuous.{0, 0} fun (x : ℝ) => ConjectureD.Analytic.twistedGaussian a b x m n
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.coordinateTheta

[definition declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L127)

```lean
ℝ → ℝ → ℝ → ℂ
```

Definition:

```lean
fun (x y t : ℝ) =>
  ∑' (m : ℤ) (n : ℤ),
    Complex.exp
      (HSub.hSub.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} ↑Real.pi) ↑(HMul.hMul.{0, 0, 0} t y))
          (HPow.hPow.{0, 0, 0} (↑m) 2))
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑Real.pi ↑(HDiv.hDiv.{0, 0, 0} t y))
          (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑n) (HMul.hMul.{0, 0, 0} ↑x ↑m)) 2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.coordinateTheta_fourier

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L181)

```lean
∀ {y t : ℝ},
  LT.lt.{0} 0 y →
    LT.lt.{0} 0 t →
      ∀ (j : ℤ),
        Eq.{1}
          (∫ (x : ℝ) in 0..1,
            HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.coordinateTheta x y t)
              (ConjectureD.Analytic.horizontalFourierPhase j x))
          (HMul.hMul.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} 1 √(HDiv.hDiv.{0, 0, 0} t y)))
            (∑' (p : Prod.{0, 0} ℤ ℤ),
              ite.{1} (Eq.{1} (HMul.hMul.{0, 0, 0} p.1 p.2) j)
                (↑(ConjectureD.Analytic.rectangularGaussianWeight (HMul.hMul.{0, 0, 0} t y)
                    (HDiv.hDiv.{0, 0, 0} y t) p))
                0))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.coordinateTheta_functional_equation

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L163)

```lean
∀ (x : ℝ) {y t : ℝ},
  LT.lt.{0} 0 y →
    LT.lt.{0} 0 t →
      Eq.{1} (ConjectureD.Analytic.coordinateTheta x y (HDiv.hDiv.{0, 0, 0} 1 t))
        (HMul.hMul.{0, 0, 0} (↑t) (ConjectureD.Analytic.coordinateTheta x y t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.coordinateTheta_poisson

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L133)

```lean
∀ (x : ℝ) {y t : ℝ},
  LT.lt.{0} 0 y →
    LT.lt.{0} 0 t →
      Eq.{1} (ConjectureD.Analytic.coordinateTheta x y t)
        (HMul.hMul.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} 1 √(HDiv.hDiv.{0, 0, 0} t y)))
          (∑' (m : ℤ) (n : ℤ),
            ConjectureD.Analytic.twistedGaussian (HMul.hMul.{0, 0, 0} t y) (HDiv.hDiv.{0, 0, 0} y t)
              x m n))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRoot

[definition declaration](../../ConjectureD/Analytic/CosRoot.lean#L24)

```lean
ℂ → ℂ
```

Definition:

```lean
fun (z : ℂ) =>
  ∑' (n : ℕ),
    HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (-1) n) (HPow.hPow.{0, 0, 0} z n))
      ↑(HMul.hMul.{0, 0, 0} 2 n).factorial
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRootCoeff

[definition declaration](../../ConjectureD/Analytic/CosRoot.lean#L21)

```lean
ℕ → ℂ
```

Definition:

```lean
fun (n : ℕ) => HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (-1) n) ↑(HMul.hMul.{0, 0, 0} 2 n).factorial
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRootSeries

[definition declaration](../../ConjectureD/Analytic/CosRoot.lean#L134)

```lean
FormalMultilinearSeries.{0, 0, 0} ℂ ℂ ℂ
```

Definition:

```lean
FormalMultilinearSeries.ofScalars.{0, 0} ℂ ConjectureD.Analytic.cosRootCoeff
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRootSeries_radius

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L138)

```lean
Eq.{1} (FormalMultilinearSeries.radius.{0, 0, 0} ConjectureD.Analytic.cosRootSeries) Top.top.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRoot_analyticAt

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L164)

```lean
∀ (z : ℂ), AnalyticAt.{0, 0, 0} ℂ ConjectureD.Analytic.cosRoot z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRoot_continuous

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L169)

```lean
Continuous.{0, 0} ConjectureD.Analytic.cosRoot
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRoot_hasFPowerSeriesOnBall

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L158)

```lean
HasFPowerSeriesOnBall.{0, 0, 0} ConjectureD.Analytic.cosRoot ConjectureD.Analytic.cosRootSeries 0
  Top.top.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRoot_neg_four_pi_sq_mul

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L29)

```lean
∀ {x : ℝ},
  LE.le.{0} 0 x →
    Eq.{1}
      (ConjectureD.Analytic.cosRoot
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-4) (HPow.hPow.{0, 0, 0} (↑Real.pi) 2)) ↑x))
      ↑(Real.cosh (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) √x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRoot_neg_four_pi_sq_mul_div_sq

[theorem declaration](../../ConjectureD/Analytic/NegativeSeedBound.lean#L18)

```lean
∀ {x : ℝ},
  LE.le.{0} 0 x →
    ∀ (d : ℝ),
      Eq.{1}
        (ConjectureD.Analytic.cosRoot
          (HDiv.hDiv.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-4) (HPow.hPow.{0, 0, 0} (↑Real.pi) 2)) ↑x)
            (HPow.hPow.{0, 0, 0} (↑d) 2)))
        ↑(Real.cosh
            (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) √x) d))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRoot_neg_ofReal_nonneg

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L19)

```lean
∀ {x : ℝ}, LE.le.{0} 0 x → Eq.{1} (ConjectureD.Analytic.cosRoot (Neg.neg.{0} ↑x)) ↑(Real.cosh √x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRoot_ofReal_nonneg

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L182)

```lean
∀ {x : ℝ}, LE.le.{0} 0 x → Eq.{1} (ConjectureD.Analytic.cosRoot ↑x) ↑(Real.cos √x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRoot_sq

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L173)

```lean
∀ (z : ℂ), Eq.{1} (ConjectureD.Analytic.cosRoot (HPow.hPow.{0, 0, 0} z 2)) (Complex.cos z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosRoot_zero

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L194)

```lean
Eq.{1} (ConjectureD.Analytic.cosRoot 0) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosh_le_exp

[theorem declaration](../../ConjectureD/Analytic/CoshBound.lean#L43)

```lean
∀ {x : ℝ}, LE.le.{0} 0 x → LE.le.{0} (Real.cosh x) (Real.exp x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosh_mul_cosh_sub_one_abs_le

[theorem declaration](../../ConjectureD/Analytic/CoshBound.lean#L69)

```lean
∀ {x y : ℝ},
  LE.le.{0} 0 x →
    LE.le.{0} 0 y →
      LE.le.{0} (abs.{0} (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Real.cosh x) (Real.cosh y)) 1))
        (HMul.hMul.{0, 0, 0}
          (HDiv.hDiv.{0, 0, 0}
            (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} x 2) (HPow.hPow.{0, 0, 0} y 2)) 2)
          (Real.exp (HAdd.hAdd.{0, 0, 0} x y)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosh_mul_cosh_sub_one_le

[theorem declaration](../../ConjectureD/Analytic/CoshBound.lean#L55)

```lean
∀ {x y : ℝ},
  LE.le.{0} 0 x →
    LE.le.{0} 0 y →
      LE.le.{0} (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Real.cosh x) (Real.cosh y)) 1)
        (HMul.hMul.{0, 0, 0}
          (HDiv.hDiv.{0, 0, 0}
            (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} x 2) (HPow.hPow.{0, 0, 0} y 2)) 2)
          (Real.exp (HAdd.hAdd.{0, 0, 0} x y)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosh_mul_cosh_sub_one_nonneg

[theorem declaration](../../ConjectureD/Analytic/CoshBound.lean#L48)

```lean
∀ (x y : ℝ), LE.le.{0} 0 (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Real.cosh x) (Real.cosh y)) 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cosh_sub_one_le

[theorem declaration](../../ConjectureD/Analytic/CoshBound.lean#L25)

```lean
∀ {x : ℝ},
  LE.le.{0} 0 x →
    LE.le.{0} (HSub.hSub.{0, 0, 0} (Real.cosh x) 1)
      (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} x 2) 2) (Real.exp x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspBottomRow

[definition declaration](../../ConjectureD/Analytic/Poincare.lean#L188)

```lean
ConjectureD.Analytic.CuspCoset → Fin 2 → ℤ
```

Definition:

```lean
fun (q : ConjectureD.Analytic.CuspCoset) => ↑(Quotient.out.{1} q) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspBottomRow_coprime

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L197)

```lean
∀ (q : ConjectureD.Analytic.CuspCoset),
  IsCoprime.{0} (ConjectureD.Analytic.cuspBottomRow q 0) (ConjectureD.Analytic.cuspBottomRow q 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspBottomRow_eq_of_eq_or_neg

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L31)

```lean
∀ {q r : ConjectureD.Analytic.CuspCoset},
  Eq.{1} (ConjectureD.Analytic.cuspBottomRow q) (ConjectureD.Analytic.cuspBottomRow r) ∨
      Eq.{1} (ConjectureD.Analytic.cuspBottomRow q)
        (Neg.neg.{0} (ConjectureD.Analytic.cuspBottomRow r)) →
    Eq.{1} q r
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspBottomRow_injective

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L191)

```lean
Function.Injective.{1, 1} ConjectureD.Analytic.cuspBottomRow
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspBottomRow_ne_neg_self

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L37)

```lean
∀ (q : ConjectureD.Analytic.CuspCoset),
  Ne.{1} (ConjectureD.Analytic.cuspBottomRow q) (Neg.neg.{0} (ConjectureD.Analytic.cuspBottomRow q))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspBottomRow_ne_zero

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L201)

```lean
∀ (q : ConjectureD.Analytic.CuspCoset), Ne.{1} (ConjectureD.Analytic.cuspBottomRow q) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen

[definition declaration](../../ConjectureD/Analytic/CuspGreenBasic.lean#L18)

```lean
ℝ → ℝ → ℝ → ℂ → ℂ
```

Definition:

```lean
fun (t₀ t u : ℝ) (κ : ℂ) =>
  HDiv.hDiv.{0, 0, 0}
    (∫ (v : ℝ) in
      abs.{0}
        (HSub.hSub.{0, 0, 0} t
          u)..HSub.hSub.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} t u) (HMul.hMul.{0, 0, 0} 2 t₀),
      Complex.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} κ) ↑v))
    2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreenLeftSlope

[definition declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L20)

```lean
ℝ → ℝ → ℝ → ℂ → ℂ
```

Definition:

```lean
fun (t₀ t u : ℝ) (κ : ℂ) =>
  HDiv.hDiv.{0, 0, 0}
    (HAdd.hAdd.{0, 0, 0}
      (Complex.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} κ) ↑(HSub.hSub.{0, 0, 0} u t)))
      (Complex.exp
        (HMul.hMul.{0, 0, 0} (Neg.neg.{0} κ)
          ↑(HSub.hSub.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} t u) (HMul.hMul.{0, 0, 0} 2 t₀)))))
    2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreenLeftSlope_hasDerivAt

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L125)

```lean
∀ (t₀ t u : ℝ),
  LE.le.{0} t u →
    ∀ (κ : ℂ),
      HasDerivAt.{0, 0} (fun (v : ℝ) => ConjectureD.Analytic.cuspGreenLeftSlope t₀ v u κ)
        (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} κ 2) (ConjectureD.Analytic.cuspGreen t₀ t u κ)) t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreenRightSlope

[definition declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L25)

```lean
ℝ → ℝ → ℝ → ℂ → ℂ
```

Definition:

```lean
fun (t₀ t u : ℝ) (κ : ℂ) =>
  HDiv.hDiv.{0, 0, 0}
    (HAdd.hAdd.{0, 0, 0}
      (Neg.neg.{0} (Complex.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} κ) ↑(HSub.hSub.{0, 0, 0} t u))))
      (Complex.exp
        (HMul.hMul.{0, 0, 0} (Neg.neg.{0} κ)
          ↑(HSub.hSub.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} t u) (HMul.hMul.{0, 0, 0} 2 t₀)))))
    2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreenRightSlope_hasDerivAt

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L141)

```lean
∀ (t₀ t u : ℝ),
  LE.le.{0} u t →
    ∀ (κ : ℂ),
      HasDerivAt.{0, 0} (fun (v : ℝ) => ConjectureD.Analytic.cuspGreenRightSlope t₀ v u κ)
        (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} κ 2) (ConjectureD.Analytic.cuspGreen t₀ t u κ)) t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_analyticAt

[theorem declaration](../../ConjectureD/Analytic/CuspGreenAnalytic.lean#L57)

```lean
∀ (t₀ t u : ℝ) (κ : ℂ), AnalyticAt.{0, 0, 0} ℂ (ConjectureD.Analytic.cuspGreen t₀ t u) κ
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_boundary_left

[theorem declaration](../../ConjectureD/Analytic/CuspGreenBasic.lean#L56)

```lean
∀ (t₀ u : ℝ), LE.le.{0} t₀ u → ∀ (κ : ℂ), Eq.{1} (ConjectureD.Analytic.cuspGreen t₀ t₀ u κ) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_boundary_right

[theorem declaration](../../ConjectureD/Analytic/CuspGreenBasic.lean#L64)

```lean
∀ (t₀ t : ℝ), LE.le.{0} t₀ t → ∀ (κ : ℂ), Eq.{1} (ConjectureD.Analytic.cuspGreen t₀ t t₀ κ) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_continuous

[theorem declaration](../../ConjectureD/Analytic/CuspGreenAnalytic.lean#L62)

```lean
∀ (t₀ t u : ℝ), Continuous.{0, 0} (ConjectureD.Analytic.cuspGreen t₀ t u)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_derivative_jump

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L188)

```lean
∀ (t₀ u : ℝ) (κ : ℂ),
  Eq.{1}
    (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.cuspGreenRightSlope t₀ u u κ)
      (ConjectureD.Analytic.cuspGreenLeftSlope t₀ u u κ))
    (-1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_differentiable

[theorem declaration](../../ConjectureD/Analytic/CuspGreenAnalytic.lean#L45)

```lean
∀ (t₀ t u : ℝ), Differentiable.{0, 0, 0} ℂ (ConjectureD.Analytic.cuspGreen t₀ t u)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_eq_dslope

[theorem declaration](../../ConjectureD/Analytic/CuspGreenAnalytic.lean#L19)

```lean
∀ (t₀ t u : ℝ) (κ : ℂ),
  Eq.{1} (ConjectureD.Analytic.cuspGreen t₀ t u κ)
    (HDiv.hDiv.{0, 0, 0}
      (dslope.{0, 0}
        (fun (z : ℂ) =>
          HSub.hSub.{0, 0, 0}
            (Complex.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} z) ↑(abs.{0} (HSub.hSub.{0, 0, 0} t u))))
            (Complex.exp
              (HMul.hMul.{0, 0, 0} (Neg.neg.{0} z)
                ↑(HSub.hSub.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} t u) (HMul.hMul.{0, 0, 0} 2 t₀)))))
        0 κ)
      2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_eq_quotient

[theorem declaration](../../ConjectureD/Analytic/CuspGreenBasic.lean#L27)

```lean
∀ (t₀ t u : ℝ) {κ : ℂ},
  Ne.{1} κ 0 →
    Eq.{1} (ConjectureD.Analytic.cuspGreen t₀ t u κ)
      (HDiv.hDiv.{0, 0, 0}
        (HSub.hSub.{0, 0, 0}
          (Complex.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} κ) ↑(abs.{0} (HSub.hSub.{0, 0, 0} t u))))
          (Complex.exp
            (HMul.hMul.{0, 0, 0} (Neg.neg.{0} κ)
              ↑(HSub.hSub.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} t u) (HMul.hMul.{0, 0, 0} 2 t₀)))))
        (HMul.hMul.{0, 0, 0} 2 κ))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_hasDerivAt_deriv

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L157)

```lean
∀ (t₀ t u : ℝ),
  Ne.{1} t u →
    ∀ (κ : ℂ),
      HasDerivAt.{0, 0} (deriv.{0, 0} fun (v : ℝ) => ConjectureD.Analytic.cuspGreen t₀ v u κ)
        (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} κ 2) (ConjectureD.Analytic.cuspGreen t₀ t u κ)) t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_hasDerivAt_left

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L113)

```lean
∀ (t₀ t u : ℝ),
  LT.lt.{0} t u →
    ∀ (κ : ℂ),
      HasDerivAt.{0, 0} (fun (v : ℝ) => ConjectureD.Analytic.cuspGreen t₀ v u κ)
        (ConjectureD.Analytic.cuspGreenLeftSlope t₀ t u κ) t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_hasDerivAt_right

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L119)

```lean
∀ (t₀ t u : ℝ),
  LT.lt.{0} u t →
    ∀ (κ : ℂ),
      HasDerivAt.{0, 0} (fun (v : ℝ) => ConjectureD.Analytic.cuspGreen t₀ v u κ)
        (ConjectureD.Analytic.cuspGreenRightSlope t₀ t u κ) t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_hasDerivWithinAt_left

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L76)

```lean
∀ (t₀ t u : ℝ),
  LE.le.{0} t u →
    ∀ (κ : ℂ),
      HasDerivWithinAt.{0, 0} (fun (v : ℝ) => ConjectureD.Analytic.cuspGreen t₀ v u κ)
        (ConjectureD.Analytic.cuspGreenLeftSlope t₀ t u κ) (Set.Iic.{0} u) t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_hasDerivWithinAt_right

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L95)

```lean
∀ (t₀ t u : ℝ),
  LE.le.{0} u t →
    ∀ (κ : ℂ),
      HasDerivWithinAt.{0, 0} (fun (v : ℝ) => ConjectureD.Analytic.cuspGreen t₀ v u κ)
        (ConjectureD.Analytic.cuspGreenRightSlope t₀ t u κ) (Set.Ici.{0} u) t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_hasDerivWithinAt_source_left

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L176)

```lean
∀ (t₀ u : ℝ) (κ : ℂ),
  HasDerivWithinAt.{0, 0} (fun (v : ℝ) => ConjectureD.Analytic.cuspGreen t₀ v u κ)
    (HDiv.hDiv.{0, 0, 0}
      (HAdd.hAdd.{0, 0, 0} 1
        (Complex.exp
          (HMul.hMul.{0, 0, 0} (Neg.neg.{0} κ)
            ↑(HSub.hSub.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} u u) (HMul.hMul.{0, 0, 0} 2 t₀)))))
      2)
    (Set.Iic.{0} u) u
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_hasDerivWithinAt_source_right

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L182)

```lean
∀ (t₀ u : ℝ) (κ : ℂ),
  HasDerivWithinAt.{0, 0} (fun (v : ℝ) => ConjectureD.Analytic.cuspGreen t₀ v u κ)
    (HDiv.hDiv.{0, 0, 0}
      (HAdd.hAdd.{0, 0, 0} (-1)
        (Complex.exp
          (HMul.hMul.{0, 0, 0} (Neg.neg.{0} κ)
            ↑(HSub.hSub.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} u u) (HMul.hMul.{0, 0, 0} 2 t₀)))))
      2)
    (Set.Ici.{0} u) u
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_intervalIntegrable

[theorem declaration](../../ConjectureD/Analytic/CuspGreenBasic.lean#L22)

```lean
∀ (t₀ t u : ℝ) (κ : ℂ),
  IntervalIntegrable.{0} (fun (v : ℝ) => Complex.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} κ) ↑v))
    MeasureTheory.MeasureSpace.volume.{0} (abs.{0} (HSub.hSub.{0, 0, 0} t u))
    (HSub.hSub.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} t u) (HMul.hMul.{0, 0, 0} 2 t₀))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_scalar_equation

[theorem declaration](../../ConjectureD/Analytic/CuspGreenODE.lean#L169)

```lean
∀ (t₀ t u : ℝ),
  Ne.{1} t u →
    ∀ (κ : ℂ),
      Eq.{1}
        (HAdd.hAdd.{0, 0, 0}
          (Neg.neg.{0}
            (deriv.{0, 0} (deriv.{0, 0} fun (v : ℝ) => ConjectureD.Analytic.cuspGreen t₀ v u κ) t))
          (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} κ 2) (ConjectureD.Analytic.cuspGreen t₀ t u κ)))
        0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_symm

[theorem declaration](../../ConjectureD/Analytic/CuspGreenBasic.lean#L50)

```lean
∀ (t₀ t u : ℝ) (κ : ℂ),
  Eq.{1} (ConjectureD.Analytic.cuspGreen t₀ t u κ) (ConjectureD.Analytic.cuspGreen t₀ u t κ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_tendsto_zero

[theorem declaration](../../ConjectureD/Analytic/CuspGreenAnalytic.lean#L66)

```lean
∀ (t₀ t u : ℝ),
  Filter.Tendsto.{0, 0} (ConjectureD.Analytic.cuspGreen t₀ t u) (nhds.{0} 0)
    (nhds.{0} ↑(HSub.hSub.{0, 0, 0} (Min.min.{0} t u) t₀))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspGreen_zero

[theorem declaration](../../ConjectureD/Analytic/CuspGreenBasic.lean#L36)

```lean
∀ (t₀ t u : ℝ),
  Eq.{1} (ConjectureD.Analytic.cuspGreen t₀ t u 0) ↑(HSub.hSub.{0, 0, 0} (Min.min.{0} t u) t₀)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspInfinity

[definition declaration](../../ConjectureD/Analytic/Poincare.lean#L21)

```lean
Subgroup.{0} (Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ)
```

Definition:

```lean
Subgroup.mk.{0}
  (Submonoid.mk.{0}
    (Subsemigroup.mk.{0}
      (Set.ofPred.{0} fun (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) => Eq.{1} (↑g 1 0) 0)
      @ConjectureD.Analytic.cuspInfinity._proof_2)
    ConjectureD.Analytic.cuspInfinity._proof_3)
  @ConjectureD.Analytic.cuspInfinity._proof_4
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspLift

[definition declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L22)

```lean
{E : Type u_1} → [SMul.{0, u_1} ℝ E] → (ℝ → E) → ℝ → E
```

Universe parameters: `u_1`.

Definition:

```lean
fun {E : Type u_1} [SMul.{0, u_1} ℝ E] (u : ℝ → E) (y : ℝ) =>
  HSMul.hSMul.{0, u_1, u_1} (√y) (u (Real.log y))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspLift_cuspPullback

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L165)

```lean
∀ {E : Type u_1} [inst : AddCommGroup.{u_1} E] [inst_1 : _root_.Module.{0, u_1} ℝ E] (f : ℝ → E)
  {y : ℝ},
  LT.lt.{0} 0 y →
    Eq.{u_1 + 1} (ConjectureD.Analytic.cuspLift.{u_1} (ConjectureD.Analytic.cuspPullback.{u_1} f) y)
      (f y)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspLift_laplacian

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinateDeriv.lean#L83)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E]
  {u : ℝ → E},
  ContDiff.{0, 0, u_1} ℝ 2 u →
    ∀ {y : ℝ},
      LT.lt.{0} 0 y →
        Eq.{u_1 + 1}
          (HSMul.hSMul.{0, u_1, u_1} (Neg.neg.{0} (HPow.hPow.{0, 0, 0} y 2))
            (deriv.{0, u_1} (deriv.{0, u_1} (ConjectureD.Analytic.cuspLift.{u_1} u)) y))
          (HSMul.hSMul.{0, u_1, u_1} (√y)
            (HAdd.hAdd.{u_1, u_1, u_1}
              (Neg.neg.{u_1} (deriv.{0, u_1} (deriv.{0, u_1} u) (Real.log y)))
              (HSMul.hSMul.{0, u_1, u_1} (1 / 4) (u (Real.log y)))))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspLift_norm_sq_div

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L59)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] (u : ℝ → E)
  {y : ℝ},
  LT.lt.{0} 0 y →
    Eq.{1}
      (HDiv.hDiv.{0, 0, 0}
        (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (ConjectureD.Analytic.cuspLift.{u_1} u y)) 2)
        (HPow.hPow.{0, 0, 0} y 2))
      (HMul.hMul.{0, 0, 0} (Inv.inv.{0} y)
        (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (u (Real.log y))) 2))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspMeasure

[definition declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L26)

```lean
ℝ → MeasureTheory.Measure.{0} ℝ
```

Definition:

```lean
fun (Y : ℝ) =>
  MeasureTheory.Measure.withDensity.{0}
    (MeasureTheory.Measure.restrict.{0} MeasureTheory.MeasureSpace.volume.{0} (Set.Ici.{0} Y))
    fun (y : ℝ) => ENNReal.ofReal (Inv.inv.{0} (HPow.hPow.{0, 0, 0} y 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspPullback

[definition declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L156)

```lean
{E : Type u_1} → [SMul.{0, u_1} ℝ E] → (ℝ → E) → ℝ → E
```

Universe parameters: `u_1`.

Definition:

```lean
fun {E : Type u_1} [SMul.{0, u_1} ℝ E] (f : ℝ → E) (t : ℝ) =>
  HSMul.hSMul.{0, u_1, u_1} (Inv.inv.{0} √(Real.exp t)) (f (Real.exp t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspPullback_cuspLift

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L160)

```lean
∀ {E : Type u_1} [inst : AddCommGroup.{u_1} E] [inst_1 : _root_.Module.{0, u_1} ℝ E] (u : ℝ → E),
  Eq.{u_1 + 1} (ConjectureD.Analytic.cuspPullback.{u_1} (ConjectureD.Analytic.cuspLift.{u_1} u)) u
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspRel_iff_bottomRow

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L149)

```lean
∀ (g h : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ),
  (QuotientGroup.rightRel.{0} ConjectureD.Analytic.cuspInfinity) g h ↔
    Eq.{1} (↑g 1) (↑h 1) ∨ Eq.{1} (↑g 1) (Neg.neg.{0} (↑h 1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspRightEquiv

[definition declaration](../../ConjectureD/Analytic/Poincare.lean#L98)

```lean
Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ →
  Equiv.{1, 1} ConjectureD.Analytic.CuspCoset ConjectureD.Analytic.CuspCoset
```

Definition:

```lean
fun (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) =>
  Equiv.mk.{1, 1}
    (Quotient.map.{1, 1}
      (fun (h : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) => HMul.hMul.{0, 0, 0} h g)
      (ConjectureD.Analytic.cuspRightEquiv._proof_1 g))
    (Quotient.map.{1, 1}
      (fun (h : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) =>
        HMul.hMul.{0, 0, 0} h (Inv.inv.{0} g))
      (ConjectureD.Analytic.cuspRightEquiv._proof_2 g))
    (ConjectureD.Analytic.cuspRightEquiv._proof_3 g)
    (ConjectureD.Analytic.cuspRightEquiv._proof_4 g)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspSignedRowEquiv

[definition declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L79)

```lean
Equiv.{1, 1} (Prod.{0, 0} ConjectureD.Analytic.CuspCoset Bool) ↑ConjectureD.Analytic.PrimitiveRow
```

Definition:

```lean
Equiv.ofBijective.{1, 1} ConjectureD.Analytic.signedCuspBottomRow
  ConjectureD.Analytic.cuspSignedRowEquiv._proof_1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cuspStrip

[definition declaration](../../ConjectureD/Analytic/ModularVolume.lean#L37)

```lean
ℝ → Set.{0} UpperHalfPlane
```

Definition:

```lean
fun (h : ℝ) =>
  Set.ofPred.{0} fun (τ : UpperHalfPlane) => LE.le.{0} (abs.{0} τ.re) (1 / 2) ∧ LE.le.{0} h τ.im
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cusp_height_le

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L301)

```lean
∀ (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  LE.le.{0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im
    (HDiv.hDiv.{0, 0, 0} z.im (HPow.hPow.{0, 0, 0} (EisensteinSeries.r z) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cusp_height_le_of_mem_verticalStrip

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L304)

```lean
∀ {A B Y : ℝ} (hB : LT.lt.{0} 0 B) {z : UpperHalfPlane},
  Membership.mem.{0, 0} (UpperHalfPlane.verticalStrip A B) z →
    LE.le.{0} z.im Y →
      ∀ (q : ConjectureD.Analytic.CuspCoset),
        LE.le.{0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im
          (HDiv.hDiv.{0, 0, 0} Y
            (HPow.hPow.{0, 0, 0}
              (EisensteinSeries.r { coe := { re := A, im := B }, coe_im_pos := hB }) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.cusp_height_rpow_le_of_mem_verticalStrip

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L319)

```lean
∀ {A B Y t : ℝ} (hB : LT.lt.{0} 0 B),
  LE.le.{0} 0 t →
    ∀ {z : UpperHalfPlane},
      Membership.mem.{0, 0} (UpperHalfPlane.verticalStrip A B) z →
        LE.le.{0} z.im Y →
          ∀ (q : ConjectureD.Analytic.CuspCoset),
            LE.le.{0} (HPow.hPow.{0, 0, 0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im t)
              (HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} Y t)
                  (HPow.hPow.{0, 0, 0}
                    (EisensteinSeries.r { coe := { re := A, im := B }, coe_im_pos := hB })
                    (Neg.neg.{0} (HMul.hMul.{0, 0, 0} 2 t))))
                (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ConjectureD.Analytic.cuspBottomRow q))
                  (Neg.neg.{0} (HMul.hMul.{0, 0, 0} 2 t))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.deriv_cuspLift

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinateDeriv.lean#L63)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E]
  {u : ℝ → E},
  Differentiable.{0, 0, u_1} ℝ u →
    ∀ {y : ℝ},
      LT.lt.{0} 0 y →
        Eq.{u_1 + 1} (deriv.{0, u_1} (ConjectureD.Analytic.cuspLift.{u_1} u) y)
          (HSMul.hSMul.{0, u_1, u_1} (Inv.inv.{0} √y)
            (HAdd.hAdd.{u_1, u_1, u_1} (deriv.{0, u_1} u (Real.log y))
              (HSMul.hSMul.{0, u_1, u_1} (1 / 2) (u (Real.log y)))))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.deriv_deriv_cuspLift

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinateDeriv.lean#L69)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E]
  {u : ℝ → E},
  Differentiable.{0, 0, u_1} ℝ u →
    ∀ {y : ℝ},
      LT.lt.{0} 0 y →
        DifferentiableAt.{0, 0, u_1} ℝ (deriv.{0, u_1} u) (Real.log y) →
          Eq.{u_1 + 1} (deriv.{0, u_1} (deriv.{0, u_1} (ConjectureD.Analytic.cuspLift.{u_1} u)) y)
            (HSMul.hSMul.{0, u_1, u_1} (Inv.inv.{0} (HMul.hMul.{0, 0, 0} y √y))
              (HSub.hSub.{u_1, u_1, u_1} (deriv.{0, u_1} (deriv.{0, u_1} u) (Real.log y))
                (HSMul.hSMul.{0, u_1, u_1} (1 / 4) (u (Real.log y)))))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiableOn_complexPoincareEnergyDifference_comp

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L534)

```lean
∀ (J : ℤ) (z : UpperHalfPlane) {U : Set.{0} ℂ},
  IsOpen.{0} U →
    ∀ (E s : ℂ → ℂ),
      DifferentiableOn.{0, 0, 0} ℂ E U →
        DifferentiableOn.{0, 0, 0} ℂ s U →
          (∀ (t : ℂ), Membership.mem.{0, 0} U t → LT.lt.{0} 0 (s t).re) →
            DifferentiableOn.{0, 0, 0} ℂ
              (fun (t : ℂ) => ConjectureD.Analytic.complexPoincareEnergyDifference (E t) J (s t) z)
              U
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiableOn_complexPoincareEnergyDifference_exponent

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L563)

```lean
∀ (E : ℂ) (J : ℤ) (z : UpperHalfPlane),
  DifferentiableOn.{0, 0, 0} ℂ
    (fun (s : ℂ) => ConjectureD.Analytic.complexPoincareEnergyDifference E J s z)
    (Set.ofPred.{0} fun (s : ℂ) => LT.lt.{0} 0 s.re)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_completedLatticeEisenstein₀

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L61)

```lean
∀ (z : UpperHalfPlane),
  Differentiable.{0, 0, 0} ℂ (ConjectureD.Analytic.completedLatticeEisenstein₀ z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_complexPoincareDifferenceTerm_energy

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L220)

```lean
∀ (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  Differentiable.{0, 0, 0} ℂ fun (E : ℂ) =>
    ConjectureD.Analytic.complexPoincareDifferenceTerm E J s z q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_complexPoincareDifferenceTerm_exponent

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L225)

```lean
∀ (E : ℂ) (J : ℤ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  Differentiable.{0, 0, 0} ℂ fun (s : ℂ) =>
    ConjectureD.Analytic.complexPoincareDifferenceTerm E J s z q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_complexPoincareDifferenceTerm_joint

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L231)

```lean
∀ (J : ℤ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  Differentiable.{0, 0, 0} ℂ fun (p : Prod.{0, 0} ℂ ℂ) =>
    ConjectureD.Analytic.complexPoincareDifferenceTerm p.1 J p.2 z q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_complexPoincareEnergyDifference_energy

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L550)

```lean
∀ (J : ℤ) {s : ℂ},
  LT.lt.{0} 0 s.re →
    ∀ (z : UpperHalfPlane),
      Differentiable.{0, 0, 0} ℂ fun (E : ℂ) =>
        ConjectureD.Analytic.complexPoincareEnergyDifference E J s z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_complexPoincareTerm_energy

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L202)

```lean
∀ (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  Differentiable.{0, 0, 0} ℂ fun (E : ℂ) => ConjectureD.Analytic.complexPoincareTerm E J s z q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_complexPoincareTerm_exponent

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L208)

```lean
∀ (E : ℂ) (J : ℤ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  Differentiable.{0, 0, 0} ℂ fun (s : ℂ) => ConjectureD.Analytic.complexPoincareTerm E J s z q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_complexPoincareTerm_joint

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L214)

```lean
∀ (J : ℤ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  Differentiable.{0, 0, 0} ℂ fun (p : Prod.{0, 0} ℂ ℂ) =>
    ConjectureD.Analytic.complexPoincareTerm p.1 J p.2 z q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_complexPointSeed_energy

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L183)

```lean
∀ (J : ℤ) (s : ℂ) (z : UpperHalfPlane),
  Differentiable.{0, 0, 0} ℂ fun (E : ℂ) => ConjectureD.Analytic.complexPointSeed E J s z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_complexPointSeed_exponent

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L188)

```lean
∀ (E : ℂ) (J : ℤ) (z : UpperHalfPlane),
  Differentiable.{0, 0, 0} ℂ fun (s : ℂ) => ConjectureD.Analytic.complexPointSeed E J s z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_complexPointSeed_joint

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L194)

```lean
∀ (J : ℤ) (z : UpperHalfPlane),
  Differentiable.{0, 0, 0} ℂ fun (p : Prod.{0, 0} ℂ ℂ) =>
    ConjectureD.Analytic.complexPointSeed p.1 J p.2 z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_higherKernel

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L194)

```lean
∀ (j J : ℤ),
  Differentiable.{0, 0, 0} ℂ fun (p : Prod.{0, 0} ℂ ℂ) =>
    ConjectureD.Analytic.higherKernel j J p.1 p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_higherKernelTerm_comp

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L205)

```lean
∀ (j J : ℤ) (f g : ℂ → ℂ),
  Differentiable.{0, 0, 0} ℂ f →
    Differentiable.{0, 0, 0} ℂ g →
      ∀ (n : ℕ),
        Differentiable.{0, 0, 0} ℂ fun (z : ℂ) =>
          ConjectureD.Analytic.higherKernelTerm j J (f z) (g z) n
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_higherKernelTerm_joint

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L179)

```lean
∀ (j J : ℤ) (n : ℕ),
  Differentiable.{0, 0, 0} ℂ fun (p : Prod.{0, 0} ℂ ℂ) =>
    ConjectureD.Analytic.higherKernelTerm j J p.1 p.2 n
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_higherKernel_comp

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L212)

```lean
∀ (j J : ℤ) (f g : ℂ → ℂ),
  Differentiable.{0, 0, 0} ℂ f →
    Differentiable.{0, 0, 0} ℂ g →
      Differentiable.{0, 0, 0} ℂ fun (z : ℂ) => ConjectureD.Analytic.higherKernel j J (f z) (g z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_horizontalLatticeXi

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L66)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y),
  Differentiable.{0, 0, 0} ℂ (ConjectureD.Analytic.horizontalLatticeXi hy)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_horizontalThetaFEPair_Λ₀

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L208)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y),
  Differentiable.{0, 0, 0} ℂ (WeakFEPair.Λ₀.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.differentiable_spectralXi

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L38)

```lean
Differentiable.{0, 0, 0} ℂ ConjectureD.Analytic.spectralXi
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.divisorFintype

[definition declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L101)

```lean
(c : ℕ) → [NeZero.{0} c] → Fintype.{0} (Subtype.{1} fun (d : ℕ) => Dvd.dvd.{0} d c)
```

Definition:

```lean
fun (c : ℕ) [NeZero.{0} c] =>
  Fintype.ofEquiv.{0, 0} (↥c.divisors)
    (Equiv.subtypeEquivRight.{1} (ConjectureD.Analytic.divisorFintype._proof_1 c))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.divisorNeZero

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L106)

```lean
∀ {c : ℕ} [NeZero.{0} c] (d : Subtype.{1} fun (d : ℕ) => Dvd.dvd.{0} d c), NeZero.{0} ↑d
```

Transitive axioms: `propext`.

## ConjectureD.Analytic.divisorQuotientNeZero

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L109)

```lean
∀ {c : ℕ} [NeZero.{0} c] (d : Subtype.{1} fun (d : ℕ) => Dvd.dvd.{0} d c),
  NeZero.{0} (HDiv.hDiv.{0, 0, 0} c ↑d)
```

Transitive axioms: `propext`.

## ConjectureD.Analytic.divisorUnitEquiv

[definition declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L86)

```lean
(c : ℕ) → [NeZero.{0} c] → Equiv.{1, 1} (ConjectureD.Analytic.DivisorUnit c) (ZMod c)
```

Definition:

```lean
fun (c : ℕ) [NeZero.{0} c] =>
  Equiv.ofBijective.{1, 1} (ConjectureD.Analytic.divisorUnitResidue c)
    (ConjectureD.Analytic.divisorUnitEquiv._proof_1 c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.divisorUnitEquiv_apply

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L91)

```lean
∀ (c : ℕ) [inst : NeZero.{0} c] (p : ConjectureD.Analytic.DivisorUnit c),
  Eq.{1} ((ConjectureD.Analytic.divisorUnitEquiv c) p)
    ↑(HMul.hMul.{0, 0, 0} (↑(Sigma.fst.{0, 0} p)) (↑(Sigma.snd.{0, 0} p)).val)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.divisorUnitEquiv_symm_divisor

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L94)

```lean
∀ {c : ℕ} [inst : NeZero.{0} c] (x : ZMod c),
  Eq.{1} (↑(Sigma.fst.{0, 0} ((Equiv.symm.{1, 1} (ConjectureD.Analytic.divisorUnitEquiv c)) x)))
    (x.val.gcd c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.divisorUnitResidue

[definition declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L19)

```lean
(c : ℕ) → ConjectureD.Analytic.DivisorUnit c → ZMod c
```

Definition:

```lean
fun (c : ℕ) (p : ConjectureD.Analytic.DivisorUnit c) =>
  ↑(HMul.hMul.{0, 0, 0} (↑(Sigma.fst.{0, 0} p)) (↑(Sigma.snd.{0, 0} p)).val)
```

Transitive axioms: `propext`, `Quot.sound`.

## ConjectureD.Analytic.divisorUnitResidue_gcd

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L42)

```lean
∀ {c : ℕ} [NeZero.{0} c] (p : ConjectureD.Analytic.DivisorUnit c),
  Eq.{1} ((ConjectureD.Analytic.divisorUnitResidue c p).val.gcd c) ↑(Sigma.fst.{0, 0} p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.divisorUnitResidue_injective

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L49)

```lean
∀ {c : ℕ} [NeZero.{0} c], Function.Injective.{1, 1} (ConjectureD.Analytic.divisorUnitResidue c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.divisorUnitResidue_surjective

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L66)

```lean
∀ {c : ℕ} [NeZero.{0} c], Function.Surjective.{1, 1} (ConjectureD.Analytic.divisorUnitResidue c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.divisorUnitResidue_val

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L31)

```lean
∀ {c : ℕ} [NeZero.{0} c] (p : ConjectureD.Analytic.DivisorUnit c),
  Eq.{1} (ConjectureD.Analytic.divisorUnitResidue c p).val
    (HMul.hMul.{0, 0, 0} (↑(Sigma.fst.{0, 0} p)) (↑(Sigma.snd.{0, 0} p)).val)
```

Transitive axioms: `propext`, `Quot.sound`.

## ConjectureD.Analytic.divisorUnit_divisor_pos

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L23)

```lean
∀ {c : ℕ} [NeZero.{0} c] (d : Subtype.{1} fun (d : ℕ) => Dvd.dvd.{0} d c), LT.lt.{0} 0 ↑d
```

Transitive axioms: `propext`.

## ConjectureD.Analytic.divisorUnit_quotient_pos

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L26)

```lean
∀ {c : ℕ} [NeZero.{0} c] (d : Subtype.{1} fun (d : ℕ) => Dvd.dvd.{0} d c),
  LT.lt.{0} 0 (HDiv.hDiv.{0, 0, 0} c ↑d)
```

Transitive axioms: `propext`.

## ConjectureD.Analytic.divisor_linear_congruence_iff

[theorem declaration](../../ConjectureD/Analytic/SelbergCongruence.lean#L48)

```lean
∀ (d q : ℕ) [NeZero.{0} d] [NeZero.{0} q] (m : ℤ) (b : ZMod q) (y : ZMod (HMul.hMul.{0, 0, 0} d q)),
  Eq.{1} (HAdd.hAdd.{0, 0, 0} (↑m) (HMul.hMul.{0, 0, 0} (↑(HMul.hMul.{0, 0, 0} d b.val)) y)) 0 ↔
    Dvd.dvd.{0} (↑d) m ∧
      Eq.{1}
        (HAdd.hAdd.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} m ↑d))
          (HMul.hMul.{0, 0, 0} b ((ConjectureD.Analytic.residueReduction d q) y)))
        0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.dualWeight_memLp

[theorem declaration](../../ConjectureD/Analytic/WeightedMoment.lean#L57)

```lean
∀ (j : ℤ) {u : ℝ → ℝ},
  Measurable.{0, 0} u →
    MeasureTheory.Integrable.{0, 0}
        (fun (E : ℝ) =>
          HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (u E) 2)
            (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
        (ConjectureD.Analytic.referenceMeasure j) →
      MeasureTheory.MemLp.{0, 0}
        (fun (E : ℝ) => HDiv.hDiv.{0, 0, 0} (u E) (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 2))
        2 (ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eLpNorm_energyCompactification_error

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L128)

```lean
∀ {a : ℝ} (ha : LE.le.{0} 0 a) {μ : MeasureTheory.Measure.{0} ↑(Set.Ioi.{0} a)} {p : ENNReal}
  (f : ↑(Set.Ioi.{0} a) → ℂ) (g : ↑(Set.Icc.{0} 0 1) → ℂ),
  Eq.{1}
    (MeasureTheory.eLpNorm.{0, 0}
      (fun (E : ↑(Set.Ioi.{0} a)) =>
        HSub.hSub.{0, 0, 0} (f E) (g (ConjectureD.Analytic.energyExpMap ha E)))
      p μ)
    (MeasureTheory.eLpNorm.{0, 0}
      (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.energyCompactification ha f) g) p
      (MeasureTheory.Measure.map.{0, 0} (ConjectureD.Analytic.energyExpMap ha) μ))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eLpNorm_lowBand_zeroExtension_le

[theorem declaration](../../ConjectureD/Analytic/LowBandWeight.lean#L35)

```lean
∀ (j : ℤ) (B : ℝ) {f : ℝ → ℂ},
  MeasureTheory.AEStronglyMeasurable.{0, 0} f
      (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
        (Set.Ioo.{0} (abs.{0} ↑j) B)) →
    LE.le.{0}
      (MeasureTheory.eLpNorm.{0, 0} (Set.indicator.{0, 0} (Set.Ioo.{0} (abs.{0} ↑j) B) f) 2
        (ConjectureD.Analytic.energySpaceMeasure j))
      (HMul.hMul.{0, 0, 0}
        (ENNReal.ofReal (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 (abs.{0} B)) 2))
        (MeasureTheory.eLpNorm.{0, 0} f 2
          (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
            (Set.Ioo.{0} (abs.{0} ↑j) B))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eLpNorm_lowBand_zeroExtension_toReal_le

[theorem declaration](../../ConjectureD/Analytic/LowBandForm.lean#L90)

```lean
∀ (j : ℤ) (B : ℝ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2
      (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
        (Set.Ioo.{0} (abs.{0} ↑j) B)) →
    LE.le.{0}
      (MeasureTheory.eLpNorm.{0, 0} (Set.indicator.{0, 0} (Set.Ioo.{0} (abs.{0} ↑j) B) f) 2
          (ConjectureD.Analytic.energySpaceMeasure j)).toReal
      (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 (abs.{0} B)) 2)
        (MeasureTheory.eLpNorm.{0, 0} f 2
            (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
              (Set.Ioo.{0} (abs.{0} ↑j) B))).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eLpNorm_mul_eq_withDensity_sq

[theorem declaration](../../ConjectureD/Analytic/LaplaceWeight.lean#L31)

```lean
∀ {α : Type u_1} [inst : MeasurableSpace.{u_1} α] (μ : MeasureTheory.Measure.{u_1} α) {q f : α → ℂ},
  Measurable.{u_1, 0} q →
    MeasureTheory.AEStronglyMeasurable.{u_1, 0} f μ →
      Eq.{1} (MeasureTheory.eLpNorm.{u_1, 0} (fun (x : α) => HMul.hMul.{0, 0, 0} (q x) (f x)) 2 μ)
        (MeasureTheory.eLpNorm.{u_1, 0} f 2
          (MeasureTheory.Measure.withDensity.{u_1} μ fun (x : α) =>
            HPow.hPow.{0, 0, 0} (ENorm.enorm.{0} (q x)) 2))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eLpNorm_referenceMeasure_le_energySpace

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L36)

```lean
∀ (j : ℤ) (f : ℝ → ℂ),
  LE.le.{0} (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.referenceMeasure j))
    (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eLpNorm_referenceMeasure_toReal_le

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L40)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    LE.le.{0} (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.referenceMeasure j)).toReal
      (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eLpNorm_subtype_eq_of_ae_support

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L196)

```lean
∀ {α : Type u_1} [inst : MeasurableSpace.{u_1} α] {s : Set.{u_1} α},
  MeasurableSet.{u_1} s →
    ∀ {μ : MeasureTheory.Measure.{u_1} α},
      (∀ᵐ (x : α) ∂μ, Membership.mem.{u_1, u_1} s x) →
        ∀ {p : ENNReal} (f : α → ℂ),
          Eq.{1}
            (MeasureTheory.eLpNorm.{u_1, 0} (fun (x : ↑s) => f ↑x) p
              (MeasureTheory.Measure.comap.{u_1, u_1} Subtype.val.{u_1 + 1} μ))
            (MeasureTheory.eLpNorm.{u_1, 0} f p μ)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eight_sqrt_mul_le_vacuum_exponent

[theorem declaration](../../ConjectureD/Analytic/SpinRadical.lean#L61)

```lean
∀ {a e j : ℝ},
  LE.le.{0} 100 a →
    LE.le.{0} (abs.{0} j) e →
      LE.le.{0} (HMul.hMul.{0, 0, 0} 8 √(HMul.hMul.{0, 0, 0} a e))
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (19 / 20) Real.pi)
            (HAdd.hAdd.{0, 0, 0} √a √(HSub.hSub.{0, 0, 0} a 2)))
          (HAdd.hAdd.{0, 0, 0} √(HAdd.hAdd.{0, 0, 0} e j) √(HSub.hSub.{0, 0, 0} e j)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energyCompactification

[definition declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L110)

```lean
{a : ℝ} → LE.le.{0} 0 a → (↑(Set.Ioi.{0} a) → ℂ) → ↑(Set.Icc.{0} 0 1) → ℂ
```

Definition:

```lean
fun {a : ℝ} (ha : LE.le.{0} 0 a) (f : ↑(Set.Ioi.{0} a) → ℂ) =>
  Function.extend.{1, 1, 1} (ConjectureD.Analytic.energyExpMap ha) f fun (x : ↑(Set.Icc.{0} 0 1)) =>
    0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energyCompactification_comp_energyExpMap

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L118)

```lean
∀ {a : ℝ} (ha : LE.le.{0} 0 a) (f : ↑(Set.Ioi.{0} a) → ℂ),
  Eq.{1}
    (Function.comp.{1, 1, 1} (ConjectureD.Analytic.energyCompactification ha f)
      (ConjectureD.Analytic.energyExpMap ha))
    f
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energyCompactification_energyExpMap

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L114)

```lean
∀ {a : ℝ} (ha : LE.le.{0} 0 a) (f : ↑(Set.Ioi.{0} a) → ℂ) (E : ↑(Set.Ioi.{0} a)),
  Eq.{1} (ConjectureD.Analytic.energyCompactification ha f (ConjectureD.Analytic.energyExpMap ha E))
    (f E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energyExpMap

[definition declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L80)

```lean
{a : ℝ} → LE.le.{0} 0 a → ↑(Set.Ioi.{0} a) → ↑(Set.Icc.{0} 0 1)
```

Definition:

```lean
fun {a : ℝ} (ha : LE.le.{0} 0 a) (E : ↑(Set.Ioi.{0} a)) =>
  Subtype.mk.{1} (Real.exp (Neg.neg.{0} ↑E)) (ConjectureD.Analytic.energyExpMap._proof_1 ha E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energySpaceMeasure

[definition declaration](../../ConjectureD/Analytic/LaplaceWeight.lean#L49)

```lean
ℤ → MeasureTheory.Measure.{0} ℝ
```

Definition:

```lean
fun (j : ℤ) =>
  MeasureTheory.Measure.withDensity.{0} (ConjectureD.Analytic.referenceMeasure j) fun (E : ℝ) =>
    ENNReal.ofReal (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energySpaceMeasure_eLpNorm_eq

[theorem declaration](../../ConjectureD/Analytic/LowBandWeight.lean#L18)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.AEStronglyMeasurable.{0, 0} f (ConjectureD.Analytic.referenceMeasure j) →
    Eq.{1} (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j))
      (MeasureTheory.eLpNorm.{0, 0}
        (fun (E : ℝ) =>
          HMul.hMul.{0, 0, 0} (↑(HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 2)) (f E))
        2 (ConjectureD.Analytic.referenceMeasure j))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energySpaceMeasure_regularized

[theorem declaration](../../ConjectureD/Analytic/LaplaceWeight.lean#L53)

```lean
∀ (j : ℤ),
  Eq.{1}
    (MeasureTheory.Measure.withDensity.{0} (ConjectureD.Analytic.energySpaceMeasure j)
      fun (E : ℝ) =>
      HPow.hPow.{0, 0, 0} (ENorm.enorm.{0} ↑(ConjectureD.Analytic.laplaceRegularizer E)) 2)
    (ConjectureD.Analytic.laplaceReferenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energy_dual_integrable_referenceMeasure

[theorem declaration](../../ConjectureD/Analytic/ReferenceDualMoment.lean#L130)

```lean
∀ (j : ℤ),
  MeasureTheory.Integrable.{0, 0}
    (fun (E : ℝ) => HDiv.hDiv.{0, 0, 0} E (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
    (ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energy_dual_reference_integrable

[theorem declaration](../../ConjectureD/Analytic/ReferenceDualMoment.lean#L84)

```lean
∀ (j : ℤ),
  MeasureTheory.IntegrableOn.{0, 0}
    (fun (E : ℝ) =>
      HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} E (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
        (ConjectureD.Analytic.referenceDensity j E))
    (Set.Ioi.{0} (abs.{0} ↑j)) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energy_dual_tail_integrable

[theorem declaration](../../ConjectureD/Analytic/ReferenceDualMoment.lean#L27)

```lean
∀ (j : ℤ),
  MeasureTheory.IntegrableOn.{0, 0}
    (fun (E : ℝ) =>
      HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} E (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
        (ConjectureD.Analytic.referenceDensity j E))
    (Set.Ioi.{0} (HAdd.hAdd.{0, 0, 0} (abs.{0} ↑j) 1)) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energy_eLpNorm_toReal_le_add

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L84)

```lean
∀ (j : ℤ) {f g : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.MemLp.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure j) →
      LE.le.{0}
        (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal
        (HAdd.hAdd.{0, 0, 0}
          (MeasureTheory.eLpNorm.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal
          (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} f g) 2
              (ConjectureD.Analytic.energySpaceMeasure j)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energy_eLpNorm_toReal_sub_abs_le

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L74)

```lean
∀ (j : ℤ) {f g : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.MemLp.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure j) →
      LE.le.{0}
        (abs.{0}
          (HSub.hSub.{0, 0, 0}
            (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal
            (MeasureTheory.eLpNorm.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal))
        (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} f g) 2
            (ConjectureD.Analytic.energySpaceMeasure j)).toReal
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energy_eLpNorm_toReal_tendsto

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L124)

```lean
∀ (j : ℤ) {F : ℕ → ℝ → ℂ} {f : ℝ → ℂ},
  (∀ (n : ℕ), MeasureTheory.MemLp.{0, 0} (F n) 2 (ConjectureD.Analytic.energySpaceMeasure j)) →
    MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
      Filter.Tendsto.{0, 0}
          (fun (n : ℕ) =>
            (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} (F n) f) 2
                (ConjectureD.Analytic.energySpaceMeasure j)).toReal)
          Filter.atTop.{0} (nhds.{0} 0) →
        Filter.Tendsto.{0, 0}
          (fun (n : ℕ) =>
            (MeasureTheory.eLpNorm.{0, 0} (F n) 2
                (ConjectureD.Analytic.energySpaceMeasure j)).toReal)
          Filter.atTop.{0}
          (nhds.{0}
            (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energy_integral_norm_sq

[theorem declaration](../../ConjectureD/Analytic/WeightedMoment.lean#L29)

```lean
∀ (j : ℤ) (f : ℝ → ℂ),
  Eq.{1}
    (∫ (E : ℝ),
      HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E)) 2 ∂ConjectureD.Analytic.energySpaceMeasure j)
    (∫ (E : ℝ),
      HPow.hPow.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 2)
          (Norm.norm.{0} (f E)))
        2 ∂ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.energy_sqrt_integral_eq_eLpNorm

[theorem declaration](../../ConjectureD/Analytic/WeightedMoment.lean#L130)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    Eq.{1}
      (√(∫ (E : ℝ),
          HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E)) 2 ∂ConjectureD.Analytic.energySpaceMeasure j))
      (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.etaInvariantDenominator

[definition declaration](../../ConjectureD/Analytic/Eta.lean#L76)

```lean
UpperHalfPlane → ℝ
```

Definition:

```lean
fun (z : UpperHalfPlane) =>
  HMul.hMul.{0, 0, 0} (√z.im) (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta ↑z)) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.etaInvariantDenominator_S

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L84)

```lean
∀ (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.etaInvariantDenominator (HSMul.hSMul.{0, 0, 0} ModularGroup.S z))
    (ConjectureD.Analytic.etaInvariantDenominator z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.etaInvariantDenominator_T

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L93)

```lean
∀ (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.etaInvariantDenominator (HSMul.hSMul.{0, 0, 0} ModularGroup.T z))
    (ConjectureD.Analytic.etaInvariantDenominator z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.etaInvariantDenominator_pos

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L80)

```lean
∀ (z : UpperHalfPlane), LT.lt.{0} 0 (ConjectureD.Analytic.etaInvariantDenominator z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eta_add_one

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L18)

```lean
∀ (z : ℂ),
  Eq.{1} (ModularForm.eta (HAdd.hAdd.{0, 0, 0} z 1))
    (HMul.hMul.{0, 0, 0}
      (Complex.exp (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑Real.pi) Complex.I) 12))
      (ModularForm.eta z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eta_ne_zero

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L32)

```lean
∀ (z : UpperHalfPlane), Ne.{1} (ModularForm.eta ↑z) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eta_neg_inv

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L36)

```lean
∀ (z : UpperHalfPlane),
  Eq.{1} (ModularForm.eta (HDiv.hDiv.{0, 0, 0} (-1) ↑z))
    (HMul.hMul.{0, 0, 0} (Inv.inv.{0} Complex.I.sqrt)
      (HMul.hMul.{0, 0, 0} (↑z).sqrt (ModularForm.eta ↑z)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eta_norm_sq_S

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L62)

```lean
∀ (z : UpperHalfPlane),
  Eq.{1}
    (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta ↑(HSMul.hSMul.{0, 0, 0} ModularGroup.S z)))
      2)
    (HMul.hMul.{0, 0, 0} (Norm.norm.{0} ↑z)
      (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta ↑z)) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eta_norm_sq_T

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L69)

```lean
∀ (z : UpperHalfPlane),
  Eq.{1}
    (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta ↑(HSMul.hSMul.{0, 0, 0} ModularGroup.T z)))
      2)
    (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta ↑z)) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eta_norm_sq_add_one

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L46)

```lean
∀ (z : ℂ),
  Eq.{1} (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta (HAdd.hAdd.{0, 0, 0} z 1))) 2)
    (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta z)) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eta_norm_sq_neg_inv

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L55)

```lean
∀ (z : UpperHalfPlane),
  Eq.{1} (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta (HDiv.hDiv.{0, 0, 0} (-1) ↑z))) 2)
    (HMul.hMul.{0, 0, 0} (Norm.norm.{0} ↑z)
      (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta ↑z)) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eta_norm_sq_pos

[theorem declaration](../../ConjectureD/Analytic/Eta.lean#L42)

```lean
∀ (z : UpperHalfPlane), LT.lt.{0} 0 (HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ModularForm.eta ↑z)) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.eval_polynomialOfRealImag

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L147)

```lean
∀ (p q : Polynomial.{0} ℝ) (t : ℝ),
  Eq.{1} (Polynomial.eval.{0} (↑t) (ConjectureD.Analytic.polynomialOfRealImag p q))
    (HAdd.hAdd.{0, 0, 0} (↑(Polynomial.eval.{0} t p))
      (HMul.hMul.{0, 0, 0} Complex.I ↑(Polynomial.eval.{0} t q)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_complexPolynomialOn_near

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L26)

```lean
∀ (f : ContinuousMap.{0, 0} ↑(Set.Icc.{0} 0 1) ℂ) {ε : ℝ},
  LT.lt.{0} 0 ε →
    ∃ (p : Polynomial.{0} ℝ) (q : Polynomial.{0} ℝ),
      LT.lt.{0}
        (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.complexPolynomialOn p q) f)) ε
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_continuedScalarSeed_compact_linear

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L116)

```lean
∀ {K : Set.{0} UpperHalfPlane},
  IsCompact.{0} K →
    ∃ (C : ℝ),
      LT.lt.{0} 0 C ∧
        ∀ (z : UpperHalfPlane),
          Membership.mem.{0, 0} K z →
            ∀ (E : ℝ),
              LE.le.{0} 0 E →
                LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.continuedScalarSeed (↑E) z))
                  (HMul.hMul.{0, 0, 0} C E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_cusp_height_compact_majorant

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L339)

```lean
∀ {K : Set.{0} UpperHalfPlane},
  IsCompact.{0} K →
    ∀ {t : ℝ},
      LT.lt.{0} 1 t →
        ∃ (M : ℝ),
          LT.lt.{0} 0 M ∧
            ∃ (u : ConjectureD.Analytic.CuspCoset → ℝ),
              Summable.{0, 0} u ∧
                (∀ (q : ConjectureD.Analytic.CuspCoset), LE.le.{0} 0 (u q)) ∧
                  ∀ (q : ConjectureD.Analytic.CuspCoset) (z : UpperHalfPlane),
                    Membership.mem.{0, 0} K z →
                      LE.le.{0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im M ∧
                        LE.le.{0}
                          (HPow.hPow.{0, 0, 0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im t)
                          (u q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_finite_laplaceTest_eLpNorm_sub_lt

[theorem declaration](../../ConjectureD/Analytic/LaplaceWeight.lean#L132)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    ∀ {ε : ℝ},
      LT.lt.{0} 0 ε →
        ∃ (n : ℕ) (c : Fin n → ℂ),
          MeasureTheory.MemLp.{0, 0}
              (fun (E : ℝ) =>
                ∑ k : Fin n, HMul.hMul.{0, 0, 0} (c k) ↑(ConjectureD.Analytic.laplaceTest (↑k) E))
              2 (ConjectureD.Analytic.energySpaceMeasure j) ∧
            LT.lt.{0}
              (MeasureTheory.eLpNorm.{0, 0}
                (fun (E : ℝ) =>
                  HSub.hSub.{0, 0, 0} (f E)
                    (∑ k : Fin n,
                      HMul.hMul.{0, 0, 0} (c k) ↑(ConjectureD.Analytic.laplaceTest (↑k) E)))
                2 (ConjectureD.Analytic.energySpaceMeasure j))
              (ENNReal.ofReal ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_finite_spin_laplace_approximation

[theorem declaration](../../ConjectureD/Analytic/FiniteLaplaceDensity.lean#L30)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (f : ι → ℝ → ℂ),
  (∀ (i : ι), MeasureTheory.MemLp.{0, 0} (f i) 2 (ConjectureD.Analytic.energySpaceMeasure (j i))) →
    ∀ {ε : ℝ},
      LT.lt.{0} 0 ε →
        ∃ (n : ι → ℕ) (c : (i : ι) → Fin (n i) → ℂ),
          (∀ (i : ι),
              MeasureTheory.MemLp.{0, 0} (ConjectureD.Analytic.finiteLaplaceSum (c i)) 2
                  (ConjectureD.Analytic.energySpaceMeasure (j i)) ∧
                MeasureTheory.MemLp.{0, 0}
                    (fun (E : ℝ) =>
                      HSub.hSub.{0, 0, 0} (f i E) (ConjectureD.Analytic.finiteLaplaceSum (c i) E))
                    2 (ConjectureD.Analytic.energySpaceMeasure (j i)) ∧
                  LT.lt.{0}
                    (MeasureTheory.eLpNorm.{0, 0}
                      (fun (E : ℝ) =>
                        HSub.hSub.{0, 0, 0} (f i E) (ConjectureD.Analytic.finiteLaplaceSum (c i) E))
                      2 (ConjectureD.Analytic.energySpaceMeasure (j i)))
                    Top.top.{0}) ∧
            LT.lt.{0}
                (∑ i : ι,
                  (MeasureTheory.eLpNorm.{0, 0}
                      (fun (E : ℝ) =>
                        HSub.hSub.{0, 0, 0} (f i E) (ConjectureD.Analytic.finiteLaplaceSum (c i) E))
                      2 (ConjectureD.Analytic.energySpaceMeasure (j i))).toReal)
                ε ∧
              ∀ (i : ι), Eq.{1} (ConjectureD.Analytic.finiteLaplaceSum (c i) 0) 0
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_finite_spin_laplace_sequence

[theorem declaration](../../ConjectureD/Analytic/PositiveCompression.lean#L57)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (f : ι → ℝ → ℂ),
  (∀ (i : ι), MeasureTheory.MemLp.{0, 0} (f i) 2 (ConjectureD.Analytic.energySpaceMeasure (j i))) →
    ∃ (m : ℕ → ι → ℕ) (c : (n : ℕ) → (i : ι) → Fin (m n i) → ℂ),
      (∀ (n : ℕ) (i : ι),
          MeasureTheory.MemLp.{0, 0} (ConjectureD.Analytic.finiteLaplaceSum (c n i)) 2
            (ConjectureD.Analytic.energySpaceMeasure (j i))) ∧
        Filter.Tendsto.{0, 0}
            (fun (n : ℕ) =>
              ∑ i : ι,
                (MeasureTheory.eLpNorm.{0, 0}
                    (HSub.hSub.{0, 0, 0} (f i) (ConjectureD.Analytic.finiteLaplaceSum (c n i))) 2
                    (ConjectureD.Analytic.energySpaceMeasure (j i))).toReal)
            Filter.atTop.{0} (nhds.{0} 0) ∧
          ∀ (i : ι),
            Filter.Tendsto.{0, 0}
              (fun (n : ℕ) =>
                (MeasureTheory.eLpNorm.{0, 0}
                    (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.finiteLaplaceSum (c n i)) (f i)) 2
                    (ConjectureD.Analytic.energySpaceMeasure (j i))).toReal)
              Filter.atTop.{0} (nhds.{0} 0)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_higherKernelMajorant_on_compact

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L69)

```lean
∀ (j J : ℤ) {K : Set.{0} (Prod.{0, 0} ℂ ℂ)},
  IsCompact.{0} K →
    ∃ (B : ℝ),
      LE.le.{0} 0 B ∧
        ∀ (n : ℕ) (p : Prod.{0, 0} ℂ ℂ),
          Membership.mem.{0, 0} K p →
            LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J p.1 p.2 n))
              (ConjectureD.Analytic.higherKernelMajorant B n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_horizontal_latticeEnergy_coordinate_lower

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L74)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y),
  ∃ (c : ℝ),
    LT.lt.{0} 0 c ∧
      ∀ (x : ℝ),
        Membership.mem.{0, 0} (Set.Icc.{0} 0 1) x →
          ∀ (v : Fin 2 → ℤ),
            LE.le.{0}
              (HMul.hMul.{0, 0, 0} c
                (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑(v 0)) 2)
                  (HPow.hPow.{0, 0, 0} (↑(v 1)) 2)))
              (ConjectureD.Analytic.latticeEnergy { coe := { re := x, im := y }, coe_im_pos := hy }
                v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_laplacePolynomial_eLpNorm_sub_lt

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L155)

```lean
∀ {a : ℝ},
  LE.le.{0} 0 a →
    ∀ (μ : MeasureTheory.Measure.{0} ↑(Set.Ioi.{0} a)) [MeasureTheory.IsFiniteMeasure.{0} μ]
      {f : ↑(Set.Ioi.{0} a) → ℂ},
      MeasureTheory.MemLp.{0, 0} f 2 μ →
        ∀ {ε : ℝ},
          LT.lt.{0} 0 ε →
            ∃ (p : Polynomial.{0} ℂ),
              MeasureTheory.MemLp.{0, 0}
                  (fun (E : ↑(Set.Ioi.{0} a)) =>
                    Polynomial.eval.{0} (↑(Real.exp (Neg.neg.{0} ↑E))) p)
                  2 μ ∧
                LT.lt.{0}
                  (MeasureTheory.eLpNorm.{0, 0}
                    (fun (E : ↑(Set.Ioi.{0} a)) =>
                      HSub.hSub.{0, 0, 0} (f E)
                        (Polynomial.eval.{0} (↑(Real.exp (Neg.neg.{0} ↑E))) p))
                    2 μ)
                  (ENNReal.ofReal ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_laplacePolynomial_eLpNorm_sub_lt_of_ae_above

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L205)

```lean
∀ {a : ℝ},
  LE.le.{0} 0 a →
    ∀ (μ : MeasureTheory.Measure.{0} ℝ) [MeasureTheory.IsFiniteMeasure.{0} μ],
      (∀ᵐ (E : ℝ) ∂μ, LT.lt.{0} a E) →
        ∀ {f : ℝ → ℂ},
          MeasureTheory.MemLp.{0, 0} f 2 μ →
            ∀ {ε : ℝ},
              LT.lt.{0} 0 ε →
                ∃ (p : Polynomial.{0} ℂ),
                  MeasureTheory.MemLp.{0, 0}
                      (fun (E : ℝ) => Polynomial.eval.{0} (↑(Real.exp (Neg.neg.{0} E))) p) 2 μ ∧
                    LT.lt.{0}
                      (MeasureTheory.eLpNorm.{0, 0}
                        (fun (E : ℝ) =>
                          HSub.hSub.{0, 0, 0} (f E)
                            (Polynomial.eval.{0} (↑(Real.exp (Neg.neg.{0} E))) p))
                        2 μ)
                      (ENNReal.ofReal ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_laplacePolynomial_reference_eLpNorm_sub_lt

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L220)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.laplaceReferenceMeasure j) →
    ∀ {ε : ℝ},
      LT.lt.{0} 0 ε →
        ∃ (p : Polynomial.{0} ℂ),
          MeasureTheory.MemLp.{0, 0}
              (fun (E : ℝ) => Polynomial.eval.{0} (↑(Real.exp (Neg.neg.{0} E))) p) 2
              (ConjectureD.Analytic.laplaceReferenceMeasure j) ∧
            LT.lt.{0}
              (MeasureTheory.eLpNorm.{0, 0}
                (fun (E : ℝ) =>
                  HSub.hSub.{0, 0, 0} (f E) (Polynomial.eval.{0} (↑(Real.exp (Neg.neg.{0} E))) p))
                2 (ConjectureD.Analytic.laplaceReferenceMeasure j))
              (ENNReal.ofReal ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_poincareEnergyDifference_compact_linear

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L731)

```lean
∀ {K : Set.{0} UpperHalfPlane},
  IsCompact.{0} K →
    ∀ {s : ℝ},
      LT.lt.{0} 0 s →
        ∃ (C : ℝ),
          LT.lt.{0} 0 C ∧
            ∀ (J : ℤ) (z : UpperHalfPlane),
              Membership.mem.{0, 0} K z →
                ∀ (E : ℝ),
                  LE.le.{0} 0 E →
                    LE.le.{0}
                      (Norm.norm.{0} (ConjectureD.Analytic.poincareEnergyDifference E J s z))
                      (HMul.hMul.{0, 0, 0} C E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_poincareEnergyDifference_compact_lipschitz

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L713)

```lean
∀ {K : Set.{0} UpperHalfPlane},
  IsCompact.{0} K →
    ∀ {s : ℝ},
      LT.lt.{0} 0 s →
        ∃ (C : ℝ),
          LT.lt.{0} 0 C ∧
            ∀ (J : ℤ) (z : UpperHalfPlane),
              Membership.mem.{0, 0} K z →
                ∀ (E F : ℝ),
                  LE.le.{0} 0 E →
                    LE.le.{0} 0 F →
                      LE.le.{0}
                        (Norm.norm.{0}
                          (HSub.hSub.{0, 0, 0}
                            (ConjectureD.Analytic.poincareEnergyDifference E J s z)
                            (ConjectureD.Analytic.poincareEnergyDifference F J s z)))
                        (HMul.hMul.{0, 0, 0} C (abs.{0} (HSub.hSub.{0, 0, 0} E F)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_poincareParameter_bounds

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L285)

```lean
∀ {K : Set.{0} (Prod.{0, 0} ℂ ℂ)},
  IsCompact.{0} K →
    K ⊆ ConjectureD.Analytic.poincareParameterDomain →
      ∃ (a : ℝ) (b : ℝ) (B : ℝ),
        LT.lt.{0} 0 a ∧
          LT.lt.{0} 0 b ∧
            LE.le.{0} 0 B ∧
              ∀ (p : Prod.{0, 0} ℂ ℂ),
                Membership.mem.{0, 0} K p →
                  LE.le.{0} a p.2.re ∧ LE.le.{0} p.2.re b ∧ LE.le.{0} (Norm.norm.{0} p.1) B
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_polynomial_eLpNorm_sub_lt

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L67)

```lean
∀ (μ : MeasureTheory.Measure.{0} ↑(Set.Icc.{0} 0 1)) [MeasureTheory.IsFiniteMeasure.{0} μ]
  {f : ↑(Set.Icc.{0} 0 1) → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 μ →
    ∀ {ε : ℝ},
      LT.lt.{0} 0 ε →
        ∃ (p : Polynomial.{0} ℝ) (q : Polynomial.{0} ℝ),
          LT.lt.{0}
            (MeasureTheory.eLpNorm.{0, 0}
              (HSub.hSub.{0, 0, 0} f ⇑(ConjectureD.Analytic.complexPolynomialOn p q)) 2 μ)
            (ENNReal.ofReal ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exists_regularized_laplacePolynomial_eLpNorm_sub_lt

[theorem declaration](../../ConjectureD/Analytic/LaplaceWeight.lean#L100)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    ∀ {ε : ℝ},
      LT.lt.{0} 0 ε →
        ∃ (p : Polynomial.{0} ℂ),
          MeasureTheory.MemLp.{0, 0}
              (fun (E : ℝ) =>
                HMul.hMul.{0, 0, 0} (↑(ConjectureD.Analytic.laplaceRegularizer E))
                  (Polynomial.eval.{0} (↑(Real.exp (Neg.neg.{0} E))) p))
              2 (ConjectureD.Analytic.energySpaceMeasure j) ∧
            LT.lt.{0}
              (MeasureTheory.eLpNorm.{0, 0}
                (fun (E : ℝ) =>
                  HSub.hSub.{0, 0, 0} (f E)
                    (HMul.hMul.{0, 0, 0} (↑(ConjectureD.Analytic.laplaceRegularizer E))
                      (Polynomial.eval.{0} (↑(Real.exp (Neg.neg.{0} E))) p)))
                2 (ConjectureD.Analytic.energySpaceMeasure j))
              (ENNReal.ofReal ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.exp_neg_mul_le_gap_factor

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L142)

```lean
∀ {q c t : ℝ},
  LE.le.{0} 0 c →
    LE.le.{0} c q →
      LE.le.{0} 2 t →
        LE.le.{0} (Real.exp (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) q) t))
          (HMul.hMul.{0, 0, 0}
            (Real.exp
              (HDiv.hDiv.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) c) t) 2))
            (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) q)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.fd_ae_eq_fdo

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L81)

```lean
ModularGroup.fd =ᵐ[MeasureTheory.MeasureSpace.volume.{0}] ModularGroup.fdo
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.fd_subset_cuspStrip

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L41)

```lean
ModularGroup.fd ⊆ ConjectureD.Analytic.cuspStrip (1 / 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.fdo_nonempty

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L116)

```lean
Set.Nonempty.{0} ModularGroup.fdo
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.finiteLaplaceSum

[definition declaration](../../ConjectureD/Analytic/FiniteLaplaceDensity.lean#L16)

```lean
{n : ℕ} → (Fin n → ℂ) → ℝ → ℂ
```

Definition:

```lean
fun {n : ℕ} (c : Fin n → ℂ) (E : ℝ) =>
  ∑ k : Fin n, HMul.hMul.{0, 0, 0} (c k) ↑(ConjectureD.Analytic.laplaceTest (↑k) E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.finiteLaplaceSum_continuous

[theorem declaration](../../ConjectureD/Analytic/FiniteLaplaceDensity.lean#L25)

```lean
∀ {n : ℕ} (c : Fin n → ℂ), Continuous.{0, 0} (ConjectureD.Analytic.finiteLaplaceSum c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.finiteLaplaceSum_zero

[theorem declaration](../../ConjectureD/Analytic/FiniteLaplaceDensity.lean#L20)

```lean
∀ {n : ℕ} (c : Fin n → ℂ), Eq.{1} (ConjectureD.Analytic.finiteLaplaceSum c 0) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.fixedDisk_continuousOn_real

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L275)

```lean
∀ {F : ℂ → ℂ},
  DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} 0 16384) →
    ContinuousOn.{0, 0} (fun (x : ℝ) => F ↑x) (Set.Icc.{0} 0 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.fixedDisk_observation_intervalIntegrable

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L287)

```lean
∀ {F : ℂ → ℂ},
  DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} 0 16384) →
    IntervalIntegrable.{0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (Norm.norm.{0} (F ↑x)) 2)
      MeasureTheory.MeasureSpace.volume.{0} √2 √3
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.fourierHeightFeature

[definition declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L58)

```lean
{H : Type u_1} →
  [inst : AddCommGroup.{u_1} H] →
    [_root_.Module.{0, u_1} ℂ H] → (UpperHalfPlane → H) → ℤ → ℕ → ↑(Set.Icc.{0} 0 1) → H
```

Universe parameters: `u_1`.

Definition:

```lean
fun {H : Type u_1} [AddCommGroup.{u_1} H] [_root_.Module.{0, u_1} ℂ H] (φ : UpperHalfPlane → H)
    (j : ℤ) (k : ℕ) (x : ↑(Set.Icc.{0} 0 1)) =>
  HSMul.hSMul.{0, u_1, u_1} (ConjectureD.Analytic.horizontalPhase j ↑x)
    (HSub.hSub.{u_1, u_1, u_1}
      (HSMul.hSMul.{0, u_1, u_1} (ConjectureD.Analytic.laplaceHeightWeight k)
        (φ (ConjectureD.Analytic.laplacePoint k ↑x)))
      (HSMul.hSMul.{0, u_1, u_1}
        (ConjectureD.Analytic.laplaceHeightWeight (HAdd.hAdd.{0, 0, 0} k 1))
        (φ (ConjectureD.Analytic.laplacePoint (HAdd.hAdd.{0, 0, 0} k 1) ↑x))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.gaussian_tsum_sub_one

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L198)

```lean
∀ {ι : Type u_1} (e : ι) {q : ι → ℝ},
  Eq.{1} (q e) 0 →
    ∀ {t : ℝ},
      (Summable.{0, u_1} fun (i : ι) =>
          Real.exp (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i)) t)) →
        Eq.{1}
          (HSub.hSub.{0, 0, 0}
            (∑' (i : ι),
              Real.exp (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i)) t))
            1)
          (∑' (i : Subtype.{u_1 + 1} fun (i : ι) => Ne.{u_1 + 1} i e),
            Real.exp (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q ↑i)) t))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasDerivAt_cuspLift

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinateDeriv.lean#L27)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] {u : ℝ → E}
  {u' : E} {y : ℝ},
  LT.lt.{0} 0 y →
    HasDerivAt.{0, u_1} u u' (Real.log y) →
      HasDerivAt.{0, u_1} (ConjectureD.Analytic.cuspLift.{u_1} u)
        (HSMul.hSMul.{0, u_1, u_1} (Inv.inv.{0} √y)
          (HAdd.hAdd.{u_1, u_1, u_1} u' (HSMul.hSMul.{0, u_1, u_1} (1 / 2) (u (Real.log y)))))
        y
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasDerivAt_cuspLift_deriv_formula

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinateDeriv.lean#L42)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] {u : ℝ → E}
  {u' u'' : E} {y : ℝ},
  LT.lt.{0} 0 y →
    HasDerivAt.{0, u_1} u u' (Real.log y) →
      HasDerivAt.{0, u_1} (deriv.{0, u_1} u) u'' (Real.log y) →
        HasDerivAt.{0, u_1}
          (fun (y : ℝ) =>
            HSMul.hSMul.{0, u_1, u_1} (Inv.inv.{0} √y)
              (HAdd.hAdd.{u_1, u_1, u_1} (deriv.{0, u_1} u (Real.log y))
                (HSMul.hSMul.{0, u_1, u_1} (1 / 2) (u (Real.log y)))))
          (HSMul.hSMul.{0, u_1, u_1} (Inv.inv.{0} (HMul.hMul.{0, 0, 0} y √y))
            (HSub.hSub.{u_1, u_1, u_1} u'' (HSMul.hSMul.{0, u_1, u_1} (1 / 4) (u (Real.log y)))))
          y
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasMellin_congr_Ioi

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierAverage.lean#L79)

```lean
∀ {f g : ℝ → ℂ} {s v : ℂ},
  HasMellin.{0} f s v → Set.EqOn.{0, 0} f g (Set.Ioi.{0} 0) → HasMellin.{0} g s v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasMellin_evenKernel_zero

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierMellin.lean#L29)

```lean
∀ {s : ℂ},
  LT.lt.{0} (1 / 2) s.re →
    HasMellin.{0} (fun (t : ℝ) => HSub.hSub.{0, 0, 0} (↑(HurwitzZeta.evenKernel 0 t)) 1) s
      (HMul.hMul.{0, 0, 0} 2 (completedRiemannZeta (HMul.hMul.{0, 0, 0} 2 s)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasMellin_evenKernel_zero_scaled

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierMellin.lean#L46)

```lean
∀ {a : ℝ},
  LT.lt.{0} 0 a →
    ∀ {s : ℂ},
      LT.lt.{0} (1 / 2) s.re →
        HasMellin.{0}
          (fun (t : ℝ) =>
            HSub.hSub.{0, 0, 0} (↑(HurwitzZeta.evenKernel 0 (HMul.hMul.{0, 0, 0} a t))) 1)
          s
          (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑a) (Neg.neg.{0} s))
            (HMul.hMul.{0, 0, 0} 2 (completedRiemannZeta (HMul.hMul.{0, 0, 0} 2 s))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasMellin_scalarThetaAverage

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierMellin.lean#L76)

```lean
∀ {y : ℝ},
  LT.lt.{0} 0 y →
    ∀ {s : ℂ},
      LT.lt.{0} 1 s.re →
        HasMellin.{0}
          (fun (t : ℝ) => HSub.hSub.{0, 0, 0} (↑(ConjectureD.Analytic.scalarThetaAverage y t)) 1) s
          (HMul.hMul.{0, 0, 0} 2
            (HAdd.hAdd.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑y) s)
                (completedRiemannZeta (HMul.hMul.{0, 0, 0} 2 s)))
              (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑y) (HSub.hSub.{0, 0, 0} 1 s))
                (completedRiemannZeta (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 s) 1)))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasSum_completedLatticeEisenstein

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L135)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    HasSum.{0, 0}
      (fun (v : Fin 2 → ℤ) =>
        HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑Real.pi) (Neg.neg.{0} s)) (Complex.Gamma s))
          (ConjectureD.Analytic.latticeDirichletTerm z s v))
      (HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.completedLatticeEisenstein z s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasSum_complexPoincareEnergyDifference

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L508)

```lean
∀ (E : ℂ) (J : ℤ) {s : ℂ},
  LT.lt.{0} 0 s.re →
    ∀ (z : UpperHalfPlane),
      HasSum.{0, 0} (ConjectureD.Analytic.complexPoincareDifferenceTerm E J s z)
        (ConjectureD.Analytic.complexPoincareEnergyDifference E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasSum_complexPoincareTerm

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L387)

```lean
∀ (E : ℂ) (J : ℤ) {s : ℂ},
  LT.lt.{0} 1 s.re →
    ∀ (z : UpperHalfPlane),
      HasSum.{0, 0} (ConjectureD.Analytic.complexPoincareTerm E J s z)
        (ConjectureD.Analytic.complexPoincareSeries E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasSum_complex_evenKernel_zero

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierMellin.lean#L24)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    HasSum.{0, 0}
      (fun (n : ℤ) =>
        ↑(Real.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) t)
              (HPow.hPow.{0, 0, 0} (↑n) 2))))
      ↑(HurwitzZeta.evenKernel 0 t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasSum_evenKernel_zero

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierMellin.lean#L17)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    HasSum.{0, 0}
      (fun (n : ℤ) =>
        Real.exp
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) t)
            (HPow.hPow.{0, 0, 0} (↑n) 2)))
      (HurwitzZeta.evenKernel 0 t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasSum_latticeDirichletSeries

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L168)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    HasSum.{0, 0}
      (fun (v : Subtype.{1} fun (v : Fin 2 → ℤ) => Ne.{1} v 0) =>
        ConjectureD.Analytic.latticeDirichletTerm z s ↑v)
      (ConjectureD.Analytic.latticeDirichletSeries z s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasSum_latticeDirichletTerm_two_zeta_mul_poincare

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L203)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    HasSum.{0, 0}
      (fun (v : Subtype.{1} fun (v : Fin 2 → ℤ) => Ne.{1} v 0) =>
        ConjectureD.Analytic.latticeDirichletTerm z s ↑v)
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 (riemannZeta (HMul.hMul.{0, 0, 0} 2 s)))
        (ConjectureD.Analytic.complexPoincareSeries 0 0 s z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasSum_latticeTheta_sub_one

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L111)

```lean
∀ (z : UpperHalfPlane) {t : ℝ},
  LT.lt.{0} 0 t →
    HasSum.{0, 0}
      (fun (v : Fin 2 → ℤ) =>
        ite.{1} (Eq.{1} (ConjectureD.Analytic.latticeEnergy z v) 0) 0
          ↑(Real.exp
              (HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (ConjectureD.Analytic.latticeEnergy z v))
                t)))
      (HSub.hSub.{0, 0, 0} (↑(ConjectureD.Analytic.latticeTheta z t)) 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasSum_poincareEnergyDifference

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L406)

```lean
∀ (E : ℝ) (J : ℤ) {s : ℝ},
  LT.lt.{0} 0 s →
    ∀ (z : UpperHalfPlane),
      HasSum.{0, 0}
        (fun (q : ConjectureD.Analytic.CuspCoset) =>
          HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.poincareTerm E J s z q)
            (ConjectureD.Analytic.poincareTerm 0 J s z q))
        (ConjectureD.Analytic.poincareEnergyDifference E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.hasSum_poincareTerm

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L324)

```lean
∀ (E : ℝ) (J : ℤ) {s : ℝ},
  LT.lt.{0} 1 s →
    ∀ (z : UpperHalfPlane),
      HasSum.{0, 0} (ConjectureD.Analytic.poincareTerm E J s z)
        (ConjectureD.Analytic.poincareSeries E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel

[definition declaration](../../ConjectureD/Analytic/Kloosterman.lean#L95)

```lean
ℤ → ℤ → ℂ → ℂ → ℂ
```

Definition:

```lean
fun (j J : ℤ) (e E : ℂ) =>
  HMul.hMul.{0, 0, 0} 2 (∑' (n : ℕ), ConjectureD.Analytic.higherKernelTerm j J e E n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelArgMinus

[definition declaration](../../ConjectureD/Analytic/Kloosterman.lean#L85)

```lean
ℤ → ℤ → ℂ → ℂ → ℂ
```

Definition:

```lean
fun (j J : ℤ) (e E : ℂ) =>
  HMul.hMul.{0, 0, 0}
    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 (HPow.hPow.{0, 0, 0} (↑Real.pi) 2))
      (HSub.hSub.{0, 0, 0} E ↑J))
    (HSub.hSub.{0, 0, 0} e ↑j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelArgPlus

[definition declaration](../../ConjectureD/Analytic/Kloosterman.lean#L81)

```lean
ℤ → ℤ → ℂ → ℂ → ℂ
```

Definition:

```lean
fun (j J : ℤ) (e E : ℂ) =>
  HMul.hMul.{0, 0, 0}
    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 (HPow.hPow.{0, 0, 0} (↑Real.pi) 2))
      (HAdd.hAdd.{0, 0, 0} E ↑J))
    (HAdd.hAdd.{0, 0, 0} e ↑j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelMajorant

[definition declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L23)

```lean
ℝ → ℕ → ℝ
```

Definition:

```lean
fun (B : ℝ) (n : ℕ) =>
  HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} B (Real.exp B))
    (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelPairing_sub_norm_le

[theorem declaration](../../ConjectureD/Analytic/KernelFormContinuity.lean#L72)

```lean
∀ (j J : ℤ) {f₁ f₂ g₁ g₂ : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f₁ 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.MemLp.{0, 0} f₂ 2 (ConjectureD.Analytic.energySpaceMeasure j) →
      MeasureTheory.MemLp.{0, 0} g₁ 2 (ConjectureD.Analytic.energySpaceMeasure J) →
        MeasureTheory.MemLp.{0, 0} g₂ 2 (ConjectureD.Analytic.energySpaceMeasure J) →
          LE.le.{0}
            (Norm.norm.{0}
              (HSub.hSub.{0, 0, 0}
                (ConjectureD.Analytic.weakKernelPairing j J
                  (fun (p : Prod.{0, 0} ℝ ℝ) => ConjectureD.Analytic.higherKernel j J ↑p.1 ↑p.2) f₁
                  g₁)
                (ConjectureD.Analytic.weakKernelPairing j J
                  (fun (p : Prod.{0, 0} ℝ ℝ) => ConjectureD.Analytic.higherKernel j J ↑p.1 ↑p.2) f₂
                  g₂)))
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} Real.pi 2))
                (ConjectureD.Analytic.weakKernelMomentConstant j J))
              (HAdd.hAdd.{0, 0, 0}
                (HMul.hMul.{0, 0, 0}
                  (MeasureTheory.eLpNorm.{0, 0} f₁ 2
                      (ConjectureD.Analytic.energySpaceMeasure j)).toReal
                  (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} g₁ g₂) 2
                      (ConjectureD.Analytic.energySpaceMeasure J)).toReal)
                (HMul.hMul.{0, 0, 0}
                  (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} f₁ f₂) 2
                      (ConjectureD.Analytic.energySpaceMeasure j)).toReal
                  (MeasureTheory.eLpNorm.{0, 0} g₂ 2
                      (ConjectureD.Analytic.energySpaceMeasure J)).toReal)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelTerm

[definition declaration](../../ConjectureD/Analytic/Kloosterman.lean#L89)

```lean
ℤ → ℤ → ℂ → ℂ → ℕ → ℂ
```

Definition:

```lean
fun (j J : ℤ) (e E : ℂ) (n : ℕ) =>
  HMul.hMul.{0, 0, 0}
    (HDiv.hDiv.{0, 0, 0} (ConjectureD.Analytic.kloostermanSum j J n) ↑(HAdd.hAdd.{0, 0, 0} n 1))
    (HSub.hSub.{0, 0, 0}
      (HMul.hMul.{0, 0, 0}
        (ConjectureD.Analytic.cosRoot
          (HDiv.hDiv.{0, 0, 0} (ConjectureD.Analytic.higherKernelArgPlus j J e E)
            (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2)))
        (ConjectureD.Analytic.cosRoot
          (HDiv.hDiv.{0, 0, 0} (ConjectureD.Analytic.higherKernelArgMinus j J e E)
            (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2))))
      1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelTerm_negative

[theorem declaration](../../ConjectureD/Analytic/NegativeSeedBound.lean#L33)

```lean
∀ (j J : ℤ) (e E : ℝ),
  LE.le.{0} (abs.{0} ↑j) e →
    LE.le.{0} 0 (Neg.neg.{0} (HAdd.hAdd.{0, 0, 0} E ↑J)) →
      LE.le.{0} 0 (Neg.neg.{0} (HSub.hSub.{0, 0, 0} E ↑J)) →
        ∀ (n : ℕ),
          Eq.{1} (ConjectureD.Analytic.higherKernelTerm j J (↑e) (↑E) n)
            (HMul.hMul.{0, 0, 0}
              (HDiv.hDiv.{0, 0, 0} (ConjectureD.Analytic.kloostermanSum j J n)
                ↑(HAdd.hAdd.{0, 0, 0} n 1))
              (HSub.hSub.{0, 0, 0}
                (HMul.hMul.{0, 0, 0}
                  ↑(Real.cosh
                      (HDiv.hDiv.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                          √(HMul.hMul.{0, 0, 0} (Neg.neg.{0} (HAdd.hAdd.{0, 0, 0} E ↑J))
                              (HAdd.hAdd.{0, 0, 0} e ↑j)))
                        ↑(HAdd.hAdd.{0, 0, 0} n 1)))
                  ↑(Real.cosh
                      (HDiv.hDiv.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                          √(HMul.hMul.{0, 0, 0} (Neg.neg.{0} (HSub.hSub.{0, 0, 0} E ↑J))
                              (HSub.hSub.{0, 0, 0} e ↑j)))
                        ↑(HAdd.hAdd.{0, 0, 0} n 1))))
                1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelTerm_normal_on_bounded

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L89)

```lean
∀ (j J : ℤ) {K : Set.{0} (Prod.{0, 0} ℂ ℂ)},
  Bornology.IsBounded.{0} K →
    ∃ (u : ℕ → ℝ),
      Summable.{0, 0} u ∧
        ∀ (n : ℕ) (p : Prod.{0, 0} ℂ ℂ),
          Membership.mem.{0, 0} K p →
            LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J p.1 p.2 n)) (u n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelTerm_normal_on_compact

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L81)

```lean
∀ (j J : ℤ) {K : Set.{0} (Prod.{0, 0} ℂ ℂ)},
  IsCompact.{0} K →
    ∃ (u : ℕ → ℝ),
      Summable.{0, 0} u ∧
        ∀ (n : ℕ) (p : Prod.{0, 0} ℂ ℂ),
          Membership.mem.{0, 0} K p →
            LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J p.1 p.2 n)) (u n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelTerm_physical

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L123)

```lean
∀ (j J : ℤ) (e E : ℝ),
  LE.le.{0} (abs.{0} ↑j) e →
    LE.le.{0} (abs.{0} ↑J) E →
      ∀ (n : ℕ),
        Eq.{1} (ConjectureD.Analytic.higherKernelTerm j J (↑e) (↑E) n)
          (HMul.hMul.{0, 0, 0}
            (HDiv.hDiv.{0, 0, 0} (ConjectureD.Analytic.kloostermanSum j J n)
              ↑(HAdd.hAdd.{0, 0, 0} n 1))
            (HSub.hSub.{0, 0, 0}
              (HMul.hMul.{0, 0, 0}
                ↑(Real.cos
                    √(HDiv.hDiv.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0}
                          (HMul.hMul.{0, 0, 0}
                            (HMul.hMul.{0, 0, 0} 4 (HPow.hPow.{0, 0, 0} Real.pi 2))
                            (HAdd.hAdd.{0, 0, 0} E ↑J))
                          (HAdd.hAdd.{0, 0, 0} e ↑j))
                        (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2)))
                ↑(Real.cos
                    √(HDiv.hDiv.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0}
                          (HMul.hMul.{0, 0, 0}
                            (HMul.hMul.{0, 0, 0} 4 (HPow.hPow.{0, 0, 0} Real.pi 2))
                            (HSub.hSub.{0, 0, 0} E ↑J))
                          (HSub.hSub.{0, 0, 0} e ↑j))
                        (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2))))
              1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelTerm_scalar_input_zero

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L149)

```lean
∀ (j : ℤ) (e : ℂ) (n : ℕ), Eq.{1} (ConjectureD.Analytic.higherKernelTerm j 0 e 0 n) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelTerm_scalar_output_zero

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L157)

```lean
∀ (J : ℤ) (E : ℂ) (n : ℕ), Eq.{1} (ConjectureD.Analytic.higherKernelTerm 0 J 0 E n) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernelTerm_zero

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L117)

```lean
∀ (j J : ℤ) (e E : ℂ),
  Eq.{1} (ConjectureD.Analytic.higherKernelTerm j J e E 0)
    (HSub.hSub.{0, 0, 0}
      (HMul.hMul.{0, 0, 0}
        (ConjectureD.Analytic.cosRoot (ConjectureD.Analytic.higherKernelArgPlus j J e E))
        (ConjectureD.Analytic.cosRoot (ConjectureD.Analytic.higherKernelArgMinus j J e E)))
      1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_ae_weak_bound

[theorem declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L151)

```lean
∀ (j J : ℤ),
  ∀ᵐ (p :
    Prod.{0, 0} ℝ
      ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
      (ConjectureD.Analytic.referenceMeasure J),
    LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernel j J ↑p.1 ↑p.2))
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} Real.pi 2))
        (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
          (HMul.hMul.{0, 0, 0} √p.1 √p.2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_analyticAt_input

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L219)

```lean
∀ (j J : ℤ) (e E : ℂ), AnalyticAt.{0, 0, 0} ℂ (ConjectureD.Analytic.higherKernel j J e) E
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_analyticAt_output

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L225)

```lean
∀ (j J : ℤ) (e E : ℂ),
  AnalyticAt.{0, 0, 0} ℂ (fun (z : ℂ) => ConjectureD.Analytic.higherKernel j J z E) e
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_comp_tendstoLocallyUniformly_deriv

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L231)

```lean
∀ (j J : ℤ) (f g : ℂ → ℂ),
  Differentiable.{0, 0, 0} ℂ f →
    Differentiable.{0, 0, 0} ℂ g →
      TendstoLocallyUniformly.{0, 0, 0}
        (fun (N : ℕ) =>
          deriv.{0, 0} fun (z : ℂ) =>
            ∑ n ∈ Finset.range N,
              HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.higherKernelTerm j J (f z) (g z) n))
        (deriv.{0, 0} fun (z : ℂ) => ConjectureD.Analytic.higherKernel j J (f z) (g z))
        Filter.atTop.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_hasSum

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L112)

```lean
∀ (j J : ℤ) (e E : ℂ),
  HasSum.{0, 0}
    (fun (n : ℕ) => HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.higherKernelTerm j J e E n))
    (ConjectureD.Analytic.higherKernel j J e E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_integrable_and_norm_bound

[theorem declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L165)

```lean
∀ (j J : ℤ) {f g : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.MemLp.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure J) →
      MeasureTheory.Integrable.{0, 0}
          (ConjectureD.Analytic.weakKernelIntegrand
            (fun (p : Prod.{0, 0} ℝ ℝ) => ConjectureD.Analytic.higherKernel j J ↑p.1 ↑p.2) f g)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J)) ∧
        LE.le.{0}
          (Norm.norm.{0}
            (ConjectureD.Analytic.weakKernelPairing j J
              (fun (p : Prod.{0, 0} ℝ ℝ) => ConjectureD.Analytic.higherKernel j J ↑p.1 ↑p.2) f g))
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} Real.pi 2))
                (ConjectureD.Analytic.weakKernelMomentConstant j J))
              (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal)
            (MeasureTheory.eLpNorm.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure J)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_real_aestronglyMeasurable

[theorem declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L144)

```lean
∀ (j J : ℤ),
  MeasureTheory.AEStronglyMeasurable.{0, 0}
    (fun (p : Prod.{0, 0} ℝ ℝ) => ConjectureD.Analytic.higherKernel j J ↑p.1 ↑p.2)
    (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
      (ConjectureD.Analytic.referenceMeasure J))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_scalar_input_zero

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L153)

```lean
∀ (j : ℤ) (e : ℂ), Eq.{1} (ConjectureD.Analytic.higherKernel j 0 e 0) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_scalar_output_zero

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L161)

```lean
∀ (J : ℤ) (E : ℂ), Eq.{1} (ConjectureD.Analytic.higherKernel 0 J 0 E) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_tendstoLocallyUniformly

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L122)

```lean
∀ (j J : ℤ),
  TendstoLocallyUniformly.{0, 0, 0}
    (fun (N : ℕ) (p : Prod.{0, 0} ℂ ℂ) =>
      ∑ n ∈ Finset.range N,
        HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.higherKernelTerm j J p.1 p.2 n))
    (fun (p : Prod.{0, 0} ℂ ℂ) => ConjectureD.Analytic.higherKernel j J p.1 p.2) Filter.atTop.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.higherKernel_tendstoUniformlyOn_compact

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L108)

```lean
∀ (j J : ℤ) {K : Set.{0} (Prod.{0, 0} ℂ ℂ)},
  IsCompact.{0} K →
    TendstoUniformlyOn.{0, 0, 0}
      (fun (N : ℕ) (p : Prod.{0, 0} ℂ ℂ) =>
        ∑ n ∈ Finset.range N,
          HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.higherKernelTerm j J p.1 p.2 n))
      (fun (p : Prod.{0, 0} ℂ ℂ) => ConjectureD.Analytic.higherKernel j J p.1 p.2) Filter.atTop.{0}
      K
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierAverage.lean#L24)

```lean
ContinuousLinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℂ)
  (ContinuousMap.{0, 0} ↑ConjectureD.Analytic.HorizontalInterval ℂ) ℂ
```

Definition:

```lean
LinearMap.mkContinuous.{0, 0, 0, 0}
  (LinearMap.mk.{0, 0, 0, 0}
    (AddHom.mk.{0, 0}
      (fun (f : ContinuousMap.{0, 0} ↑ConjectureD.Analytic.HorizontalInterval ℂ) =>
        ∫ (x : ℝ) in 0..1,
          f (Set.projIcc.{0} 0 1 ConjectureD.Analytic.horizontalAverage._proof_4 x))
      ConjectureD.Analytic.horizontalAverage._proof_5)
    ConjectureD.Analytic.horizontalAverage._proof_6)
  1 ConjectureD.Analytic.horizontalAverage._proof_7
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_apply

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierAverage.lean#L42)

```lean
∀ (f : ContinuousMap.{0, 0} ↑ConjectureD.Analytic.HorizontalInterval ℂ),
  Eq.{1} (ConjectureD.Analytic.horizontalAverage f)
    (∫ (x : ℝ) in 0..1, f (Set.projIcc.{0} 0 1 zero_le_one.{0} x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_completion_eq

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L50)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (s : ℂ),
  Eq.{1}
    (ConjectureD.Analytic.horizontalAverage
      (WeakFEPair.Λ.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) s))
    (HSub.hSub.{0, 0, 0}
      (HSub.hSub.{0, 0, 0}
        (ConjectureD.Analytic.horizontalAverage
          (WeakFEPair.Λ₀.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) s))
        (HDiv.hDiv.{0, 0, 0} 1 s))
      (HDiv.hDiv.{0, 0, 0} 1 (HSub.hSub.{0, 0, 0} 1 s)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_const

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierAverage.lean#L45)

```lean
∀ (c : ℂ),
  Eq.{1}
    (ConjectureD.Analytic.horizontalAverage
      (ContinuousMap.const.{0, 0} (↑ConjectureD.Analytic.HorizontalInterval) c))
    c
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_deriv_scalarHorizontalMap

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L106)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 →
      Eq.{1}
        (ConjectureD.Analytic.horizontalAverage
          (deriv.{0, 0} (ConjectureD.Analytic.scalarHorizontalMap hy) s))
        (∫ (x : ℝ) in 0..1,
          deriv.{0, 0}
            (ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy)) s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_eq_intervalIntegral

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierAverage.lean#L53)

```lean
∀ (f : ContinuousMap.{0, 0} ↑ConjectureD.Analytic.HorizontalInterval ℂ) (g : ℝ → ℂ),
  (∀ (x : ↑ConjectureD.Analytic.HorizontalInterval), Eq.{1} (f x) (g ↑x)) →
    Eq.{1} (ConjectureD.Analytic.horizontalAverage f) (∫ (x : ℝ) in 0..1, g x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_hasMellin

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierAverage.lean#L65)

```lean
∀ {f : ℝ → ContinuousMap.{0, 0} ↑ConjectureD.Analytic.HorizontalInterval ℂ} {s : ℂ}
  {v : ContinuousMap.{0, 0} ↑ConjectureD.Analytic.HorizontalInterval ℂ},
  HasMellin.{0} f s v →
    HasMellin.{0} (fun (t : ℝ) => ConjectureD.Analytic.horizontalAverage (f t)) s
      (ConjectureD.Analytic.horizontalAverage v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_horizontalTheta

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L28)

```lean
∀ {y t : ℝ} (hy : LT.lt.{0} 0 y),
  LT.lt.{0} 0 t →
    Eq.{1} (ConjectureD.Analytic.horizontalAverage (ConjectureD.Analytic.horizontalTheta hy t))
      ↑(ConjectureD.Analytic.scalarThetaAverage y t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_mellinCompletion

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L36)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Eq.{1}
      (ConjectureD.Analytic.horizontalAverage
        (WeakFEPair.Λ.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) s))
      (HMul.hMul.{0, 0, 0} 2
        (HAdd.hAdd.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑y) s)
            (completedRiemannZeta (HMul.hMul.{0, 0, 0} 2 s)))
          (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑y) (HSub.hSub.{0, 0, 0} 1 s))
            (completedRiemannZeta (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 s) 1)))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_normalized_completion

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L125)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  Ne.{1} s 0 →
    Ne.{1} s 1 →
      Ne.{1} (ConjectureD.Analytic.spectralXi (HMul.hMul.{0, 0, 0} 2 s)) 0 →
        Eq.{1}
          (HMul.hMul.{0, 0, 0}
            (HDiv.hDiv.{0, 0, 0}
              (ConjectureD.Analytic.spectralZetaReciprocal (HMul.hMul.{0, 0, 0} 2 s)) 2)
            (ConjectureD.Analytic.horizontalAverage
              (WeakFEPair.Λ.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) s)))
          (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑y) s)
            (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.spectralScattering s)
              (HPow.hPow.{0, 0, 0} (↑y) (HSub.hSub.{0, 0, 0} 1 s))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_one

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierAverage.lean#L49)

```lean
Eq.{1} (ConjectureD.Analytic.horizontalAverage 1) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalAverage_scalarHorizontalMap

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L40)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (s : ℂ),
  Eq.{1} (ConjectureD.Analytic.horizontalAverage (ConjectureD.Analytic.scalarHorizontalMap hy s))
    (∫ (x : ℝ) in 0..1,
      ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy) s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalFourierPhase

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L125)

```lean
ℤ → ℝ → ℂ
```

Definition:

```lean
fun (j : ℤ) (x : ℝ) =>
  Complex.exp
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) ↑Real.pi) Complex.I) ↑x)
      ↑j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalFourierPhase_zero

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L137)

```lean
∀ (x : ℝ), Eq.{1} (ConjectureD.Analytic.horizontalFourierPhase 0 x) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalLatticeConstant

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L18)

```lean
(y : ℝ) → LT.lt.{0} 0 y → ℝ
```

Definition:

```lean
fun (y : ℝ) (hy : LT.lt.{0} 0 y) =>
  HDiv.hDiv.{0, 0, 0}
    (HDiv.hDiv.{0, 0, 0}
      (HPow.hPow.{0, 0, 0} (EisensteinSeries.r { coe := { re := 1, im := y }, coe_im_pos := hy }) 2)
      y)
    2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalLatticeConstant_pos

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L22)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y), LT.lt.{0} 0 (ConjectureD.Analytic.horizontalLatticeConstant y hy)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalLatticeEnergy

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L26)

```lean
(y : ℝ) → LT.lt.{0} 0 y → (Fin 2 → ℤ) → ℝ
```

Definition:

```lean
fun (y : ℝ) (hy : LT.lt.{0} 0 y) (v : Fin 2 → ℤ) =>
  HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.horizontalLatticeConstant y hy)
    (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑(v 0)) 2) (HPow.hPow.{0, 0, 0} (↑(v 1)) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalLatticeEnergy_gap

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L52)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y) {v : Fin 2 → ℤ},
  Ne.{1} v 0 →
    LE.le.{0} (ConjectureD.Analytic.horizontalLatticeConstant y hy)
      (ConjectureD.Analytic.horizontalLatticeEnergy y hy v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalLatticeEnergy_le

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L58)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y) {x : ℝ},
  Membership.mem.{0, 0} (Set.Icc.{0} 0 1) x →
    ∀ (v : Fin 2 → ℤ),
      LE.le.{0} (ConjectureD.Analytic.horizontalLatticeEnergy y hy v)
        (ConjectureD.Analytic.latticeEnergy { coe := { re := x, im := y }, coe_im_pos := hy } v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalLatticeEnergy_nonneg

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L33)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y) (v : Fin 2 → ℤ),
  LE.le.{0} 0 (ConjectureD.Analytic.horizontalLatticeEnergy y hy v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalLatticeEnergy_zero

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L30)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y), Eq.{1} (ConjectureD.Analytic.horizontalLatticeEnergy y hy 0) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalLatticeXi

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L24)

```lean
{y : ℝ} → LT.lt.{0} 0 y → ℂ → ℂ
```

Definition:

```lean
fun {y : ℝ} (hy : LT.lt.{0} 0 y) (s : ℂ) =>
  HAdd.hAdd.{0, 0, 0}
    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} s (HSub.hSub.{0, 0, 0} s 1))
      (ConjectureD.Analytic.horizontalAverage
        (WeakFEPair.Λ₀.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) s)))
    1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalLatticeXi_eq_completion

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L57)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  Ne.{1} s 0 →
    Ne.{1} s 1 →
      Eq.{1} (ConjectureD.Analytic.horizontalLatticeXi hy s)
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} s (HSub.hSub.{0, 0, 0} s 1))
          (ConjectureD.Analytic.horizontalAverage
            (WeakFEPair.Λ.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) s)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalLatticeXi_identity

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L91)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (s : ℂ),
  Eq.{1}
    (HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 s) 1)
      (ConjectureD.Analytic.horizontalLatticeXi hy s))
    (HAdd.hAdd.{0, 0, 0}
      (HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} s 1) (HPow.hPow.{0, 0, 0} (↑y) s))
        (ConjectureD.Analytic.spectralXi (HMul.hMul.{0, 0, 0} 2 s)))
      (HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} s (HPow.hPow.{0, 0, 0} (↑y) (HSub.hSub.{0, 0, 0} 1 s)))
        (ConjectureD.Analytic.spectralXi (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 s) 1))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalPhase

[definition declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L22)

```lean
ℤ → ℝ → ℂ
```

Definition:

```lean
fun (j : ℤ) (x : ℝ) =>
  Complex.exp
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} (↑j) (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I))
      ↑x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalPhase_neg_mul

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L36)

```lean
∀ (j J : ℤ) (x : ℝ),
  Eq.{1}
    (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.horizontalPhase (Neg.neg.{0} j) x)
      (ConjectureD.Analytic.horizontalPhase J x))
    (ConjectureD.Analytic.horizontalPhase (HSub.hSub.{0, 0, 0} J j) x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalPoint

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L23)

```lean
ℝ → {y : ℝ} → LT.lt.{0} 0 y → UpperHalfPlane
```

Definition:

```lean
fun (x : ℝ) {y : ℝ} (hy : LT.lt.{0} 0 y) => { coe := { re := x, im := y }, coe_im_pos := hy }
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalPoint_im

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L30)

```lean
∀ (x : ℝ) {y : ℝ} (hy : LT.lt.{0} 0 y), Eq.{1} (ConjectureD.Analytic.horizontalPoint x hy).im y
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalPoint_re

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L27)

```lean
∀ (x : ℝ) {y : ℝ} (hy : LT.lt.{0} 0 y), Eq.{1} (ConjectureD.Analytic.horizontalPoint x hy).re x
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalTheta

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L51)

```lean
{y : ℝ} → LT.lt.{0} 0 y → ℝ → ContinuousMap.{0, 0} ↑ConjectureD.Analytic.HorizontalInterval ℂ
```

Definition:

```lean
fun {y : ℝ} (hy : LT.lt.{0} 0 y) (t : ℝ) =>
  ∑' (v : Fin 2 → ℤ), ConjectureD.Analytic.horizontalThetaTerm hy t v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalThetaFEPair

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L148)

```lean
{y : ℝ} →
  LT.lt.{0} 0 y → WeakFEPair.{0} (ContinuousMap.{0, 0} ↑ConjectureD.Analytic.HorizontalInterval ℂ)
```

Definition:

```lean
fun {y : ℝ} (hy : LT.lt.{0} 0 y) =>
  WeakFEPair.mk.{0} (ConjectureD.Analytic.horizontalTheta hy)
    (ConjectureD.Analytic.horizontalTheta hy) 1 1 1 1
    (ConjectureD.Analytic.horizontalThetaFEPair._proof_2 hy)
    (ConjectureD.Analytic.horizontalThetaFEPair._proof_2 hy)
    ConjectureD.Analytic.horizontalThetaFEPair._proof_3
    ConjectureD.Analytic.horizontalThetaFEPair._proof_4
    (ConjectureD.Analytic.horizontalThetaFEPair._proof_5 hy)
    (ConjectureD.Analytic.isBigO_horizontalTheta_sub_one_rpow hy)
    (ConjectureD.Analytic.isBigO_horizontalTheta_sub_one_rpow hy)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalThetaFEPair_f_modif_apply

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L165)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {t : ℝ},
  LT.lt.{0} 0 t →
    ∀ (x : ↑ConjectureD.Analytic.HorizontalInterval),
      Eq.{1} ((WeakFEPair.f_modif.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) t) x)
        (WeakFEPair.f_modif.{0}
          (ConjectureD.Analytic.latticeThetaFEPair (ConjectureD.Analytic.horizontalPoint (↑x) hy))
          t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalThetaFEPair_hasMellin

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L213)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LT.lt.{0} 1 s.re →
    HasMellin.{0} (fun (t : ℝ) => HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.horizontalTheta hy t) 1)
      s (WeakFEPair.Λ.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalThetaFEPair_Λ_analyticAt

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L46)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  Ne.{1} s 0 →
    Ne.{1} s 1 →
      AnalyticAt.{0, 0, 0} ℂ (WeakFEPair.Λ.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy)) s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalThetaFEPair_Λ_apply

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L196)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (s : ℂ) (x : ↑ConjectureD.Analytic.HorizontalInterval),
  Eq.{1} ((WeakFEPair.Λ.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) s) x)
    (HMul.hMul.{0, 0, 0} 2
      (ConjectureD.Analytic.completedLatticeEisenstein
        (ConjectureD.Analytic.horizontalPoint (↑x) hy) s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalThetaFEPair_Λ₀_apply

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L174)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (s : ℂ) (x : ↑ConjectureD.Analytic.HorizontalInterval),
  Eq.{1} ((WeakFEPair.Λ₀.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) s) x)
    (HMul.hMul.{0, 0, 0} 2
      (ConjectureD.Analytic.completedLatticeEisenstein₀
        (ConjectureD.Analytic.horizontalPoint (↑x) hy) s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalThetaTerm

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L23)

```lean
{y : ℝ} →
  LT.lt.{0} 0 y → ℝ → (Fin 2 → ℤ) → ContinuousMap.{0, 0} ↑ConjectureD.Analytic.HorizontalInterval ℂ
```

Definition:

```lean
fun {y : ℝ} (hy : LT.lt.{0} 0 y) (t : ℝ) (v : Fin 2 → ℤ) =>
  ContinuousMap.mk.{0, 0}
    (fun (x : ↑ConjectureD.Analytic.HorizontalInterval) =>
      ↑(ConjectureD.Analytic.latticeThetaTerm { coe := { re := ↑x, im := y }, coe_im_pos := hy } t
          v))
    (ConjectureD.Analytic.horizontalThetaTerm._proof_1 hy t v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalThetaTerm_apply

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L34)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (t : ℝ) (v : Fin 2 → ℤ)
  (x : ↑ConjectureD.Analytic.HorizontalInterval),
  Eq.{1} ((ConjectureD.Analytic.horizontalThetaTerm hy t v) x)
    ↑(ConjectureD.Analytic.latticeThetaTerm { coe := { re := ↑x, im := y }, coe_im_pos := hy } t v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalTheta_apply

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L76)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {t : ℝ},
  LT.lt.{0} 0 t →
    ∀ (x : ↑ConjectureD.Analytic.HorizontalInterval),
      Eq.{1} ((ConjectureD.Analytic.horizontalTheta hy t) x)
        ↑(ConjectureD.Analytic.latticeTheta (ConjectureD.Analytic.horizontalPoint (↑x) hy) t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalTheta_functional_equation

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L140)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {t : ℝ},
  LT.lt.{0} 0 t →
    Eq.{1} (ConjectureD.Analytic.horizontalTheta hy (HDiv.hDiv.{0, 0, 0} 1 t))
      (HSMul.hSMul.{0, 0, 0} (↑t) (ConjectureD.Analytic.horizontalTheta hy t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontalTheta_tendstoUniformlyOn_Ici

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L84)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {a : ℝ},
  LT.lt.{0} 0 a →
    TendstoUniformlyOn.{0, 0, 0}
      (fun (F : Finset.{0} (Fin 2 → ℤ)) (t : ℝ) =>
        ∑ v ∈ F, ConjectureD.Analytic.horizontalThetaTerm hy t v)
      (ConjectureD.Analytic.horizontalTheta hy) Filter.atTop.{0} (Set.Ici.{0} a)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.horizontal_fourier_orthogonality

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L43)

```lean
∀ (j J : ℤ),
  Eq.{1}
    (∫ (x : ℝ) in 0..1,
      HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.horizontalPhase (Neg.neg.{0} j) x)
        (ConjectureD.Analytic.horizontalPhase J x))
    (ite.{1} (Eq.{1} J j) 1 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.identityCuspCoset

[definition declaration](../../ConjectureD/Analytic/Poincare.lean#L40)

```lean
ConjectureD.Analytic.CuspCoset
```

Definition:

```lean
⟦1⟧
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.identityForm_integrable

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L47)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.Integrable.{0, 0} (fun (E : ℝ) => HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E)) 2)
      (ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.identityForm_le_weighted_norm_sq

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L66)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    LE.le.{0}
      (∫ (E : ℝ),
        HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E)) 2 ∂ConjectureD.Analytic.referenceMeasure j)
      (HPow.hPow.{0, 0, 0}
        (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.identityForm_sub_abs_le

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L94)

```lean
∀ (j : ℤ) {f g : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.MemLp.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure j) →
      LE.le.{0}
        (abs.{0}
          (HSub.hSub.{0, 0, 0}
            (∫ (E : ℝ),
              HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E)) 2 ∂ConjectureD.Analytic.referenceMeasure j)
            (∫ (E : ℝ),
              HPow.hPow.{0, 0, 0} (Norm.norm.{0} (g E))
                2 ∂ConjectureD.Analytic.referenceMeasure j)))
        (HMul.hMul.{0, 0, 0}
          (HAdd.hAdd.{0, 0, 0}
            (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal
            (MeasureTheory.eLpNorm.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure j)).toReal)
          (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} f g) 2
              (ConjectureD.Analytic.energySpaceMeasure j)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.identityForm_tendsto

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L138)

```lean
∀ (j : ℤ) {F : ℕ → ℝ → ℂ} {f : ℝ → ℂ},
  (∀ (n : ℕ), MeasureTheory.MemLp.{0, 0} (F n) 2 (ConjectureD.Analytic.energySpaceMeasure j)) →
    MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
      Filter.Tendsto.{0, 0}
          (fun (n : ℕ) =>
            (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} (F n) f) 2
                (ConjectureD.Analytic.energySpaceMeasure j)).toReal)
          Filter.atTop.{0} (nhds.{0} 0) →
        Filter.Tendsto.{0, 0}
          (fun (n : ℕ) =>
            ∫ (E : ℝ),
              HPow.hPow.{0, 0, 0} (Norm.norm.{0} (F n E))
                2 ∂ConjectureD.Analytic.referenceMeasure j)
          Filter.atTop.{0}
          (nhds.{0}
            (∫ (E : ℝ),
              HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E)) 2 ∂ConjectureD.Analytic.referenceMeasure j))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.identityPlusKernelQuadratic

[definition declaration](../../ConjectureD/Analytic/PositiveCompression.lean#L51)

```lean
{ι : Type u_1} → [Fintype.{u_1} ι] → (ι → ℤ) → (ι → ι → Prod.{0, 0} ℝ ℝ → ℂ) → (ι → ℝ → ℂ) → ℝ
```

Universe parameters: `u_1`.

Definition:

```lean
fun {ι : Type u_1} [Fintype.{u_1} ι] (j : ι → ℤ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
    (f : ι → ℝ → ℂ) =>
  HAdd.hAdd.{0, 0, 0}
    (∑ i : ι,
      ∫ (E : ℝ),
        HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f i E)) 2 ∂ConjectureD.Analytic.referenceMeasure (j i))
    (∑ i : ι, ∑ l : ι, (ConjectureD.Analytic.weakKernelPairing (j i) (j l) (K i l) (f i) (f l)).re)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.identityPlusKernelQuadratic_lowBand_zeroExtension

[theorem declaration](../../ConjectureD/Analytic/PositiveCompression.lean#L137)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  (f : ι → ℝ → ℂ),
  Eq.{1}
    (ConjectureD.Analytic.identityPlusKernelQuadratic.{u_1} j K fun (i : ι) =>
      Set.indicator.{0, 0} (Set.Ioo.{0} (abs.{0} ↑(j i)) B) (f i))
    (ConjectureD.Analytic.lowBandIdentityPlusKernelQuadratic.{u_1} j B K f)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.identityPlusKernelQuadratic_nonneg_of_finiteLaplace

[theorem declaration](../../ConjectureD/Analytic/PositiveCompression.lean#L115)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ) {C : ℝ},
  LE.le.{0} 0 C →
    (∀ (i l : ι),
        MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l)))) →
      (∀ (i l : ι),
          ∀ᵐ (p :
            Prod.{0, 0} ℝ
              ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
              (ConjectureD.Analytic.referenceMeasure (j l)),
            LE.le.{0} (Norm.norm.{0} (K i l p))
              (HMul.hMul.{0, 0, 0} C
                (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                  (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        (∀ (m : ι → ℕ) (c : (i : ι) → Fin (m i) → ℂ),
            LE.le.{0} 0
              (ConjectureD.Analytic.identityPlusKernelQuadratic.{u_1} j K fun (i : ι) =>
                ConjectureD.Analytic.finiteLaplaceSum (c i))) →
          ∀ (f : ι → ℝ → ℂ),
            (∀ (i : ι),
                MeasureTheory.MemLp.{0, 0} (f i) 2
                  (ConjectureD.Analytic.energySpaceMeasure (j i))) →
              LE.le.{0} 0 (ConjectureD.Analytic.identityPlusKernelQuadratic.{u_1} j K f)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.identityPlusKernelQuadratic_tendsto

[theorem declaration](../../ConjectureD/Analytic/PositiveCompression.lean#L89)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ) {C : ℝ},
  LE.le.{0} 0 C →
    (∀ (i l : ι),
        MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l)))) →
      (∀ (i l : ι),
          ∀ᵐ (p :
            Prod.{0, 0} ℝ
              ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
              (ConjectureD.Analytic.referenceMeasure (j l)),
            LE.le.{0} (Norm.norm.{0} (K i l p))
              (HMul.hMul.{0, 0, 0} C
                (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                  (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        ∀ {F : ℕ → ι → ℝ → ℂ} {f : ι → ℝ → ℂ},
          (∀ (n : ℕ) (i : ι),
              MeasureTheory.MemLp.{0, 0} (F n i) 2
                (ConjectureD.Analytic.energySpaceMeasure (j i))) →
            (∀ (i : ι),
                MeasureTheory.MemLp.{0, 0} (f i) 2
                  (ConjectureD.Analytic.energySpaceMeasure (j i))) →
              (∀ (i : ι),
                  Filter.Tendsto.{0, 0}
                    (fun (n : ℕ) =>
                      (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} (F n i) (f i)) 2
                          (ConjectureD.Analytic.energySpaceMeasure (j i))).toReal)
                    Filter.atTop.{0} (nhds.{0} 0)) →
                Filter.Tendsto.{0, 0}
                  (fun (n : ℕ) => ConjectureD.Analytic.identityPlusKernelQuadratic.{u_1} j K (F n))
                  Filter.atTop.{0}
                  (nhds.{0} (ConjectureD.Analytic.identityPlusKernelQuadratic.{u_1} j K f))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.imagTaylorPolynomial

[definition declaration](../../ConjectureD/Analytic/Propagation.lean#L23)

```lean
(ℂ → ℂ) → ℕ → Polynomial.{0} ℝ
```

Definition:

```lean
fun (F : ℂ → ℂ) (n : ℕ) =>
  ∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} n 1),
    HMul.hMul.{0, 0, 0} (Polynomial.C.{0} (ConjectureD.Analytic.taylorCoefficient F 0 j).im)
      (HPow.hPow.{0, 0, 0} Polynomial.X.{0} j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.imagTaylorPolynomial_eval

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L43)

```lean
∀ (F : ℂ → ℂ) (n : ℕ) (x : ℝ),
  Eq.{1} (Polynomial.eval.{0} x (ConjectureD.Analytic.imagTaylorPolynomial F n))
    (ConjectureD.Analytic.taylorPolynomial F 0 n ↑x).im
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.imagTaylorPolynomial_natDegree

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L32)

```lean
∀ (F : ℂ → ℂ) (n : ℕ),
  LE.le.{0} (Polynomial.natDegree.{0} (ConjectureD.Analytic.imagTaylorPolynomial F n)) n
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.injective_energyExpMap

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L87)

```lean
∀ {a : ℝ} (ha : LE.le.{0} 0 a), Function.Injective.{1, 1} (ConjectureD.Analytic.energyExpMap ha)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.inner_fourierHeightFeature

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L73)

```lean
∀ {H : Type u_1} [inst : NormedAddCommGroup.{u_1} H] [inst_1 : InnerProductSpace.{0, u_1} ℂ H]
  (K : Matrix.{0, 0, 0} UpperHalfPlane UpperHalfPlane ℂ) (φ : UpperHalfPlane → H),
  (∀ (z w : UpperHalfPlane), Eq.{1} (Inner.inner.{0, u_1} ℂ (φ z) (φ w)) (K z w)) →
    ∀ (j J : ℤ) (k l : ℕ) (x y : ↑(Set.Icc.{0} 0 1)),
      Eq.{1}
        (Inner.inner.{0, u_1} ℂ (ConjectureD.Analytic.fourierHeightFeature.{u_1} φ j k x)
          (ConjectureD.Analytic.fourierHeightFeature.{u_1} φ J l y))
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.horizontalPhase (Neg.neg.{0} j) ↑x)
            (ConjectureD.Analytic.normalizedHeightDifference K k l ↑x ↑y))
          (ConjectureD.Analytic.horizontalPhase J ↑y))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.inner_lowBandKernelOperator

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L187)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  {C : ℝ} (hC : LE.le.{0} 0 C)
  (hK :
    ∀ (i l : ι),
      MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l))))
  (hbound :
    ∀ (i l : ι),
      ∀ᵐ (p :
        Prod.{0, 0} ℝ
          ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l)),
        LE.le.{0} (Norm.norm.{0} (K i l p))
          (HMul.hMul.{0, 0, 0} C
            (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
              (HMul.hMul.{0, 0, 0} √p.1 √p.2))))
  (f g : ConjectureD.Analytic.LowBandHilbert.{u_1} j B),
  Eq.{1}
    (Inner.inner.{0, u_1} ℂ f
      ((ConjectureD.Analytic.lowBandKernelOperator.{u_1} j B K hC hK hbound) g))
    (∑ i : ι,
      ∑ l : ι,
        ConjectureD.Analytic.lowBandKernelPairing (j i) (j l) B (K i l) ↑↑(WithLp.ofLp.{u_1} f i)
          ↑↑(WithLp.ofLp.{u_1} g l))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.inner_positiveKernelFeature

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L69)

```lean
∀ {α : Type u_1} (K : Matrix.{u_1, u_1, 0} α α ℂ) (hK : Matrix.PosSemidef.{u_1, 0} K) (x y : α),
  Eq.{1}
    (Inner.inner.{0, u_1} ℂ (ConjectureD.Analytic.positiveKernelFeature.{u_1} K hK x)
      (ConjectureD.Analytic.positiveKernelFeature.{u_1} K hK y))
    (K x y)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.inner_sesquilinearOperator

[theorem declaration](../../ConjectureD/Analytic/LowBandOperatorRiesz.lean#L62)

```lean
∀ {H : Type u_1} [inst : NormedAddCommGroup.{u_1} H] [inst_1 : InnerProductSpace.{0, u_1} ℂ H]
  [inst_2 : CompleteSpace.{u_1} H]
  (B :
    ContinuousLinearMap.{0, 0, u_1, u_1} (starRingEnd.{0} ℂ) H
      (ContinuousLinearMap.{0, 0, u_1, 0} (RingHom.id.{0} ℂ) H ℂ))
  (x y : H),
  Eq.{1} (Inner.inner.{0, u_1} ℂ x ((ConjectureD.Analytic.sesquilinearOperator.{u_1} B) y))
    ((B x) y)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instAddCommGroupPositiveKernelSpan

[definition declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L25)

```lean
{α : Type u_1} →
  (K : Matrix.{u_1, u_1, 0} α α ℂ) →
    (hK : Matrix.PosSemidef.{u_1, 0} K) →
      AddCommGroup.{u_1} (ConjectureD.Analytic.PositiveKernelSpan.{u_1} K hK)
```

Universe parameters: `u_1`.

Definition:

```lean
fun {α : Type u_1} (K : Matrix.{u_1, u_1, 0} α α ℂ) (hK : Matrix.PosSemidef.{u_1, 0} K) =>
  AddCommGroup.mk.{u_1}
    (ConjectureD.Analytic.instAddCommGroupPositiveKernelSpan._proof_23.{u_1} K hK)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instCoreComplexPositiveKernelSpan

[definition declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L31)

```lean
{α : Type u_1} →
  (K : Matrix.{u_1, u_1, 0} α α ℂ) →
    (hK : Matrix.PosSemidef.{u_1, 0} K) →
      PreInnerProductSpace.Core.{0, u_1} ℂ (ConjectureD.Analytic.PositiveKernelSpan.{u_1} K hK)
```

Universe parameters: `u_1`.

Definition:

```lean
fun {α : Type u_1} (K : Matrix.{u_1, u_1, 0} α α ℂ) (hK : Matrix.PosSemidef.{u_1, 0} K) =>
  PreInnerProductSpace.Core.mk.{0, u_1}
    (Inner.mk.{0, u_1} fun (f g : ConjectureD.Analytic.PositiveKernelSpan.{u_1} K hK) =>
      Finsupp.sum.{u_1, 0, 0} f fun (i : α) (fi : ℂ) =>
        Finsupp.sum.{u_1, 0, 0} g fun (j : α) (gj : ℂ) =>
          HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Star.star.{0} fi) (K i j)) gj)
    (ConjectureD.Analytic.instCoreComplexPositiveKernelSpan._proof_1.{u_1} K hK)
    (ConjectureD.Analytic.instCoreComplexPositiveKernelSpan._proof_2.{u_1} K hK)
    (ConjectureD.Analytic.instCoreComplexPositiveKernelSpan._proof_3.{u_1} K hK)
    (ConjectureD.Analytic.instCoreComplexPositiveKernelSpan._proof_4.{u_1} K hK)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instFiniteDimensionalComplexSubtypeAEEqFunUpperHalfPlaneModularMeasureMemAddSubgroupModularHilbertSubmoduleModularConstantSpace

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L98)

```lean
FiniteDimensional.{0, 0} ℂ ↥ConjectureD.Analytic.modularConstantSpace
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instHasOrthogonalProjectionComplexSubtypeAEEqFunUpperHalfPlaneModularMeasureMemAddSubgroupModularHilbertModularMeanZero

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L179)

```lean
Submodule.HasOrthogonalProjection.{0, 0} ConjectureD.Analytic.modularMeanZero
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instInnerProductSpaceComplexPositiveKernelSpan

[definition declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L56)

```lean
{α : Type u_1} →
  (K : Matrix.{u_1, u_1, 0} α α ℂ) →
    (hK : Matrix.PosSemidef.{u_1, 0} K) →
      InnerProductSpace.{0, u_1} ℂ (ConjectureD.Analytic.PositiveKernelSpan.{u_1} K hK)
```

Universe parameters: `u_1`.

Definition:

```lean
fun {α : Type u_1} (K : Matrix.{u_1, u_1, 0} α α ℂ) (hK : Matrix.PosSemidef.{u_1, 0} K) =>
  InnerProductSpace.ofCore.{0, u_1}
    (ConjectureD.Analytic.instCoreComplexPositiveKernelSpan.{u_1} K hK)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instIsFiniteMeasureLaplaceReferenceMeasure

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L182)

```lean
∀ (j : ℤ), MeasureTheory.IsFiniteMeasure.{0} (ConjectureD.Analytic.laplaceReferenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instIsFiniteMeasureModularMeasure

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L112)

```lean
MeasureTheory.IsFiniteMeasure.{0} ConjectureD.Analytic.modularMeasure
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instModuleComplexPositiveKernelSpan

[definition declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L28)

```lean
{α : Type u_1} →
  (K : Matrix.{u_1, u_1, 0} α α ℂ) →
    (hK : Matrix.PosSemidef.{u_1, 0} K) →
      _root_.Module.{0, u_1} ℂ (ConjectureD.Analytic.PositiveKernelSpan.{u_1} K hK)
```

Universe parameters: `u_1`.

Definition:

```lean
fun {α : Type u_1} (K : Matrix.{u_1, u_1, 0} α α ℂ) (hK : Matrix.PosSemidef.{u_1, 0} K) =>
  Module.mk.{0, u_1} (ConjectureD.Analytic.instModuleComplexPositiveKernelSpan._proof_7.{u_1} K hK)
    (ConjectureD.Analytic.instModuleComplexPositiveKernelSpan._proof_8.{u_1} K hK)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instNullSingletonClassLaplaceReferenceMeasure

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L221)

```lean
∀ (j : ℤ), MeasureTheory.NullSingletonClass.{0} (ConjectureD.Analytic.laplaceReferenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instNullSingletonClassReferenceMeasure

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L212)

```lean
∀ (j : ℤ), MeasureTheory.NullSingletonClass.{0} (ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instSeminormedAddCommGroupPositiveKernelSpan

[definition declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L52)

```lean
{α : Type u_1} →
  (K : Matrix.{u_1, u_1, 0} α α ℂ) →
    (hK : Matrix.PosSemidef.{u_1, 0} K) →
      SeminormedAddCommGroup.{u_1} (ConjectureD.Analytic.PositiveKernelSpan.{u_1} K hK)
```

Universe parameters: `u_1`.

Definition:

```lean
fun {α : Type u_1} (K : Matrix.{u_1, u_1, 0} α α ℂ) (hK : Matrix.PosSemidef.{u_1, 0} K) =>
  InnerProductSpace.Core.toSeminormedAddCommGroup.{0, u_1}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.instSigmaFiniteReferenceMeasure

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L217)

```lean
∀ (j : ℤ), MeasureTheory.SigmaFinite.{0} (ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integer_phase_mul_fourier

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L106)

```lean
∀ (k j : ℤ) (x : ℝ),
  Eq.{1}
    (HMul.hMul.{0, 0, 0}
      (Complex.exp
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I) ↑x)
          ↑k))
      (Complex.exp
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) ↑Real.pi) Complex.I)
            ↑x)
          ↑j)))
    (Complex.exp
      (HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I) ↑x)
        ↑(HSub.hSub.{0, 0, 0} k j)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrableOn_besselK0Integrand_iff

[theorem declaration](../../ConjectureD/Analytic/BesselShift.lean#L33)

```lean
∀ (t : ℝ),
  MeasureTheory.IntegrableOn.{0, 0} (ConjectureD.Analytic.besselK0Integrand t) (Set.Ioi.{0} 1)
      MeasureTheory.MeasureSpace.volume.{0} ↔
    MeasureTheory.IntegrableOn.{0, 0} (ConjectureD.Analytic.besselK0ShiftIntegrand t)
      (Set.Ioi.{0} 0) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrableOn_cuspLift_norm_sq_iff

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L80)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] (u : ℝ → E)
  {Y : ℝ},
  LT.lt.{0} 0 Y →
    (MeasureTheory.IntegrableOn.{0, 0}
        (fun (y : ℝ) =>
          HDiv.hDiv.{0, 0, 0}
            (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (ConjectureD.Analytic.cuspLift.{u_1} u y)) 2)
            (HPow.hPow.{0, 0, 0} y 2))
        (Set.Ici.{0} Y) MeasureTheory.MeasureSpace.volume.{0} ↔
      MeasureTheory.IntegrableOn.{0, 0}
        (fun (t : ℝ) => HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (u t)) 2) (Set.Ici.{0} (Real.log Y))
        MeasureTheory.MeasureSpace.volume.{0})
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrableOn_log_weight_Ici

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L46)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] (g : ℝ → E)
  {Y : ℝ},
  LT.lt.{0} 0 Y →
    (MeasureTheory.IntegrableOn.{0, u_1}
        (fun (y : ℝ) => HSMul.hSMul.{0, u_1, u_1} (Inv.inv.{0} y) (g (Real.log y))) (Set.Ici.{0} Y)
        MeasureTheory.MeasureSpace.volume.{0} ↔
      MeasureTheory.IntegrableOn.{0, u_1} g (Set.Ici.{0} (Real.log Y))
        MeasureTheory.MeasureSpace.volume.{0})
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrableOn_one_div_one_add_pow

[theorem declaration](../../ConjectureD/Analytic/ReferenceDualMoment.lean#L19)

```lean
∀ {n : ℕ},
  LT.lt.{0} 1 n →
    MeasureTheory.IntegrableOn.{0, 0}
      (fun (E : ℝ) => HDiv.hDiv.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) n))
      (Set.Ioi.{0} 0) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrableOn_polynomialWeight_exp_neg

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L92)

```lean
MeasureTheory.IntegrableOn.{0, 0}
  (fun (E : ℝ) =>
    HMul.hMul.{0, 0, 0} (Real.exp (Neg.neg.{0} E))
      (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
  (Set.Ioi.{0} 0) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrableOn_pow_mul_exp_neg

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L85)

```lean
∀ (n : ℕ),
  MeasureTheory.IntegrableOn.{0, 0}
    (fun (E : ℝ) => HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} E n) (Real.exp (Neg.neg.{0} E)))
    (Set.Ioi.{0} 0) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrable_complex_pow_of_real

[theorem declaration](../../ConjectureD/Analytic/MomentIntegral.lean#L18)

```lean
∀ {μ : MeasureTheory.Measure.{0} ℝ} {j : ℕ},
  MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} x j) μ →
    MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j) μ
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrable_cuspMeasure_cuspLift_norm_sq_iff

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L108)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] (u : ℝ → E)
  {Y : ℝ},
  LT.lt.{0} 0 Y →
    (MeasureTheory.Integrable.{0, 0}
        (fun (y : ℝ) =>
          HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (ConjectureD.Analytic.cuspLift.{u_1} u y)) 2)
        (ConjectureD.Analytic.cuspMeasure Y) ↔
      MeasureTheory.IntegrableOn.{0, 0}
        (fun (t : ℝ) => HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (u t)) 2) (Set.Ici.{0} (Real.log Y))
        MeasureTheory.MeasureSpace.volume.{0})
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrable_modularHilbert

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L38)

```lean
∀ (f : ↥ConjectureD.Analytic.ModularHilbert),
  MeasureTheory.Integrable.{0, 0} (↑↑f) ConjectureD.Analytic.modularMeasure
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrable_norm_sq_lowBand_zeroExtension

[theorem declaration](../../ConjectureD/Analytic/LowBandForm.lean#L60)

```lean
∀ (j : ℤ) (B : ℝ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2
      (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
        (Set.Ioo.{0} (abs.{0} ↑j) B)) →
    MeasureTheory.Integrable.{0, 0}
      (fun (E : ℝ) =>
        HPow.hPow.{0, 0, 0} (Norm.norm.{0} (Set.indicator.{0, 0} (Set.Ioo.{0} (abs.{0} ↑j) B) f E))
          2)
      (ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrable_of_continuousOn_interval_of_ae_mem

[theorem declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L101)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] {μ : MeasureTheory.Measure.{0} ℝ}
  [MeasureTheory.IsFiniteMeasure.{0} μ] {f : ℝ → E} {a b : ℝ},
  ContinuousOn.{0, u_1} f (Set.Icc.{0} a b) →
    (∀ᵐ (x : ℝ) ∂μ, Membership.mem.{0, 0} (Set.Icc.{0} a b) x) →
      MeasureTheory.Integrable.{u_1, 0} f μ
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integrable_shifted_pow_of_moments

[theorem declaration](../../ConjectureD/Analytic/MomentIntegral.lean#L57)

```lean
∀ {μ : MeasureTheory.Measure.{0} ℝ} {k : ℕ},
  (∀ (j : ℕ),
      LE.le.{0} j k →
        MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j) μ) →
    ∀ (c : ℂ) {j : ℕ},
      LE.le.{0} j k →
        MeasureTheory.Integrable.{0, 0}
          (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j) μ
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_complexPoincareSeries_zero_zero_horizontal

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L161)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Eq.{1}
      (∫ (x : ℝ) in 0..1,
        ConjectureD.Analytic.complexPoincareSeries 0 0 s
          (ConjectureD.Analytic.horizontalPoint x hy))
      (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑y) s)
        (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.spectralScattering s)
          (HPow.hPow.{0, 0, 0} (↑y) (HSub.hSub.{0, 0, 0} 1 s))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_complex_pow_eq_of_real

[theorem declaration](../../ConjectureD/Analytic/MomentIntegral.lean#L26)

```lean
∀ {μ η : MeasureTheory.Measure.{0} ℝ} {j : ℕ},
  Eq.{1} (∫ (x : ℝ), HPow.hPow.{0, 0, 0} x j ∂μ) (∫ (x : ℝ), HPow.hPow.{0, 0, 0} x j ∂η) →
    Eq.{1} (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂μ) (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂η)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_coordinateTheta

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L249)

```lean
∀ {y t : ℝ},
  LT.lt.{0} 0 y →
    LT.lt.{0} 0 t →
      Eq.{1} (∫ (x : ℝ) in 0..1, ConjectureD.Analytic.coordinateTheta x y t)
        (HMul.hMul.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} 1 √(HDiv.hDiv.{0, 0, 0} t y)))
          (HSub.hSub.{0, 0, 0}
            (HAdd.hAdd.{0, 0, 0}
              (∑' (m : ℤ),
                ↑(Real.exp
                    (HMul.hMul.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (HMul.hMul.{0, 0, 0} t y))
                      (HPow.hPow.{0, 0, 0} (↑m) 2))))
              (∑' (n : ℤ),
                ↑(Real.exp
                    (HMul.hMul.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (HDiv.hDiv.{0, 0, 0} y t))
                      (HPow.hPow.{0, 0, 0} (↑n) 2)))))
            1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_cuspMeasure_cuspLift_norm_sq

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L123)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] (u : ℝ → E)
  {Y : ℝ},
  LT.lt.{0} 0 Y →
    MeasureTheory.IntegrableOn.{0, 0} (fun (t : ℝ) => HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (u t)) 2)
        (Set.Ici.{0} (Real.log Y)) MeasureTheory.MeasureSpace.volume.{0} →
      Eq.{1}
        (∫ (y : ℝ),
          HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (ConjectureD.Analytic.cuspLift.{u_1} u y))
            2 ∂ConjectureD.Analytic.cuspMeasure Y)
        (∫ (t : ℝ) in Set.Ici.{0} (Real.log Y), HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (u t)) 2)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_deriv_scalarEisenstein_horizontal_half

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L210)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y),
  Eq.{1}
    (∫ (x : ℝ) in 0..1,
      deriv.{0, 0}
        (ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy)) (1 / 2))
    (HMul.hMul.{0, 0, 0} (↑√y)
      (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑(Real.log y))
        (deriv.{0, 0} ConjectureD.Analytic.spectralScattering (1 / 2))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_horizontalPhase

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L25)

```lean
∀ (j : ℤ),
  Eq.{1} (∫ (x : ℝ) in 0..1, ConjectureD.Analytic.horizontalPhase j x) (ite.{1} (Eq.{1} j 0) 1 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_integer_phase

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L88)

```lean
∀ (k : ℤ),
  Eq.{1}
    (∫ (x : ℝ) in 0..1,
      Complex.exp
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I) ↑x)
          ↑k))
    (ite.{1} (Eq.{1} k 0) 1 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_integer_phase_mul_fourier

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L115)

```lean
∀ (k j : ℤ),
  Eq.{1}
    (∫ (x : ℝ) in 0..1,
      HMul.hMul.{0, 0, 0}
        (Complex.exp
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I)
              ↑x)
            ↑k))
        (Complex.exp
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) ↑Real.pi) Complex.I)
              ↑x)
            ↑j)))
    (ite.{1} (Eq.{1} k j) 1 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_integral_inner

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L28)

```lean
∀ {α : Type u_1} {β : Type u_2} {H : Type u_3} [inst : MeasurableSpace.{u_1} α]
  [inst_1 : MeasurableSpace.{u_2} β] [inst_2 : NormedAddCommGroup.{u_3} H]
  [inst_3 : InnerProductSpace.{0, u_3} ℂ H] [CompleteSpace.{u_3} H]
  {μ : MeasureTheory.Measure.{u_1} α} {ν : MeasureTheory.Measure.{u_2} β} {f : α → H} {g : β → H},
  MeasureTheory.Integrable.{u_3, u_1} f μ →
    MeasureTheory.Integrable.{u_3, u_2} g ν →
      Eq.{1} (∫ (x : α), ∫ (y : β), Inner.inner.{0, u_3} ℂ (f x) (g y) ∂ν ∂μ)
        (Inner.inner.{0, u_3} ℂ (∫ (x : α), f x ∂μ) (∫ (y : β), g y ∂ν))
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_latticeTheta_horizontal

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L290)

```lean
∀ {y t : ℝ} (hy : LT.lt.{0} 0 y),
  LT.lt.{0} 0 t →
    Eq.{1}
      (∫ (x : ℝ) in 0..1,
        ConjectureD.Analytic.latticeTheta (ConjectureD.Analytic.horizontalPoint x hy) t)
      (ConjectureD.Analytic.scalarThetaAverage y t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_norm_sq_lowBand_zeroExtension_eq

[theorem declaration](../../ConjectureD/Analytic/LowBandForm.lean#L50)

```lean
∀ (j : ℤ) (B : ℝ) (f : ℝ → ℂ),
  Eq.{1}
    (∫ (E : ℝ),
      HPow.hPow.{0, 0, 0} (Norm.norm.{0} (Set.indicator.{0, 0} (Set.Ioo.{0} (abs.{0} ↑j) B) f E))
        2 ∂ConjectureD.Analytic.referenceMeasure j)
    (∫ (E : ℝ) in Set.Ioo.{0} (abs.{0} ↑j) B,
      HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E)) 2 ∂ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_polynomial_sum_eq_of_moments

[theorem declaration](../../ConjectureD/Analytic/MomentIntegral.lean#L33)

```lean
∀ {μ η : MeasureTheory.Measure.{0} ℝ} {k : ℕ},
  (∀ (j : ℕ),
      LE.le.{0} j k →
        MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j) μ) →
    (∀ (j : ℕ),
        LE.le.{0} j k →
          MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j) η) →
      (∀ (j : ℕ),
          LE.le.{0} j k →
            Eq.{1} (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂μ)
              (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂η)) →
        ∀ (a : ℕ → ℂ),
          Eq.{1}
            (∫ (x : ℝ),
              ∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
                HMul.hMul.{0, 0, 0} (a j) (HPow.hPow.{0, 0, 0} (↑x) j) ∂μ)
            (∫ (x : ℝ),
              ∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
                HMul.hMul.{0, 0, 0} (a j) (HPow.hPow.{0, 0, 0} (↑x) j) ∂η)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_scalarEisenstein_horizontal

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L152)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 →
      Eq.{1}
        (∫ (x : ℝ) in 0..1,
          ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy) s)
        (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑y) s)
          (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.spectralScattering s)
            (HPow.hPow.{0, 0, 0} (↑y) (HSub.hSub.{0, 0, 0} 1 s))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_scalarEisenstein_horizontal_analyticAt

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L170)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 →
      AnalyticAt.{0, 0, 0} ℂ
        (fun (w : ℂ) =>
          ∫ (x : ℝ) in 0..1,
            ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy) w)
        s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_scalarEisenstein_horizontal_eventuallyEq_half

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L179)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y),
  Filter.EventuallyEq.{0, 0} (nhds.{0} (1 / 2))
    (fun (s : ℂ) =>
      ∫ (x : ℝ) in 0..1,
        ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy) s)
    (ConjectureD.Analytic.scalarCuspChannel y)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_scalarEisenstein_horizontal_hasDerivAt

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L199)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 →
      HasDerivAt.{0, 0}
        (fun (w : ℂ) =>
          ∫ (x : ℝ) in 0..1,
            ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy) w)
        (∫ (x : ℝ) in 0..1,
          deriv.{0, 0}
            (ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy)) s)
        s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_scalarEisenstein_horizontal_hasDerivAt_half

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L190)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y),
  HasDerivAt.{0, 0}
    (fun (s : ℂ) =>
      ∫ (x : ℝ) in 0..1,
        ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy) s)
    (HMul.hMul.{0, 0, 0} (↑√y)
      (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑(Real.log y))
        (deriv.{0, 0} ConjectureD.Analytic.spectralScattering (1 / 2))))
    (1 / 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_scalarEisenstein_horizontal_of_ne

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierConstant.lean#L143)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  Ne.{1} s 0 →
    Ne.{1} s 1 →
      Ne.{1} (ConjectureD.Analytic.spectralXi (HMul.hMul.{0, 0, 0} 2 s)) 0 →
        Eq.{1}
          (∫ (x : ℝ) in 0..1,
            ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy) s)
          (ConjectureD.Analytic.scalarCuspChannel y s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_shifted_polynomial_sum_eq_of_moments

[theorem declaration](../../ConjectureD/Analytic/MomentIntegral.lean#L80)

```lean
∀ {μ η : MeasureTheory.Measure.{0} ℝ} {k : ℕ},
  (∀ (j : ℕ),
      LE.le.{0} j k →
        MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j) μ) →
    (∀ (j : ℕ),
        LE.le.{0} j k →
          MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j) η) →
      (∀ (j : ℕ),
          LE.le.{0} j k →
            Eq.{1} (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂μ)
              (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂η)) →
        ∀ (c : ℂ) (a : ℕ → ℂ),
          Eq.{1}
            (∫ (x : ℝ),
              ∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
                HMul.hMul.{0, 0, 0} (a j) (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j) ∂μ)
            (∫ (x : ℝ),
              ∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
                HMul.hMul.{0, 0, 0} (a j) (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j) ∂η)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_shifted_pow_eq_of_moments

[theorem declaration](../../ConjectureD/Analytic/MomentIntegral.lean#L68)

```lean
∀ {μ η : MeasureTheory.Measure.{0} ℝ} {k : ℕ},
  (∀ (j : ℕ),
      LE.le.{0} j k →
        MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j) μ) →
    (∀ (j : ℕ),
        LE.le.{0} j k →
          MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j) η) →
      (∀ (j : ℕ),
          LE.le.{0} j k →
            Eq.{1} (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂μ)
              (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂η)) →
        ∀ (c : ℂ) {j : ℕ},
          LE.le.{0} j k →
            Eq.{1} (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j ∂μ)
              (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j ∂η)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_tsum_twistedGaussian

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L72)

```lean
∀ {a b : ℝ},
  LT.lt.{0} 0 a →
    LT.lt.{0} 0 b →
      Eq.{1}
        (∫ (x : ℝ) in 0..1,
          ∑' (p : Prod.{0, 0} ℤ ℤ), ConjectureD.Analytic.twistedGaussian a b x p.1 p.2)
        (∑' (p : Prod.{0, 0} ℤ ℤ),
          ∫ (x : ℝ) in 0..1, ConjectureD.Analytic.twistedGaussian a b x p.1 p.2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_tsum_twistedGaussian_mul_fourier

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L162)

```lean
∀ {a b : ℝ},
  LT.lt.{0} 0 a →
    LT.lt.{0} 0 b →
      ∀ (j : ℤ),
        Eq.{1}
          (∫ (x : ℝ) in 0..1,
            ∑' (p : Prod.{0, 0} ℤ ℤ),
              HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.twistedGaussian a b x p.1 p.2)
                (ConjectureD.Analytic.horizontalFourierPhase j x))
          (∑' (p : Prod.{0, 0} ℤ ℤ),
            ∫ (x : ℝ) in 0..1,
              HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.twistedGaussian a b x p.1 p.2)
                (ConjectureD.Analytic.horizontalFourierPhase j x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.integral_twistedGaussian_mul_fourier

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L149)

```lean
∀ (a b : ℝ) (m n j : ℤ),
  Eq.{1}
    (∫ (x : ℝ) in 0..1,
      HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.twistedGaussian a b x m n)
        (ConjectureD.Analytic.horizontalFourierPhase j x))
    (ite.{1} (Eq.{1} (HMul.hMul.{0, 0, 0} m n) j)
      (↑(ConjectureD.Analytic.rectangularGaussianWeight a b (Prod.mk.{0, 0} m n))) 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.intervalIntegrable_coordinateTheta

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L68)

```lean
∀ {y t : ℝ},
  LT.lt.{0} 0 y →
    LT.lt.{0} 0 t →
      ∀ (u v : ℝ),
        IntervalIntegrable.{0} (fun (x : ℝ) => ConjectureD.Analytic.coordinateTheta x y t)
          MeasureTheory.MeasureSpace.volume.{0} u v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.intervalIntegrable_coordinateTheta_mul_fourier

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L199)

```lean
∀ {y t : ℝ},
  LT.lt.{0} 0 y →
    LT.lt.{0} 0 t →
      ∀ (j : ℤ) (u v : ℝ),
        IntervalIntegrable.{0}
          (fun (x : ℝ) =>
            HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.coordinateTheta x y t)
              (ConjectureD.Analytic.horizontalFourierPhase j x))
          MeasureTheory.MeasureSpace.volume.{0} u v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.intervalIntegrable_deriv_scalarEisenstein_horizontal

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L99)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 →
      IntervalIntegrable.{0}
        (fun (x : ℝ) =>
          deriv.{0, 0}
            (ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy)) s)
        MeasureTheory.MeasureSpace.volume.{0} 0 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.intervalIntegrable_latticeTheta_horizontal

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L285)

```lean
∀ {y t : ℝ} (hy : LT.lt.{0} 0 y),
  LT.lt.{0} 0 t →
    ∀ (u v : ℝ),
      IntervalIntegrable.{0}
        (fun (x : ℝ) =>
          ConjectureD.Analytic.latticeTheta (ConjectureD.Analytic.horizontalPoint x hy) t)
        MeasureTheory.MeasureSpace.volume.{0} u v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.intervalIntegrable_latticeTheta_horizontal_fourier

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L269)

```lean
∀ {y t : ℝ} (hy : LT.lt.{0} 0 y),
  LT.lt.{0} 0 t →
    ∀ (j : ℤ) (u v : ℝ),
      IntervalIntegrable.{0}
        (fun (x : ℝ) =>
          HMul.hMul.{0, 0, 0}
            (↑(ConjectureD.Analytic.latticeTheta (ConjectureD.Analytic.horizontalPoint x hy) t))
            (ConjectureD.Analytic.horizontalFourierPhase j x))
        MeasureTheory.MeasureSpace.volume.{0} u v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.intervalIntegrable_scalarEisenstein_horizontal

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L35)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (s : ℂ),
  IntervalIntegrable.{0}
    (fun (x : ℝ) =>
      ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint x hy) s)
    MeasureTheory.MeasureSpace.volume.{0} 0 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isBigO_gaussian_tail

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L174)

```lean
∀ {ι : Type u_1} {q : ι → ℝ} {c : ℝ},
  LT.lt.{0} 0 c →
    (∀ (i : ι), LE.le.{0} c (q i)) →
      (Summable.{0, u_1} fun (i : ι) =>
          Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i))) →
        Asymptotics.IsBigO.{0, 0, 0} Filter.atTop.{0}
          (fun (t : ℝ) =>
            ∑' (i : ι),
              Real.exp (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i)) t))
          fun (t : ℝ) =>
          Real.exp
            (HMul.hMul.{0, 0, 0}
              (Neg.neg.{0} (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} Real.pi c) 2)) t)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isBigO_gaussian_tail_rpow

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L190)

```lean
∀ {ι : Type u_1} {q : ι → ℝ} {c : ℝ},
  LT.lt.{0} 0 c →
    (∀ (i : ι), LE.le.{0} c (q i)) →
      (Summable.{0, u_1} fun (i : ι) =>
          Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i))) →
        ∀ (r : ℝ),
          Asymptotics.IsBigO.{0, 0, 0} Filter.atTop.{0}
            (fun (t : ℝ) =>
              ∑' (i : ι),
                Real.exp (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i)) t))
            fun (t : ℝ) => HPow.hPow.{0, 0, 0} t r
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isBigO_gaussian_tsum_sub_one

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L216)

```lean
∀ {ι : Type u_1} (e : ι) {q : ι → ℝ} {c : ℝ},
  Eq.{1} (q e) 0 →
    LT.lt.{0} 0 c →
      (∀ (i : ι), Ne.{u_1 + 1} i e → LE.le.{0} c (q i)) →
        (∀ (t : ℝ),
            LT.lt.{0} 0 t →
              Summable.{0, u_1} fun (i : ι) =>
                Real.exp
                  (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i)) t)) →
          ∀ (r : ℝ),
            Asymptotics.IsBigO.{0, 0, 0} Filter.atTop.{0}
              (fun (t : ℝ) =>
                HSub.hSub.{0, 0, 0}
                  (∑' (i : ι),
                    Real.exp
                      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i)) t))
                  1)
              fun (t : ℝ) => HPow.hPow.{0, 0, 0} t r
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isBigO_horizontalLatticeGaussian_tail_rpow

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L169)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y) (r : ℝ),
  Asymptotics.IsBigO.{0, 0, 0} Filter.atTop.{0}
    (fun (t : ℝ) =>
      ∑' (v : Subtype.{1} fun (v : Fin 2 → ℤ) => Ne.{1} v 0),
        Real.exp
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
              (ConjectureD.Analytic.horizontalLatticeEnergy y hy ↑v))
            t))
    fun (t : ℝ) => HPow.hPow.{0, 0, 0} t r
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isBigO_horizontalTheta_sub_one_rpow

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L128)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (r : ℝ),
  Asymptotics.IsBigO.{0, 0, 0} Filter.atTop.{0}
    (fun (t : ℝ) => HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.horizontalTheta hy t) 1)
    fun (t : ℝ) => HPow.hPow.{0, 0, 0} t r
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isBigO_latticeTheta_sub_one_rpow

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L230)

```lean
∀ (z : UpperHalfPlane) (r : ℝ),
  Asymptotics.IsBigO.{0, 0, 0} Filter.atTop.{0}
    (fun (t : ℝ) => HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.latticeTheta z t) 1) fun (t : ℝ) =>
    HPow.hPow.{0, 0, 0} t r
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isOpen_poincareParameterDomain

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L241)

```lean
IsOpen.{0} ConjectureD.Analytic.poincareParameterDomain
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isPositive_id_add_lowBandKernelOperator

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L239)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  {C : ℝ} (hC : LE.le.{0} 0 C)
  (hK :
    ∀ (i l : ι),
      MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l))))
  (hbound :
    ∀ (i l : ι),
      ∀ᵐ (p :
        Prod.{0, 0} ℝ
          ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l)),
        LE.le.{0} (Norm.norm.{0} (K i l p))
          (HMul.hMul.{0, 0, 0} C
            (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
              (HMul.hMul.{0, 0, 0} √p.1 √p.2)))),
  (∀ (i l : ι),
      ∀ᵐ (p :
        Prod.{0, 0} ℝ
          ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l)),
        Eq.{1} ((starRingEnd.{0} ℂ) (K l i (Prod.swap.{0, 0} p))) (K i l p)) →
    (∀ (m : ι → ℕ) (c : (i : ι) → Fin (m i) → ℂ),
        LE.le.{0} 0
          (ConjectureD.Analytic.identityPlusKernelQuadratic.{u_1} j K fun (i : ι) =>
            ConjectureD.Analytic.finiteLaplaceSum (c i))) →
      ContinuousLinearMap.IsPositive.{0, u_1}
        (HAdd.hAdd.{u_1, u_1, u_1}
          (ContinuousLinearMap.id.{0, u_1} ℂ (ConjectureD.Analytic.LowBandHilbert.{u_1} j B))
          (ConjectureD.Analytic.lowBandKernelOperator.{u_1} j B K hC hK hbound))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isPositive_id_add_sesquilinearOperator

[theorem declaration](../../ConjectureD/Analytic/LowBandOperatorRiesz.lean#L93)

```lean
∀ {H : Type u_1} [inst : NormedAddCommGroup.{u_1} H] [inst_1 : InnerProductSpace.{0, u_1} ℂ H]
  [inst_2 : CompleteSpace.{u_1} H]
  (B :
    ContinuousLinearMap.{0, 0, u_1, u_1} (starRingEnd.{0} ℂ) H
      (ContinuousLinearMap.{0, 0, u_1, 0} (RingHom.id.{0} ℂ) H ℂ)),
  (∀ (x y : H), Eq.{1} (Star.star.{0} ((B y) x)) ((B x) y)) →
    (∀ (x : H),
        LE.le.{0} 0
          (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} x) 2) ((B x) x).re)) →
      ContinuousLinearMap.IsPositive.{0, u_1}
        (HAdd.hAdd.{u_1, u_1, u_1} (ContinuousLinearMap.id.{0, u_1} ℂ H)
          (ConjectureD.Analytic.sesquilinearOperator.{u_1} B))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isSelfAdjoint_lowBandKernelOperator

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L211)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  {C : ℝ} (hC : LE.le.{0} 0 C)
  (hK :
    ∀ (i l : ι),
      MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l))))
  (hbound :
    ∀ (i l : ι),
      ∀ᵐ (p :
        Prod.{0, 0} ℝ
          ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l)),
        LE.le.{0} (Norm.norm.{0} (K i l p))
          (HMul.hMul.{0, 0, 0} C
            (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
              (HMul.hMul.{0, 0, 0} √p.1 √p.2)))),
  (∀ (i l : ι),
      ∀ᵐ (p :
        Prod.{0, 0} ℝ
          ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l)),
        Eq.{1} ((starRingEnd.{0} ℂ) (K l i (Prod.swap.{0, 0} p))) (K i l p)) →
    IsSelfAdjoint.{u_1} (ConjectureD.Analytic.lowBandKernelOperator.{u_1} j B K hC hK hbound)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.isSelfAdjoint_sesquilinearOperator

[theorem declaration](../../ConjectureD/Analytic/LowBandOperatorRiesz.lean#L83)

```lean
∀ {H : Type u_1} [inst : NormedAddCommGroup.{u_1} H] [inst_1 : InnerProductSpace.{0, u_1} ℂ H]
  [inst_2 : CompleteSpace.{u_1} H]
  (B :
    ContinuousLinearMap.{0, 0, u_1, u_1} (starRingEnd.{0} ℂ) H
      (ContinuousLinearMap.{0, 0, u_1, 0} (RingHom.id.{0} ℂ) H ℂ)),
  (∀ (x y : H), Eq.{1} (Star.star.{0} ((B y) x)) ((B x) y)) →
    IsSelfAdjoint.{u_1} (ConjectureD.Analytic.sesquilinearOperator.{u_1} B)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanPhase

[definition declaration](../../ConjectureD/Analytic/Kloosterman.lean#L24)

```lean
ℤ → ℤ → (n : ℕ) → Units.{0} (ZMod (HAdd.hAdd.{0, 0, 0} n 1)) → ℂ
```

Definition:

```lean
fun (j J : ℤ) (n : ℕ) (d : Units.{0} (ZMod (HAdd.hAdd.{0, 0, 0} n 1))) =>
  ZMod.stdAddChar
    (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑j ↑d) (HMul.hMul.{0, 0, 0} ↑J ↑(Inv.inv.{0} d)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanPhase_eq_exp

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L69)

```lean
∀ (j J : ℤ) (n : ℕ) (d : Units.{0} (ZMod (HAdd.hAdd.{0, 0, 0} n 1))),
  Eq.{1} (ConjectureD.Analytic.kloostermanPhase j J n d)
    (Complex.exp
      (HDiv.hDiv.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I)
          (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑j ↑(↑d).val)
            (HMul.hMul.{0, 0, 0} ↑J ↑(↑(Inv.inv.{0} d)).val)))
        (HAdd.hAdd.{0, 0, 0} (↑n) 1)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanPhase_inv

[theorem declaration](../../ConjectureD/Analytic/SelbergUnit.lean#L14)

```lean
∀ (j J : ℤ) (n : ℕ) (d : Units.{0} (ZMod (HAdd.hAdd.{0, 0, 0} n 1))),
  Eq.{1} (ConjectureD.Analytic.kloostermanPhase j J n (Inv.inv.{0} d))
    (ConjectureD.Analytic.kloostermanPhase J j n d)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanPhase_mul_unit

[theorem declaration](../../ConjectureD/Analytic/SelbergUnit.lean#L27)

```lean
∀ (j J a : ℤ) (n : ℕ) (u : Units.{0} (ZMod (HAdd.hAdd.{0, 0, 0} n 1))),
  Eq.{1} ↑u ↑a →
    ∀ (d : Units.{0} (ZMod (HAdd.hAdd.{0, 0, 0} n 1))),
      Eq.{1} (ConjectureD.Analytic.kloostermanPhase (HMul.hMul.{0, 0, 0} a j) J n d)
        (ConjectureD.Analytic.kloostermanPhase j (HMul.hMul.{0, 0, 0} a J) n
          (HMul.hMul.{0, 0, 0} u d))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanPhase_zero

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L56)

```lean
∀ (j J : ℤ) (d : Units.{0} (ZMod (HAdd.hAdd.{0, 0, 0} 0 1))),
  Eq.{1} (ConjectureD.Analytic.kloostermanPhase j J 0 d) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanSum

[definition declaration](../../ConjectureD/Analytic/Kloosterman.lean#L29)

```lean
ℤ → ℤ → ℕ → ℂ
```

Definition:

```lean
fun (j J : ℤ) (n : ℕ) =>
  ∑ d : Units.{0} (ZMod (HAdd.hAdd.{0, 0, 0} n 1)), ConjectureD.Analytic.kloostermanPhase j J n d
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanSum_eq_one_mul

[theorem declaration](../../ConjectureD/Analytic/SelbergUnit.lean#L60)

```lean
∀ (j J : ℤ) (n : ℕ),
  IsUnit.{0} ↑j →
    Eq.{1} (ConjectureD.Analytic.kloostermanSum j J n)
      (ConjectureD.Analytic.kloostermanSum 1 (HMul.hMul.{0, 0, 0} j J) n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanSum_mul_of_isUnit

[theorem declaration](../../ConjectureD/Analytic/SelbergUnit.lean#L53)

```lean
∀ (j J a : ℤ) (n : ℕ),
  IsUnit.{0} ↑a →
    Eq.{1} (ConjectureD.Analytic.kloostermanSum (HMul.hMul.{0, 0, 0} a j) J n)
      (ConjectureD.Analytic.kloostermanSum j (HMul.hMul.{0, 0, 0} a J) n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanSum_mul_unit

[theorem declaration](../../ConjectureD/Analytic/SelbergUnit.lean#L45)

```lean
∀ (j J a : ℤ) (n : ℕ) (u : Units.{0} (ZMod (HAdd.hAdd.{0, 0, 0} n 1))),
  Eq.{1} ↑u ↑a →
    Eq.{1} (ConjectureD.Analytic.kloostermanSum (HMul.hMul.{0, 0, 0} a j) J n)
      (ConjectureD.Analytic.kloostermanSum j (HMul.hMul.{0, 0, 0} a J) n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanSum_selberg

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L212)

```lean
∀ (m n : ℤ) (c : ℕ),
  Eq.{1} (ConjectureD.Analytic.kloostermanSum m n c)
    (∑ d : Subtype.{1} fun (d : ℕ) => Dvd.dvd.{0} d (HAdd.hAdd.{0, 0, 0} c 1),
      ite.{1} (Dvd.dvd.{0} (↑↑d) m ∧ Dvd.dvd.{0} (↑↑d) n)
        (HMul.hMul.{0, 0, 0} (↑↑d)
          (ConjectureD.Analytic.kloostermanSum
            (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} m n) (HPow.hPow.{0, 0, 0} (↑↑d) 2)) 1
            (HSub.hSub.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} c 1) ↑d) 1)))
        0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanSum_symm

[theorem declaration](../../ConjectureD/Analytic/SelbergUnit.lean#L19)

```lean
∀ (j J : ℤ) (n : ℕ),
  Eq.{1} (ConjectureD.Analytic.kloostermanSum j J n) (ConjectureD.Analytic.kloostermanSum J j n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.kloostermanSum_zero

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L65)

```lean
∀ (j J : ℤ), Eq.{1} (ConjectureD.Analytic.kloostermanSum j J 0) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceHeight

[definition declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L50)

```lean
ℕ → ℝ
```

Definition:

```lean
fun (k : ℕ) => HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) (HMul.hMul.{0, 0, 0} 2 Real.pi)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceHeightWeight

[definition declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L47)

```lean
ℕ → ℂ
```

Definition:

```lean
fun (k : ℕ) => Inv.inv.{0} ↑√(ConjectureD.Analytic.laplaceHeight k)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceHeight_pos

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L52)

```lean
∀ (k : ℕ), LT.lt.{0} 0 (ConjectureD.Analytic.laplaceHeight k)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplacePoint

[definition declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L56)

```lean
ℕ → ℝ → UpperHalfPlane
```

Definition:

```lean
fun (k : ℕ) (x : ℝ) =>
  { coe := { re := x, im := ConjectureD.Analytic.laplaceHeight k },
    coe_im_pos := ConjectureD.Analytic.laplaceHeight_pos k }
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceReferenceMeasure

[definition declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L35)

```lean
ℤ → MeasureTheory.Measure.{0} ℝ
```

Definition:

```lean
fun (j : ℤ) =>
  MeasureTheory.Measure.withDensity.{0} (ConjectureD.Analytic.referenceMeasure j) fun (E : ℝ) =>
    ENNReal.ofReal (ConjectureD.Analytic.laplaceWeight E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceReferenceMeasure_ae_above_edge

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L238)

```lean
∀ (j : ℤ), ∀ᵐ (E : ℝ) ∂ConjectureD.Analytic.laplaceReferenceMeasure j, LT.lt.{0} (abs.{0} ↑j) E
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceReferenceMeasure_eq_withDensity

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L170)

```lean
∀ (j : ℤ),
  Eq.{1} (ConjectureD.Analytic.laplaceReferenceMeasure j)
    (MeasureTheory.Measure.withDensity.{0}
      (MeasureTheory.Measure.restrict.{0} MeasureTheory.MeasureSpace.volume.{0}
        (Set.Ioi.{0} (abs.{0} ↑j)))
      fun (E : ℝ) =>
      ENNReal.ofReal
        (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.laplaceWeight E)
          (ConjectureD.Analytic.referenceDensity j E)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceRegularizer

[definition declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L21)

```lean
ℝ → ℝ
```

Definition:

```lean
fun (E : ℝ) =>
  HMul.hMul.{0, 0, 0} (Real.exp (Neg.neg.{0} E)) (HSub.hSub.{0, 0, 0} 1 (Real.exp (Neg.neg.{0} E)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceRegularizer_ae_pos

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L232)

```lean
∀ (j : ℤ),
  ∀ᵐ (E : ℝ) ∂ConjectureD.Analytic.referenceMeasure j,
    LT.lt.{0} 0 (ConjectureD.Analytic.laplaceRegularizer E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceRegularizer_div_norm_identity

[theorem declaration](../../ConjectureD/Analytic/LaplaceWeight.lean#L79)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.AEStronglyMeasurable.{0, 0} f (ConjectureD.Analytic.energySpaceMeasure j) →
    Eq.{1}
      (MeasureTheory.eLpNorm.{0, 0}
        (fun (E : ℝ) => HDiv.hDiv.{0, 0, 0} (f E) ↑(ConjectureD.Analytic.laplaceRegularizer E)) 2
        (ConjectureD.Analytic.laplaceReferenceMeasure j))
      (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceRegularizer_energy_ae_pos

[theorem declaration](../../ConjectureD/Analytic/LaplaceWeight.lean#L75)

```lean
∀ (j : ℤ),
  ∀ᵐ (E : ℝ) ∂ConjectureD.Analytic.energySpaceMeasure j,
    LT.lt.{0} 0 (ConjectureD.Analytic.laplaceRegularizer E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceRegularizer_norm_identity

[theorem declaration](../../ConjectureD/Analytic/LaplaceWeight.lean#L67)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.AEStronglyMeasurable.{0, 0} f (ConjectureD.Analytic.energySpaceMeasure j) →
    Eq.{1}
      (MeasureTheory.eLpNorm.{0, 0}
        (fun (E : ℝ) => HMul.hMul.{0, 0, 0} (↑(ConjectureD.Analytic.laplaceRegularizer E)) (f E)) 2
        (ConjectureD.Analytic.energySpaceMeasure j))
      (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.laplaceReferenceMeasure j))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceRegularizer_pos

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L57)

```lean
∀ {E : ℝ}, LT.lt.{0} 0 E → LT.lt.{0} 0 (ConjectureD.Analytic.laplaceRegularizer E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceRegularizer_sq_le_energy_mul_exp

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L69)

```lean
∀ {E : ℝ},
  LE.le.{0} 0 E →
    LE.le.{0} (HPow.hPow.{0, 0, 0} (ConjectureD.Analytic.laplaceRegularizer E) 2)
      (HMul.hMul.{0, 0, 0} E (Real.exp (Neg.neg.{0} E)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceRegularizer_sq_le_exp

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L60)

```lean
∀ {E : ℝ},
  LE.le.{0} 0 E →
    LE.le.{0} (HPow.hPow.{0, 0, 0} (ConjectureD.Analytic.laplaceRegularizer E) 2)
      (Real.exp (Neg.neg.{0} E))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceRegularizer_weighted_integrableOn

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L205)

```lean
∀ (j : ℤ),
  MeasureTheory.IntegrableOn.{0, 0}
    (fun (E : ℝ) =>
      HDiv.hDiv.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (ConjectureD.Analytic.laplaceRegularizer E) 2)
          (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
        √(HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} E 2) (HPow.hPow.{0, 0, 0} (↑j) 2)))
    (Set.Ioi.{0} (abs.{0} ↑j)) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceTest

[definition declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L75)

```lean
ℕ → ℝ → ℝ
```

Definition:

```lean
fun (k : ℕ) (E : ℝ) =>
  HMul.hMul.{0, 0, 0} (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} (HAdd.hAdd.{0, 0, 0} (↑k) 1)) E))
    (HSub.hSub.{0, 0, 0} 1 (Real.exp (Neg.neg.{0} E)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceTest_eq_height_difference

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L78)

```lean
∀ (k : ℕ) (E : ℝ),
  Eq.{1} (ConjectureD.Analytic.laplaceTest k E)
    (HSub.hSub.{0, 0, 0}
      (Real.exp
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi)
            (ConjectureD.Analytic.laplaceHeight k))
          E))
      (Real.exp
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi)
            (ConjectureD.Analytic.laplaceHeight (HAdd.hAdd.{0, 0, 0} k 1)))
          E)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceTest_eq_regularizer_mul_pow

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L111)

```lean
∀ (k : ℕ) (E : ℝ),
  Eq.{1} (ConjectureD.Analytic.laplaceTest k E)
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} (Real.exp (Neg.neg.{0} E))
        (HSub.hSub.{0, 0, 0} 1 (Real.exp (Neg.neg.{0} E))))
      (HPow.hPow.{0, 0, 0} (Real.exp (Neg.neg.{0} E)) k))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceTest_le_energy

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L127)

```lean
∀ (k : ℕ) (E : ℝ),
  LE.le.{0} (ConjectureD.Analytic.laplaceTest k E)
    (HMul.hMul.{0, 0, 0} E
      (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} (HAdd.hAdd.{0, 0, 0} (↑k) 1)) E)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceTest_le_exp

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L135)

```lean
∀ (k : ℕ) (E : ℝ),
  LE.le.{0} (ConjectureD.Analytic.laplaceTest k E)
    (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} (HAdd.hAdd.{0, 0, 0} (↑k) 1)) E))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceTest_origin_atom

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L140)

```lean
∀ (k : ℕ),
  Eq.{1} (∫ (E : ℝ), ConjectureD.Analytic.laplaceTest k E ∂MeasureTheory.Measure.dirac.{0} 0) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceTest_pos

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L123)

```lean
∀ (k : ℕ) {E : ℝ}, LT.lt.{0} 0 E → LT.lt.{0} 0 (ConjectureD.Analytic.laplaceTest k E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceTest_zero

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L120)

```lean
∀ (k : ℕ), Eq.{1} (ConjectureD.Analytic.laplaceTest k 0) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceWeight

[definition declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L24)

```lean
ℝ → ℝ
```

Definition:

```lean
fun (E : ℝ) =>
  HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (ConjectureD.Analytic.laplaceRegularizer E) 2)
    (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceWeight_integrable_referenceMeasure

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L194)

```lean
∀ (j : ℤ),
  MeasureTheory.Integrable.{0, 0} ConjectureD.Analytic.laplaceWeight
    (ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.laplaceWeight_nonneg

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L53)

```lean
∀ (E : ℝ), LE.le.{0} 0 (ConjectureD.Analytic.laplaceWeight E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeDirichletSeries

[definition declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L159)

```lean
UpperHalfPlane → ℂ → ℂ
```

Definition:

```lean
fun (z : UpperHalfPlane) (s : ℂ) =>
  ∑' (v : Subtype.{1} fun (v : Fin 2 → ℤ) => Ne.{1} v 0),
    ConjectureD.Analytic.latticeDirichletTerm z s ↑v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeDirichletSeries_eq_tsum_all

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L173)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Eq.{1} (ConjectureD.Analytic.latticeDirichletSeries z s)
      (∑' (v : Fin 2 → ℤ), ConjectureD.Analytic.latticeDirichletTerm z s v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeDirichletSeries_eq_two_zeta_mul_poincare

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L192)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Eq.{1} (ConjectureD.Analytic.latticeDirichletSeries z s)
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 (riemannZeta (HMul.hMul.{0, 0, 0} 2 s)))
        (ConjectureD.Analytic.complexPoincareSeries 0 0 s z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeDirichletSeries_smul

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L211)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    ∀ (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ),
      Eq.{1} (ConjectureD.Analytic.latticeDirichletSeries (HSMul.hSMul.{0, 0, 0} g z) s)
        (ConjectureD.Analytic.latticeDirichletSeries z s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeDirichletTerm

[definition declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L85)

```lean
UpperHalfPlane → ℂ → (Fin 2 → ℤ) → ℂ
```

Definition:

```lean
fun (z : UpperHalfPlane) (s : ℂ) (v : Fin 2 → ℤ) =>
  HPow.hPow.{0, 0, 0} (↑(ConjectureD.Analytic.latticeEnergy z v)) (Neg.neg.{0} s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeDirichletTerm_eq_height

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L94)

```lean
∀ (z : UpperHalfPlane) (s : ℂ) (v : Fin 2 → ℤ),
  Eq.{1} (ConjectureD.Analytic.latticeDirichletTerm z s v)
    (HPow.hPow.{0, 0, 0}
      (↑(HDiv.hDiv.{0, 0, 0} z.im
          (Complex.normSq (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v 0) ↑z) ↑(v 1)))))
      s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeDirichletTerm_nsmul

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L123)

```lean
∀ (z : UpperHalfPlane) (s : ℂ) (n : ℕ) (v : Fin 2 → ℤ),
  Eq.{1} (ConjectureD.Analytic.latticeDirichletTerm z s (HSMul.hSMul.{0, 0, 0} n v))
    (HMul.hMul.{0, 0, 0}
      (HDiv.hDiv.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} (↑n) (HMul.hMul.{0, 0, 0} 2 s)))
      (ConjectureD.Analytic.latticeDirichletTerm z s v))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeDirichletTerm_zero

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L90)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  Ne.{1} s 0 → Eq.{1} (ConjectureD.Analytic.latticeDirichletTerm z s 0) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy

[definition declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L20)

```lean
UpperHalfPlane → (Fin 2 → ℤ) → ℝ
```

Definition:

```lean
fun (z : UpperHalfPlane) (v : Fin 2 → ℤ) =>
  HDiv.hDiv.{0, 0, 0} (Complex.normSq (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v 0) ↑z) ↑(v 1)))
    z.im
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_coordinate_lower

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L65)

```lean
∀ (z : UpperHalfPlane) (v : Fin 2 → ℤ),
  LE.le.{0}
    (HMul.hMul.{0, 0, 0}
      (HDiv.hDiv.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (EisensteinSeries.r z) 2) z.im)
        2)
      (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑(v 0)) 2) (HPow.hPow.{0, 0, 0} (↑(v 1)) 2)))
    (ConjectureD.Analytic.latticeEnergy z v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_eq_norm_sq

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L38)

```lean
∀ (z : UpperHalfPlane) (v : Fin 2 → ℤ),
  Eq.{1} (ConjectureD.Analytic.latticeEnergy z v)
    (HDiv.hDiv.{0, 0, 0}
      (HPow.hPow.{0, 0, 0}
        (Norm.norm.{0} (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v 0) ↑z) ↑(v 1))) 2)
      z.im)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_finTwo

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L76)

```lean
∀ (z : UpperHalfPlane) (m n : ℤ),
  Eq.{1}
    (ConjectureD.Analytic.latticeEnergy z
      (Matrix.vecCons.{0} m (Matrix.vecCons.{0} n Matrix.vecEmpty.{0})))
    (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} z.im (HPow.hPow.{0, 0, 0} (↑m) 2))
      (HDiv.hDiv.{0, 0, 0}
        (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑n) (HMul.hMul.{0, 0, 0} z.re ↑m)) 2) z.im))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_gap

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L125)

```lean
∀ (z : UpperHalfPlane),
  ∃ (c : ℝ),
    LT.lt.{0} 0 c ∧
      ∀ (v : Fin 2 → ℤ), Ne.{1} v 0 → LE.le.{0} c (ConjectureD.Analytic.latticeEnergy z v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_inv

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L81)

```lean
∀ (z : UpperHalfPlane) (v : Fin 2 → ℤ),
  Eq.{1} (Inv.inv.{0} (ConjectureD.Analytic.latticeEnergy z v))
    (HDiv.hDiv.{0, 0, 0} z.im
      (Complex.normSq (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v 0) ↑z) ↑(v 1))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_neg

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L67)

```lean
∀ (z : UpperHalfPlane) (v : Fin 2 → ℤ),
  Eq.{1} (ConjectureD.Analytic.latticeEnergy z (Neg.neg.{0} v))
    (ConjectureD.Analytic.latticeEnergy z v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_nonneg

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L45)

```lean
∀ (z : UpperHalfPlane) (v : Fin 2 → ℤ), LE.le.{0} 0 (ConjectureD.Analytic.latticeEnergy z v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_norm_lower

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L48)

```lean
∀ (z : UpperHalfPlane) (v : Fin 2 → ℤ),
  LE.le.{0}
    (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (EisensteinSeries.r z) 2) z.im)
      (HPow.hPow.{0, 0, 0} (Norm.norm.{0} v) 2))
    (ConjectureD.Analytic.latticeEnergy z v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_nsmul

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L72)

```lean
∀ (z : UpperHalfPlane) (n : ℕ) (v : Fin 2 → ℤ),
  Eq.{1} (ConjectureD.Analytic.latticeEnergy z (HSMul.hSMul.{0, 0, 0} n v))
    (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑n) 2) (ConjectureD.Analytic.latticeEnergy z v))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_pos

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L61)

```lean
∀ (z : UpperHalfPlane) {v : Fin 2 → ℤ},
  Ne.{1} v 0 → LT.lt.{0} 0 (ConjectureD.Analytic.latticeEnergy z v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_smul

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L134)

```lean
∀ (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (z : UpperHalfPlane) (v : Fin 2 → ℤ),
  Eq.{1} (ConjectureD.Analytic.latticeEnergy (HSMul.hSMul.{0, 0, 0} g z) v)
    (ConjectureD.Analytic.latticeEnergy z (Matrix.vecMul.{0, 0, 0} v ↑g))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_smul_eq

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L149)

```lean
∀ (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (z : UpperHalfPlane) (v : Fin 2 → ℤ),
  Eq.{1} (ConjectureD.Analytic.latticeEnergy (HSMul.hSMul.{0, 0, 0} g z) v)
    (ConjectureD.Analytic.latticeEnergy z ((ConjectureD.Analytic.latticeRowEquiv g) v))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeEnergy_zero

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L42)

```lean
∀ (z : UpperHalfPlane), Eq.{1} (ConjectureD.Analytic.latticeEnergy z 0) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeRowEquiv

[definition declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L24)

```lean
Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ → Equiv.{1, 1} (Fin 2 → ℤ) (Fin 2 → ℤ)
```

Definition:

```lean
fun (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) =>
  Equiv.mk.{1, 1} (fun (v : Fin 2 → ℤ) => Matrix.vecMul.{0, 0, 0} v ↑g)
    (fun (v : Fin 2 → ℤ) => Matrix.vecMul.{0, 0, 0} v ↑(Inv.inv.{0} g))
    (ConjectureD.Analytic.latticeRowEquiv._proof_1 g)
    (ConjectureD.Analytic.latticeRowEquiv._proof_2 g)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeRowEquiv_apply

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L35)

```lean
∀ (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (v : Fin 2 → ℤ),
  Eq.{1} ((ConjectureD.Analytic.latticeRowEquiv g) v) (Matrix.vecMul.{0, 0, 0} v ↑g)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeTheta

[definition declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L24)

```lean
UpperHalfPlane → ℝ → ℝ
```

Definition:

```lean
fun (z : UpperHalfPlane) (t : ℝ) => ∑' (v : Fin 2 → ℤ), ConjectureD.Analytic.latticeThetaTerm z t v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeThetaFEPair

[definition declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L23)

```lean
UpperHalfPlane → WeakFEPair.{0} ℂ
```

Definition:

```lean
fun (z : UpperHalfPlane) =>
  WeakFEPair.mk.{0} (fun (t : ℝ) => ↑(ConjectureD.Analytic.latticeTheta z t))
    (fun (t : ℝ) => ↑(ConjectureD.Analytic.latticeTheta z t)) 1 1 1 1
    (ConjectureD.Analytic.latticeThetaFEPair._proof_1 z)
    (ConjectureD.Analytic.latticeThetaFEPair._proof_1 z)
    ConjectureD.Analytic.latticeThetaFEPair._proof_2
    ConjectureD.Analytic.latticeThetaFEPair._proof_3
    (ConjectureD.Analytic.latticeThetaFEPair._proof_4 z)
    (ConjectureD.Analytic.latticeThetaFEPair._proof_5 z)
    (ConjectureD.Analytic.latticeThetaFEPair._proof_5 z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeThetaFEPair_smul

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L177)

```lean
∀ (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.latticeThetaFEPair (HSMul.hSMul.{0, 0, 0} g z))
    (ConjectureD.Analytic.latticeThetaFEPair z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeThetaFEPair_symm

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L47)

```lean
∀ (z : UpperHalfPlane),
  Eq.{1} (WeakFEPair.symm.{0} (ConjectureD.Analytic.latticeThetaFEPair z))
    (ConjectureD.Analytic.latticeThetaFEPair z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeThetaTerm

[definition declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L20)

```lean
UpperHalfPlane → ℝ → (Fin 2 → ℤ) → ℝ
```

Definition:

```lean
fun (z : UpperHalfPlane) (t : ℝ) (v : Fin 2 → ℤ) =>
  Real.exp
    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) t)
      (ConjectureD.Analytic.latticeEnergy z v))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeThetaTerm_le_horizontalLatticeGaussian

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L82)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y) {x : ℝ},
  Membership.mem.{0, 0} (Set.Icc.{0} 0 1) x →
    ∀ {t : ℝ},
      LE.le.{0} 0 t →
        ∀ (v : Fin 2 → ℤ),
          LE.le.{0}
            (ConjectureD.Analytic.latticeThetaTerm { coe := { re := x, im := y }, coe_im_pos := hy }
              t v)
            (Real.exp
              (HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
                  (ConjectureD.Analytic.horizontalLatticeEnergy y hy v))
                t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeThetaTerm_le_horizontal_gap_factor

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L121)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y) {x : ℝ},
  Membership.mem.{0, 0} (Set.Icc.{0} 0 1) x →
    ∀ {t : ℝ},
      LE.le.{0} 2 t →
        ∀ {v : Fin 2 → ℤ},
          Ne.{1} v 0 →
            LE.le.{0}
              (ConjectureD.Analytic.latticeThetaTerm
                { coe := { re := x, im := y }, coe_im_pos := hy } t v)
              (HMul.hMul.{0, 0, 0}
                (Real.exp
                  (HDiv.hDiv.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
                        (ConjectureD.Analytic.horizontalLatticeConstant y hy))
                      t)
                    2))
                (Real.exp
                  (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
                    (ConjectureD.Analytic.horizontalLatticeEnergy y hy v))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeThetaTerm_le_of_le

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L95)

```lean
∀ (z : UpperHalfPlane) {a t : ℝ},
  LE.le.{0} a t →
    ∀ (v : Fin 2 → ℤ),
      LE.le.{0} (ConjectureD.Analytic.latticeThetaTerm z t v)
        (ConjectureD.Analytic.latticeThetaTerm z a v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeThetaTerm_pos

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L37)

```lean
∀ (z : UpperHalfPlane) (t : ℝ) (v : Fin 2 → ℤ),
  LT.lt.{0} 0 (ConjectureD.Analytic.latticeThetaTerm z t v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeThetaTerm_zero

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L34)

```lean
∀ (z : UpperHalfPlane) (t : ℝ), Eq.{1} (ConjectureD.Analytic.latticeThetaTerm z t 0) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeTheta_eq_coordinateTheta

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L181)

```lean
∀ (z : UpperHalfPlane) {t : ℝ},
  LT.lt.{0} 0 t →
    Eq.{1} (↑(ConjectureD.Analytic.latticeTheta z t))
      (ConjectureD.Analytic.coordinateTheta z.re z.im t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeTheta_functional_equation

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L197)

```lean
∀ (z : UpperHalfPlane) {t : ℝ},
  LT.lt.{0} 0 t →
    Eq.{1} (ConjectureD.Analytic.latticeTheta z (HDiv.hDiv.{0, 0, 0} 1 t))
      (HMul.hMul.{0, 0, 0} t (ConjectureD.Analytic.latticeTheta z t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeTheta_hasSum

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L90)

```lean
∀ (z : UpperHalfPlane) {t : ℝ},
  LT.lt.{0} 0 t →
    HasSum.{0, 0} (ConjectureD.Analytic.latticeThetaTerm z t)
      (ConjectureD.Analytic.latticeTheta z t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeTheta_horizontal_fourier

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L259)

```lean
∀ {y t : ℝ} (hy : LT.lt.{0} 0 y),
  LT.lt.{0} 0 t →
    ∀ (j : ℤ),
      Eq.{1}
        (∫ (x : ℝ) in 0..1,
          HMul.hMul.{0, 0, 0}
            (↑(ConjectureD.Analytic.latticeTheta (ConjectureD.Analytic.horizontalPoint x hy) t))
            (ConjectureD.Analytic.horizontalFourierPhase j x))
        (HMul.hMul.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} 1 √(HDiv.hDiv.{0, 0, 0} t y)))
          (∑' (p : Prod.{0, 0} ℤ ℤ),
            ite.{1} (Eq.{1} (HMul.hMul.{0, 0, 0} p.1 p.2) j)
              (↑(ConjectureD.Analytic.rectangularGaussianWeight (HMul.hMul.{0, 0, 0} t y)
                  (HDiv.hDiv.{0, 0, 0} y t) p))
              0))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeTheta_smul

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L28)

```lean
∀ (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (z : UpperHalfPlane) (t : ℝ),
  Eq.{1} (ConjectureD.Analytic.latticeTheta (HSMul.hSMul.{0, 0, 0} g z) t)
    (ConjectureD.Analytic.latticeTheta z t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeTheta_sub_one_le_horizontalLatticeGaussian

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L132)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y) {x : ℝ},
  Membership.mem.{0, 0} (Set.Icc.{0} 0 1) x →
    ∀ {t : ℝ},
      LT.lt.{0} 0 t →
        LE.le.{0}
          (HSub.hSub.{0, 0, 0}
            (ConjectureD.Analytic.latticeTheta { coe := { re := x, im := y }, coe_im_pos := hy } t)
            1)
          (∑' (v : Subtype.{1} fun (v : Fin 2 → ℤ) => Ne.{1} v 0),
            Real.exp
              (HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
                  (ConjectureD.Analytic.horizontalLatticeEnergy y hy ↑v))
                t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeTheta_sub_one_le_horizontal_gap_factor

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L157)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y) {x : ℝ},
  Membership.mem.{0, 0} (Set.Icc.{0} 0 1) x →
    ∀ {t : ℝ},
      LE.le.{0} 2 t →
        LE.le.{0}
          (HSub.hSub.{0, 0, 0}
            (ConjectureD.Analytic.latticeTheta { coe := { re := x, im := y }, coe_im_pos := hy } t)
            1)
          (HMul.hMul.{0, 0, 0}
            (Real.exp
              (HDiv.hDiv.{0, 0, 0}
                (HMul.hMul.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
                    (ConjectureD.Analytic.horizontalLatticeConstant y hy))
                  t)
                2))
            (∑' (v : Subtype.{1} fun (v : Fin 2 → ℤ) => Ne.{1} v 0),
              Real.exp
                (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
                  (ConjectureD.Analytic.horizontalLatticeEnergy y hy ↑v))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.latticeTheta_tendstoUniformlyOn_Ici

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L103)

```lean
∀ (z : UpperHalfPlane) {a : ℝ},
  LT.lt.{0} 0 a →
    TendstoUniformlyOn.{0, 0, 0}
      (fun (F : Finset.{0} (Fin 2 → ℤ)) (t : ℝ) =>
        ∑ v ∈ F, ConjectureD.Analytic.latticeThetaTerm z t v)
      (ConjectureD.Analytic.latticeTheta z) Filter.atTop.{0} (Set.Ici.{0} a)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lintegral_cuspLift_norm_sq

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L67)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] (u : ℝ → E)
  {Y : ℝ},
  LT.lt.{0} 0 Y →
    Eq.{1}
      (∫⁻ (y : ℝ) in Set.Ici.{0} Y,
        ENNReal.ofReal
          (HDiv.hDiv.{0, 0, 0}
            (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (ConjectureD.Analytic.cuspLift.{u_1} u y)) 2)
            (HPow.hPow.{0, 0, 0} y 2)))
      (∫⁻ (t : ℝ) in Set.Ici.{0} (Real.log Y),
        ENNReal.ofReal (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (u t)) 2))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lintegral_cuspMeasure_cuspLift_norm_sq

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L91)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] (u : ℝ → E)
  {Y : ℝ},
  LT.lt.{0} 0 Y →
    Eq.{1}
      (∫⁻ (y : ℝ),
        ENNReal.ofReal
          (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (ConjectureD.Analytic.cuspLift.{u_1} u y))
            2) ∂ConjectureD.Analytic.cuspMeasure Y)
      (∫⁻ (t : ℝ) in Set.Ici.{0} (Real.log Y),
        ENNReal.ofReal (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (u t)) 2))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lintegral_log_weight_Ici

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L30)

```lean
∀ (g : ℝ → ENNReal) {Y : ℝ},
  LT.lt.{0} 0 Y →
    Eq.{1}
      (∫⁻ (y : ℝ) in Set.Ici.{0} Y,
        HMul.hMul.{0, 0, 0} (ENNReal.ofReal (Inv.inv.{0} y)) (g (Real.log y)))
      (∫⁻ (t : ℝ) in Set.Ici.{0} (Real.log Y), g t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.localRealTestL2

[definition declaration](../../ConjectureD/Analytic/GradientLocalDensity.lean#L57)

```lean
(μ : MeasureTheory.Measure.{0} ℂ) →
  [MeasureTheory.IsLocallyFiniteMeasure.{0} μ] →
    (φ : ℂ → ℝ) →
      ContDiff.{0, 0, 0} ℝ (↑Top.top.{0}) φ →
        HasCompactSupport.{0, 0} φ → ↥(MeasureTheory.Lp.{0, 0} ℂ 2 μ)
```

Definition:

```lean
fun (μ : MeasureTheory.Measure.{0} ℂ) [MeasureTheory.IsLocallyFiniteMeasure.{0} μ] (φ : ℂ → ℝ)
    (hφ : ContDiff.{0, 0, 0} ℝ (↑Top.top.{0}) φ) (hc : HasCompactSupport.{0, 0} φ) =>
  MeasureTheory.MemLp.toLp.{0, 0} (fun (z : ℂ) => ↑(φ z))
    (ConjectureD.Analytic.localRealTestL2._proof_2 μ φ hφ hc)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.localRealTestL2_ae

[theorem declaration](../../ConjectureD/Analytic/GradientLocalDensity.lean#L63)

```lean
∀ {μ : MeasureTheory.Measure.{0} ℂ} [inst : MeasureTheory.IsLocallyFiniteMeasure.{0} μ] (φ : ℂ → ℝ)
  (hφ : ContDiff.{0, 0, 0} ℝ (↑Top.top.{0}) φ) (hc : HasCompactSupport.{0, 0} φ),
  ↑↑(ConjectureD.Analytic.localRealTestL2 μ φ hφ hc) =ᵐ[μ] fun (z : ℂ) => ↑(φ z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.localRealTestL2_inner

[theorem declaration](../../ConjectureD/Analytic/GradientLocalDensity.lean#L68)

```lean
∀ {μ : MeasureTheory.Measure.{0} ℂ} [inst : MeasureTheory.IsLocallyFiniteMeasure.{0} μ] (φ : ℂ → ℝ)
  (hφ : ContDiff.{0, 0, 0} ℝ (↑Top.top.{0}) φ) (hc : HasCompactSupport.{0, 0} φ)
  (f : ↥(MeasureTheory.Lp.{0, 0} ℂ 2 μ)),
  Eq.{1} (Inner.inner.{0, 0} ℂ (ConjectureD.Analytic.localRealTestL2 μ φ hφ hc) f)
    (∫ (z : ℂ), HSMul.hSMul.{0, 0, 0} (φ z) (↑↑f z) ∂μ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.localRealTestL2_mem_span

[theorem declaration](../../ConjectureD/Analytic/GradientLocalDensity.lean#L83)

```lean
∀ {μ : MeasureTheory.Measure.{0} ℂ} [inst : MeasureTheory.IsLocallyFiniteMeasure.{0} μ]
  {U : Set.{0} ℂ} (φ : ℂ → ℝ) (hφ : ContDiff.{0, 0, 0} ℝ (↑Top.top.{0}) φ)
  (hc : HasCompactSupport.{0, 0} φ),
  tsupport.{0, 0} φ ⊆ U →
    Membership.mem.{0, 0} (ConjectureD.Analytic.localTestSpan μ U)
      (ConjectureD.Analytic.localRealTestL2 μ φ hφ hc)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.localTestSpan

[definition declaration](../../ConjectureD/Analytic/GradientLocalDensity.lean#L77)

```lean
(μ : MeasureTheory.Measure.{0} ℂ) →
  [MeasureTheory.IsLocallyFiniteMeasure.{0} μ] →
    Set.{0} ℂ → Submodule.{0, 0} ℂ ↥(MeasureTheory.Lp.{0, 0} ℂ 2 μ)
```

Definition:

```lean
fun (μ : MeasureTheory.Measure.{0} ℂ) [MeasureTheory.IsLocallyFiniteMeasure.{0} μ]
    (U : Set.{0} ℂ) =>
  Submodule.span.{0, 0} ℂ
    (Set.ofPred.{0} fun (f : ↥(MeasureTheory.Lp.{0, 0} ℂ 2 μ)) =>
      ∃ (φ : ℂ → ℝ) (hφ : ContDiff.{0, 0, 0} ℝ (↑Top.top.{0}) φ) (hc : HasCompactSupport.{0, 0} φ),
        tsupport.{0, 0} φ ⊆ U ∧ Eq.{1} f (ConjectureD.Analytic.localRealTestL2 μ φ hφ hc))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.localTestSpan_dense

[theorem declaration](../../ConjectureD/Analytic/GradientLocalDensity.lean#L88)

```lean
∀ {μ : MeasureTheory.Measure.{0} ℂ} [inst : MeasureTheory.IsLocallyFiniteMeasure.{0} μ]
  {U : Set.{0} ℂ},
  IsOpen.{0} U →
    (∀ᵐ (z : ℂ) ∂μ, Membership.mem.{0, 0} U z) → Dense.{0} ↑(ConjectureD.Analytic.localTestSpan μ U)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.localTest_L2_eq_zero

[theorem declaration](../../ConjectureD/Analytic/GradientLocalDensity.lean#L32)

```lean
∀ {μ : MeasureTheory.Measure.{0} ℂ} [MeasureTheory.IsLocallyFiniteMeasure.{0} μ] {U : Set.{0} ℂ}
  (f : ↥(MeasureTheory.Lp.{0, 0} ℂ 2 μ)),
  IsOpen.{0} U →
    (∀ᵐ (z : ℂ) ∂μ, Membership.mem.{0, 0} U z) →
      (∀ (φ : ℂ → ℝ),
          ContDiff.{0, 0, 0} ℝ (↑Top.top.{0}) φ →
            HasCompactSupport.{0, 0} φ →
              tsupport.{0, 0} φ ⊆ U →
                Eq.{1} (∫ (z : ℂ), HSMul.hSMul.{0, 0, 0} (φ z) (↑↑f z) ∂μ) 0) →
        Eq.{1} f 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.localTest_ae_eq_zero

[theorem declaration](../../ConjectureD/Analytic/GradientLocalDensity.lean#L23)

```lean
∀ {μ : MeasureTheory.Measure.{0} ℂ} [MeasureTheory.IsLocallyFiniteMeasure.{0} μ] {U : Set.{0} ℂ}
  {f : ℂ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 μ →
    IsOpen.{0} U →
      (∀ᵐ (z : ℂ) ∂μ, Membership.mem.{0, 0} U z) →
        (∀ (φ : ℂ → ℝ),
            ContDiff.{0, 0, 0} ℝ (↑Top.top.{0}) φ →
              HasCompactSupport.{0, 0} φ →
                tsupport.{0, 0} φ ⊆ U →
                  Eq.{1} (∫ (z : ℂ), HSMul.hSMul.{0, 0, 0} (φ z) (f z) ∂μ) 0) →
          f =ᵐ[μ] 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandContinuousForm

[definition declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L169)

```lean
{ι : Type u_1} →
  [inst : Fintype.{u_1} ι] →
    (j : ι → ℤ) →
      (B : ℝ) →
        (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ) →
          {C : ℝ} →
            LE.le.{0} 0 C →
              (∀ (i l : ι),
                  MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
                    (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
                      (ConjectureD.Analytic.referenceMeasure (j l)))) →
                (∀ (i l : ι),
                    ∀ᵐ (p :
                      Prod.{0, 0} ℝ
                        ℝ) ∂MeasureTheory.Measure.prod.{0, 0}
                        (ConjectureD.Analytic.referenceMeasure (j i))
                        (ConjectureD.Analytic.referenceMeasure (j l)),
                      LE.le.{0} (Norm.norm.{0} (K i l p))
                        (HMul.hMul.{0, 0, 0} C
                          (HAdd.hAdd.{0, 0, 0}
                            (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                            (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
                  ContinuousLinearMap.{0, 0, u_1, u_1} (starRingEnd.{0} ℂ)
                    (ConjectureD.Analytic.LowBandHilbert.{u_1} j B)
                    (ContinuousLinearMap.{0, 0, u_1, 0} (RingHom.id.{0} ℂ)
                      (ConjectureD.Analytic.LowBandHilbert.{u_1} j B) ℂ)
```

Universe parameters: `u_1`.

Definition:

```lean
fun {ι : Type u_1} [Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ) {C : ℝ}
    (hC : LE.le.{0} 0 C)
    (hK :
      ∀ (i l : ι),
        MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l))))
    (hbound :
      ∀ (i l : ι),
        ∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l)),
          LE.le.{0} (Norm.norm.{0} (K i l p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) =>
  ConjectureD.Analytic.boundedSesquilinearForm.{u_1}
    (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K)
    (ConjectureD.Analytic.lowBandHilbertForm_add_left.{u_1} j B K hC hK hbound)
    (ConjectureD.Analytic.lowBandHilbertForm_smul_left.{u_1} j B K)
    (ConjectureD.Analytic.lowBandHilbertForm_add_right.{u_1} j B K hC hK hbound)
    (ConjectureD.Analytic.lowBandHilbertForm_smul_right.{u_1} j B K)
    (ConjectureD.Analytic.lowBandOperatorBound.{u_1} j B C)
    (ConjectureD.Analytic.lowBandHilbertForm_norm_le.{u_1} j B K hC hK hbound)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandContinuousForm_apply

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L179)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  {C : ℝ} (hC : LE.le.{0} 0 C)
  (hK :
    ∀ (i l : ι),
      MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l))))
  (hbound :
    ∀ (i l : ι),
      ∀ᵐ (p :
        Prod.{0, 0} ℝ
          ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l)),
        LE.le.{0} (Norm.norm.{0} (K i l p))
          (HMul.hMul.{0, 0, 0} C
            (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
              (HMul.hMul.{0, 0, 0} √p.1 √p.2))))
  (f g : ConjectureD.Analytic.LowBandHilbert.{u_1} j B),
  Eq.{1} (((ConjectureD.Analytic.lowBandContinuousForm.{u_1} j B K hC hK hbound) f) g)
    (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f g)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandHilbertForm

[definition declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L97)

```lean
{ι : Type u_1} →
  [inst : Fintype.{u_1} ι] →
    (j : ι → ℤ) →
      (B : ℝ) →
        (ι → ι → Prod.{0, 0} ℝ ℝ → ℂ) →
          ConjectureD.Analytic.LowBandHilbert.{u_1} j B →
            ConjectureD.Analytic.LowBandHilbert.{u_1} j B → ℂ
```

Universe parameters: `u_1`.

Definition:

```lean
fun {ι : Type u_1} [Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
    (f g : ConjectureD.Analytic.LowBandHilbert.{u_1} j B) =>
  ∑ i : ι,
    ∑ l : ι,
      ConjectureD.Analytic.lowBandKernelPairing (j i) (j l) B (K i l) ↑↑(WithLp.ofLp.{u_1} f i)
        ↑↑(WithLp.ofLp.{u_1} g l)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandHilbertForm_add_left

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L126)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  {C : ℝ},
  LE.le.{0} 0 C →
    (∀ (i l : ι),
        MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l)))) →
      (∀ (i l : ι),
          ∀ᵐ (p :
            Prod.{0, 0} ℝ
              ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
              (ConjectureD.Analytic.referenceMeasure (j l)),
            LE.le.{0} (Norm.norm.{0} (K i l p))
              (HMul.hMul.{0, 0, 0} C
                (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                  (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        ∀ (f₁ f₂ g : ConjectureD.Analytic.LowBandHilbert.{u_1} j B),
          Eq.{1}
            (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K (HAdd.hAdd.{u_1, u_1, u_1} f₁ f₂)
              g)
            (HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f₁ g)
              (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f₂ g))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandHilbertForm_add_right

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L133)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  {C : ℝ},
  LE.le.{0} 0 C →
    (∀ (i l : ι),
        MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l)))) →
      (∀ (i l : ι),
          ∀ᵐ (p :
            Prod.{0, 0} ℝ
              ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
              (ConjectureD.Analytic.referenceMeasure (j l)),
            LE.le.{0} (Norm.norm.{0} (K i l p))
              (HMul.hMul.{0, 0, 0} C
                (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                  (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        ∀ (f g₁ g₂ : ConjectureD.Analytic.LowBandHilbert.{u_1} j B),
          Eq.{1}
            (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f
              (HAdd.hAdd.{u_1, u_1, u_1} g₁ g₂))
            (HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f g₁)
              (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f g₂))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandHilbertForm_hermitian

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L199)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ),
  (∀ (i l : ι),
      ∀ᵐ (p :
        Prod.{0, 0} ℝ
          ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l)),
        Eq.{1} ((starRingEnd.{0} ℂ) (K l i (Prod.swap.{0, 0} p))) (K i l p)) →
    ∀ (f g : ConjectureD.Analytic.LowBandHilbert.{u_1} j B),
      Eq.{1} ((starRingEnd.{0} ℂ) (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K g f))
        (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f g)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandHilbertForm_norm_le

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L150)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  {C : ℝ},
  LE.le.{0} 0 C →
    (∀ (i l : ι),
        MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l)))) →
      (∀ (i l : ι),
          ∀ᵐ (p :
            Prod.{0, 0} ℝ
              ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
              (ConjectureD.Analytic.referenceMeasure (j l)),
            LE.le.{0} (Norm.norm.{0} (K i l p))
              (HMul.hMul.{0, 0, 0} C
                (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                  (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        ∀ (f g : ConjectureD.Analytic.LowBandHilbert.{u_1} j B),
          LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f g))
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.lowBandOperatorBound.{u_1} j B C)
                (Norm.norm.{u_1} f))
              (Norm.norm.{u_1} g))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandHilbertForm_smul_left

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L139)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  (c : ℂ) (f g : ConjectureD.Analytic.LowBandHilbert.{u_1} j B),
  Eq.{1} (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K (HSMul.hSMul.{0, u_1, u_1} c f) g)
    (HMul.hMul.{0, 0, 0} ((starRingEnd.{0} ℂ) c)
      (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f g))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandHilbertForm_smul_right

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L144)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  (c : ℂ) (f g : ConjectureD.Analytic.LowBandHilbert.{u_1} j B),
  Eq.{1} (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f (HSMul.hSMul.{0, u_1, u_1} c g))
    (HMul.hMul.{0, 0, 0} c (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f g))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandHilbert_norm_sq_eq_integral

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L226)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ)
  (f : ConjectureD.Analytic.LowBandHilbert.{u_1} j B),
  Eq.{1} (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} f) 2)
    (∑ i : ι,
      ∫ (E : ℝ) in Set.Ioo.{0} (abs.{0} ↑(j i)) B,
        HPow.hPow.{0, 0, 0} (Norm.norm.{0} (↑↑(WithLp.ofLp.{u_1} f i) E))
          2 ∂ConjectureD.Analytic.referenceMeasure (j i))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandHilbert_quadratic_eq

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L232)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  (f : ConjectureD.Analytic.LowBandHilbert.{u_1} j B),
  Eq.{1}
    (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} f) 2)
      (ConjectureD.Analytic.lowBandHilbertForm.{u_1} j B K f f).re)
    (ConjectureD.Analytic.lowBandIdentityPlusKernelQuadratic.{u_1} j B K fun (i : ι) =>
      ↑↑(WithLp.ofLp.{u_1} f i))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandIdentityPlusKernelQuadratic

[definition declaration](../../ConjectureD/Analytic/PositiveCompression.lean#L131)

```lean
{ι : Type u_1} → [Fintype.{u_1} ι] → (ι → ℤ) → ℝ → (ι → ι → Prod.{0, 0} ℝ ℝ → ℂ) → (ι → ℝ → ℂ) → ℝ
```

Universe parameters: `u_1`.

Definition:

```lean
fun {ι : Type u_1} [Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
    (f : ι → ℝ → ℂ) =>
  HAdd.hAdd.{0, 0, 0}
    (∑ i : ι,
      ∫ (E : ℝ) in Set.Ioo.{0} (abs.{0} ↑(j i)) B,
        HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f i E)) 2 ∂ConjectureD.Analytic.referenceMeasure (j i))
    (∑ i : ι,
      ∑ l : ι, (ConjectureD.Analytic.lowBandKernelPairing (j i) (j l) B (K i l) (f i) (f l)).re)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandIdentityPlusKernelQuadratic_nonneg_of_finiteLaplace

[theorem declaration](../../ConjectureD/Analytic/PositiveCompression.lean#L144)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  {C : ℝ},
  LE.le.{0} 0 C →
    (∀ (i l : ι),
        MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l)))) →
      (∀ (i l : ι),
          ∀ᵐ (p :
            Prod.{0, 0} ℝ
              ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
              (ConjectureD.Analytic.referenceMeasure (j l)),
            LE.le.{0} (Norm.norm.{0} (K i l p))
              (HMul.hMul.{0, 0, 0} C
                (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                  (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        (∀ (m : ι → ℕ) (c : (i : ι) → Fin (m i) → ℂ),
            LE.le.{0} 0
              (ConjectureD.Analytic.identityPlusKernelQuadratic.{u_1} j K fun (i : ι) =>
                ConjectureD.Analytic.finiteLaplaceSum (c i))) →
          ∀ (f : ι → ℝ → ℂ),
            (∀ (i : ι),
                MeasureTheory.MemLp.{0, 0} (f i) 2
                  (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure (j i))
                    (Set.Ioo.{0} (abs.{0} ↑(j i)) B))) →
              LE.le.{0} 0 (ConjectureD.Analytic.lowBandIdentityPlusKernelQuadratic.{u_1} j B K f)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelOperator

[definition declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L183)

```lean
{ι : Type u_1} →
  [inst : Fintype.{u_1} ι] →
    (j : ι → ℤ) →
      (B : ℝ) →
        (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ) →
          {C : ℝ} →
            LE.le.{0} 0 C →
              (∀ (i l : ι),
                  MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
                    (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
                      (ConjectureD.Analytic.referenceMeasure (j l)))) →
                (∀ (i l : ι),
                    ∀ᵐ (p :
                      Prod.{0, 0} ℝ
                        ℝ) ∂MeasureTheory.Measure.prod.{0, 0}
                        (ConjectureD.Analytic.referenceMeasure (j i))
                        (ConjectureD.Analytic.referenceMeasure (j l)),
                      LE.le.{0} (Norm.norm.{0} (K i l p))
                        (HMul.hMul.{0, 0, 0} C
                          (HAdd.hAdd.{0, 0, 0}
                            (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                            (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
                  ContinuousLinearMap.{0, 0, u_1, u_1} (RingHom.id.{0} ℂ)
                    (ConjectureD.Analytic.LowBandHilbert.{u_1} j B)
                    (ConjectureD.Analytic.LowBandHilbert.{u_1} j B)
```

Universe parameters: `u_1`.

Definition:

```lean
fun {ι : Type u_1} [Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ) {C : ℝ}
    (hC : LE.le.{0} 0 C)
    (hK :
      ∀ (i l : ι),
        MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l))))
    (hbound :
      ∀ (i l : ι),
        ∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l)),
          LE.le.{0} (Norm.norm.{0} (K i l p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) =>
  ConjectureD.Analytic.sesquilinearOperator.{u_1}
    (ConjectureD.Analytic.lowBandContinuousForm.{u_1} j B K hC hK hbound)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelPairing

[definition declaration](../../ConjectureD/Analytic/LowBandForm.lean#L21)

```lean
ℤ → ℤ → ℝ → (Prod.{0, 0} ℝ ℝ → ℂ) → (ℝ → ℂ) → (ℝ → ℂ) → ℂ
```

Definition:

```lean
fun (j J : ℤ) (B : ℝ) (K : Prod.{0, 0} ℝ ℝ → ℂ) (f g : ℝ → ℂ) =>
  ∫ (p : Prod.{0, 0} ℝ ℝ),
    ConjectureD.Analytic.weakKernelIntegrand K f g
      p ∂MeasureTheory.Measure.prod.{0, 0}
      (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
        (Set.Ioo.{0} (abs.{0} ↑j) B))
      (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure J)
        (Set.Ioo.{0} (abs.{0} ↑J) B))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelPairing_Lp_norm_le

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L89)

```lean
∀ {j J : ℤ} {B C : ℝ} {K : Prod.{0, 0} ℝ ℝ → ℂ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      (∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J),
          LE.le.{0} (Norm.norm.{0} (K p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        ∀ (f : ConjectureD.Analytic.LowBandRow j B) (g : ConjectureD.Analytic.LowBandRow J B),
          LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑f ↑↑g))
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0} C (ConjectureD.Analytic.weakKernelMomentConstant j J))
                  (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 (abs.{0} B)) 4))
                (Norm.norm.{0} f))
              (Norm.norm.{0} g))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelPairing_add_left

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L38)

```lean
∀ {j J : ℤ} {B C : ℝ} {K : Prod.{0, 0} ℝ ℝ → ℂ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      (∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J),
          LE.le.{0} (Norm.norm.{0} (K p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        ∀ (f₁ f₂ : ConjectureD.Analytic.LowBandRow j B) (g : ConjectureD.Analytic.LowBandRow J B),
          Eq.{1}
            (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑(HAdd.hAdd.{0, 0, 0} f₁ f₂) ↑↑g)
            (HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑f₁ ↑↑g)
              (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑f₂ ↑↑g))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelPairing_add_right

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L52)

```lean
∀ {j J : ℤ} {B C : ℝ} {K : Prod.{0, 0} ℝ ℝ → ℂ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      (∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J),
          LE.le.{0} (Norm.norm.{0} (K p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        ∀ (f : ConjectureD.Analytic.LowBandRow j B) (g₁ g₂ : ConjectureD.Analytic.LowBandRow J B),
          Eq.{1}
            (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑f ↑↑(HAdd.hAdd.{0, 0, 0} g₁ g₂))
            (HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑f ↑↑g₁)
              (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑f ↑↑g₂))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelPairing_congr_ae

[theorem declaration](../../ConjectureD/Analytic/LowBandOperatorSymmetry.lean#L18)

```lean
∀ {j J : ℤ} {B : ℝ} {K : Prod.{0, 0} ℝ ℝ → ℂ} {f f' g g' : ℝ → ℂ},
  f =ᵐ[MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
        (Set.Ioo.{0} (abs.{0} ↑j) B)]
      f' →
    g =ᵐ[MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure J)
          (Set.Ioo.{0} (abs.{0} ↑J) B)]
        g' →
      Eq.{1} (ConjectureD.Analytic.lowBandKernelPairing j J B K f g)
        (ConjectureD.Analytic.lowBandKernelPairing j J B K f' g')
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelPairing_conj_swap

[theorem declaration](../../ConjectureD/Analytic/LowBandOperatorSymmetry.lean#L41)

```lean
∀ {j J : ℤ} {B : ℝ} {K L : Prod.{0, 0} ℝ ℝ → ℂ} (f g : ℝ → ℂ),
  (∀ᵐ (p :
      Prod.{0, 0} ℝ
        ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
        (ConjectureD.Analytic.referenceMeasure J),
      Eq.{1} ((starRingEnd.{0} ℂ) (L (Prod.swap.{0, 0} p))) (K p)) →
    Eq.{1} ((starRingEnd.{0} ℂ) (ConjectureD.Analytic.lowBandKernelPairing J j B L g f))
      (ConjectureD.Analytic.lowBandKernelPairing j J B K f g)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelPairing_hermitian_integrable

[theorem declaration](../../ConjectureD/Analytic/LowBandOperatorSymmetry.lean#L59)

```lean
∀ {j J : ℤ} {B C : ℝ} {K L : Prod.{0, 0} ℝ ℝ → ℂ} {f g : ℝ → ℂ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      MeasureTheory.AEStronglyMeasurable.{0, 0} L
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure J)
            (ConjectureD.Analytic.referenceMeasure j)) →
        (∀ᵐ (p :
            Prod.{0, 0} ℝ
              ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
              (ConjectureD.Analytic.referenceMeasure J),
            LE.le.{0} (Norm.norm.{0} (K p))
              (HMul.hMul.{0, 0, 0} C
                (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                  (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
          (∀ᵐ (p :
              Prod.{0, 0} ℝ
                ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure J)
                (ConjectureD.Analytic.referenceMeasure j),
              LE.le.{0} (Norm.norm.{0} (L p))
                (HMul.hMul.{0, 0, 0} C
                  (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑J) (abs.{0} ↑j))
                    (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
            (∀ᵐ (p :
                Prod.{0, 0} ℝ
                  ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
                  (ConjectureD.Analytic.referenceMeasure J),
                Eq.{1} ((starRingEnd.{0} ℂ) (L (Prod.swap.{0, 0} p))) (K p)) →
              MeasureTheory.MemLp.{0, 0} f 2
                  (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
                    (Set.Ioo.{0} (abs.{0} ↑j) B)) →
                MeasureTheory.MemLp.{0, 0} g 2
                    (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure J)
                      (Set.Ioo.{0} (abs.{0} ↑J) B)) →
                  MeasureTheory.Integrable.{0, 0} (ConjectureD.Analytic.weakKernelIntegrand K f g)
                      (MeasureTheory.Measure.prod.{0, 0}
                        (MeasureTheory.Measure.restrict.{0}
                          (ConjectureD.Analytic.referenceMeasure j) (Set.Ioo.{0} (abs.{0} ↑j) B))
                        (MeasureTheory.Measure.restrict.{0}
                          (ConjectureD.Analytic.referenceMeasure J) (Set.Ioo.{0} (abs.{0} ↑J) B))) ∧
                    MeasureTheory.Integrable.{0, 0} (ConjectureD.Analytic.weakKernelIntegrand L g f)
                        (MeasureTheory.Measure.prod.{0, 0}
                          (MeasureTheory.Measure.restrict.{0}
                            (ConjectureD.Analytic.referenceMeasure J) (Set.Ioo.{0} (abs.{0} ↑J) B))
                          (MeasureTheory.Measure.restrict.{0}
                            (ConjectureD.Analytic.referenceMeasure j)
                            (Set.Ioo.{0} (abs.{0} ↑j) B))) ∧
                      Eq.{1}
                        ((starRingEnd.{0} ℂ)
                          (ConjectureD.Analytic.lowBandKernelPairing J j B L g f))
                        (ConjectureD.Analytic.lowBandKernelPairing j J B K f g)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelPairing_norm_le

[theorem declaration](../../ConjectureD/Analytic/LowBandForm.lean#L102)

```lean
∀ {j J : ℤ} {B C : ℝ} {K : Prod.{0, 0} ℝ ℝ → ℂ} {f g : ℝ → ℂ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      (∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J),
          LE.le.{0} (Norm.norm.{0} (K p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        MeasureTheory.MemLp.{0, 0} f 2
            (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
              (Set.Ioo.{0} (abs.{0} ↑j) B)) →
          MeasureTheory.MemLp.{0, 0} g 2
              (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure J)
                (Set.Ioo.{0} (abs.{0} ↑J) B)) →
            LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.lowBandKernelPairing j J B K f g))
              (HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0} C (ConjectureD.Analytic.weakKernelMomentConstant j J))
                    (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 (abs.{0} B)) 4))
                  (MeasureTheory.eLpNorm.{0, 0} f 2
                      (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
                        (Set.Ioo.{0} (abs.{0} ↑j) B))).toReal)
                (MeasureTheory.eLpNorm.{0, 0} g 2
                    (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure J)
                      (Set.Ioo.{0} (abs.{0} ↑J) B))).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelPairing_smul_left

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L65)

```lean
∀ {j J : ℤ} {B : ℝ} {K : Prod.{0, 0} ℝ ℝ → ℂ} (c : ℂ) (f : ConjectureD.Analytic.LowBandRow j B)
  (g : ConjectureD.Analytic.LowBandRow J B),
  Eq.{1} (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑(HSMul.hSMul.{0, 0, 0} c f) ↑↑g)
    (HMul.hMul.{0, 0, 0} ((starRingEnd.{0} ℂ) c)
      (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑f ↑↑g))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernelPairing_smul_right

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L76)

```lean
∀ {j J : ℤ} {B : ℝ} {K : Prod.{0, 0} ℝ ℝ → ℂ} (c : ℂ) (f : ConjectureD.Analytic.LowBandRow j B)
  (g : ConjectureD.Analytic.LowBandRow J B),
  Eq.{1} (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑f ↑↑(HSMul.hSMul.{0, 0, 0} c g))
    (HMul.hMul.{0, 0, 0} c (ConjectureD.Analytic.lowBandKernelPairing j J B K ↑↑f ↑↑g))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernel_ae_hermitian

[theorem declaration](../../ConjectureD/Analytic/LowBandOperatorSymmetry.lean#L30)

```lean
∀ {j J : ℤ} {B : ℝ} {K L : Prod.{0, 0} ℝ ℝ → ℂ},
  (∀ᵐ (p :
      Prod.{0, 0} ℝ
        ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
        (ConjectureD.Analytic.referenceMeasure J),
      Eq.{1} ((starRingEnd.{0} ℂ) (L (Prod.swap.{0, 0} p))) (K p)) →
    ∀ᵐ (p :
      Prod.{0, 0} ℝ
        ℝ) ∂MeasureTheory.Measure.prod.{0, 0}
        (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
          (Set.Ioo.{0} (abs.{0} ↑j) B))
        (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure J)
          (Set.Ioo.{0} (abs.{0} ↑J) B)),
      Eq.{1} ((starRingEnd.{0} ℂ) (L (Prod.swap.{0, 0} p))) (K p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandKernel_integrable

[theorem declaration](../../ConjectureD/Analytic/LowBandForm.lean#L72)

```lean
∀ {j J : ℤ} {B C : ℝ} {K : Prod.{0, 0} ℝ ℝ → ℂ} {f g : ℝ → ℂ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      (∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J),
          LE.le.{0} (Norm.norm.{0} (K p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        MeasureTheory.MemLp.{0, 0} f 2
            (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
              (Set.Ioo.{0} (abs.{0} ↑j) B)) →
          MeasureTheory.MemLp.{0, 0} g 2
              (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure J)
                (Set.Ioo.{0} (abs.{0} ↑J) B)) →
            MeasureTheory.Integrable.{0, 0} (ConjectureD.Analytic.weakKernelIntegrand K f g)
              (MeasureTheory.Measure.prod.{0, 0}
                (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
                  (Set.Ioo.{0} (abs.{0} ↑j) B))
                (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure J)
                  (Set.Ioo.{0} (abs.{0} ↑J) B)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandOperatorBound

[definition declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L103)

```lean
{ι : Type u_1} → [Fintype.{u_1} ι] → (ι → ℤ) → ℝ → ℝ → ℝ
```

Universe parameters: `u_1`.

Definition:

```lean
fun {ι : Type u_1} [Fintype.{u_1} ι] (j : ι → ℤ) (B C : ℝ) =>
  ∑ i : ι,
    ∑ l : ι,
      HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} C (ConjectureD.Analytic.weakKernelMomentConstant (j i) (j l)))
        (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 (abs.{0} B)) 4)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandOperatorBound_nonneg

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L107)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) {C : ℝ},
  LE.le.{0} 0 C → LE.le.{0} 0 (ConjectureD.Analytic.lowBandOperatorBound.{u_1} j B C)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBandRow_norm_sq_eq_integral

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L220)

```lean
∀ {ι : Type u_1} (j : ι → ℤ) (B : ℝ) (i : ι) (f : ConjectureD.Analytic.LowBandRow (j i) B),
  Eq.{1} (HPow.hPow.{0, 0, 0} (Norm.norm.{0} f) 2)
    (∫ (E : ℝ) in Set.Ioo.{0} (abs.{0} ↑(j i)) B,
      HPow.hPow.{0, 0, 0} (Norm.norm.{0} (↑↑f E)) 2 ∂ConjectureD.Analytic.referenceMeasure (j i))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.lowBand_integrable_and_nonneg_of_finiteLaplace

[theorem declaration](../../ConjectureD/Analytic/PositiveCompression.lean#L162)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  {C : ℝ},
  LE.le.{0} 0 C →
    (∀ (i l : ι),
        MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
            (ConjectureD.Analytic.referenceMeasure (j l)))) →
      (∀ (i l : ι),
          ∀ᵐ (p :
            Prod.{0, 0} ℝ
              ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
              (ConjectureD.Analytic.referenceMeasure (j l)),
            LE.le.{0} (Norm.norm.{0} (K i l p))
              (HMul.hMul.{0, 0, 0} C
                (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
                  (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        (∀ (m : ι → ℕ) (c : (i : ι) → Fin (m i) → ℂ),
            LE.le.{0} 0
              (ConjectureD.Analytic.identityPlusKernelQuadratic.{u_1} j K fun (i : ι) =>
                ConjectureD.Analytic.finiteLaplaceSum (c i))) →
          ∀ (f : ι → ℝ → ℂ),
            (∀ (i : ι),
                MeasureTheory.MemLp.{0, 0} (f i) 2
                  (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure (j i))
                    (Set.Ioo.{0} (abs.{0} ↑(j i)) B))) →
              (∀ (i : ι),
                  MeasureTheory.Integrable.{0, 0}
                    (fun (E : ℝ) => HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f i E)) 2)
                    (MeasureTheory.Measure.restrict.{0}
                      (ConjectureD.Analytic.referenceMeasure (j i))
                      (Set.Ioo.{0} (abs.{0} ↑(j i)) B))) ∧
                (∀ (i l : ι),
                    MeasureTheory.Integrable.{0, 0}
                      (ConjectureD.Analytic.weakKernelIntegrand (K i l) (f i) (f l))
                      (MeasureTheory.Measure.prod.{0, 0}
                        (MeasureTheory.Measure.restrict.{0}
                          (ConjectureD.Analytic.referenceMeasure (j i))
                          (Set.Ioo.{0} (abs.{0} ↑(j i)) B))
                        (MeasureTheory.Measure.restrict.{0}
                          (ConjectureD.Analytic.referenceMeasure (j l))
                          (Set.Ioo.{0} (abs.{0} ↑(j l)) B)))) ∧
                  LE.le.{0} 0
                    (ConjectureD.Analytic.lowBandIdentityPlusKernelQuadratic.{u_1} j B K f)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.map_comap_subtype_eq_of_ae_support

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L180)

```lean
∀ {α : Type u_1} [inst : MeasurableSpace.{u_1} α] {s : Set.{u_1} α},
  MeasurableSet.{u_1} s →
    ∀ {μ : MeasureTheory.Measure.{u_1} α},
      (∀ᵐ (x : α) ∂μ, Membership.mem.{u_1, u_1} s x) →
        Eq.{u_1 + 1}
          (MeasureTheory.Measure.map.{u_1, u_1} Subtype.val.{u_1 + 1}
            (MeasureTheory.Measure.comap.{u_1, u_1} Subtype.val.{u_1 + 1} μ))
          μ
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.measurableEmbedding_energyExpMap

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L94)

```lean
∀ {a : ℝ} (ha : LE.le.{0} 0 a), MeasurableEmbedding.{0, 0} (ConjectureD.Analytic.energyExpMap ha)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.measurableSet_fd

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L27)

```lean
MeasurableSet.{0} ModularGroup.fd
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.measurable_cuspLift

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L138)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E]
  [inst_2 : MeasurableSpace.{u_1} E] [BorelSpace.{u_1} E] [SecondCountableTopology.{u_1} E]
  {u : ℝ → E}, Measurable.{0, u_1} u → Measurable.{0, u_1} (ConjectureD.Analytic.cuspLift.{u_1} u)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.measurable_referenceDensity

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L46)

```lean
∀ (j : ℤ), Measurable.{0, 0} (ConjectureD.Analytic.referenceDensity j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.memLp_div_laplaceRegularizer

[theorem declaration](../../ConjectureD/Analytic/LaplaceWeight.lean#L93)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.MemLp.{0, 0}
      (fun (E : ℝ) => HDiv.hDiv.{0, 0, 0} (f E) ↑(ConjectureD.Analytic.laplaceRegularizer E)) 2
      (ConjectureD.Analytic.laplaceReferenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.memLp_energyCompactification

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L122)

```lean
∀ {a : ℝ} (ha : LE.le.{0} 0 a) {μ : MeasureTheory.Measure.{0} ↑(Set.Ioi.{0} a)} {p : ENNReal}
  {f : ↑(Set.Ioi.{0} a) → ℂ},
  MeasureTheory.MemLp.{0, 0} f p μ →
    MeasureTheory.MemLp.{0, 0} (ConjectureD.Analytic.energyCompactification ha f) p
      (MeasureTheory.Measure.map.{0, 0} (ConjectureD.Analytic.energyExpMap ha) μ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.memLp_energyExpMap

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L137)

```lean
∀ {a : ℝ} (ha : LE.le.{0} 0 a) {μ : MeasureTheory.Measure.{0} ↑(Set.Ioi.{0} a)} {p : ENNReal}
  {g : ↑(Set.Icc.{0} 0 1) → ℂ},
  MeasureTheory.MemLp.{0, 0} g p
      (MeasureTheory.Measure.map.{0, 0} (ConjectureD.Analytic.energyExpMap ha) μ) →
    MeasureTheory.MemLp.{0, 0} (Function.comp.{1, 1, 1} g (ConjectureD.Analytic.energyExpMap ha)) p
      μ
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.memLp_lowBand_zeroExtension

[theorem declaration](../../ConjectureD/Analytic/LowBandWeight.lean#L74)

```lean
∀ (j : ℤ) (B : ℝ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2
      (MeasureTheory.Measure.restrict.{0} (ConjectureD.Analytic.referenceMeasure j)
        (Set.Ioo.{0} (abs.{0} ↑j) B)) →
    MeasureTheory.MemLp.{0, 0} (Set.indicator.{0, 0} (Set.Ioo.{0} (abs.{0} ↑j) B) f) 2
      (ConjectureD.Analytic.energySpaceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.memLp_referenceMeasure_of_energySpace

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L31)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.memLp_subtype_iff_of_ae_support

[theorem declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L187)

```lean
∀ {α : Type u_1} [inst : MeasurableSpace.{u_1} α] {s : Set.{u_1} α},
  MeasurableSet.{u_1} s →
    ∀ {μ : MeasureTheory.Measure.{u_1} α},
      (∀ᵐ (x : α) ∂μ, Membership.mem.{u_1, u_1} s x) →
        ∀ {p : ENNReal} {f : α → ℂ},
          MeasureTheory.MemLp.{u_1, 0} (fun (x : ↑s) => f ↑x) p
              (MeasureTheory.Measure.comap.{u_1, u_1} Subtype.val.{u_1 + 1} μ) ↔
            MeasureTheory.MemLp.{u_1, 0} f p μ
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.memLp_two_cuspLift_iff

[theorem declaration](../../ConjectureD/Analytic/CuspCoordinate.lean#L145)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E]
  [inst_2 : MeasurableSpace.{u_1} E] [BorelSpace.{u_1} E] [SecondCountableTopology.{u_1} E]
  {u : ℝ → E},
  Measurable.{0, u_1} u →
    ∀ {Y : ℝ},
      LT.lt.{0} 0 Y →
        (MeasureTheory.MemLp.{0, u_1} (ConjectureD.Analytic.cuspLift.{u_1} u) 2
            (ConjectureD.Analytic.cuspMeasure Y) ↔
          MeasureTheory.MemLp.{0, u_1} u 2
            (MeasureTheory.Measure.restrict.{0} MeasureTheory.MeasureSpace.volume.{0}
              (Set.Ici.{0} (Real.log Y))))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.mem_modularMeanZero_iff

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L182)

```lean
∀ (f : ↥ConjectureD.Analytic.ModularHilbert),
  Membership.mem.{0, 0} ConjectureD.Analytic.modularMeanZero f ↔
    Eq.{1} (∫ (z : UpperHalfPlane), ↑↑f z ∂ConjectureD.Analytic.modularMeasure) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularAverage

[definition declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L81)

```lean
ContinuousLinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℂ) ↥ConjectureD.Analytic.ModularHilbert ℂ
```

Definition:

```lean
HSMul.hSMul.{0, 0, 0}
  (Inv.inv.{0} ↑(MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0}))
  ((innerSL.{0, 0} ℂ) ConjectureD.Analytic.modularConstant)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularAverage_apply

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L85)

```lean
∀ (f : ↥ConjectureD.Analytic.ModularHilbert),
  Eq.{1} (ConjectureD.Analytic.modularAverage f)
    (HDiv.hDiv.{0, 0, 0} (∫ (z : UpperHalfPlane), ↑↑f z ∂ConjectureD.Analytic.modularMeasure)
      ↑(MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0}))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularAverage_constant

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L89)

```lean
Eq.{1} (ConjectureD.Analytic.modularAverage ConjectureD.Analytic.modularConstant) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstant

[definition declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L23)

```lean
↥ConjectureD.Analytic.ModularHilbert
```

Definition:

```lean
MeasureTheory.MemLp.toLp.{0, 0} (fun (x : UpperHalfPlane) => 1)
  ConjectureD.Analytic.modularConstant._proof_1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantKernel

[definition declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L119)

```lean
UpperHalfPlane → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (_z _w : UpperHalfPlane) =>
  Inv.inv.{0} ↑(MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0})
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantKernel_eq

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L123)

```lean
∀ (z w : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.modularConstantKernel z w) (HDiv.hDiv.{0, 0, 0} 3 ↑Real.pi)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantKernel_integrable

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L137)

```lean
∀ (z : UpperHalfPlane) (f : ↥ConjectureD.Analytic.ModularHilbert),
  MeasureTheory.Integrable.{0, 0}
    (fun (w : UpperHalfPlane) =>
      HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.modularConstantKernel z w) (↑↑f w))
    ConjectureD.Analytic.modularMeasure
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantKernel_integral

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L141)

```lean
∀ (z : UpperHalfPlane) (f : ↥ConjectureD.Analytic.ModularHilbert),
  Eq.{1}
    (∫ (w : UpperHalfPlane),
      HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.modularConstantKernel z w)
        (↑↑f w) ∂ConjectureD.Analytic.modularMeasure)
    (ConjectureD.Analytic.modularAverage f)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantKernel_normalization

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L129)

```lean
∀ (z w : UpperHalfPlane),
  Eq.{1}
    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) ↑Real.pi)
      (ConjectureD.Analytic.modularConstantKernel z w))
    (-6)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantKernel_unitFactor

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L151)

```lean
∀ᵐ (z : UpperHalfPlane) (w : UpperHalfPlane) ∂ConjectureD.Analytic.modularMeasure,
  Eq.{1} (ConjectureD.Analytic.modularConstantKernel z w)
    (HMul.hMul.{0, 0, 0} (↑↑ConjectureD.Analytic.modularUnitConstant z)
      ((starRingEnd.{0} ℂ) (↑↑ConjectureD.Analytic.modularUnitConstant w)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantProjection

[definition declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L101)

```lean
ContinuousLinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℂ) ↥ConjectureD.Analytic.ModularHilbert
  ↥ConjectureD.Analytic.ModularHilbert
```

Definition:

```lean
Submodule.starProjection.{0, 0} ConjectureD.Analytic.modularConstantSpace
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantProjection_ae

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L112)

```lean
∀ (f : ↥ConjectureD.Analytic.ModularHilbert),
  ↑↑(ConjectureD.Analytic.modularConstantProjection f) =ᵐ[ConjectureD.Analytic.modularMeasure]
    fun (x : UpperHalfPlane) => ConjectureD.Analytic.modularAverage f
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantProjection_apply

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L105)

```lean
∀ (f : ↥ConjectureD.Analytic.ModularHilbert),
  Eq.{1} (ConjectureD.Analytic.modularConstantProjection f)
    (HSMul.hSMul.{0, 0, 0} (ConjectureD.Analytic.modularAverage f)
      ConjectureD.Analytic.modularConstant)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantProjection_eq_zero_iff

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L190)

```lean
∀ (f : ↥ConjectureD.Analytic.ModularHilbert),
  Eq.{1} (ConjectureD.Analytic.modularConstantProjection f) 0 ↔
    Eq.{1} (∫ (z : UpperHalfPlane), ↑↑f z ∂ConjectureD.Analytic.modularMeasure) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantProjection_idempotent

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L164)

```lean
IsIdempotentElem.{0} ConjectureD.Analytic.modularConstantProjection
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantProjection_kernel

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L146)

```lean
∀ (f : ↥ConjectureD.Analytic.ModularHilbert),
  ↑↑(ConjectureD.Analytic.modularConstantProjection f) =ᵐ[ConjectureD.Analytic.modularMeasure]
    fun (z : UpperHalfPlane) =>
    ∫ (w : UpperHalfPlane),
      HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.modularConstantKernel z w)
        (↑↑f w) ∂ConjectureD.Analytic.modularMeasure
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantProjection_norm

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L172)

```lean
Eq.{1} (Norm.norm.{0} ConjectureD.Analytic.modularConstantProjection) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantProjection_selfAdjoint

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L168)

```lean
IsSelfAdjoint.{0} ConjectureD.Analytic.modularConstantProjection
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstantSpace

[definition declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L95)

```lean
Submodule.{0, 0} ℂ ↥ConjectureD.Analytic.ModularHilbert
```

Definition:

```lean
Submodule.span.{0, 0} ℂ (Singleton.singleton.{0, 0} ConjectureD.Analytic.modularConstant)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstant_ae

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L27)

```lean
↑↑ConjectureD.Analytic.modularConstant =ᵐ[ConjectureD.Analytic.modularMeasure]
  fun (x : UpperHalfPlane) => 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstant_inner

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L30)

```lean
∀ (f : ↥ConjectureD.Analytic.ModularHilbert),
  Eq.{1} (Inner.inner.{0, 0} ℂ ConjectureD.Analytic.modularConstant f)
    (∫ (z : UpperHalfPlane), ↑↑f z ∂ConjectureD.Analytic.modularMeasure)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstant_inner_self

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L44)

```lean
Eq.{1}
  (Inner.inner.{0, 0} ℂ ConjectureD.Analytic.modularConstant ConjectureD.Analytic.modularConstant)
  ↑(MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0})
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstant_ne_zero

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L55)

```lean
Ne.{1} ConjectureD.Analytic.modularConstant 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstant_norm

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L61)

```lean
Eq.{1} (Norm.norm.{0} ConjectureD.Analytic.modularConstant)
  √(MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0})
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularConstant_norm_sq

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L49)

```lean
Eq.{1} (HPow.hPow.{0, 0, 0} (Norm.norm.{0} ConjectureD.Analytic.modularConstant) 2)
  (MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0})
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularInteriorContinuous_dense

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L173)

```lean
Dense.{0}
  (Set.ofPred.{0} fun (f : ↥ConjectureD.Analytic.ModularHilbert) =>
    ∃ (g : UpperHalfPlane → ℂ),
      Continuous.{0, 0} g ∧
        HasCompactSupport.{0, 0} g ∧
          tsupport.{0, 0} g ⊆ ModularGroup.fdo ∧ ↑↑f =ᵐ[ConjectureD.Analytic.modularMeasure] g)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeanZero

[definition declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L176)

```lean
Submodule.{0, 0} ℂ ↥ConjectureD.Analytic.ModularHilbert
```

Definition:

```lean
Submodule.orthogonal.{0, 0} ConjectureD.Analytic.modularConstantSpace
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeanZeroProjection

[definition declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L199)

```lean
ContinuousLinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℂ) ↥ConjectureD.Analytic.ModularHilbert
  ↥ConjectureD.Analytic.ModularHilbert
```

Definition:

```lean
Submodule.starProjection.{0, 0} ConjectureD.Analytic.modularMeanZero
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeanZeroProjection_eq

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L203)

```lean
Eq.{1} ConjectureD.Analytic.modularMeanZeroProjection
  (HSub.hSub.{0, 0, 0} (ContinuousLinearMap.id.{0, 0} ℂ ↥ConjectureD.Analytic.ModularHilbert)
    ConjectureD.Analytic.modularConstantProjection)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeanZeroProjection_integral

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L217)

```lean
∀ (f : ↥ConjectureD.Analytic.ModularHilbert),
  Eq.{1}
    (∫ (z : UpperHalfPlane),
      ↑↑(ConjectureD.Analytic.modularMeanZeroProjection f) z ∂ConjectureD.Analytic.modularMeasure)
    0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeanZeroProjection_norm_le

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L211)

```lean
LE.le.{0} (Norm.norm.{0} ConjectureD.Analytic.modularMeanZeroProjection) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeanZeroProjection_selfAdjoint

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L214)

```lean
IsSelfAdjoint.{0} ConjectureD.Analytic.modularMeanZeroProjection
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeanZero_isClosed

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L187)

```lean
IsClosed.{0} ↑ConjectureD.Analytic.modularMeanZero
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeanZero_sub_projection

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L195)

```lean
∀ (f : ↥ConjectureD.Analytic.ModularHilbert),
  Membership.mem.{0, 0} ConjectureD.Analytic.modularMeanZero
    (HSub.hSub.{0, 0, 0} f (ConjectureD.Analytic.modularConstantProjection f))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeasure

[definition declaration](../../ConjectureD/Analytic/ModularVolume.lean#L23)

```lean
MeasureTheory.Measure.{0} UpperHalfPlane
```

Definition:

```lean
MeasureTheory.Measure.restrict.{0} MeasureTheory.MeasureSpace.volume.{0} ModularGroup.fd
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeasure_eq_restrict_fdo

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L88)

```lean
Eq.{1} ConjectureD.Analytic.modularMeasure
  (MeasureTheory.Measure.restrict.{0} MeasureTheory.MeasureSpace.volume.{0} ModularGroup.fdo)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeasure_frontier_fd

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L104)

```lean
Eq.{1} (ConjectureD.Analytic.modularMeasure (frontier.{0} ModularGroup.fd)) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeasure_real_univ

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L287)

```lean
Eq.{1} (MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0})
  (HDiv.hDiv.{0, 0, 0} Real.pi 3)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeasure_real_univ_pos

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L142)

```lean
LT.lt.{0} 0 (MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0})
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeasure_univ

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L283)

```lean
Eq.{1} (ConjectureD.Analytic.modularMeasure Set.univ.{0})
  (ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} Real.pi 3))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularMeasure_univ_pos

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L139)

```lean
LT.lt.{0} 0 (ConjectureD.Analytic.modularMeasure Set.univ.{0})
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularUnitConstant

[definition declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L64)

```lean
↥ConjectureD.Analytic.ModularHilbert
```

Definition:

```lean
HSMul.hSMul.{0, 0, 0}
  (Inv.inv.{0} ↑√(MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0}))
  ConjectureD.Analytic.modularConstant
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularUnitConstant_ae

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L68)

```lean
↑↑ConjectureD.Analytic.modularUnitConstant =ᵐ[ConjectureD.Analytic.modularMeasure]
  fun (x : UpperHalfPlane) =>
  Inv.inv.{0} ↑√(MeasureTheory.Measure.real.{0} ConjectureD.Analytic.modularMeasure Set.univ.{0})
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modularUnitConstant_norm

[theorem declaration](../../ConjectureD/Analytic/ModularHilbert.lean#L76)

```lean
Eq.{1} (Norm.norm.{0} ConjectureD.Analytic.modularUnitConstant) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modular_area_integrand_continuous

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L153)

```lean
ContinuousOn.{0, 0}
  (fun (x : ℝ) => HDiv.hDiv.{0, 0, 0} 1 √(HSub.hSub.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} x 2)))
  (Set.Icc.{0} (-1 / 2) (1 / 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modular_area_interval_integral

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L162)

```lean
Eq.{1}
  (∫ (x : ℝ) in -1 / 2..1 / 2,
    HDiv.hDiv.{0, 0, 0} 1 √(HSub.hSub.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} x 2)))
  (HDiv.hDiv.{0, 0, 0} Real.pi 3)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modular_area_lintegral

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L184)

```lean
Eq.{1}
  (∫⁻ (x : ℝ) in Set.Icc.{0} (-1 / 2) (1 / 2),
    ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} 1 √(HSub.hSub.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} x 2))))
  (ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} Real.pi 3))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modular_area_product_integral

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L233)

```lean
Eq.{1}
  (∫⁻ (p : Prod.{0, 0} ℝ ℝ) in
    Set.ofPred.{0} fun (p : Prod.{0, 0} ℝ ℝ) =>
      Membership.mem.{0, 0} (Set.Icc.{0} (-1 / 2) (1 / 2)) p.1 ∧
        LE.le.{0} (√(HSub.hSub.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} p.1 2))) p.2,
    ↑(HPow.hPow.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 (NNNorm.nnnorm.{0} p.2)) 2))
  (ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} Real.pi 3))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modular_area_set_integral

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L179)

```lean
Eq.{1}
  (∫ (x : ℝ) in Set.Icc.{0} (-1 / 2) (1 / 2),
    HDiv.hDiv.{0, 0, 0} 1 √(HSub.hSub.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} x 2)))
  (HDiv.hDiv.{0, 0, 0} Real.pi 3)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modular_fd_image

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L201)

```lean
Eq.{1} (Set.image.{0, 0} UpperHalfPlane.coe ModularGroup.fd)
  (Set.ofPred.{0} fun (z : ℂ) =>
    Membership.mem.{0, 0} (Set.Icc.{0} (-1 / 2) (1 / 2)) z.re ∧
      LE.le.{0} (√(HSub.hSub.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} z.re 2))) z.im)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modular_fd_preimage

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L225)

```lean
Eq.{1}
  (Set.preimage.{0, 0} (⇑(Equiv.symm.{1, 1} Complex.equivRealProd))
    (Set.image.{0, 0} UpperHalfPlane.coe ModularGroup.fd))
  (Set.ofPred.{0} fun (p : Prod.{0, 0} ℝ ℝ) =>
    Membership.mem.{0, 0} (Set.Icc.{0} (-1 / 2) (1 / 2)) p.1 ∧
      LE.le.{0} (√(HSub.hSub.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} p.1 2))) p.2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.modular_lower_height_pos

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L196)

```lean
∀ {x : ℝ},
  Membership.mem.{0, 0} (Set.Icc.{0} (-1 / 2) (1 / 2)) x →
    LT.lt.{0} 0 √(HSub.hSub.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} x 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.mul_dvd_add_mul_iff

[theorem declaration](../../ConjectureD/Analytic/SelbergCongruence.lean#L26)

```lean
∀ (d q m t : ℤ),
  Ne.{1} d 0 →
    (Dvd.dvd.{0} (HMul.hMul.{0, 0, 0} d q) (HAdd.hAdd.{0, 0, 0} m (HMul.hMul.{0, 0, 0} d t)) ↔
      Dvd.dvd.{0} d m ∧ Dvd.dvd.{0} q (HAdd.hAdd.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} m d) t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.mul_exp_le_sinh

[theorem declaration](../../ConjectureD/Analytic/SinhLower.lean#L14)

```lean
∀ {r : ℝ},
  LE.le.{0} 0 r →
    LE.le.{0}
      (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} r 100) (Real.exp (HMul.hMul.{0, 0, 0} (19 / 20) r)))
      (Real.sinh r)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.mul_sqrt_le_sqrt_sub_two

[theorem declaration](../../ConjectureD/Analytic/SpinRadical.lean#L44)

```lean
∀ {a : ℝ}, LE.le.{0} 100 a → LE.le.{0} (HMul.hMul.{0, 0, 0} (49 / 50) √a) √(HSub.hSub.{0, 0, 0} a 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.nonzero_edge_continuous_numerator_integrableOn

[theorem declaration](../../ConjectureD/Analytic/ReferenceEdge.lean#L52)

```lean
∀ {r B : ℝ},
  LT.lt.{0} 0 r →
    ∀ {f : ℝ → ℝ},
      ContinuousOn.{0, 0} f (Set.Icc.{0} r B) →
        MeasureTheory.IntegrableOn.{0, 0}
          (fun (E : ℝ) =>
            HDiv.hDiv.{0, 0, 0} (f E)
              √(HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} E 2) (HPow.hPow.{0, 0, 0} r 2)))
          (Set.Ioo.{0} r B) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.nonzero_edge_density_eq

[theorem declaration](../../ConjectureD/Analytic/ReferenceEdge.lean#L18)

```lean
∀ {r E : ℝ},
  LT.lt.{0} r E →
    Eq.{1}
      (HDiv.hDiv.{0, 0, 0} 1
        √(HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} E 2) (HPow.hPow.{0, 0, 0} r 2)))
      (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} E r) (Neg.neg.{0} (1 / 2)))
        (Inv.inv.{0} √(HAdd.hAdd.{0, 0, 0} E r)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.nonzero_edge_integrableOn

[theorem declaration](../../ConjectureD/Analytic/ReferenceEdge.lean#L38)

```lean
∀ {r B : ℝ},
  LT.lt.{0} 0 r →
    MeasureTheory.IntegrableOn.{0, 0}
      (fun (E : ℝ) =>
        HDiv.hDiv.{0, 0, 0} 1
          √(HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} E 2) (HPow.hPow.{0, 0, 0} r 2)))
      (Set.Ioo.{0} r B) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_complexPoincareDifferenceTerm_le

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L174)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.complexPoincareDifferenceTerm E J s z q))
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (Norm.norm.{0} E))
        (Real.exp
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (Norm.norm.{0} E))
            (HDiv.hDiv.{0, 0, 0} z.im (HPow.hPow.{0, 0, 0} (EisensteinSeries.r z) 2)))))
      (HPow.hPow.{0, 0, 0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im
        (HAdd.hAdd.{0, 0, 0} s.re 1)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_complexPoincareDifferenceTerm_le_majorant

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L419)

```lean
∀ (E s : ℂ) (J : ℤ) (z : UpperHalfPlane) {a b B : ℝ},
  LE.le.{0} a s.re →
    LE.le.{0} s.re b →
      LE.le.{0} (Norm.norm.{0} E) B →
        ∀ (q : ConjectureD.Analytic.CuspCoset),
          LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.complexPoincareDifferenceTerm E J s z q))
            (ConjectureD.Analytic.poincareParameterMajorant z a b B q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_complexPointSeed

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L115)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane),
  Eq.{1} (Norm.norm.{0} (ConjectureD.Analytic.complexPointSeed E J s z))
    (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} z.im s.re)
      (Real.exp
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) E.re) z.im)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_complexPointSeed_le

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L123)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) {M : ℝ},
  LE.le.{0} z.im M →
    LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.complexPointSeed E J s z))
      (HMul.hMul.{0, 0, 0}
        (Real.exp
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (Norm.norm.{0} E)) M))
        (HPow.hPow.{0, 0, 0} z.im s.re))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_complexPointSeed_sub_zero_energy_le

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L146)

```lean
∀ (E : ℂ) (J : ℤ) (s : ℂ) (z : UpperHalfPlane) {M : ℝ},
  LE.le.{0} z.im M →
    LE.le.{0}
      (Norm.norm.{0}
        (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.complexPointSeed E J s z)
          (ConjectureD.Analytic.complexPointSeed 0 J s z)))
      (HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (Norm.norm.{0} E))
          (Real.exp
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (Norm.norm.{0} E)) M)))
        (HPow.hPow.{0, 0, 0} z.im (HAdd.hAdd.{0, 0, 0} s.re 1)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_cosRoot_le_exp

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L41)

```lean
∀ (z : ℂ), LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.cosRoot z)) (Real.exp (Norm.norm.{0} z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_cosRoot_mul_sub_one_div_le

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L88)

```lean
∀ (z w : ℂ) (d : ℝ),
  LE.le.{0} 1 d →
    LE.le.{0}
      (Norm.norm.{0}
        (HSub.hSub.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.cosRoot (HDiv.hDiv.{0, 0, 0} z ↑d))
            (ConjectureD.Analytic.cosRoot (HDiv.hDiv.{0, 0, 0} w ↑d)))
          1))
      (HDiv.hDiv.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (Norm.norm.{0} z) (Norm.norm.{0} w))
          (Real.exp (HAdd.hAdd.{0, 0, 0} (Norm.norm.{0} z) (Norm.norm.{0} w))))
        d)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_cosRoot_mul_sub_one_le

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L68)

```lean
∀ (z w : ℂ),
  LE.le.{0}
    (Norm.norm.{0}
      (HSub.hSub.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.cosRoot z) (ConjectureD.Analytic.cosRoot w)) 1))
    (HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (Norm.norm.{0} z) (Norm.norm.{0} w))
      (Real.exp (HAdd.hAdd.{0, 0, 0} (Norm.norm.{0} z) (Norm.norm.{0} w))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_cosRoot_ofReal_le_one

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L189)

```lean
∀ {x : ℝ}, LE.le.{0} 0 x → LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.cosRoot ↑x)) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_cosRoot_ofReal_mul_sub_one_le

[theorem declaration](../../ConjectureD/Analytic/PhysicalBound.lean#L40)

```lean
∀ {x y : ℝ},
  LE.le.{0} 0 x →
    LE.le.{0} 0 y →
      LE.le.{0}
        (Norm.norm.{0}
          (HSub.hSub.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.cosRoot ↑x)
              (ConjectureD.Analytic.cosRoot ↑y))
            1))
        (HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} x y) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_cosRoot_ofReal_mul_sub_one_le_two

[theorem declaration](../../ConjectureD/Analytic/PhysicalBound.lean#L29)

```lean
∀ {x y : ℝ},
  LE.le.{0} 0 x →
    LE.le.{0} 0 y →
      LE.le.{0}
        (Norm.norm.{0}
          (HSub.hSub.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.cosRoot ↑x)
              (ConjectureD.Analytic.cosRoot ↑y))
            1))
        2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_cosRoot_ofReal_sub_one_le

[theorem declaration](../../ConjectureD/Analytic/PhysicalBound.lean#L20)

```lean
∀ {x : ℝ},
  LE.le.{0} 0 x →
    LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.cosRoot ↑x) 1))
      (HDiv.hDiv.{0, 0, 0} x 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_cosRoot_sub_one_le

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L51)

```lean
∀ (z : ℂ),
  LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.cosRoot z) 1))
    (HMul.hMul.{0, 0, 0} (Norm.norm.{0} z) (Real.exp (Norm.norm.{0} z)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_higherKernelTerm_le_majorant

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L35)

```lean
∀ (j J : ℤ) (e E : ℂ) (B : ℝ),
  LE.le.{0}
      (HAdd.hAdd.{0, 0, 0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernelArgPlus j J e E))
        (Norm.norm.{0} (ConjectureD.Analytic.higherKernelArgMinus j J e E)))
      B →
    ∀ (n : ℕ),
      LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J e E n))
        (ConjectureD.Analytic.higherKernelMajorant B n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_higherKernelTerm_negative_le

[theorem declaration](../../ConjectureD/Analytic/NegativeSeedBound.lean#L63)

```lean
∀ (j J : ℤ) (a e E : ℝ),
  LE.le.{0} (abs.{0} ↑j) e →
    LE.le.{0} 0 (Neg.neg.{0} (HAdd.hAdd.{0, 0, 0} E ↑J)) →
      LE.le.{0} (Neg.neg.{0} (HAdd.hAdd.{0, 0, 0} E ↑J)) a →
        LE.le.{0} 0 (Neg.neg.{0} (HSub.hSub.{0, 0, 0} E ↑J)) →
          LE.le.{0} (Neg.neg.{0} (HSub.hSub.{0, 0, 0} E ↑J)) a →
            ∀ (n : ℕ),
              LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J (↑e) (↑E) n))
                (HMul.hMul.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 (HPow.hPow.{0, 0, 0} Real.pi 2))
                    (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} a e)
                      (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2)))
                  (Real.exp
                    (HDiv.hDiv.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 Real.pi)
                        √(HMul.hMul.{0, 0, 0} a e))
                      ↑(HAdd.hAdd.{0, 0, 0} n 1))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_higherKernelTerm_physical_le_div

[theorem declaration](../../ConjectureD/Analytic/PhysicalBound.lean#L84)

```lean
∀ (j J : ℤ) (e E : ℝ),
  LE.le.{0} (abs.{0} ↑j) e →
    LE.le.{0} (abs.{0} ↑J) E →
      ∀ (n : ℕ),
        LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J (↑e) (↑E) n))
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 8 (HPow.hPow.{0, 0, 0} Real.pi 2))
            (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} e E)
              (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_higherKernelTerm_physical_le_min

[theorem declaration](../../ConjectureD/Analytic/PhysicalBound.lean#L118)

```lean
∀ (j J : ℤ) (e E : ℝ),
  LE.le.{0} (abs.{0} ↑j) e →
    LE.le.{0} (abs.{0} ↑J) E →
      ∀ (n : ℕ),
        LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J (↑e) (↑E) n))
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 8 (HPow.hPow.{0, 0, 0} Real.pi 2))
            (Min.min.{0} 1
              (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} e E)
                (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_higherKernelTerm_physical_le_two

[theorem declaration](../../ConjectureD/Analytic/PhysicalBound.lean#L67)

```lean
∀ (j J : ℤ) (e E : ℝ),
  LE.le.{0} (abs.{0} ↑j) e →
    LE.le.{0} (abs.{0} ↑J) E →
      ∀ (n : ℕ), LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J (↑e) (↑E) n)) 2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_higherKernelTerm_tendstoUniformlyOn_compact

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L97)

```lean
∀ (j J : ℤ) {K : Set.{0} (Prod.{0, 0} ℂ ℂ)},
  IsCompact.{0} K →
    TendstoUniformlyOn.{0, 0, 0}
      (fun (N : ℕ) (p : Prod.{0, 0} ℂ ℂ) =>
        ∑ n ∈ Finset.range N, Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J p.1 p.2 n))
      (fun (p : Prod.{0, 0} ℂ ℂ) =>
        ∑' (n : ℕ), Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J p.1 p.2 n))
      Filter.atTop.{0} K
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_higherKernel_physical_le_mul

[theorem declaration](../../ConjectureD/Analytic/PhysicalBound.lean#L157)

```lean
∀ (j J : ℤ) (e E : ℝ),
  LE.le.{0} (abs.{0} ↑j) e →
    LE.le.{0} (abs.{0} ↑J) E →
      LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernel j J ↑e ↑E))
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 32 (HPow.hPow.{0, 0, 0} Real.pi 2))
          (HMul.hMul.{0, 0, 0} e E))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_higherKernel_physical_le_sqrt

[theorem declaration](../../ConjectureD/Analytic/PhysicalBound.lean#L130)

```lean
∀ (j J : ℤ) (e E : ℝ),
  LE.le.{0} (abs.{0} ↑j) e →
    LE.le.{0} (abs.{0} ↑J) E →
      LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.higherKernel j J ↑e ↑E))
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} Real.pi 2))
          √(HMul.hMul.{0, 0, 0} e E))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_horizontalFourierPhase

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L133)

```lean
∀ (j : ℤ) (x : ℝ), Eq.{1} (Norm.norm.{0} (ConjectureD.Analytic.horizontalFourierPhase j x)) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_horizontalThetaTerm_le

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L56)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {t : ℝ},
  LE.le.{0} 0 t →
    ∀ (v : Fin 2 → ℤ),
      LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.horizontalThetaTerm hy t v))
        (Real.exp
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
              (ConjectureD.Analytic.horizontalLatticeEnergy y hy v))
            t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_horizontalTheta_sub_one_le

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L116)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {t : ℝ},
  LT.lt.{0} 0 t →
    LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.horizontalTheta hy t) 1))
      (∑' (v : Subtype.{1} fun (v : Fin 2 → ℤ) => Ne.{1} v 0),
        Real.exp
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
              (ConjectureD.Analytic.horizontalLatticeEnergy y hy ↑v))
            t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_integral_sub_le_of_approximation

[theorem declaration](../../ConjectureD/Analytic/MomentIntegral.lean#L98)

```lean
∀ {μ η : MeasureTheory.Measure.{0} ℝ} [MeasureTheory.IsFiniteMeasure.{0} μ]
  [MeasureTheory.IsFiniteMeasure.{0} η] {F P : ℝ → ℂ} {ε : ℝ},
  MeasureTheory.Integrable.{0, 0} F μ →
    MeasureTheory.Integrable.{0, 0} F η →
      MeasureTheory.Integrable.{0, 0} P μ →
        MeasureTheory.Integrable.{0, 0} P η →
          Eq.{1} (∫ (x : ℝ), P x ∂μ) (∫ (x : ℝ), P x ∂η) →
            (∀ᵐ (x : ℝ) ∂μ, LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (F x) (P x))) ε) →
              (∀ᵐ (x : ℝ) ∂η, LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (F x) (P x))) ε) →
                LE.le.{0}
                  (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (∫ (x : ℝ), F x ∂μ) (∫ (x : ℝ), F x ∂η)))
                  (HMul.hMul.{0, 0, 0}
                    (HAdd.hAdd.{0, 0, 0} (MeasureTheory.Measure.real.{0} μ Set.univ.{0})
                      (MeasureTheory.Measure.real.{0} η Set.univ.{0}))
                    ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_integral_sub_le_of_holomorphic_moments

[theorem declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L123)

```lean
∀ {μ η : MeasureTheory.Measure.{0} ℝ} [MeasureTheory.IsFiniteMeasure.{0} μ]
  [MeasureTheory.IsFiniteMeasure.{0} η] {F : ℂ → ℂ} {c R A d : ℝ} {k : ℕ},
  LT.lt.{0} 0 R →
    LE.le.{0} 0 A →
      LE.le.{0} 0 d →
        LT.lt.{0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R)) 1 →
          DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} (↑c) R) →
            (∀ (z : ℂ),
                Membership.mem.{0, 0} (Metric.sphere.{0} (↑c) R) z →
                  LE.le.{0} (Norm.norm.{0} (F z)) A) →
              (∀ᵐ (x : ℝ) ∂μ,
                  Membership.mem.{0, 0}
                    (Set.Icc.{0} (HSub.hSub.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2))
                      (HAdd.hAdd.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2)))
                    x) →
                (∀ᵐ (x : ℝ) ∂η,
                    Membership.mem.{0, 0}
                      (Set.Icc.{0} (HSub.hSub.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2))
                        (HAdd.hAdd.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2)))
                      x) →
                  (∀ (j : ℕ),
                      LE.le.{0} j k →
                        Eq.{1} (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂μ)
                          (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂η)) →
                    LE.le.{0}
                      (Norm.norm.{0}
                        (HSub.hSub.{0, 0, 0} (∫ (x : ℝ), F ↑x ∂μ) (∫ (x : ℝ), F ↑x ∂η)))
                      (HDiv.hDiv.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0}
                          (HMul.hMul.{0, 0, 0}
                            (HAdd.hAdd.{0, 0, 0} (MeasureTheory.Measure.real.{0} μ Set.univ.{0})
                              (MeasureTheory.Measure.real.{0} η Set.univ.{0}))
                            A)
                          (HPow.hPow.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R))
                            (HAdd.hAdd.{0, 0, 0} k 1)))
                        (HSub.hSub.{0, 0, 0} 1 (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_integral_sub_le_of_holomorphic_real_moments

[theorem declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L155)

```lean
∀ {μ η : MeasureTheory.Measure.{0} ℝ} [MeasureTheory.IsFiniteMeasure.{0} μ]
  [MeasureTheory.IsFiniteMeasure.{0} η] {F : ℂ → ℂ} {c R A d : ℝ} {k : ℕ},
  LT.lt.{0} 0 R →
    LE.le.{0} 0 A →
      LE.le.{0} 0 d →
        LT.lt.{0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R)) 1 →
          DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} (↑c) R) →
            (∀ (z : ℂ),
                Membership.mem.{0, 0} (Metric.sphere.{0} (↑c) R) z →
                  LE.le.{0} (Norm.norm.{0} (F z)) A) →
              (∀ᵐ (x : ℝ) ∂μ,
                  Membership.mem.{0, 0}
                    (Set.Icc.{0} (HSub.hSub.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2))
                      (HAdd.hAdd.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2)))
                    x) →
                (∀ᵐ (x : ℝ) ∂η,
                    Membership.mem.{0, 0}
                      (Set.Icc.{0} (HSub.hSub.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2))
                        (HAdd.hAdd.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2)))
                      x) →
                  (∀ (j : ℕ),
                      LE.le.{0} j k →
                        Eq.{1} (∫ (x : ℝ), HPow.hPow.{0, 0, 0} x j ∂μ)
                          (∫ (x : ℝ), HPow.hPow.{0, 0, 0} x j ∂η)) →
                    LE.le.{0}
                      (Norm.norm.{0}
                        (HSub.hSub.{0, 0, 0} (∫ (x : ℝ), F ↑x ∂μ) (∫ (x : ℝ), F ↑x ∂η)))
                      (HDiv.hDiv.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0}
                          (HMul.hMul.{0, 0, 0}
                            (HAdd.hAdd.{0, 0, 0} (MeasureTheory.Measure.real.{0} μ Set.univ.{0})
                              (MeasureTheory.Measure.real.{0} η Set.univ.{0}))
                            A)
                          (HPow.hPow.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R))
                            (HAdd.hAdd.{0, 0, 0} k 1)))
                        (HSub.hSub.{0, 0, 0} 1 (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_integral_sub_le_of_moment_approximation

[theorem declaration](../../ConjectureD/Analytic/MomentIntegral.lean#L121)

```lean
∀ {μ η : MeasureTheory.Measure.{0} ℝ} [MeasureTheory.IsFiniteMeasure.{0} μ]
  [MeasureTheory.IsFiniteMeasure.{0} η] {k : ℕ} {F : ℝ → ℂ} {ε : ℝ},
  (∀ (j : ℕ),
      LE.le.{0} j k →
        MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j) μ) →
    (∀ (j : ℕ),
        LE.le.{0} j k →
          MeasureTheory.Integrable.{0, 0} (fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j) η) →
      (∀ (j : ℕ),
          LE.le.{0} j k →
            Eq.{1} (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂μ)
              (∫ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂η)) →
        MeasureTheory.Integrable.{0, 0} F μ →
          MeasureTheory.Integrable.{0, 0} F η →
            ∀ (c : ℂ) (a : ℕ → ℂ),
              (∀ᵐ (x : ℝ) ∂μ,
                  LE.le.{0}
                    (Norm.norm.{0}
                      (HSub.hSub.{0, 0, 0} (F x)
                        (∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
                          HMul.hMul.{0, 0, 0} (a j)
                            (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j))))
                    ε) →
                (∀ᵐ (x : ℝ) ∂η,
                    LE.le.{0}
                      (Norm.norm.{0}
                        (HSub.hSub.{0, 0, 0} (F x)
                          (∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
                            HMul.hMul.{0, 0, 0} (a j)
                              (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j))))
                      ε) →
                  LE.le.{0}
                    (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (∫ (x : ℝ), F x ∂μ) (∫ (x : ℝ), F x ∂η)))
                    (HMul.hMul.{0, 0, 0}
                      (HAdd.hAdd.{0, 0, 0} (MeasureTheory.Measure.real.{0} μ Set.univ.{0})
                        (MeasureTheory.Measure.real.{0} η Set.univ.{0}))
                      ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_kloostermanPhase

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L33)

```lean
∀ (j J : ℤ) (n : ℕ) (d : Units.{0} (ZMod (HAdd.hAdd.{0, 0, 0} n 1))),
  Eq.{1} (Norm.norm.{0} (ConjectureD.Analytic.kloostermanPhase j J n d)) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_kloostermanSum_div_le_one

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L49)

```lean
∀ (j J : ℤ) (n : ℕ),
  LE.le.{0}
    (Norm.norm.{0}
      (HDiv.hDiv.{0, 0, 0} (ConjectureD.Analytic.kloostermanSum j J n) ↑(HAdd.hAdd.{0, 0, 0} n 1)))
    1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_kloostermanSum_le

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L37)

```lean
∀ (j J : ℤ) (n : ℕ),
  LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.kloostermanSum j J n)) (HAdd.hAdd.{0, 0, 0} (↑n) 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_latticeDirichletTerm

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L101)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  Ne.{1} s.re 0 →
    ∀ (v : Fin 2 → ℤ),
      Eq.{1} (Norm.norm.{0} (ConjectureD.Analytic.latticeDirichletTerm z s v))
        (HPow.hPow.{0, 0, 0}
          (HDiv.hDiv.{0, 0, 0} z.im
            (Complex.normSq (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v 0) ↑z) ↑(v 1))))
          s.re)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_le_sqrt_l2_of_fixed_disk

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L297)

```lean
∀ {F : ℂ → ℂ} {A : ℝ},
  LE.le.{0} 0 A →
    DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} 0 16384) →
      (∀ (z : ℂ),
          Membership.mem.{0, 0} (Metric.closedBall.{0} 0 16384) z →
            LE.le.{0} (Norm.norm.{0} (F z)) A) →
        ∀ {x : ℝ},
          Membership.mem.{0, 0} (Set.Icc.{0} 0 1) x →
            LE.le.{0} (Norm.norm.{0} (F ↑x))
              (HMul.hMul.{0, 0, 0} 100
                √(HMul.hMul.{0, 0, 0} A
                    √(∫ (t : ℝ) in √2..√3, HPow.hPow.{0, 0, 0} (Norm.norm.{0} (F ↑t)) 2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_lowBandKernelOperator_le

[theorem declaration](../../ConjectureD/Analytic/LowBandOperator.lean#L193)

```lean
∀ {ι : Type u_1} [inst : Fintype.{u_1} ι] (j : ι → ℤ) (B : ℝ) (K : ι → ι → Prod.{0, 0} ℝ ℝ → ℂ)
  {C : ℝ} (hC : LE.le.{0} 0 C)
  (hK :
    ∀ (i l : ι),
      MeasureTheory.AEStronglyMeasurable.{0, 0} (K i l)
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l))))
  (hbound :
    ∀ (i l : ι),
      ∀ᵐ (p :
        Prod.{0, 0} ℝ
          ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure (j i))
          (ConjectureD.Analytic.referenceMeasure (j l)),
        LE.le.{0} (Norm.norm.{0} (K i l p))
          (HMul.hMul.{0, 0, 0} C
            (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑(j i)) (abs.{0} ↑(j l)))
              (HMul.hMul.{0, 0, 0} √p.1 √p.2)))),
  LE.le.{0} (Norm.norm.{u_1} (ConjectureD.Analytic.lowBandKernelOperator.{u_1} j B K hC hK hbound))
    (ConjectureD.Analytic.lowBandOperatorBound.{u_1} j B C)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_poincareEnergyDifference_le_of_nonneg

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L608)

```lean
∀ {E : ℝ},
  LE.le.{0} 0 E →
    ∀ (J : ℤ) {s : ℝ},
      LT.lt.{0} 0 s →
        ∀ (z : UpperHalfPlane),
          LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.poincareEnergyDifference E J s z))
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                (∑' (q : ConjectureD.Analytic.CuspCoset),
                  HPow.hPow.{0, 0, 0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im
                    (HAdd.hAdd.{0, 0, 0} s 1)))
              E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_poincareEnergyDifference_sub_le_of_nonneg

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L680)

```lean
∀ {E F : ℝ},
  LE.le.{0} 0 E →
    LE.le.{0} 0 F →
      ∀ (J : ℤ) {s : ℝ},
        LT.lt.{0} 0 s →
          ∀ (z : UpperHalfPlane),
            LE.le.{0}
              (Norm.norm.{0}
                (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.poincareEnergyDifference E J s z)
                  (ConjectureD.Analytic.poincareEnergyDifference F J s z)))
              (HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                  (∑' (q : ConjectureD.Analytic.CuspCoset),
                    HPow.hPow.{0, 0, 0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im
                      (HAdd.hAdd.{0, 0, 0} s 1)))
                (abs.{0} (HSub.hSub.{0, 0, 0} E F)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_poincare_seed_bound

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L261)

```lean
∀ (E s t : ℝ) {h M : ℝ},
  LE.le.{0} 0 h →
    LE.le.{0} h M →
      LE.le.{0}
        (Norm.norm.{0}
          (HMul.hMul.{0, 0, 0} (↑(HPow.hPow.{0, 0, 0} h s))
            (Complex.exp
              (HAdd.hAdd.{0, 0, 0}
                (↑(HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) E)
                    h))
                (HMul.hMul.{0, 0, 0} (↑t) Complex.I)))))
        (HMul.hMul.{0, 0, 0}
          (Real.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (abs.{0} E))
              M))
          (HPow.hPow.{0, 0, 0} h s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_pointSeed

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L134)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane),
  Eq.{1} (Norm.norm.{0} (ConjectureD.Analytic.pointSeed E J s z))
    (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} z.im s)
      (Real.exp
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) E) z.im)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_pointSeed_sub_le_of_nonneg

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L651)

```lean
∀ {E F : ℝ},
  LE.le.{0} 0 E →
    LE.le.{0} 0 F →
      ∀ (J : ℤ) (s : ℝ) (z : UpperHalfPlane),
        LE.le.{0}
          (Norm.norm.{0}
            (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.pointSeed E J s z)
              (ConjectureD.Analytic.pointSeed F J s z)))
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
              (abs.{0} (HSub.hSub.{0, 0, 0} E F)))
            (HPow.hPow.{0, 0, 0} z.im (HAdd.hAdd.{0, 0, 0} s 1)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_pointSeed_sub_zero_energy_le

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L358)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) {M : ℝ},
  LE.le.{0} z.im M →
    LE.le.{0}
      (Norm.norm.{0}
        (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.pointSeed E J s z)
          (ConjectureD.Analytic.pointSeed 0 J s z)))
      (HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (abs.{0} E))
          (Real.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (abs.{0} E))
              M)))
        (HPow.hPow.{0, 0, 0} z.im (HAdd.hAdd.{0, 0, 0} s 1)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_pointSeed_sub_zero_energy_le_of_nonneg

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L578)

```lean
∀ {E : ℝ},
  LE.le.{0} 0 E →
    ∀ (J : ℤ) (s : ℝ) (z : UpperHalfPlane),
      LE.le.{0}
        (Norm.norm.{0}
          (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.pointSeed E J s z)
            (ConjectureD.Analytic.pointSeed 0 J s z)))
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) E)
          (HPow.hPow.{0, 0, 0} z.im (HAdd.hAdd.{0, 0, 0} s 1)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_positiveKernelFeature_sq

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L111)

```lean
∀ {α : Type u_1} (K : Matrix.{u_1, u_1, 0} α α ℂ) (hK : Matrix.PosSemidef.{u_1, 0} K) (x : α),
  Eq.{1}
    (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} (ConjectureD.Analytic.positiveKernelFeature.{u_1} K hK x))
      2)
    (K x x).re
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_sesquilinearOperator_le

[theorem declaration](../../ConjectureD/Analytic/LowBandOperatorRiesz.lean#L68)

```lean
∀ {H : Type u_1} [inst : NormedAddCommGroup.{u_1} H] [inst_1 : InnerProductSpace.{0, u_1} ℂ H]
  [inst_2 : CompleteSpace.{u_1} H]
  (B :
    ContinuousLinearMap.{0, 0, u_1, u_1} (starRingEnd.{0} ℂ) H
      (ContinuousLinearMap.{0, 0, u_1, 0} (RingHom.id.{0} ℂ) H ℂ)),
  LE.le.{0} (Norm.norm.{u_1} (ConjectureD.Analytic.sesquilinearOperator.{u_1} B))
    (Norm.norm.{u_1} B)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_sesquilinearOperator_le_of_bound

[theorem declaration](../../ConjectureD/Analytic/LowBandOperatorRiesz.lean#L77)

```lean
∀ {H : Type u_1} [inst : NormedAddCommGroup.{u_1} H] [inst_1 : InnerProductSpace.{0, u_1} ℂ H]
  [inst_2 : CompleteSpace.{u_1} H]
  (B :
    ContinuousLinearMap.{0, 0, u_1, u_1} (starRingEnd.{0} ℂ) H
      (ContinuousLinearMap.{0, 0, u_1, 0} (RingHom.id.{0} ℂ) H ℂ))
  {M : ℝ},
  LE.le.{0} 0 M →
    (∀ (x y : H),
        LE.le.{0} (Norm.norm.{0} ((B x) y))
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} M (Norm.norm.{u_1} x)) (Norm.norm.{u_1} y))) →
      LE.le.{0} (Norm.norm.{u_1} (ConjectureD.Analytic.sesquilinearOperator.{u_1} B)) M
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_signedIntegral_le_of_approximation

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L148)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {f p : ℝ → ℂ} {ε : ℝ},
  MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν f →
    MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν p →
      Eq.{1} (∫ᵛ (x : ℝ), p x ∂<•ν) 0 →
        (∀ᵐ (x : ℝ) ∂MeasureTheory.VectorMeasure.variation.{0, 0} ν,
            LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (f x) (p x))) ε) →
          LE.le.{0} (Norm.norm.{0} (∫ᵛ (x : ℝ), f x ∂<•ν))
            (HMul.hMul.{0, 0, 0}
              (MeasureTheory.Measure.real.{0} (MeasureTheory.VectorMeasure.variation.{0, 0} ν)
                Set.univ.{0})
              ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_signedIntegral_le_of_holomorphic_moments

[theorem declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L172)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {F : ℂ → ℂ} {c R A d : ℝ} {k : ℕ},
  LT.lt.{0} 0 R →
    LE.le.{0} 0 A →
      LE.le.{0} 0 d →
        LT.lt.{0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R)) 1 →
          DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} (↑c) R) →
            (∀ (z : ℂ),
                Membership.mem.{0, 0} (Metric.sphere.{0} (↑c) R) z →
                  LE.le.{0} (Norm.norm.{0} (F z)) A) →
              (∀ᵐ (x : ℝ) ∂MeasureTheory.SignedMeasure.totalVariation.{0} ν,
                  Membership.mem.{0, 0}
                    (Set.Icc.{0} (HSub.hSub.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2))
                      (HAdd.hAdd.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2)))
                    x) →
                (∀ (j : ℕ),
                    LE.le.{0} j k → Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂<•ν) 0) →
                  LE.le.{0} (Norm.norm.{0} (∫ᵛ (x : ℝ), F ↑x ∂<•ν))
                    (HDiv.hDiv.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0}
                          (MeasureTheory.Measure.real.{0}
                            (MeasureTheory.SignedMeasure.totalVariation.{0} ν) Set.univ.{0})
                          A)
                        (HPow.hPow.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R))
                          (HAdd.hAdd.{0, 0, 0} k 1)))
                      (HSub.hSub.{0, 0, 0} 1 (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_signedIntegral_le_of_holomorphic_real_moments

[theorem declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L200)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {F : ℂ → ℂ} {c R A d : ℝ} {k : ℕ},
  LT.lt.{0} 0 R →
    LE.le.{0} 0 A →
      LE.le.{0} 0 d →
        LT.lt.{0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R)) 1 →
          DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} (↑c) R) →
            (∀ (z : ℂ),
                Membership.mem.{0, 0} (Metric.sphere.{0} (↑c) R) z →
                  LE.le.{0} (Norm.norm.{0} (F z)) A) →
              (∀ᵐ (x : ℝ) ∂MeasureTheory.SignedMeasure.totalVariation.{0} ν,
                  Membership.mem.{0, 0}
                    (Set.Icc.{0} (HSub.hSub.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2))
                      (HAdd.hAdd.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2)))
                    x) →
                (∀ (j : ℕ), LE.le.{0} j k → Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} x j ∂<•ν) 0) →
                  LE.le.{0} (Norm.norm.{0} (∫ᵛ (x : ℝ), F ↑x ∂<•ν))
                    (HDiv.hDiv.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0}
                          (MeasureTheory.Measure.real.{0}
                            (MeasureTheory.SignedMeasure.totalVariation.{0} ν) Set.univ.{0})
                          A)
                        (HPow.hPow.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R))
                          (HAdd.hAdd.{0, 0, 0} k 1)))
                      (HSub.hSub.{0, 0, 0} 1 (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_signedIntegral_le_of_moment_approximation

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L187)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {k : ℕ} {f : ℝ → ℂ} {ε : ℝ},
  (∀ (j : ℕ),
      LE.le.{0} j k →
        MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) =>
          HPow.hPow.{0, 0, 0} (↑x) j) →
    (∀ (j : ℕ), LE.le.{0} j k → Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂<•ν) 0) →
      MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν f →
        ∀ (c : ℂ) (a : ℕ → ℂ),
          (∀ᵐ (x : ℝ) ∂MeasureTheory.SignedMeasure.totalVariation.{0} ν,
              LE.le.{0}
                (Norm.norm.{0}
                  (HSub.hSub.{0, 0, 0} (f x)
                    (∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
                      HMul.hMul.{0, 0, 0} (a j)
                        (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j))))
                ε) →
            LE.le.{0} (Norm.norm.{0} (∫ᵛ (x : ℝ), f x ∂<•ν))
              (HMul.hMul.{0, 0, 0}
                (MeasureTheory.Measure.real.{0} (MeasureTheory.SignedMeasure.totalVariation.{0} ν)
                  Set.univ.{0})
                ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_signedIntegral_le_of_polynomial_approximation

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L162)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {k : ℕ} {f : ℝ → ℂ} {ε : ℝ} (p : Polynomial.{0} ℂ),
  LE.le.{0} (Polynomial.natDegree.{0} p) k →
    (∀ (j : ℕ),
        LE.le.{0} j k →
          MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) =>
            HPow.hPow.{0, 0, 0} (↑x) j) →
      (∀ (j : ℕ), LE.le.{0} j k → Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂<•ν) 0) →
        MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν f →
          (∀ᵐ (x : ℝ) ∂MeasureTheory.VectorMeasure.variation.{0, 0} ν,
              LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (f x) (Polynomial.eval.{0} (↑x) p)))
                ε) →
            LE.le.{0} (Norm.norm.{0} (∫ᵛ (x : ℝ), f x ∂<•ν))
              (HMul.hMul.{0, 0, 0}
                (MeasureTheory.Measure.real.{0} (MeasureTheory.VectorMeasure.variation.{0, 0} ν)
                  Set.univ.{0})
                ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_signedIntegral_le_totalVariation_of_polynomial_approximation

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L175)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {k : ℕ} {f : ℝ → ℂ} {ε : ℝ} (p : Polynomial.{0} ℂ),
  LE.le.{0} (Polynomial.natDegree.{0} p) k →
    (∀ (j : ℕ),
        LE.le.{0} j k →
          MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) =>
            HPow.hPow.{0, 0, 0} (↑x) j) →
      (∀ (j : ℕ), LE.le.{0} j k → Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂<•ν) 0) →
        MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν f →
          (∀ᵐ (x : ℝ) ∂MeasureTheory.SignedMeasure.totalVariation.{0} ν,
              LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (f x) (Polynomial.eval.{0} (↑x) p)))
                ε) →
            LE.le.{0} (Norm.norm.{0} (∫ᵛ (x : ℝ), f x ∂<•ν))
              (HMul.hMul.{0, 0, 0}
                (MeasureTheory.Measure.real.{0} (MeasureTheory.SignedMeasure.totalVariation.{0} ν)
                  Set.univ.{0})
                ε)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_taylorCoefficient_le

[theorem declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L24)

```lean
∀ {F : ℂ → ℂ} {c : ℂ} {R A : ℝ},
  LT.lt.{0} 0 R →
    DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} c R) →
      (∀ (z : ℂ),
          Membership.mem.{0, 0} (Metric.sphere.{0} c R) z → LE.le.{0} (Norm.norm.{0} (F z)) A) →
        ∀ (n : ℕ),
          LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.taylorCoefficient F c n))
            (HDiv.hDiv.{0, 0, 0} A (HPow.hPow.{0, 0, 0} R n))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_taylorPolynomial_le_l2

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L234)

```lean
∀ (F : ℂ → ℂ) (n : ℕ) {x : ℝ},
  Membership.mem.{0, 0} (Set.Icc.{0} 0 1) x →
    LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.taylorPolynomial F 0 n ↑x))
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 32 (HPow.hPow.{0, 0, 0} 64 n))
        √(∫ (y : ℝ) in √2..√3,
            HPow.hPow.{0, 0, 0} (Norm.norm.{0} (ConjectureD.Analytic.taylorPolynomial F 0 n ↑y)) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_taylor_remainder_le

[theorem declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L54)

```lean
∀ {F : ℂ → ℂ} {c z : ℂ} {R A θ : ℝ},
  LT.lt.{0} 0 R →
    LE.le.{0} 0 A →
      LE.le.{0} 0 θ →
        LT.lt.{0} θ 1 →
          DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} c R) →
            (∀ (w : ℂ),
                Membership.mem.{0, 0} (Metric.sphere.{0} c R) w →
                  LE.le.{0} (Norm.norm.{0} (F w)) A) →
              LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} z c)) (HMul.hMul.{0, 0, 0} θ R) →
                ∀ (k : ℕ),
                  LE.le.{0}
                    (Norm.norm.{0}
                      (HSub.hSub.{0, 0, 0} (F z) (ConjectureD.Analytic.taylorPolynomial F c k z)))
                    (HDiv.hDiv.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} θ (HAdd.hAdd.{0, 0, 0} k 1)))
                      (HSub.hSub.{0, 0, 0} 1 θ))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_taylor_remainder_le_on_real_interval

[theorem declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L84)

```lean
∀ {F : ℂ → ℂ} {c x R A d : ℝ},
  LT.lt.{0} 0 R →
    LE.le.{0} 0 A →
      LE.le.{0} 0 d →
        LT.lt.{0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R)) 1 →
          DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} (↑c) R) →
            (∀ (z : ℂ),
                Membership.mem.{0, 0} (Metric.sphere.{0} (↑c) R) z →
                  LE.le.{0} (Norm.norm.{0} (F z)) A) →
              Membership.mem.{0, 0}
                  (Set.Icc.{0} (HSub.hSub.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2))
                    (HAdd.hAdd.{0, 0, 0} c (HDiv.hDiv.{0, 0, 0} d 2)))
                  x →
                ∀ (k : ℕ),
                  LE.le.{0}
                    (Norm.norm.{0}
                      (HSub.hSub.{0, 0, 0} (F ↑x)
                        (ConjectureD.Analytic.taylorPolynomial F (↑c) k ↑x)))
                    (HDiv.hDiv.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0} A
                        (HPow.hPow.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R))
                          (HAdd.hAdd.{0, 0, 0} k 1)))
                      (HSub.hSub.{0, 0, 0} 1 (HDiv.hDiv.{0, 0, 0} d (HMul.hMul.{0, 0, 0} 2 R))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_taylor_term_le

[theorem declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L39)

```lean
∀ {F : ℂ → ℂ} {c z : ℂ} {R A θ : ℝ},
  LT.lt.{0} 0 R →
    LE.le.{0} 0 A →
      DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} c R) →
        (∀ (w : ℂ),
            Membership.mem.{0, 0} (Metric.sphere.{0} c R) w → LE.le.{0} (Norm.norm.{0} (F w)) A) →
          LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} z c)) (HMul.hMul.{0, 0, 0} θ R) →
            ∀ (n : ℕ),
              LE.le.{0}
                (Norm.norm.{0}
                  (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.taylorCoefficient F c n)
                    (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} z c) n)))
                (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} θ n))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_twistedGaussian

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L93)

```lean
∀ (a b x : ℝ) (m n : ℤ),
  Eq.{1} (Norm.norm.{0} (ConjectureD.Analytic.twistedGaussian a b x m n))
    (HMul.hMul.{0, 0, 0}
      (Real.exp
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) a)
          (HPow.hPow.{0, 0, 0} (↑m) 2)))
      (Real.exp
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) b)
          (HPow.hPow.{0, 0, 0} (↑n) 2))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_vacuumHigherKernel_sub_le

[theorem declaration](../../ConjectureD/Analytic/VacuumRemainder.lean#L149)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a →
    LE.le.{0} (abs.{0} ↑j) e →
      LE.le.{0}
        (Norm.norm.{0}
          (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.vacuumHigherKernel a e j)
            ↑(ConjectureD.Analytic.vacuumLeading a e j)))
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} Real.pi 2))
            (HMul.hMul.{0, 0, 0} a e))
          (Real.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) √(HMul.hMul.{0, 0, 0} a e))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_vacuumHigherRemainder_le

[theorem declaration](../../ConjectureD/Analytic/VacuumRemainder.lean#L126)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a →
    LE.le.{0} (abs.{0} ↑j) e →
      LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.vacuumHigherRemainder a e j))
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} Real.pi 2))
            (HMul.hMul.{0, 0, 0} a e))
          (Real.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) √(HMul.hMul.{0, 0, 0} a e))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_vacuumHigherTerm_le

[theorem declaration](../../ConjectureD/Analytic/VacuumRemainder.lean#L56)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a →
    LE.le.{0} (abs.{0} ↑j) e →
      ∀ (n : ℕ),
        LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.vacuumHigherTerm a e j n))
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 32 (HPow.hPow.{0, 0, 0} Real.pi 2))
              (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} a e)
                (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2)))
            (Real.exp
              (HDiv.hDiv.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 Real.pi) √(HMul.hMul.{0, 0, 0} a e))
                ↑(HAdd.hAdd.{0, 0, 0} n 1))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.norm_vacuumHigherTerm_tail_le

[theorem declaration](../../ConjectureD/Analytic/VacuumRemainder.lean#L102)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a →
    LE.le.{0} (abs.{0} ↑j) e →
      ∀ (n : ℕ),
        LE.le.{0}
          (Norm.norm.{0} (ConjectureD.Analytic.vacuumHigherTerm a e j (HAdd.hAdd.{0, 0, 0} n 1)))
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 32 (HPow.hPow.{0, 0, 0} Real.pi 2))
                (HMul.hMul.{0, 0, 0} a e))
              (Real.exp
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) √(HMul.hMul.{0, 0, 0} a e))))
            (HDiv.hDiv.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 2)) 2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.normalizedHeightDifference

[definition declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L50)

```lean
Matrix.{0, 0, 0} UpperHalfPlane UpperHalfPlane ℂ → ℕ → ℕ → ℝ → ℝ → ℂ
```

Definition:

```lean
fun (K : Matrix.{0, 0, 0} UpperHalfPlane UpperHalfPlane ℂ) (k l : ℕ) (x y : ℝ) =>
  HAdd.hAdd.{0, 0, 0}
    (HSub.hSub.{0, 0, 0}
      (HSub.hSub.{0, 0, 0}
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.laplaceHeightWeight k)
            (ConjectureD.Analytic.laplaceHeightWeight l))
          (K (ConjectureD.Analytic.laplacePoint k x) (ConjectureD.Analytic.laplacePoint l y)))
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.laplaceHeightWeight k)
            (ConjectureD.Analytic.laplaceHeightWeight (HAdd.hAdd.{0, 0, 0} l 1)))
          (K (ConjectureD.Analytic.laplacePoint k x)
            (ConjectureD.Analytic.laplacePoint (HAdd.hAdd.{0, 0, 0} l 1) y))))
      (HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.laplaceHeightWeight (HAdd.hAdd.{0, 0, 0} k 1))
          (ConjectureD.Analytic.laplaceHeightWeight l))
        (K (ConjectureD.Analytic.laplacePoint (HAdd.hAdd.{0, 0, 0} k 1) x)
          (ConjectureD.Analytic.laplacePoint l y))))
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.laplaceHeightWeight (HAdd.hAdd.{0, 0, 0} k 1))
        (ConjectureD.Analytic.laplaceHeightWeight (HAdd.hAdd.{0, 0, 0} l 1)))
      (K (ConjectureD.Analytic.laplacePoint (HAdd.hAdd.{0, 0, 0} k 1) x)
        (ConjectureD.Analytic.laplacePoint (HAdd.hAdd.{0, 0, 0} l 1) y)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.normalized_pointSeed_at_laplacePoint

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L59)

```lean
∀ (E : ℝ) (J : ℤ) (k : ℕ) (x : ℝ),
  Eq.{1}
    (HDiv.hDiv.{0, 0, 0}
      (ConjectureD.Analytic.pointSeed E J (1 / 2) (ConjectureD.Analytic.laplacePoint k x))
      ↑√(ConjectureD.Analytic.laplaceHeight k))
    (HMul.hMul.{0, 0, 0}
      (↑(Real.exp
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi)
              (ConjectureD.Analytic.laplaceHeight k))
            E)))
      (ConjectureD.Analytic.horizontalPhase J x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.one_half_lt_im_of_mem_fd

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L30)

```lean
∀ {τ : UpperHalfPlane}, Membership.mem.{0, 0} ModularGroup.fd τ → LT.lt.{0} (1 / 2) τ.im
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.one_le_latticeTheta

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L109)

```lean
∀ {z : UpperHalfPlane} {t : ℝ}, LT.lt.{0} 0 t → LE.le.{0} 1 (ConjectureD.Analytic.latticeTheta z t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.one_le_lattice_coordinate_sq

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L38)

```lean
∀ {v : Fin 2 → ℤ},
  Ne.{1} v 0 →
    LE.le.{0} 1
      (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑(v 0)) 2) (HPow.hPow.{0, 0, 0} (↑(v 1)) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.one_le_norm_int_pair

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L241)

```lean
∀ (v : Fin 2 → ℤ), Ne.{1} v 0 → LE.le.{0} 1 (Norm.norm.{0} v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareEnergyDifference

[definition declaration](../../ConjectureD/Analytic/Poincare.lean#L402)

```lean
ℝ → ℤ → ℝ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) =>
  ∑' (q : ConjectureD.Analytic.CuspCoset),
    HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.poincareTerm E J s z q)
      (ConjectureD.Analytic.poincareTerm 0 J s z q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareEnergyDifference_eq_sub

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L412)

```lean
∀ (E : ℝ) (J : ℤ) {s : ℝ},
  LT.lt.{0} 1 s →
    ∀ (z : UpperHalfPlane),
      Eq.{1} (ConjectureD.Analytic.poincareEnergyDifference E J s z)
        (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.poincareSeries E J s z)
          (ConjectureD.Analytic.poincareSeries 0 J s z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareEnergyDifference_smul

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L420)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ),
  Eq.{1} (ConjectureD.Analytic.poincareEnergyDifference E J s (HSMul.hSMul.{0, 0, 0} g z))
    (ConjectureD.Analytic.poincareEnergyDifference E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareHeightBound

[definition declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L244)

```lean
UpperHalfPlane → ℝ
```

Definition:

```lean
fun (z : UpperHalfPlane) => HDiv.hDiv.{0, 0, 0} z.im (HPow.hPow.{0, 0, 0} (EisensteinSeries.r z) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareHeightBound_pos

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L247)

```lean
∀ (z : UpperHalfPlane), LT.lt.{0} 0 (ConjectureD.Analytic.poincareHeightBound z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareParameterDomain

[definition declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L238)

```lean
Set.{0} (Prod.{0, 0} ℂ ℂ)
```

Definition:

```lean
Set.ofPred.{0} fun (p : Prod.{0, 0} ℂ ℂ) => LT.lt.{0} 0 p.2.re
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareParameterMajorant

[definition declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L260)

```lean
UpperHalfPlane → ℝ → ℝ → ℝ → ConjectureD.Analytic.CuspCoset → ℝ
```

Definition:

```lean
fun (z : UpperHalfPlane) (a b B : ℝ) (q : ConjectureD.Analytic.CuspCoset) =>
  HMul.hMul.{0, 0, 0}
    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) B)
      (Real.exp
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) B)
          (ConjectureD.Analytic.poincareHeightBound z))))
    (HAdd.hAdd.{0, 0, 0}
      (HPow.hPow.{0, 0, 0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im
        (HAdd.hAdd.{0, 0, 0} a 1))
      (HPow.hPow.{0, 0, 0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im
        (HAdd.hAdd.{0, 0, 0} b 1)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareParameterMajorant_bound

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L271)

```lean
∀ (z : UpperHalfPlane) (E s : ℂ) {a b B : ℝ},
  LE.le.{0} a s.re →
    LE.le.{0} s.re b →
      LE.le.{0} (Norm.norm.{0} E) B →
        ∀ (q : ConjectureD.Analytic.CuspCoset),
          LE.le.{0}
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (Norm.norm.{0} E))
                (Real.exp
                  (HMul.hMul.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) (Norm.norm.{0} E))
                    (ConjectureD.Analytic.poincareHeightBound z))))
              (HPow.hPow.{0, 0, 0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im
                (HAdd.hAdd.{0, 0, 0} s.re 1)))
            (ConjectureD.Analytic.poincareParameterMajorant z a b B q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareSeries

[definition declaration](../../ConjectureD/Analytic/Poincare.lean#L94)

```lean
ℝ → ℤ → ℝ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) =>
  ∑' (q : ConjectureD.Analytic.CuspCoset), ConjectureD.Analytic.poincareTerm E J s z q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareSeries_direct_term

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L329)

```lean
∀ (E : ℝ) (J : ℤ) {s : ℝ},
  LT.lt.{0} 1 s →
    ∀ (z : UpperHalfPlane),
      Eq.{1} (ConjectureD.Analytic.poincareSeries E J s z)
        (HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.pointSeed E J s z)
          (∑' (q :
            Subtype.{1} fun (q : ConjectureD.Analytic.CuspCoset) =>
              Ne.{1} q ConjectureD.Analytic.identityCuspCoset),
            ConjectureD.Analytic.poincareTerm E J s z ↑q))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareSeries_smul

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L126)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ),
  Eq.{1} (ConjectureD.Analytic.poincareSeries E J s (HSMul.hSMul.{0, 0, 0} g z))
    (ConjectureD.Analytic.poincareSeries E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareTerm

[definition declaration](../../ConjectureD/Analytic/Poincare.lean#L79)

```lean
ℝ → ℤ → ℝ → UpperHalfPlane → ConjectureD.Analytic.CuspCoset → ℂ
```

Definition:

```lean
fun (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset) =>
  Quotient.lift.{1, 1}
    (fun (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) =>
      ConjectureD.Analytic.pointSeed E J s (HSMul.hSMul.{0, 0, 0} g z))
    (fun (x x_1 : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (h : HasEquiv.Equiv.{1, 0} x x_1) =>
      ConjectureD.Analytic.pointSeed_coset_eq E J s z h)
    q
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareTerm_identity

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L89)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.poincareTerm E J s z ConjectureD.Analytic.identityCuspCoset)
    (ConjectureD.Analytic.pointSeed E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareTerm_mk

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L85)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ),
  Eq.{1} (ConjectureD.Analytic.poincareTerm E J s z ⟦g⟧)
    (ConjectureD.Analytic.pointSeed E J s (HSMul.hSMul.{0, 0, 0} g z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareTerm_out

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L207)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) (q : ConjectureD.Analytic.CuspCoset),
  Eq.{1} (ConjectureD.Analytic.poincareTerm E J s z q)
    (ConjectureD.Analytic.pointSeed E J s (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincareTerm_smul

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L119)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ)
  (q : ConjectureD.Analytic.CuspCoset),
  Eq.{1} (ConjectureD.Analytic.poincareTerm E J s (HSMul.hSMul.{0, 0, 0} g z) q)
    (ConjectureD.Analytic.poincareTerm E J s z ((ConjectureD.Analytic.cuspRightEquiv g) q))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincare_height_le

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L250)

```lean
∀ (z : UpperHalfPlane) (v : Fin 2 → ℤ),
  Ne.{1} v 0 →
    LE.le.{0}
      (HDiv.hDiv.{0, 0, 0} z.im
        (Complex.normSq (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v 0) ↑z) ↑(v 1))))
      (HDiv.hDiv.{0, 0, 0} z.im (HPow.hPow.{0, 0, 0} (EisensteinSeries.r z) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.poincare_height_rpow_eq

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L220)

```lean
∀ (z : UpperHalfPlane) (v : Fin 2 → ℤ) (s : ℝ),
  Eq.{1}
    (HPow.hPow.{0, 0, 0}
      (HDiv.hDiv.{0, 0, 0} z.im
        (Complex.normSq (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v 0) ↑z) ↑(v 1))))
      s)
    (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} z.im s)
      (HPow.hPow.{0, 0, 0}
        (Norm.norm.{0} (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v 0) ↑z) ↑(v 1)))
        (Neg.neg.{0} (HMul.hMul.{0, 0, 0} 2 s))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.pointSeed

[definition declaration](../../ConjectureD/Analytic/Poincare.lean#L43)

```lean
ℝ → ℤ → ℝ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) =>
  HMul.hMul.{0, 0, 0} (↑(HPow.hPow.{0, 0, 0} z.im s))
    (Complex.exp
      (HAdd.hAdd.{0, 0, 0}
        (↑(HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) E) z.im))
        (HMul.hMul.{0, 0, 0}
          (↑(HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) ↑J) z.re))
          Complex.I)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.pointSeed_coset_eq

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L71)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane) {g h : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ},
  (QuotientGroup.rightRel.{0} ConjectureD.Analytic.cuspInfinity) g h →
    Eq.{1} (ConjectureD.Analytic.pointSeed E J s (HSMul.hSMul.{0, 0, 0} g z))
      (ConjectureD.Analytic.pointSeed E J s (HSMul.hSMul.{0, 0, 0} h z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.pointSeed_cusp

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L65)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ),
  Membership.mem.{0, 0} ConjectureD.Analytic.cuspInfinity g →
    ∀ (z : UpperHalfPlane),
      Eq.{1} (ConjectureD.Analytic.pointSeed E J s (HSMul.hSMul.{0, 0, 0} g z))
        (ConjectureD.Analytic.pointSeed E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.pointSeed_fourier_height_difference

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L91)

```lean
∀ (E : ℝ) (j J : ℤ) (k : ℕ),
  Eq.{1}
    (∫ (x : ℝ) in 0..1,
      HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.horizontalPhase (Neg.neg.{0} j) x)
        (HSub.hSub.{0, 0, 0}
          (HDiv.hDiv.{0, 0, 0}
            (ConjectureD.Analytic.pointSeed E J (1 / 2) (ConjectureD.Analytic.laplacePoint k x))
            ↑√(ConjectureD.Analytic.laplaceHeight k))
          (HDiv.hDiv.{0, 0, 0}
            (ConjectureD.Analytic.pointSeed E J (1 / 2)
              (ConjectureD.Analytic.laplacePoint (HAdd.hAdd.{0, 0, 0} k 1) x))
            ↑√(ConjectureD.Analytic.laplaceHeight (HAdd.hAdd.{0, 0, 0} k 1)))))
    (ite.{1} (Eq.{1} J j) (↑(ConjectureD.Analytic.laplaceTest k E)) 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.pointSeed_sub_zero_energy

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L348)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (z : UpperHalfPlane),
  Eq.{1}
    (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.pointSeed E J s z)
      (ConjectureD.Analytic.pointSeed 0 J s z))
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} (↑(HPow.hPow.{0, 0, 0} z.im s))
        (Complex.exp
          (HMul.hMul.{0, 0, 0}
            (↑(HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) ↑J) z.re))
            Complex.I)))
      (HSub.hSub.{0, 0, 0}
        (Complex.exp
          ↑(HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) E) z.im))
        1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.pointSeed_translation

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L49)

```lean
∀ (E : ℝ) (J : ℤ) (s : ℝ) (n : ℤ) (z : UpperHalfPlane),
  Eq.{1}
    (ConjectureD.Analytic.pointSeed E J s
      (HSMul.hSMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} ModularGroup.T n) z))
    (ConjectureD.Analytic.pointSeed E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.polynomialOfRealImag

[definition declaration](../../ConjectureD/Analytic/LaplaceDensity.lean#L143)

```lean
Polynomial.{0} ℝ → Polynomial.{0} ℝ → Polynomial.{0} ℂ
```

Definition:

```lean
fun (p q : Polynomial.{0} ℝ) =>
  HAdd.hAdd.{0, 0, 0} (Polynomial.map.{0, 0} Complex.ofRealHom p)
    (HMul.hMul.{0, 0, 0} (Polynomial.C.{0} Complex.I) (Polynomial.map.{0, 0} Complex.ofRealHom q))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.polynomial_abs_eval_le_sqrt_integral_of_length

[theorem declaration](../../ConjectureD/Analytic/PolynomialL2.lean#L81)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ) {a b : ℝ},
  LE.le.{0} (1 / 4) (HSub.hSub.{0, 0, 0} b a) →
    LE.le.{0} (Polynomial.natDegree.{0} p) k →
      ∀ {x : ℝ},
        Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
          LE.le.{0} (abs.{0} (Polynomial.eval.{0} x p))
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 16 (HAdd.hAdd.{0, 0, 0} (↑k) 1))
              √(∫ (y : ℝ) in a..b, HPow.hPow.{0, 0, 0} (Polynomial.eval.{0} y p) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.polynomial_abs_eval_le_sqrt_integral_sqrt_two_three

[theorem declaration](../../ConjectureD/Analytic/PolynomialL2.lean#L108)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ),
  LE.le.{0} (Polynomial.natDegree.{0} p) k →
    ∀ {x : ℝ},
      Membership.mem.{0, 0} (Set.Icc.{0} √2 √3) x →
        LE.le.{0} (abs.{0} (Polynomial.eval.{0} x p))
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 16 (HAdd.hAdd.{0, 0, 0} (↑k) 1))
            √(∫ (y : ℝ) in √2..√3, HPow.hPow.{0, 0, 0} (Polynomial.eval.{0} y p) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.polynomial_eval_abs_le_chebyshev

[theorem declaration](../../ConjectureD/Analytic/PolynomialExtrapolation.lean#L48)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ),
  LE.le.{0} (Polynomial.natDegree.{0} p) k →
    ∀ {M t : ℝ},
      LE.le.{0} 0 M →
        LE.le.{0} 1 t →
          (∀ (x : ℝ),
              Membership.mem.{0, 0} (Set.Icc.{0} (-1) 1) x →
                LE.le.{0} (abs.{0} (Polynomial.eval.{0} x p)) M) →
            LE.le.{0} (abs.{0} (Polynomial.eval.{0} t p))
              (HMul.hMul.{0, 0, 0} (Polynomial.eval.{0} t (Polynomial.Chebyshev.T.{0} ℝ ↑k)) M)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.polynomial_extrapolation_l2

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L215)

```lean
∀ (p : Polynomial.{0} ℝ) (n : ℕ),
  LE.le.{0} (Polynomial.natDegree.{0} p) n →
    ∀ {x : ℝ},
      Membership.mem.{0, 0} (Set.Icc.{0} 0 1) x →
        LE.le.{0} (abs.{0} (Polynomial.eval.{0} x p))
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 16 (HPow.hPow.{0, 0, 0} 64 n))
            √(∫ (y : ℝ) in √2..√3, HPow.hPow.{0, 0, 0} (Polynomial.eval.{0} y p) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.polynomial_extrapolation_normalized

[theorem declaration](../../ConjectureD/Analytic/PolynomialExtrapolation.lean#L83)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ),
  LE.le.{0} (Polynomial.natDegree.{0} p) k →
    ∀ {M t : ℝ},
      LE.le.{0} 0 M →
        Membership.mem.{0, 0} (Set.Icc.{0} 1 10) t →
          (∀ (x : ℝ),
              Membership.mem.{0, 0} (Set.Icc.{0} (-1) 1) x →
                LE.le.{0} (abs.{0} (Polynomial.eval.{0} x p)) M) →
            LE.le.{0} (abs.{0} (Polynomial.eval.{0} t p))
              (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} 21 k) M)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.polynomial_extrapolation_of_affine_coordinate

[theorem declaration](../../ConjectureD/Analytic/PolynomialExtrapolation.lean#L92)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ) {a b M x : ℝ},
  LT.lt.{0} a b →
    LE.le.{0} (Polynomial.natDegree.{0} p) k →
      (∀ (y : ℝ),
          Membership.mem.{0, 0} (Set.Icc.{0} a b) y →
            LE.le.{0} (abs.{0} (Polynomial.eval.{0} y p)) M) →
        Membership.mem.{0, 0} (Set.Icc.{0} 1 10)
            (HDiv.hDiv.{0, 0, 0}
              (HSub.hSub.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} a b) (HMul.hMul.{0, 0, 0} 2 x))
              (HSub.hSub.{0, 0, 0} b a)) →
          LE.le.{0} (abs.{0} (Polynomial.eval.{0} x p))
            (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} 21 k) M)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.polynomial_extrapolation_sqrt_interval

[theorem declaration](../../ConjectureD/Analytic/PolynomialExtrapolation.lean#L123)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ) {M x : ℝ},
  LE.le.{0} (Polynomial.natDegree.{0} p) k →
    (∀ (y : ℝ),
        Membership.mem.{0, 0} (Set.Icc.{0} √2 √3) y →
          LE.le.{0} (abs.{0} (Polynomial.eval.{0} y p)) M) →
      Membership.mem.{0, 0} (Set.Icc.{0} 0 1) x →
        LE.le.{0} (abs.{0} (Polynomial.eval.{0} x p))
          (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} 21 k) M)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.polynomial_sq_eval_le_integral

[theorem declaration](../../ConjectureD/Analytic/PolynomialL2.lean#L15)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ) {a b : ℝ},
  LT.lt.{0} a b →
    LE.le.{0} (Polynomial.natDegree.{0} p) k →
      ∀ {x : ℝ},
        Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
          LE.le.{0} (HPow.hPow.{0, 0, 0} (Polynomial.eval.{0} x p) 2)
            (HMul.hMul.{0, 0, 0}
              (HDiv.hDiv.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 2))
                (HSub.hSub.{0, 0, 0} b a))
              (∫ (y : ℝ) in a..b, HPow.hPow.{0, 0, 0} (Polynomial.eval.{0} y p) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.posSemidef_finite_test

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L178)

```lean
∀ {α : Type u_1} {ι : Type u_2} {κ : Type u_3} [inst : Fintype.{u_2} ι] [Fintype.{u_3} κ]
  {K : Matrix.{u_1, u_1, 0} α α ℂ},
  Matrix.PosSemidef.{u_1, 0} K →
    ∀ (x : ι → α) (c : Matrix.{u_2, u_3, 0} ι κ ℂ),
      Matrix.PosSemidef.{u_3, 0} fun (i j : κ) =>
        ∑ a : ι,
          ∑ b : ι,
            HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Star.star.{0} (c a i)) (K (x a) (x b)))
              (c b j)
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.posSemidef_fourierHeight

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L120)

```lean
∀ {ι : Type u_1} [Finite.{u_1 + 1} ι] (K : Matrix.{0, 0, 0} UpperHalfPlane UpperHalfPlane ℂ),
  Matrix.PosSemidef.{0, 0} K →
    Continuous.{0, 0} (Function.uncurry.{0, 0, 1} K) →
      ∀ (j : ι → ℤ) (k : ι → ℕ),
        Matrix.PosSemidef.{u_1, 0}
          (Matrix.of.{0, u_1, u_1} fun (i l : ι) =>
            ∫ (x : ↑(Set.Icc.{0} 0 1)) (y : ↑(Set.Icc.{0} 0 1)),
              HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.horizontalPhase (Neg.neg.{0} (j i)) ↑x)
                  (ConjectureD.Analytic.normalizedHeightDifference K (k i) (k l) ↑x ↑y))
                (ConjectureD.Analytic.horizontalPhase (j l) ↑y))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.posSemidef_fourierHeight_interval

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L132)

```lean
∀ {ι : Type u_1} [Finite.{u_1 + 1} ι] (K : Matrix.{0, 0, 0} UpperHalfPlane UpperHalfPlane ℂ),
  Matrix.PosSemidef.{0, 0} K →
    Continuous.{0, 0} (Function.uncurry.{0, 0, 1} K) →
      ∀ (j : ι → ℤ) (k : ι → ℕ),
        Matrix.PosSemidef.{u_1, 0}
          (Matrix.of.{0, u_1, u_1} fun (i l : ι) =>
            ∫ (x : ℝ) (y : ℝ) in 0..1,
              HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.horizontalPhase (Neg.neg.{0} (j i)) x)
                  (ConjectureD.Analytic.normalizedHeightDifference K (k i) (k l) x y))
                (ConjectureD.Analytic.horizontalPhase (j l) y))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.posSemidef_fourierHeight_of_feature

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L104)

```lean
∀ {ι : Type u_1} {H : Type u_2} [Finite.{u_1 + 1} ι] [inst : NormedAddCommGroup.{u_2} H]
  [inst_1 : InnerProductSpace.{0, u_2} ℂ H] [CompleteSpace.{u_2} H]
  (K : Matrix.{0, 0, 0} UpperHalfPlane UpperHalfPlane ℂ) (φ : UpperHalfPlane → H),
  Continuous.{0, u_2} φ →
    (∀ (z w : UpperHalfPlane), Eq.{1} (Inner.inner.{0, u_2} ℂ (φ z) (φ w)) (K z w)) →
      ∀ (j : ι → ℤ) (k : ι → ℕ),
        Matrix.PosSemidef.{u_1, 0}
          (Matrix.of.{0, u_1, u_1} fun (i l : ι) =>
            ∫ (x : ↑(Set.Icc.{0} 0 1)) (y : ↑(Set.Icc.{0} 0 1)),
              HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.horizontalPhase (Neg.neg.{0} (j i)) ↑x)
                  (ConjectureD.Analytic.normalizedHeightDifference K (k i) (k l) ↑x ↑y))
                (ConjectureD.Analytic.horizontalPhase (j l) ↑y))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.posSemidef_integral_feature

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L38)

```lean
∀ {α : Type u_1} {ι : Type u_2} {H : Type u_3} [inst : MeasurableSpace.{u_1} α] [Finite.{u_2 + 1} ι]
  [inst_2 : NormedAddCommGroup.{u_3} H] [inst_3 : InnerProductSpace.{0, u_3} ℂ H]
  [CompleteSpace.{u_3} H] (μ : MeasureTheory.Measure.{u_1} α) (f : ι → α → H),
  (∀ (i : ι), MeasureTheory.Integrable.{u_3, u_1} (f i) μ) →
    Matrix.PosSemidef.{u_2, 0}
      (Matrix.of.{0, u_2, u_2} fun (i j : ι) =>
        ∫ (x : α), ∫ (y : α), Inner.inner.{0, u_3} ℂ (f i x) (f j y) ∂μ ∂μ)
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.positiveKernelFeature

[definition declaration](../../ConjectureD/Analytic/PositiveKernelFeature.lean#L64)

```lean
{α : Type u_1} →
  (K : Matrix.{u_1, u_1, 0} α α ℂ) →
    (hK : Matrix.PosSemidef.{u_1, 0} K) → α → ConjectureD.Analytic.PositiveKernelHilbert.{u_1} K hK
```

Universe parameters: `u_1`.

Definition:

```lean
fun {α : Type u_1} (K : Matrix.{u_1, u_1, 0} α α ℂ) (hK : Matrix.PosSemidef.{u_1, 0} K) (x : α) =>
  ↑(have this := Finsupp.single.{u_1, 0} x 1;
    this)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.primitiveRow_has_representative

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L181)

```lean
∀ (v : Fin 2 → ℤ),
  IsCoprime.{0} (v 0) (v 1) → ∃ (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ), Eq.{1} (↑g 1) v
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.primitive_height_sum_eq_two_cusp

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L109)

```lean
∀ {s : ℂ},
  LT.lt.{0} 1 s.re →
    ∀ (z : UpperHalfPlane),
      Eq.{1}
        (∑' (v : ↑ConjectureD.Analytic.PrimitiveRow),
          HPow.hPow.{0, 0, 0}
            (↑(HDiv.hDiv.{0, 0, 0} z.im
                (Complex.normSq (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(↑v 0) ↑z) ↑(↑v 1)))))
            s)
        (HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.complexPoincareSeries 0 0 s z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.propagation_degree_factor_le

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L76)

```lean
∀ (n : ℕ),
  LE.le.{0} (HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑n) 1) (HPow.hPow.{0, 0, 0} 21 n))
    (HPow.hPow.{0, 0, 0} 64 n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.propagation_geometric_balance

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L92)

```lean
∀ {A δ v : ℝ},
  LE.le.{0} 0 A →
    LE.le.{0} 0 δ →
      LE.le.{0} v A →
        (∀ (n : ℕ),
            LE.le.{0} v
              (HAdd.hAdd.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 32 (HPow.hPow.{0, 0, 0} 64 n)) δ)
                (HDiv.hDiv.{0, 0, 0} A (HPow.hPow.{0, 0, 0} 64 n)))) →
          LE.le.{0} v (HMul.hMul.{0, 0, 0} 100 √(HMul.hMul.{0, 0, 0} A δ))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.propagation_integral_le_sqrt_integral_sq

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L136)

```lean
∀ {f : ℝ → ℝ} {a b : ℝ},
  LE.le.{0} a b →
    LE.le.{0} (HSub.hSub.{0, 0, 0} b a) 1 →
      ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
        LE.le.{0} (∫ (x : ℝ) in a..b, f x) √(∫ (x : ℝ) in a..b, HPow.hPow.{0, 0, 0} (f x) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.propagation_l2_error

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L168)

```lean
∀ {F G : ℝ → ℂ} {a b R : ℝ},
  LE.le.{0} a b →
    LE.le.{0} (HSub.hSub.{0, 0, 0} b a) 1 →
      ContinuousOn.{0, 0} F (Set.Icc.{0} a b) →
        ContinuousOn.{0, 0} G (Set.Icc.{0} a b) →
          LE.le.{0} 0 R →
            (∀ (x : ℝ),
                Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                  LE.le.{0} (Norm.norm.{0} (HSub.hSub.{0, 0, 0} (F x) (G x))) R) →
              LE.le.{0} (√(∫ (x : ℝ) in a..b, HPow.hPow.{0, 0, 0} (Norm.norm.{0} (G x)) 2))
                (HAdd.hAdd.{0, 0, 0}
                  (√(∫ (x : ℝ) in a..b, HPow.hPow.{0, 0, 0} (Norm.norm.{0} (F x)) 2)) R)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.propagation_taylor_error

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L48)

```lean
∀ {F : ℂ → ℂ} {A : ℝ},
  LE.le.{0} 0 A →
    DiffContOnCl.{0, 0, 0} ℂ F (Metric.ball.{0} 0 16384) →
      (∀ (z : ℂ),
          Membership.mem.{0, 0} (Metric.sphere.{0} 0 16384) z → LE.le.{0} (Norm.norm.{0} (F z)) A) →
        ∀ (n : ℕ) {x : ℝ},
          Membership.mem.{0, 0} (Set.Icc.{0} 0 2) x →
            LE.le.{0}
              (Norm.norm.{0}
                (HSub.hSub.{0, 0, 0} (F ↑x) (ConjectureD.Analytic.taylorPolynomial F 0 n ↑x)))
              (HDiv.hDiv.{0, 0, 0} A
                (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} (HPow.hPow.{0, 0, 0} 64 n) 2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.rank_one_four_height_identity

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L163)

```lean
∀ (k l : ℕ),
  Eq.{1}
    (HMul.hMul.{0, 0, 0} 6
      (HMul.hMul.{0, 0, 0}
        (HSub.hSub.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 √(ConjectureD.Analytic.laplaceHeight k))
          (HDiv.hDiv.{0, 0, 0} 1 √(ConjectureD.Analytic.laplaceHeight (HAdd.hAdd.{0, 0, 0} k 1))))
        (HSub.hSub.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 √(ConjectureD.Analytic.laplaceHeight l))
          (HDiv.hDiv.{0, 0, 0} 1 √(ConjectureD.Analytic.laplaceHeight (HAdd.hAdd.{0, 0, 0} l 1))))))
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} 12
        (∫ (E : ℝ) in Set.Ioi.{0} 0,
          HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} E (Neg.neg.{0} (1 / 2)))
            (ConjectureD.Analytic.laplaceTest k E)))
      (∫ (E : ℝ) in Set.Ioi.{0} 0,
        HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} E (Neg.neg.{0} (1 / 2)))
          (ConjectureD.Analytic.laplaceTest l E)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.realTaylorPolynomial

[definition declaration](../../ConjectureD/Analytic/Propagation.lean#L20)

```lean
(ℂ → ℂ) → ℕ → Polynomial.{0} ℝ
```

Definition:

```lean
fun (F : ℂ → ℂ) (n : ℕ) =>
  ∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} n 1),
    HMul.hMul.{0, 0, 0} (Polynomial.C.{0} (ConjectureD.Analytic.taylorCoefficient F 0 j).re)
      (HPow.hPow.{0, 0, 0} Polynomial.X.{0} j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.realTaylorPolynomial_eval

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L38)

```lean
∀ (F : ℂ → ℂ) (n : ℕ) (x : ℝ),
  Eq.{1} (Polynomial.eval.{0} x (ConjectureD.Analytic.realTaylorPolynomial F n))
    (ConjectureD.Analytic.taylorPolynomial F 0 n ↑x).re
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.realTaylorPolynomial_natDegree

[theorem declaration](../../ConjectureD/Analytic/Propagation.lean#L26)

```lean
∀ (F : ℂ → ℂ) (n : ℕ),
  LE.le.{0} (Polynomial.natDegree.{0} (ConjectureD.Analytic.realTaylorPolynomial F n)) n
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.rectangularGaussianWeight

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L33)

```lean
ℝ → ℝ → Prod.{0, 0} ℤ ℤ → ℝ
```

Definition:

```lean
fun (a b : ℝ) (p : Prod.{0, 0} ℤ ℤ) =>
  HMul.hMul.{0, 0, 0}
    (Real.exp
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) a)
        (HPow.hPow.{0, 0, 0} (↑p.1) 2)))
    (Real.exp
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) b)
        (HPow.hPow.{0, 0, 0} (↑p.2) 2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.referenceDensity

[definition declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L27)

```lean
ℤ → ℝ → ℝ
```

Definition:

```lean
fun (j : ℤ) (E : ℝ) =>
  HDiv.hDiv.{0, 0, 0} 1
    √(HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} E 2) (HPow.hPow.{0, 0, 0} (↑j) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.referenceDensity_le_one

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L120)

```lean
∀ {j : ℤ} {E : ℝ},
  LE.le.{0} (HAdd.hAdd.{0, 0, 0} (abs.{0} ↑j) 1) E →
    LE.le.{0} (ConjectureD.Analytic.referenceDensity j E) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.referenceDensity_nonneg

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L50)

```lean
∀ (j : ℤ) (E : ℝ), LE.le.{0} 0 (ConjectureD.Analytic.referenceDensity j E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.referenceDensity_zero

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L82)

```lean
∀ {E : ℝ},
  LE.le.{0} 0 E → Eq.{1} (ConjectureD.Analytic.referenceDensity 0 E) (HDiv.hDiv.{0, 0, 0} 1 E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.referenceMeasure

[definition declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L30)

```lean
ℤ → MeasureTheory.Measure.{0} ℝ
```

Definition:

```lean
fun (j : ℤ) =>
  MeasureTheory.Measure.withDensity.{0}
    (MeasureTheory.Measure.restrict.{0} MeasureTheory.MeasureSpace.volume.{0}
      (Set.Ioi.{0} (abs.{0} ↑j)))
    fun (E : ℝ) => ENNReal.ofReal (ConjectureD.Analytic.referenceDensity j E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.referenceMeasure_absolutelyContinuous_energySpace

[theorem declaration](../../ConjectureD/Analytic/WeightedMoment.lean#L19)

```lean
∀ (j : ℤ),
  MeasureTheory.Measure.AbsolutelyContinuous.{0} (ConjectureD.Analytic.referenceMeasure j)
    (ConjectureD.Analytic.energySpaceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.referenceMeasure_ae_above_edge

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L226)

```lean
∀ (j : ℤ), ∀ᵐ (E : ℝ) ∂ConjectureD.Analytic.referenceMeasure j, LT.lt.{0} (abs.{0} ↑j) E
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.referenceMeasure_le_energySpaceMeasure

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L17)

```lean
∀ (j : ℤ),
  LE.le.{0} (ConjectureD.Analytic.referenceMeasure j) (ConjectureD.Analytic.energySpaceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.referenceMeasure_zero

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L244)

```lean
Eq.{1} (ConjectureD.Analytic.referenceMeasure 0)
  (MeasureTheory.Measure.withDensity.{0}
    (MeasureTheory.Measure.restrict.{0} MeasureTheory.MeasureSpace.volume.{0} (Set.Ioi.{0} 0))
    fun (E : ℝ) => ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} 1 E))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.reference_integral_norm_sq_eq_eLpNorm_sq

[theorem declaration](../../ConjectureD/Analytic/IdentityFormContinuity.lean#L54)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.referenceMeasure j) →
    Eq.{1}
      (∫ (E : ℝ),
        HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E)) 2 ∂ConjectureD.Analytic.referenceMeasure j)
      (HPow.hPow.{0, 0, 0}
        (MeasureTheory.eLpNorm.{0, 0} f 2 (ConjectureD.Analytic.referenceMeasure j)).toReal 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.regularized_polynomial_eq_finite_laplaceTest

[theorem declaration](../../ConjectureD/Analytic/LaplaceWeight.lean#L20)

```lean
∀ (p : Polynomial.{0} ℂ) (E : ℝ),
  Eq.{1}
    (HMul.hMul.{0, 0, 0} (↑(ConjectureD.Analytic.laplaceRegularizer E))
      (Polynomial.eval.{0} (↑(Real.exp (Neg.neg.{0} E))) p))
    (∑ k ∈ Finset.range (HAdd.hAdd.{0, 0, 0} (Polynomial.natDegree.{0} p) 1),
      HMul.hMul.{0, 0, 0} ((Polynomial.coeff.{0} p) k) ↑(ConjectureD.Analytic.laplaceTest k E))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.regularized_reference_integrable

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L153)

```lean
∀ (j : ℤ),
  MeasureTheory.IntegrableOn.{0, 0}
    (fun (E : ℝ) =>
      HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.laplaceWeight E)
        (ConjectureD.Analytic.referenceDensity j E))
    (Set.Ioi.{0} (abs.{0} ↑j)) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.regularized_reference_tail_integrable

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L130)

```lean
∀ (j : ℤ),
  MeasureTheory.IntegrableOn.{0, 0}
    (fun (E : ℝ) =>
      HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.laplaceWeight E)
        (ConjectureD.Analytic.referenceDensity j E))
    (Set.Ioi.{0} (HAdd.hAdd.{0, 0, 0} (abs.{0} ↑j) 1)) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueKloostermanSum

[definition declaration](../../ConjectureD/Analytic/Selberg.lean#L19)

```lean
(c : ℕ) → [NeZero.{0} c] → ZMod c → ZMod c → ℂ
```

Definition:

```lean
fun (c : ℕ) [NeZero.{0} c] (m n : ZMod c) =>
  ∑ u : Units.{0} (ZMod c),
    ZMod.stdAddChar
      (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} m ↑u) (HMul.hMul.{0, 0, 0} n ↑(Inv.inv.{0} u)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueKloostermanSum_eq_index

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L26)

```lean
∀ (c : ℕ) [inst : NeZero.{0} c] (m n : ℤ),
  Eq.{1} (ConjectureD.Analytic.residueKloostermanSum c ↑m ↑n)
    (ConjectureD.Analytic.kloostermanSum m n (HSub.hSub.{0, 0, 0} c 1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueKloostermanSum_eq_linear_constraint

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L108)

```lean
∀ (c : ℕ) [inst : NeZero.{0} c] (m n : ZMod c),
  Eq.{1} (ConjectureD.Analytic.residueKloostermanSum c m n)
    (∑ a : ZMod c,
      ∑ y : ZMod c,
        ite.{1} (Eq.{1} (HAdd.hAdd.{0, 0, 0} m (HMul.hMul.{0, 0, 0} a y)) 0)
          (ZMod.stdAddChar (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} n y) a)) 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueKloostermanSum_eq_product_constraint

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L65)

```lean
∀ (c : ℕ) [inst : NeZero.{0} c] (m n : ZMod c),
  Eq.{1} (ConjectureD.Analytic.residueKloostermanSum c m n)
    (∑ x : ZMod c,
      ∑ y : ZMod c,
        ite.{1} (Eq.{1} (HMul.hMul.{0, 0, 0} x y) 1)
          (ZMod.stdAddChar
            (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} m x) (HMul.hMul.{0, 0, 0} n y)))
          0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueKloostermanSum_eq_product_pairs

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L57)

```lean
∀ (c : ℕ) [inst : NeZero.{0} c] (m n : ZMod c),
  Eq.{1} (ConjectureD.Analytic.residueKloostermanSum c m n)
    (∑ p :
      Subtype.{1} fun (p : Prod.{0, 0} (ZMod c) (ZMod c)) => Eq.{1} (HMul.hMul.{0, 0, 0} p.1 p.2) 1,
      ZMod.stdAddChar
        (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} m (↑p).1) (HMul.hMul.{0, 0, 0} n (↑p).2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueKloostermanSum_eq_triple_sum

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L76)

```lean
∀ (c : ℕ) [inst : NeZero.{0} c] (m n : ZMod c),
  Eq.{1} (ConjectureD.Analytic.residueKloostermanSum c m n)
    (HDiv.hDiv.{0, 0, 0}
      (∑ a : ZMod c,
        ∑ x : ZMod c,
          ∑ y : ZMod c,
            ZMod.stdAddChar
              (HSub.hSub.{0, 0, 0}
                (HAdd.hAdd.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0} x (HAdd.hAdd.{0, 0, 0} m (HMul.hMul.{0, 0, 0} a y)))
                  (HMul.hMul.{0, 0, 0} n y))
                a))
      ↑c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueKloostermanSum_int

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L23)

```lean
∀ (m n : ℤ) (c : ℕ),
  Eq.{1} (ConjectureD.Analytic.residueKloostermanSum (HAdd.hAdd.{0, 0, 0} c 1) ↑m ↑n)
    (ConjectureD.Analytic.kloostermanSum m n c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueKloostermanSum_selberg

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L188)

```lean
∀ (c : ℕ) [inst : NeZero.{0} c] (m n : ℤ),
  Eq.{1} (ConjectureD.Analytic.residueKloostermanSum c ↑m ↑n)
    (∑ d : Subtype.{1} fun (d : ℕ) => Dvd.dvd.{0} d c,
      ite.{1} (Dvd.dvd.{0} (↑↑d) m ∧ Dvd.dvd.{0} (↑↑d) n)
        (HMul.hMul.{0, 0, 0} (↑↑d)
          (ConjectureD.Analytic.residueKloostermanSum (HDiv.hDiv.{0, 0, 0} c ↑d)
            (HMul.hMul.{0, 0, 0} ↑(HDiv.hDiv.{0, 0, 0} m ↑↑d) ↑(HDiv.hDiv.{0, 0, 0} n ↑↑d)) 1))
        0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueLiftEquiv

[definition declaration](../../ConjectureD/Analytic/SelbergLift.lean#L30)

```lean
(d q : ℕ) →
  [NeZero.{0} d] →
    [NeZero.{0} q] →
      (x : ZMod q) →
        Equiv.{1, 1} (ZMod d)
          (Subtype.{1} fun (y : ZMod (HMul.hMul.{0, 0, 0} d q)) =>
            Eq.{1} ((ConjectureD.Analytic.residueReduction d q) y) x)
```

Definition:

```lean
fun (d q : ℕ) [NeZero.{0} d] [NeZero.{0} q] (x : ZMod q) =>
  Equiv.mk.{1, 1}
    (fun (t : ZMod d) =>
      Subtype.mk.{1} (↑(HAdd.hAdd.{0, 0, 0} x.val (HMul.hMul.{0, 0, 0} q t.val)))
        (ConjectureD.Analytic.residueLiftEquiv._proof_1 d q x t))
    (fun
        (y :
          Subtype.{1} fun (y : ZMod (HMul.hMul.{0, 0, 0} d q)) =>
            Eq.{1} ((ConjectureD.Analytic.residueReduction d q) y) x) =>
      ↑(HDiv.hDiv.{0, 0, 0} (↑y).val q))
    (ConjectureD.Analytic.residueLiftEquiv._proof_2 d q x)
    (ConjectureD.Analytic.residueLiftEquiv._proof_4 d q x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueLiftEquiv_apply

[theorem declaration](../../ConjectureD/Analytic/SelbergLift.lean#L55)

```lean
∀ (d q : ℕ) [inst : NeZero.{0} d] [inst_1 : NeZero.{0} q] (x : ZMod q) (t : ZMod d),
  Eq.{1} ↑((ConjectureD.Analytic.residueLiftEquiv d q x) t)
    ↑(HAdd.hAdd.{0, 0, 0} x.val (HMul.hMul.{0, 0, 0} q t.val))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.residueReduction

[definition declaration](../../ConjectureD/Analytic/SelbergLift.lean#L16)

```lean
(d q : ℕ) → RingHom.{0, 0} (ZMod (HMul.hMul.{0, 0, 0} d q)) (ZMod q)
```

Definition:

```lean
fun (d q : ℕ) => ZMod.castHom.{0} (dvd_mul_left.{0} q d) (ZMod q)
```

Transitive axioms: `propext`, `Quot.sound`.

## ConjectureD.Analytic.residueReduction_eq_val

[theorem declaration](../../ConjectureD/Analytic/SelbergCongruence.lean#L20)

```lean
∀ (d q : ℕ) [NeZero.{0} d] [NeZero.{0} q] (y : ZMod (HMul.hMul.{0, 0, 0} d q)),
  Eq.{1} ((ConjectureD.Analytic.residueReduction d q) y) ↑y.val
```

Transitive axioms: `propext`, `Quot.sound`.

## ConjectureD.Analytic.residueReduction_intCast

[theorem declaration](../../ConjectureD/Analytic/SelbergCongruence.lean#L16)

```lean
∀ (d q : ℕ) (m : ℤ), Eq.{1} ((ConjectureD.Analytic.residueReduction d q) ↑m) ↑m
```

Transitive axioms: `propext`, `Quot.sound`.

## ConjectureD.Analytic.residueReduction_natCast

[theorem declaration](../../ConjectureD/Analytic/SelbergLift.lean#L20)

```lean
∀ (d q k : ℕ), Eq.{1} ((ConjectureD.Analytic.residueReduction d q) ↑k) ↑k
```

Transitive axioms: `propext`, `Quot.sound`.

## ConjectureD.Analytic.rpow_le_add_endpoint

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L250)

```lean
∀ {y a b t : ℝ},
  LT.lt.{0} 0 y →
    LE.le.{0} a t →
      LE.le.{0} t b →
        LE.le.{0} (HPow.hPow.{0, 0, 0} y t)
          (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} y a) (HPow.hPow.{0, 0, 0} y b))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarCuspChannel

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierDerivative.lean#L19)

```lean
ℝ → ℂ → ℂ
```

Definition:

```lean
fun (y : ℝ) (s : ℂ) =>
  HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑y) s)
    (HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.spectralScattering s)
      (HPow.hPow.{0, 0, 0} (↑y) (HSub.hSub.{0, 0, 0} 1 s)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarCuspChannel_analyticAt

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierDerivative.lean#L26)

```lean
∀ {y : ℝ},
  LT.lt.{0} 0 y →
    ∀ {s : ℂ},
      LE.le.{0} (1 / 2) s.re →
        Ne.{1} s 1 → AnalyticAt.{0, 0, 0} ℂ (ConjectureD.Analytic.scalarCuspChannel y) s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarCuspChannel_deriv_half

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierDerivative.lean#L50)

```lean
∀ {y : ℝ},
  LT.lt.{0} 0 y →
    Eq.{1} (deriv.{0, 0} (ConjectureD.Analytic.scalarCuspChannel y) (1 / 2))
      (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑y) (1 / 2))
        (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 (Complex.log ↑y))
          (deriv.{0, 0} ConjectureD.Analytic.spectralScattering (1 / 2))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarCuspChannel_half

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierDerivative.lean#L23)

```lean
∀ (y : ℝ), Eq.{1} (ConjectureD.Analytic.scalarCuspChannel y (1 / 2)) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarCuspChannel_hasDerivAt_half

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierDerivative.lean#L34)

```lean
∀ {y : ℝ},
  LT.lt.{0} 0 y →
    HasDerivAt.{0, 0} (ConjectureD.Analytic.scalarCuspChannel y)
      (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑y) (1 / 2))
        (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 (Complex.log ↑y))
          (deriv.{0, 0} ConjectureD.Analytic.spectralScattering (1 / 2))))
      (1 / 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarCuspChannel_hasDerivAt_half_sqrt

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierDerivative.lean#L56)

```lean
∀ {y : ℝ},
  LT.lt.{0} 0 y →
    HasDerivAt.{0, 0} (ConjectureD.Analytic.scalarCuspChannel y)
      (HMul.hMul.{0, 0, 0} (↑√y)
        (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑(Real.log y))
          (deriv.{0, 0} ConjectureD.Analytic.spectralScattering (1 / 2))))
      (1 / 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarEisenstein

[definition declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L173)

```lean
UpperHalfPlane → ℂ → ℂ
```

Definition:

```lean
fun (z : UpperHalfPlane) (s : ℂ) =>
  HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.completedLatticeEisenstein z s)
    (ConjectureD.Analytic.spectralZetaReciprocal (HMul.hMul.{0, 0, 0} 2 s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarEisenstein_analyticAt

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L197)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 → AnalyticAt.{0, 0, 0} ℂ (ConjectureD.Analytic.scalarEisenstein z) s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarEisenstein_eq_complexPoincareSeries

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L205)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Eq.{1} (ConjectureD.Analytic.scalarEisenstein z s)
      (ConjectureD.Analytic.complexPoincareSeries 0 0 s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarEisenstein_half

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L193)

```lean
∀ (z : UpperHalfPlane), Eq.{1} (ConjectureD.Analytic.scalarEisenstein z (1 / 2)) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarEisenstein_smul

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L188)

```lean
∀ (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (z : UpperHalfPlane) (s : ℂ),
  Eq.{1} (ConjectureD.Analytic.scalarEisenstein (HSMul.hSMul.{0, 0, 0} g z) s)
    (ConjectureD.Analytic.scalarEisenstein z s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarHorizontalMap

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L18)

```lean
{y : ℝ} → LT.lt.{0} 0 y → ℂ → ContinuousMap.{0, 0} ↑ConjectureD.Analytic.HorizontalInterval ℂ
```

Definition:

```lean
fun {y : ℝ} (hy : LT.lt.{0} 0 y) (s : ℂ) =>
  HSMul.hSMul.{0, 0, 0}
    (HDiv.hDiv.{0, 0, 0} (ConjectureD.Analytic.spectralZetaReciprocal (HMul.hMul.{0, 0, 0} 2 s)) 2)
    (WeakFEPair.Λ.{0} (ConjectureD.Analytic.horizontalThetaFEPair hy) s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarHorizontalMap_analyticAt

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L70)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 → AnalyticAt.{0, 0, 0} ℂ (ConjectureD.Analytic.scalarHorizontalMap hy) s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarHorizontalMap_apply

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L22)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) (s : ℂ) (x : ↑ConjectureD.Analytic.HorizontalInterval),
  Eq.{1} ((ConjectureD.Analytic.scalarHorizontalMap hy s) x)
    (ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint (↑x) hy) s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarHorizontalMap_deriv_apply

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L81)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 →
      ∀ (x : ↑ConjectureD.Analytic.HorizontalInterval),
        Eq.{1} ((deriv.{0, 0} (ConjectureD.Analytic.scalarHorizontalMap hy) s) x)
          (deriv.{0, 0}
            (ConjectureD.Analytic.scalarEisenstein (ConjectureD.Analytic.horizontalPoint (↑x) hy))
            s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarHorizontalMap_differentiableAt

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierScalar.lean#L57)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 → DifferentiableAt.{0, 0, 0} ℂ (ConjectureD.Analytic.scalarHorizontalMap hy) s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarPoincareContinuation

[definition declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L20)

```lean
ℂ → ℂ → UpperHalfPlane → ℂ
```

Definition:

```lean
fun (E s : ℂ) (z : UpperHalfPlane) =>
  HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.scalarEisenstein z s)
    (ConjectureD.Analytic.complexPoincareEnergyDifference E 0 s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarPoincareContinuation_analyticAt_energy

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L53)

```lean
∀ (E : ℂ) (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 0 s.re →
    AnalyticAt.{0, 0, 0} ℂ (fun (E : ℂ) => ConjectureD.Analytic.scalarPoincareContinuation E s z) E
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarPoincareContinuation_analyticAt_exponent

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L46)

```lean
∀ (E : ℂ) (z : UpperHalfPlane) {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 →
      AnalyticAt.{0, 0, 0} ℂ (fun (s : ℂ) => ConjectureD.Analytic.scalarPoincareContinuation E s z)
        s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarPoincareContinuation_eq_series

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L38)

```lean
∀ (E : ℂ) {s : ℂ},
  LT.lt.{0} 1 s.re →
    ∀ (z : UpperHalfPlane),
      Eq.{1} (ConjectureD.Analytic.scalarPoincareContinuation E s z)
        (ConjectureD.Analytic.complexPoincareSeries E 0 s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarPoincareContinuation_smul

[theorem declaration](../../ConjectureD/Analytic/ScalarSeedContinuation.lean#L28)

```lean
∀ (E s : ℂ) (g : Matrix.SpecialLinearGroup.{0, 0} (Fin 2) ℤ) (z : UpperHalfPlane),
  Eq.{1} (ConjectureD.Analytic.scalarPoincareContinuation E s (HSMul.hSMul.{0, 0, 0} g z))
    (ConjectureD.Analytic.scalarPoincareContinuation E s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarThetaAverage

[definition declaration](../../ConjectureD/Analytic/EisensteinFourierMellin.lean#L56)

```lean
ℝ → ℝ → ℝ
```

Definition:

```lean
fun (y t : ℝ) =>
  HAdd.hAdd.{0, 0, 0} (HurwitzZeta.evenKernel 0 (HDiv.hDiv.{0, 0, 0} t y))
    (HMul.hMul.{0, 0, 0} (√(HDiv.hDiv.{0, 0, 0} y t))
      (HSub.hSub.{0, 0, 0} (HurwitzZeta.evenKernel 0 (HMul.hMul.{0, 0, 0} t y)) 1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalarThetaAverage_eq

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierMellin.lean#L60)

```lean
∀ (y t : ℝ),
  Eq.{1} (ConjectureD.Analytic.scalarThetaAverage y t)
    (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 √(HDiv.hDiv.{0, 0, 0} t y))
      (HSub.hSub.{0, 0, 0}
        (HAdd.hAdd.{0, 0, 0} (HurwitzZeta.evenKernel 0 (HMul.hMul.{0, 0, 0} t y))
          (HurwitzZeta.evenKernel 0 (HDiv.hDiv.{0, 0, 0} y t)))
        1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalar_energy_dual_integrable

[theorem declaration](../../ConjectureD/Analytic/ReferenceDualMoment.lean#L73)

```lean
MeasureTheory.IntegrableOn.{0, 0}
  (fun (E : ℝ) =>
    HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} E (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
      (ConjectureD.Analytic.referenceDensity 0 E))
  (Set.Ioi.{0} 0) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalar_laplaceTest_integrable

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L145)

```lean
∀ (k : ℕ),
  MeasureTheory.IntegrableOn.{0, 0}
    (fun (E : ℝ) =>
      HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} E (Neg.neg.{0} (1 / 2)))
        (ConjectureD.Analytic.laplaceTest k E))
    (Set.Ioi.{0} 0) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalar_laplaceTest_integral

[theorem declaration](../../ConjectureD/Analytic/LaplaceTest.lean#L153)

```lean
∀ (k : ℕ),
  Eq.{1}
    (∫ (E : ℝ) in Set.Ioi.{0} 0,
      HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} E (Neg.neg.{0} (1 / 2)))
        (ConjectureD.Analytic.laplaceTest k E))
    (HSub.hSub.{0, 0, 0}
      (HDiv.hDiv.{0, 0, 0} 1 √(HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.laplaceHeight k)))
      (HDiv.hDiv.{0, 0, 0} 1
        √(HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.laplaceHeight (HAdd.hAdd.{0, 0, 0} k 1)))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalar_origin_atom_transform

[theorem declaration](../../ConjectureD/Analytic/ScalarNormalization.lean#L46)

```lean
∀ (y : ℝ),
  Eq.{1}
    (HMul.hMul.{0, 0, 0} (√y)
      (∫ (E : ℝ),
        Real.exp
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
            E) ∂MeasureTheory.Measure.dirac.{0} 0))
    √y
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalar_rank_one_integrable

[theorem declaration](../../ConjectureD/Analytic/ScalarNormalization.lean#L15)

```lean
∀ {y : ℝ},
  LT.lt.{0} 0 y →
    MeasureTheory.IntegrableOn.{0, 0}
      (fun (E : ℝ) =>
        HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} E (Neg.neg.{0} (1 / 2)))
          (Real.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y) E)))
      (Set.Ioi.{0} 0) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalar_rank_one_integral

[theorem declaration](../../ConjectureD/Analytic/ScalarNormalization.lean#L23)

```lean
∀ {y : ℝ},
  LT.lt.{0} 0 y →
    Eq.{1}
      (∫ (E : ℝ) in Set.Ioi.{0} 0,
        HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} E (Neg.neg.{0} (1 / 2)))
          (Real.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y) E)))
      (HDiv.hDiv.{0, 0, 0} 1 √(HMul.hMul.{0, 0, 0} 2 y))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalar_rank_one_normalization

[theorem declaration](../../ConjectureD/Analytic/ScalarNormalization.lean#L38)

```lean
∀ {y : ℝ},
  LT.lt.{0} 0 y →
    Eq.{1}
      (HMul.hMul.{0, 0, 0} (√y)
        (∫ (E : ℝ) in Set.Ioi.{0} 0,
          HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} E (Neg.neg.{0} (1 / 2)))
            (Real.exp
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y) E))))
      (HDiv.hDiv.{0, 0, 0} 1 √2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.scalar_regularized_reference_integrable

[theorem declaration](../../ConjectureD/Analytic/ReferenceMeasure.lean#L104)

```lean
MeasureTheory.IntegrableOn.{0, 0}
  (fun (E : ℝ) =>
    HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.laplaceWeight E)
      (ConjectureD.Analytic.referenceDensity 0 E))
  (Set.Ioi.{0} 0) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.selbergUnitPairEquiv

[definition declaration](../../ConjectureD/Analytic/Selberg.lean#L47)

```lean
(c : ℕ) →
  Equiv.{1, 1} (Units.{0} (ZMod c))
    (Subtype.{1} fun (p : Prod.{0, 0} (ZMod c) (ZMod c)) => Eq.{1} (HMul.hMul.{0, 0, 0} p.1 p.2) 1)
```

Definition:

```lean
fun (c : ℕ) =>
  Equiv.mk.{1, 1}
    (fun (u : Units.{0} (ZMod c)) =>
      Subtype.mk.{1} (Prod.mk.{0, 0} ↑u ↑(Inv.inv.{0} u))
        (ConjectureD.Analytic.selbergUnitPairEquiv._proof_1 c u))
    (fun
        (p :
          Subtype.{1} fun (p : Prod.{0, 0} (ZMod c) (ZMod c)) =>
            Eq.{1} (HMul.hMul.{0, 0, 0} p.1 p.2) 1) =>
      Units.mkOfMulEqOne.{0} (↑p).1 (↑p).2 (ConjectureD.Analytic.selbergUnitPairEquiv._proof_3 c p))
    (ConjectureD.Analytic.selbergUnitPairEquiv._proof_5 c)
    (ConjectureD.Analytic.selbergUnitPairEquiv._proof_7 c)
```

Transitive axioms: `propext`, `Quot.sound`.

## ConjectureD.Analytic.selberg_character_delta

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L38)

```lean
∀ (c : ℕ) [inst : NeZero.{0} c] (a b : ZMod c),
  Eq.{1} (ite.{1} (Eq.{1} a 0) (ZMod.stdAddChar b) 0)
    (HDiv.hDiv.{0, 0, 0}
      (∑ x : ZMod c, ZMod.stdAddChar (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} x a) b)) ↑c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.selberg_character_orthogonality

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L32)

```lean
∀ (c : ℕ) [inst : NeZero.{0} c] (b : ZMod c),
  Eq.{1} (∑ x : ZMod c, ZMod.stdAddChar (HMul.hMul.{0, 0, 0} x b)) (ite.{1} (Eq.{1} b 0) (↑c) 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.selberg_divisor_block

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L160)

```lean
∀ (d q : ℕ) [inst : NeZero.{0} d] [inst_1 : NeZero.{0} q] (m n : ℤ),
  Eq.{1}
    (∑ a : Units.{0} (ZMod q),
      ∑ y : ZMod (HMul.hMul.{0, 0, 0} d q),
        ite.{1}
          (Eq.{1}
            (HAdd.hAdd.{0, 0, 0} (↑m) (HMul.hMul.{0, 0, 0} (↑(HMul.hMul.{0, 0, 0} d (↑a).val)) y))
            0)
          (ZMod.stdAddChar
            (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑n) y) ↑(HMul.hMul.{0, 0, 0} d (↑a).val)))
          0)
    (ite.{1} (Dvd.dvd.{0} (↑d) m ∧ Dvd.dvd.{0} (↑d) n)
      (HMul.hMul.{0, 0, 0} (↑d)
        (ConjectureD.Analytic.residueKloostermanSum q
          (HMul.hMul.{0, 0, 0} ↑(HDiv.hDiv.{0, 0, 0} m ↑d) ↑(HDiv.hDiv.{0, 0, 0} n ↑d)) 1))
      0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.selberg_divisor_block_of_mul

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L176)

```lean
∀ (c d q : ℕ) [inst : NeZero.{0} c] [NeZero.{0} d] [inst_2 : NeZero.{0} q],
  Eq.{1} c (HMul.hMul.{0, 0, 0} d q) →
    ∀ (m n : ℤ),
      Eq.{1}
        (∑ a : Units.{0} (ZMod q),
          ∑ y : ZMod c,
            ite.{1}
              (Eq.{1}
                (HAdd.hAdd.{0, 0, 0} (↑m)
                  (HMul.hMul.{0, 0, 0} (↑(HMul.hMul.{0, 0, 0} d (↑a).val)) y))
                0)
              (ZMod.stdAddChar
                (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑n) y)
                  ↑(HMul.hMul.{0, 0, 0} d (↑a).val)))
              0)
        (ite.{1} (Dvd.dvd.{0} (↑d) m ∧ Dvd.dvd.{0} (↑d) n)
          (HMul.hMul.{0, 0, 0} (↑d)
            (ConjectureD.Analytic.residueKloostermanSum q
              (HMul.hMul.{0, 0, 0} ↑(HDiv.hDiv.{0, 0, 0} m ↑d) ↑(HDiv.hDiv.{0, 0, 0} n ↑d)) 1))
          0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.selberg_divisor_unit_inner

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L133)

```lean
∀ (d q : ℕ) [inst : NeZero.{0} d] [inst_1 : NeZero.{0} q] (m n : ℤ) (a : Units.{0} (ZMod q)),
  Eq.{1}
    (∑ y : ZMod (HMul.hMul.{0, 0, 0} d q),
      ite.{1}
        (Eq.{1}
          (HAdd.hAdd.{0, 0, 0} (↑m) (HMul.hMul.{0, 0, 0} (↑(HMul.hMul.{0, 0, 0} d (↑a).val)) y)) 0)
        (ZMod.stdAddChar
          (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑n) y) ↑(HMul.hMul.{0, 0, 0} d (↑a).val)))
        0)
    (ite.{1} (Dvd.dvd.{0} (↑d) m ∧ Dvd.dvd.{0} (↑d) n)
      (HMul.hMul.{0, 0, 0} (↑d)
        (ZMod.stdAddChar
          (HSub.hSub.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} n ↑d))
              (HMul.hMul.{0, 0, 0} (Neg.neg.{0} ↑(Inv.inv.{0} a)) ↑(HDiv.hDiv.{0, 0, 0} m ↑d)))
            ↑a)))
      0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.selberg_linear_congruence_iff

[theorem declaration](../../ConjectureD/Analytic/SelbergCongruence.lean#L88)

```lean
∀ (d q : ℕ) [NeZero.{0} d] [NeZero.{0} q] (m : ℤ) (a : Units.{0} (ZMod q))
  (y : ZMod (HMul.hMul.{0, 0, 0} d q)),
  Eq.{1} (HAdd.hAdd.{0, 0, 0} (↑m) (HMul.hMul.{0, 0, 0} (↑(HMul.hMul.{0, 0, 0} d (↑a).val)) y)) 0 ↔
    Dvd.dvd.{0} (↑d) m ∧
      Eq.{1} ((ConjectureD.Analytic.residueReduction d q) y)
        (HMul.hMul.{0, 0, 0} (Neg.neg.{0} ↑(Inv.inv.{0} a)) ↑(HDiv.hDiv.{0, 0, 0} m ↑d))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.selberg_quotient_product

[theorem declaration](../../ConjectureD/Analytic/Selberg.lean#L203)

```lean
∀ {m n d : ℤ},
  Ne.{1} d 0 →
    Dvd.dvd.{0} d m →
      Dvd.dvd.{0} d n →
        Eq.{1} (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} m d) (HDiv.hDiv.{0, 0, 0} n d))
          (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} m n) (HPow.hPow.{0, 0, 0} d 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sesquilinearOperator

[definition declaration](../../ConjectureD/Analytic/LowBandOperatorRiesz.lean#L58)

```lean
{H : Type u_1} →
  [inst : NormedAddCommGroup.{u_1} H] →
    [inst_1 : InnerProductSpace.{0, u_1} ℂ H] →
      [CompleteSpace.{u_1} H] →
        ContinuousLinearMap.{0, 0, u_1, u_1} (starRingEnd.{0} ℂ) H
            (ContinuousLinearMap.{0, 0, u_1, 0} (RingHom.id.{0} ℂ) H ℂ) →
          ContinuousLinearMap.{0, 0, u_1, u_1} (RingHom.id.{0} ℂ) H H
```

Universe parameters: `u_1`.

Definition:

```lean
fun {H : Type u_1} [NormedAddCommGroup.{u_1} H] [InnerProductSpace.{0, u_1} ℂ H]
    [CompleteSpace.{u_1} H]
    (B :
      ContinuousLinearMap.{0, 0, u_1, u_1} (starRingEnd.{0} ℂ) H
        (ContinuousLinearMap.{0, 0, u_1, 0} (RingHom.id.{0} ℂ) H ℂ)) =>
  ContinuousLinearMap.adjoint.{0, u_1, u_1}
    (InnerProductSpace.continuousLinearMapOfBilin.{0, u_1} B)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.seven_fifths_sqrt_le_sqrt_two_mul

[theorem declaration](../../ConjectureD/Analytic/SpinRadical.lean#L54)

```lean
∀ {e : ℝ}, LE.le.{0} 0 e → LE.le.{0} (HMul.hMul.{0, 0, 0} (7 / 5) √e) √(HMul.hMul.{0, 0, 0} 2 e)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.shifted_gaussian_poisson

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L22)

```lean
∀ {a : ℝ},
  LT.lt.{0} 0 a →
    ∀ (u : ℝ),
      Eq.{1}
        (∑' (n : ℤ),
          Complex.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} ↑Real.pi) ↑a)
              (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} ↑n ↑u) 2)))
        (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} (↑a) (1 / 2)))
          (∑' (k : ℤ),
            Complex.exp
              (HAdd.hAdd.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (Neg.neg.{0} ↑Real.pi) ↑a)
                  (HPow.hPow.{0, 0, 0} (↑k) 2))
                (HMul.hMul.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I) ↑u)
                  ↑k))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.shifted_gaussian_poisson_sqrt

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L54)

```lean
∀ {a : ℝ},
  LT.lt.{0} 0 a →
    ∀ (u : ℝ),
      Eq.{1}
        (∑' (n : ℤ),
          Complex.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} ↑Real.pi) ↑a)
              (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} ↑n ↑u) 2)))
        (HMul.hMul.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} 1 √a))
          (∑' (k : ℤ),
            Complex.exp
              (HAdd.hAdd.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (Neg.neg.{0} ↑Real.pi) ↑a)
                  (HPow.hPow.{0, 0, 0} (↑k) 2))
                (HMul.hMul.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I) ↑u)
                  ↑k))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.shifted_inverse_sqrt_integrableOn

[theorem declaration](../../ConjectureD/Analytic/ReferenceEdge.lean#L26)

```lean
∀ (r B : ℝ),
  MeasureTheory.IntegrableOn.{0, 0}
    (fun (E : ℝ) => HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} E r) (Neg.neg.{0} (1 / 2)))
    (Set.Ioo.{0} r B) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedCuspBottomRow

[definition declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L23)

```lean
Prod.{0, 0} ConjectureD.Analytic.CuspCoset Bool → ↑ConjectureD.Analytic.PrimitiveRow
```

Definition:

```lean
fun (p : Prod.{0, 0} ConjectureD.Analytic.CuspCoset Bool) =>
  Subtype.mk.{1}
    (ite.{1} (Eq.{1} p.2 Bool.true) (ConjectureD.Analytic.cuspBottomRow p.1)
      (Neg.neg.{0} (ConjectureD.Analytic.cuspBottomRow p.1)))
    (ConjectureD.Analytic.signedCuspBottomRow._proof_1 p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedCuspBottomRow_height

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L83)

```lean
∀ (q : ConjectureD.Analytic.CuspCoset) (b : Bool) (s : ℂ) (z : UpperHalfPlane),
  Eq.{1}
    (HPow.hPow.{0, 0, 0}
      (↑(HDiv.hDiv.{0, 0, 0} z.im
          (Complex.normSq
            (HAdd.hAdd.{0, 0, 0}
              (HMul.hMul.{0, 0, 0}
                ↑(↑(ConjectureD.Analytic.cuspSignedRowEquiv (Prod.mk.{0, 0} q b)) 0) ↑z)
              ↑(↑(ConjectureD.Analytic.cuspSignedRowEquiv (Prod.mk.{0, 0} q b)) 1)))))
      s)
    (ConjectureD.Analytic.complexPoincareTerm 0 0 s z q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedCuspBottomRow_injective

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L47)

```lean
Function.Injective.{1, 1} ConjectureD.Analytic.signedCuspBottomRow
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedCuspBottomRow_surjective

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L66)

```lean
Function.Surjective.{1, 1} ConjectureD.Analytic.signedCuspBottomRow
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegrable_complex_pow_of_real

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L58)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {j : ℕ},
  (MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) => HPow.hPow.{0, 0, 0} x j) →
    MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) => HPow.hPow.{0, 0, 0} (↑x) j
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegrable_polynomial

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L93)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {k : ℕ} (p : Polynomial.{0} ℂ),
  LE.le.{0} (Polynomial.natDegree.{0} p) k →
    (∀ (j : ℕ),
        LE.le.{0} j k →
          MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) =>
            HPow.hPow.{0, 0, 0} (↑x) j) →
      MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) => Polynomial.eval.{0} (↑x) p
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegrable_shifted_sum

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L123)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {k : ℕ},
  (∀ (j : ℕ),
      LE.le.{0} j k →
        MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) =>
          HPow.hPow.{0, 0, 0} (↑x) j) →
    ∀ (c : ℂ) (a : ℕ → ℂ),
      MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) =>
        ∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
          HMul.hMul.{0, 0, 0} (a j) (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegral_complex_ofReal

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L50)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {f : ℝ → ℝ},
  MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν f →
    Eq.{1} (∫ᵛ (x : ℝ), ↑(f x) ∂<•ν) ↑(∫ᵛ (x : ℝ), f x ∂<•ν)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegral_complex_pow_eq_of_real

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L63)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {j : ℕ},
  (MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) => HPow.hPow.{0, 0, 0} x j) →
    Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} x j ∂<•ν) 0 →
      Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂<•ν) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegral_const_mul

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L72)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {f : ℝ → ℂ},
  MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν f →
    ∀ (a : ℂ),
      Eq.{1} (∫ᵛ (x : ℝ), HMul.hMul.{0, 0, 0} a (f x) ∂<•ν)
        (HMul.hMul.{0, 0, 0} a (∫ᵛ (x : ℝ), f x ∂<•ν))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegral_eq_jordan

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L27)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E]
  {ν : MeasureTheory.SignedMeasure.{0} ℝ} {f : ℝ → E},
  MeasureTheory.VectorMeasure.Integrable.{0, u_1, 0} ν f →
    Eq.{u_1 + 1} (∫ᵛ (x : ℝ), f x ∂<•ν)
      (HSub.hSub.{u_1, u_1, u_1}
        (∫ (x : ℝ),
          f
            x ∂MeasureTheory.JordanDecomposition.posPart.{0}
            (MeasureTheory.SignedMeasure.toJordanDecomposition.{0} ν))
        (∫ (x : ℝ),
          f
            x ∂MeasureTheory.JordanDecomposition.negPart.{0}
            (MeasureTheory.SignedMeasure.toJordanDecomposition.{0} ν)))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegral_polynomial_eq_zero

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L104)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {k : ℕ} (p : Polynomial.{0} ℂ),
  LE.le.{0} (Polynomial.natDegree.{0} p) k →
    (∀ (j : ℕ),
        LE.le.{0} j k →
          MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) =>
            HPow.hPow.{0, 0, 0} (↑x) j) →
      (∀ (j : ℕ), LE.le.{0} j k → Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂<•ν) 0) →
        Eq.{1} (∫ᵛ (x : ℝ), Polynomial.eval.{0} (↑x) p ∂<•ν) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegral_shifted_pow_eq_zero

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L112)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {k : ℕ},
  (∀ (j : ℕ),
      LE.le.{0} j k →
        MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) =>
          HPow.hPow.{0, 0, 0} (↑x) j) →
    (∀ (j : ℕ), LE.le.{0} j k → Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂<•ν) 0) →
      ∀ (c : ℂ) {j : ℕ},
        LE.le.{0} j k →
          Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j ∂<•ν) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegral_shifted_sum_eq_zero

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L133)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {k : ℕ},
  (∀ (j : ℕ),
      LE.le.{0} j k →
        MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) =>
          HPow.hPow.{0, 0, 0} (↑x) j) →
    (∀ (j : ℕ), LE.le.{0} j k → Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂<•ν) 0) →
      ∀ (c : ℂ) (a : ℕ → ℂ),
        Eq.{1}
          (∫ᵛ (x : ℝ),
            ∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
              HMul.hMul.{0, 0, 0} (a j) (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} (↑x) c) j) ∂<•ν)
          0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedIntegral_sum_range_eq_zero

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L78)

```lean
∀ {ν : MeasureTheory.SignedMeasure.{0} ℝ} {k : ℕ} (a : ℕ → ℂ),
  (∀ (j : ℕ),
      LE.le.{0} j k →
        MeasureTheory.VectorMeasure.Integrable.{0, 0, 0} ν fun (x : ℝ) =>
          HPow.hPow.{0, 0, 0} (↑x) j) →
    (∀ (j : ℕ), LE.le.{0} j k → Eq.{1} (∫ᵛ (x : ℝ), HPow.hPow.{0, 0, 0} (↑x) j ∂<•ν) 0) →
      Eq.{1}
        (∫ᵛ (x : ℝ),
          ∑ j ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
            HMul.hMul.{0, 0, 0} (a j) (HPow.hPow.{0, 0, 0} (↑x) j) ∂<•ν)
        0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.signedMeasure_isFiniteMeasure_variation

[theorem declaration](../../ConjectureD/Analytic/SignedMomentIntegral.lean#L22)

```lean
∀ (ν : MeasureTheory.SignedMeasure.{0} ℝ),
  MeasureTheory.IsFiniteMeasure.{0} (MeasureTheory.VectorMeasure.variation.{0, 0} ν)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sinh_le_mul_exp

[theorem declaration](../../ConjectureD/Analytic/CoshBound.lean#L12)

```lean
∀ (x : ℝ), LE.le.{0} (Real.sinh x) (HMul.hMul.{0, 0, 0} x (Real.exp x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralFourierFactor

[definition declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L92)

```lean
ℂ → ℂ
```

Definition:

```lean
fun (s : ℂ) =>
  HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.spectralZetaReciprocal (HMul.hMul.{0, 0, 0} 2 s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralFourierFactor_eq_quotient

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L98)

```lean
∀ {s : ℂ},
  Ne.{1} s 0 →
    Ne.{1} s (1 / 2) →
      Eq.{1} (ConjectureD.Analytic.spectralFourierFactor s)
        (HDiv.hDiv.{0, 0, 0} 2 (completedRiemannZeta (HMul.hMul.{0, 0, 0} 2 s)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralFourierFactor_half

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L95)

```lean
Eq.{1} (ConjectureD.Analytic.spectralFourierFactor (1 / 2)) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralFourierFactor_hasDerivAt_half

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L105)

```lean
HasDerivAt.{0, 0} ConjectureD.Analytic.spectralFourierFactor 4 (1 / 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralScattering

[definition declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L115)

```lean
ℂ → ℂ
```

Definition:

```lean
fun (s : ℂ) =>
  HDiv.hDiv.{0, 0, 0}
    (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} s (HSub.hSub.{0, 0, 0} s 1))
      (ConjectureD.Analytic.spectralXi (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 s) 1)))
    (ConjectureD.Analytic.spectralXi (HMul.hMul.{0, 0, 0} 2 s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralScattering_analyticAt

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L161)

```lean
∀ {s : ℂ},
  LE.le.{0} (1 / 2) s.re →
    Ne.{1} s 1 → AnalyticAt.{0, 0, 0} ℂ ConjectureD.Analytic.spectralScattering s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralScattering_analyticAt_half

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L173)

```lean
AnalyticAt.{0, 0, 0} ℂ ConjectureD.Analytic.spectralScattering (1 / 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralScattering_eq_completedZeta_quotient

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L119)

```lean
∀ {s : ℂ},
  Ne.{1} s 0 →
    Ne.{1} s (1 / 2) →
      Ne.{1} s 1 →
        Eq.{1} (ConjectureD.Analytic.spectralScattering s)
          (HDiv.hDiv.{0, 0, 0}
            (completedRiemannZeta (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 s) 1))
            (completedRiemannZeta (HMul.hMul.{0, 0, 0} 2 s)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralScattering_half

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L136)

```lean
Eq.{1} (ConjectureD.Analytic.spectralScattering (1 / 2)) (-1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralScattering_one_sub

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L140)

```lean
∀ (s : ℂ),
  Eq.{1} (ConjectureD.Analytic.spectralScattering (HSub.hSub.{0, 0, 0} 1 s))
    (Inv.inv.{0} (ConjectureD.Analytic.spectralScattering s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralScattering_tendsto_half

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L179)

```lean
Filter.Tendsto.{0, 0} ConjectureD.Analytic.spectralScattering (nhds.{0} (1 / 2)) (nhds.{0} (-1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralXi

[definition declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L22)

```lean
ℂ → ℂ
```

Definition:

```lean
fun (s : ℂ) =>
  HAdd.hAdd.{0, 0, 0}
    (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} s (HSub.hSub.{0, 0, 0} s 1))
      (completedRiemannZeta₀ s))
    1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralXi_analyticAt

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L44)

```lean
∀ (s : ℂ), AnalyticAt.{0, 0, 0} ℂ ConjectureD.Analytic.spectralXi s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralXi_eq_mul_completedZeta

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L29)

```lean
∀ {s : ℂ},
  Ne.{1} s 0 →
    Ne.{1} s 1 →
      Eq.{1} (ConjectureD.Analytic.spectralXi s)
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} s (HSub.hSub.{0, 0, 0} s 1))
          (completedRiemannZeta s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralXi_ne_zero_of_one_le_re

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L53)

```lean
∀ {s : ℂ}, LE.le.{0} 1 s.re → Ne.{1} (ConjectureD.Analytic.spectralXi s) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralXi_one

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L27)

```lean
Eq.{1} (ConjectureD.Analytic.spectralXi 1) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralXi_one_sub

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L47)

```lean
∀ (s : ℂ),
  Eq.{1} (ConjectureD.Analytic.spectralXi (HSub.hSub.{0, 0, 0} 1 s))
    (ConjectureD.Analytic.spectralXi s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralXi_two_mul_ne_zero

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L154)

```lean
∀ {s : ℂ},
  LE.le.{0} (1 / 2) s.re → Ne.{1} (ConjectureD.Analytic.spectralXi (HMul.hMul.{0, 0, 0} 2 s)) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralXi_zero

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L25)

```lean
Eq.{1} (ConjectureD.Analytic.spectralXi 0) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralZetaReciprocal

[definition declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L68)

```lean
ℂ → ℂ
```

Definition:

```lean
fun (s : ℂ) =>
  HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} s (HSub.hSub.{0, 0, 0} s 1))
    (ConjectureD.Analytic.spectralXi s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralZetaReciprocal_analyticAt

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L81)

```lean
∀ {s : ℂ}, LE.le.{0} 1 s.re → AnalyticAt.{0, 0, 0} ℂ ConjectureD.Analytic.spectralZetaReciprocal s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralZetaReciprocal_eq_inv

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L74)

```lean
∀ {s : ℂ},
  Ne.{1} s 0 →
    Ne.{1} s 1 →
      Eq.{1} (ConjectureD.Analytic.spectralZetaReciprocal s) (Inv.inv.{0} (completedRiemannZeta s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralZetaReciprocal_hasDerivAt_one

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L86)

```lean
HasDerivAt.{0, 0} ConjectureD.Analytic.spectralZetaReciprocal 1 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spectralZetaReciprocal_one

[theorem declaration](../../ConjectureD/Analytic/SpectralScattering.lean#L71)

```lean
Eq.{1} (ConjectureD.Analytic.spectralZetaReciprocal 1) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spin_dual_integrable_referenceMeasure

[theorem declaration](../../ConjectureD/Analytic/ReferenceDualMoment.lean#L140)

```lean
∀ (j : ℤ),
  MeasureTheory.Integrable.{0, 0}
    (fun (E : ℝ) =>
      HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑j) 2)
        (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
    (ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spin_dual_reference_integrable

[theorem declaration](../../ConjectureD/Analytic/ReferenceDualMoment.lean#L107)

```lean
∀ (j : ℤ),
  MeasureTheory.IntegrableOn.{0, 0}
    (fun (E : ℝ) =>
      HMul.hMul.{0, 0, 0}
        (HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑j) 2)
          (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
        (ConjectureD.Analytic.referenceDensity j E))
    (Set.Ioi.{0} (abs.{0} ↑j)) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spin_dual_tail_integrable

[theorem declaration](../../ConjectureD/Analytic/ReferenceDualMoment.lean#L52)

```lean
∀ (j : ℤ),
  MeasureTheory.IntegrableOn.{0, 0}
    (fun (E : ℝ) =>
      HMul.hMul.{0, 0, 0}
        (HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑j) 2)
          (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
        (ConjectureD.Analytic.referenceDensity j E))
    (Set.Ioi.{0} (HAdd.hAdd.{0, 0, 0} (abs.{0} ↑j) 1)) MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.spin_moment_cauchy

[theorem declaration](../../ConjectureD/Analytic/WeightedMoment.lean#L119)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.Integrable.{0, 0}
        (fun (E : ℝ) => HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (Norm.norm.{0} (f E)))
        (ConjectureD.Analytic.referenceMeasure j) ∧
      LE.le.{0}
        (∫ (E : ℝ),
          HMul.hMul.{0, 0, 0} (abs.{0} ↑j)
            (Norm.norm.{0} (f E)) ∂ConjectureD.Analytic.referenceMeasure j)
        (HMul.hMul.{0, 0, 0}
          √(∫ (E : ℝ),
              HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑j) 2)
                (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E)
                  4) ∂ConjectureD.Analytic.referenceMeasure j)
          √(∫ (E : ℝ),
              HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E))
                2 ∂ConjectureD.Analytic.energySpaceMeasure j))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sqrtEnergy_moment_cauchy

[theorem declaration](../../ConjectureD/Analytic/WeightedMoment.lean#L102)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.Integrable.{0, 0} (fun (E : ℝ) => HMul.hMul.{0, 0, 0} (√E) (Norm.norm.{0} (f E)))
        (ConjectureD.Analytic.referenceMeasure j) ∧
      LE.le.{0}
        (∫ (E : ℝ),
          HMul.hMul.{0, 0, 0} (√E) (Norm.norm.{0} (f E)) ∂ConjectureD.Analytic.referenceMeasure j)
        (HMul.hMul.{0, 0, 0}
          √(∫ (E : ℝ),
              HDiv.hDiv.{0, 0, 0} E
                (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E)
                  4) ∂ConjectureD.Analytic.referenceMeasure j)
          √(∫ (E : ℝ),
              HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E))
                2 ∂ConjectureD.Analytic.energySpaceMeasure j))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sqrt_add_sqrt_sub_le_two_sqrt

[theorem declaration](../../ConjectureD/Analytic/SpinRadical.lean#L31)

```lean
∀ {e j : ℝ},
  LE.le.{0} (abs.{0} j) e →
    LE.le.{0} (HAdd.hAdd.{0, 0, 0} √(HAdd.hAdd.{0, 0, 0} e j) √(HSub.hSub.{0, 0, 0} e j))
      (HMul.hMul.{0, 0, 0} 2 √e)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sqrt_interval_length_gt_quarter

[theorem declaration](../../ConjectureD/Analytic/PolynomialL2.lean#L58)

```lean
LT.lt.{0} (1 / 4) (HSub.hSub.{0, 0, 0} √3 √2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sqrt_interval_length_le_one

[theorem declaration](../../ConjectureD/Analytic/PolynomialL2.lean#L69)

```lean
LE.le.{0} (HSub.hSub.{0, 0, 0} √3 √2) 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sqrt_three_le_two

[theorem declaration](../../ConjectureD/Analytic/PolynomialL2.lean#L77)

```lean
LE.le.{0} (√3) 2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sqrt_two_mul_le_sqrt_add_sqrt_sub

[theorem declaration](../../ConjectureD/Analytic/SpinRadical.lean#L19)

```lean
∀ {e j : ℝ},
  LE.le.{0} (abs.{0} j) e →
    LE.le.{0} (√(HMul.hMul.{0, 0, 0} 2 e))
      (HAdd.hAdd.{0, 0, 0} √(HAdd.hAdd.{0, 0, 0} e j) √(HSub.hSub.{0, 0, 0} e j))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.stdAddChar_scale

[theorem declaration](../../ConjectureD/Analytic/SelbergLift.lean#L59)

```lean
∀ (d q : ℕ) [inst : NeZero.{0} d] [inst_1 : NeZero.{0} q] (k : ℤ),
  Eq.{1} (ZMod.stdAddChar ↑(HMul.hMul.{0, 0, 0} (↑q) k)) (ZMod.stdAddChar ↑k)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.stdAddChar_scale_left

[theorem declaration](../../ConjectureD/Analytic/SelbergLift.lean#L70)

```lean
∀ (d q : ℕ) [inst : NeZero.{0} d] [inst_1 : NeZero.{0} q] (k : ℤ),
  Eq.{1} (ZMod.stdAddChar ↑(HMul.hMul.{0, 0, 0} (↑d) k)) (ZMod.stdAddChar ↑k)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sum_range_min_one_div_nat_sq_le

[theorem declaration](../../ConjectureD/Analytic/MinSeries.lean#L44)

```lean
∀ {x : ℝ},
  LE.le.{0} 0 x →
    ∀ (N : ℕ),
      LE.le.{0}
        (∑ n ∈ Finset.range N,
          Min.min.{0} 1
            (HDiv.hDiv.{0, 0, 0} x (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑n) 1) 2)))
        (HMul.hMul.{0, 0, 0} 4 √x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sum_range_one_div_nat_sq_le_two

[theorem declaration](../../ConjectureD/Analytic/MinSeries.lean#L79)

```lean
∀ (N : ℕ),
  LE.le.{0}
    (∑ n ∈ Finset.range N,
      HDiv.hDiv.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑n) 1) 2))
    2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sum_stdAddChar_int_mul

[theorem declaration](../../ConjectureD/Analytic/SelbergLift.lean#L81)

```lean
∀ (d : ℕ) [inst : NeZero.{0} d] (n : ℤ),
  Eq.{1} (∑ t : ZMod d, ZMod.stdAddChar (HMul.hMul.{0, 0, 0} (↑n) t))
    (ite.{1} (Dvd.dvd.{0} (↑d) n) (↑d) 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sum_stdAddChar_residue_filter

[theorem declaration](../../ConjectureD/Analytic/SelbergLift.lean#L121)

```lean
∀ (d q : ℕ) [inst : NeZero.{0} d] [inst_1 : NeZero.{0} q] (x : ZMod q) (n : ℤ),
  Eq.{1}
    (∑ y : ZMod (HMul.hMul.{0, 0, 0} d q) with
      Eq.{1} ((ConjectureD.Analytic.residueReduction d q) y) x,
      ZMod.stdAddChar (HMul.hMul.{0, 0, 0} (↑n) y))
    (ite.{1} (Dvd.dvd.{0} (↑d) n)
      (HMul.hMul.{0, 0, 0} (↑d)
        (ZMod.stdAddChar (HMul.hMul.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} n ↑d)) x)))
      0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sum_stdAddChar_residue_filter_affine

[theorem declaration](../../ConjectureD/Analytic/SelbergLift.lean#L132)

```lean
∀ (d q : ℕ) [inst : NeZero.{0} d] [inst_1 : NeZero.{0} q] (x : ZMod q) (n k : ℤ),
  Eq.{1}
    (∑ y : ZMod (HMul.hMul.{0, 0, 0} d q) with
      Eq.{1} ((ConjectureD.Analytic.residueReduction d q) y) x,
      ZMod.stdAddChar
        (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑n) y) ↑(HMul.hMul.{0, 0, 0} (↑d) k)))
    (ite.{1} (Dvd.dvd.{0} (↑d) n)
      (HMul.hMul.{0, 0, 0} (↑d)
        (ZMod.stdAddChar
          (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} n ↑d)) x) ↑k)))
      0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sum_stdAddChar_residue_filter_affine_of_mul

[theorem declaration](../../ConjectureD/Analytic/SelbergLift.lean#L144)

```lean
∀ (c d q : ℕ) [inst : NeZero.{0} c] [NeZero.{0} d] [inst_2 : NeZero.{0} q],
  Eq.{1} c (HMul.hMul.{0, 0, 0} d q) →
    ∀ (hq : Dvd.dvd.{0} q c) (x : ZMod q) (n k : ℤ),
      Eq.{1}
        (∑ y : ZMod c with Eq.{1} ((ZMod.castHom.{0} hq (ZMod q)) y) x,
          ZMod.stdAddChar
            (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑n) y) ↑(HMul.hMul.{0, 0, 0} (↑d) k)))
        (ite.{1} (Dvd.dvd.{0} (↑d) n)
          (HMul.hMul.{0, 0, 0} (↑d)
            (ZMod.stdAddChar
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} n ↑d)) x) ↑k)))
          0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sum_stdAddChar_residue_lift

[theorem declaration](../../ConjectureD/Analytic/SelbergLift.lean#L88)

```lean
∀ (d q : ℕ) [inst : NeZero.{0} d] [inst_1 : NeZero.{0} q] (x : ZMod q) (n : ℤ),
  Eq.{1}
    (∑ y :
      Subtype.{1} fun (y : ZMod (HMul.hMul.{0, 0, 0} d q)) =>
        Eq.{1} ((ConjectureD.Analytic.residueReduction d q) y) x,
      ZMod.stdAddChar (HMul.hMul.{0, 0, 0} ↑n ↑y))
    (ite.{1} (Dvd.dvd.{0} (↑d) n)
      (HMul.hMul.{0, 0, 0} (↑d)
        (ZMod.stdAddChar (HMul.hMul.{0, 0, 0} (↑(HDiv.hDiv.{0, 0, 0} n ↑d)) x)))
      0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sum_stdAddChar_selberg_phase

[theorem declaration](../../ConjectureD/Analytic/SelbergLift.lean#L155)

```lean
∀ (q : ℕ) [inst : NeZero.{0} q] (a b : ZMod q),
  Eq.{1}
    (∑ u : Units.{0} (ZMod q),
      ZMod.stdAddChar
        (HSub.hSub.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} b (HMul.hMul.{0, 0, 0} (Neg.neg.{0} ↑(Inv.inv.{0} u)) a)) ↑u))
    (∑ u : Units.{0} (ZMod q),
      ZMod.stdAddChar
        (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} a b) ↑u) ↑(Inv.inv.{0} u)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.sum_zmod_eq_sum_divisorUnit

[theorem declaration](../../ConjectureD/Analytic/SelbergGcd.lean#L112)

```lean
∀ {c : ℕ} [inst : NeZero.{0} c] {A : Type u_1} [inst_1 : AddCommMonoid.{u_1} A] (f : ZMod c → A),
  Eq.{u_1 + 1} (∑ x : ZMod c, f x)
    (∑ d : Subtype.{1} fun (d : ℕ) => Dvd.dvd.{0} d c,
      ∑ u : Units.{0} (ZMod (HDiv.hDiv.{0, 0, 0} c ↑d)), f ↑(HMul.hMul.{0, 0, 0} (↑d) (↑u).val))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_coordinate_gaussian

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L92)

```lean
∀ {a : ℝ},
  LT.lt.{0} 0 a →
    Summable.{0, 0} fun (v : Fin 2 → ℤ) =>
      Real.exp
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) a)
          (HAdd.hAdd.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑(v 0)) 2) (HPow.hPow.{0, 0, 0} (↑(v 1)) 2)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_cosRoot

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L31)

```lean
∀ (z : ℂ),
  Summable.{0, 0} fun (n : ℕ) =>
    HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (-1) n) (HPow.hPow.{0, 0, 0} z n))
      ↑(HMul.hMul.{0, 0, 0} 2 n).factorial
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_cosRoot_mul_sub_one

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L104)

```lean
∀ (z w : ℂ),
  Summable.{0, 0} fun (n : ℕ) =>
    HSub.hSub.{0, 0, 0}
      (HMul.hMul.{0, 0, 0}
        (ConjectureD.Analytic.cosRoot
          (HDiv.hDiv.{0, 0, 0} z (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2)))
        (ConjectureD.Analytic.cosRoot
          (HDiv.hDiv.{0, 0, 0} w (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2))))
      1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_cusp_height

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L293)

```lean
∀ {s : ℝ},
  LT.lt.{0} 1 s →
    ∀ (z : UpperHalfPlane),
      Summable.{0, 0} fun (q : ConjectureD.Analytic.CuspCoset) =>
        HPow.hPow.{0, 0, 0} (HSMul.hSMul.{0, 0, 0} (Quotient.out.{1} q) z).im s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_gaussian_int

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L40)

```lean
∀ {a : ℝ},
  LT.lt.{0} 0 a →
    Summable.{0, 0} fun (n : ℤ) =>
      Real.exp
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) a)
          (HPow.hPow.{0, 0, 0} (↑n) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_gaussian_of_gap

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L155)

```lean
∀ {ι : Type u_1} {q : ι → ℝ} {c t : ℝ},
  LE.le.{0} 0 c →
    (∀ (i : ι), LE.le.{0} c (q i)) →
      (Summable.{0, u_1} fun (i : ι) =>
          Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i))) →
        LE.le.{0} 2 t →
          Summable.{0, u_1} fun (i : ι) =>
            Real.exp (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i)) t)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_higherKernelMajorant

[theorem declaration](../../ConjectureD/Analytic/KernelAnalytic.lean#L27)

```lean
∀ (B : ℝ), Summable.{0, 0} (ConjectureD.Analytic.higherKernelMajorant B)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_higherKernelTerm

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L99)

```lean
∀ (j J : ℤ) (e E : ℂ), Summable.{0, 0} (ConjectureD.Analytic.higherKernelTerm j J e E)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_horizontalLatticeGaussian

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L102)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y) {t : ℝ},
  LT.lt.{0} 0 t →
    Summable.{0, 0} fun (v : Fin 2 → ℤ) =>
      Real.exp
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
            (ConjectureD.Analytic.horizontalLatticeEnergy y hy v))
          t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_horizontalLatticeGaussian_nonzero

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierBound.lean#L114)

```lean
∀ (y : ℝ) (hy : LT.lt.{0} 0 y),
  Summable.{0, 0} fun (v : Subtype.{1} fun (v : Fin 2 → ℤ) => Ne.{1} v 0) =>
    Real.exp
      (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi)
        (ConjectureD.Analytic.horizontalLatticeEnergy y hy ↑v))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_horizontalThetaTerm

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L72)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {t : ℝ},
  LT.lt.{0} 0 t → Summable.{0, 0} (ConjectureD.Analytic.horizontalThetaTerm hy t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_latticeDirichletTerm

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L119)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re → Summable.{0, 0} (ConjectureD.Analytic.latticeDirichletTerm z s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_latticeEnergy_inv_rpow

[theorem declaration](../../ConjectureD/Analytic/ThetaContinuation.lean#L127)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Summable.{0, 0} fun (v : Fin 2 → ℤ) =>
      HDiv.hDiv.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} (ConjectureD.Analytic.latticeEnergy z v) s.re)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_latticeThetaTerm

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L75)

```lean
∀ (z : UpperHalfPlane) {t : ℝ},
  LT.lt.{0} 0 t → Summable.{0, 0} (ConjectureD.Analytic.latticeThetaTerm z t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_min_one_div_nat_sq

[theorem declaration](../../ConjectureD/Analytic/MinSeries.lean#L67)

```lean
∀ {x : ℝ},
  LE.le.{0} 0 x →
    Summable.{0, 0} fun (n : ℕ) =>
      Min.min.{0} 1 (HDiv.hDiv.{0, 0, 0} x (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑n) 1) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_norm_complexPoincareDifferenceTerm

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L500)

```lean
∀ (E : ℂ) (J : ℤ) {s : ℂ},
  LT.lt.{0} 0 s.re →
    ∀ (z : UpperHalfPlane),
      Summable.{0, 0} fun (q : ConjectureD.Analytic.CuspCoset) =>
        Norm.norm.{0} (ConjectureD.Analytic.complexPoincareDifferenceTerm E J s z q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_norm_complexPoincareTerm

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L377)

```lean
∀ (E : ℂ) (J : ℤ) {s : ℂ},
  LT.lt.{0} 1 s.re →
    ∀ (z : UpperHalfPlane),
      Summable.{0, 0} fun (q : ConjectureD.Analytic.CuspCoset) =>
        Norm.norm.{0} (ConjectureD.Analytic.complexPoincareTerm E J s z q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_norm_higherKernelTerm

[theorem declaration](../../ConjectureD/Analytic/Kloosterman.lean#L107)

```lean
∀ (j J : ℤ) (e E : ℂ),
  Summable.{0, 0} fun (n : ℕ) => Norm.norm.{0} (ConjectureD.Analytic.higherKernelTerm j J e E n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_norm_horizontalThetaTerm

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierUniform.lean#L67)

```lean
∀ {y : ℝ} (hy : LT.lt.{0} 0 y) {t : ℝ},
  LT.lt.{0} 0 t →
    Summable.{0, 0} fun (v : Fin 2 → ℤ) =>
      Norm.norm.{0} (ConjectureD.Analytic.horizontalThetaTerm hy t v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_norm_latticeDirichletSeries

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L163)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Summable.{0, 0} fun (v : Subtype.{1} fun (v : Fin 2 → ℤ) => Ne.{1} v 0) =>
      Norm.norm.{0} (ConjectureD.Analytic.latticeDirichletTerm z s ↑v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_norm_latticeDirichletTerm

[theorem declaration](../../ConjectureD/Analytic/LatticeHeight.lean#L114)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Summable.{0, 0} fun (v : Fin 2 → ℤ) =>
      Norm.norm.{0} (ConjectureD.Analytic.latticeDirichletTerm z s v)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_norm_poincareTerm

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L307)

```lean
∀ (E : ℝ) (J : ℤ) {s : ℝ},
  LT.lt.{0} 1 s →
    ∀ (z : UpperHalfPlane),
      Summable.{0, 0} fun (q : ConjectureD.Analytic.CuspCoset) =>
        Norm.norm.{0} (ConjectureD.Analytic.poincareTerm E J s z q)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_norm_poincareTerm_sub_zero

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L388)

```lean
∀ (E : ℝ) (J : ℤ) {s : ℝ},
  LT.lt.{0} 0 s →
    ∀ (z : UpperHalfPlane),
      Summable.{0, 0} fun (q : ConjectureD.Analytic.CuspCoset) =>
        Norm.norm.{0}
          (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.poincareTerm E J s z q)
            (ConjectureD.Analytic.poincareTerm 0 J s z q))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_norm_primitive_height

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L99)

```lean
∀ {s : ℂ},
  LT.lt.{0} 1 s.re →
    ∀ (z : UpperHalfPlane),
      Summable.{0, 0} fun (v : ↑ConjectureD.Analytic.PrimitiveRow) =>
        Norm.norm.{0}
          (HPow.hPow.{0, 0, 0}
            (↑(HDiv.hDiv.{0, 0, 0} z.im
                (Complex.normSq (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(↑v 0) ↑z) ↑(↑v 1)))))
            s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_norm_vacuumHigherTerm_tail

[theorem declaration](../../ConjectureD/Analytic/VacuumRemainder.lean#L34)

```lean
∀ (a e : ℝ) (j : ℤ),
  Summable.{0, 0} fun (n : ℕ) =>
    Norm.norm.{0} (ConjectureD.Analytic.vacuumHigherTerm a e j (HAdd.hAdd.{0, 0, 0} n 1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_one_div_nat_sq

[theorem declaration](../../ConjectureD/Analytic/MinSeries.lean#L102)

```lean
Summable.{0, 0} fun (n : ℕ) =>
  HDiv.hDiv.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑n) 1) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_poincareParameterMajorant

[theorem declaration](../../ConjectureD/Analytic/PoincareAnalytic.lean#L265)

```lean
∀ (z : UpperHalfPlane) {a b : ℝ},
  LT.lt.{0} 0 a →
    LT.lt.{0} 0 b →
      ∀ (B : ℝ), Summable.{0, 0} (ConjectureD.Analytic.poincareParameterMajorant z a b B)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_poincareTerm

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L320)

```lean
∀ (E : ℝ) (J : ℤ) {s : ℝ},
  LT.lt.{0} 1 s →
    ∀ (z : UpperHalfPlane), Summable.{0, 0} (ConjectureD.Analytic.poincareTerm E J s z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_poincare_denominator

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L214)

```lean
∀ (z : UpperHalfPlane) {s : ℝ},
  LT.lt.{0} 1 s →
    Summable.{0, 0} fun (v : Fin 2 → ℤ) =>
      HPow.hPow.{0, 0, 0}
        (Norm.norm.{0} (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v 0) ↑z) ↑(v 1)))
        (Neg.neg.{0} (HMul.hMul.{0, 0, 0} 2 s))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_poincare_height

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L228)

```lean
∀ (z : UpperHalfPlane) {s : ℝ},
  LT.lt.{0} 1 s →
    Summable.{0, 0} fun (v : Fin 2 → ℤ) =>
      HPow.hPow.{0, 0, 0}
        (HDiv.hDiv.{0, 0, 0} z.im
          (Complex.normSq (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v 0) ↑z) ↑(v 1))))
        s
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_poincare_height_comp

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L234)

```lean
∀ {ι : Type u_1} (z : UpperHalfPlane) {s : ℝ},
  LT.lt.{0} 1 s →
    ∀ (v : ι → Fin 2 → ℤ),
      Function.Injective.{u_1 + 1, 1} v →
        Summable.{0, u_1} fun (i : ι) =>
          HPow.hPow.{0, 0, 0}
            (HDiv.hDiv.{0, 0, 0} z.im
              (Complex.normSq (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v i 0) ↑z) ↑(v i 1))))
            s
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_poincare_seed_comp

[theorem declaration](../../ConjectureD/Analytic/Poincare.lean#L278)

```lean
∀ {ι : Type u_1} (z : UpperHalfPlane) {s : ℝ},
  LT.lt.{0} 1 s →
    ∀ (E : ℝ) (v : ι → Fin 2 → ℤ),
      Function.Injective.{u_1 + 1, 1} v →
        (∀ (i : ι), Ne.{1} (v i) 0) →
          ∀ (t : ι → ℝ),
            Summable.{0, u_1} fun (i : ι) =>
              HMul.hMul.{0, 0, 0}
                (↑(HPow.hPow.{0, 0, 0}
                    (HDiv.hDiv.{0, 0, 0} z.im
                      (Complex.normSq
                        (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v i 0) ↑z) ↑(v i 1))))
                    s))
                (Complex.exp
                  (HAdd.hAdd.{0, 0, 0}
                    (↑(HMul.hMul.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) E)
                        (HDiv.hDiv.{0, 0, 0} z.im
                          (Complex.normSq
                            (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑(v i 0) ↑z) ↑(v i 1))))))
                    (HMul.hMul.{0, 0, 0} (↑(t i)) Complex.I)))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_rectangularGaussianWeight

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L38)

```lean
∀ {a b : ℝ},
  LT.lt.{0} 0 a →
    LT.lt.{0} 0 b → Summable.{0, 0} (ConjectureD.Analytic.rectangularGaussianWeight a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_rectangularGaussianWeight_frequency

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L206)

```lean
∀ {a b : ℝ},
  LT.lt.{0} 0 a →
    LT.lt.{0} 0 b →
      ∀ (j : ℤ),
        Summable.{0, 0} fun (p : Prod.{0, 0} ℤ ℤ) =>
          ite.{1} (Eq.{1} (HMul.hMul.{0, 0, 0} p.1 p.2) j)
            (↑(ConjectureD.Analytic.rectangularGaussianWeight a b p)) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_twistedGaussian

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L101)

```lean
∀ {a b : ℝ},
  LT.lt.{0} 0 a →
    LT.lt.{0} 0 b →
      ∀ (x : ℝ),
        Summable.{0, 0} fun (p : Prod.{0, 0} ℤ ℤ) =>
          ConjectureD.Analytic.twistedGaussian a b x p.1 p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_vacuumHigherTerm

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L53)

```lean
∀ (a e : ℝ) (j : ℤ), Summable.{0, 0} (ConjectureD.Analytic.vacuumHigherTerm a e j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.summable_weighted_cosRoot_mul_sub_one

[theorem declaration](../../ConjectureD/Analytic/CosRoot.lean#L123)

```lean
∀ (z w : ℂ) (a : ℕ → ℂ),
  (∀ (n : ℕ), LE.le.{0} (Norm.norm.{0} (a n)) 1) →
    Summable.{0, 0} fun (n : ℕ) =>
      HMul.hMul.{0, 0, 0} (a n)
        (HSub.hSub.{0, 0, 0}
          (HMul.hMul.{0, 0, 0}
            (ConjectureD.Analytic.cosRoot
              (HDiv.hDiv.{0, 0, 0} z (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2)))
            (ConjectureD.Analytic.cosRoot
              (HDiv.hDiv.{0, 0, 0} w (HPow.hPow.{0, 0, 0} (↑(HAdd.hAdd.{0, 0, 0} n 1)) 2))))
          1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.taylorCoefficient

[definition declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L18)

```lean
(ℂ → ℂ) → ℂ → ℕ → ℂ
```

Definition:

```lean
fun (F : ℂ → ℂ) (c : ℂ) (n : ℕ) =>
  HMul.hMul.{0, 0, 0} (Inv.inv.{0} ↑n.factorial) (iteratedDeriv.{0, 0} n F c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.taylorPolynomial

[definition declaration](../../ConjectureD/Analytic/MomentCancellation.lean#L21)

```lean
(ℂ → ℂ) → ℂ → ℕ → ℂ → ℂ
```

Definition:

```lean
fun (F : ℂ → ℂ) (c : ℂ) (k : ℕ) (z : ℂ) =>
  ∑ n ∈ Finset.range (HAdd.hAdd.{0, 0, 0} k 1),
    HMul.hMul.{0, 0, 0} (ConjectureD.Analytic.taylorCoefficient F c n)
      (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} z c) n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.tsum_finTwo_eq_tsum_tsum

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L66)

```lean
∀ {f : (Fin 2 → ℤ) → ℂ},
  Summable.{0, 0} f →
    Eq.{1} (∑' (v : Fin 2 → ℤ), f v)
      (∑' (m : ℤ) (n : ℤ), f (Matrix.vecCons.{0} m (Matrix.vecCons.{0} n Matrix.vecEmpty.{0})))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.tsum_gaussian_le_gap_factor

[theorem declaration](../../ConjectureD/Analytic/LatticeTheta.lean#L164)

```lean
∀ {ι : Type u_1} {q : ι → ℝ} {c t : ℝ},
  LE.le.{0} 0 c →
    (∀ (i : ι), LE.le.{0} c (q i)) →
      (Summable.{0, u_1} fun (i : ι) =>
          Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i))) →
        LE.le.{0} 2 t →
          LE.le.{0}
            (∑' (i : ι),
              Real.exp (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i)) t))
            (HMul.hMul.{0, 0, 0}
              (Real.exp
                (HDiv.hDiv.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) c) t) 2))
              (∑' (i : ι), Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) (q i))))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.tsum_integer_rows_eq_factor_mul_primitive

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L122)

```lean
∀ (f : (Fin 2 → ℤ) → ℂ) (c : ℕ → ℂ),
  Summable.{0, 0} f →
    Eq.{1} (c 0) 0 →
      (∀ (n : ℕ) (v : Fin 2 → ℤ),
          Eq.{1} (f (HSMul.hSMul.{0, 0, 0} n v)) (HMul.hMul.{0, 0, 0} (c n) (f v))) →
        Eq.{1} (∑' (v : Fin 2 → ℤ), f v)
          (HMul.hMul.{0, 0, 0} (∑' (n : ℕ), c n)
            (∑' (v : ↑(EisensteinSeries.gammaSet 1 1 0)), f ↑v))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.tsum_latticeDirichletTerm_eq_riemannZeta_mul_primitive

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L145)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Eq.{1} (∑' (v : Fin 2 → ℤ), ConjectureD.Analytic.latticeDirichletTerm z s v)
      (HMul.hMul.{0, 0, 0} (riemannZeta (HMul.hMul.{0, 0, 0} 2 s))
        (∑' (v : ↑(EisensteinSeries.gammaSet 1 1 0)),
          ConjectureD.Analytic.latticeDirichletTerm z s ↑v))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.tsum_min_one_div_nat_sq_le

[theorem declaration](../../ConjectureD/Analytic/MinSeries.lean#L73)

```lean
∀ {x : ℝ},
  LE.le.{0} 0 x →
    LE.le.{0}
      (∑' (n : ℕ),
        Min.min.{0} 1 (HDiv.hDiv.{0, 0, 0} x (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑n) 1) 2)))
      (HMul.hMul.{0, 0, 0} 4 √x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.tsum_one_div_nat_sq_le_two

[theorem declaration](../../ConjectureD/Analytic/MinSeries.lean#L107)

```lean
LE.le.{0} (∑' (n : ℕ), HDiv.hDiv.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑n) 1) 2)) 2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.tsum_primitive_latticeDirichletTerm_eq_two_poincare

[theorem declaration](../../ConjectureD/Analytic/LatticeEisenstein.lean#L184)

```lean
∀ (z : UpperHalfPlane) {s : ℂ},
  LT.lt.{0} 1 s.re →
    Eq.{1}
      (∑' (v : ↑ConjectureD.Analytic.PrimitiveRow),
        ConjectureD.Analytic.latticeDirichletTerm z s ↑v)
      (HMul.hMul.{0, 0, 0} 2 (ConjectureD.Analytic.complexPoincareSeries 0 0 s z))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.tsum_rectangularGaussianWeight_zero_frequency

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L221)

```lean
∀ {a b : ℝ},
  LT.lt.{0} 0 a →
    LT.lt.{0} 0 b →
      Eq.{1}
        (∑' (p : Prod.{0, 0} ℤ ℤ),
          ite.{1} (Eq.{1} (HMul.hMul.{0, 0, 0} p.1 p.2) 0)
            (↑(ConjectureD.Analytic.rectangularGaussianWeight a b p)) 0)
        (HSub.hSub.{0, 0, 0}
          (HAdd.hAdd.{0, 0, 0}
            (∑' (m : ℤ),
              ↑(Real.exp
                  (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) a)
                    (HPow.hPow.{0, 0, 0} (↑m) 2))))
            (∑' (n : ℤ),
              ↑(Real.exp
                  (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} Real.pi) b)
                    (HPow.hPow.{0, 0, 0} (↑n) 2)))))
          1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.tsum_twistedGaussian_swap

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L117)

```lean
∀ {a b : ℝ},
  LT.lt.{0} 0 a →
    LT.lt.{0} 0 b →
      ∀ (x : ℝ),
        Eq.{1} (∑' (m : ℤ) (n : ℤ), ConjectureD.Analytic.twistedGaussian a b x m n)
          (∑' (m : ℤ) (n : ℤ), ConjectureD.Analytic.twistedGaussian b a x m n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.twistedGaussian

[definition declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L87)

```lean
ℝ → ℝ → ℝ → ℤ → ℤ → ℂ
```

Definition:

```lean
fun (a b x : ℝ) (m n : ℤ) =>
  Complex.exp
    (HAdd.hAdd.{0, 0, 0}
      (HSub.hSub.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (Neg.neg.{0} ↑Real.pi) ↑a)
          (HPow.hPow.{0, 0, 0} (↑m) 2))
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} ↑Real.pi ↑b) (HPow.hPow.{0, 0, 0} (↑n) 2)))
      (HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I) ↑x)
          ↑m)
        ↑n))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.twistedGaussian_eq_weight_mul_phase

[theorem declaration](../../ConjectureD/Analytic/EisensteinFourierTheta.lean#L140)

```lean
∀ (a b x : ℝ) (m n : ℤ),
  Eq.{1} (ConjectureD.Analytic.twistedGaussian a b x m n)
    (HMul.hMul.{0, 0, 0}
      (↑(ConjectureD.Analytic.rectangularGaussianWeight a b (Prod.mk.{0, 0} m n)))
      (Complex.exp
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑Real.pi) Complex.I) ↑x)
          ↑(HMul.hMul.{0, 0, 0} m n))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.twistedGaussian_swap

[theorem declaration](../../ConjectureD/Analytic/ThetaTransform.lean#L111)

```lean
∀ (a b x : ℝ) (m n : ℤ),
  Eq.{1} (ConjectureD.Analytic.twistedGaussian a b x m n)
    (ConjectureD.Analytic.twistedGaussian b a x n m)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.unitIntervalVolume_finite

[theorem declaration](../../ConjectureD/Analytic/PositiveKernelIntegral.lean#L22)

```lean
MeasureTheory.IsFiniteMeasure.{0} MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.unit_linear_eq_zero_iff

[theorem declaration](../../ConjectureD/Analytic/SelbergCongruence.lean#L70)

```lean
∀ {R : Type u_1} [inst : CommRing.{u_1} R] (a : Units.{u_1} R) (k y : R),
  Eq.{u_1 + 1} (HAdd.hAdd.{u_1, u_1, u_1} k (HMul.hMul.{u_1, u_1, u_1} (↑a) y)) 0 ↔
    Eq.{u_1 + 1} y (HMul.hMul.{u_1, u_1, u_1} (Neg.neg.{u_1} ↑(Inv.inv.{u_1} a)) k)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Quot.sound`.

## ConjectureD.Analytic.vacuumDifference

[definition declaration](../../ConjectureD/Analytic/VacuumFactor.lean#L18)

```lean
ℝ → ℝ → ℝ
```

Definition:

```lean
fun (a t : ℝ) =>
  HSub.hSub.{0, 0, 0}
    (Real.cosh (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) √(HMul.hMul.{0, 0, 0} a t)))
    (Real.cosh
      (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
        √(HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} a 2) t)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumDifference_eq_sinh

[theorem declaration](../../ConjectureD/Analytic/VacuumFactor.lean#L26)

```lean
∀ {a t : ℝ},
  LE.le.{0} 2 a →
    Eq.{1} (ConjectureD.Analytic.vacuumDifference a t)
      (HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} 2
          (Real.sinh
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} Real.pi (HAdd.hAdd.{0, 0, 0} √a √(HSub.hSub.{0, 0, 0} a 2)))
              √t)))
        (Real.sinh
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} Real.pi (HSub.hSub.{0, 0, 0} √a √(HSub.hSub.{0, 0, 0} a 2))) √t)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumDifference_ge_exp

[theorem declaration](../../ConjectureD/Analytic/VacuumFactor.lean#L64)

```lean
∀ {a t : ℝ},
  LE.le.{0} 2 a →
    LE.le.{0} 0 t →
      LE.le.{0}
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} Real.pi 2) 25) t)
          (Real.exp
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (19 / 20) Real.pi)
                (HAdd.hAdd.{0, 0, 0} √a √(HSub.hSub.{0, 0, 0} a 2)))
              √t)))
        (ConjectureD.Analytic.vacuumDifference a t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumDifference_le_exp

[theorem declaration](../../ConjectureD/Analytic/VacuumFactor.lean#L54)

```lean
∀ (a t : ℝ),
  LE.le.{0} (ConjectureD.Analytic.vacuumDifference a t)
    (Real.exp (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi) √(HMul.hMul.{0, 0, 0} a t)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumDifference_nonneg

[theorem declaration](../../ConjectureD/Analytic/VacuumFactor.lean#L44)

```lean
∀ {a t : ℝ}, LE.le.{0} 2 a → LE.le.{0} 0 (ConjectureD.Analytic.vacuumDifference a t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumDifference_zero

[theorem declaration](../../ConjectureD/Analytic/VacuumFactor.lean#L23)

```lean
∀ (a : ℝ), Eq.{1} (ConjectureD.Analytic.vacuumDifference a 0) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumHigherKernel

[definition declaration](../../ConjectureD/Analytic/Vacuum.lean#L48)

```lean
ℝ → ℝ → ℤ → ℂ
```

Definition:

```lean
fun (a e : ℝ) (j : ℤ) =>
  HAdd.hAdd.{0, 0, 0}
    (HSub.hSub.{0, 0, 0}
      (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.higherKernel j 0 (↑e) (Neg.neg.{0} ↑a))
        (ConjectureD.Analytic.higherKernel j 1 (↑e) (HSub.hSub.{0, 0, 0} 1 ↑a)))
      (ConjectureD.Analytic.higherKernel j (-1) (↑e) (HSub.hSub.{0, 0, 0} 1 ↑a)))
    (ConjectureD.Analytic.higherKernel j 0 (↑e) (HSub.hSub.{0, 0, 0} 2 ↑a))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumHigherKernel_eq_tsum

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L61)

```lean
∀ (a e : ℝ) (j : ℤ),
  Eq.{1} (ConjectureD.Analytic.vacuumHigherKernel a e j)
    (∑' (n : ℕ), ConjectureD.Analytic.vacuumHigherTerm a e j n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumHigherRemainder

[definition declaration](../../ConjectureD/Analytic/VacuumRemainder.lean#L19)

```lean
ℝ → ℝ → ℤ → ℂ
```

Definition:

```lean
fun (a e : ℝ) (j : ℤ) =>
  HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.vacuumHigherKernel a e j)
    ↑(ConjectureD.Analytic.vacuumLeading a e j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumHigherRemainder_eq_tsum

[theorem declaration](../../ConjectureD/Analytic/VacuumRemainder.lean#L23)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a →
    LE.le.{0} (abs.{0} ↑j) e →
      Eq.{1} (ConjectureD.Analytic.vacuumHigherRemainder a e j)
        (∑' (n : ℕ), ConjectureD.Analytic.vacuumHigherTerm a e j (HAdd.hAdd.{0, 0, 0} n 1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumHigherTerm

[definition declaration](../../ConjectureD/Analytic/Vacuum.lean#L41)

```lean
ℝ → ℝ → ℤ → ℕ → ℂ
```

Definition:

```lean
fun (a e : ℝ) (j : ℤ) (n : ℕ) =>
  HMul.hMul.{0, 0, 0} 2
    (HAdd.hAdd.{0, 0, 0}
      (HSub.hSub.{0, 0, 0}
        (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.higherKernelTerm j 0 (↑e) (Neg.neg.{0} ↑a) n)
          (ConjectureD.Analytic.higherKernelTerm j 1 (↑e) (HSub.hSub.{0, 0, 0} 1 ↑a) n))
        (ConjectureD.Analytic.higherKernelTerm j (-1) (↑e) (HSub.hSub.{0, 0, 0} 1 ↑a) n))
      (ConjectureD.Analytic.higherKernelTerm j 0 (↑e) (HSub.hSub.{0, 0, 0} 2 ↑a) n))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumHigherTerm_zero_eq_cosh

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L85)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a →
    LE.le.{0} (abs.{0} ↑j) e →
      Eq.{1} (ConjectureD.Analytic.vacuumHigherTerm a e j 0)
        ↑(HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} 2
              (HSub.hSub.{0, 0, 0}
                (Real.cosh
                  (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                    √(HMul.hMul.{0, 0, 0} a (HAdd.hAdd.{0, 0, 0} e ↑j))))
                (Real.cosh
                  (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                    √(HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} a 2) (HAdd.hAdd.{0, 0, 0} e ↑j))))))
            (HSub.hSub.{0, 0, 0}
              (Real.cosh
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                  √(HMul.hMul.{0, 0, 0} a (HSub.hSub.{0, 0, 0} e ↑j))))
              (Real.cosh
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                  √(HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} a 2) (HSub.hSub.{0, 0, 0} e ↑j))))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumHigherTerm_zero_eq_ofReal

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L121)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a →
    LE.le.{0} (abs.{0} ↑j) e →
      Eq.{1} (ConjectureD.Analytic.vacuumHigherTerm a e j 0)
        ↑(ConjectureD.Analytic.vacuumLeading a e j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumHigherTerm_zero_factor

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L73)

```lean
∀ (a e : ℝ) (j : ℤ),
  Eq.{1} (ConjectureD.Analytic.vacuumHigherTerm a e j 0)
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0} 2
        (HSub.hSub.{0, 0, 0}
          (ConjectureD.Analytic.cosRoot
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-4) (HPow.hPow.{0, 0, 0} (↑Real.pi) 2)) ↑a)
              (HAdd.hAdd.{0, 0, 0} ↑e ↑j)))
          (ConjectureD.Analytic.cosRoot
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-4) (HPow.hPow.{0, 0, 0} (↑Real.pi) 2))
                (HSub.hSub.{0, 0, 0} (↑a) 2))
              (HAdd.hAdd.{0, 0, 0} ↑e ↑j)))))
      (HSub.hSub.{0, 0, 0}
        (ConjectureD.Analytic.cosRoot
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-4) (HPow.hPow.{0, 0, 0} (↑Real.pi) 2)) ↑a)
            (HSub.hSub.{0, 0, 0} ↑e ↑j)))
        (ConjectureD.Analytic.cosRoot
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-4) (HPow.hPow.{0, 0, 0} (↑Real.pi) 2))
              (HSub.hSub.{0, 0, 0} (↑a) 2))
            (HSub.hSub.{0, 0, 0} ↑e ↑j)))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumLeading

[definition declaration](../../ConjectureD/Analytic/Vacuum.lean#L107)

```lean
ℝ → ℝ → ℤ → ℝ
```

Definition:

```lean
fun (a e : ℝ) (j : ℤ) => (ConjectureD.Analytic.vacuumHigherTerm a e j 0).re
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumLeading_at_spin_edge

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L127)

```lean
∀ (a : ℝ) (j : ℤ), LE.le.{0} 2 a → Eq.{1} (ConjectureD.Analytic.vacuumLeading a (abs.{0} ↑j) j) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumLeading_eq

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L135)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a →
    LE.le.{0} (abs.{0} ↑j) e →
      Eq.{1} (ConjectureD.Analytic.vacuumLeading a e j)
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} 2
            (ConjectureD.Analytic.vacuumDifference a (HAdd.hAdd.{0, 0, 0} e ↑j)))
          (ConjectureD.Analytic.vacuumDifference a (HSub.hSub.{0, 0, 0} e ↑j)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumLeading_eq_cosh

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L110)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a →
    LE.le.{0} (abs.{0} ↑j) e →
      Eq.{1} (ConjectureD.Analytic.vacuumLeading a e j)
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} 2
            (HSub.hSub.{0, 0, 0}
              (Real.cosh
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                  √(HMul.hMul.{0, 0, 0} a (HAdd.hAdd.{0, 0, 0} e ↑j))))
              (Real.cosh
                (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                  √(HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} a 2) (HAdd.hAdd.{0, 0, 0} e ↑j))))))
          (HSub.hSub.{0, 0, 0}
            (Real.cosh
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                √(HMul.hMul.{0, 0, 0} a (HSub.hSub.{0, 0, 0} e ↑j))))
            (Real.cosh
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
                √(HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} a 2) (HSub.hSub.{0, 0, 0} e ↑j))))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumLeading_ge_exp

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L166)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 100 a →
    LE.le.{0} (abs.{0} ↑j) e →
      LE.le.{0}
        (HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0}
            (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 (HPow.hPow.{0, 0, 0} Real.pi 4)) 625)
            (HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} e 2) (HPow.hPow.{0, 0, 0} (↑j) 2)))
          (Real.exp (HMul.hMul.{0, 0, 0} 8 √(HMul.hMul.{0, 0, 0} a e))))
        (ConjectureD.Analytic.vacuumLeading a e j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumLeading_le_exp

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L149)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a →
    LE.le.{0} (abs.{0} ↑j) e →
      LE.le.{0} (ConjectureD.Analytic.vacuumLeading a e j)
        (HMul.hMul.{0, 0, 0} 2
          (Real.exp
            (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 Real.pi) √(HMul.hMul.{0, 0, 0} a e))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuumLeading_nonneg

[theorem declaration](../../ConjectureD/Analytic/Vacuum.lean#L141)

```lean
∀ (a e : ℝ) (j : ℤ),
  LE.le.{0} 2 a → LE.le.{0} (abs.{0} ↑j) e → LE.le.{0} 0 (ConjectureD.Analytic.vacuumLeading a e j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vacuum_exponent_le_four_pi_sqrt

[theorem declaration](../../ConjectureD/Analytic/SpinRadical.lean#L86)

```lean
∀ {a e j : ℝ},
  LE.le.{0} 0 a →
    LE.le.{0} (abs.{0} j) e →
      LE.le.{0}
        (HAdd.hAdd.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
            √(HMul.hMul.{0, 0, 0} a (HAdd.hAdd.{0, 0, 0} e j)))
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 Real.pi)
            √(HMul.hMul.{0, 0, 0} a (HSub.hSub.{0, 0, 0} e j))))
        (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 Real.pi) √(HMul.hMul.{0, 0, 0} a e))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.vertical_cusp_integral

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L45)

```lean
∀ (h : ℝ),
  LT.lt.{0} 0 h →
    Eq.{1}
      (∫⁻ (y : ℝ) in Set.Ici.{0} h,
        ↑(HPow.hPow.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 (NNNorm.nnnorm.{0} y)) 2))
      (ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} 1 h))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.volume_cuspStrip

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L88)

```lean
∀ (h : ℝ),
  LT.lt.{0} 0 h →
    Eq.{1} (MeasureTheory.MeasureSpace.volume.{0} (ConjectureD.Analytic.cuspStrip h))
      (ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} 1 h))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.volume_fd_eq_pi_div_three

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L267)

```lean
Eq.{1} (MeasureTheory.MeasureSpace.volume.{0} ModularGroup.fd)
  (ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} Real.pi 3))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.volume_fd_le_two

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L102)

```lean
LE.le.{0} (MeasureTheory.MeasureSpace.volume.{0} ModularGroup.fd) 2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.volume_fd_lt_top

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L109)

```lean
LT.lt.{0} (MeasureTheory.MeasureSpace.volume.{0} ModularGroup.fd) Top.top.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.volume_fd_pos

[theorem declaration](../../ConjectureD/Analytic/ModularVolume.lean#L121)

```lean
LT.lt.{0} 0 (MeasureTheory.MeasureSpace.volume.{0} ModularGroup.fd)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.volume_fd_sdiff_fdo

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L69)

```lean
Eq.{1} (MeasureTheory.MeasureSpace.volume.{0} (SDiff.sdiff.{0} ModularGroup.fd ModularGroup.fdo)) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.volume_fdo_eq_pi_div_three

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L93)

```lean
Eq.{1} (MeasureTheory.MeasureSpace.volume.{0} ModularGroup.fdo)
  (ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} Real.pi 3))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.volume_frontier_fd

[theorem declaration](../../ConjectureD/Analytic/ModularBoundary.lean#L75)

```lean
Eq.{1} (MeasureTheory.MeasureSpace.volume.{0} (frontier.{0} ModularGroup.fd)) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelIntegrand

[definition declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L22)

```lean
(Prod.{0, 0} ℝ ℝ → ℂ) → (ℝ → ℂ) → (ℝ → ℂ) → Prod.{0, 0} ℝ ℝ → ℂ
```

Definition:

```lean
fun (K : Prod.{0, 0} ℝ ℝ → ℂ) (f g : ℝ → ℂ) (p : Prod.{0, 0} ℝ ℝ) =>
  HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} ((starRingEnd.{0} ℂ) (f p.1)) (K p)) (g p.2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelIntegrand_aestronglyMeasurable

[theorem declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L30)

```lean
∀ {j J : ℤ} {K : Prod.{0, 0} ℝ ℝ → ℂ} {f g : ℝ → ℂ},
  MeasureTheory.AEStronglyMeasurable.{0, 0} K
      (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
        (ConjectureD.Analytic.referenceMeasure J)) →
    MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
      MeasureTheory.MemLp.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure J) →
        MeasureTheory.AEStronglyMeasurable.{0, 0} (ConjectureD.Analytic.weakKernelIntegrand K f g)
          (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelIntegrand_lowBand_zeroExtension

[theorem declaration](../../ConjectureD/Analytic/LowBandForm.lean#L28)

```lean
∀ (j J : ℤ) (B : ℝ) (K : Prod.{0, 0} ℝ ℝ → ℂ) (f g : ℝ → ℂ),
  Eq.{1}
    (ConjectureD.Analytic.weakKernelIntegrand K
      (Set.indicator.{0, 0} (Set.Ioo.{0} (abs.{0} ↑j) B) f)
      (Set.indicator.{0, 0} (Set.Ioo.{0} (abs.{0} ↑J) B) g))
    (Set.indicator.{0, 0}
      (SProd.sprod.{0, 0, 0} (Set.Ioo.{0} (abs.{0} ↑j) B) (Set.Ioo.{0} (abs.{0} ↑J) B))
      (ConjectureD.Analytic.weakKernelIntegrand K f g))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelMomentConstant

[definition declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L88)

```lean
ℤ → ℤ → ℝ
```

Definition:

```lean
fun (j J : ℤ) =>
  HAdd.hAdd.{0, 0, 0}
    (HMul.hMul.{0, 0, 0}
      √(∫ (e : ℝ),
          HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑j) 2)
            (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 e)
              4) ∂ConjectureD.Analytic.referenceMeasure j)
      √(∫ (E : ℝ),
          HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑J) 2)
            (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E)
              4) ∂ConjectureD.Analytic.referenceMeasure J))
    (HMul.hMul.{0, 0, 0}
      √(∫ (e : ℝ),
          HDiv.hDiv.{0, 0, 0} e
            (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 e)
              4) ∂ConjectureD.Analytic.referenceMeasure j)
      √(∫ (E : ℝ),
          HDiv.hDiv.{0, 0, 0} E
            (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E)
              4) ∂ConjectureD.Analytic.referenceMeasure J))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelMomentConstant_nonneg

[theorem declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L95)

```lean
∀ (j J : ℤ), LE.le.{0} 0 (ConjectureD.Analytic.weakKernelMomentConstant j J)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelPairing

[definition declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L26)

```lean
ℤ → ℤ → (Prod.{0, 0} ℝ ℝ → ℂ) → (ℝ → ℂ) → (ℝ → ℂ) → ℂ
```

Definition:

```lean
fun (j J : ℤ) (K : Prod.{0, 0} ℝ ℝ → ℂ) (f g : ℝ → ℂ) =>
  ∫ (p : Prod.{0, 0} ℝ ℝ),
    ConjectureD.Analytic.weakKernelIntegrand K f g
      p ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
      (ConjectureD.Analytic.referenceMeasure J)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelPairing_eq_iterated

[theorem declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L132)

```lean
∀ {j J : ℤ} {K : Prod.{0, 0} ℝ ℝ → ℂ} {f g : ℝ → ℂ} {C : ℝ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      (∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J),
          LE.le.{0} (Norm.norm.{0} (K p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
          MeasureTheory.MemLp.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure J) →
            Eq.{1} (ConjectureD.Analytic.weakKernelPairing j J K f g)
              (∫ (e : ℝ),
                ∫ (E : ℝ),
                  HMul.hMul.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0} ((starRingEnd.{0} ℂ) (f e)) (K (Prod.mk.{0, 0} e E)))
                    (g
                      E) ∂ConjectureD.Analytic.referenceMeasure
                    J ∂ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelPairing_lowBand_zeroExtension_eq

[theorem declaration](../../ConjectureD/Analytic/LowBandForm.lean#L39)

```lean
∀ (j J : ℤ) (B : ℝ) (K : Prod.{0, 0} ℝ ℝ → ℂ) (f g : ℝ → ℂ),
  Eq.{1}
    (ConjectureD.Analytic.weakKernelPairing j J K
      (Set.indicator.{0, 0} (Set.Ioo.{0} (abs.{0} ↑j) B) f)
      (Set.indicator.{0, 0} (Set.Ioo.{0} (abs.{0} ↑J) B) g))
    (ConjectureD.Analytic.lowBandKernelPairing j J B K f g)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelPairing_sub_eq

[theorem declaration](../../ConjectureD/Analytic/KernelFormContinuity.lean#L15)

```lean
∀ {j J : ℤ} {K : Prod.{0, 0} ℝ ℝ → ℂ} {f₁ f₂ g₁ g₂ : ℝ → ℂ} {C : ℝ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      (∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J),
          LE.le.{0} (Norm.norm.{0} (K p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        MeasureTheory.MemLp.{0, 0} f₁ 2 (ConjectureD.Analytic.energySpaceMeasure j) →
          MeasureTheory.MemLp.{0, 0} f₂ 2 (ConjectureD.Analytic.energySpaceMeasure j) →
            MeasureTheory.MemLp.{0, 0} g₁ 2 (ConjectureD.Analytic.energySpaceMeasure J) →
              MeasureTheory.MemLp.{0, 0} g₂ 2 (ConjectureD.Analytic.energySpaceMeasure J) →
                Eq.{1}
                  (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.weakKernelPairing j J K f₁ g₁)
                    (ConjectureD.Analytic.weakKernelPairing j J K f₂ g₂))
                  (HAdd.hAdd.{0, 0, 0}
                    (ConjectureD.Analytic.weakKernelPairing j J K f₁ (HSub.hSub.{0, 0, 0} g₁ g₂))
                    (ConjectureD.Analytic.weakKernelPairing j J K (HSub.hSub.{0, 0, 0} f₁ f₂) g₂))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelPairing_sub_norm_le

[theorem declaration](../../ConjectureD/Analytic/KernelFormContinuity.lean#L39)

```lean
∀ {j J : ℤ} {K : Prod.{0, 0} ℝ ℝ → ℂ} {f₁ f₂ g₁ g₂ : ℝ → ℂ} {C : ℝ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      (∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J),
          LE.le.{0} (Norm.norm.{0} (K p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        MeasureTheory.MemLp.{0, 0} f₁ 2 (ConjectureD.Analytic.energySpaceMeasure j) →
          MeasureTheory.MemLp.{0, 0} f₂ 2 (ConjectureD.Analytic.energySpaceMeasure j) →
            MeasureTheory.MemLp.{0, 0} g₁ 2 (ConjectureD.Analytic.energySpaceMeasure J) →
              MeasureTheory.MemLp.{0, 0} g₂ 2 (ConjectureD.Analytic.energySpaceMeasure J) →
                LE.le.{0}
                  (Norm.norm.{0}
                    (HSub.hSub.{0, 0, 0} (ConjectureD.Analytic.weakKernelPairing j J K f₁ g₁)
                      (ConjectureD.Analytic.weakKernelPairing j J K f₂ g₂)))
                  (HMul.hMul.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0} C (ConjectureD.Analytic.weakKernelMomentConstant j J))
                    (HAdd.hAdd.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0}
                        (MeasureTheory.eLpNorm.{0, 0} f₁ 2
                            (ConjectureD.Analytic.energySpaceMeasure j)).toReal
                        (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} g₁ g₂) 2
                            (ConjectureD.Analytic.energySpaceMeasure J)).toReal)
                      (HMul.hMul.{0, 0, 0}
                        (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} f₁ f₂) 2
                            (ConjectureD.Analytic.energySpaceMeasure j)).toReal
                        (MeasureTheory.eLpNorm.{0, 0} g₂ 2
                            (ConjectureD.Analytic.energySpaceMeasure J)).toReal)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernelPairing_tendsto

[theorem declaration](../../ConjectureD/Analytic/PositiveCompression.lean#L22)

```lean
∀ {j J : ℤ} {K : Prod.{0, 0} ℝ ℝ → ℂ} {F G : ℕ → ℝ → ℂ} {f g : ℝ → ℂ} {C : ℝ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      (∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J),
          LE.le.{0} (Norm.norm.{0} (K p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        (∀ (n : ℕ),
            MeasureTheory.MemLp.{0, 0} (F n) 2 (ConjectureD.Analytic.energySpaceMeasure j)) →
          (∀ (n : ℕ),
              MeasureTheory.MemLp.{0, 0} (G n) 2 (ConjectureD.Analytic.energySpaceMeasure J)) →
            MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
              MeasureTheory.MemLp.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure J) →
                Filter.Tendsto.{0, 0}
                    (fun (n : ℕ) =>
                      (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} (F n) f) 2
                          (ConjectureD.Analytic.energySpaceMeasure j)).toReal)
                    Filter.atTop.{0} (nhds.{0} 0) →
                  Filter.Tendsto.{0, 0}
                      (fun (n : ℕ) =>
                        (MeasureTheory.eLpNorm.{0, 0} (HSub.hSub.{0, 0, 0} (G n) g) 2
                            (ConjectureD.Analytic.energySpaceMeasure J)).toReal)
                      Filter.atTop.{0} (nhds.{0} 0) →
                    Filter.Tendsto.{0, 0}
                      (fun (n : ℕ) => ConjectureD.Analytic.weakKernelPairing j J K (F n) (G n))
                      Filter.atTop.{0} (nhds.{0} (ConjectureD.Analytic.weakKernelPairing j J K f g))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernel_integrable_and_moment_bound

[theorem declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L42)

```lean
∀ {j J : ℤ} {K : Prod.{0, 0} ℝ ℝ → ℂ} {f g : ℝ → ℂ} {C : ℝ},
  MeasureTheory.AEStronglyMeasurable.{0, 0} K
      (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
        (ConjectureD.Analytic.referenceMeasure J)) →
    (∀ᵐ (p :
        Prod.{0, 0} ℝ
          ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J),
        LE.le.{0} (Norm.norm.{0} (K p))
          (HMul.hMul.{0, 0, 0} C
            (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
              (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
      MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
        MeasureTheory.MemLp.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure J) →
          MeasureTheory.Integrable.{0, 0}
              (fun (e : ℝ) => HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (Norm.norm.{0} (f e)))
              (ConjectureD.Analytic.referenceMeasure j) →
            MeasureTheory.Integrable.{0, 0}
                (fun (E : ℝ) => HMul.hMul.{0, 0, 0} (abs.{0} ↑J) (Norm.norm.{0} (g E)))
                (ConjectureD.Analytic.referenceMeasure J) →
              MeasureTheory.Integrable.{0, 0}
                  (fun (e : ℝ) => HMul.hMul.{0, 0, 0} (√e) (Norm.norm.{0} (f e)))
                  (ConjectureD.Analytic.referenceMeasure j) →
                MeasureTheory.Integrable.{0, 0}
                    (fun (E : ℝ) => HMul.hMul.{0, 0, 0} (√E) (Norm.norm.{0} (g E)))
                    (ConjectureD.Analytic.referenceMeasure J) →
                  MeasureTheory.Integrable.{0, 0} (ConjectureD.Analytic.weakKernelIntegrand K f g)
                      (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
                        (ConjectureD.Analytic.referenceMeasure J)) ∧
                    LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.weakKernelPairing j J K f g))
                      (HMul.hMul.{0, 0, 0} C
                        (HAdd.hAdd.{0, 0, 0}
                          (HMul.hMul.{0, 0, 0}
                            (∫ (e : ℝ),
                              HMul.hMul.{0, 0, 0} (abs.{0} ↑j)
                                (Norm.norm.{0} (f e)) ∂ConjectureD.Analytic.referenceMeasure j)
                            (∫ (E : ℝ),
                              HMul.hMul.{0, 0, 0} (abs.{0} ↑J)
                                (Norm.norm.{0} (g E)) ∂ConjectureD.Analytic.referenceMeasure J))
                          (HMul.hMul.{0, 0, 0}
                            (∫ (e : ℝ),
                              HMul.hMul.{0, 0, 0} (√e)
                                (Norm.norm.{0} (f e)) ∂ConjectureD.Analytic.referenceMeasure j)
                            (∫ (E : ℝ),
                              HMul.hMul.{0, 0, 0} (√E)
                                (Norm.norm.{0} (g E)) ∂ConjectureD.Analytic.referenceMeasure J))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weakKernel_integrable_and_norm_bound

[theorem declaration](../../ConjectureD/Analytic/WeakKernelForm.lean#L99)

```lean
∀ {j J : ℤ} {K : Prod.{0, 0} ℝ ℝ → ℂ} {f g : ℝ → ℂ} {C : ℝ},
  LE.le.{0} 0 C →
    MeasureTheory.AEStronglyMeasurable.{0, 0} K
        (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
          (ConjectureD.Analytic.referenceMeasure J)) →
      (∀ᵐ (p :
          Prod.{0, 0} ℝ
            ℝ) ∂MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
            (ConjectureD.Analytic.referenceMeasure J),
          LE.le.{0} (Norm.norm.{0} (K p))
            (HMul.hMul.{0, 0, 0} C
              (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} (abs.{0} ↑j) (abs.{0} ↑J))
                (HMul.hMul.{0, 0, 0} √p.1 √p.2)))) →
        MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
          MeasureTheory.MemLp.{0, 0} g 2 (ConjectureD.Analytic.energySpaceMeasure J) →
            MeasureTheory.Integrable.{0, 0} (ConjectureD.Analytic.weakKernelIntegrand K f g)
                (MeasureTheory.Measure.prod.{0, 0} (ConjectureD.Analytic.referenceMeasure j)
                  (ConjectureD.Analytic.referenceMeasure J)) ∧
              LE.le.{0} (Norm.norm.{0} (ConjectureD.Analytic.weakKernelPairing j J K f g))
                (HMul.hMul.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0} C (ConjectureD.Analytic.weakKernelMomentConstant j J))
                    (MeasureTheory.eLpNorm.{0, 0} f 2
                        (ConjectureD.Analytic.energySpaceMeasure j)).toReal)
                  (MeasureTheory.eLpNorm.{0, 0} g 2
                      (ConjectureD.Analytic.energySpaceMeasure J)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weightedLocalTest_L2_eq_zero

[theorem declaration](../../ConjectureD/Analytic/GradientLocalDensity.lean#L41)

```lean
∀ {μ : MeasureTheory.Measure.{0} ℂ} [MeasureTheory.IsLocallyFiniteMeasure.{0} μ] {U : Set.{0} ℂ}
  (f : ↥(MeasureTheory.Lp.{0, 0} ℂ 2 μ)),
  IsOpen.{0} U →
    (∀ᵐ (z : ℂ) ∂μ, Membership.mem.{0, 0} U z) →
      ∀ {w : ℂ → ℝ},
        ContinuousOn.{0, 0} w U →
          (∀ (z : ℂ), Membership.mem.{0, 0} U z → Ne.{1} (w z) 0) →
            (∀ (φ : ℂ → ℝ),
                ContDiff.{0, 0, 0} ℝ (↑Top.top.{0}) φ →
                  HasCompactSupport.{0, 0} φ →
                    tsupport.{0, 0} φ ⊆ U →
                      Eq.{1}
                        (∫ (z : ℂ),
                          HSMul.hSMul.{0, 0, 0} (φ z) (HSMul.hSMul.{0, 0, 0} (w z) (↑↑f z)) ∂μ)
                        0) →
              Eq.{1} f 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weightedNorm_memLp

[theorem declaration](../../ConjectureD/Analytic/WeightedMoment.lean#L40)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    MeasureTheory.MemLp.{0, 0}
      (fun (E : ℝ) =>
        HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 2) (Norm.norm.{0} (f E)))
      2 (ConjectureD.Analytic.referenceMeasure j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.weighted_moment_cauchy

[theorem declaration](../../ConjectureD/Analytic/WeightedMoment.lean#L68)

```lean
∀ (j : ℤ) {f : ℝ → ℂ},
  MeasureTheory.MemLp.{0, 0} f 2 (ConjectureD.Analytic.energySpaceMeasure j) →
    ∀ {u : ℝ → ℝ},
      Measurable.{0, 0} u →
        (∀ᵐ (E : ℝ) ∂ConjectureD.Analytic.referenceMeasure j, LE.le.{0} 0 (u E)) →
          MeasureTheory.Integrable.{0, 0}
              (fun (E : ℝ) =>
                HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (u E) 2)
                  (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E) 4))
              (ConjectureD.Analytic.referenceMeasure j) →
            MeasureTheory.Integrable.{0, 0}
                (fun (E : ℝ) => HMul.hMul.{0, 0, 0} (u E) (Norm.norm.{0} (f E)))
                (ConjectureD.Analytic.referenceMeasure j) ∧
              LE.le.{0}
                (∫ (E : ℝ),
                  HMul.hMul.{0, 0, 0} (u E)
                    (Norm.norm.{0} (f E)) ∂ConjectureD.Analytic.referenceMeasure j)
                (HMul.hMul.{0, 0, 0}
                  √(∫ (E : ℝ),
                      HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (u E) 2)
                        (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 E)
                          4) ∂ConjectureD.Analytic.referenceMeasure j)
                  √(∫ (E : ℝ),
                      HPow.hPow.{0, 0, 0} (Norm.norm.{0} (f E))
                        2 ∂ConjectureD.Analytic.energySpaceMeasure j))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.eventually_tail_exponent_margin_ge_uniform

[theorem declaration](../../ConjectureD/Construction/TailReserve.lean#L125)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    ∀ (R : ℝ),
      ∀ᶠ (a : ℝ) in Filter.atTop.{0},
        ∀ (L : ℝ),
          LE.le.{0} (HMul.hMul.{0, 0, 0} t a) L →
            LE.le.{0} R
              (HSub.hSub.{0, 0, 0}
                (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} 8 √(HMul.hMul.{0, 0, 0} a L))
                  (HMul.hMul.{0, 0, 0} 7 √(HMul.hMul.{0, 0, 0} a (HAdd.hAdd.{0, 0, 0} L 1))))
                (HMul.hMul.{0, 0, 0} 6 (Real.log (HAdd.hAdd.{0, 0, 0} a L))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.eventually_tail_exponential_dominates

[theorem declaration](../../ConjectureD/Construction/TailReserve.lean#L137)

```lean
∀ {t C : ℝ},
  LT.lt.{0} 0 t →
    LT.lt.{0} 0 C →
      ∀ᶠ (a : ℝ) in Filter.atTop.{0},
        ∀ (L : ℝ),
          LE.le.{0} (HMul.hMul.{0, 0, 0} t a) L →
            LE.le.{0}
              (HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} C (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} a L) 6))
                (Real.exp
                  (HMul.hMul.{0, 0, 0} 7 √(HMul.hMul.{0, 0, 0} a (HAdd.hAdd.{0, 0, 0} L 1)))))
              (Real.exp (HMul.hMul.{0, 0, 0} 8 √(HMul.hMul.{0, 0, 0} a L)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.eventually_tail_log_margin_ge_uniform

[theorem declaration](../../ConjectureD/Construction/TailReserve.lean#L112)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    ∀ (R : ℝ),
      ∀ᶠ (a : ℝ) in Filter.atTop.{0},
        ∀ (L : ℝ),
          LE.le.{0} (HMul.hMul.{0, 0, 0} t a) L →
            LE.le.{0} R
              (HSub.hSub.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (√(HMul.hMul.{0, 0, 0} a L)) 2)
                (HMul.hMul.{0, 0, 0} 6 (Real.log (HAdd.hAdd.{0, 0, 0} a L))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.eventually_tail_reserve_ge_uniform

[theorem declaration](../../ConjectureD/Construction/TailReserve.lean#L162)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    ∀ (R : ℝ),
      ∀ᶠ (a : ℝ) in Filter.atTop.{0},
        ∀ (L : ℝ),
          LE.le.{0} (HMul.hMul.{0, 0, 0} t a) L →
            LE.le.{0} R
              (HDiv.hDiv.{0, 0, 0} (Real.exp (HMul.hMul.{0, 0, 0} 8 √(HMul.hMul.{0, 0, 0} a L)))
                (HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} L 1)
                  (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} a L) 12)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.exists_integer_mass_cell_unit_nodes

[theorem declaration](../../ConjectureD/Construction/CellEndpoint.lean#L80)

```lean
∀ {a u w A B : ℝ} {k : ℕ},
  LE.le.{0} 0 a →
    LT.lt.{0} a u →
      LE.le.{0} u w →
        LE.le.{0} 0 A →
          ∀ (f : ℝ → ℝ),
            IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a w →
              LE.le.{0} 0 (∫ (x : ℝ) in a..u, f x) →
                LT.lt.{0} 1 (∫ (x : ℝ) in u..w, f x) →
                  (∀ (x : ℝ),
                      Membership.mem.{0, 0} (Set.Icc.{0} a w) x →
                        LE.le.{0}
                          (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} x 2)) B)
                          (f x)) →
                    LT.lt.{0} (1 / 2)
                        (HDiv.hDiv.{0, 0, 0}
                          (HMul.hMul.{0, 0, 0}
                            (HSub.hSub.{0, 0, 0}
                              (HDiv.hDiv.{0, 0, 0}
                                (HMul.hMul.{0, 0, 0} A
                                  (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} u a) 2))
                                (HMul.hMul.{0, 0, 0} 8192
                                  (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
                              B)
                            (HSub.hSub.{0, 0, 0} u a))
                          (HMul.hMul.{0, 0, 0} 64
                            (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6))) →
                      ∃ (V : ℝ),
                        Membership.mem.{0, 0} (Set.Icc.{0} u w) V ∧
                          ∃ (N : ℕ),
                            LT.lt.{0} 0 N ∧
                              Eq.{1} (∫ (x : ℝ) in a..V, f x) ↑N ∧
                                ∃ (node : Fin N → ℝ),
                                  (∀ (j : Fin N),
                                      Membership.mem.{0, 0} (Set.Icc.{0} a V) (node j)) ∧
                                    ∀ (p : Polynomial.{0} ℝ),
                                      LE.le.{0} (Polynomial.natDegree.{0} p) k →
                                        Eq.{1} (∑ j : Fin N, Polynomial.eval.{0} (node j) p)
                                          (∫ (x : ℝ) in a..V,
                                            HMul.hMul.{0, 0, 0} (Polynomial.eval.{0} x p) (f x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.exists_integer_mass_endpoint

[theorem declaration](../../ConjectureD/Construction/CellEndpoint.lean#L17)

```lean
∀ {a u w : ℝ},
  LE.le.{0} a u →
    LE.le.{0} u w →
      ∀ (f : ℝ → ℝ),
        IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a w →
          LE.le.{0} 0 (∫ (x : ℝ) in a..u, f x) →
            LT.lt.{0} 1 (∫ (x : ℝ) in u..w, f x) →
              ∃ (V : ℝ),
                Membership.mem.{0, 0} (Set.Icc.{0} u w) V ∧
                  ∃ (N : ℕ), LT.lt.{0} 0 N ∧ Eq.{1} (∫ (x : ℝ) in a..V, f x) ↑N
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.exists_integer_mass_endpoint_of_lower_bound

[theorem declaration](../../ConjectureD/Construction/CellEndpoint.lean#L45)

```lean
∀ {a u w c : ℝ},
  LE.le.{0} a u →
    LE.le.{0} (1 / 2) (HSub.hSub.{0, 0, 0} w u) →
      LT.lt.{0} 2 c →
        ∀ (f : ℝ → ℝ),
          IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a w →
            LE.le.{0} 0 (∫ (x : ℝ) in a..u, f x) →
              (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} u w) x → LE.le.{0} c (f x)) →
                ∃ (V : ℝ),
                  Membership.mem.{0, 0} (Set.Icc.{0} u w) V ∧
                    ∃ (N : ℕ), LT.lt.{0} 0 N ∧ Eq.{1} (∫ (x : ℝ) in a..V, f x) ↑N
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.exists_signed_cell_of_quadratic_window

[theorem declaration](../../ConjectureD/Construction/CellEndpoint.lean#L107)

```lean
∀ {a u w A B : ℝ} {k : ℕ},
  LE.le.{0} 0 a →
    LT.lt.{0} a u →
      LE.le.{0} (1 / 2) (HSub.hSub.{0, 0, 0} w u) →
        LE.le.{0} 0 A →
          ∀ (f : ℝ → ℝ),
            IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a w →
              (∀ (x : ℝ),
                  Membership.mem.{0, 0} (Set.Icc.{0} a w) x →
                    LE.le.{0}
                      (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} x 2)) B)
                      (f x)) →
                LT.lt.{0} 2
                    (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} u 2)) B) →
                  LT.lt.{0} (1 / 2)
                      (HDiv.hDiv.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0}
                          (HSub.hSub.{0, 0, 0}
                            (HDiv.hDiv.{0, 0, 0}
                              (HMul.hMul.{0, 0, 0} A
                                (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} u a) 2))
                              (HMul.hMul.{0, 0, 0} 8192
                                (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
                            B)
                          (HSub.hSub.{0, 0, 0} u a))
                        (HMul.hMul.{0, 0, 0} 64
                          (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6))) →
                    ∃ (V : ℝ),
                      Membership.mem.{0, 0} (Set.Icc.{0} u w) V ∧
                        ∃ (N : ℕ),
                          LT.lt.{0} 0 N ∧
                            Eq.{1} (∫ (x : ℝ) in a..V, f x) ↑N ∧
                              ∃ (node : Fin N → ℝ),
                                (∀ (j : Fin N), Membership.mem.{0, 0} (Set.Icc.{0} a V) (node j)) ∧
                                  ∀ (p : Polynomial.{0} ℝ),
                                    LE.le.{0} (Polynomial.natDegree.{0} p) k →
                                      Eq.{1} (∑ j : Fin N, Polynomial.eval.{0} (node j) p)
                                        (∫ (x : ℝ) in a..V,
                                          HMul.hMul.{0, 0, 0} (Polynomial.eval.{0} x p) (f x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.monotoneOn_tailLogMargin

[theorem declaration](../../ConjectureD/Construction/TailReserve.lean#L72)

```lean
∀ {a : ℝ},
  LT.lt.{0} 12 a →
    MonotoneOn.{0, 0}
      (fun (L : ℝ) =>
        HSub.hSub.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (√(HMul.hMul.{0, 0, 0} a L)) 2)
          (HMul.hMul.{0, 0, 0} 6 (Real.log (HAdd.hAdd.{0, 0, 0} a L))))
      (Set.Ici.{0} 10)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.monotoneOn_tailLogMargin_pos

[theorem declaration](../../ConjectureD/Construction/TailReserve.lean#L61)

```lean
∀ {a : ℝ},
  LE.le.{0} 12 a →
    MonotoneOn.{0, 0}
      (fun (L : ℝ) =>
        HSub.hSub.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (√(HMul.hMul.{0, 0, 0} a L)) 2)
          (HMul.hMul.{0, 0, 0} 6 (Real.log (HAdd.hAdd.{0, 0, 0} a L))))
      (Set.Ioi.{0} 0)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.signed_density_reserve_mono

[theorem declaration](../../ConjectureD/Construction/CellEndpoint.lean#L63)

```lean
∀ {a u V A B : ℝ} (k : ℕ),
  LE.le.{0} a u →
    LE.le.{0} u V →
      LE.le.{0} 0 A →
        LE.le.{0} 0
            (HSub.hSub.{0, 0, 0}
              (HDiv.hDiv.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} u a) 2))
                (HMul.hMul.{0, 0, 0} 8192 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
              B) →
          LE.le.{0}
            (HDiv.hDiv.{0, 0, 0}
              (HMul.hMul.{0, 0, 0}
                (HSub.hSub.{0, 0, 0}
                  (HDiv.hDiv.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} u a) 2))
                    (HMul.hMul.{0, 0, 0} 8192 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
                  B)
                (HSub.hSub.{0, 0, 0} u a))
              (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
            (HDiv.hDiv.{0, 0, 0}
              (HMul.hMul.{0, 0, 0}
                (HSub.hSub.{0, 0, 0}
                  (HDiv.hDiv.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} V a) 2))
                    (HMul.hMul.{0, 0, 0} 8192 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
                  B)
                (HSub.hSub.{0, 0, 0} V a))
              (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.tail_exponent_gap

[theorem declaration](../../ConjectureD/Construction/TailReserve.lean#L22)

```lean
∀ {a L : ℝ},
  LE.le.{0} 0 a →
    LE.le.{0} 10 L →
      LE.le.{0} (HDiv.hDiv.{0, 0, 0} (√(HMul.hMul.{0, 0, 0} a L)) 2)
        (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} 8 √(HMul.hMul.{0, 0, 0} a L))
          (HMul.hMul.{0, 0, 0} 7 √(HMul.hMul.{0, 0, 0} a (HAdd.hAdd.{0, 0, 0} L 1))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.tail_layer_degree_lower

[theorem declaration](../../ConjectureD/Construction/TailReserve.lean#L190)

```lean
∀ {K a L : ℝ} {m : ℕ},
  LE.le.{0} 0 K →
    LT.lt.{0} L (HAdd.hAdd.{0, 0, 0} (↑m) 1) →
      LE.le.{0} (HMul.hMul.{0, 0, 0} K (HAdd.hAdd.{0, 0, 0} a L))
        (HMul.hMul.{0, 0, 0} K (HAdd.hAdd.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} a ↑m) 1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.tail_layer_degree_upper

[theorem declaration](../../ConjectureD/Construction/TailReserve.lean#L197)

```lean
∀ {K a L : ℝ} {m : ℕ},
  LE.le.{0} 0 K →
    LE.le.{0} 1 a →
      LE.le.{0} (↑m) L →
        LE.le.{0}
          (HAdd.hAdd.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} K (HAdd.hAdd.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} a ↑m) 1)) 1)
          (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 (HAdd.hAdd.{0, 0, 0} K 1))
            (HAdd.hAdd.{0, 0, 0} a L))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Construction.tendsto_tailLogMargin_ray

[theorem declaration](../../ConjectureD/Construction/TailReserve.lean#L77)

```lean
∀ {t : ℝ},
  LT.lt.{0} 0 t →
    Filter.Tendsto.{0, 0}
      (fun (a : ℝ) =>
        HSub.hSub.{0, 0, 0}
          (HDiv.hDiv.{0, 0, 0} (√(HMul.hMul.{0, 0, 0} a (HMul.hMul.{0, 0, 0} t a))) 2)
          (HMul.hMul.{0, 0, 0} 6 (Real.log (HAdd.hAdd.{0, 0, 0} a (HMul.hMul.{0, 0, 0} t a)))))
      Filter.atTop.{0} Filter.atTop.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.HasGap.isLeast

[theorem declaration](../../ConjectureD/Contract.lean#L101)

```lean
∀ {s : ConjectureD.Spectrum} {g : ℝ},
  ConjectureD.HasGap s g → IsLeast.{0} (Set.image.{0, 0} ConjectureD.dimension s.support) g
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.HasGap.unique

[theorem declaration](../../ConjectureD/Contract.lean#L122)

```lean
∀ {s : ConjectureD.Spectrum} {g g' : ℝ},
  ConjectureD.HasGap s g → ConjectureD.HasGap s g' → Eq.{1} g g'
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.Node

[definition declaration](../../ConjectureD/Layer.lean#L19)

```lean
ℕ → (ℕ → ℕ) → Type
```

Definition:

```lean
fun (initialCount : ℕ) (layerCount : ℕ → ℕ) =>
  Sum.{0, 0} Unit (Sum.{0, 0} (Fin initialCount) ((m : ℕ) × Fin (layerCount m)))
```

Transitive axioms: none.

## ConjectureD.Layer.Slot

[definition declaration](../../ConjectureD/Layer.lean#L151)

```lean
ℕ → Type
```

Definition:

```lean
fun (m : ℕ) => Prod.{0, 0} (Fin (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 m) 1)) (Fin 2)
```

Transitive axioms: none.

## ConjectureD.Layer.energy

[definition declaration](../../ConjectureD/Layer.lean#L27)

```lean
{initialCount : ℕ} →
  {layerCount : ℕ → ℕ} →
    ℝ →
      (Fin initialCount → ℝ) →
        ((m : ℕ) → Fin (layerCount m) → ℝ) → ConjectureD.Layer.Node initialCount layerCount → ℝ
```

Definition:

```lean
fun {initialCount : ℕ} {layerCount : ℕ → ℕ} (markerEnergy : ℝ)
    (initialEnergy : Fin initialCount → ℝ) (layerEnergy : (m : ℕ) → Fin (layerCount m) → ℝ) =>
  Sum.elim.{0, 0, 1} (fun (x : Unit) => markerEnergy)
    (Sum.elim.{0, 0, 1} initialEnergy fun (p : (m : ℕ) × Fin (layerCount m)) =>
      layerEnergy (Sigma.fst.{0, 0} p) (Sigma.snd.{0, 0} p))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.energy_marker

[theorem declaration](../../ConjectureD/Layer.lean#L33)

```lean
∀ {initialCount : ℕ} {layerCount : ℕ → ℕ} (markerEnergy : ℝ) (initialEnergy : Fin initialCount → ℝ)
  (layerEnergy : (m : ℕ) → Fin (layerCount m) → ℝ),
  Eq.{1}
    (ConjectureD.Layer.energy markerEnergy initialEnergy layerEnergy
      (ConjectureD.Layer.marker initialCount layerCount))
    markerEnergy
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.energy_property

[theorem declaration](../../ConjectureD/Layer.lean#L84)

```lean
∀ {initialCount : ℕ} {layerCount : ℕ → ℕ} (markerEnergy : ℝ) (initialEnergy : Fin initialCount → ℝ)
  (layerEnergy : (m : ℕ) → Fin (layerCount m) → ℝ) (P : ℝ → Prop),
  P markerEnergy →
    (∀ (i : Fin initialCount), P (initialEnergy i)) →
      (∀ (m : ℕ) (i : Fin (layerCount m)), P (layerEnergy m i)) →
        ∀ (i : ConjectureD.Layer.Node initialCount layerCount),
          P (ConjectureD.Layer.energy markerEnergy initialEnergy layerEnergy i)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.finite_energy_sublevel

[theorem declaration](../../ConjectureD/Layer.lean#L51)

```lean
∀ {initialCount : ℕ} {layerCount : ℕ → ℕ} (markerEnergy : ℝ) (initialEnergy : Fin initialCount → ℝ)
  (layerEnergy : (m : ℕ) → Fin (layerCount m) → ℝ),
  (∀ (m : ℕ) (i : Fin (layerCount m)), LE.le.{0} (↑m) (layerEnergy m i)) →
    ∀ (bound : ℝ),
      Set.Finite.{0}
        (Set.ofPred.{0} fun (i : ConjectureD.Layer.Node initialCount layerCount) =>
          LE.le.{0} (ConjectureD.Layer.energy markerEnergy initialEnergy layerEnergy i) bound)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.finite_layer_sublevel

[theorem declaration](../../ConjectureD/Layer.lean#L39)

```lean
∀ {layerCount : ℕ → ℕ} (layerEnergy : (m : ℕ) → Fin (layerCount m) → ℝ),
  (∀ (m : ℕ) (i : Fin (layerCount m)), LE.le.{0} (↑m) (layerEnergy m i)) →
    ∀ (bound : ℝ),
      Set.Finite.{0}
        (Set.ofPred.{0} fun (p : (m : ℕ) × Fin (layerCount m)) =>
          LE.le.{0} (layerEnergy (Sigma.fst.{0, 0} p) (Sigma.snd.{0, 0} p)) bound)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.front_le_slot

[theorem declaration](../../ConjectureD/Layer.lean#L125)

```lean
∀ {m front : ℝ} (select : ℝ → ℝ),
  LE.le.{0} m front →
    (∀ (L : ℝ),
        LE.le.{0} m L →
          LT.lt.{0} L (HAdd.hAdd.{0, 0, 0} m 1) →
            LE.le.{0} (HAdd.hAdd.{0, 0, 0} L (1 / 2)) (select L)) →
      LE.le.{0} front (ConjectureD.Layer.slot m select front)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.layerBudget

[definition declaration](../../ConjectureD/Layer.lean#L163)

```lean
ℕ → ℝ
```

Definition:

```lean
fun (m : ℕ) =>
  HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 ↑m) 2)
    (ConjectureD.Layer.slotBudget m)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.layerBudget_eq

[theorem declaration](../../ConjectureD/Layer.lean#L171)

```lean
∀ (m : ℕ),
  Eq.{1} (ConjectureD.Layer.layerBudget m)
    (HMul.hMul.{0, 0, 0} (1 / 256)
      (HSub.hSub.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 (HAdd.hAdd.{0, 0, 0} (↑m) 1))
        (HDiv.hDiv.{0, 0, 0} 1 (HAdd.hAdd.{0, 0, 0} (↑m) 2))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.layerBudget_nonneg

[theorem declaration](../../ConjectureD/Layer.lean#L199)

```lean
∀ (m : ℕ), LE.le.{0} 0 (ConjectureD.Layer.layerBudget m)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.locallyFinite_coordinate

[theorem declaration](../../ConjectureD/Layer.lean#L66)

```lean
∀ {initialCount : ℕ} {layerCount : ℕ → ℕ} {κ : Type u_1} (markerEnergy : ℝ)
  (initialEnergy : Fin initialCount → ℝ) (layerEnergy : (m : ℕ) → Fin (layerCount m) → ℝ),
  (∀ (m : ℕ) (i : Fin (layerCount m)), LE.le.{0} (↑m) (layerEnergy m i)) →
    ∀ (coordinate : ConjectureD.Layer.Node initialCount layerCount → κ) (dimension : κ → ℝ)
      (shift : ℝ),
      (∀ (i : ConjectureD.Layer.Node initialCount layerCount),
          Eq.{1} (dimension (coordinate i))
            (HAdd.hAdd.{0, 0, 0} shift
              (ConjectureD.Layer.energy markerEnergy initialEnergy layerEnergy i))) →
        ConjectureD.Regrouping.LocallyFinite.{0, u_1} coordinate dimension
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.marker

[definition declaration](../../ConjectureD/Layer.lean#L23)

```lean
(initialCount : ℕ) → (layerCount : ℕ → ℕ) → ConjectureD.Layer.Node initialCount layerCount
```

Definition:

```lean
fun (initialCount : ℕ) (layerCount : ℕ → ℕ) => Sum.inl.{0, 0} ()
```

Transitive axioms: none.

## ConjectureD.Layer.node_countable

[theorem declaration](../../ConjectureD/Layer.lean#L96)

```lean
∀ (initialCount : ℕ) (layerCount : ℕ → ℕ),
  Countable.{1} (ConjectureD.Layer.Node initialCount layerCount)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.slot

[definition declaration](../../ConjectureD/Layer.lean#L121)

```lean
ℝ → (ℝ → ℝ) → ℝ → ℝ
```

Definition:

```lean
fun (m : ℝ) (select : ℝ → ℝ) (front : ℝ) =>
  ite.{1} (LE.le.{0} (HAdd.hAdd.{0, 0, 0} m 1) front) front (select front)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.slotBudget

[definition declaration](../../ConjectureD/Layer.lean#L159)

```lean
ℕ → ℝ
```

Definition:

```lean
fun (m : ℕ) =>
  HDiv.hDiv.{0, 0, 0} 1
    (HMul.hMul.{0, 0, 0}
      (HMul.hMul.{0, 0, 0}
        (HMul.hMul.{0, 0, 0} 512 (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 ↑m) 1))
        (HAdd.hAdd.{0, 0, 0} (↑m) 1))
      (HAdd.hAdd.{0, 0, 0} (↑m) 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.slot_card

[theorem declaration](../../ConjectureD/Layer.lean#L154)

```lean
∀ (m : ℕ),
  Eq.{1} (Fintype.card.{0} (ConjectureD.Layer.Slot m))
    (HAdd.hAdd.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 m) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.sum_layerBudget

[theorem declaration](../../ConjectureD/Layer.lean#L181)

```lean
∀ (n : ℕ),
  Eq.{1} (∑ m ∈ Finset.range n, ConjectureD.Layer.layerBudget m)
    (HMul.hMul.{0, 0, 0} (1 / 256)
      (HSub.hSub.{0, 0, 0} 1 (HDiv.hDiv.{0, 0, 0} 1 (HAdd.hAdd.{0, 0, 0} (↑n) 1))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.sum_layerBudget_le

[theorem declaration](../../ConjectureD/Layer.lean#L192)

```lean
∀ (n : ℕ), LE.le.{0} (∑ m ∈ Finset.range n, ConjectureD.Layer.layerBudget m) (1 / 256)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.sum_slotBudget

[theorem declaration](../../ConjectureD/Layer.lean#L166)

```lean
∀ (m : ℕ),
  Eq.{1} (∑ x : ConjectureD.Layer.Slot m, ConjectureD.Layer.slotBudget m)
    (ConjectureD.Layer.layerBudget m)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.summable_correction

[theorem declaration](../../ConjectureD/Layer.lean#L212)

```lean
∀ {A : Type u_1} [inst : NormedAddCommGroup.{u_1} A] [CompleteSpace.{u_1} A] (correction : ℕ → A)
  (majorant : ℝ),
  (∀ (m : ℕ),
      LE.le.{0} (Norm.norm.{u_1} (correction m))
        (HMul.hMul.{0, 0, 0} (ConjectureD.Layer.layerBudget m) majorant)) →
    Summable.{u_1, 0} correction
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.summable_layerBudget

[theorem declaration](../../ConjectureD/Layer.lean#L204)

```lean
Summable.{0, 0} ConjectureD.Layer.layerBudget
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.summable_node

[theorem declaration](../../ConjectureD/Layer.lean#L113)

```lean
∀ {initialCount : ℕ} {layerCount : ℕ → ℕ} {A : Type u_1} [inst : NormedAddCommGroup.{u_1} A]
  [CompleteSpace.{u_1} A] (term : ConjectureD.Layer.Node initialCount layerCount → A),
  (Summable.{0, 0} fun (m : ℕ) =>
      ∑ i : Fin (layerCount m),
        Norm.norm.{u_1} (term (Sum.inr.{0, 0} (Sum.inr.{0, 0} (Sigma.mk.{0, 0} m i))))) →
    Summable.{u_1, 0} term
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.summable_node_norm

[theorem declaration](../../ConjectureD/Layer.lean#L100)

```lean
∀ {initialCount : ℕ} {layerCount : ℕ → ℕ} {A : Type u_1} [inst : NormedAddCommGroup.{u_1} A]
  (term : ConjectureD.Layer.Node initialCount layerCount → A),
  (Summable.{0, 0} fun (m : ℕ) =>
      ∑ i : Fin (layerCount m),
        Norm.norm.{u_1} (term (Sum.inr.{0, 0} (Sum.inr.{0, 0} (Sigma.mk.{0, 0} m i))))) →
    Summable.{0, 0} fun (i : ConjectureD.Layer.Node initialCount layerCount) =>
      Norm.norm.{u_1} (term i)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.tsum_layerBudget_le

[theorem declaration](../../ConjectureD/Layer.lean#L208)

```lean
LE.le.{0} (∑' (m : ℕ), ConjectureD.Layer.layerBudget m) (1 / 256)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Layer.two_slots_advance

[theorem declaration](../../ConjectureD/Layer.lean#L135)

```lean
∀ {m front : ℝ} (first second : ℝ → ℝ),
  LE.le.{0} m front →
    (∀ (L : ℝ),
        LE.le.{0} m L →
          LT.lt.{0} L (HAdd.hAdd.{0, 0, 0} m 1) →
            LE.le.{0} (HAdd.hAdd.{0, 0, 0} L (1 / 2)) (first L)) →
      (∀ (L : ℝ),
          LE.le.{0} m L →
            LT.lt.{0} L (HAdd.hAdd.{0, 0, 0} m 1) →
              LE.le.{0} (HAdd.hAdd.{0, 0, 0} L (1 / 2)) (second L)) →
        LE.le.{0} (HAdd.hAdd.{0, 0, 0} m 1)
          (ConjectureD.Layer.slot m second (ConjectureD.Layer.slot m first front))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.MomentVector

[definition declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L22)

```lean
ℕ → Type
```

Definition:

```lean
fun (k : ℕ) => Fin k → ℝ
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.affineSpan_momentCurve_eq_top

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L106)

```lean
∀ (k : ℕ) {a b : ℝ},
  LT.lt.{0} a b →
    Eq.{1}
      (affineSpan.{0, 0, 0} ℝ
        (Set.image.{0, 0} (ConjectureD.Quadrature.momentCurve k) (Set.Icc.{0} a b)))
      Top.top.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.boundedVariationOn_of_integrable_norm_deriv

[theorem declaration](../../ConjectureD/Quadrature/Variation.lean#L54)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] {f : ℝ → E}
  {a b : ℝ},
  LE.le.{0} a b →
    ContinuousOn.{0, u_1} f (Set.Icc.{0} a b) →
      DifferentiableOn.{0, 0, u_1} ℝ f (Set.Ioo.{0} a b) →
        IntervalIntegrable.{0} (fun (x : ℝ) => Norm.norm.{u_1} (deriv.{0, u_1} f x))
            MeasureTheory.MeasureSpace.volume.{0} a b →
          BoundedVariationOn.{0, u_1} f (Set.Icc.{0} a b)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.closedBall_subset_interior_of_functional_margin

[theorem declaration](../../ConjectureD/Quadrature/MomentInterior.lean#L47)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E]
  {s : Set.{u_1} E} {a : E} {r : ℝ},
  Convex.{0, u_1} ℝ s →
    Set.Nonempty.{u_1} (interior.{u_1} s) →
      (∀ (f : StrongDual.{0, u_1} ℝ E),
          Ne.{u_1 + 1} f 0 →
            ∃ (y : E),
              Membership.mem.{u_1, u_1} s y ∧
                LT.lt.{0} (HAdd.hAdd.{0, 0, 0} (f a) (HMul.hMul.{0, 0, 0} (Norm.norm.{u_1} f) r))
                  (f y)) →
        Metric.closedBall.{u_1} a r ⊆ interior.{u_1} s
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.coeff_coordinatePolynomial_succ

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L46)

```lean
∀ {k : ℕ} (u : ConjectureD.Quadrature.MomentVector k) (i : Fin k),
  Eq.{1}
    ((Polynomial.coeff.{0} (ConjectureD.Quadrature.coordinatePolynomial u))
      (HAdd.hAdd.{0, 0, 0} (↑i) 1))
    (u i)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.coeff_coordinatePolynomial_zero

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L57)

```lean
∀ {k : ℕ} (u : ConjectureD.Quadrature.MomentVector k),
  Eq.{1} ((Polynomial.coeff.{0} (ConjectureD.Quadrature.coordinatePolynomial u)) 0) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.composite_midpoint_error_le_variation

[theorem declaration](../../ConjectureD/Quadrature/Midpoint.lean#L81)

```lean
∀ {f : ℝ → ℝ} {a : ℕ → ℝ} {n : ℕ} {δ : ℝ},
  Monotone.{0, 0} a →
    ContinuousOn.{0, 0} f (Set.Icc.{0} (a 0) (a n)) →
      BoundedVariationOn.{0, 0} f (Set.Icc.{0} (a 0) (a n)) →
        (∀ (i : ℕ),
            LT.lt.{0} i n → LE.le.{0} (HSub.hSub.{0, 0, 0} (a (HAdd.hAdd.{0, 0, 0} i 1)) (a i)) δ) →
          LE.le.{0}
            (abs.{0}
              (HSub.hSub.{0, 0, 0}
                (∑ i ∈ Finset.range n,
                  HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} (a (HAdd.hAdd.{0, 0, 0} i 1)) (a i))
                    (f
                      (HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (a i) (a (HAdd.hAdd.{0, 0, 0} i 1)))
                        2)))
                (∫ (x : ℝ) in a 0..a n, f x)))
            (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} δ 2)
              (eVariationOn.{0, 0} f (Set.Icc.{0} (a 0) (a n))).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.continuousOn_uncurry_of_continuous_interval

[theorem declaration](../../ConjectureD/Quadrature/DensityFamily.lean#L20)

```lean
∀ {P : Type u_1} [inst : TopologicalSpace.{u_1} P] {a b : ℝ} (f : P → ℝ → ℝ),
  (Continuous.{u_1, 0} fun (q : Prod.{u_1, 0} P ↑(Set.Icc.{0} a b)) => f q.1 ↑q.2) →
    ContinuousOn.{u_1, 0} (Function.uncurry.{u_1, 0, 1} f)
      (SProd.sprod.{u_1, 0, u_1} Set.univ.{u_1} (Set.Icc.{0} a b))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.continuous_comp_quantile

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L264)

```lean
∀ {ρ f : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1),
  ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
    Continuous.{0, 0} fun (t : ℝ) => f (ConjectureD.Quadrature.quantile hab hρ hpos hmass t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.continuous_momentCombination

[theorem declaration](../../ConjectureD/Quadrature/MomentCompact.lean#L23)

```lean
∀ (k : ℕ) (a b : ℝ) (n : ℕ), Continuous.{0, 0} (ConjectureD.Quadrature.momentCombination k a b n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.continuous_momentCurve

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L36)

```lean
∀ (k : ℕ), Continuous.{0, 0} (ConjectureD.Quadrature.momentCurve k)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.continuous_probabilityMomentVector

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L82)

```lean
∀ (k : ℕ), Continuous.{0, 0} ConjectureD.Quadrature.probabilityMomentVector
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.convex_momentBody

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L39)

```lean
∀ (k : ℕ) (a b : ℝ), Convex.{0, 0} ℝ (ConjectureD.Quadrature.momentBody k a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.convex_positiveDensityMomentSet

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L59)

```lean
∀ (k : ℕ) {a b : ℝ},
  LT.lt.{0} a b → Convex.{0, 0} ℝ (ConjectureD.Quadrature.positiveDensityMomentSet k a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.convex_variationReserveBall

[theorem declaration](../../ConjectureD/Quadrature/VariationBall.lean#L48)

```lean
∀ (k : ℕ) (a b ρ : ℝ), Convex.{0, 0} ℝ (ConjectureD.Quadrature.variationReserveBall k a b ρ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.coordinatePolynomial

[definition declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L32)

```lean
{k : ℕ} → ConjectureD.Quadrature.MomentVector k → Polynomial.{0} ℝ
```

Definition:

```lean
fun {k : ℕ} (u : ConjectureD.Quadrature.MomentVector k) =>
  ∑ i : Fin k,
    HMul.hMul.{0, 0, 0} (Polynomial.C.{0} (u i))
      (HPow.hPow.{0, 0, 0} Polynomial.X.{0} (HAdd.hAdd.{0, 0, 0} (↑i) 1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.coordinatePolynomial_eq_const_iff

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L67)

```lean
∀ {k : ℕ} {u : ConjectureD.Quadrature.MomentVector k} {c : ℝ},
  Eq.{1} (ConjectureD.Quadrature.coordinatePolynomial u) (Polynomial.C.{0} c) ↔
    Eq.{1} u 0 ∧ Eq.{1} c 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.coordinatePolynomial_variation_pos_of_ne_zero

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L107)

```lean
∀ {k : ℕ} {a b : ℝ},
  LT.lt.{0} a b →
    ∀ (u : ConjectureD.Quadrature.MomentVector k),
      Ne.{1} u 0 →
        LT.lt.{0} 0
          (eVariationOn.{0, 0}
              (fun (x : ℝ) => Polynomial.eval.{0} x (ConjectureD.Quadrature.coordinatePolynomial u))
              (Set.Icc.{0} a b)).toReal
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.correctedDensity

[definition declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L161)

```lean
{a b : ℝ} → LT.lt.{0} a b → (n : ℕ) → (ℝ → ℝ) → (Fin n → ℝ) → ℝ → ℝ
```

Definition:

```lean
fun {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) (f : ℝ → ℝ) (target : Fin n → ℝ) (x : ℝ) =>
  HAdd.hAdd.{0, 0, 0} (f x)
    (Polynomial.eval.{0} x
      ((Polynomial.ofFn.{0} n)
        ((LinearEquiv.symm.{0, 0, 0, 0} (ConjectureD.Quadrature.momentGramEquiv hab n))
          (HSub.hSub.{0, 0, 0} target (ConjectureD.Quadrature.densityMoments a b n f)))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.correctedDensity_continuousOn

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L183)

```lean
∀ {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) (f : ℝ → ℝ),
  ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
    ∀ (target : Fin n → ℝ),
      ContinuousOn.{0, 0} (ConjectureD.Quadrature.correctedDensity hab n f target) (Set.Icc.{0} a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.correctedDensity_joint_continuous

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L188)

```lean
∀ {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) (f : ℝ → ℝ),
  ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
    Continuous.{0, 0} fun (p : Prod.{0, 0} (Fin n → ℝ) ↑(Set.Icc.{0} a b)) =>
      ConjectureD.Quadrature.correctedDensity hab n f p.1 ↑p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.correctedDensity_moment

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L167)

```lean
∀ {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) (f : ℝ → ℝ),
  ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
    ∀ (target : Fin n → ℝ),
      Eq.{1}
        (ConjectureD.Quadrature.densityMoments a b n
          (ConjectureD.Quadrature.correctedDensity hab n f target))
        target
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.correctedDensity_positive_near

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L217)

```lean
∀ {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) (f : ℝ → ℝ),
  ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
    (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (f x)) →
      ∃ (δ : ℝ),
        LT.lt.{0} 0 δ ∧
          ∀ (target : Fin n → ℝ),
            LT.lt.{0}
                (Norm.norm.{0}
                  (HSub.hSub.{0, 0, 0} target (ConjectureD.Quadrature.densityMoments a b n f)))
                δ →
              ∀ (x : ℝ),
                Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                  LT.lt.{0} 0 (ConjectureD.Quadrature.correctedDensity hab n f target x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.correctedDensity_positive_of_close

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L203)

```lean
∀ {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) (f : ℝ → ℝ) {η : ℝ},
  (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LE.le.{0} η (f x)) →
    ∀ (target : Fin n → ℝ),
      LT.lt.{0}
          (HMul.hMul.{0, 0, 0} (Norm.norm.{0} (ConjectureD.Quadrature.densityResponse hab n))
            (Norm.norm.{0}
              (HSub.hSub.{0, 0, 0} target (ConjectureD.Quadrature.densityMoments a b n f))))
          η →
        ∀ (x : ℝ),
          Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
            LT.lt.{0} 0 (ConjectureD.Quadrature.correctedDensity hab n f target x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.cumulative

[definition declaration](../../ConjectureD/Quadrature/Quantile.lean#L21)

```lean
(ℝ → ℝ) → ℝ → ℝ → ℝ
```

Definition:

```lean
fun (ρ : ℝ → ℝ) (a x : ℝ) => ∫ (t : ℝ) in a..x, ρ t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.cumulativeOrderIso

[definition declaration](../../ConjectureD/Quadrature/Quantile.lean#L62)

```lean
{ρ : ℝ → ℝ} →
  {a b : ℝ} →
    LE.le.{0} a b →
      ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b) →
        (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x)) →
          Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1 → OrderIso.{0, 0} ↑(Set.Icc.{0} a b) ↑(Set.Icc.{0} 0 1)
```

Definition:

```lean
fun {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
    (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
    (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1) =>
  have hmono := ConjectureD.Quadrature.cumulative_strictMonoOn hρ hpos;
  have hmap := ConjectureD.Quadrature.cumulativeOrderIso._proof_1 hab hmass hmono;
  let F := fun (x : ↑(Set.Icc.{0} a b)) =>
    Subtype.mk.{1} (ConjectureD.Quadrature.cumulative ρ a ↑x)
      (ConjectureD.Quadrature.cumulativeOrderIso._proof_2 hmap x);
  StrictMono.orderIsoOfSurjective.{0, 0} F
    (ConjectureD.Quadrature.cumulativeOrderIso._proof_3 hmono)
    (ConjectureD.Quadrature.cumulativeOrderIso._proof_4 hab hρ hmass hmap)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.cumulativeOrderIso_apply

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L82)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1) (x : ↑(Set.Icc.{0} a b)),
  Eq.{1} (↑((ConjectureD.Quadrature.cumulativeOrderIso hab hρ hpos hmass) x))
    (ConjectureD.Quadrature.cumulative ρ a ↑x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.cumulative_continuousOn

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L45)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ},
  LE.le.{0} a b →
    ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b) →
      ContinuousOn.{0, 0} (ConjectureD.Quadrature.cumulative ρ a) (Set.Icc.{0} a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.cumulative_hasDerivAt

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L251)

```lean
∀ {ρ : ℝ → ℝ} {a b x : ℝ},
  ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b) →
    Membership.mem.{0, 0} (Set.Ioo.{0} a b) x →
      HasDerivAt.{0, 0} (ConjectureD.Quadrature.cumulative ρ a) (ρ x) x
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.cumulative_joint_continuous

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L182)

```lean
∀ {P : Type u_1} [inst : TopologicalSpace.{u_1} P] {a b : ℝ} (density : P → ℝ → ℝ),
  ContinuousOn.{u_1, 0} (Function.uncurry.{u_1, 0, 1} density)
      (SProd.sprod.{u_1, 0, u_1} Set.univ.{u_1} (Set.Icc.{0} a b)) →
    Continuous.{u_1, 0} fun (q : Prod.{u_1, 0} P ↑(Set.Icc.{0} a b)) =>
      ∫ (t : ℝ) in a..↑q.2, density q.1 t
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.cumulative_left

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L25)

```lean
∀ (ρ : ℝ → ℝ) (a : ℝ), Eq.{1} (ConjectureD.Quadrature.cumulative ρ a a) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.cumulative_quantile

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L113)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1) {t : ℝ},
  Membership.mem.{0, 0} (Set.Icc.{0} 0 1) t →
    Eq.{1}
      (ConjectureD.Quadrature.cumulative ρ a (ConjectureD.Quadrature.quantile hab hρ hpos hmass t))
      t
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.cumulative_strictMonoOn

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L28)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ},
  ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b) →
    (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x)) →
      StrictMonoOn.{0, 0} (ConjectureD.Quadrature.cumulative ρ a) (Set.Icc.{0} a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.cumulative_surjOn

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L54)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ},
  LE.le.{0} a b →
    ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b) →
      Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1 →
        Set.SurjOn.{0, 0} (ConjectureD.Quadrature.cumulative ρ a) (Set.Icc.{0} a b)
          (Set.Icc.{0} 0 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.densityMoments

[definition declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L157)

```lean
ℝ → ℝ → (n : ℕ) → (ℝ → ℝ) → Fin n → ℝ
```

Definition:

```lean
fun (a b : ℝ) (n : ℕ) (f : ℝ → ℝ) (i : Fin n) =>
  ∫ (x : ℝ) in a..b, HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} x ↑i) (f x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.densityResponse

[definition declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L120)

```lean
{a b : ℝ} →
  LT.lt.{0} a b →
    (n : ℕ) →
      ContinuousLinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Fin n → ℝ)
        (ContinuousMap.{0, 0} ↑(Set.Icc.{0} a b) ℝ)
```

Definition:

```lean
fun {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) =>
  LinearMap.toContinuousLinearMap.{0, 0, 0}
    (ConjectureD.Quadrature.polynomialDensity a b n ∘ₗ
      ↑(LinearEquiv.symm.{0, 0, 0, 0} (ConjectureD.Quadrature.momentGramEquiv hab n)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.densityResponse_apply

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L126)

```lean
∀ {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) (w : Fin n → ℝ) (x : ↑(Set.Icc.{0} a b)),
  Eq.{1} (((ConjectureD.Quadrature.densityResponse hab n) w) x)
    (Polynomial.eval.{0} (↑x)
      ((Polynomial.ofFn.{0} n)
        ((LinearEquiv.symm.{0, 0, 0, 0} (ConjectureD.Quadrature.momentGramEquiv hab n)) w)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.densityResponse_moment

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L131)

```lean
∀ {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) (w : Fin n → ℝ) (i : Fin n),
  Eq.{1}
    (∫ (x : ℝ) in a..b,
      HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} x ↑i)
        (Polynomial.eval.{0} x
          ((Polynomial.ofFn.{0} n)
            ((LinearEquiv.symm.{0, 0, 0, 0} (ConjectureD.Quadrature.momentGramEquiv hab n)) w))))
    (w i)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.densityResponse_preserves_positive

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L145)

```lean
∀ {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) (f : ContinuousMap.{0, 0} ↑(Set.Icc.{0} a b) ℝ) {η : ℝ},
  (∀ (x : ↑(Set.Icc.{0} a b)), LE.le.{0} η (f x)) →
    ∀ (w : Fin n → ℝ),
      LT.lt.{0}
          (HMul.hMul.{0, 0, 0} (Norm.norm.{0} (ConjectureD.Quadrature.densityResponse hab n))
            (Norm.norm.{0} w))
          η →
        ∀ (x : ↑(Set.Icc.{0} a b)),
          LT.lt.{0} 0
            (HAdd.hAdd.{0, 0, 0} (f x) (((ConjectureD.Quadrature.densityResponse hab n) w) x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.density_slice_continuousOn

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L219)

```lean
∀ {P : Type u_1} [inst : TopologicalSpace.{u_1} P] {a b : ℝ} {ρ : P → ℝ → ℝ},
  ContinuousOn.{u_1, 0} (Function.uncurry.{u_1, 0, 1} ρ)
      (SProd.sprod.{u_1, 0, u_1} Set.univ.{u_1} (Set.Icc.{0} a b)) →
    ∀ (p : P), ContinuousOn.{0, 0} (ρ p) (Set.Icc.{0} a b)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.eVariationOn_le_integral_norm_deriv

[theorem declaration](../../ConjectureD/Quadrature/Variation.lean#L17)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] {f : ℝ → E}
  {a b : ℝ},
  LE.le.{0} a b →
    ContinuousOn.{0, u_1} f (Set.Icc.{0} a b) →
      DifferentiableOn.{0, 0, u_1} ℝ f (Set.Ioo.{0} a b) →
        IntervalIntegrable.{0} (fun (x : ℝ) => Norm.norm.{u_1} (deriv.{0, u_1} f x))
            MeasureTheory.MeasureSpace.volume.{0} a b →
          LE.le.{0} (eVariationOn.{0, u_1} f (Set.Icc.{0} a b))
            (ENNReal.ofReal (∫ (x : ℝ) in a..b, Norm.norm.{u_1} (deriv.{0, u_1} f x)))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.eVariationOn_polynomial_C_sub

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L100)

```lean
∀ (p : Polynomial.{0} ℝ) (c a b : ℝ),
  Eq.{1}
    (eVariationOn.{0, 0}
      (fun (x : ℝ) => Polynomial.eval.{0} x (HSub.hSub.{0, 0, 0} (Polynomial.C.{0} c) p))
      (Set.Icc.{0} a b))
    (eVariationOn.{0, 0} (fun (x : ℝ) => Polynomial.eval.{0} x p) (Set.Icc.{0} a b))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.eval_coordinatePolynomial

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L42)

```lean
∀ {k : ℕ} (u : ConjectureD.Quadrature.MomentVector k) (x : ℝ),
  Eq.{1} (Polynomial.eval.{0} x (ConjectureD.Quadrature.coordinatePolynomial u))
    (∑ i : Fin k, HMul.hMul.{0, 0, 0} (u i) (ConjectureD.Quadrature.momentCurve k x i))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_continuous_density_moment_approximation

[theorem declaration](../../ConjectureD/Quadrature/AtomApproximation.lean#L18)

```lean
∀ (k : ℕ) {a b x ε : ℝ},
  Membership.mem.{0, 0} (Set.Ioo.{0} a b) x →
    LT.lt.{0} 0 ε →
      ∃ (f : ℝ → ℝ),
        Continuous.{0, 0} f ∧
          (∀ (t : ℝ), LE.le.{0} 0 (f t)) ∧
            Eq.{1} (∫ (t : ℝ) in a..b, f t) 1 ∧
              LT.lt.{0}
                (Norm.norm.{0}
                  (HSub.hSub.{0, 0, 0}
                    (fun (i : Fin k) =>
                      ∫ (t : ℝ) in a..b,
                        HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} t (HAdd.hAdd.{0, 0, 0} (↑i) 1))
                          (f t))
                    (ConjectureD.Quadrature.momentCurve k x)))
                ε
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_continuous_positive_density_family

[theorem declaration](../../ConjectureD/Quadrature/DensityFamily.lean#L62)

```lean
∀ {P : Type u_1} [inst : TopologicalSpace.{u_1} P] [CompactSpace.{u_1} P] [T2Space.{u_1} P]
  {a b : ℝ},
  LT.lt.{0} a b →
    ∀ (n : ℕ) (target : P → Fin n → ℝ),
      Continuous.{u_1, 0} target →
        (∀ (p : P),
            ∃ (f : ℝ → ℝ),
              ContinuousOn.{0, 0} f (Set.Icc.{0} a b) ∧
                (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (f x)) ∧
                  Eq.{1} (ConjectureD.Quadrature.densityMoments a b n f) (target p)) →
          ∃ (density : P → ℝ → ℝ),
            ContinuousOn.{u_1, 0} (Function.uncurry.{u_1, 0, 1} density)
                (SProd.sprod.{u_1, 0, u_1} Set.univ.{u_1} (Set.Icc.{0} a b)) ∧
              (∀ (p : P) (x : ℝ),
                  Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (density p x)) ∧
                ∀ (p : P),
                  Eq.{1} (ConjectureD.Quadrature.densityMoments a b n (density p)) (target p)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_eq_center_of_error_le

[theorem declaration](../../ConjectureD/Quadrature/FixedPoint.lean#L18)

```lean
∀ {V : Type u_1} [inst : NormedAddCommGroup.{u_1} V] [inst_1 : NormedSpace.{0, u_1} ℝ V]
  [FiniteDimensional.{0, u_1} ℝ V] (a : V) {r : ℝ},
  LE.le.{0} 0 r →
    ∀ (Q : ContinuousMap.{u_1, u_1} (↑(Metric.closedBall.{u_1} a r)) V),
      (∀ (z : ↑(Metric.closedBall.{u_1} a r)),
          LE.le.{0} (Norm.norm.{u_1} (HSub.hSub.{u_1, u_1, u_1} (Q z) ↑z)) r) →
        ∃ (z : ↑(Metric.closedBall.{u_1} a r)), Eq.{u_1 + 1} (Q z) a
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_eq_center_of_variation_error

[theorem declaration](../../ConjectureD/Quadrature/VariationBall.lean#L84)

```lean
∀ {k : ℕ} (a b : ℝ) (center : ConjectureD.Quadrature.MomentVector k) {ρ : ℝ},
  LE.le.{0} 0 ρ →
    ∀
      (Q :
        ContinuousMap.{0, 0}
          (↑(Set.image.{0, 0}
              (fun (w : ConjectureD.Quadrature.MomentVector k) => HAdd.hAdd.{0, 0, 0} center w)
              (ConjectureD.Quadrature.variationReserveBall k a b ρ)))
          (ConjectureD.Quadrature.MomentVector k)),
      (∀
          (z :
            ↑(Set.image.{0, 0}
                (fun (w : ConjectureD.Quadrature.MomentVector k) => HAdd.hAdd.{0, 0, 0} center w)
                (ConjectureD.Quadrature.variationReserveBall k a b ρ))),
          Membership.mem.{0, 0} (ConjectureD.Quadrature.variationReserveBall k a b ρ)
            (HSub.hSub.{0, 0, 0} (Q z) ↑z)) →
        ∃ (z :
          ↑(Set.image.{0, 0}
              (fun (w : ConjectureD.Quadrature.MomentVector k) => HAdd.hAdd.{0, 0, 0} center w)
              (ConjectureD.Quadrature.variationReserveBall k a b ρ))),
          Eq.{1} (Q z) center
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_finite_continuous_partition

[theorem declaration](../../ConjectureD/Quadrature/DensityFamily.lean#L32)

```lean
∀ {P : Type u_1} [inst : TopologicalSpace.{u_1} P] [CompactSpace.{u_1} P] [T2Space.{u_1} P]
  (U : P → Set.{u_1} P),
  (∀ (p : P), IsOpen.{u_1} (U p)) →
    (∀ (p : P), Membership.mem.{u_1, u_1} (U p) p) →
      ∃ (n : ℕ) (index : Fin n → P) (weight : Fin n → ContinuousMap.{u_1, 0} P ℝ),
        (∀ (i : Fin n) (p : P), LE.le.{0} 0 ((weight i) p)) ∧
          (∀ (p : P), Eq.{1} (∑ i : Fin n, (weight i) p) 1) ∧
            ∀ (i : Fin n) (p : P),
              Ne.{1} ((weight i) p) 0 → Membership.mem.{u_1, u_1} (U (index i)) p
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_momentCombination_of_mem

[theorem declaration](../../ConjectureD/Quadrature/MomentCompact.lean#L42)

```lean
∀ {k : ℕ} {a b : ℝ} {x : ConjectureD.Quadrature.MomentVector k},
  Membership.mem.{0, 0} (ConjectureD.Quadrature.momentBody k a b) x →
    ∃ (n : ℕ) (_ : LE.le.{0} n (HAdd.hAdd.{0, 0, 0} k 1)) (p :
      Prod.{0, 0} (Convexity.StdSimplex.{0, 0} ℝ (Fin n)) (Fin n → ↑(Set.Icc.{0} a b))),
      Eq.{1} (ConjectureD.Quadrature.momentCombination k a b n p) x
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_positiveDensity_of_mem_interior

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L187)

```lean
∀ {k : ℕ} {a b : ℝ},
  LT.lt.{0} a b →
    ∀ {z : ConjectureD.Quadrature.MomentVector k},
      Membership.mem.{0, 0} (interior.{0} (ConjectureD.Quadrature.momentBody k a b)) z →
        ∃ (f : ℝ → ℝ),
          ContinuousOn.{0, 0} f (Set.Icc.{0} a b) ∧
            (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (f x)) ∧
              Eq.{1} (∫ (x : ℝ) in a..b, f x) 1 ∧
                Eq.{1} (ConjectureD.Quadrature.nonconstantDensityMoments k a b f) z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_positiveDensity_with_all_moments

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L196)

```lean
∀ {k : ℕ} {a b : ℝ},
  LT.lt.{0} a b →
    ∀ {z : ConjectureD.Quadrature.MomentVector k},
      Membership.mem.{0, 0} (interior.{0} (ConjectureD.Quadrature.momentBody k a b)) z →
        ∃ (f : ℝ → ℝ),
          ContinuousOn.{0, 0} f (Set.Icc.{0} a b) ∧
            (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (f x)) ∧
              Eq.{1} (ConjectureD.Quadrature.densityMoments a b (HAdd.hAdd.{0, 0, 0} k 1) f)
                (ConjectureD.Quadrature.probabilityMomentVector z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_positive_density_family_of_mem_interior

[theorem declaration](../../ConjectureD/Quadrature/DensityFamily.lean#L138)

```lean
∀ {P : Type u_1} [inst : TopologicalSpace.{u_1} P] [CompactSpace.{u_1} P] [T2Space.{u_1} P] {k : ℕ}
  {a b : ℝ},
  LT.lt.{0} a b →
    ∀ (target : P → ConjectureD.Quadrature.MomentVector k),
      Continuous.{u_1, 0} target →
        (∀ (p : P),
            Membership.mem.{0, 0} (interior.{0} (ConjectureD.Quadrature.momentBody k a b))
              (target p)) →
          ∃ (density : P → ℝ → ℝ),
            ContinuousOn.{u_1, 0} (Function.uncurry.{u_1, 0, 1} density)
                (SProd.sprod.{u_1, 0, u_1} Set.univ.{u_1} (Set.Icc.{0} a b)) ∧
              (∀ (p : P) (x : ℝ),
                  Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (density p x)) ∧
                ∀ (p : P),
                  Eq.{1}
                    (ConjectureD.Quadrature.densityMoments a b (HAdd.hAdd.{0, 0, 0} k 1)
                      (density p))
                    (ConjectureD.Quadrature.probabilityMomentVector (target p))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_unit_nodes_of_continuous_family

[theorem declaration](../../ConjectureD/Quadrature/MomentMatching.lean#L55)

```lean
∀ {k N : ℕ},
  LT.lt.{0} 0 N →
    ∀ (a b : ℝ) (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ),
      Eq.{1} (L 1) ↑N →
        ∀ {ρ : ℝ},
          LE.le.{0} 0 ρ →
            ∀
              (node :
                ↑(Set.image.{0, 0}
                      (fun (w : Fin k → ℝ) =>
                        HAdd.hAdd.{0, 0, 0}
                          (fun (i : Fin k) =>
                            HDiv.hDiv.{0, 0, 0}
                              (L
                                (HPow.hPow.{0, 0, 0} Polynomial.X.{0} (HAdd.hAdd.{0, 0, 0} (↑i) 1)))
                              ↑N)
                          w)
                      (ConjectureD.Quadrature.variationReserveBall k a b ρ)) →
                  Fin N → ℝ),
              Continuous.{0, 0} node →
                (∀
                    (z :
                      ↑(Set.image.{0, 0}
                          (fun (w : Fin k → ℝ) =>
                            HAdd.hAdd.{0, 0, 0}
                              (fun (i : Fin k) =>
                                HDiv.hDiv.{0, 0, 0}
                                  (L
                                    (HPow.hPow.{0, 0, 0} Polynomial.X.{0}
                                      (HAdd.hAdd.{0, 0, 0} (↑i) 1)))
                                  ↑N)
                              w)
                          (ConjectureD.Quadrature.variationReserveBall k a b ρ)))
                    (j : Fin N), Membership.mem.{0, 0} (Set.Icc.{0} a b) (node z j)) →
                  (∀
                      (z :
                        ↑(Set.image.{0, 0}
                            (fun (w : Fin k → ℝ) =>
                              HAdd.hAdd.{0, 0, 0}
                                (fun (i : Fin k) =>
                                  HDiv.hDiv.{0, 0, 0}
                                    (L
                                      (HPow.hPow.{0, 0, 0} Polynomial.X.{0}
                                        (HAdd.hAdd.{0, 0, 0} (↑i) 1)))
                                    ↑N)
                                w)
                            (ConjectureD.Quadrature.variationReserveBall k a b ρ))),
                      Membership.mem.{0, 0} (ConjectureD.Quadrature.variationReserveBall k a b ρ)
                        (HSub.hSub.{0, 0, 0} (ConjectureD.Quadrature.unitNodeMoment k (node z))
                          ↑z)) →
                    ∃ (x : Fin N → ℝ),
                      (∀ (j : Fin N), Membership.mem.{0, 0} (Set.Icc.{0} a b) (x j)) ∧
                        ∀ (p : Polynomial.{0} ℝ),
                          LE.le.{0} (Polynomial.natDegree.{0} p) k →
                            Eq.{1} (∑ j : Fin N, Polynomial.eval.{0} (x j) p) (L p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_unit_nodes_of_signed_density_lower_bound

[theorem declaration](../../ConjectureD/Quadrature/PolynomialBound.lean#L248)

```lean
∀ {a b A B : ℝ} {k N : ℕ},
  LE.le.{0} 0 a →
    LT.lt.{0} a b →
      LE.le.{0} 0 A →
        ∀ (f : ℝ → ℝ),
          IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a b →
            (∀ (x : ℝ),
                Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                  LE.le.{0}
                    (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} x 2)) B)
                    (f x)) →
              LT.lt.{0} 0 N →
                Eq.{1} (∫ (x : ℝ) in a..b, f x) ↑N →
                  LT.lt.{0} (1 / 2)
                      (HDiv.hDiv.{0, 0, 0}
                        (HMul.hMul.{0, 0, 0}
                          (HSub.hSub.{0, 0, 0}
                            (HDiv.hDiv.{0, 0, 0}
                              (HMul.hMul.{0, 0, 0} A
                                (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a) 2))
                              (HMul.hMul.{0, 0, 0} 8192
                                (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
                            B)
                          (HSub.hSub.{0, 0, 0} b a))
                        (HMul.hMul.{0, 0, 0} 64
                          (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6))) →
                    ∃ (node : Fin N → ℝ),
                      (∀ (j : Fin N), Membership.mem.{0, 0} (Set.Icc.{0} a b) (node j)) ∧
                        ∀ (p : Polynomial.{0} ℝ),
                          LE.le.{0} (Polynomial.natDegree.{0} p) k →
                            Eq.{1} (∑ j : Fin N, Polynomial.eval.{0} (node j) p)
                              (∫ (x : ℝ) in a..b,
                                HMul.hMul.{0, 0, 0} (Polynomial.eval.{0} x p) (f x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.exists_unit_nodes_of_variation_reserve

[theorem declaration](../../ConjectureD/Quadrature/UnitNodes.lean#L98)

```lean
∀ {k N : ℕ} {a b β : ℝ},
  LT.lt.{0} a b →
    LT.lt.{0} 0 N →
      LT.lt.{0} (1 / 2) β →
        ∀ (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ),
          Eq.{1} (L 1) ↑N →
            (∀ (p : Polynomial.{0} ℝ),
                LE.le.{0} (Polynomial.natDegree.{0} p) k →
                  (∀ (x : ℝ),
                      Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                        LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
                    LE.le.{0}
                      (HMul.hMul.{0, 0, 0} β
                        (eVariationOn.{0, 0} (fun (x : ℝ) => Polynomial.eval.{0} x p)
                            (Set.Icc.{0} a b)).toReal)
                      (L p)) →
              ∃ (node : Fin N → ℝ),
                (∀ (j : Fin N), Membership.mem.{0, 0} (Set.Icc.{0} a b) (node j)) ∧
                  ∀ (p : Polynomial.{0} ℝ),
                    LE.le.{0} (Polynomial.natDegree.{0} p) k →
                      Eq.{1} (∑ j : Fin N, Polynomial.eval.{0} (node j) p) (L p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.integral_coordinatePolynomial_mul_density

[theorem declaration](../../ConjectureD/Quadrature/UnitNodes.lean#L32)

```lean
∀ {k : ℕ} {a b : ℝ},
  LE.le.{0} a b →
    ∀ (u : ConjectureD.Quadrature.MomentVector k) {ρ : ℝ → ℝ},
      ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b) →
        Eq.{1}
          (∫ (x : ℝ) in a..b,
            HMul.hMul.{0, 0, 0}
              (Polynomial.eval.{0} x (ConjectureD.Quadrature.coordinatePolynomial u)) (ρ x))
          (∑ i : Fin k,
            HMul.hMul.{0, 0, 0} (u i)
              (∫ (x : ℝ) in a..b,
                HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} x (HAdd.hAdd.{0, 0, 0} (↑i) 1)) (ρ x)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.integral_quantile

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L282)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1) (f : ℝ → ℝ),
  Eq.{1} (∫ (t : ℝ) in 0..1, f (ConjectureD.Quadrature.quantile hab hρ hpos hmass t))
    (∫ (x : ℝ) in a..b, HMul.hMul.{0, 0, 0} (f x) (ρ x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.intervalIntegrable_comp_quantile

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L271)

```lean
∀ {ρ f : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1),
  ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
    IntervalIntegrable.{0} (fun (t : ℝ) => f (ConjectureD.Quadrature.quantile hab hρ hpos hmass t))
      MeasureTheory.MeasureSpace.volume.{0} 0 1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.intervalIntegrable_mul_density

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L277)

```lean
∀ {ρ f : ℝ → ℝ} {a b : ℝ},
  LE.le.{0} a b →
    ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b) →
      ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
        IntervalIntegrable.{0} (fun (x : ℝ) => HMul.hMul.{0, 0, 0} (f x) (ρ x))
          MeasureTheory.MeasureSpace.volume.{0} a b
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.isClosed_momentBody

[theorem declaration](../../ConjectureD/Quadrature/MomentCompact.lean#L106)

```lean
∀ (k : ℕ) (a b : ℝ), IsClosed.{0} (ConjectureD.Quadrature.momentBody k a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.isClosed_variationReserveBall

[theorem declaration](../../ConjectureD/Quadrature/VariationBall.lean#L41)

```lean
∀ (k : ℕ) (a b ρ : ℝ), IsClosed.{0} (ConjectureD.Quadrature.variationReserveBall k a b ρ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.isCompact_momentBody

[theorem declaration](../../ConjectureD/Quadrature/MomentCompact.lean#L99)

```lean
∀ (k : ℕ) (a b : ℝ), IsCompact.{0} (ConjectureD.Quadrature.momentBody k a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.isCompact_variationReserveBall

[theorem declaration](../../ConjectureD/Quadrature/VariationBall.lean#L66)

```lean
∀ (k : ℕ) (a b ρ : ℝ), IsCompact.{0} (ConjectureD.Quadrature.variationReserveBall k a b ρ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.isOpen_positiveDensityMomentSet

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L99)

```lean
∀ (k : ℕ) {a b : ℝ},
  LT.lt.{0} a b → IsOpen.{0} (ConjectureD.Quadrature.positiveDensityMomentSet k a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.linearMap_apply_eq_sum

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L80)

```lean
∀ {k : ℕ} (f : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (ConjectureD.Quadrature.MomentVector k) ℝ)
  (x : ConjectureD.Quadrature.MomentVector k),
  Eq.{1} (f x) (∑ i : Fin k, HMul.hMul.{0, 0, 0} (f (Pi.single.{0, 0} i 1)) (x i))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.linearMap_coordinatePolynomial

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L30)

```lean
∀ {k : ℕ} (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ)
  (u : ConjectureD.Quadrature.MomentVector k),
  Eq.{1} (L (ConjectureD.Quadrature.coordinatePolynomial u))
    (∑ i : Fin k,
      HMul.hMul.{0, 0, 0} (u i)
        (L (HPow.hPow.{0, 0, 0} Polynomial.X.{0} (HAdd.hAdd.{0, 0, 0} (↑i) 1))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.linearMap_eq_zero_of_constant_on_momentCurve

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L88)

```lean
∀ {k : ℕ} {a b c : ℝ},
  LT.lt.{0} a b →
    ∀ (f : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (ConjectureD.Quadrature.MomentVector k) ℝ),
      (∀ (x : ℝ),
          Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
            Eq.{1} (f (ConjectureD.Quadrature.momentCurve k x)) c) →
        Eq.{1} f 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.linearMap_polynomial_C

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L24)

```lean
∀ (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ) (c : ℝ),
  Eq.{1} (L (Polynomial.C.{0} c)) (HMul.hMul.{0, 0, 0} c (L 1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.linearMap_polynomial_eq_of_monomial

[theorem declaration](../../ConjectureD/Quadrature/MomentMatching.lean#L22)

```lean
∀ {k : ℕ} (L M : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ),
  (∀ (j : ℕ),
      LE.le.{0} j k →
        Eq.{1} (L (HPow.hPow.{0, 0, 0} Polynomial.X.{0} j))
          (M (HPow.hPow.{0, 0, 0} Polynomial.X.{0} j))) →
    ∀ (p : Polynomial.{0} ℝ), LE.le.{0} (Polynomial.natDegree.{0} p) k → Eq.{1} (L p) (M p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.mem_interior_momentBody_of_variation_reserve

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L156)

```lean
∀ {k : ℕ} {a b β r : ℝ},
  LT.lt.{0} a b →
    ∀ (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ),
      LT.lt.{0} 0 (L 1) →
        LT.lt.{0} r β →
          (∀ (p : Polynomial.{0} ℝ),
              LE.le.{0} (Polynomial.natDegree.{0} p) k →
                (∀ (x : ℝ),
                    Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                      LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
                  LE.le.{0}
                    (HMul.hMul.{0, 0, 0} β
                      (eVariationOn.{0, 0} (fun (x : ℝ) => Polynomial.eval.{0} x p)
                          (Set.Icc.{0} a b)).toReal)
                    (L p)) →
            ∀ (z : ConjectureD.Quadrature.MomentVector k),
              (∀ (u : ConjectureD.Quadrature.MomentVector k),
                  LE.le.{0}
                    (abs.{0}
                      (∑ i : Fin k,
                        HMul.hMul.{0, 0, 0} (u i)
                          (HSub.hSub.{0, 0, 0} (z i)
                            (ConjectureD.Quadrature.normalizedMomentVector L i))))
                    (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} r (L 1))
                      (eVariationOn.{0, 0}
                          (fun (x : ℝ) =>
                            Polynomial.eval.{0} x (ConjectureD.Quadrature.coordinatePolynomial u))
                          (Set.Icc.{0} a b)).toReal)) →
                Membership.mem.{0, 0} (interior.{0} (ConjectureD.Quadrature.momentBody k a b)) z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.mem_interior_of_functional_margin

[theorem declaration](../../ConjectureD/Quadrature/MomentInterior.lean#L18)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E]
  {s : Set.{u_1} E} {x : E},
  Convex.{0, u_1} ℝ s →
    Set.Nonempty.{u_1} (interior.{u_1} s) →
      (∀ (f : StrongDual.{0, u_1} ℝ E),
          Ne.{u_1 + 1} f 0 → ∃ (y : E), Membership.mem.{u_1, u_1} s y ∧ LT.lt.{0} (f x) (f y)) →
        Membership.mem.{u_1, u_1} (interior.{u_1} s) x
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.mem_interior_of_functional_margin_of_le

[theorem declaration](../../ConjectureD/Quadrature/MomentInterior.lean#L30)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E]
  {s : Set.{u_1} E} {a x : E} {margin : StrongDual.{0, u_1} ℝ E → ℝ},
  Convex.{0, u_1} ℝ s →
    Set.Nonempty.{u_1} (interior.{u_1} s) →
      (∀ (f : StrongDual.{0, u_1} ℝ E),
          Ne.{u_1 + 1} f 0 →
            ∃ (y : E),
              Membership.mem.{u_1, u_1} s y ∧
                LT.lt.{0} (HAdd.hAdd.{0, 0, 0} (f a) (margin f)) (f y)) →
        (∀ (f : StrongDual.{0, u_1} ℝ E),
            Ne.{u_1 + 1} f 0 → LE.le.{0} (f (HSub.hSub.{u_1, u_1, u_1} x a)) (margin f)) →
          Membership.mem.{u_1, u_1} (interior.{u_1} s) x
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.mem_positiveDensityMomentSet_of_mem_interior

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L175)

```lean
∀ {k : ℕ} {a b : ℝ},
  LT.lt.{0} a b →
    ∀ {z : ConjectureD.Quadrature.MomentVector k},
      Membership.mem.{0, 0} (interior.{0} (ConjectureD.Quadrature.momentBody k a b)) z →
        Membership.mem.{0, 0} (ConjectureD.Quadrature.positiveDensityMomentSet k a b) z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.midpointQuantileNode

[definition declaration](../../ConjectureD/Quadrature/UnitNodes.lean#L48)

```lean
{N : ℕ} →
  {a b : ℝ} →
    {ρ : ℝ → ℝ} →
      LE.le.{0} a b →
        ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b) →
          (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x)) →
            Eq.{1} (∫ (x : ℝ) in a..b, ρ x) 1 → Fin N → ℝ
```

Definition:

```lean
fun {N : ℕ} {a b : ℝ} {ρ : ℝ → ℝ} (hab : LE.le.{0} a b)
    (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
    (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
    (hmass : Eq.{1} (∫ (x : ℝ) in a..b, ρ x) 1) (j : Fin N) =>
  ConjectureD.Quadrature.quantile hab hρ hpos hmass
    (HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑↑j) (1 / 2)) ↑N)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.midpointQuantileNode_continuous

[theorem declaration](../../ConjectureD/Quadrature/UnitNodes.lean#L60)

```lean
∀ {P : Type u_1} [inst : TopologicalSpace.{u_1} P] [CompactSpace.{u_1} P] [T2Space.{u_1} P] {N : ℕ}
  {a b : ℝ} {ρ : P → ℝ → ℝ} (hab : LE.le.{0} a b)
  (hρ :
    ContinuousOn.{u_1, 0} (Function.uncurry.{u_1, 0, 1} ρ)
      (SProd.sprod.{u_1, 0, u_1} Set.univ.{u_1} (Set.Icc.{0} a b)))
  (hpos : ∀ (p : P) (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ p x))
  (hmass : ∀ (p : P), Eq.{1} (∫ (x : ℝ) in a..b, ρ p x) 1),
  Continuous.{u_1, 0} fun (p : P) =>
    ConjectureD.Quadrature.midpointQuantileNode hab
      (ConjectureD.Quadrature.density_slice_continuousOn.{u_1} hρ p) (hpos p) (hmass p)
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.midpointQuantileNode_error

[theorem declaration](../../ConjectureD/Quadrature/UnitNodes.lean#L77)

```lean
∀ {k N : ℕ},
  LT.lt.{0} 0 N →
    ∀ {a b : ℝ} {ρ : ℝ → ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
      (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
      (hmass : Eq.{1} (∫ (x : ℝ) in a..b, ρ x) 1) (z : ConjectureD.Quadrature.MomentVector k),
      (∀ (i : Fin k),
          Eq.{1}
            (∫ (x : ℝ) in a..b,
              HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} x (HAdd.hAdd.{0, 0, 0} (↑i) 1)) (ρ x))
            (z i)) →
        Membership.mem.{0, 0}
          (ConjectureD.Quadrature.variationReserveBall k a b
            (HDiv.hDiv.{0, 0, 0} 1 (HMul.hMul.{0, 0, 0} 2 ↑N)))
          (HSub.hSub.{0, 0, 0}
            (ConjectureD.Quadrature.unitNodeMoment k
              (ConjectureD.Quadrature.midpointQuantileNode hab hρ hpos hmass))
            z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.midpointQuantileNode_mem

[theorem declaration](../../ConjectureD/Quadrature/UnitNodes.lean#L54)

```lean
∀ {N : ℕ} {a b : ℝ} {ρ : ℝ → ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (x : ℝ) in a..b, ρ x) 1) (j : Fin N),
  Membership.mem.{0, 0} (Set.Icc.{0} a b)
    (ConjectureD.Quadrature.midpointQuantileNode hab hρ hpos hmass j)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.midpoint_integral_error_le_half_variation

[theorem declaration](../../ConjectureD/Quadrature/Midpoint.lean#L38)

```lean
∀ {f : ℝ → ℝ} {a b : ℝ},
  LE.le.{0} a b →
    ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
      BoundedVariationOn.{0, 0} f (Set.Icc.{0} a b) →
        LE.le.{0}
          (abs.{0}
            (HSub.hSub.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a)
                (f (HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} a b) 2)))
              (∫ (x : ℝ) in a..b, f x)))
          (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a) 2)
            (eVariationOn.{0, 0} f (Set.Icc.{0} a b)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentBody

[definition declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L28)

```lean
(k : ℕ) → ℝ → ℝ → Set.{0} (ConjectureD.Quadrature.MomentVector k)
```

Definition:

```lean
fun (k : ℕ) (a b : ℝ) =>
  (convexHull.{0, 0} ℝ) (Set.image.{0, 0} (ConjectureD.Quadrature.momentCurve k) (Set.Icc.{0} a b))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentBody_eq_iUnion_range_momentCombination

[theorem declaration](../../ConjectureD/Quadrature/MomentCompact.lean#L86)

```lean
∀ (k : ℕ) (a b : ℝ),
  Eq.{1} (ConjectureD.Quadrature.momentBody k a b)
    (⋃ (n : Fin (HAdd.hAdd.{0, 0, 0} k 2)),
      Set.range.{0, 1} (ConjectureD.Quadrature.momentCombination k a b ↑n))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentBody_interior_nonempty

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L126)

```lean
∀ (k : ℕ) {a b : ℝ},
  LT.lt.{0} a b → Set.Nonempty.{0} (interior.{0} (ConjectureD.Quadrature.momentBody k a b))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentBody_subset_closure_positiveDensityMomentSet

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L166)

```lean
∀ (k : ℕ) {a b : ℝ},
  LT.lt.{0} a b →
    ConjectureD.Quadrature.momentBody k a b ⊆
      closure.{0} (ConjectureD.Quadrature.positiveDensityMomentSet k a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentCombination

[definition declaration](../../ConjectureD/Quadrature/MomentCompact.lean#L18)

```lean
(k : ℕ) →
  (a b : ℝ) →
    (n : ℕ) →
      Prod.{0, 0} (Convexity.StdSimplex.{0, 0} ℝ (Fin n)) (Fin n → ↑(Set.Icc.{0} a b)) →
        ConjectureD.Quadrature.MomentVector k
```

Definition:

```lean
fun (k : ℕ) (a b : ℝ) (n : ℕ)
    (p : Prod.{0, 0} (Convexity.StdSimplex.{0, 0} ℝ (Fin n)) (Fin n → ↑(Set.Icc.{0} a b))) =>
  ∑ i : Fin n,
    HSMul.hSMul.{0, 0, 0} ((Convexity.StdSimplex.weights.{0, 0} p.1) i)
      (ConjectureD.Quadrature.momentCurve k ↑(p.2 i))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentCombination_mem_momentBody

[theorem declaration](../../ConjectureD/Quadrature/MomentCompact.lean#L32)

```lean
∀ (k : ℕ) (a b : ℝ) (n : ℕ)
  (p : Prod.{0, 0} (Convexity.StdSimplex.{0, 0} ℝ (Fin n)) (Fin n → ↑(Set.Icc.{0} a b))),
  Membership.mem.{0, 0} (ConjectureD.Quadrature.momentBody k a b)
    (ConjectureD.Quadrature.momentCombination k a b n p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentCurve

[definition declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L25)

```lean
(k : ℕ) → ℝ → ConjectureD.Quadrature.MomentVector k
```

Definition:

```lean
fun (k : ℕ) (x : ℝ) (i : Fin k) => HPow.hPow.{0, 0, 0} x (HAdd.hAdd.{0, 0, 0} (↑i) 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentCurve_mem_closure_positiveDensityMomentSet

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L145)

```lean
∀ (k : ℕ) {a b : ℝ},
  LT.lt.{0} a b →
    ∀ {x : ℝ},
      Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
        Membership.mem.{0, 0} (closure.{0} (ConjectureD.Quadrature.positiveDensityMomentSet k a b))
          (ConjectureD.Quadrature.momentCurve k x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentGram

[definition declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L47)

```lean
ℝ → ℝ → (n : ℕ) → LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Fin n → ℝ) (Fin n → ℝ)
```

Definition:

```lean
fun (a b : ℝ) (n : ℕ) =>
  LinearMap.mk.{0, 0, 0, 0}
    (AddHom.mk.{0, 0}
      (fun (v : Fin n → ℝ) (i : Fin n) =>
        ∫ (x : ℝ) in a..b,
          HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} x ↑i)
            (Polynomial.eval.{0} x ((Polynomial.ofFn.{0} n) v)))
      (ConjectureD.Quadrature.momentGram._proof_1 a b n))
    (ConjectureD.Quadrature.momentGram._proof_2 a b n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentGramEquiv

[definition declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L102)

```lean
{a b : ℝ} →
  LT.lt.{0} a b → (n : ℕ) → LinearEquiv.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Fin n → ℝ) (Fin n → ℝ)
```

Definition:

```lean
fun {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) =>
  LinearEquiv.ofBijective.{0, 0, 0, 0} (ConjectureD.Quadrature.momentGram a b n)
    (ConjectureD.Quadrature.momentGramEquiv._proof_1 hab n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentGram_injective

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L87)

```lean
∀ {a b : ℝ},
  LT.lt.{0} a b → ∀ (n : ℕ), Function.Injective.{1, 1} ⇑(ConjectureD.Quadrature.momentGram a b n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.momentGram_quadratic

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L65)

```lean
∀ (a b : ℝ) {n : ℕ} (v : Fin n → ℝ),
  Eq.{1} (∑ i : Fin n, HMul.hMul.{0, 0, 0} (v i) ((ConjectureD.Quadrature.momentGram a b n) v i))
    (∫ (x : ℝ) in a..b, HPow.hPow.{0, 0, 0} (Polynomial.eval.{0} x ((Polynomial.ofFn.{0} n) v)) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.monotone_transport_midpoint_error

[theorem declaration](../../ConjectureD/Quadrature/Midpoint.lean#L151)

```lean
∀ {f q : ℝ → ℝ} {a b : ℝ} {n : ℕ},
  LT.lt.{0} 0 n →
    ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
      BoundedVariationOn.{0, 0} f (Set.Icc.{0} a b) →
        ContinuousOn.{0, 0} q (Set.Icc.{0} 0 1) →
          MonotoneOn.{0, 0} q (Set.Icc.{0} 0 1) →
            Set.MapsTo.{0, 0} q (Set.Icc.{0} 0 1) (Set.Icc.{0} a b) →
              LE.le.{0}
                (abs.{0}
                  (HSub.hSub.{0, 0, 0}
                    (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 ↑n)
                      (∑ i ∈ Finset.range n,
                        f (q (HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑i) (1 / 2)) ↑n))))
                    (∫ (x : ℝ) in 0..1, f (q x))))
                (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 (HMul.hMul.{0, 0, 0} 2 ↑n))
                  (eVariationOn.{0, 0} f (Set.Icc.{0} a b)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.natDegree_coordinatePolynomial_le

[theorem declaration](../../ConjectureD/Quadrature/MomentCurve.lean#L61)

```lean
∀ {k : ℕ} (u : ConjectureD.Quadrature.MomentVector k),
  LE.le.{0} (Polynomial.natDegree.{0} (ConjectureD.Quadrature.coordinatePolynomial u)) k
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.neg_mem_variationReserveBall_iff

[theorem declaration](../../ConjectureD/Quadrature/VariationBall.lean#L31)

```lean
∀ {k : ℕ} {a b ρ : ℝ} {w : ConjectureD.Quadrature.MomentVector k},
  Membership.mem.{0, 0} (ConjectureD.Quadrature.variationReserveBall k a b ρ) (Neg.neg.{0} w) ↔
    Membership.mem.{0, 0} (ConjectureD.Quadrature.variationReserveBall k a b ρ) w
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.nonconstantDensityMoments

[definition declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L21)

```lean
(k : ℕ) → ℝ → ℝ → (ℝ → ℝ) → ConjectureD.Quadrature.MomentVector k
```

Definition:

```lean
fun (k : ℕ) (a b : ℝ) (f : ℝ → ℝ) (i : Fin k) =>
  ∫ (x : ℝ) in a..b, HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} x (HAdd.hAdd.{0, 0, 0} (↑i) 1)) (f x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.nonconstantDensityMoments_add

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L31)

```lean
∀ {k : ℕ} {a b : ℝ},
  LE.le.{0} a b →
    ∀ {f g : ℝ → ℝ},
      ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
        ContinuousOn.{0, 0} g (Set.Icc.{0} a b) →
          Eq.{1}
            (ConjectureD.Quadrature.nonconstantDensityMoments k a b fun (x : ℝ) =>
              HAdd.hAdd.{0, 0, 0} (f x) (g x))
            (HAdd.hAdd.{0, 0, 0} (ConjectureD.Quadrature.nonconstantDensityMoments k a b f)
              (ConjectureD.Quadrature.nonconstantDensityMoments k a b g))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.nonconstantDensityMoments_smul

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L42)

```lean
∀ (k : ℕ) (a b c : ℝ) (f : ℝ → ℝ),
  Eq.{1}
    (ConjectureD.Quadrature.nonconstantDensityMoments k a b fun (x : ℝ) =>
      HMul.hMul.{0, 0, 0} c (f x))
    (HSMul.hSMul.{0, 0, 0} c (ConjectureD.Quadrature.nonconstantDensityMoments k a b f))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.nonnegative_densityMoments_mem_closure

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L123)

```lean
∀ {k : ℕ} {a b : ℝ},
  LT.lt.{0} a b →
    ∀ {f : ℝ → ℝ},
      ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
        (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LE.le.{0} 0 (f x)) →
          Eq.{1} (∫ (x : ℝ) in a..b, f x) 1 →
            Membership.mem.{0, 0}
              (closure.{0} (ConjectureD.Quadrature.positiveDensityMomentSet k a b))
              (ConjectureD.Quadrature.nonconstantDensityMoments k a b f)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.norm_densityResponse_apply_le

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L139)

```lean
∀ {a b : ℝ} (hab : LT.lt.{0} a b) (n : ℕ) (w : Fin n → ℝ) (x : ↑(Set.Icc.{0} a b)),
  LE.le.{0} (Norm.norm.{0} (((ConjectureD.Quadrature.densityResponse hab n) w) x))
    (HMul.hMul.{0, 0, 0} (Norm.norm.{0} (ConjectureD.Quadrature.densityResponse hab n))
      (Norm.norm.{0} w))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.normalizedMomentVector

[definition declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L20)

```lean
{k : ℕ} →
  LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ →
    ConjectureD.Quadrature.MomentVector k
```

Definition:

```lean
fun {k : ℕ} (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ) (i : Fin k) =>
  HDiv.hDiv.{0, 0, 0} (L (HPow.hPow.{0, 0, 0} Polynomial.X.{0} (HAdd.hAdd.{0, 0, 0} (↑i) 1))) (L 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.normalizedMomentVector_dot

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L35)

```lean
∀ {k : ℕ} (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ)
  (u : ConjectureD.Quadrature.MomentVector k),
  Eq.{1}
    (∑ i : Fin k, HMul.hMul.{0, 0, 0} (u i) (ConjectureD.Quadrature.normalizedMomentVector L i))
    (HDiv.hDiv.{0, 0, 0} (L (ConjectureD.Quadrature.coordinatePolynomial u)) (L 1))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.normalizedMomentVector_dot_margin

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L49)

```lean
∀ {k : ℕ} {a b : ℝ},
  LT.lt.{0} a b →
    ∀ (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ),
      (∀ (p : Polynomial.{0} ℝ),
          LE.le.{0} (Polynomial.natDegree.{0} p) k →
            Ne.{1} p 0 →
              (∀ (x : ℝ),
                  Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                    LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
                LT.lt.{0} 0 (L p)) →
        ∀ (u : ConjectureD.Quadrature.MomentVector k),
          Ne.{1} u 0 →
            ∃ (x : ℝ),
              Membership.mem.{0, 0} (Set.Icc.{0} a b) x ∧
                LT.lt.{0}
                  (∑ i : Fin k,
                    HMul.hMul.{0, 0, 0} (u i) (ConjectureD.Quadrature.normalizedMomentVector L i))
                  (∑ i : Fin k,
                    HMul.hMul.{0, 0, 0} (u i) (ConjectureD.Quadrature.momentCurve k x i))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.normalizedMomentVector_dot_margin_of_variation_reserve

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L123)

```lean
∀ {k : ℕ} {a b β r : ℝ},
  LT.lt.{0} a b →
    ∀ (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ),
      LT.lt.{0} 0 (L 1) →
        LT.lt.{0} r β →
          (∀ (p : Polynomial.{0} ℝ),
              LE.le.{0} (Polynomial.natDegree.{0} p) k →
                (∀ (x : ℝ),
                    Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                      LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
                  LE.le.{0}
                    (HMul.hMul.{0, 0, 0} β
                      (eVariationOn.{0, 0} (fun (x : ℝ) => Polynomial.eval.{0} x p)
                          (Set.Icc.{0} a b)).toReal)
                    (L p)) →
            ∀ (u : ConjectureD.Quadrature.MomentVector k),
              Ne.{1} u 0 →
                ∃ (x : ℝ),
                  Membership.mem.{0, 0} (Set.Icc.{0} a b) x ∧
                    LT.lt.{0}
                      (HAdd.hAdd.{0, 0, 0}
                        (∑ i : Fin k,
                          HMul.hMul.{0, 0, 0} (u i)
                            (ConjectureD.Quadrature.normalizedMomentVector L i))
                        (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} r (L 1))
                          (eVariationOn.{0, 0}
                              (fun (x : ℝ) =>
                                Polynomial.eval.{0} x
                                  (ConjectureD.Quadrature.coordinatePolynomial u))
                              (Set.Icc.{0} a b)).toReal))
                      (∑ i : Fin k,
                        HMul.hMul.{0, 0, 0} (u i) (ConjectureD.Quadrature.momentCurve k x i))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.normalizedMomentVector_mem_interior

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L75)

```lean
∀ {k : ℕ} {a b : ℝ},
  LT.lt.{0} a b →
    ∀ (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ),
      (∀ (p : Polynomial.{0} ℝ),
          LE.le.{0} (Polynomial.natDegree.{0} p) k →
            Ne.{1} p 0 →
              (∀ (x : ℝ),
                  Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                    LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
                LT.lt.{0} 0 (L p)) →
        Membership.mem.{0, 0} (interior.{0} (ConjectureD.Quadrature.momentBody k a b))
          (ConjectureD.Quadrature.normalizedMomentVector L)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.ofFn_eval

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L25)

```lean
∀ {n : ℕ} (v : Fin n → ℝ) (x : ℝ),
  Eq.{1} (Polynomial.eval.{0} x ((Polynomial.ofFn.{0} n) v))
    (∑ i : Fin n, HMul.hMul.{0, 0, 0} (v i) (HPow.hPow.{0, 0, 0} x ↑i))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.peak_le_integral_of_lipschitz_bound

[theorem declaration](../../ConjectureD/Quadrature/PolynomialBound.lean#L20)

```lean
∀ {f : ℝ → ℝ} {a b t M R : ℝ},
  LT.lt.{0} a b →
    LE.le.{0} 1 R →
      ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
        (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LE.le.{0} 0 (f x)) →
          Membership.mem.{0, 0} (Set.Icc.{0} a b) t →
            Eq.{1} (f t) M →
              (∀ (x : ℝ),
                  Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                    LE.le.{0} (abs.{0} (HSub.hSub.{0, 0, 0} (f x) (f t)))
                      (HMul.hMul.{0, 0, 0}
                        (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 R) M)
                          (HSub.hSub.{0, 0, 0} b a))
                        (abs.{0} (HSub.hSub.{0, 0, 0} x t)))) →
                LE.le.{0} M
                  (HMul.hMul.{0, 0, 0}
                    (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} 16 R) (HSub.hSub.{0, 0, 0} b a))
                    (∫ (x : ℝ) in a..b, f x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomialDensity

[definition declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L108)

```lean
(a b : ℝ) →
  (n : ℕ) →
    LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Fin n → ℝ)
      (ContinuousMap.{0, 0} ↑(Set.Icc.{0} a b) ℝ)
```

Definition:

```lean
fun (a b : ℝ) (n : ℕ) =>
  LinearMap.mk.{0, 0, 0, 0}
    (AddHom.mk.{0, 0}
      (fun (v : Fin n → ℝ) =>
        ContinuousMap.mk.{0, 0}
          (fun (x : ↑(Set.Icc.{0} a b)) => Polynomial.eval.{0} (↑x) ((Polynomial.ofFn.{0} n) v))
          (ConjectureD.Quadrature.polynomialDensity._proof_3 a b n v))
      (ConjectureD.Quadrature.polynomialDensity._proof_5 a b n))
    (ConjectureD.Quadrature.polynomialDensity._proof_7 a b n)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_boundedVariationOn

[theorem declaration](../../ConjectureD/Quadrature/Variation.lean#L88)

```lean
∀ (p : Polynomial.{0} ℝ) {a b : ℝ},
  LE.le.{0} a b →
    BoundedVariationOn.{0, 0} (fun (x : ℝ) => Polynomial.eval.{0} x p) (Set.Icc.{0} a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_derivative_abs_le_at_one

[theorem declaration](../../ConjectureD/Quadrature/MarkovBound.lean#L20)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ),
  LE.le.{0} (Polynomial.natDegree.{0} p) k →
    ∀ (M : ℝ),
      LE.le.{0} 0 M →
        (∀ (x : ℝ),
            Membership.mem.{0, 0} (Set.Icc.{0} (-1) 1) x →
              LE.le.{0} (abs.{0} (Polynomial.eval.{0} x p)) M) →
          LE.le.{0} (abs.{0} (Polynomial.eval.{0} 1 (Polynomial.derivative.{0} p)))
            (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑k) 2) M)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_derivative_abs_le_degree_succ_cube

[theorem declaration](../../ConjectureD/Quadrature/MarkovBound.lean#L120)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ) {a b M x : ℝ},
  LT.lt.{0} a b →
    LE.le.{0} (Polynomial.natDegree.{0} p) k →
      (∀ (y : ℝ),
          Membership.mem.{0, 0} (Set.Icc.{0} a b) y →
            LE.le.{0} (abs.{0} (Polynomial.eval.{0} y p)) M) →
        Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
          LE.le.{0} (abs.{0} (Polynomial.eval.{0} x (Polynomial.derivative.{0} p)))
            (HDiv.hDiv.{0, 0, 0}
              (HMul.hMul.{0, 0, 0}
                (HMul.hMul.{0, 0, 0} 4 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 3)) M)
              (HSub.hSub.{0, 0, 0} b a))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_derivative_abs_le_interval

[theorem declaration](../../ConjectureD/Quadrature/MarkovBound.lean#L96)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ) {a b M x : ℝ},
  LT.lt.{0} a b →
    LE.le.{0} (Polynomial.natDegree.{0} p) k →
      (∀ (y : ℝ),
          Membership.mem.{0, 0} (Set.Icc.{0} a b) y →
            LE.le.{0} (abs.{0} (Polynomial.eval.{0} y p)) M) →
        Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
          LE.le.{0} (abs.{0} (Polynomial.eval.{0} x (Polynomial.derivative.{0} p)))
            (HDiv.hDiv.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 4 (HPow.hPow.{0, 0, 0} (↑k) 2)) M)
              (HSub.hSub.{0, 0, 0} b a))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_derivative_scaled_le_of_interval_bound

[theorem declaration](../../ConjectureD/Quadrature/MarkovBound.lean#L57)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ) {a b M u v : ℝ},
  LE.le.{0} 0 M →
    LE.le.{0} (Polynomial.natDegree.{0} p) k →
      (∀ (x : ℝ),
          Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
            LE.le.{0} (abs.{0} (Polynomial.eval.{0} x p)) M) →
        Membership.mem.{0, 0} (Set.Icc.{0} a b) u →
          Membership.mem.{0, 0} (Set.Icc.{0} a b) v →
            LE.le.{0}
              (HMul.hMul.{0, 0, 0} (abs.{0} (Polynomial.eval.{0} v (Polynomial.derivative.{0} p)))
                (abs.{0} (HSub.hSub.{0, 0, 0} v u)))
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} 2 (HPow.hPow.{0, 0, 0} (↑k) 2)) M)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_eval_le_integral

[theorem declaration](../../ConjectureD/Quadrature/PolynomialBound.lean#L109)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ) {a b : ℝ},
  LT.lt.{0} a b →
    LE.le.{0} (Polynomial.natDegree.{0} p) k →
      (∀ (x : ℝ),
          Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
        ∀ {x : ℝ},
          Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
            LE.le.{0} (Polynomial.eval.{0} x p)
              (HMul.hMul.{0, 0, 0}
                (HDiv.hDiv.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0} 16 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 3))
                  (HSub.hSub.{0, 0, 0} b a))
                (∫ (y : ℝ) in a..b, Polynomial.eval.{0} y p))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_integral_pos_of_nonnegative

[theorem declaration](../../ConjectureD/Quadrature/PolynomialBound.lean#L79)

```lean
∀ (p : Polynomial.{0} ℝ) {a b : ℝ},
  LT.lt.{0} a b →
    Ne.{1} p 0 →
      (∀ (x : ℝ),
          Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
        LT.lt.{0} 0 (∫ (x : ℝ) in a..b, Polynomial.eval.{0} x p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_monotone_transport_midpoint_error

[theorem declaration](../../ConjectureD/Quadrature/Variation.lean#L94)

```lean
∀ (p : Polynomial.{0} ℝ) {q : ℝ → ℝ} {a b : ℝ} {n : ℕ},
  LT.lt.{0} 0 n →
    LE.le.{0} a b →
      ContinuousOn.{0, 0} q (Set.Icc.{0} 0 1) →
        MonotoneOn.{0, 0} q (Set.Icc.{0} 0 1) →
          Set.MapsTo.{0, 0} q (Set.Icc.{0} 0 1) (Set.Icc.{0} a b) →
            LE.le.{0}
              (abs.{0}
                (HSub.hSub.{0, 0, 0}
                  (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 ↑n)
                    (∑ i ∈ Finset.range n,
                      Polynomial.eval.{0}
                        (q (HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑i) (1 / 2)) ↑n)) p))
                  (∫ (x : ℝ) in 0..1, Polynomial.eval.{0} (q x) p)))
              (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 (HMul.hMul.{0, 0, 0} 2 ↑n))
                (∫ (x : ℝ) in a..b, abs.{0} (Polynomial.eval.{0} x (Polynomial.derivative.{0} p))))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_sq_integral_pos

[theorem declaration](../../ConjectureD/Quadrature/DensityCorrection.lean#L30)

```lean
∀ {a b : ℝ},
  LT.lt.{0} a b →
    ∀ (p : Polynomial.{0} ℝ),
      Ne.{1} p 0 → LT.lt.{0} 0 (∫ (x : ℝ) in a..b, HPow.hPow.{0, 0, 0} (Polynomial.eval.{0} x p) 2)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_sq_mul_integral_lower

[theorem declaration](../../ConjectureD/Quadrature/PolynomialBound.lean#L134)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ) {a b : ℝ},
  LE.le.{0} 0 a →
    LT.lt.{0} a b →
      LE.le.{0} (Polynomial.natDegree.{0} p) k →
        (∀ (x : ℝ),
            Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
          LE.le.{0}
            (HMul.hMul.{0, 0, 0}
              (HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a) 2)
                (HMul.hMul.{0, 0, 0} 8192 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
              (∫ (x : ℝ) in a..b, Polynomial.eval.{0} x p))
            (∫ (x : ℝ) in a..b,
              HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} x 2) (Polynomial.eval.{0} x p))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_variation_le_integral

[theorem declaration](../../ConjectureD/Quadrature/PolynomialBound.lean#L148)

```lean
∀ (p : Polynomial.{0} ℝ) (k : ℕ) {a b : ℝ},
  LT.lt.{0} a b →
    LE.le.{0} (Polynomial.natDegree.{0} p) k →
      (∀ (x : ℝ),
          Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
        LE.le.{0}
          (eVariationOn.{0, 0} (fun (x : ℝ) => Polynomial.eval.{0} x p) (Set.Icc.{0} a b)).toReal
          (HMul.hMul.{0, 0, 0}
            (HDiv.hDiv.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} 64 (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6))
              (HSub.hSub.{0, 0, 0} b a))
            (∫ (x : ℝ) in a..b, Polynomial.eval.{0} x p))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.polynomial_variation_le_integral_abs_derivative

[theorem declaration](../../ConjectureD/Quadrature/Variation.lean#L77)

```lean
∀ (p : Polynomial.{0} ℝ) {a b : ℝ},
  LE.le.{0} a b →
    LE.le.{0}
      (eVariationOn.{0, 0} (fun (x : ℝ) => Polynomial.eval.{0} x p) (Set.Icc.{0} a b)).toReal
      (∫ (x : ℝ) in a..b, abs.{0} (Polynomial.eval.{0} x (Polynomial.derivative.{0} p)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.positiveDensityMomentSet

[definition declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L25)

```lean
(k : ℕ) → ℝ → ℝ → Set.{0} (ConjectureD.Quadrature.MomentVector k)
```

Definition:

```lean
fun (k : ℕ) (a b : ℝ) =>
  Set.ofPred.{0} fun (z : ConjectureD.Quadrature.MomentVector k) =>
    ∃ (f : ℝ → ℝ),
      ContinuousOn.{0, 0} f (Set.Icc.{0} a b) ∧
        (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (f x)) ∧
          Eq.{1} (∫ (x : ℝ) in a..b, f x) 1 ∧
            Eq.{1} (ConjectureD.Quadrature.nonconstantDensityMoments k a b f) z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.positiveDensityMomentSet_nonempty

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L51)

```lean
∀ (k : ℕ) {a b : ℝ},
  LT.lt.{0} a b → Set.Nonempty.{0} (ConjectureD.Quadrature.positiveDensityMomentSet k a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.probabilityMomentVector

[definition declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L78)

```lean
{k : ℕ} → ConjectureD.Quadrature.MomentVector k → Fin (HAdd.hAdd.{0, 0, 0} k 1) → ℝ
```

Definition:

```lean
fun {k : ℕ} (z : ConjectureD.Quadrature.MomentVector k) => Fin.cons.{1} 1 z
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.probabilityMomentVector_densityMoments

[theorem declaration](../../ConjectureD/Quadrature/PositiveDensity.lean#L90)

```lean
∀ {k : ℕ} {a b : ℝ} {f : ℝ → ℝ},
  Eq.{1} (∫ (x : ℝ) in a..b, f x) 1 →
    Eq.{1}
      (ConjectureD.Quadrature.probabilityMomentVector
        (ConjectureD.Quadrature.nonconstantDensityMoments k a b f))
      (ConjectureD.Quadrature.densityMoments a b (HAdd.hAdd.{0, 0, 0} k 1) f)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile

[definition declaration](../../ConjectureD/Quadrature/Quantile.lean#L87)

```lean
{ρ : ℝ → ℝ} →
  {a b : ℝ} →
    LE.le.{0} a b →
      ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b) →
        (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x)) →
          Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1 → ℝ → ℝ
```

Definition:

```lean
fun {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
    (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
    (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1) (t : ℝ) =>
  ↑((OrderIso.symm.{0, 0} (ConjectureD.Quadrature.cumulativeOrderIso hab hρ hpos hmass))
      (Set.projIcc.{0} 0 1 ConjectureD.Quadrature.quantile._proof_1 t))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile_continuous

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L93)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1),
  Continuous.{0, 0} (ConjectureD.Quadrature.quantile hab hρ hpos hmass)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile_cumulative

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L121)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1) {x : ℝ},
  Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
    Eq.{1}
      (ConjectureD.Quadrature.quantile hab hρ hpos hmass (ConjectureD.Quadrature.cumulative ρ a x))
      x
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile_joint_continuous

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L226)

```lean
∀ {P : Type u_1} [inst : TopologicalSpace.{u_1} P] [CompactSpace.{u_1} P] [T2Space.{u_1} P]
  {a b : ℝ} {ρ : P → ℝ → ℝ} (hab : LE.le.{0} a b)
  (hρ :
    ContinuousOn.{u_1, 0} (Function.uncurry.{u_1, 0, 1} ρ)
      (SProd.sprod.{u_1, 0, u_1} Set.univ.{u_1} (Set.Icc.{0} a b)))
  (hpos : ∀ (p : P) (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ p x))
  (hmass : ∀ (p : P), Eq.{1} (∫ (t : ℝ) in a..b, ρ p t) 1),
  Continuous.{u_1, 0} fun (q : Prod.{u_1, 0} P ℝ) =>
    ConjectureD.Quadrature.quantile hab
      (ConjectureD.Quadrature.density_slice_continuousOn.{u_1} hρ q.1) (hpos q.1) (hmass q.1) q.2
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile_mem

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L107)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1) (t : ℝ),
  Membership.mem.{0, 0} (Set.Icc.{0} a b) (ConjectureD.Quadrature.quantile hab hρ hpos hmass t)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile_midpoint_continuous

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L325)

```lean
∀ {P : Type u_1} [inst : TopologicalSpace.{u_1} P] [CompactSpace.{u_1} P] [T2Space.{u_1} P]
  {a b : ℝ} {ρ : P → ℝ → ℝ} {f : ℝ → ℝ} (hab : LE.le.{0} a b)
  (hρ :
    ContinuousOn.{u_1, 0} (Function.uncurry.{u_1, 0, 1} ρ)
      (SProd.sprod.{u_1, 0, u_1} Set.univ.{u_1} (Set.Icc.{0} a b)))
  (hpos : ∀ (p : P) (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ p x))
  (hmass : ∀ (p : P), Eq.{1} (∫ (t : ℝ) in a..b, ρ p t) 1),
  ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
    ∀ (n : ℕ),
      Continuous.{u_1, 0} fun (p : P) =>
        HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 ↑n)
          (∑ i ∈ Finset.range n,
            f
              (ConjectureD.Quadrature.quantile hab
                (ConjectureD.Quadrature.density_slice_continuousOn.{u_1} hρ p) (hpos p) (hmass p)
                (HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑i) (1 / 2)) ↑n)))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile_midpoint_error

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L308)

```lean
∀ {ρ f : ℝ → ℝ} {a b : ℝ} {n : ℕ} (hab : LE.le.{0} a b)
  (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1),
  LT.lt.{0} 0 n →
    ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
      BoundedVariationOn.{0, 0} f (Set.Icc.{0} a b) →
        LE.le.{0}
          (abs.{0}
            (HSub.hSub.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 ↑n)
                (∑ i ∈ Finset.range n,
                  f
                    (ConjectureD.Quadrature.quantile hab hρ hpos hmass
                      (HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑i) (1 / 2)) ↑n))))
              (∫ (x : ℝ) in a..b, HMul.hMul.{0, 0, 0} (f x) (ρ x))))
          (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 (HMul.hMul.{0, 0, 0} 2 ↑n))
            (eVariationOn.{0, 0} f (Set.Icc.{0} a b)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile_monotone

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L100)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1),
  Monotone.{0, 0} (ConjectureD.Quadrature.quantile hab hρ hpos hmass)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile_one

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L139)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1),
  Eq.{1} (ConjectureD.Quadrature.quantile hab hρ hpos hmass 1) b
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile_strictMonoOn

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L146)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1),
  StrictMonoOn.{0, 0} (ConjectureD.Quadrature.quantile hab hρ hpos hmass) (Set.Icc.{0} 0 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.quantile_zero

[theorem declaration](../../ConjectureD/Quadrature/Quantile.lean#L132)

```lean
∀ {ρ : ℝ → ℝ} {a b : ℝ} (hab : LE.le.{0} a b) (hρ : ContinuousOn.{0, 0} ρ (Set.Icc.{0} a b))
  (hpos : ∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LT.lt.{0} 0 (ρ x))
  (hmass : Eq.{1} (∫ (t : ℝ) in a..b, ρ t) 1),
  Eq.{1} (ConjectureD.Quadrature.quantile hab hρ hpos hmass 0) a
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.sample_integral_error_le_variation

[theorem declaration](../../ConjectureD/Quadrature/Midpoint.lean#L18)

```lean
∀ {f : ℝ → ℝ} {a b c : ℝ},
  LE.le.{0} a b →
    Membership.mem.{0, 0} (Set.Icc.{0} a b) c →
      IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a b →
        BoundedVariationOn.{0, 0} f (Set.Icc.{0} a b) →
          LE.le.{0}
            (abs.{0}
              (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a) (f c))
                (∫ (x : ℝ) in a..b, f x)))
            (HMul.hMul.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a)
              (eVariationOn.{0, 0} f (Set.Icc.{0} a b)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.signedDensityFunctional

[definition declaration](../../ConjectureD/Quadrature/PolynomialBound.lean#L95)

```lean
(a b : ℝ) →
  (f : ℝ → ℝ) →
    IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a b →
      LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ
```

Definition:

```lean
fun (a b : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a b) =>
  LinearMap.mk.{0, 0, 0, 0}
    (AddHom.mk.{0, 0}
      (fun (p : Polynomial.{0} ℝ) =>
        ∫ (x : ℝ) in a..b, HMul.hMul.{0, 0, 0} (Polynomial.eval.{0} x p) (f x))
      (ConjectureD.Quadrature.signedDensityFunctional._proof_1 a b f hf))
    (ConjectureD.Quadrature.signedDensityFunctional._proof_2 a b f)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.signedDensityFunctional_lower

[theorem declaration](../../ConjectureD/Quadrature/PolynomialBound.lean#L171)

```lean
∀ {a b A B : ℝ},
  LE.le.{0} 0 a →
    LT.lt.{0} a b →
      LE.le.{0} 0 A →
        ∀ (f : ℝ → ℝ) (hf : IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a b),
          (∀ (x : ℝ),
              Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                LE.le.{0} (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} x 2)) B)
                  (f x)) →
            ∀ (p : Polynomial.{0} ℝ) (k : ℕ),
              LE.le.{0} (Polynomial.natDegree.{0} p) k →
                (∀ (x : ℝ),
                    Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                      LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
                  LE.le.{0}
                    (HMul.hMul.{0, 0, 0}
                      (HSub.hSub.{0, 0, 0}
                        (HDiv.hDiv.{0, 0, 0}
                          (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a) 2))
                          (HMul.hMul.{0, 0, 0} 8192
                            (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
                        B)
                      (∫ (x : ℝ) in a..b, Polynomial.eval.{0} x p))
                    ((ConjectureD.Quadrature.signedDensityFunctional a b f hf) p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.signedDensityFunctional_strictPositive

[theorem declaration](../../ConjectureD/Quadrature/PolynomialBound.lean#L211)

```lean
∀ {a b A B : ℝ},
  LE.le.{0} 0 a →
    LT.lt.{0} a b →
      LE.le.{0} 0 A →
        ∀ (f : ℝ → ℝ) (hf : IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a b),
          (∀ (x : ℝ),
              Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                LE.le.{0} (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} x 2)) B)
                  (f x)) →
            ∀ (k : ℕ),
              LT.lt.{0} 0
                  (HSub.hSub.{0, 0, 0}
                    (HDiv.hDiv.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a) 2))
                      (HMul.hMul.{0, 0, 0} 8192
                        (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
                    B) →
                ∀ (p : Polynomial.{0} ℝ),
                  LE.le.{0} (Polynomial.natDegree.{0} p) k →
                    Ne.{1} p 0 →
                      (∀ (x : ℝ),
                          Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                            LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
                        LT.lt.{0} 0 ((ConjectureD.Quadrature.signedDensityFunctional a b f hf) p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.signedDensityFunctional_variation_reserve

[theorem declaration](../../ConjectureD/Quadrature/PolynomialBound.lean#L224)

```lean
∀ {a b A B : ℝ},
  LE.le.{0} 0 a →
    LT.lt.{0} a b →
      LE.le.{0} 0 A →
        ∀ (f : ℝ → ℝ) (hf : IntervalIntegrable.{0} f MeasureTheory.MeasureSpace.volume.{0} a b),
          (∀ (x : ℝ),
              Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                LE.le.{0} (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} x 2)) B)
                  (f x)) →
            ∀ (k : ℕ),
              LE.le.{0} 0
                  (HSub.hSub.{0, 0, 0}
                    (HDiv.hDiv.{0, 0, 0}
                      (HMul.hMul.{0, 0, 0} A (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a) 2))
                      (HMul.hMul.{0, 0, 0} 8192
                        (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
                    B) →
                ∀ (p : Polynomial.{0} ℝ),
                  LE.le.{0} (Polynomial.natDegree.{0} p) k →
                    (∀ (x : ℝ),
                        Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                          LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
                      LE.le.{0}
                        (HMul.hMul.{0, 0, 0}
                          (HDiv.hDiv.{0, 0, 0}
                            (HMul.hMul.{0, 0, 0}
                              (HSub.hSub.{0, 0, 0}
                                (HDiv.hDiv.{0, 0, 0}
                                  (HMul.hMul.{0, 0, 0} A
                                    (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a) 2))
                                  (HMul.hMul.{0, 0, 0} 8192
                                    (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
                                B)
                              (HSub.hSub.{0, 0, 0} b a))
                            (HMul.hMul.{0, 0, 0} 64
                              (HPow.hPow.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑k) 1) 6)))
                          (eVariationOn.{0, 0} (fun (x : ℝ) => Polynomial.eval.{0} x p)
                              (Set.Icc.{0} a b)).toReal)
                        ((ConjectureD.Quadrature.signedDensityFunctional a b f hf) p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.sq_mul_integral_lower_of_sup_bound

[theorem declaration](../../ConjectureD/Quadrature/PolynomialMass.lean#L19)

```lean
∀ {f : ℝ → ℝ} {a b r : ℝ},
  LE.le.{0} 0 a →
    LT.lt.{0} a b →
      LE.le.{0} 1 r →
        ContinuousOn.{0, 0} f (Set.Icc.{0} a b) →
          (∀ (x : ℝ), Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LE.le.{0} 0 (f x)) →
            (∀ (x : ℝ),
                Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                  LE.le.{0} (f x)
                    (HMul.hMul.{0, 0, 0}
                      (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} 16 (HPow.hPow.{0, 0, 0} r 3))
                        (HSub.hSub.{0, 0, 0} b a))
                      (∫ (y : ℝ) in a..b, f y))) →
              LE.le.{0}
                (HMul.hMul.{0, 0, 0}
                  (HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} (HSub.hSub.{0, 0, 0} b a) 2)
                    (HMul.hMul.{0, 0, 0} 8192 (HPow.hPow.{0, 0, 0} r 6)))
                  (∫ (x : ℝ) in a..b, f x))
                (∫ (x : ℝ) in a..b, HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} x 2) (f x))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.strictPositive_one

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L41)

```lean
∀ {k : ℕ} {a b : ℝ} (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ),
  (∀ (p : Polynomial.{0} ℝ),
      LE.le.{0} (Polynomial.natDegree.{0} p) k →
        Ne.{1} p 0 →
          (∀ (x : ℝ),
              Membership.mem.{0, 0} (Set.Icc.{0} a b) x → LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
            LT.lt.{0} 0 (L p)) →
    LT.lt.{0} 0 (L 1)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.sum_eval_eq_of_unitNodeMoment

[theorem declaration](../../ConjectureD/Quadrature/MomentMatching.lean#L34)

```lean
∀ {k N : ℕ},
  LT.lt.{0} 0 N →
    ∀ (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ),
      Eq.{1} (L 1) ↑N →
        ∀ (node : Fin N → ℝ),
          (Eq.{1} (ConjectureD.Quadrature.unitNodeMoment k node) fun (i : Fin k) =>
              HDiv.hDiv.{0, 0, 0}
                (L (HPow.hPow.{0, 0, 0} Polynomial.X.{0} (HAdd.hAdd.{0, 0, 0} (↑i) 1))) ↑N) →
            ∀ (p : Polynomial.{0} ℝ),
              LE.le.{0} (Polynomial.natDegree.{0} p) k →
                Eq.{1} (∑ j : Fin N, Polynomial.eval.{0} (node j) p) (L p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.translated_variationReserveBall_subset_interior

[theorem declaration](../../ConjectureD/Quadrature/MomentFunctional.lean#L192)

```lean
∀ {k : ℕ} {a b β r : ℝ},
  LT.lt.{0} a b →
    ∀ (L : LinearMap.{0, 0, 0, 0} (RingHom.id.{0} ℝ) (Polynomial.{0} ℝ) ℝ),
      LT.lt.{0} 0 (L 1) →
        LT.lt.{0} r β →
          (∀ (p : Polynomial.{0} ℝ),
              LE.le.{0} (Polynomial.natDegree.{0} p) k →
                (∀ (x : ℝ),
                    Membership.mem.{0, 0} (Set.Icc.{0} a b) x →
                      LE.le.{0} 0 (Polynomial.eval.{0} x p)) →
                  LE.le.{0}
                    (HMul.hMul.{0, 0, 0} β
                      (eVariationOn.{0, 0} (fun (x : ℝ) => Polynomial.eval.{0} x p)
                          (Set.Icc.{0} a b)).toReal)
                    (L p)) →
            Set.image.{0, 0}
                (fun (w : ConjectureD.Quadrature.MomentVector k) =>
                  HAdd.hAdd.{0, 0, 0} (ConjectureD.Quadrature.normalizedMomentVector L) w)
                (ConjectureD.Quadrature.variationReserveBall k a b (HDiv.hDiv.{0, 0, 0} r (L 1))) ⊆
              interior.{0} (ConjectureD.Quadrature.momentBody k a b)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.unitNodeMoment

[definition declaration](../../ConjectureD/Quadrature/MomentMatching.lean#L18)

```lean
{N : ℕ} → (k : ℕ) → (Fin N → ℝ) → ConjectureD.Quadrature.MomentVector k
```

Definition:

```lean
fun {N : ℕ} (k : ℕ) (node : Fin N → ℝ) (i : Fin k) =>
  HDiv.hDiv.{0, 0, 0} (∑ j : Fin N, HPow.hPow.{0, 0, 0} (node j) (HAdd.hAdd.{0, 0, 0} (↑i) 1)) ↑N
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.unitNodeMoment_dot

[theorem declaration](../../ConjectureD/Quadrature/UnitNodes.lean#L19)

```lean
∀ {k N : ℕ} (node : Fin N → ℝ) (u : ConjectureD.Quadrature.MomentVector k),
  Eq.{1} (∑ i : Fin k, HMul.hMul.{0, 0, 0} (u i) (ConjectureD.Quadrature.unitNodeMoment k node i))
    (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 ↑N)
      (∑ j : Fin N, Polynomial.eval.{0} (node j) (ConjectureD.Quadrature.coordinatePolynomial u)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.unit_midpoint_error_le_variation

[theorem declaration](../../ConjectureD/Quadrature/Midpoint.lean#L117)

```lean
∀ {f : ℝ → ℝ} {n : ℕ},
  LT.lt.{0} 0 n →
    ContinuousOn.{0, 0} f (Set.Icc.{0} 0 1) →
      BoundedVariationOn.{0, 0} f (Set.Icc.{0} 0 1) →
        LE.le.{0}
          (abs.{0}
            (HSub.hSub.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 ↑n)
                (∑ i ∈ Finset.range n,
                  f (HDiv.hDiv.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (↑i) (1 / 2)) ↑n)))
              (∫ (x : ℝ) in 0..1, f x)))
          (HMul.hMul.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} 1 (HMul.hMul.{0, 0, 0} 2 ↑n))
            (eVariationOn.{0, 0} f (Set.Icc.{0} 0 1)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.variationReserveBall

[definition declaration](../../ConjectureD/Quadrature/VariationBall.lean#L18)

```lean
(k : ℕ) → ℝ → ℝ → ℝ → Set.{0} (ConjectureD.Quadrature.MomentVector k)
```

Definition:

```lean
fun (k : ℕ) (a b ρ : ℝ) =>
  Set.ofPred.{0} fun (w : ConjectureD.Quadrature.MomentVector k) =>
    ∀ (u : ConjectureD.Quadrature.MomentVector k),
      LE.le.{0} (abs.{0} (∑ i : Fin k, HMul.hMul.{0, 0, 0} (u i) (w i)))
        (HMul.hMul.{0, 0, 0} ρ
          (eVariationOn.{0, 0}
              (fun (x : ℝ) => Polynomial.eval.{0} x (ConjectureD.Quadrature.coordinatePolynomial u))
              (Set.Icc.{0} a b)).toReal)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.variationReserveBall_mono

[theorem declaration](../../ConjectureD/Quadrature/VariationBall.lean#L36)

```lean
∀ (k : ℕ) (a b : ℝ) {ρ σ : ℝ},
  LE.le.{0} ρ σ →
    ConjectureD.Quadrature.variationReserveBall k a b ρ ⊆
      ConjectureD.Quadrature.variationReserveBall k a b σ
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.variation_le_integral_norm_deriv

[theorem declaration](../../ConjectureD/Quadrature/Variation.lean#L65)

```lean
∀ {E : Type u_1} [inst : NormedAddCommGroup.{u_1} E] [inst_1 : NormedSpace.{0, u_1} ℝ E] {f : ℝ → E}
  {a b : ℝ},
  LE.le.{0} a b →
    ContinuousOn.{0, u_1} f (Set.Icc.{0} a b) →
      DifferentiableOn.{0, 0, u_1} ℝ f (Set.Ioo.{0} a b) →
        IntervalIntegrable.{0} (fun (x : ℝ) => Norm.norm.{u_1} (deriv.{0, u_1} f x))
            MeasureTheory.MeasureSpace.volume.{0} a b →
          LE.le.{0} (eVariationOn.{0, u_1} f (Set.Icc.{0} a b)).toReal
            (∫ (x : ℝ) in a..b, Norm.norm.{u_1} (deriv.{0, u_1} f x))
```

Universe parameters: `u_1`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Quadrature.zero_mem_variationReserveBall

[theorem declaration](../../ConjectureD/Quadrature/VariationBall.lean#L24)

```lean
∀ (k : ℕ) (a b : ℝ) {ρ : ℝ},
  LE.le.{0} 0 ρ → Membership.mem.{0, 0} (ConjectureD.Quadrature.variationReserveBall k a b ρ) 0
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.Coordinate

[definition declaration](../../ConjectureD/Regrouping.lean#L22)

```lean
{ι : Type u_1} → {κ : Type u_2} → (ι → κ) → Set.{u_2} κ
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {ι : Type u_1} {κ : Type u_2} (coordinate : ι → κ) => Set.range.{u_2, u_1 + 1} coordinate
```

Transitive axioms: none.

## ConjectureD.Regrouping.Fiber

[definition declaration](../../ConjectureD/Regrouping.lean#L28)

```lean
{ι : Type u_1} →
  {κ : Type u_2} →
    (coordinate : ι → κ) → ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate) → Set.{u_1} ι
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {ι : Type u_1} {κ : Type u_2} (coordinate : ι → κ)
    (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)) =>
  Set.preimage.{u_1, u_2} (ConjectureD.Regrouping.nodeCoordinate.{u_1, u_2} coordinate)
    (Singleton.singleton.{u_2, u_2} p)
```

Transitive axioms: none.

## ConjectureD.Regrouping.LocallyFinite

[definition declaration](../../ConjectureD/Regrouping.lean#L18)

```lean
{ι : Type u_1} → {κ : Type u_2} → (ι → κ) → (κ → ℝ) → Prop
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {ι : Type u_1} {κ : Type u_2} (coordinate : ι → κ) (height : κ → ℝ) =>
  ∀ (bound : ℝ),
    Set.Finite.{u_1} (Set.ofPred.{u_1} fun (i : ι) => LE.le.{0} (height (coordinate i)) bound)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.coordinate_countable

[theorem declaration](../../ConjectureD/Regrouping.lean#L73)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} [Countable.{u_1 + 1} ι],
  Countable.{u_2 + 1} ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `Classical.choice`.

## ConjectureD.Regrouping.coordinate_locallyFinite

[theorem declaration](../../ConjectureD/Regrouping.lean#L55)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ},
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (bound : ℝ),
      Set.Finite.{u_2}
        (Set.ofPred.{u_2} fun (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)) =>
          LE.le.{0} (height ↑p) bound)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.fiber_finite

[theorem declaration](../../ConjectureD/Regrouping.lean#L36)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ},
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)),
      Set.Finite.{u_1} (ConjectureD.Regrouping.Fiber.{u_1, u_2} coordinate p)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.fiber_nonempty

[theorem declaration](../../ConjectureD/Regrouping.lean#L44)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ}
  (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)),
  Set.Nonempty.{u_1} (ConjectureD.Regrouping.Fiber.{u_1, u_2} coordinate p)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: none.

## ConjectureD.Regrouping.fiber_tsum

[theorem declaration](../../ConjectureD/Regrouping.lean#L82)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ} {A : Type u_3}
  [inst : NormedAddCommGroup.{u_3} A],
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (term : κ → A) (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)),
      Eq.{u_3 + 1}
        (∑' (i : ↑(ConjectureD.Regrouping.Fiber.{u_1, u_2} coordinate p)), term (coordinate ↑i))
        (HSMul.hSMul.{0, u_3, u_3} (ConjectureD.Regrouping.multiplicity.{u_1, u_2} coordinate p)
          (term ↑p))
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.hasSum_regroup

[theorem declaration](../../ConjectureD/Regrouping.lean#L97)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ} {A : Type u_3}
  [inst : NormedAddCommGroup.{u_3} A] [CompleteSpace.{u_3} A],
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (term : κ → A) {total : A},
      HasSum.{u_3, u_1} (fun (i : ι) => term (coordinate i)) total →
        HasSum.{u_3, u_2}
          (fun (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)) =>
            HSMul.hSMul.{0, u_3, u_3} (ConjectureD.Regrouping.multiplicity.{u_1, u_2} coordinate p)
              (term ↑p))
          total
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.multiplicity

[definition declaration](../../ConjectureD/Regrouping.lean#L31)

```lean
{ι : Type u_1} →
  {κ : Type u_2} →
    (coordinate : ι → κ) → ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate) → ℕ
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {ι : Type u_1} {κ : Type u_2} (coordinate : ι → κ)
    (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)) =>
  Nat.card.{u_1} ↑(ConjectureD.Regrouping.Fiber.{u_1, u_2} coordinate p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.multiplicity_pos

[theorem declaration](../../ConjectureD/Regrouping.lean#L49)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ},
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)),
      LT.lt.{0} 0 (ConjectureD.Regrouping.multiplicity.{u_1, u_2} coordinate p)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.nodeCoordinate

[definition declaration](../../ConjectureD/Regrouping.lean#L25)

```lean
{ι : Type u_1} →
  {κ : Type u_2} →
    (coordinate : ι → κ) → ι → ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {ι : Type u_1} {κ : Type u_2} (coordinate : ι → κ) =>
  Set.rangeFactorization.{u_2, u_1 + 1} coordinate
```

Transitive axioms: none.

## ConjectureD.Regrouping.summable_norm_regroup

[theorem declaration](../../ConjectureD/Regrouping.lean#L122)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ} {A : Type u_3}
  [inst : NormedAddCommGroup.{u_3} A],
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (term : κ → A),
      (Summable.{0, u_1} fun (i : ι) => Norm.norm.{u_3} (term (coordinate i))) →
        Summable.{0, u_2} fun (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)) =>
          Norm.norm.{u_3}
            (HSMul.hSMul.{0, u_3, u_3} (ConjectureD.Regrouping.multiplicity.{u_1, u_2} coordinate p)
              (term ↑p))
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.summable_regroup

[theorem declaration](../../ConjectureD/Regrouping.lean#L104)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ} {A : Type u_3}
  [inst : NormedAddCommGroup.{u_3} A] [CompleteSpace.{u_3} A],
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (term : κ → A),
      (Summable.{u_3, u_1} fun (i : ι) => term (coordinate i)) →
        Summable.{u_3, u_2} fun (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)) =>
          HSMul.hSMul.{0, u_3, u_3} (ConjectureD.Regrouping.multiplicity.{u_1, u_2} coordinate p)
            (term ↑p)
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.summable_regroup_of_norm

[theorem declaration](../../ConjectureD/Regrouping.lean#L115)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ} {A : Type u_3}
  [inst : NormedAddCommGroup.{u_3} A] [CompleteSpace.{u_3} A],
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (term : κ → A),
      (Summable.{0, u_1} fun (i : ι) => Norm.norm.{u_3} (term (coordinate i))) →
        Summable.{u_3, u_2} fun (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)) =>
          HSMul.hSMul.{0, u_3, u_3} (ConjectureD.Regrouping.multiplicity.{u_1, u_2} coordinate p)
            (term ↑p)
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.tsum_norm_regroup

[theorem declaration](../../ConjectureD/Regrouping.lean#L138)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ} {A : Type u_3}
  [inst : NormedAddCommGroup.{u_3} A],
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (term : κ → A),
      (Summable.{0, u_1} fun (i : ι) => Norm.norm.{u_3} (term (coordinate i))) →
        Eq.{1}
          (∑' (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)),
            HMul.hMul.{0, 0, 0} (↑(ConjectureD.Regrouping.multiplicity.{u_1, u_2} coordinate p))
              (Norm.norm.{u_3} (term ↑p)))
          (∑' (i : ι), Norm.norm.{u_3} (term (coordinate i)))
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.tsum_regroup

[theorem declaration](../../ConjectureD/Regrouping.lean#L109)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ} {A : Type u_3}
  [inst : NormedAddCommGroup.{u_3} A] [CompleteSpace.{u_3} A],
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (term : κ → A),
      (Summable.{u_3, u_1} fun (i : ι) => term (coordinate i)) →
        Eq.{u_3 + 1}
          (∑' (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)),
            HSMul.hSMul.{0, u_3, u_3} (ConjectureD.Regrouping.multiplicity.{u_1, u_2} coordinate p)
              (term ↑p))
          (∑' (i : ι), term (coordinate i))
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Regrouping.tsum_regroup_of_norm

[theorem declaration](../../ConjectureD/Regrouping.lean#L130)

```lean
∀ {ι : Type u_1} {κ : Type u_2} {coordinate : ι → κ} {height : κ → ℝ} {A : Type u_3}
  [inst : NormedAddCommGroup.{u_3} A] [CompleteSpace.{u_3} A],
  ConjectureD.Regrouping.LocallyFinite.{u_1, u_2} coordinate height →
    ∀ (term : κ → A),
      (Summable.{0, u_1} fun (i : ι) => Norm.norm.{u_3} (term (coordinate i))) →
        Eq.{u_3 + 1}
          (∑' (p : ↑(ConjectureD.Regrouping.Coordinate.{u_1, u_2} coordinate)),
            HSMul.hSMul.{0, u_3, u_3} (ConjectureD.Regrouping.multiplicity.{u_1, u_2} coordinate p)
              (term ↑p))
          (∑' (i : ι), term (coordinate i))
```

Universe parameters: `u_1`, `u_2`, `u_3`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Spectrum.multiplicity

[definition declaration](../../ConjectureD/Contract.lean#L37)

```lean
ConjectureD.Spectrum → Prod.{0, 0} ℝ ℝ → ℕ
```

Definition:

```lean
fun (self : ConjectureD.Spectrum) => self.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Spectrum.support

[definition declaration](../../ConjectureD/Contract.lean#L36)

```lean
ConjectureD.Spectrum → Set.{0} (Prod.{0, 0} ℝ ℝ)
```

Definition:

```lean
fun (self : ConjectureD.Spectrum) => self.1
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Thermal.exp_sqrt_thermal_le

[theorem declaration](../../ConjectureD/Thermal.lean#L28)

```lean
∀ (K : ℝ) {t x : ℝ},
  LT.lt.{0} 0 t →
    LE.le.{0} 0 x →
      LE.le.{0}
        (Real.exp (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} K √x) (HMul.hMul.{0, 0, 0} t x)))
        (HMul.hMul.{0, 0, 0}
          (Real.exp (HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} K 2) (HMul.hMul.{0, 0, 0} 2 t)))
          (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} (HDiv.hDiv.{0, 0, 0} t 2)) x)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Thermal.sqrt_growth_le

[theorem declaration](../../ConjectureD/Thermal.lean#L18)

```lean
∀ (K : ℝ) {t x : ℝ},
  LT.lt.{0} 0 t →
    LE.le.{0} 0 x →
      LE.le.{0} (HMul.hMul.{0, 0, 0} K √x)
        (HAdd.hAdd.{0, 0, 0} (HDiv.hDiv.{0, 0, 0} (HMul.hMul.{0, 0, 0} t x) 2)
          (HDiv.hDiv.{0, 0, 0} (HPow.hPow.{0, 0, 0} K 2) (HMul.hMul.{0, 0, 0} 2 t)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Thermal.summable_layer_nodes

[theorem declaration](../../ConjectureD/Thermal.lean#L59)

```lean
∀ {count : ℕ → ℕ} (E : (m : ℕ) → Fin (count m) → ℝ),
  (∀ (m : ℕ) (i : Fin (count m)), LE.le.{0} (↑m) (E m i)) →
    ∀ {t : ℝ},
      LT.lt.{0} 0 t →
        (Summable.{0, 0} fun (m : ℕ) =>
            HMul.hMul.{0, 0, 0} (↑(count m)) (Real.exp (HMul.hMul.{0, 0, 0} (Neg.neg.{0} t) ↑m))) →
          Summable.{0, 0} fun (i : (m : ℕ) × Fin (count m)) =>
            Real.exp
              (HMul.hMul.{0, 0, 0} (Neg.neg.{0} t) (E (Sigma.fst.{0, 0} i) (Sigma.snd.{0, 0} i)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Thermal.summable_layer_nodes_of_growth

[theorem declaration](../../ConjectureD/Thermal.lean#L79)

```lean
∀ {count : ℕ → ℕ} (E : (m : ℕ) → Fin (count m) → ℝ),
  (∀ (m : ℕ) (i : Fin (count m)), LE.le.{0} (↑m) (E m i)) →
    ∀ (p : ℕ) (C K : ℝ),
      (∀ (m : ℕ),
          LE.le.{0} (↑(count m))
            (HMul.hMul.{0, 0, 0}
              (HMul.hMul.{0, 0, 0} C (HAdd.hAdd.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} (↑m) p)))
              (Real.exp (HMul.hMul.{0, 0, 0} K √↑m)))) →
        ∀ {t : ℝ},
          LT.lt.{0} 0 t →
            Summable.{0, 0} fun (i : (m : ℕ) × Fin (count m)) =>
              Real.exp
                (HMul.hMul.{0, 0, 0} (Neg.neg.{0} t) (E (Sigma.fst.{0, 0} i) (Sigma.snd.{0, 0} i)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Thermal.summable_one_add_pow_exp_sqrt

[theorem declaration](../../ConjectureD/Thermal.lean#L51)

```lean
∀ (p : ℕ) (K : ℝ) {t : ℝ},
  LT.lt.{0} 0 t →
    Summable.{0, 0} fun (n : ℕ) =>
      HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} (↑n) p))
        (Real.exp (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} K √↑n) (HMul.hMul.{0, 0, 0} t ↑n)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Thermal.summable_pow_exp_sqrt

[theorem declaration](../../ConjectureD/Thermal.lean#L35)

```lean
∀ (p : ℕ) (K : ℝ) {t : ℝ},
  LT.lt.{0} 0 t →
    Summable.{0, 0} fun (n : ℕ) =>
      HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑n) p)
        (Real.exp (HSub.hSub.{0, 0, 0} (HMul.hMul.{0, 0, 0} K √↑n) (HMul.hMul.{0, 0, 0} t ↑n)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.character_norm_summable

[theorem declaration](../../ConjectureD/Character.lean#L53)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    ∀ (τ : UpperHalfPlane),
      Summable.{0, 0} fun (p : ↑s.support) =>
        Norm.norm.{0}
          (HMul.hMul.{0, 0, 0}
            (HMul.hMul.{0, 0, 0} (↑(s.multiplicity ↑p)) (ConjectureD.primaryCharacter c (↑p).1 τ))
            (Star.star.{0} (ConjectureD.primaryCharacter c (↑p).2 τ)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.character_summable

[theorem declaration](../../ConjectureD/Character.lean#L61)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    ∀ (τ : UpperHalfPlane),
      Summable.{0, 0} fun (p : ↑s.support) =>
        HMul.hMul.{0, 0, 0}
          (HMul.hMul.{0, 0, 0} (↑(s.multiplicity ↑p)) (ConjectureD.primaryCharacter c (↑p).1 τ))
          (Star.star.{0} (ConjectureD.primaryCharacter c (↑p).2 τ))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.charge_gt_one

[theorem declaration](../../ConjectureD/Contract.lean#L59)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum}, ConjectureD.TorusAdmissible c s → LT.lt.{0} 1 c
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.hasGap_firstDimension

[theorem declaration](../../ConjectureD/Contract.lean#L140)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    Set.Nonempty.{0} s.support → ConjectureD.HasGap s (ConjectureD.firstDimension s)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.invariant_S

[theorem declaration](../../ConjectureD/Contract.lean#L67)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    ∀ (τ : UpperHalfPlane),
      Eq.{1} (ConjectureD.partitionFunction c s (HSMul.hSMul.{0, 0, 0} ModularGroup.S τ))
        (ConjectureD.partitionFunction c s τ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.invariant_T

[theorem declaration](../../ConjectureD/Contract.lean#L69)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    ∀ (τ : UpperHalfPlane),
      Eq.{1} (ConjectureD.partitionFunction c s (HSMul.hSMul.{0, 0, 0} ModularGroup.T τ))
        (ConjectureD.partitionFunction c s τ)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.locally_finite

[theorem declaration](../../ConjectureD/Contract.lean#L63)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    ∀ (D : ℝ),
      Set.Finite.{0}
        (Set.ofPred.{0} fun (p : Prod.{0, 0} ℝ ℝ) =>
          Membership.mem.{0, 0} s.support p ∧ LE.le.{0} (ConjectureD.dimension p) D)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.multiplicity_pos

[theorem declaration](../../ConjectureD/Contract.lean#L61)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    ∀ (p : Prod.{0, 0} ℝ ℝ), Membership.mem.{0, 0} s.support p → LT.lt.{0} 0 (s.multiplicity p)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.numerator_norm_summable

[theorem declaration](../../ConjectureD/Character.lean#L129)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    ∀ (τ : UpperHalfPlane),
      Summable.{0, 0} fun (p : ↑s.support) =>
        Norm.norm.{0}
          (HMul.hMul.{0, 0, 0} (↑(s.multiplicity ↑p)) (ConjectureD.primaryNumerator c (↑p) τ))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.spin_integral

[theorem declaration](../../ConjectureD/Contract.lean#L62)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    ∀ (p : Prod.{0, 0} ℝ ℝ),
      Membership.mem.{0, 0} s.support p → ∃ (j : ℤ), Eq.{1} (ConjectureD.spin p) ↑j
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.thermal_summable

[theorem declaration](../../ConjectureD/Contract.lean#L64)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    ∀ (y : ℝ),
      LT.lt.{0} 0 y →
        Summable.{0, 0} fun (p : ↑s.support) =>
          HMul.hMul.{0, 0, 0} (↑(s.multiplicity ↑p))
            (Real.exp
              (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (-2) Real.pi) y)
                (ConjectureD.dimension ↑p)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.TorusAdmissible.weight_pos

[theorem declaration](../../ConjectureD/Contract.lean#L60)

```lean
∀ {c : ℝ} {s : ConjectureD.Spectrum},
  ConjectureD.TorusAdmissible c s →
    ∀ (p : Prod.{0, 0} ℝ ℝ), Membership.mem.{0, 0} s.support p → LT.lt.{0} 0 p.1 ∧ LT.lt.{0} 0 p.2
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.UniformConjectureD.gap_bound

[theorem declaration](../../ConjectureD/Contract.lean#L146)

```lean
ConjectureD.UniformConjectureD →
  ∀ {ε : ℝ},
    LT.lt.{0} 0 ε →
      ∃ (C : ℝ),
        LT.lt.{0} 1 C ∧
          ∀ (c : ℝ),
            LE.le.{0} C c →
              ∀ (s : ConjectureD.Spectrum),
                ConjectureD.PureAdmissible c s →
                  ∀ (g : ℝ),
                    ConjectureD.HasGap s g →
                      LE.le.{0} g (HMul.hMul.{0, 0, 0} (HAdd.hAdd.{0, 0, 0} (1 / 12) ε) c)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closableGradientOperator

[definition declaration](../../ConjectureD/Analytic/DirichletCore.lean#L33)

```lean
{H : Type u_1} →
  {G : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} H] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ H] →
        [CompleteSpace.{u_1} H] →
          [inst_3 : NormedAddCommGroup.{u_2} G] →
            [inst_4 : InnerProductSpace.{0, u_2} ℂ G] →
              [CompleteSpace.{u_2} G] →
                (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G) →
                  LinearPMap.IsClosable.{0, u_1, u_2} D →
                    Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D) →
                      LinearPMap.{0, 0, u_1, u_1} (RingHom.id.{0} ℂ) H H
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {H : Type u_1} {G : Type u_2} [NormedAddCommGroup.{u_1} H] [InnerProductSpace.{0, u_1} ℂ H]
    [CompleteSpace.{u_1} H] [NormedAddCommGroup.{u_2} G] [InnerProductSpace.{0, u_2} ℂ G]
    [CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
    (hD : LinearPMap.IsClosable.{0, u_1, u_2} D)
    (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)) =>
  ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2}
    (LinearPMap.closure.{0, u_1, u_2} D)
    (ConjectureD.Analytic.Dirichlet.closableGradientOperator._proof_3.{u_1, u_2} D hD)
    (ConjectureD.Analytic.Dirichlet.gradientClosure_dense_domain.{u_1, u_2} D hd)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closableGradientOperator_core_domain_iff

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L97)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosable.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D))
  (u : ↥(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  Membership.mem.{u_1, u_1}
      (LinearPMap.domain.{0, 0, u_1, u_1}
        (ConjectureD.Analytic.Dirichlet.closableGradientOperator.{u_1, u_2} D hD hd))
      ↑u ↔
    Membership.mem.{u_2, u_2}
      (LinearPMap.domain.{0, 0, u_2, u_1}
        (LinearPMap.adjoint.{0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D)))
      (↑D u)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closableGradientOperator_dense_domain

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L55)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosable.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  Dense.{u_1}
    ↑(LinearPMap.domain.{0, 0, u_1, u_1}
        (ConjectureD.Analytic.Dirichlet.closableGradientOperator.{u_1, u_2} D hD hd))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closableGradientOperator_domain_iff

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L79)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosable.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D))
  (u : ↥(LinearPMap.domain.{0, 0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D))),
  Membership.mem.{u_1, u_1}
      (LinearPMap.domain.{0, 0, u_1, u_1}
        (ConjectureD.Analytic.Dirichlet.closableGradientOperator.{u_1, u_2} D hD hd))
      ↑u ↔
    Membership.mem.{u_2, u_2}
      (LinearPMap.domain.{0, 0, u_2, u_1}
        (LinearPMap.adjoint.{0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D)))
      (↑(LinearPMap.closure.{0, u_1, u_2} D) u)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closableGradientOperator_domain_le

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L75)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosable.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  LE.le.{u_1}
    (LinearPMap.domain.{0, 0, u_1, u_1}
      (ConjectureD.Analytic.Dirichlet.closableGradientOperator.{u_1, u_2} D hD hd))
    (LinearPMap.domain.{0, 0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closableGradientOperator_isClosed

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L52)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosable.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  LinearPMap.IsClosed.{0, u_1, u_1}
    (ConjectureD.Analytic.Dirichlet.closableGradientOperator.{u_1, u_2} D hD hd)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closableGradientOperator_isSelfAdjoint

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L48)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosable.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  IsSelfAdjoint.{u_1} (ConjectureD.Analytic.Dirichlet.closableGradientOperator.{u_1, u_2} D hD hd)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closableGradientOperator_kernel

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L64)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosable.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  Eq.{u_1 + 1}
    (LinearPMap.ker.{0, 0, u_1, u_1}
      (ConjectureD.Analytic.Dirichlet.closableGradientOperator.{u_1, u_2} D hD hd))
    (LinearPMap.ker.{0, 0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closableGradientOperator_nonnegative

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L59)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosable.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D))
  (u :
    ↥(LinearPMap.domain.{0, 0, u_1, u_1}
        (ConjectureD.Analytic.Dirichlet.closableGradientOperator.{u_1, u_2} D hD hd))),
  LE.le.{0} 0
    (Inner.inner.{0, u_1} ℂ
        (↑(ConjectureD.Analytic.Dirichlet.closableGradientOperator.{u_1, u_2} D hD hd) u) ↑u).re
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closableGradientOperator_value

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L84)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosable.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D))
  (u : ↥(LinearPMap.domain.{0, 0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D)))
  (hu :
    Membership.mem.{u_2, u_2}
      (LinearPMap.domain.{0, 0, u_2, u_1}
        (LinearPMap.adjoint.{0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D)))
      (↑(LinearPMap.closure.{0, u_1, u_2} D) u)),
  Eq.{u_1 + 1}
    (↑(ConjectureD.Analytic.Dirichlet.closableGradientOperator.{u_1, u_2} D hD hd)
      (Subtype.mk.{u_1 + 1} (↑u)
        ((ConjectureD.Analytic.Dirichlet.closableGradientOperator_domain_iff.{u_1, u_2} D hD hd
              u).mpr
          hu)))
    (↑(LinearPMap.adjoint.{0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D))
      (Subtype.mk.{u_2 + 1} (↑(LinearPMap.closure.{0, u_1, u_2} D) u) hu))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closedGradientOperator

[definition declaration](../../ConjectureD/Analytic/DirichletGradient.lean#L23)

```lean
{H : Type u_1} →
  {G : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} H] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ H] →
        [CompleteSpace.{u_1} H] →
          [inst_3 : NormedAddCommGroup.{u_2} G] →
            [inst_4 : InnerProductSpace.{0, u_2} ℂ G] →
              [CompleteSpace.{u_2} G] →
                (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G) →
                  LinearPMap.IsClosed.{0, u_1, u_2} D →
                    Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D) →
                      LinearPMap.{0, 0, u_1, u_1} (RingHom.id.{0} ℂ) H H
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {H : Type u_1} {G : Type u_2} [NormedAddCommGroup.{u_1} H] [InnerProductSpace.{0, u_1} ℂ H]
    [CompleteSpace.{u_1} H] [NormedAddCommGroup.{u_2} G] [InnerProductSpace.{0, u_2} ℂ G]
    [CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
    (hD : LinearPMap.IsClosed.{0, u_1, u_2} D)
    (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)) =>
  have this := ConjectureD.Analytic.Dirichlet.gradientGraph_completeSpace.{u_1, u_2} D hD;
  ConjectureD.Analytic.Dirichlet.formOperator.{max u_1 u_2, u_1}
    (ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D)
    (ConjectureD.Analytic.Dirichlet.gradientEmbedding_denseRange.{u_1, u_2} D hd)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closedGradientOperator_dense_domain

[theorem declaration](../../ConjectureD/Analytic/DirichletGradient.lean#L36)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosed.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  Dense.{u_1}
    ↑(LinearPMap.domain.{0, 0, u_1, u_1}
        (ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closedGradientOperator_domain_iff

[theorem declaration](../../ConjectureD/Analytic/DirichletGradient.lean#L66)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosed.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D))
  (u : ↥(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  Membership.mem.{u_1, u_1}
      (LinearPMap.domain.{0, 0, u_1, u_1}
        (ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd))
      ↑u ↔
    Membership.mem.{u_2, u_2}
      (LinearPMap.domain.{0, 0, u_2, u_1} (LinearPMap.adjoint.{0, u_1, u_2} D)) (↑D u)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closedGradientOperator_domain_le

[theorem declaration](../../ConjectureD/Analytic/DirichletGradient.lean#L46)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosed.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  LE.le.{u_1}
    (LinearPMap.domain.{0, 0, u_1, u_1}
      (ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd))
    (LinearPMap.domain.{0, 0, u_1, u_2} D)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closedGradientOperator_isClosed

[theorem declaration](../../ConjectureD/Analytic/DirichletGradient.lean#L33)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosed.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  LinearPMap.IsClosed.{0, u_1, u_1}
    (ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closedGradientOperator_isSelfAdjoint

[theorem declaration](../../ConjectureD/Analytic/DirichletGradient.lean#L28)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosed.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  IsSelfAdjoint.{u_1} (ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closedGradientOperator_kernel

[theorem declaration](../../ConjectureD/Analytic/DirichletGradient.lean#L98)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosed.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  Eq.{u_1 + 1}
    (LinearPMap.ker.{0, 0, u_1, u_1}
      (ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd))
    (LinearPMap.ker.{0, 0, u_1, u_2} D)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closedGradientOperator_nonnegative

[theorem declaration](../../ConjectureD/Analytic/DirichletGradient.lean#L40)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosed.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D))
  (u :
    ↥(LinearPMap.domain.{0, 0, u_1, u_1}
        (ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd))),
  LE.le.{0} 0
    (Inner.inner.{0, u_1} ℂ
        (↑(ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd) u) ↑u).re
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closedGradientOperator_representation

[theorem declaration](../../ConjectureD/Analytic/DirichletGradient.lean#L55)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosed.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D))
  (u :
    ↥(LinearPMap.domain.{0, 0, u_1, u_1}
        (ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd)))
  (v : ↥(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  Eq.{1}
    (Inner.inner.{0, u_1} ℂ
      (↑(ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd) u) ↑v)
    (Inner.inner.{0, u_2} ℂ
      (↑D
        (Subtype.mk.{u_1 + 1} (↑u)
          (ConjectureD.Analytic.Dirichlet.closedGradientOperator_domain_le.{u_1, u_2} D hD hd
            (Subtype.property.{u_1 + 1} u))))
      (↑D v))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.closedGradientOperator_value

[theorem declaration](../../ConjectureD/Analytic/DirichletGradient.lean#L89)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : CompleteSpace.{u_1} H]
  [inst_3 : NormedAddCommGroup.{u_2} G] [inst_4 : InnerProductSpace.{0, u_2} ℂ G]
  [inst_5 : CompleteSpace.{u_2} G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (hD : LinearPMap.IsClosed.{0, u_1, u_2} D)
  (hd : Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D))
  (u : ↥(LinearPMap.domain.{0, 0, u_1, u_2} D))
  (hu :
    Membership.mem.{u_2, u_2}
      (LinearPMap.domain.{0, 0, u_2, u_1} (LinearPMap.adjoint.{0, u_1, u_2} D)) (↑D u)),
  Eq.{u_1 + 1}
    (↑(ConjectureD.Analytic.Dirichlet.closedGradientOperator.{u_1, u_2} D hD hd)
      (Subtype.mk.{u_1 + 1} (↑u)
        ((ConjectureD.Analytic.Dirichlet.closedGradientOperator_domain_iff.{u_1, u_2} D hD hd u).mpr
          hu)))
    (↑(LinearPMap.adjoint.{0, u_1, u_2} D) (Subtype.mk.{u_2 + 1} (↑D u) hu))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.embedding_norm_le

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L55)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H),
  LE.le.{0} (Norm.norm.{max u_1 u_2} i) 1 →
    ∀ (u : V), LE.le.{0} (Norm.norm.{u_2} (i u)) (Norm.norm.{u_1} u)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.existsUnique_formSolution

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L89)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [CompleteSpace.{u_1} V] [CompleteSpace.{u_2} H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) (f : H),
  ExistsUnique.{u_1 + 1} fun (u : V) =>
    ∀ (v : V),
      Eq.{1}
        (HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u v)
          (Inner.inner.{0, u_2} ℂ (i u) (i v)))
        (Inner.inner.{0, u_2} ℂ f (i v))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formEnergy

[definition declaration](../../ConjectureD/Analytic/DirichletForm.lean#L27)

```lean
{V : Type u_1} →
  {H : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} V] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ V] →
        [inst_2 : NormedAddCommGroup.{u_2} H] →
          [inst_3 : InnerProductSpace.{0, u_2} ℂ H] →
            ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H → V → V → ℂ
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {V : Type u_1} {H : Type u_2} [NormedAddCommGroup.{u_1} V] [InnerProductSpace.{0, u_1} ℂ V]
    [NormedAddCommGroup.{u_2} H] [InnerProductSpace.{0, u_2} ℂ H]
    (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) (u v : V) =>
  HSub.hSub.{0, 0, 0} (Inner.inner.{0, u_1} ℂ u v) (Inner.inner.{0, u_2} ℂ (i u) (i v))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formEnergy_add_mass

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L49)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) (u : V),
  Eq.{1}
    (HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u u).re
      (HPow.hPow.{0, 0, 0} (Norm.norm.{u_2} (i u)) 2))
    (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} u) 2)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formEnergy_add_right

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L35)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) (u v w : V),
  Eq.{1} (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u (HAdd.hAdd.{u_1, u_1, u_1} v w))
    (HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u v)
      (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u w))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formEnergy_conj_symm

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L31)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) (u v : V),
  Eq.{1} ((starRingEnd.{0} ℂ) (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u v))
    (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i v u)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formEnergy_nonneg

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L58)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H),
  LE.le.{0} (Norm.norm.{max u_1 u_2} i) 1 →
    ∀ (u : V), LE.le.{0} 0 (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u u).re
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formEnergy_self

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L45)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) (u : V),
  Eq.{1} (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u u).re
    (HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} u) 2)
      (HPow.hPow.{0, 0, 0} (Norm.norm.{u_2} (i u)) 2))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formEnergy_smul_right

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L40)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) (u v : V) (a : ℂ),
  Eq.{1} (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u (HSMul.hSMul.{0, u_1, u_1} a v))
    (HMul.hMul.{0, 0, 0} a (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u v))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formObjective

[definition declaration](../../ConjectureD/Analytic/DirichletForm.lean#L255)

```lean
{V : Type u_1} →
  {H : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} V] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ V] →
        [inst_2 : NormedAddCommGroup.{u_2} H] →
          [inst_3 : InnerProductSpace.{0, u_2} ℂ H] →
            ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H → H → V → ℝ
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {V : Type u_1} {H : Type u_2} [NormedAddCommGroup.{u_1} V] [InnerProductSpace.{0, u_1} ℂ V]
    [NormedAddCommGroup.{u_2} H] [InnerProductSpace.{0, u_2} ℂ H]
    (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) (f : H) (u : V) =>
  HSub.hSub.{0, 0, 0}
    (HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u u).re
      (HPow.hPow.{0, 0, 0} (Norm.norm.{u_2} (i u)) 2))
    (HMul.hMul.{0, 0, 0} 2 (Inner.inner.{0, u_2} ℂ f (i u)).re)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formObjective_eq

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L259)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (f : H) (u : V),
  Eq.{1} (ConjectureD.Analytic.Dirichlet.formObjective.{u_1, u_2} i f u)
    (HSub.hSub.{0, 0, 0}
      (HPow.hPow.{0, 0, 0}
        (Norm.norm.{u_1}
          (HSub.hSub.{u_1, u_1, u_1} u
            ((ConjectureD.Analytic.Dirichlet.formSolution.{u_1, u_2} i) f)))
        2)
      (HPow.hPow.{0, 0, 0}
        (Norm.norm.{u_1} ((ConjectureD.Analytic.Dirichlet.formSolution.{u_1, u_2} i) f)) 2))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formObjective_minimizer_iff

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L264)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (f : H) (u : V),
  (∀ (v : V),
      LE.le.{0} (ConjectureD.Analytic.Dirichlet.formObjective.{u_1, u_2} i f u)
        (ConjectureD.Analytic.Dirichlet.formObjective.{u_1, u_2} i f v)) ↔
    Eq.{u_1 + 1} u ((ConjectureD.Analytic.Dirichlet.formSolution.{u_1, u_2} i) f)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperator

[definition declaration](../../ConjectureD/Analytic/DirichletForm.lean#L128)

```lean
{V : Type u_1} →
  {H : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} V] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ V] →
        [inst_2 : NormedAddCommGroup.{u_2} H] →
          [inst_3 : InnerProductSpace.{0, u_2} ℂ H] →
            [CompleteSpace.{u_1} V] →
              [CompleteSpace.{u_2} H] →
                (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) →
                  DenseRange.{u_2, u_1} ⇑i → LinearPMap.{0, 0, u_2, u_2} (RingHom.id.{0} ℂ) H H
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {V : Type u_1} {H : Type u_2} [NormedAddCommGroup.{u_1} V] [InnerProductSpace.{0, u_1} ℂ V]
    [NormedAddCommGroup.{u_2} H] [InnerProductSpace.{0, u_2} ℂ H] [CompleteSpace.{u_1} V]
    [CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
    (hi : DenseRange.{u_2, u_1} ⇑i) =>
  ConjectureD.Analytic.Dirichlet.inverseShift.{0, u_2}
    (ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i)
    (ConjectureD.Analytic.Dirichlet.formResolvent_injective.{u_1, u_2} i hi)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperatorLift

[definition declaration](../../ConjectureD/Analytic/DirichletForm.lean#L153)

```lean
{V : Type u_1} →
  {H : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} V] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ V] →
        [inst_2 : NormedAddCommGroup.{u_2} H] →
          [inst_3 : InnerProductSpace.{0, u_2} ℂ H] →
            [inst_4 : CompleteSpace.{u_1} V] →
              [inst_5 : CompleteSpace.{u_2} H] →
                (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) →
                  (hi : DenseRange.{u_2, u_1} ⇑i) →
                    ↥(LinearPMap.domain.{0, 0, u_2, u_2}
                          (ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi)) →
                      V
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {V : Type u_1} {H : Type u_2} [NormedAddCommGroup.{u_1} V] [InnerProductSpace.{0, u_1} ℂ V]
    [NormedAddCommGroup.{u_2} H] [InnerProductSpace.{0, u_2} ℂ H] [CompleteSpace.{u_1} V]
    [CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
    (hi : DenseRange.{u_2, u_1} ⇑i)
    (u :
      ↥(LinearPMap.domain.{0, 0, u_2, u_2}
          (ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi))) =>
  (ConjectureD.Analytic.Dirichlet.formSolution.{u_1, u_2} i)
    (HAdd.hAdd.{u_2, u_2, u_2} (↑(ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi) u)
      ↑u)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperatorLift_embedding

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L158)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (hi : DenseRange.{u_2, u_1} ⇑i)
  (u :
    ↥(LinearPMap.domain.{0, 0, u_2, u_2}
        (ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi))),
  Eq.{u_2 + 1} (i (ConjectureD.Analytic.Dirichlet.formOperatorLift.{u_1, u_2} i hi u)) ↑u
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperator_apply_resolvent

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L147)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (hi : DenseRange.{u_2, u_1} ⇑i) (f : H),
  Eq.{u_2 + 1}
    (HAdd.hAdd.{u_2, u_2, u_2}
      (↑(ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi)
        (Subtype.mk.{u_2 + 1} ((ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i) f)
          (LinearMap.mem_range_self.{0, 0, u_2, u_2}
            (↑(ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i)) f)))
      ((ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i) f))
    f
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperator_dense_domain

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L144)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (hi : DenseRange.{u_2, u_1} ⇑i),
  Dense.{u_2}
    ↑(LinearPMap.domain.{0, 0, u_2, u_2}
        (ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperator_domain

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L133)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (hi : DenseRange.{u_2, u_1} ⇑i),
  Eq.{u_2 + 1}
    (LinearPMap.domain.{0, 0, u_2, u_2}
      (ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi))
    (LinearMap.range.{0, 0, u_2, u_2} ↑(ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperator_domain_iff

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L182)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (hi : DenseRange.{u_2, u_1} ⇑i),
  Function.Injective.{u_1 + 1, u_2 + 1} ⇑i →
    ∀ (u : V),
      Membership.mem.{u_2, u_2}
          (LinearPMap.domain.{0, 0, u_2, u_2}
            (ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi))
          (i u) ↔
        ∃ (f : H),
          ∀ (v : V),
            Eq.{1} (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u v)
              (Inner.inner.{0, u_2} ℂ f (i v))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperator_isClosed

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L141)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (hi : DenseRange.{u_2, u_1} ⇑i),
  LinearPMap.IsClosed.{0, u_2, u_2} (ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperator_isSelfAdjoint

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L136)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (hi : DenseRange.{u_2, u_1} ⇑i),
  IsSelfAdjoint.{u_2} (ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperator_nonnegative

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L174)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (hi : DenseRange.{u_2, u_1} ⇑i),
  LE.le.{0} (Norm.norm.{max u_1 u_2} i) 1 →
    ∀
      (u :
        ↥(LinearPMap.domain.{0, 0, u_2, u_2}
            (ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi))),
      LE.le.{0} 0
        (Inner.inner.{0, u_2} ℂ (↑(ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi) u)
            ↑u).re
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperator_representation

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L162)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (hi : DenseRange.{u_2, u_1} ⇑i)
  (u :
    ↥(LinearPMap.domain.{0, 0, u_2, u_2}
        (ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi)))
  (v : V),
  Eq.{1}
    (Inner.inner.{0, u_2} ℂ (↑(ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi) u)
      (i v))
    (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i
      (ConjectureD.Analytic.Dirichlet.formOperatorLift.{u_1, u_2} i hi u) v)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formOperator_value_of_weak

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L206)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (hi : DenseRange.{u_2, u_1} ⇑i) (hinj : Function.Injective.{u_1 + 1, u_2 + 1} ⇑i) (u : V) (f : H)
  (hf :
    ∀ (v : V),
      Eq.{1} (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u v)
        (Inner.inner.{0, u_2} ℂ f (i v))),
  Eq.{u_2 + 1}
    (↑(ConjectureD.Analytic.Dirichlet.formOperator.{u_1, u_2} i hi)
      (Subtype.mk.{u_2 + 1} (i u)
        ((ConjectureD.Analytic.Dirichlet.formOperator_domain_iff.{u_1, u_2} i hi hinj u).mpr
          (Exists.intro.{u_2 + 1} f hf))))
    f
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formResolvent

[definition declaration](../../ConjectureD/Analytic/DirichletForm.lean#L69)

```lean
{V : Type u_1} →
  {H : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} V] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ V] →
        [inst_2 : NormedAddCommGroup.{u_2} H] →
          [inst_3 : InnerProductSpace.{0, u_2} ℂ H] →
            [CompleteSpace.{u_1} V] →
              [CompleteSpace.{u_2} H] →
                ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H →
                  ContinuousLinearMap.{0, 0, u_2, u_2} (RingHom.id.{0} ℂ) H H
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {V : Type u_1} {H : Type u_2} [NormedAddCommGroup.{u_1} V] [InnerProductSpace.{0, u_1} ℂ V]
    [NormedAddCommGroup.{u_2} H] [InnerProductSpace.{0, u_2} ℂ H] [CompleteSpace.{u_1} V]
    [CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) =>
  ContinuousLinearMap.comp.{0, 0, 0, u_2, u_1, u_2} i (ContinuousLinearMap.adjoint.{0, u_1, u_2} i)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formResolvent_apply

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L72)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (f : H),
  Eq.{u_2 + 1} ((ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i) f)
    (i ((ConjectureD.Analytic.Dirichlet.formSolution.{u_1, u_2} i) f))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formResolvent_denseRange

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L113)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H),
  DenseRange.{u_2, u_1} ⇑i →
    DenseRange.{u_2, u_2} ⇑(ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formResolvent_injective

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L109)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H),
  DenseRange.{u_2, u_1} ⇑i →
    Function.Injective.{u_2 + 1, u_2 + 1}
      ⇑(ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formResolvent_isPositive

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L95)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H),
  ContinuousLinearMap.IsPositive.{0, u_2}
    (ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formResolvent_isSelfAdjoint

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L98)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H),
  IsSelfAdjoint.{u_2} (ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formResolvent_norm_le_one

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L121)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H),
  LE.le.{0} (Norm.norm.{max u_1 u_2} i) 1 →
    LE.le.{0} (Norm.norm.{u_2} (ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i)) 1
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formSolution

[definition declaration](../../ConjectureD/Analytic/DirichletForm.lean#L66)

```lean
{V : Type u_1} →
  {H : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} V] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ V] →
        [inst_2 : NormedAddCommGroup.{u_2} H] →
          [inst_3 : InnerProductSpace.{0, u_2} ℂ H] →
            [CompleteSpace.{u_1} V] →
              [CompleteSpace.{u_2} H] →
                ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H →
                  ContinuousLinearMap.{0, 0, u_2, u_1} (RingHom.id.{0} ℂ) H V
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {V : Type u_1} {H : Type u_2} [NormedAddCommGroup.{u_1} V] [InnerProductSpace.{0, u_1} ℂ V]
    [NormedAddCommGroup.{u_2} H] [InnerProductSpace.{0, u_2} ℂ H] [CompleteSpace.{u_1} V]
    [CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H) =>
  ContinuousLinearMap.adjoint.{0, u_1, u_2} i
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formSolution_injective

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L101)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H]
  (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H),
  DenseRange.{u_2, u_1} ⇑i →
    Function.Injective.{u_2 + 1, u_1 + 1}
      ⇑(ConjectureD.Analytic.Dirichlet.formSolution.{u_1, u_2} i)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formSolution_unique

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L82)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (f : H) (u : V),
  (∀ (v : V),
      Eq.{1}
        (HAdd.hAdd.{0, 0, 0} (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i u v)
          (Inner.inner.{0, u_2} ℂ (i u) (i v)))
        (Inner.inner.{0, u_2} ℂ f (i v))) →
    Eq.{u_1 + 1} u ((ConjectureD.Analytic.Dirichlet.formSolution.{u_1, u_2} i) f)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.formSolution_weak

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L75)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (f : H) (v : V),
  Eq.{1}
    (HAdd.hAdd.{0, 0, 0}
      (ConjectureD.Analytic.Dirichlet.formEnergy.{u_1, u_2} i
        ((ConjectureD.Analytic.Dirichlet.formSolution.{u_1, u_2} i) f) v)
      (Inner.inner.{0, u_2} ℂ ((ConjectureD.Analytic.Dirichlet.formResolvent.{u_1, u_2} i) f)
        (i v)))
    (Inner.inner.{0, u_2} ℂ f (i v))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.form_variational_eq_lower_bound_iff

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L233)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (f : H) (u : V),
  Eq.{1}
      (HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} u) 2)
        (HMul.hMul.{0, 0, 0} 2 (Inner.inner.{0, u_2} ℂ f (i u)).re))
      (Neg.neg.{0}
        (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} ((ContinuousLinearMap.adjoint.{0, u_1, u_2} i) f))
          2)) ↔
    Eq.{u_1 + 1} u ((ContinuousLinearMap.adjoint.{0, u_1, u_2} i) f)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.form_variational_identity

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L219)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (f : H) (u : V),
  Eq.{1}
    (HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} u) 2)
      (HMul.hMul.{0, 0, 0} 2 (Inner.inner.{0, u_2} ℂ f (i u)).re))
    (HSub.hSub.{0, 0, 0}
      (HPow.hPow.{0, 0, 0}
        (Norm.norm.{u_1}
          (HSub.hSub.{u_1, u_1, u_1} u ((ContinuousLinearMap.adjoint.{0, u_1, u_2} i) f)))
        2)
      (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} ((ContinuousLinearMap.adjoint.{0, u_1, u_2} i) f)) 2))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.form_variational_lower_bound

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L227)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (f : H) (u : V),
  LE.le.{0}
    (Neg.neg.{0}
      (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} ((ContinuousLinearMap.adjoint.{0, u_1, u_2} i) f)) 2))
    (HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} u) 2)
      (HMul.hMul.{0, 0, 0} 2 (Inner.inner.{0, u_2} ℂ f (i u)).re))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.form_variational_minimizer_iff

[theorem declaration](../../ConjectureD/Analytic/DirichletForm.lean#L240)

```lean
∀ {V : Type u_1} {H : Type u_2} [inst : NormedAddCommGroup.{u_1} V]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ V] [inst_2 : NormedAddCommGroup.{u_2} H]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ H] [inst_4 : CompleteSpace.{u_1} V]
  [inst_5 : CompleteSpace.{u_2} H] (i : ContinuousLinearMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) V H)
  (f : H) (u : V),
  (∀ (v : V),
      LE.le.{0}
        (HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} u) 2)
          (HMul.hMul.{0, 0, 0} 2 (Inner.inner.{0, u_2} ℂ f (i u)).re))
        (HSub.hSub.{0, 0, 0} (HPow.hPow.{0, 0, 0} (Norm.norm.{u_1} v) 2)
          (HMul.hMul.{0, 0, 0} 2 (Inner.inner.{0, u_2} ℂ f (i v)).re))) ↔
    Eq.{u_1 + 1} u ((ContinuousLinearMap.adjoint.{0, u_1, u_2} i) f)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientClosure_apply_core

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L92)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (u : ↥(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  Eq.{u_2 + 1}
    (↑(LinearPMap.closure.{0, u_1, u_2} D)
      (Subtype.mk.{u_1 + 1} (↑u)
        ((LinearPMap.le_closure.{0, u_1, u_2} D).left (Subtype.property.{u_1 + 1} u))))
    (↑D u)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientClosure_dense_domain

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L29)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G),
  Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D) →
    Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientClosure_graph

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L42)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G),
  LinearPMap.IsClosable.{0, u_1, u_2} D →
    Eq.{max (u_1 + 1) (u_2 + 1)}
      (Submodule.topologicalClosure.{0, max u_1 u_2} (LinearPMap.graph.{0, u_1, u_2} D))
      (LinearPMap.graph.{0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientClosure_hasCore

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L71)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G),
  LinearPMap.HasCore.{0, u_1, u_2} (LinearPMap.closure.{0, u_1, u_2} D)
    (LinearPMap.domain.{0, 0, u_1, u_2} D)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientEmbedding

[definition declaration](../../ConjectureD/Analytic/GradientGraph.lean#L36)

```lean
{H : Type u_1} →
  {G : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} H] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ H] →
        [inst_2 : NormedAddCommGroup.{u_2} G] →
          [inst_3 : InnerProductSpace.{0, u_2} ℂ G] →
            (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G) →
              ContinuousLinearMap.{0, 0, max u_1 u_2, u_1} (RingHom.id.{0} ℂ)
                (↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)) H
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {H : Type u_1} {G : Type u_2} [NormedAddCommGroup.{u_1} H] [InnerProductSpace.{0, u_1} ℂ H]
    [NormedAddCommGroup.{u_2} G] [InnerProductSpace.{0, u_2} ℂ G]
    (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G) =>
  ContinuousLinearMap.comp.{0, 0, 0, max u_1 u_2, max u_1 u_2, u_1}
    (WithLp.fstL.{0, u_1, u_2} 2 ℂ H G)
    (Submodule.subtypeL.{0, max u_1 u_2}
      (ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientEmbedding_denseRange

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L89)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G),
  Dense.{u_1} ↑(LinearPMap.domain.{0, 0, u_1, u_2} D) →
    DenseRange.{u_1, max u_1 u_2} ⇑(ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientEmbedding_injective

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L67)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G),
  Function.Injective.{max (u_1 + 1) (u_2 + 1), u_1 + 1}
    ⇑(ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientEmbedding_lift

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L48)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (x : ↥(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  Eq.{u_1 + 1}
    ((ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D)
      (ConjectureD.Analytic.Dirichlet.gradientLift.{u_1, u_2} D x))
    ↑x
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientEmbedding_mem_domain

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L54)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (u : ↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)),
  Membership.mem.{u_1, u_1} (LinearPMap.domain.{0, 0, u_1, u_2} D)
    ((ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D) u)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientEmbedding_norm_le

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L95)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (u : ↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)),
  LE.le.{0} (Norm.norm.{u_1} ((ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D) u))
    (Norm.norm.{max u_1 u_2} u)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientEmbedding_norm_le_one

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L103)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G),
  LE.le.{0}
    (Norm.norm.{max u_1 u_2} (ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D)) 1
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientEmbedding_range

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L80)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G),
  Eq.{u_1 + 1}
    (Set.range.{u_1, max (u_1 + 1) (u_2 + 1)}
      ⇑(ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D))
    ↑(LinearPMap.domain.{0, 0, u_1, u_2} D)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientGraph

[definition declaration](../../ConjectureD/Analytic/GradientGraph.lean#L23)

```lean
{H : Type u_1} →
  {G : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} H] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ H] →
        [inst_2 : NormedAddCommGroup.{u_2} G] →
          [inst_3 : InnerProductSpace.{0, u_2} ℂ G] →
            LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G →
              Submodule.{0, max u_2 u_1} ℂ (WithLp.{max u_2 u_1} 2 (Prod.{u_1, u_2} H G))
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {H : Type u_1} {G : Type u_2} [NormedAddCommGroup.{u_1} H] [InnerProductSpace.{0, u_1} ℂ H]
    [NormedAddCommGroup.{u_2} G] [InnerProductSpace.{0, u_2} ℂ G]
    (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G) =>
  Submodule.comap.{0, 0, max u_1 u_2, max u_1 u_2}
    (↑(WithLp.linearEquiv.{0, max u_2 u_1} 2 ℂ (Prod.{u_1, u_2} H G)))
    (LinearPMap.graph.{0, u_1, u_2} D)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientGraph_completeSpace

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L31)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] [CompleteSpace.{u_1} H] [CompleteSpace.{u_2} G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G),
  LinearPMap.IsClosed.{0, u_1, u_2} D →
    CompleteSpace.{max u_1 u_2} ↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientGraph_inner

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L115)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (u v : ↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)),
  Eq.{1} (Inner.inner.{0, max u_1 u_2} ℂ u v)
    (HAdd.hAdd.{0, 0, 0}
      (Inner.inner.{0, u_1} ℂ ((ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D) u)
        ((ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D) v))
      (Inner.inner.{0, u_2} ℂ ((ConjectureD.Analytic.Dirichlet.gradientValue.{u_1, u_2} D) u)
        ((ConjectureD.Analytic.Dirichlet.gradientValue.{u_1, u_2} D) v)))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientGraph_isClosed

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L27)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G),
  LinearPMap.IsClosed.{0, u_1, u_2} D →
    IsClosed.{max u_1 u_2} ↑(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientGraph_norm_sq

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L119)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (u : ↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)),
  Eq.{1} (HPow.hPow.{0, 0, 0} (Norm.norm.{max u_1 u_2} u) 2)
    (HAdd.hAdd.{0, 0, 0}
      (HPow.hPow.{0, 0, 0}
        (Norm.norm.{u_1} ((ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D) u)) 2)
      (HPow.hPow.{0, 0, 0}
        (Norm.norm.{u_2} ((ConjectureD.Analytic.Dirichlet.gradientValue.{u_1, u_2} D) u)) 2))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientLift

[definition declaration](../../ConjectureD/Analytic/GradientGraph.lean#L44)

```lean
{H : Type u_1} →
  {G : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} H] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ H] →
        [inst_2 : NormedAddCommGroup.{u_2} G] →
          [inst_3 : InnerProductSpace.{0, u_2} ℂ G] →
            (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G) →
              ↥(LinearPMap.domain.{0, 0, u_1, u_2} D) →
                ↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {H : Type u_1} {G : Type u_2} [NormedAddCommGroup.{u_1} H] [InnerProductSpace.{0, u_1} ℂ H]
    [NormedAddCommGroup.{u_2} G] [InnerProductSpace.{0, u_2} ℂ G]
    (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
    (x : ↥(LinearPMap.domain.{0, 0, u_1, u_2} D)) =>
  Subtype.mk.{max (u_1 + 1) (u_2 + 1)}
    (WithLp.toLp.{max u_1 u_2} 2 (Prod.mk.{u_1, u_2} (↑x) (↑D x)))
    (ConjectureD.Analytic.Dirichlet.gradientLift._proof_1.{u_2, u_1} D x)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientLift_embedding

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L76)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (u : ↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)),
  Eq.{max (u_1 + 1) (u_2 + 1)}
    (ConjectureD.Analytic.Dirichlet.gradientLift.{u_1, u_2} D
      (Subtype.mk.{u_1 + 1} ((ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D) u)
        (ConjectureD.Analytic.Dirichlet.gradientEmbedding_mem_domain.{u_1, u_2} D u)))
    u
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientValue

[definition declaration](../../ConjectureD/Analytic/GradientGraph.lean#L40)

```lean
{H : Type u_1} →
  {G : Type u_2} →
    [inst : NormedAddCommGroup.{u_1} H] →
      [inst_1 : InnerProductSpace.{0, u_1} ℂ H] →
        [inst_2 : NormedAddCommGroup.{u_2} G] →
          [inst_3 : InnerProductSpace.{0, u_2} ℂ G] →
            (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G) →
              ContinuousLinearMap.{0, 0, max u_1 u_2, u_2} (RingHom.id.{0} ℂ)
                (↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)) G
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {H : Type u_1} {G : Type u_2} [NormedAddCommGroup.{u_1} H] [InnerProductSpace.{0, u_1} ℂ H]
    [NormedAddCommGroup.{u_2} G] [InnerProductSpace.{0, u_2} ℂ G]
    (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G) =>
  ContinuousLinearMap.comp.{0, 0, 0, max u_1 u_2, max u_1 u_2, u_2}
    (WithLp.sndL.{0, u_1, u_2} 2 ℂ H G)
    (Submodule.subtypeL.{0, max u_1 u_2}
      (ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientValue_apply

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L62)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (u : ↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)),
  Eq.{u_2 + 1} ((ConjectureD.Analytic.Dirichlet.gradientValue.{u_1, u_2} D) u)
    (↑D
      (Subtype.mk.{u_1 + 1} ((ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D) u)
        (ConjectureD.Analytic.Dirichlet.gradientEmbedding_mem_domain.{u_1, u_2} D u)))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientValue_lift

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L51)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (x : ↥(LinearPMap.domain.{0, 0, u_1, u_2} D)),
  Eq.{u_2 + 1}
    ((ConjectureD.Analytic.Dirichlet.gradientValue.{u_1, u_2} D)
      (ConjectureD.Analytic.Dirichlet.gradientLift.{u_1, u_2} D x))
    (↑D x)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientValue_norm_le

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L99)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (u : ↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)),
  LE.le.{0} (Norm.norm.{u_2} ((ConjectureD.Analytic.Dirichlet.gradientValue.{u_1, u_2} D) u))
    (Norm.norm.{max u_1 u_2} u)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradientValue_norm_le_one

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L109)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G),
  LE.le.{0} (Norm.norm.{max u_1 u_2} (ConjectureD.Analytic.Dirichlet.gradientValue.{u_1, u_2} D)) 1
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradient_formEnergy

[theorem declaration](../../ConjectureD/Analytic/GradientGraph.lean#L123)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (u v : ↥(ConjectureD.Analytic.Dirichlet.gradientGraph.{u_1, u_2} D)),
  Eq.{1}
    (ConjectureD.Analytic.Dirichlet.formEnergy.{max u_1 u_2, u_1}
      (ConjectureD.Analytic.Dirichlet.gradientEmbedding.{u_1, u_2} D) u v)
    (Inner.inner.{0, u_2} ℂ ((ConjectureD.Analytic.Dirichlet.gradientValue.{u_1, u_2} D) u)
      ((ConjectureD.Analytic.Dirichlet.gradientValue.{u_1, u_2} D) v))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.gradient_isClosable_of_formalAdjoint

[theorem declaration](../../ConjectureD/Analytic/DirichletCore.lean#L22)

```lean
∀ {H : Type u_1} {G : Type u_2} [inst : NormedAddCommGroup.{u_1} H]
  [inst_1 : InnerProductSpace.{0, u_1} ℂ H] [inst_2 : NormedAddCommGroup.{u_2} G]
  [inst_3 : InnerProductSpace.{0, u_2} ℂ G] [CompleteSpace.{u_2} G]
  (D : LinearPMap.{0, 0, u_1, u_2} (RingHom.id.{0} ℂ) H G)
  (S : LinearPMap.{0, 0, u_2, u_1} (RingHom.id.{0} ℂ) G H),
  Dense.{u_2} ↑(LinearPMap.domain.{0, 0, u_2, u_1} S) →
    LinearPMap.IsFormalAdjoint.{0, u_1, u_2} D S → LinearPMap.IsClosable.{0, u_1, u_2} D
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.inverseShift

[definition declaration](../../ConjectureD/Analytic/DirichletInverse.lean#L21)

```lean
{𝕜 : Type u_1} →
  {H : Type u_2} →
    [inst : RCLike.{u_1} 𝕜] →
      [inst_1 : NormedAddCommGroup.{u_2} H] →
        [inst_2 : InnerProductSpace.{u_1, u_2} 𝕜 H] →
          (T : ContinuousLinearMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H) →
            Function.Injective.{u_2 + 1, u_2 + 1} ⇑T →
              LinearPMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H
```

Universe parameters: `u_1`, `u_2`.

Definition:

```lean
fun {𝕜 : Type u_1} {H : Type u_2} [RCLike.{u_1} 𝕜] [NormedAddCommGroup.{u_2} H]
    [InnerProductSpace.{u_1, u_2} 𝕜 H]
    (T : ContinuousLinearMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H)
    (hT : Function.Injective.{u_2 + 1, u_2 + 1} ⇑T) =>
  LinearPMap.mk.{u_1, u_1, u_2, u_2} (LinearMap.range.{u_1, u_1, u_2, u_2} ↑T)
    (HSub.hSub.{u_2, u_2, u_2}
      (↑(LinearEquiv.symm.{u_1, u_1, u_2, u_2}
          (LinearEquiv.ofInjective.{u_1, u_1, u_2, u_2} (↑T) hT)))
      (Submodule.subtype.{u_1, u_2} (LinearMap.range.{u_1, u_1, u_2, u_2} ↑T)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.inverseShift_apply

[theorem declaration](../../ConjectureD/Analytic/DirichletInverse.lean#L31)

```lean
∀ {𝕜 : Type u_1} {H : Type u_2} [inst : RCLike.{u_1} 𝕜] [inst_1 : NormedAddCommGroup.{u_2} H]
  [inst_2 : InnerProductSpace.{u_1, u_2} 𝕜 H]
  (T : ContinuousLinearMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H)
  (hT : Function.Injective.{u_2 + 1, u_2 + 1} ⇑T)
  (x :
    ↥(LinearPMap.domain.{u_1, u_1, u_2, u_2}
        (ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT))),
  Eq.{u_2 + 1} (↑(ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT) x)
    (HSub.hSub.{u_2, u_2, u_2}
      ((LinearEquiv.symm.{u_1, u_1, u_2, u_2}
          (LinearEquiv.ofInjective.{u_1, u_1, u_2, u_2} (↑T) hT))
        x)
      ↑x)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.inverseShift_apply_range

[theorem declaration](../../ConjectureD/Analytic/DirichletInverse.lean#L35)

```lean
∀ {𝕜 : Type u_1} {H : Type u_2} [inst : RCLike.{u_1} 𝕜] [inst_1 : NormedAddCommGroup.{u_2} H]
  [inst_2 : InnerProductSpace.{u_1, u_2} 𝕜 H]
  (T : ContinuousLinearMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H)
  (hT : Function.Injective.{u_2 + 1, u_2 + 1} ⇑T) (x : H),
  Eq.{u_2 + 1}
    (↑(ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT)
      (Subtype.mk.{u_2 + 1} (T x) (LinearMap.mem_range_self.{u_1, u_1, u_2, u_2} (↑T) x)))
    (HSub.hSub.{u_2, u_2, u_2} x (T x))
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.inverseShift_apply_range_add

[theorem declaration](../../ConjectureD/Analytic/DirichletInverse.lean#L42)

```lean
∀ {𝕜 : Type u_1} {H : Type u_2} [inst : RCLike.{u_1} 𝕜] [inst_1 : NormedAddCommGroup.{u_2} H]
  [inst_2 : InnerProductSpace.{u_1, u_2} 𝕜 H]
  (T : ContinuousLinearMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H)
  (hT : Function.Injective.{u_2 + 1, u_2 + 1} ⇑T) (x : H),
  Eq.{u_2 + 1}
    (HAdd.hAdd.{u_2, u_2, u_2}
      (↑(ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT)
        (Subtype.mk.{u_2 + 1} (T x) (LinearMap.mem_range_self.{u_1, u_1, u_2, u_2} (↑T) x)))
      (T x))
    x
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.inverseShift_domain

[theorem declaration](../../ConjectureD/Analytic/DirichletInverse.lean#L27)

```lean
∀ {𝕜 : Type u_1} {H : Type u_2} [inst : RCLike.{u_1} 𝕜] [inst_1 : NormedAddCommGroup.{u_2} H]
  [inst_2 : InnerProductSpace.{u_1, u_2} 𝕜 H]
  (T : ContinuousLinearMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H)
  (hT : Function.Injective.{u_2 + 1, u_2 + 1} ⇑T),
  Eq.{u_2 + 1}
    (LinearPMap.domain.{u_1, u_1, u_2, u_2}
      (ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT))
    (LinearMap.range.{u_1, u_1, u_2, u_2} ↑T)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.inverseShift_image_apply_add

[theorem declaration](../../ConjectureD/Analytic/DirichletInverse.lean#L46)

```lean
∀ {𝕜 : Type u_1} {H : Type u_2} [inst : RCLike.{u_1} 𝕜] [inst_1 : NormedAddCommGroup.{u_2} H]
  [inst_2 : InnerProductSpace.{u_1, u_2} 𝕜 H]
  (T : ContinuousLinearMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H)
  (hT : Function.Injective.{u_2 + 1, u_2 + 1} ⇑T)
  (x :
    ↥(LinearPMap.domain.{u_1, u_1, u_2, u_2}
        (ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT))),
  Eq.{u_2 + 1}
    (T
      (HAdd.hAdd.{u_2, u_2, u_2} (↑(ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT) x)
        ↑x))
    ↑x
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.inverseShift_isClosed

[theorem declaration](../../ConjectureD/Analytic/DirichletInverse.lean#L98)

```lean
∀ {𝕜 : Type u_1} {H : Type u_2} [inst : RCLike.{u_1} 𝕜] [inst_1 : NormedAddCommGroup.{u_2} H]
  [inst_2 : InnerProductSpace.{u_1, u_2} 𝕜 H] [CompleteSpace.{u_2} H]
  (T : ContinuousLinearMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H)
  (hT : Function.Injective.{u_2 + 1, u_2 + 1} ⇑T),
  DenseRange.{u_2, u_2} ⇑T →
    LinearMap.IsSymmetric.{u_1, u_2} ↑T →
      LinearPMap.IsClosed.{u_1, u_2, u_2}
        (ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.inverseShift_isFormalAdjoint

[theorem declaration](../../ConjectureD/Analytic/DirichletInverse.lean#L53)

```lean
∀ {𝕜 : Type u_1} {H : Type u_2} [inst : RCLike.{u_1} 𝕜] [inst_1 : NormedAddCommGroup.{u_2} H]
  [inst_2 : InnerProductSpace.{u_1, u_2} 𝕜 H] [inst_3 : CompleteSpace.{u_2} H]
  (T : ContinuousLinearMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H)
  (hT : Function.Injective.{u_2 + 1, u_2 + 1} ⇑T),
  IsSelfAdjoint.{u_2} T →
    LinearPMap.IsFormalAdjoint.{u_1, u_2, u_2}
      (ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT)
      (ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.inverseShift_isSelfAdjoint

[theorem declaration](../../ConjectureD/Analytic/DirichletInverse.lean#L65)

```lean
∀ {𝕜 : Type u_1} {H : Type u_2} [inst : RCLike.{u_1} 𝕜] [inst_1 : NormedAddCommGroup.{u_2} H]
  [inst_2 : InnerProductSpace.{u_1, u_2} 𝕜 H] [inst_3 : CompleteSpace.{u_2} H]
  (T : ContinuousLinearMap.{u_1, u_1, u_2, u_2} (RingHom.id.{u_1} 𝕜) H H)
  (hT : Function.Injective.{u_2 + 1, u_2 + 1} ⇑T),
  DenseRange.{u_2, u_2} ⇑T →
    LinearMap.IsSymmetric.{u_1, u_2} ↑T →
      IsSelfAdjoint.{u_2} (ConjectureD.Analytic.Dirichlet.inverseShift.{u_1, u_2} T hT)
```

Universe parameters: `u_1`, `u_2`.

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.localHyperbolicMeasure

[definition declaration](../../ConjectureD/Analytic/GradientLocalHyperbolic.lean#L18)

```lean
Set.{0} ℂ → MeasureTheory.Measure.{0} ℂ
```

Definition:

```lean
fun (U : Set.{0} ℂ) =>
  MeasureTheory.Measure.withDensity.{0}
    (MeasureTheory.Measure.restrict.{0} MeasureTheory.MeasureSpace.volume.{0} U) fun (z : ℂ) =>
    ENNReal.ofReal (HDiv.hDiv.{0, 0, 0} 1 (HPow.hPow.{0, 0, 0} z.im 2))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.localHyperbolic_integrable_im_sq_mul_iff

[theorem declaration](../../ConjectureD/Analytic/GradientLocalHyperbolic.lean#L35)

```lean
∀ {U : Set.{0} ℂ},
  MeasurableSet.{0} U →
    (∀ (z : ℂ), Membership.mem.{0, 0} U z → LT.lt.{0} 0 z.im) →
      ∀ (h : ℂ → ℂ),
        MeasureTheory.Integrable.{0, 0}
            (fun (z : ℂ) => HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑z.im) 2) (h z))
            (ConjectureD.Analytic.Dirichlet.localHyperbolicMeasure U) ↔
          MeasureTheory.IntegrableOn.{0, 0} h U MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.localHyperbolic_integral_im_sq_mul

[theorem declaration](../../ConjectureD/Analytic/GradientLocalHyperbolic.lean#L22)

```lean
∀ {U : Set.{0} ℂ},
  MeasurableSet.{0} U →
    (∀ (z : ℂ), Membership.mem.{0, 0} U z → LT.lt.{0} 0 z.im) →
      ∀ (h : ℂ → ℂ),
        Eq.{1}
          (∫ (z : ℂ),
            HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑z.im) 2)
              (h z) ∂ConjectureD.Analytic.Dirichlet.localHyperbolicMeasure U)
          (∫ (z : ℂ) in U, h z)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.local_fderiv_mul_test_integrable

[theorem declaration](../../ConjectureD/Analytic/GradientLocalIBP.lean#L33)

```lean
∀ {U : Set.{0} ℂ} {f g : ℂ → ℂ},
  IsOpen.{0} U →
    ContDiffOn.{0, 0, 0} ℝ 1 f U →
      Continuous.{0, 0} g →
        HasCompactSupport.{0, 0} g →
          tsupport.{0, 0} g ⊆ U →
            ∀ (v : ℂ),
              MeasureTheory.Integrable.{0, 0}
                (fun (z : ℂ) => HMul.hMul.{0, 0, 0} ((fderiv.{0, 0, 0} ℝ f z) v) (g z))
                MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.local_hyperbolic_gradient_test_identity

[theorem declaration](../../ConjectureD/Analytic/GradientLocalHyperbolic.lean#L72)

```lean
∀ {U : Set.{0} ℂ} {f g : ℂ → ℂ},
  IsOpen.{0} U →
    (∀ (z : ℂ), Membership.mem.{0, 0} U z → LT.lt.{0} 0 z.im) →
      ContDiffOn.{0, 0, 0} ℝ 1 f U →
        ContDiff.{0, 0, 0} ℝ 1 g →
          HasCompactSupport.{0, 0} g →
            tsupport.{0, 0} g ⊆ U →
              ∀ (v : ℂ),
                Eq.{1}
                  (∫ (z : ℂ),
                    HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑z.im) ((fderiv.{0, 0, 0} ℝ f z) v))
                      (HMul.hMul.{0, 0, 0} (↑z.im)
                        (g z)) ∂ConjectureD.Analytic.Dirichlet.localHyperbolicMeasure U)
                  (Neg.neg.{0}
                    (∫ (z : ℂ),
                      HMul.hMul.{0, 0, 0} (f z)
                        (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑z.im) 2)
                          ((fderiv.{0, 0, 0} ℝ g z)
                            v)) ∂ConjectureD.Analytic.Dirichlet.localHyperbolicMeasure U))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.local_hyperbolic_gradient_test_integrable

[theorem declaration](../../ConjectureD/Analytic/GradientLocalHyperbolic.lean#L49)

```lean
∀ {U : Set.{0} ℂ} {f g : ℂ → ℂ},
  IsOpen.{0} U →
    (∀ (z : ℂ), Membership.mem.{0, 0} U z → LT.lt.{0} 0 z.im) →
      ContDiffOn.{0, 0, 0} ℝ 1 f U →
        ContDiff.{0, 0, 0} ℝ 1 g →
          HasCompactSupport.{0, 0} g →
            tsupport.{0, 0} g ⊆ U →
              ∀ (v : ℂ),
                MeasureTheory.Integrable.{0, 0}
                    (fun (z : ℂ) =>
                      HMul.hMul.{0, 0, 0} (HMul.hMul.{0, 0, 0} (↑z.im) ((fderiv.{0, 0, 0} ℝ f z) v))
                        (HMul.hMul.{0, 0, 0} (↑z.im) (g z)))
                    (ConjectureD.Analytic.Dirichlet.localHyperbolicMeasure U) ∧
                  MeasureTheory.Integrable.{0, 0}
                    (fun (z : ℂ) =>
                      HMul.hMul.{0, 0, 0} (f z)
                        (HMul.hMul.{0, 0, 0} (HPow.hPow.{0, 0, 0} (↑z.im) 2)
                          ((fderiv.{0, 0, 0} ℝ g z) v)))
                    (ConjectureD.Analytic.Dirichlet.localHyperbolicMeasure U)
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.local_integral_fderiv_mul_eq_neg

[theorem declaration](../../ConjectureD/Analytic/GradientLocalIBP.lean#L68)

```lean
∀ {U : Set.{0} ℂ} {f g : ℂ → ℂ},
  IsOpen.{0} U →
    ContDiffOn.{0, 0, 0} ℝ 1 f U →
      ContDiff.{0, 0, 0} ℝ 1 g →
        HasCompactSupport.{0, 0} g →
          tsupport.{0, 0} g ⊆ U →
            ∀ (v : ℂ),
              Eq.{1} (∫ (z : ℂ), HMul.hMul.{0, 0, 0} ((fderiv.{0, 0, 0} ℝ f z) v) (g z))
                (Neg.neg.{0} (∫ (z : ℂ), HMul.hMul.{0, 0, 0} (f z) ((fderiv.{0, 0, 0} ℝ g z) v)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.local_integral_mul_fderiv_eq_neg

[theorem declaration](../../ConjectureD/Analytic/GradientLocalIBP.lean#L53)

```lean
∀ {U : Set.{0} ℂ} {f g : ℂ → ℂ},
  IsOpen.{0} U →
    ContDiffOn.{0, 0, 0} ℝ 1 f U →
      ContDiff.{0, 0, 0} ℝ 1 g →
        HasCompactSupport.{0, 0} g →
          tsupport.{0, 0} g ⊆ U →
            ∀ (v : ℂ),
              Eq.{1} (∫ (z : ℂ), HMul.hMul.{0, 0, 0} (f z) ((fderiv.{0, 0, 0} ℝ g z) v))
                (Neg.neg.{0} (∫ (z : ℂ), HMul.hMul.{0, 0, 0} ((fderiv.{0, 0, 0} ℝ f z) v) (g z)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.local_mul_fderiv_test_integrable

[theorem declaration](../../ConjectureD/Analytic/GradientLocalIBP.lean#L43)

```lean
∀ {U : Set.{0} ℂ} {f g : ℂ → ℂ},
  ContinuousOn.{0, 0} f U →
    ContDiff.{0, 0, 0} ℝ 1 g →
      HasCompactSupport.{0, 0} g →
        tsupport.{0, 0} g ⊆ U →
          ∀ (v : ℂ),
            MeasureTheory.Integrable.{0, 0}
              (fun (z : ℂ) => HMul.hMul.{0, 0, 0} (f z) ((fderiv.{0, 0, 0} ℝ g z) v))
              MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.local_mul_test_integrable

[theorem declaration](../../ConjectureD/Analytic/GradientLocalIBP.lean#L23)

```lean
∀ {U : Set.{0} ℂ} {f g : ℂ → ℂ},
  ContinuousOn.{0, 0} f U →
    Continuous.{0, 0} g →
      HasCompactSupport.{0, 0} g →
        tsupport.{0, 0} g ⊆ U →
          MeasureTheory.Integrable.{0, 0} (fun (z : ℂ) => HMul.hMul.{0, 0, 0} (f z) (g z))
            MeasureTheory.MeasureSpace.volume.{0}
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.

## ConjectureD.Analytic.Dirichlet.local_setIntegral_fderiv_mul_eq_neg

[theorem declaration](../../ConjectureD/Analytic/GradientLocalIBP.lean#L77)

```lean
∀ {U : Set.{0} ℂ} {f g : ℂ → ℂ},
  IsOpen.{0} U →
    ContDiffOn.{0, 0, 0} ℝ 1 f U →
      ContDiff.{0, 0, 0} ℝ 1 g →
        HasCompactSupport.{0, 0} g →
          tsupport.{0, 0} g ⊆ U →
            ∀ (v : ℂ),
              Eq.{1} (∫ (z : ℂ) in U, HMul.hMul.{0, 0, 0} ((fderiv.{0, 0, 0} ℝ f z) v) (g z))
                (Neg.neg.{0}
                  (∫ (z : ℂ) in U, HMul.hMul.{0, 0, 0} (f z) ((fderiv.{0, 0, 0} ℝ g z) v)))
```

Transitive axioms: `propext`, `Classical.choice`, `Quot.sound`.
