# Local continuation coherence

`CuspLocalSchurCoherence` proves that a physical half-neighborhood uniquely determines a Banach-valued analytic germ. Applying this to the actual local Schur evaluation proves germ and threshold-value independence from the admissible interior cutoff and its output height.

The source is an exact namespace normalization of the previously checked frozen package. The source mapping is retained in `.lake/current-weighted-seam-promotion/root-coherence.json`; the original full type/axiom audit and independent review remain in `.lake/local-coherence-next/`. The durable leaf builds successfully. No cross-compact or source-height assertion is hidden here: those are proved separately in the [restriction](cusp-local-schur-restriction.md) and [height](cusp-local-schur-height-coherence.md) notes.

This is uniqueness of the constructed finite-height local analytic continuation. It does not construct the admissible family or assert a global threshold resolvent.
