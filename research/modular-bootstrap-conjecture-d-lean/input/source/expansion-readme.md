# A counterexample to Conjecture D

An expanded English note for graduate readers in high-energy theory.

- [Standalone TeX source](conjecture-d-counterexample.tex)
- [Reading PDF](conjecture-d-counterexample.pdf)
- [Multi-round expansion and verification record](revisions/expansion-log.md)

The document states the precise genus-one conjecture and develops the full
construction: canonical modular completion, the scalar threshold, a controlled
inverse on finite measures, an exact local repair, signed-cell integer
quadrature, ordered parameter choices, and convergence of the discrete spectrum.

Its specialized proof dependencies are developed inside the same TeX file.
The prescribed-count quadrature step has a proof using quantiles and a
finite-dimensional fixed point, including the fixed-point proof. Energy-space
positivity uses a dense set of Laplace tests. The appendices derive the scalar
arithmetic, Eisenstein continuation, one-cusp spectral resolution, and finite
divisor identity. There are no external TeX inputs, bibliography entries,
or literature results left as named inputs.

The result concerns torus spectra with `c_L = c_R = c` and
`h, hbar >= (c-1)/24`. It is an analytic existence construction, with exact
selection rules; it does not supply a numerical spectrum, OPE data, or a
higher-genus completion. The auxiliary constants need only exist in the
ordered ranges proved in the document.

## Build

From this folder run `make pdf`, or from the repository root run
`make -C notes/conjecture-d-counterexample pdf`.
Build intermediates go to `/tmp/conjecture-d-expanded-build`; the reading PDF
is copied beside the TeX source. Override `BUILD_DIR` when needed.

This is a separate document. The existing proof-review and recursive manuscripts
were used as local starting material and were not edited by this task.
The user excluded `latex-manuscript-workflow`; it was not used.
