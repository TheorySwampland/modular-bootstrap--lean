# Actual constant-response weak equation and scalar pencil

The literal constant-source form vector now satisfies the actual scalar cusp weak equation and is identified with the actual physical scalar pencil solution. This advances the remaining weak-response obligation recorded in `cusp-constant-response.md`; it does not assert full modular continuation.

## Equation

The new top weak import is `ConjectureD.Analytic.CuspConstantResponseWeak`. For every κ with Re κ > 0 and every actual `w : cuspScalarForm`,

\[
\langle\nabla w,\nabla u_\kappa\rangle-\left(\tfrac14-\kappa^2\right)\langle iw,iu_\kappa\rangle=\langle iw,\mathbf1\rangle,
\]

where `uκ = cuspConstantScalarForm hκ`, `i = scalarCuspEmbedding`, and the constant on the right is the actual `modularConstant`. `cuspConstantScalarForm_test_weak` exposes this exact test-first type. The only final premises are Re κ > 0 and an arbitrary test in the actual closed scalar form space. There is no assumed ODE, integrability, source representative, or form-domain premise.

`CuspConstantResponseWeakScalar.lean` proves ordinary compact-test integrability and two integrations by parts. The physical second-derivative equation supplies the source identity after actual inverse-square density cancellation. Localized compact testing itself needs only κ ≠ -1/2; no decay inference is drawn from that larger parameter domain.

`CuspConstantResponseWeakPairing.lean` identifies actual modular compact-test value, Laplacian, and gradient pairings with the scalar integrals. The real width-one cusp and its actual weighted measure determine the constants. `CuspConstantResponseWeak.lean` then puts the conjugated residual into a bounded complex-linear functional with coefficient conj(1/4-κ²), proves its closed kernel contains every genuine compact-profile generator, and passes to the actual closed span. Conjugating back produces the test-first coefficient 1/4-κ².

Compact support above height one removes the boundary term first; closedness extends exactly to `cuspScalarForm`. This does not claim testing against arbitrary full modular form vectors or full modular Laplacian-domain membership.

## Pencil identification

`ConjectureD.Analytic.CuspConstantResponsePencil` imports the actual scalar pencil regularity theorem and applies physical uniqueness. Its endpoint is

```lean
cuspConstantScalarForm_eq_pencilSolution {κ : ℂ} (hκ : 0 < κ.re) :
  cuspConstantScalarForm hκ =
    cuspScalarPencilSolution (1 / 4 - κ ^ 2) modularConstant
```

Consequently `cuspScalarPencilSolution_constant_pairing` proves the actual operator pairing equals `1/(κ+1/2)²` on Re κ > 0. At κ = 1/2, the spectral parameter is zero; `cuspScalarPencilSolution_zero_constant_pairing` equals one, and the existing response is the genuine logarithmic profile.

The rational expression can be used separately for scalar continuation, but these endpoints make no form-valued continuation claim at κ = 0 (spectral threshold 1/4), nor anywhere with Re κ ≤ 0.

## Provenance and verification

Promotion in cycle `8129bdc` starts from preserved `.lake/scalar-gluing-next/CuspConstantWeakAll.lean`, whose SHA256 `24f33cd84d4d9bc227f9e0cbb10382dda32750ca0d76da59cb00d1de05750e1a` matched the manifest before writing. The validated proof was split into the three durable weak modules; imports and namespace were adjusted, inline audit commands removed, and the generic closure helper renamed `cuspScalarForm_test_weak_of_compact`. The new pencil application uses the actual proved uniqueness theorem.

The target `lake build ConjectureD.Analytic.CuspConstantResponsePencil` passes without warnings. A focused type and axiom audit checked all 19 public theorems across the four new modules: only `propext`, `Classical.choice`, and `Quot.sound` occur. Local evidence is `.lake/CuspConstantResponseWeakAudit.lean` and its `.log`. Source scans found no sorry/admit, added axiom, native evaluation, residual Scratch namespace, or inline audit command. The prior independent weak-proof review remains applicable to the preserved proof; the new uniqueness application and complete endpoint types were inspected.

The separately promoted actual all-L² source embedding is documented in `cusp-green-source.md`. Root imports, state, verification scripts, commits, and the full final Conjecture D endpoint remain outside this worker’s edits.
