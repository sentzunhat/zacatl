# NPM-OIDC-001 — replace publish token with npm Trusted Publishing

**Legacy ID:** `NPM-OIDC-001` · **UUID:** `c875af4f-bf21-452e-a60d-cb1efa4c3d9f`
**Type:** security/release · **Priority:** P0 · **Reported:** 2026-08-15
**Status:** plan-ready · **Owner:** unassigned

## Schedule and deadline

- **Target implementation window:** November–December 2026.
- **External policy deadline:** January 2027. npm states that direct publishing
  with bypass-2FA granular access tokens will be removed during January 2027;
  npm has not published an exact day in the referenced policy documentation.
- Complete and verify the OIDC migration before January 2027, leaving time to
  recover the release path before the policy cutoff. Do not wait for the final
  days of the deadline window.
- When configuring a new npm Trusted Publisher, schedule the first successful
  publish/verification within 48 hours because an unvalidated configuration
  expires.

## Goal

Remove the long-lived `NPM_TOKEN` publish credential from the Zacatl release
path and use npm Trusted Publishing through GitHub Actions OIDC, while keeping
release verification and provenance intact.

## Current evidence

- `.github/workflows/release.yml` already requests `id-token: write`.
- The release workflow publishes with `npm publish ./publish --provenance`.
- The actual publish step still receives `NODE_AUTH_TOKEN` from the
  `NPM_TOKEN` GitHub secret.
- The repository's existing workflow has separate CVE, verification, publish,
  and GitHub Release stages.

## Required implementation

1. Configure npm Trusted Publishing for `@sentzunhat/zacatl` using the exact
   GitHub owner, repository, workflow filename, and optional protected release
   environment.
2. Confirm the npm CLI version used by the release runner supports Trusted
   Publishing.
3. Remove the publish-time `NPM_TOKEN`/`NODE_AUTH_TOKEN` dependency from the
   release workflow.
4. Keep the publish job's least-privilege permissions, especially
   `contents: read` and `id-token: write`; use `contents: write` only where
   GitHub Release creation requires it.
5. Test the workflow through a safe release candidate or npm staged publish
   path before disabling the existing credential.
6. Revoke the legacy publish token after successful OIDC verification.
7. Document recovery and rotation procedures without recording credentials.

## Acceptance criteria

- A GitHub-hosted release run publishes successfully using OIDC without an
  npm publish token secret.
- npm shows a provenance attestation tied to the intended repository and
  workflow.
- A workflow or repository outside the configured trust relationship cannot
  publish the package.
- The old `NPM_TOKEN` secret is removed or is provably unused and then
  revoked at npm.
- CI, publish verification, Docker smoke, and GitHub Release creation remain
  green.
- The release workflow does not expose registry credentials to test, lint, or
  build steps.

## Non-goals

- Do not implement this as an incidental part of an unrelated release. Scope
  it as its own reviewed security change, staged against the then-current
  release workflow.
- Do not print, copy, rotate, or delete any credential until the exact npm and
  GitHub targets have been verified.
- Do not weaken branch protection, tag controls, or release gates to make the
  migration pass.

**Checkpoint (2026-10-15):** The 0.0.60 preparation is complete and released;
this item remains relevant independently. The current `.github/workflows/release.yml`
still supplies `secrets.NPM_TOKEN` as `NODE_AUTH_TOKEN` to the publish step.

## Parked — 2026-10-15

**Reason:** Deferred per owner direction until the November–December 2026
implementation window. Complete and verify the migration before npm's January
2027 policy cutoff; do not let the parked status push work past that deadline.

## Reactivated — 2026-12-02

The owner requested that the npm publishing path be changed before the January
2027 cutoff. This existing item already owns that intent, so it was moved from
`.hawp/work/parked/NPM-OIDC-001.md` to
`.hawp/work/active/c875af4f-bf21-452e-a60d-cb1efa4c3d9f/plan.md`, assigned a
canonical UUID, and retained its legacy ID `NPM-OIDC-001`; no duplicate work
item was created. The item is `plan-ready`; implementation remains gated
because the trusted publisher must be configured against verified npm/GitHub
targets, and the first successful publish is a real external package
publication.

### Current evidence — 2026-12-02

- npm's official token policy says direct publishing with bypass-2FA granular
  access tokens is scheduled to end in January 2027, but does not specify an
  exact cutoff day. Confirm the effective policy and account/package settings
  again immediately before implementation.
- `.github/workflows/release.yml` still passes `secrets.NPM_TOKEN` to
  `NODE_AUTH_TOKEN` for `npm publish ./publish --access public --tag latest
  --provenance`. The secret's token type and current npm Trusted Publisher
  configuration were not inspected; do not assume either state.
- The release workflow already has job-scoped `id-token: write`, and current
  `package.json` declares npm `12.2.3`. npm documents Trusted Publishing from
  npm 11.5.1 and dist-tag management from npm 12.2.0; the pinned CLI meets
  both version floors. Actual OIDC trust and dist-tag settings remain
  unverified.
- `.github/workflows/release-tag.yml` automatically tags a verified main
  commit after CI and dispatches the tag-driven `Release` workflow. That
  workflow creates the GitHub Release after publishing. Review these coupled
  stages together when changing the publisher; preserve the no-token exposure
  to test/build steps and the existing release gates.
- Dependency patch PR #191 prepares Zacatl `0.0.67` but is not merged or
  published. It does not implement this OIDC item. Do not use a real release
  of `0.0.67` as an unreviewed OIDC test; coordinate a safe staged or approved
  first-publish verification path before the cutoff.
- Scope overlap: current dependency item `0b959aed` pins the Node/npm release
  toolchain, and active item `b74c989a` covers the publish dry-run lint gate.
  Reconcile those plans before editing `.github/workflows/release.yml`.

### Decision gate and next action

The recommended direction remains npm Trusted Publishing (OIDC) for the
GitHub-hosted tag release, with npm staged publishing as a reviewed fallback
if the first-publish trust validation cannot be scheduled safely. Before code
or settings changes, review and approve this plan, inspect the package's live
npm Trusted Publisher settings without exposing credentials, verify the exact
workflow identity, determine whether `NPM_TOKEN` is a bypass-2FA granular
token, and book the required first successful publish within 48 hours of
creating the npm trust configuration. Keep this item active until the publish
path succeeds without a publish token and provenance is verified.

## References

- npm Trusted Publishing: https://docs.npmjs.com/trusted-publishers/
- npm access-token policy: https://docs.npmjs.com/about-access-tokens/
- npm provenance: https://docs.npmjs.com/generating-provenance-statements/
- GitHub Actions OIDC: https://docs.github.com/en/actions/reference/security/oidc
- npm's 2026 granular-token direct-publish cutoff: January 2027; exact date
  not specified in [npm access-token policy](https://docs.npmjs.com/about-access-tokens/)

## Reconciliation checkpoint — 2026-12-29

Read-only evidence: public main v0.0.70 at
`c01a91489543bd2f1f9fef32170f841f9fb7716a`,
`.github/workflows/release.yml:119` still sets `NODE_AUTH_TOKEN` from
`secrets.NPM_TOKEN`. No token contents, token type, account settings or
actual trusted-publisher configuration were inspected.

The newer [npm product-manager update of December 10, 2026](https://github.com/orgs/community/discussions/215216)
reports a revised target of February 28, 2027 for the direct-publishing
cutoff, while the older documentation still says January 2027.
Record the discrepancy rather than treating the later date as a guaranteed
extension; prioritize migration independently of framework releases and
reconfirm the live policy before implementation. New trusted-publisher
configuration needs a successful publish within two days for validation.
Prepare the exact workflow/configuration and first approved publish together;
the first successful publish remains an external release gate.

Status stays plan-ready. No npm account change, credential access or
revocation, workflow edit, app/config change, tag, approval, merge or
release was performed. Existing schedule and historical checkpoint text
above are retained as originally recorded.
