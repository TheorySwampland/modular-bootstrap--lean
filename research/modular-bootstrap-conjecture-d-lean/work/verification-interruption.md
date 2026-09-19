# Interrupted verification run

The fixed 109-module promotion remains **incomplete**. Its full verifier process exited with shell status `133` before saving `work/verification/report.json`. No completed full-audit result or final gate statuses are claimed for this run.

## Retained evidence

The four covering leaf builds and root build passed. The clean verifier advanced through the declaration stage and all 371 command labels. It saved the declaration index, 450 lossless declaration shards, the declaration view, axiom and import records, and 371 command logs. The index records 13,903 declarations; its SHA256 is `097318ca2c1710f4ffe89c6fb9c8ef32bf69b543dd17e88e0805710cca63c584`, and its expected reconstructed-array SHA256 is `0941355caba2527cd52c783648e834feab4bf85b39b36f86f7144e98d8234476`.

The macOS diagnostic identifies verifier Python 3.14 process `8700`, `SIGTRAP`, at local time `2026-09-20 06:52:22 +0800`. Its stack passes through the system memory allocator and Python string/dictionary/list deallocation. The diagnostic establishes a process failure; it does not identify a Lean proof failure or justify reconstructing lost command exit statuses.

The original in-memory per-command statuses and durations, initial source/dependency snapshot, and final gate results were not journaled. They are not fabricated here. The original final authoritative artifact readback did not return a saved result.

Separate recovery checked the 450 saved shards once against the original index, including counts, names, stored/decoded hashes and the reconstructed-array hash. Those checks completed before the recovery helper failed its content assertion. The exact helper and failure console are retained; a subsequent content-only inspection identified the failure without repeating storage validation. All 13,903 declarations have allowed transitive axioms and no unsafe/partial flag. Four `complete_type` fields in `ConjectureD.Analytic.LocalPoissonProjection` contain genuine omission markers:

* `jetOperator_analyticAt`
* `jetOperator_analyticOnNhd`
* `jetOperator_apply`
* `jetOperator_subtype_of_mem`

The affected fields exceeded the original one-million-step printer budget. All original shards remain unchanged. The separate [four-type supplement](verification-recovery/type-supplement/manifest.json) completed successfully against the same current canonical root with the stronger printer policy. All four types are omission-free, the ten pinned source/object/configuration identities stayed unchanged, and independent review passed. The [preservation receipt](verification-recovery/supplement-result.json) records the exact copied packet. This supplement does not make the original export complete or recover the missing audit outcomes.

The supplement exports only those four type fields, with no repeated axiom or definition export. Its original stdout, individual types and validation evidence are retained losslessly. The manifest SHA256 is `121324999b47021258bfd4972ae6f77da9c4b4cb7aa61ac172bbb17683bd2ff7`; the actual type text totals 1,477,229,469 UTF-8 bytes. The command exited `0` with no stderr after 854.35 seconds. No new clean build or complete audit was run.

One separate streaming read of all 371 saved logs checked their bytes, gzip integrity and unique stdout/stderr separator. It recovered hashes for 2,058,804,545 decoded bytes. These hashes describe retained bytes; original exit statuses and durations remain unknown. Saved import/source metadata also matches all 7,272 imported module records and the exact 868-module local closure. No earlier completed archive was rescanned.

One current source comparison against the last completed report at `096483a`, the immutable 109-module promotion plan, and the exact root/cosmetic edits passes: all **897** expected source identities match. This is a current promotion-identity check, not a reconstruction of the lost initial verifier snapshot. Its receipt SHA256 is `62c62820202a671c5552018245f87f94bdd63bfd532f88fdf9f7fe4da836609e`.

The [durable recovery receipt](verification-recovery/receipt.json) and its adjacent evidence preserve these separate observations, exact scripts, failure console, content findings, source identities and recovered log metadata. The full native diagnostic remains under `.lake/poincare-continuation-promotion/audit-crash/`. The retained declaration artifacts remain under [verification](verification/declaration.json). The preceding completed full report remains in Git at `096483a`, with SHA256 `4c3ad4da9ed89be507ab19b0d4252d1160d902c9fdd158b6bc4d8475eb29f21f` and all 22 implemented gates passed on that earlier scope.

## Verification repair

The installed verifier hashes the existing canonical JSON format incrementally and saves atomic incomplete checkpoints around command execution, checks and finalization. Its lock now covers finalization. Command outcomes are recorded before expensive hashing, and pending evidence stays distinct from completed command logs. The complete-expression printer uses a higher step budget and explicit full options; the omission gate is unchanged. These changes neither establish the native crash's cause nor repair historical outcomes.

All **79** production fixture tests pass under Python 3.13.2: 28 artifact, 28 query and 23 journal tests. The [test receipt](verification-recovery/production-tests.json) pins the installed files and actual command result. No Lean build, archive reconstruction or full audit ran in those tests. The earlier 897-source identity receipt predates these explicitly recorded verifier/test/printer edits. One [post-repair comparison](verification-recovery/post-repair-source-identity.json) records 898 sources: exactly four changed script files and one new journal test, with all other source identities unchanged.

## Next check

Deliver the fixed 109 modules as an explicitly interim checkpoint, then integrate the separately sealed canonical and arithmetic batches under the [cadence decision](audit-cadence.md). A complete clean full audit remains mandatory at the next coherent integrated checkpoint and at final acceptance; no construction endpoint has been designated.
