# Consolidate release verification routing

**UUID:** `a67efedd-11d5-4ae3-8526-fbfa9826fe43` · **Type:** tooling · **Priority:** P1 · **Reported:** 2026-12-30
**Status:** in-progress

## Issue

Stacked drafts #237 and #238 had no hosted check suites initially. The old
PR base filter covered only dev/main, despite the stack's feature bases.
The separately named `docker-smoke` and `publish-dry-run` labels also
selected different partial paths. Applying the approved `release-check`
label once on each exact prior draft triggered their full hosted checks;
this observed result does not remove the source filter mismatch.

## Scope and acceptance

- 0.0.75 draft starts from #238's reviewed source head
  `7b49e16fffe692c9ba0cc3bd3fa9fc7d25da0a48`.
- One canonical PR label; verify arbitrary base branches and draft state.
  Fast CVE/peer checks first, full unit/type/lint/build/consumer/npm dry-run
  followed by eight Docker smoke jobs.
- Keep PR, main, scheduled and manual verification in CI only. No duplicate
  reusable component triggers, no release/tag/approval from PR/manual runs.
- Retain legacy repository labels with existing drafts. New workflow does not select full verification from
  them; retire label metadata only after prior stack review and separate approval.
- Synchronize package and nine example lock version metadata only.
- Keep actual release files and npm Trusted Publishing work separate.

## Evidence and gates

- Actual routing script exercised with 19 disposable event/tag fixtures,
  including unrelated and removed labels. No all-skipped label event.
- Static workflow DAG and trigger assertions, YAML parsing and metadata
  comparison passed: four reusable components, 8 Docker matrix entries,
  separate release files unchanged, 11 metadata-only package files.
- Local source/test/scripts TypeScript checks passed. Real unit suite ran
  85 files (83 passed, 2 failed), 772 passed, 2 failed, 2 skipped; local
  MongoDB memory-server download MD5 mismatch and failed setup teardown.
  No checksum bypass or cache intervention. Hosted exact-head check remains
  mandatory; local unit suite not green. Local cached toolchain differs from
  pinned hosted Node/npm.
- Hosted verification on the new exact head is still required. The 12
  successful checks from earlier draft heads are not evidence for 0.0.75.
- No merge, release, tag, branch-force update or package publication.
