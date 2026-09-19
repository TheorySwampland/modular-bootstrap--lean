# Local constant response and scalar pairing

The actual constant response now has a finite-collar analytic representative and an ordinary scalar pairing continuation in the project namespace. The five promoted modules preserve the previously reviewed proofs.

For the actual logarithmic source isometry J_T from L²([0,T],dt) into ModularHilbert, define

L_T(κ)F = ∫_[0,T] vκ(t)(J_T†F)(t)dt,

where vκ is cuspConstantLogResponse. This is an actual bounded complex-linear functional; its ordinary integral is integrable for every modular Hilbert source. The parameter map is analytic in operator norm for κ≠−1/2, including the removable κ=1/2 value and κ=0. For T≥0 and |κ|≤1/4 its norm is at most √T (16/3)(exp(T/4)+1).

For Reκ>0 and a source with modularHighCut(exp T)F=0, the functional equals the actual constant observation of the W-valued scalar pencil solution at zκ=1/4−κ². The proof uses the two true weak equations at conjugate parameters, the literal constant-response form, the actual adjoint source coefficient, and the explicit conjugation identity for vκ. It imposes no smoothness or scalar-profile premise on F.

At κ=0 the finite integral has kernel 4(1−exp(−t/2)); it is also the limit of the actual physical pairing as κ tends to zero through Reκ>0. This gives a scalar continuation and finite-collar representatives. It does not construct a global threshold W vector or identify the totalized pencil value there.

## Module

- [CuspConstantCollarAnalytic](../ConjectureD/Analytic/CuspConstantCollarAnalytic.lean): actual C(collar) log and physical profiles, norm analyticity and explicit local bounds.
- [CuspConstantResponseReciprocity](../ConjectureD/Analytic/CuspConstantResponseReciprocity.lean): physical arbitrary-source Hermitian reciprocity.
- [CuspConstantCoefficientPairing](../ConjectureD/Analytic/CuspConstantCoefficientPairing.lean): exact coefficient pairing and ordinary integrability.
- [CuspConstantPairingFunctional](../ConjectureD/Analytic/CuspConstantPairingFunctional.lean): bounded analytic scalar functional, explicit norm bound and threshold integral.
- [CuspConstantPairingContinuation](../ConjectureD/Analytic/CuspConstantPairingContinuation.lean): physical agreement and physical-side threshold limit.

## Validation

The five source hashes and twelve relevant preserved evidence hashes match the threshold-next manifest. Normalizing only the namespace, import paths and standalone scratch audit commands reproduces the promoted bytes exactly; an independent read-only comparison confirms this. The prior mathematical reviews and complete endpoint-type/axiom checks are reused. Promotion identities are recorded locally in .lake/constant-pairing-promotion/identity.json. All five modules build without warnings. Twelve focused namespace/signature checks pass with only the standard three axioms; their logs and compiler traces are recorded alongside that identity. The authoritative full integrated audit remains root's separate step.
