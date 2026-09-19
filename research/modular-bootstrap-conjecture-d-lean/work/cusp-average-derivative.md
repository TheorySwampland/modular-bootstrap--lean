# Actual average derivative

`CuspAverageDerivative.lean` promotes the checked scratch preparation into the
project. For every genuine `ModularGradient.smoothCore` function `F` and `y>0`,

\[
 \frac{d}{dy}\int_{-1/2}^{1/2}F(x+iy)\,dx
 =\int_{-1/2}^{1/2}\operatorname{fderiv}_{\mathbb R}F(x+iy)(i)\,dx.
\]

`hasDerivAt_cuspHorizontalAverage` and `deriv_cuspHorizontalAverage` have only
actual smooth-core membership and positive height as inputs. A compact
horizontal interval times a compact positive-height neighborhood supplies the
dominating derivative bound used by the pinned parameter-integral theorem.
The ordinary derivative and its integral formula are continuous on `Ioi 0`.

`contDiffOn_cuspHorizontalAverage` proves all finite real derivative orders.
It writes the literal horizontal integral as a convolution of the interval
indicator with a smoothly cut off copy of `F(-x+iy)`, evaluates at zero, and
applies the pinned parameterized smooth-convolution theorem. The cutoff is
identically one on the integration interval; its compact support is independent
of height. No extra regularity hypothesis on the average is introduced.

`cuspHorizontalAverage_deriv_integrable_and_le` proves both ordinary half-line
integrability and

\[
 \int_1^\infty|s_F'(y)|^2\,dy\le\|\operatorname{coreGradient}F\|^2.
\]

Unit-interval Jensen first bounds the nonnegative extended integral. Actual
cusp measure transport cancels `y²` from the vertical frame derivative against
the hyperbolic density. The genuine vertical-component `MemLp` bound then
proves finiteness before conversion to the ordinary integral.

Validation: the promoted target built successfully, 3202 jobs. All eight
declarations, including the private continuity helper, passed the complete-type
and axiom audit with only `propext`, `Classical.choice`, and `Quot.sound`.
The combined audit is `/tmp/CuspProfileNormAudit.lean` and its `.out` file.
Independent mathematical review passed; no proof placeholder or heartbeat
override was added. The module is frozen for integration.
