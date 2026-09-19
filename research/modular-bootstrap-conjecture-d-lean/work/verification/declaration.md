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
