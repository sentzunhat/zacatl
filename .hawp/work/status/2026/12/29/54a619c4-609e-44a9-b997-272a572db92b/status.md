# Status Report — independent Zacatl architecture review

## Intent
Reconcile independent architecture findings into existing local HAWP workflow
without changing source or the release candidates.

## Current State
Three new plan-ready scopes (no implementation), one docs follow-up reused:
- 54a619c4-609e-44a9-b997-272a572db92b: Redact typed 500 errors at both REST adapters
- 89233b23-ed4f-4d1b-8904-fce12798f153: Remove database connection secrets from diagnostic failures
- 7f2439c9-c6d4-4cdb-95c8-7c609f925a75: Define and verify Fastify and Express route schema parity

- 04b3e320: `active/04b3e320/architecture-review-20261229.md` (existing docs scope).
- Existing database ownership bfea146e, Domain client 4c4365a1, config
  composition 19965b11 and restart f1080c66 already cover architectural debt;
  no duplicate items.

## What Was Directly Verified
Source review at exact public main v0.0.70 `c01a91489543bd2f1f9fef32170f841f9fb7716a`.
Healthy scoped Service/Layers/Platforms direction: `src/service/service.ts`
54–57,114–128,277–287; `src/service/layers/layers.ts` 53–90. Existing
readiness, isolation and lifecycle test definitions were inspected, not rerun.
Exact-main CI run 51176876942 previously confirmed successful.
The three new plans describe concrete code/contract drift and proposed
synthetic regression tests; no actual data disclosure or auth bypass observed.

## What Changed
Three additive backlog rows and plans, one companion under existing docs
record, one status report. Original backlog bytes preserved before/after
excluding three inserted rows; historic plans and parked work unchanged.
No source, candidate, branch, public PR, release or implementation changes.

## What Remains Unproven
Actual runtime regression tests, diagnostics sanitization and response parity;
the provisional .71 dependency and .72 startup/documentation candidates
are separate. Do not promote source observations to runtime incident claims.

## Constraints
Local-only plan readiness; no approval, bypass, merge, release or heavy build.
No credentials, network or production probes.

## Suggested Next Step
Review priorities and approve distinct small scopes; prioritize typed 500 and
database diagnostic redaction, then request schema parity; document-only
corrections under 04b3e320. No broad rewrite indicated.


## Later checkpoint — 2026-12-29

The original plan-readiness report above is historical. Owner authorized
bounded implementation of the first two items. Both are now in-progress
and open as exact stacked GitHub drafts: [#237](https://github.com/sentzunhat/zacatl/pull/237)
0.0.73 and [#238](https://github.com/sentzunhat/zacatl/pull/238) 0.0.74 revision 2.
Their individual active plans now contain exact heads, trees, patch hashes,
private evidence references, red/green results and review gate. Native stack #236
readback lists drafts #234, #235, #237, #238. CI was not visible yet; no
optional labels added. No approval, bypass, merge, publication or closure.
Schema parity remains plan-ready and separate.
