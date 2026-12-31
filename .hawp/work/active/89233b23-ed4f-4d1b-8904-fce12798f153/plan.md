# Remove database connection secrets from diagnostic failures

**UUID:** `89233b23-ed4f-4d1b-8904-fce12798f153`
**Type:** security
**Reported:** 2026-12-29
**Status:** in-progress

## Input

Independent source architecture review requested; reconcile evidence into small reviewable work items.

## Analysis and Plan

Source baseline: public Zacatl v0.0.70 commit `c01a91489543bd2f1f9fef32170f841f9fb7716a`; line references below are immutable at that commit.
**Confirmed source drift:** `src/service/platforms/server/database/database-server.ts:98–111` retains `currentDatabase.connection?.url` in failure metadata (line 107). `src/error/custom.ts:132,157` exposes diagnostic metadata through diagnostic JSON and string serialization. Example startup catch in `examples/fastify-sqlite-react/apps/backend/src/index.ts:143` logs an error. A URL can contain credentials; no actual leaked data or production incident was established.

**Plan:** Reproduce failure using a mocked adapter and synthetic URI marker; remove raw connection URL from error metadata or redact it using a demonstrably safe representation. Preserve safe vendor, connection name, service context and failure cause; inspect nested error message/cause paths for the same synthetic marker, sanitize only the affected diagnostic boundary. No real DB, secrets, live logging or broad logger rewrite.

**Acceptance:** extend `test/unit/service/platforms/server/database/database-server.test.ts` and where appropriate `test/unit/error/custom.test.ts`; synthetic username/password markers absent from relevant diagnostic JSON and toString/loggable representations, safe useful metadata retained, existing fail/cleanup/duplicate behavior unchanged. Focused test/type/lint gate after approval. Coordinate with f1080c66 lifecycle ownership and bfea146e long-term DB migration; do not relocate DatabaseServer here.

## Work Coordination and Gate

Unassigned; awaiting owner review. Plan only. No product edits, implementation,
tests, builds, commits, release numbering, approval, merge or publication.
Provisional 0.0.71 dependency and 0.0.72 starter candidates remain separate.


## Draft checkpoint — 2026-12-29 (0.0.74)

Owner approved bounded implementation and draft preparation after the
original plan-ready checkpoint above. Status: in-progress, local verification
and independent review complete; exact GitHub draft and owner review gate
remain open.

- [Draft PR #238](https://github.com/sentzunhat/zacatl/pull/238), head
  `7b49e16fffe692c9ba0cc3bd3fa9fc7d25da0a48`, tree `1e3866f6c2ac2be8b30ab21c0c426c79865bde27`.
- Candidate patch SHA256: `4477aaf6d6dea34e97822e58b38f4f16b7c7576b4303cf0c867708c9592abad1`.
- Private verification artifacts retained outside the public repository.
  Includes candidate patch, manifest, and VERIFICATION.md.
- Native GitHub stack #236 read back ordered drafts #234, #235, #237, #238.
  CI not yet visible at this checkpoint. No CI pass claimed or optional
  workflow label added.

Database configuration diagnostics omit URLs and raw adapter/callback
errors while retaining service context, vendor, connection name, known
reason and recognized connection codes; scope excludes unrelated logs.
Synthetic original regressions failed twice, then 74 tests passed.
Independent review held the initial tree fbfaf54f3211b99f9bbed1bd1e3812298561bacf
(patch SHA256 7f3863e0a09ca82937babfe3708a002a6765878fb957cacf2fde83ffe8a73bc2)
because hostile Error Proxy introspection could escape the safe wrapper.
Revision 2 fails closed for introspection failures and reads own data
descriptors without invoking reason/cause/code accessors; captured values are
allowlisted once. Red: four expected failures, 18 passed. Final green: 8
files / 80 tests. Source/test type checks, touched lint and exact sequential
replay pass; metadata/docs unchanged relative to original .74 candidate.
Independent re-review PASS on revision 2. The original revision remains
retained as local evidence, not the published draft. No real credentials,
live database, full clean install, hosted CI or incident claim.

## Next gate

Await exact-head hosted CI, owner review and explicit release approval.
Do not approve, bypass, merge, publish or close this work item from local
verification alone. Keep the provisional dependency/starter scopes separate.

## Reconciliation checkpoint — 2026-12-30

The preceding dated checkpoint is retained as historical. Following owner
review of earlier stack entries, observed draft [#238](https://github.com/sentzunhat/zacatl/pull/238)
head `79e03aa2cecc7e9129b225d0228f5926c46796f4` and hosted [CI run 52813017788](https://github.com/sentzunhat/zacatl/actions/runs/52813017788) queued at this snapshot.
Previous full checks on older heads are not current-head validation. Recheck
the exact head and all full verification jobs before the owner's review.
Keep this item in progress until its own acceptance and release gate.
