# CI/CD Workflow

Zacatl uses a centralized CI orchestrator to gate development, testing, and releases. This guide explains the flow, what runs where, and how to debug failures.

## Workflow Architecture

**Single orchestrator:** `.github/workflows/ci.yml` owns PR, main push,
weekly, and manual verification events. The four reusable components have only
a `workflow_call` trigger.

- `cve-scan.yml`: production dependency audit at HIGH severity.
- `peer-install-check.yml`: install and import peers.
- `publish-dry.yml`: unit tests, type checking, lint, build, optional peer
  checks, packed consumer smokes, and `npm publish --dry-run`.
- `docker-smoke.yml`: eight example builds and CRUD/SPA smokes across SQLite,
  PostgreSQL, and MongoDB, with up to six parallel jobs.

## What Runs Where

The CI selector takes the **union** of current PR labels. CVE and peers
are always required, along with the routing check and final **Quality** verification receipt.

| PR labels | CVE + peers | Package dry-run | Eight Docker smokes | Actual successful jobs |
|---|---|---|---|---:|
| None or unrelated labels | Yes | No | No | 4 |
| `dependency-check` | Yes | No | No | 4 |
| `publish-dry-run` | Yes | Yes | No | 5 |
| `docker-smoke` | Yes | No | Yes, after fast gates | 12 |
| `publish-dry-run` + `docker-smoke` | Yes | Yes | After dry success | 13 |
| `release-check` (alone or combined) | Yes | Yes | After dry success | 13 |

Adding `dependency-check` to another label never disables its selection.
It is an explicit request for the default dependency checks, not a separate
workflow. The label name is recognized in the routing policy; its repository
metadata may be created later by the owner. No label grants approval, merge,
release or publication authority.

| Other event | Selected verification | Actual successful jobs |
|---|---|---:|
| Push to feature/dev | No direct run | 0 |
| Push to main, untagged version | Full release verification | 13 |
| Push to main, already tagged version | Default dependency checks | 4 |
| Weekly schedule | Default dependency checks | 4 |
| CI manual dispatch | Full release verification | 13 |

### Pull requests, including stacked feature bases

All PR open/reopen/synchronize/label/unlabel events evaluate current selection.
The pending-version check runs routing and gate fixtures; CVE and peer success
precedes expensive verification. The package dry-run includes unit tests,
type checking, lint, build, packed consumer smokes and npm **dry-run**.
Docker's matrix independently checks out and builds each example; Docker-only
does not require a package dry artifact. When both are selected, dry must
actually succeed before Docker can start. A failed, cancelled or unexpectedly
skipped selected dry run cannot enable Docker.

The final `Quality` check requires successful routing, CVE and peers, successful
selected jobs and skipped unselected jobs. If a selected job is missing,
failed or skipped, the receipt fails. A cancelled run does not publish.
A full 0.0.78 release-check must have all **13 actual successful jobs** for the
exact reviewed head, including all eight Docker jobs and `Quality`.
Earlier 0.0.75–0.0.77 workflow full checks had 12 jobs; the receipt is new.
A partial or skipped result is never full release readiness even if the
workflow summary is green.

After 0.0.78 lands and hosted check names are verified, maintainers can
separately approve adding the stable `Quality` context to branch protection.
It covers the always-required CVE and peer checks plus selected work; it
does **not** replace the required full-release review of all 13 successful
jobs on the exact head. No ruleset or protection change is part of this PR.

A new event supersedes stale in-flight work for the same PR. Other label
changes rerun the current selection. Removing a selector removes only its
contribution to the union; it cannot silently cancel an independent selection.
Existing labels are retained. The older 0.0.75–0.0.77 workflow only recognizes
`release-check` for full checks; the restored partial selectors take effect
only when reviewing the 0.0.78 workflow or a descendant containing it.
Do not rewrite earlier labels or PR heads merely to migrate.

### Push to dev (after merge)

**Gates:** nothing directly — covered by the open PR's `pull_request:synchronize` run.

Pushing to `dev` while a PR from `dev` is open fires two events for the same
commit: `push` and `pull_request:synchronize`. Running cve/peers on both was
pure duplicate work, so `ci.yml` does not trigger on `push -> dev` at all (its
`push` trigger lists only `main`); the PR's `pull_request` run is the one that
actually gates the commit. This also keeps a second, mostly skipped "(push)"
check set off `dev -> main` PRs.

```
  push -> dev
      ↓
  (no CI run — see the PR's pull_request run for cve/peers)
```

If you push to `dev` with **no open PR**, no CI runs until you open one (or
until the weekly schedule catches drift). Open a PR to get immediate feedback.

### Push to main (release candidate)

**`should-release` runs first** — a cheap, unconditional job that checks whether `package.json`'s
version is already tagged (`git rev-parse -q --verify refs/tags/v<version>`). This answers "is there
actually a release pending?" before anything expensive runs, so a push to `main` that doesn't bump
the version (e.g. a docs-only follow-up commit right after a release) doesn't waste CI time — or fail
loudly inside `prepublish-guard.ts` with "already published" — on a run that could never publish
anyway.

**If a release is pending:** full verification completes first. A separate merge-only
`release-tag.yml` workflow then verifies the commit came from a merged PR and is still the current
tip of `main` before creating the release tag and dispatching npm publish.

```
  push -> main
      ↓
  [should-release] ← is package.json's version already tagged?
      ↓
    [cve-scan]
      ↓
  [peer-install-check]
      ↓
  [publish-dry.yml] ← full verification: tests, type check, lint, build, smokes, dry-run
      ↓                 (skipped if should-release says nothing is pending)
  [docker-smoke.yml] ← eight example jobs across three database families
      ↓                 (skipped if should-release says nothing is pending)
  [Quality] ← verify actual selected results
      ↓
    CI completes successfully
      ↓
  [release-tag.yml] ← merged PR + current main tip guard
      ↓
    Create v<version> tag
      ↓
  Dispatch release.yml
      ↓
  release.yml: CVE check → npm publish → GitHub Release
```

**If no release is pending:** `cve` and `peers` still run (cheap, always useful drift checks);
`dry` and `docker` skip cleanly. `release-tag.yml` never creates a duplicate tag, and it can retry
the publish-workflow dispatch if tag creation succeeded but the first dispatch attempt failed.

### Weekly schedule

Only CI schedules the Monday 03:17 UTC CVE and peer drift checks; the CVE
component no longer runs separately. The README uses the CI status badge
rather than a stale standalone CVE badge.

## Concurrency

Runs share a concurrency group keyed by event type and PR number (or ref for
non-PR triggers), so newer work supersedes stale in-flight runs without
cross-stack interference. Scheduled and manual verification cannot cancel
a tag-eligible main push. No branch push duplicates a feature PR event; every
label event re-evaluates the current selection rather than producing all-skipped checks.

## Release Gate

The `should-release` job inside `ci.yml` runs first and decides whether there's anything to release:

```yaml
should-release:
  runs-on: ubuntu-latest
  outputs:
    pending: ${{ steps.check.outputs.pending }}
    dry_requested: ${{ steps.check.outputs.dry_requested }}
    docker_requested: ${{ steps.check.outputs.docker_requested }}
  # Policy uses event labels, dispatch, and pending version on main
```

On a main push, both selectors are true only when the version is not already
tagged. The PR label union and manual CI dispatch select as above. The
receipt verifies actual selected outcomes and prevents unexpected skips from
becoming green release evidence. After successful CI on a main push,
`release-tag.yml` is the merge-only release gate:

```yaml
on:
  workflow_run:
    workflows: ['CI']
    types: [completed]
    branches: [main]

jobs:
  tag:
    if: >
      github.event.workflow_run.conclusion == 'success' &&
      github.event.workflow_run.event == 'push' &&
      github.event.workflow_run.head_branch == 'main'
    # The job also checks that head_sha belongs to a merged PR into main and is
    # still the current main tip immediately before tagging.
    # Creates v<version> and dispatches release.yml.
```

**Key:** `release-tag.yml` is not part of PR CI. It only considers successful CI runs for `main`,
requires the CI commit to belong to a merged PR targeting `main`, and fails closed if `main` has
advanced since that CI run. A red merge cannot publish, and a repeat version exits without creating
a duplicate tag.

The `release.yml` workflow then:
1. Runs the same `npm audit --omit=dev --audit-level=high` check (must match the gate)
2. Verifies, then publishes `npm publish ./publish --access public --tag latest --provenance`
   unless the immutable version is already present on npm
3. Creates the GitHub Release in a separate rerunnable job with notes from `docs/changelog.md`

The split makes partial success recoverable: if npm publication succeeds but GitHub Release
creation fails, rerunning the workflow verifies the tag and package, skips the already-published
version, and retries only the missing GitHub Release.

## Debugging Failures

### PR is blocked by CVE or peers

Check the workflow logs on the PR:
- **cve-scan failure** — Run `npm audit --omit=dev --audit-level=high` locally. Fix vulnerabilities or update overrides in `package.json` (via `npm pkg set overrides.<pkg>="version"`).
- **peer-install-check failure** — Run `npm ci && npx tsx scripts/dev/install-peers.ts && npx tsx scripts/dev/check-peers.ts` locally.

### Checks fail on a PR into dev

Same as PR failures. Cve and peers are the only default gates on dev; pushes
to dev run no CI of their own.

### Push to main fails before release

Check which job failed:
- **cve, peers, dry, docker** — See debugging steps above. The merge is accepted but release is blocked.
- **release-tag workflow failure** — Check the merged-PR and current-main guards first. A stale CI run
  is intentionally rejected so a newer `main` commit can complete its own release gate. For tag
  creation or dispatch failures, check GitHub API permissions; `NPM_TOKEN` is only used later by
  `release.yml` during npm publication.

**`dry` failing with "Version X is already published to npm"** — this shouldn't happen anymore on a
normal push to main; `should-release` is supposed to skip `dry` entirely once the current version is
tagged. If you see it, either `should-release` mis-detected the tag (check `git fetch --tags` locally
and confirm `v<version>` exists), or you requested a full manual CI check of an already-published version. Use an unreleased candidate.

### Release workflow fails after tag is pushed

The tag is already created and public. Manual recovery:
1. Check `release.yml` logs for the specific failure (usually `npm audit` or `npm publish`).
2. Fix the issue locally (e.g., new high-severity CVE found after tagging).
3. Re-run the release workflow manually: GitHub Actions UI → `release.yml` → Re-run failed jobs.

## Environment Variables & Secrets

- **`NPM_TOKEN`** (GitHub secret) — Scoped npm automation token, used by `release.yml` only (not visible during tests/build).
- **`NODE_ENV=test`**, **`ENV=test`** — Set by publish-dry and release workflows to run test suites.

## Triggering Checks Manually

Use the sole verification entry point on an explicitly selected branch:

```bash
gh workflow run ci.yml -r <branch>
```

The manual trigger runs full verification (including the npm dry-run);
it does not publish or tag. Run it on an unreleased version. Do not dispatch
individual components or the release workflow for PR review.

## Adding New Checks

To add a new check (e.g., security linting, license audit):

1. Create `.github/workflows/new-check.yml` with `on: workflow_call:` only.
2. Call it from `ci.yml`:
   ```yaml
   new-check:
     name: New Check
     uses: ./.github/workflows/new-check.yml
   ```
3. Wire the new gate into CI dependencies if required for release; the separate tag workflow requires successful CI.

Example — adding a SPDX license audit:

```yaml
# .github/workflows/license-audit.yml
on:
  workflow_call: {}

jobs:
  audit:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npx license-report check --fail-on unknown
```

Then in `ci.yml`:

```yaml
license:
  name: License audit
  uses: ./.github/workflows/license-audit.yml

dry:
  needs: [should-release, cve, peers, license]  # Gate full verification if needed
```

## Performance Notes

- **PR/dev checks (cve, peers):** ~5–10 minutes
- **Main full verification (cve, peers, dry, docker):** ~20–30 minutes
  - Tests, type check, lint: ~8 min
  - Build: ~3 min
  - Consumer smoke tests: ~5 min
  - Docker smoke tests (8 example jobs): ~15 min
- **Weekly schedule:** CVE and peers only

Docker smoke is the slowest step. Keep it on pending-version main CI and on full release-check requests; performance tuning must not weaken the release gate.

## Rollback

If a release ships with a critical issue:

1. **Revert the tag locally:**
   ```bash
   git tag -d v<version>
   git push origin :refs/tags/v<version>
   ```
2. **Revert the commits to main** via a new PR (don't force-push main).
3. **File an issue** for the fix and merge as a new commit to main.
4. The next push to main will create a new tag and dispatch a new release.
