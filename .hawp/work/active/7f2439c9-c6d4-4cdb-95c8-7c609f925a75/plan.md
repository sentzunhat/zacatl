# Define and verify Fastify and Express route schema parity

**UUID:** `7f2439c9-c6d4-4cdb-95c8-7c609f925a75`
**Type:** improvement
**Reported:** 2026-12-29
**Status:** plan-ready

## Input

Independent source architecture review requested; reconcile evidence into small reviewable work items.

## Analysis and Plan

Source baseline: public Zacatl v0.0.70 commit `c01a91489543bd2f1f9fef32170f841f9fb7716a`; line references below are immutable at that commit.
**Confirmed source drift:** both vendor route handler declarations advertise headers and response schema (`src/service/layers/application/entry-points/rest/express/handlers/abstract.ts:20–21`, Fastify equivalent `src/service/layers/application/entry-points/rest/fastify/handlers/abstract.ts:21–22`). Express schema helper only handles body/querystring/params (`src/service/platforms/server/providers/express/schema-helper.ts:8–14,57–76`), invoked by the Express adapter at line 87. The existing completed Express 400 regression f822490e-9898-4d57-b17c-7d0f318e6399 verifies those three contexts, not required headers/response. No auth bypass or observed application failure asserted.

**Plan:** First specify shared request header semantics and prove with synthetic required header tests in both vendors. Validate that missing/malformed input fails before handler execution, valid input continues, and existing body/query/params behavior remains stable. Then implement the smallest compatible header validation behavior if evidence warrants. Response validation/serialization semantics need an explicit documented decision and separately bounded review; no assumption that vendors already match. Public request/port types remain Fastify-shaped; do not begin transport-neutral redesign as part of this slice.

**Acceptance:** extend `test/unit/service/platforms/server/providers/express/schema-helper.test.ts`, `test/unit/service/platforms/server/providers/express/validation-status.test.ts`, and matching Fastify adapter/route tests; synthetic missing/invalid headers consume no handler effects, valid control works; document parity and any intentional response divergence; focused type/tests/lint after approval. No broad API migration, auth redesign or reopening the historical 400 task.

## Work Coordination and Gate

Unassigned; awaiting owner review. Plan only. No product edits, implementation,
tests, builds, commits, release numbering, approval, merge or publication.
Provisional 0.0.71 dependency and 0.0.72 starter candidates remain separate.
