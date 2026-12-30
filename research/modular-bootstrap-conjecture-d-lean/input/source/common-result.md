# Conjecture C: a discrete integer torus counterexample

Date: 13 September 2026. The construction below disproves Conjecture C for the complete torus spectrum class in the authoritative definition. The [full proof](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/discrete-counterexample.md) gives the source, exact modular correction, prescribed integer quadrature and convergence argument. The earlier investigations remain in the historical result.

## Result

There exist a fixed \(\kappa>0\) and an integer \(K_0\) such that, for every integer \(K\ge K_0\), with

\[
a_K=\frac{100K}{31},\qquad
c_K=12a_K+1=\frac{1200K}{31}+1,
\]

there is a partition function \(Z_K\in\mathcal T_{c_K}\) satisfying

\[
\Delta_1(Z_K)\ge(1+\kappa)a_K.
\]

Thus

\[
\boxed{
\limsup_{c\to\infty}\frac{G_{\mathrm{torus}}(c)}c
\ge\frac{1+\kappa}{12}>\frac1{12}.
}
\]

For the explicit fixed-margin quantifier in the question, take \(\varepsilon=\kappa/24\). Once \(a_K>(2+\kappa)/(12\kappa)\),

\[
\Delta_1(Z_K)>
\left(\frac1{12}+\varepsilon\right)c_K.
\]

Every \(Z_K\) has the unique prescribed Virasoro vacuum, strictly positive nonvacuum left and right weights, integer spins, locally finite discrete primary pairs, positive integer multiplicities, convergence at every positive temperature and full \(S,T\) modularity on the upper half-plane. The proof gives an existence construction with a fixed positive \(\kappa\); it does not assign a numerical value to that constant or print the individual quadrature nodes. The conclusion concerns exactly the stated torus data.

## Construction

Put \(b=\kappa a\). Begin with the [positive censored-pair baseline](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/gapped-continuous-reference.md#positive-censored-pair), whose fixed atoms have integer multiplicities and whose full continuum has the all-spin lower bound

\[
q_{C_a,j}(e)\ge c_*a^{-3/2}e^{D\sqrt{ae}},
\qquad e\ge\max(1,|j|),\qquad D=2\pi\sqrt{0.59}.
\]

The [finite-measure inverse](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/low-band-kernel.md#finite-measure-inverse) and [continuous threshold anchor](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/global-integer-correction.md#continuous-anchor-and-linear-moment-degree) remove its entire positive-energy low measure and scalar threshold exactly. The resulting reference is signed only in \(b<e<R_0b\), for one absolute \(R_0\), and retains at least half the baseline continuum above \(R_0b\). Its negative variation and absolute interval masses have the uniform bounds needed below. This construction works at every \(2\le b<a/100\); it has no compatibility-denominator or actual-continuum sign premise.

For each \(|J|\le R_0b\), take a finite initial cell extending to \(U=R_{\rm init}b\), with one sufficiently large absolute \(R_{\rm init}\). In the coordinate \(x=\sqrt{E-|J|}\), the positive upper half of the cell dominates the complete negative contribution to every nonnegative polynomial through degree \(k\asymp\sqrt{aU}\). The signed moment functional is therefore strictly positive on that polynomial cone, with a large variation margin.

A finite convex-hull argument gives an auxiliary positive measure with exactly those moments. After adjusting the endpoint to make the signed cell mass a positive integer \(M\), the variation estimate verifies the prescribed-count criterion in [Kane, arXiv:1112.4900v3, Proposition 20](https://arxiv.org/pdf/1112.4900v3). It supplies exactly \(M\) unit nodes. The auxiliary representation weights are never used as spectral multiplicities.

The full canonical kernel is entire in \(x\). Matching its moments on a large complex ellipse makes the induced error small enough to apply exact continuous-anchor completion. Choose constants in this order: source and kernel bounds, then \(R_{\rm init}\), then sufficiently small fixed \(\kappa>0\), then sufficiently large charge. The ellipse gain dominates both the signed cell's absolute mass and the inverse cost. A common correction cutoff preserves all previously treated initial cells. This finite phase replaces every possible negative continuum point by positive integer atoms.

All remaining continuum lies in the positive tail. Consecutive cells of energy width between one half and one admit the same prescribed integer counts, now with degree \(O(a+L)\) at front \(L\). Each correction has exactly the required low output, no threshold or exterior atom, and a summably small relative continuous exterior. The direct signed remote density is included in that estimate. A fixed calibration above the initial long cells keeps their interiors unchanged.

The fronts exhaust every compact energy region, so the final measure is locally finite and entirely integer atomic. The complete modular corrections converge in every thermal total-variation norm; normal convergence then preserves full modularity. Original atoms remain fixed, and repeated or coincident new nodes add integer weights. The vacuum and gap remain unchanged throughout.

## Verification

The lead read both complete component proofs and reconstructed their join. Independent source and foundation reviews checked the baseline, scalar threshold normalization, finite-measure domain, exponential inverse bound and continuous anchor. Separate signed-moment and tail reviewers checked the new quadrature and convergence arguments. Two fresh complete adversarial reviews accepted the joined construction and fixed-margin conclusion, including direct inspection of Kane's positive-measure and prescribed-count hypotheses. The final integrated proof and repository verification are recorded in the verification log.

No finite derivative or spin truncation is used to infer a full spectrum. The earlier actual limiting family's finite-window sign remains a separate question about that family; it is not a hypothesis of this counterexample.
