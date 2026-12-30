# Restore focused CI selectors and final receipt

**UUID:** `7b1bbcc0-f190-45a3-9a2f-219abb0b656c` · **Type:** tooling · **Reported:** 2026-12-30
**Status:** in-progress

## Scope

Follow-up to the 0.0.75 single-orchestrator correction. Retain the existing
label names while restoring focused package or Docker verification and
recognizing an explicit dependency-check baseline. Current-label union
selects work; no selector suppresses baseline checks.

## Acceptance

- All PR bases and label changes evaluate the current union. Main pending
  version and manual dispatch still require full verification. Separate
  event concurrency prevents manual/scheduled verification cancelling main.
- Docker checks out and builds each example independently. It can follow a
  deliberately skipped unselected dry check only; selected dry failure,
  cancellation or unexpected skip cannot enable it.
- Stable `Quality` receipt validates the actual fast, dry and Docker outcomes and fails
  missing or unexpected results. Full 0.0.78 has 13 actual successful jobs;
  predecessor full CI has 12. Skipped/cancelled/old-head jobs do not count.
- No release/tag workflow change, no actual publish, no label metadata
  creation or existing draft label changes during preparation.
- Exhaustively exercise actual routing, gate conditions, final receipt and
  event concurrency; local static checks and independent review before draft.
- Hosted verification of the exact new head remains required for owner
  review. After approval, create dependency-check label metadata separately
  if still wanted, and test one selector at a time without relabeling prior PRs.
  Separately approve branch protection only after the live stable `Quality`
  context is verified; partial green is not full release readiness.

## Local verification

- Actual routing fixtures: 92 cases passed, including all 16 label combinations
  across 5 PR event types, native main/schedule/dispatch cases, malformed payloads.
- Actual workflow-condition fixtures: 2,048 status/selection combinations,
  3 concurrency assertions and 2 receipt cancellation assertions passed.
- Actual receipt script: 114 cases passed, including missing/cancelled/skipped
  selected results, failed fast gates and pending main selection.
- Static YAML trigger/DAG/output mapping/8 matrix/read-only permissions,
  unchanged real release files, 11 version-only metadata files and linked
  backlog records passed. Docker image build and hosted full checks were not
  run locally; previous stack results do not verify the new head.
