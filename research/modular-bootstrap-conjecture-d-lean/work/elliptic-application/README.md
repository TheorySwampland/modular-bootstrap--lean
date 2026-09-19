# Elliptic application audit

This directory preserves the successful isolated application check immediately before adoption. It supplements the integrated unit declaration audit.

- `HessianAudit.lean` is the exact `pp.all` inspection program.
- `HessianAudit.log.gz` is its complete combined stdout/stderr, compressed losslessly.
- `HessianAudit.json` records the command, working directory, compiler import path, exit status and elapsed time.
- `scratch-source-manifest.json` records all eight application source identities, the final application build, upstream/patch identities, standard axiom closure, independent review, and compressed/uncompressed audit hashes.

Run `gzip -dc work/elliptic-application/HessianAudit.log.gz` from the research unit to inspect the original output. The gzip roundtrip and both hashes were verified. The exact imported candidate identity is preserved by the [adopted elliptic dependency](../../vendor/elliptic/README.md). The earlier compatibility evidence was not rewritten.

The endpoint has only the actual operator-domain vector and an interior point as inputs. It constructs local complex L² weak Hessian fields of the original gradient, with ordinary test-product integrability; it is not a smoothness or seam theorem.
