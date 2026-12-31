# Status Report — Zacatl bounded starter and release review

## Intent

Keep the current starter/documentation work under the existing
[04b3e320 plan](../../../../../active/04b3e320/plan.md), and coordinate its
release ordering with the existing [0b959aed dependency plan](../../../../../active/0b959aed/plan.md).
Do not duplicate work items or reopen the completed Svelte walkthrough.

## Current State

- 0.0.71: [draft #234](https://github.com/sentzunhat/zacatl/pull/234),
  head `041a6e92405e13576b044b52334a739f490b5222`,
  tree `46c09024eb2afa13ac02fcfa73ea7a3665b4fd79`. Root reported 12 hosted jobs
  passed; a separate direct GitHub read confirmed it remains open and draft.
- 0.0.72: [draft #235](https://github.com/sentzunhat/zacatl/pull/235),
  head `5b9179338678c24dbf047267cc9f060f17886c8d`,
  tree `a99ba742c3808a34cc7a71c79d1cc41c17c5a38f`. Five reviewed starter
  scope files, plus deterministic version/changelog and framework version
  metadata in the root lock and nine example locks. Independent review passed;
  native GitHub stack #236 confirmed atop #234; hosted Quality/peer/CVE,
  publish dry-run and Docker smoke requested. CI currently running.
- Optional 0.0.73: separate MongoDB/Express React documentation candidate,
  held for exact predecessor and review.

## What Was Inspected

Exact public main and .71 candidate, existing dependency/documentation plans,
the Fastify SQLite React example manifest and child scripts, README/catalog
instructions, TS config, frontend proxy and SQLite config, example/root locks,
Compose configuration, and existing local review evidence.

Private supporting verification artifacts retained outside the public repository.
These are private workspace records, not release payload.

## What Changed

Remove the Fastify SQLite React example's port-wide force-stop script and its
automatic invocation while keeping the concurrent backend/frontend commands.
Clarify full-checkout root build and locked workspace install, separate
terminal startup, local SQLite versus mounted Compose storage, and canonical
example/catalog/child guide pointers. The root package and lock metadata carry
0.0.72; all nine linked example framework lock versions are aligned. No API,
dependency range, resolution, host/port, storage or Compose configuration change.

## What Was Directly Verified

- Existing #234 draft readback at exact .71 head. No approval or merge.
- .72 reviewed scope patch:
  `70245c0968493ed24a01071a0cebc5af387ceb5858fc4268e4c81b989810c69c`.
  Candidate patch SHA-256:
  `7fc0e4c8d6ae9d3aa223d8d8b5b0a729fa8bba3b92400ad17ddc2d94ecd640a7`.
  Manifest:
  `2f72e1cee5ee21f2d827bbc7962a144da4845b8c6f8afde1bd4171faa4a3442e`.
- Disposable-index apply, whitespace, complete changed-file set and exact hash
  verification passed. Whole JSON equality after only allowed version metadata
  changes; root and nine example locks retain all dependency resolutions.
- Actual shell invocation with fake npm recorded exactly the two existing child
  commands. No live services, database, network listener, global process kill,
  install, Docker run or local build.
- Owner-local parked single-executable investigation and dirty backlog preserved.
  This checkpoint is the only newly added working-copy record in this step.

## What Remains Unproven

Actual clean install, server lifecycle, persistence, Docker restart and
cross-platform execution for this React starter; .72 exact-head hosted CI and
actual release state. The older completed Svelte evidence does not transfer.
Keep broader compatible dependency review, major migrations, npm OIDC and
publish dry-run changes outside this scope.

## Constraints

Local checkpoint only; no public PR payload or new work ID. Do not modify the
dirty backlog, previously parked plan, source checkout, or accepted historical
records. No approval, bypass, merge, publication, credential or tag change.

## Help Wanted

Independent review and exact stack confirmation are complete. Await hosted
non-publishing CI; keep failed or skipped verification explicit.

## Suggested Next Step

When the actual .72 draft and exact-head CI are established, append the result
to this status. Only reconcile existing active plan completion explicitly
against owner-approved, verified outcomes. Maintain the 0b959aed,
04b3e320 and 1e905c1f boundaries.
