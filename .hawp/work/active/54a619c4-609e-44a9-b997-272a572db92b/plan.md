# Redact typed 500 errors at both REST adapters

**UUID:** `54a619c4-609e-44a9-b997-272a572db92b`
**Type:** bug
**Reported:** 2026-12-29
**Status:** in-progress

## Input

Independent source architecture review requested; reconcile evidence into small reviewable work items.

## Analysis and Plan

Source baseline: public Zacatl v0.0.70 commit `c01a91489543bd2f1f9fef32170f841f9fb7716a`; line references below are immutable at that commit.
**Confirmed source drift:** `src/service/layers/application/entry-points/rest/common/error-mapper.ts:58–61` returns the raw `InternalServerError.message` for 500, whereas `src/error/custom.ts:112` redacts public JSON. The Fastify and Express abstract handlers use the mapper and send plain bodies directly (`src/service/layers/application/entry-points/rest/fastify/handlers/abstract.ts:78,116` and `src/service/layers/application/entry-points/rest/express/handlers/abstract.ts:94,132`). This is a potential disclosure path, not an observed incident.

**Plan:** First reproduce with a synthetic marker in an InternalServerError on both adapters; then align the shared mapper with the existing public error contract. Preserve status/body behavior for intentional 4xx messages, default 500 behavior, diagnostics, and logging policy. Check direct handler response as well as app-level error handling. Do not rely on a consumer error hook for a response already sent by a route handler.

**Acceptance:** targeted unit tests in `test/unit/service/layers/application/entry-points/rest/route-handlers/abstract.test.ts`, `test/unit/service/layers/application/entry-points/rest/express-handlers/abstract.test.ts` and `test/unit/error/custom.test.ts`; both actual adapter test paths return generic 500 without the synthetic marker; 4xx contracts unchanged; run focused tests and type/lint checks at the implementation gate. No real credentials or production probing. Separate DB diagnostics item and existing consumer-guide item 0ab7e9b2; do not change application-wide logging architecture.

## Work Coordination and Gate

Unassigned; awaiting owner review. Plan only. No product edits, implementation,
tests, builds, commits, release numbering, approval, merge or publication.
Provisional 0.0.71 dependency and 0.0.72 starter candidates remain separate.


## Draft checkpoint — 2026-12-29 (0.0.73)

Owner approved bounded implementation and draft preparation after the
original plan-ready checkpoint above. Status: in-progress, local verification
and independent review complete; exact GitHub draft and owner review gate
remain open.

- [Draft PR #237](https://github.com/sentzunhat/zacatl/pull/237), head
  `c8cd14f9e0d815d18c1a5f866a0cb4ead5bb11a5`, tree `96a556f5a67f776c117cf08e48c0446e3cffa194`.
- Candidate patch SHA256: `2b93fdb3c268e7a67da8d4361748c206873699d2886733f265adc84fa2fb9188`.
- Private verification artifacts retained outside the public repository.
  Includes candidate patch, manifest, and VERIFICATION.md.
- Native GitHub stack #236 read back ordered drafts #234, #235, #237, #238.
  CI not yet visible at this checkpoint. No CI pass claimed or optional
  workflow label added.

The shared mapper uses the existing public typed-error serialization for
InternalServerError. Direct Fastify and Express handler execute regressions
failed with raw synthetic text (two expected failures, 29 passed) and then
passed, with existing 4xx behavior and original diagnostic error retained.
Focused green: 14 files / 48 tests; source and test type checks, touched lint,
metadata-only version refresh, and exact disposable-index replay passed.
No full clean install, live HTTP server, hosted CI or real disclosure
incident established.

## Next gate

Await exact-head hosted CI, owner review and explicit release approval.
Do not approve, bypass, merge, publish or close this work item from local
verification alone. Keep the provisional dependency/starter scopes separate.

## Reconciliation checkpoint — 2026-12-30

The preceding dated checkpoint is retained as historical. Following owner
review of earlier stack entries, observed draft [#237](https://github.com/sentzunhat/zacatl/pull/237)
head `4775259e6057b3e88c5050cb9b47d2f893233221` and hosted [CI run 52813018432](https://github.com/sentzunhat/zacatl/actions/runs/52813018432) queued at this snapshot.
Previous full checks on older heads are not current-head validation. Recheck
the exact head and all full verification jobs before the owner's review.
Keep this item in progress until its own acceptance and release gate.
