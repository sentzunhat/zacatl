# Checkpoint — Zacatl dependency security updates

## 1. Title and provenance

Project: public repository `sentzunhat/zacatl`; existing HAWP item
`0b959aed-8edc-4173-a3da-cd23e61e5c3a`, “Audit and refresh Zacatl dependencies after 0.0.64.”
Event window: 2026-10-15 through 2026-12-02. Checkpoint created 2026-12-02
and refreshed 2026-12-05.

Sources checked: the task instructions; `.hawp/work/active/0b959aed/plan.md`;
`.hawp/work/BACKLOG.md`; the Nov 28 companion status; `package.json`; all nine
example lockfiles; npm registry and audit responses; root CI and Docker-smoke
workflows; GitHub release metadata; and upstream package advisories linked
from the plan. Verification is local to this branch unless a remote push
result is stated below.

## 2. Before → During → After

- **Before:** the dependency review was active. The Nov 28 audit identified
  vulnerable runtime and development resolutions, but no dependency files
  had changed. The checkout was on `main` at
  `ba5607aceae79e0e71d2e246ce5c3befac0e9fec`, with the dependency backlog,
  plan, and Nov 28 status already modified/untracked. Those records were
  preserved and carried into this branch.
- **Earlier history:** the existing plan records compatible refreshes and
  release reviews on Oct 16, 17, and 22. The Nov 28 pass added new advisory
  findings and implementation candidates without changing dependency files.
- **During:** checked Node `v26.3.0` / npm `11.17.0`, declared engines,
  current npm advisories and versions, all example lockfiles, CI requirements,
  and the Git workflow standard. Created
  `chore/deps/package-security-updates` from the verified `main` head;
  applied compatible security fixes, updated the existing HAWP plan/backlog,
  ran local checks, committed, and pushed the branch.
- **After:** implementation commit
  `9a5fa241e2dbe5349d74bf12dfe2103cb5499742` is on
  `origin/chore/deps/package-security-updates`. npm registry latest and the
  GitHub latest release still identify Zacatl `0.0.66`; no package version
  bump, merge, publication, or pull request occurred.

## 3. Decisions and strategic impact

Kept updates within existing package major lines. Root and example locks now
include compatible fixes for body-parser, Undici, fast-uri, Mongoose,
cross-spawn, follow-redirects, http-proxy-middleware, ws, TypeScript-ESLint,
and the patched Vite 8.3 line. Vite was raised to `8.3.8` in the root and
eight frontend manifests/locks. The ninth example,
`examples/node-sqlite-store/`, does not resolve Vite. `@vitest/mocker@4.1.12`
was already patched and was not changed.

Did not force major overrides for the remaining findings. The root production
tree retains moderate `glob` and `minimatch` advisories; the root full audit
also retains high `tar`. Four SQLite example audits each retain one high
`tar` finding. The `glob` / `minimatch` fixes require reviewing newer parent
ranges, and the SQLite `tar` paths are constrained to tar 7 by
`sqlite3@6.0.1` and `node-gyp`. These need a separate compatibility decision
and install/build evidence.

## 4. Verified completion vs planned or uncertain

- **Verified complete:** `npm ci`; 85 test files / 766 tests;
  `npm run type:check`; `npm run lint:silent` (0 errors, 45 warnings);
  `npm run build`; `npm run check:optional-peers` (311 entrypoint builds);
  `npm run smoke:consumers`; and `git diff --check` passed.
- **Verified audit state:** root audit changed from 18 findings to 3; root
  production-only audit changed from 7 to 2. Five example lockfiles audit
  clean; the four SQLite examples retain one high `tar` advisory each. Audit
  commands with those residual findings exit nonzero. The SQL consumer smoke
  fixtures continue to show their Sequelize-owned `uuid` finding; this is
  consumer fixture evidence, not a Zacatl runtime dependency update.
- **Unproven / outstanding:** the eight-example Docker CRUD matrix and hosted
  CI were not run. A local Docker-matrix command that included broad
  temporary-data cleanup was rejected by the execution environment; no
  containers were started. The full publish dry-run was not run because
  `0.0.66` is already published and the task kept the version unchanged.
- **Confidence boundary:** lockfile findings establish dependency presence,
  not reachability of every vulnerable path in every consumer. Vite's upstream
  critical advisory requires its dev server to be exposed to the network; the
  selected `8.3.8` is past the upstream fixed `8.3.7` floor.

## 5. Continuation state

Current source of truth: `.hawp/work/active/0b959aed/plan.md`, this status
report, and review PR [#191](https://github.com/sentzunhat/zacatl/pull/191).
The item remains in progress while the PR awaits maintainer review. Its code
candidate is `0.0.67`; npm latest and the latest GitHub release remain
`0.0.66` as checked on 2026-12-05. The candidate awaits review.

Next actions:

1. Complete human review of PR #191 and record the decision in the existing
   dependency plan. Keep merge, tag, and publication as separate decisions.
2. Reconcile open Dependabot PRs that overlap the consolidated dependency
   branch after the review decision.
3. Continue the separate npm Trusted Publishing item
   `c875af4f-bf21-452e-a60d-cb1efa4c3d9f` before the January 2027 policy
   deadline; verify live trust settings and arrange a safe first publish.

The December 2 root and nine example lockfile audits reported zero findings.
Historical SQL consumer-fixture advisories remain consumer-owned.
[PR #183](https://github.com/sentzunhat/zacatl/pull/183) is the separate
README banner change and still requires maintainer review. Its HAWP plan
records owner approval for README and LinkedIn Featured use on October 23.

## 6. Cross-project references

Repository discovery checked the `sentzunhat` organization and `beltrd` user
repository listings. `sentzunhat/zacatl` is the confirmed matching public
repository. No matching `beltrd` repository was identified for this Zacatl
dependency work. No other repository was changed.

## 7. Execution record

- **Mode:** EXECUTE.
- **Branch:** `chore/deps/package-security-updates`, created from `main` at
  `ba5607aceae79e0e71d2e246ce5c3befac0e9fec`.
- **Implementation files:** root `package.json` / `package-lock.json`, eight
  frontend `package.json` files and all nine example `package-lock.json`
  files; `.hawp/work/BACKLOG.md`; the existing dependency plan; and the
  Nov 28 companion status captured with its original event date.
- **Implementation commit:**
  `9a5fa241e2dbe5349d74bf12dfe2103cb5499742`, subject
  `patched compatible dependency advisories and recorded verification in HAWP.`
- **Push:** implementation branch push succeeded to
  `origin/chore/deps/package-security-updates`. No pull request, merge, or
  release was created.
- **Checkpoint destination:** this file at
  `.hawp/work/status/2026/12/02/0b959aed/status.md`. Its commit identifier is
  reported in the execution response to avoid a self-referential commit hash.
- **Memory:** no memory update was performed; the HAWP plan and this report
  are the durable project records.
- **Privacy:** public-repository review passed; the report uses
  repository-relative paths and contains no credentials, personal contact
  details, or machine-local paths.
- **HAWP validation:** backlog consistency, evidence integrity, verification
  clarity, and dead-link checks passed. Overall validation reports
  pre-existing completeness failures in unrelated closed work records; no
  closed record was changed for this task.

## Continuation update — 2026-12-02

### Verified after the previous checkpoint state

- npm and GitHub release checks still report `0.0.66`; no package version
  bump was made. Official Node 26 LTS is `26.14.0` and npm latest is `12.2.3`.
  Before this update Zacatl declared npm `12.0.0` and CI/release jobs pinned
  Node `26.3.0`; this branch now aligns those declarations and jobs to the
  tested versions.
- The full test suite passed on the retry with 85 files and 766 tests using
  Node `26.14.0`, npm `12.2.3`, MongoDB `8.0.0`, and Vitest file parallelism
  disabled. The initial attempt against the local 8.2.6 archive failed its
  MD5 check and reported a shared-lock race; its cached files were not removed.
- Root type-check, lint (0 errors, 45 warnings), build, optional-peer checks
  (311 builds), and consumer smoke passed as previously recorded under this
  same Node/npm pair. All nine examples installed and their available build
  scripts completed; the Neutralino example uses no committed lock and only
  reports that production build scaffolding is not present. npm 12 blocked
  native SQLite install scripts under example-local allow-scripts policies;
  the hosted Docker matrix is still needed to verify container installs and
  CRUD behavior.
- Rechecked audits: root full 3 (2 moderate `glob`/`minimatch`, 1 high `tar`),
  root production-only 2 moderate, five examples clean, and four SQLite
  examples each 1 high `tar`. The registry `@fastify/static@11` parent
  candidate brings in patched glob/minimatch but changes the dotfile serving
  default; tar 8 remains outside the current sqlite3/node-gyp declared ranges.
  Neither compatibility change was forced in this patch set.

### Hosted review result

- Open review PR: [#191](https://github.com/sentzunhat/zacatl/pull/191),
  `chore/deps/package-security-updates`; implementation commit tested:
  `f42ae71771c25e07f9f4bbccef9351c54a0093f5`.
- CI run [46950424981](https://github.com/sentzunhat/zacatl/actions/runs/46950424981)
  passed the pending-release check, production CVE scan, and peer-install
  check. Publish dry-run and integrated Docker checks were skipped by the
  repository's PR workflow because no release version is pending and the PR
  has no opt-in labels.
- Manually dispatched Docker matrix
  [46950334556](https://github.com/sentzunhat/zacatl/actions/runs/46950334556)
  completed successfully: all eight configured example containers built,
  became healthy, passed CRUD and SPA root smoke, and tore down.
- PR remains open and unmerged. The dependency audit residuals are still
  present; the next action is maintainer review and a separate compatibility
  decision on the static dotfile behavior and SQLite tar-major path. No
  release or publication is authorized by this checkpoint.
- After the HAWP-only follow-up commit, PR synchronization CI
  [46951205235](https://github.com/sentzunhat/zacatl/actions/runs/46951205235)
  and manual CI [46951272233](https://github.com/sentzunhat/zacatl/actions/runs/46951272233)
  both passed at head `4b5d2e86b743ac019bfc33786485ff9915f48cba`. The earlier
  Docker matrix passed on `f42ae717`; that later commit changed HAWP records
  only, leaving implementation and workflows identical.

## Release candidate update — 2026-12-02

The owner authorized changing the prepared dependency PR to the next patch
release. Registry and GitHub latest are still `0.0.66`, so the PR now prepares
`0.0.67`; package/changelog alignment and npm's unpublished-version check pass
through `npm run prepublish:guard`. A root clean install passed, and all nine
example installs plus available builds passed under Node `26.14.0` / npm
`12.2.3`. No tag, merge, or publish has occurred.
The previous CI and Docker results apply to the dependency/toolchain changes
before the version-only update; full dry-publish and Docker verification are
pending on the updated PR head.

The npm publishing-path request maps to existing P0 HAWP item `NPM-OIDC-001`
(`c875af4f-bf21-452e-a60d-cb1efa4c3d9f`). It has been moved from parked to
active `plan-ready` state. The npm policy
states January 2027 with no exact day; Trusted Publisher account settings,
secret token type, and first successful OIDC publish remain unverified and
need a separate reviewed implementation before that cutoff.

HAWP `work validate` now passes backlog consistency for the reactivated item,
evidence integrity, verification clarity, and dead-link checks. Overall
validation still reports pre-existing closed-record completeness and legacy
filename issues; no unrelated closed work item was changed.

## Follow-up: hosted validation on `0.0.67` — 2026-12-02

The owner approved a reviewable `0.0.67` patch candidate; npm registry latest
and GitHub latest release were rechecked as `0.0.66`. The existing open PR is
[sentzunhat/zacatl#191](https://github.com/sentzunhat/zacatl/pull/191) on
`chore/deps/package-security-updates`, final tested implementation head
`f121efc6b24540b3d5ca62147758e401c3be30d3`.

- Hosted PR CI [46972664027](https://github.com/sentzunhat/zacatl/actions/runs/46972664027)
  passed pending-release, production CVE, and peer-install checks. Conditional
  publish and Docker jobs were skipped; they were run manually below.
- Hosted publish dry-run [46972648849](https://github.com/sentzunhat/zacatl/actions/runs/46972648849)
  passed end to end: 766 tests, type checks, lint, build, package preparation,
  311 optional-peer checks, consumer fixture audits/install/builds, and npm
  publish dry-run. Nothing was published.
- Docker smoke [46970309457](https://github.com/sentzunhat/zacatl/actions/runs/46970309457)
  passed all eight example containers, health checks, CRUD, and SPA smoke.
- Repeated the Docker matrix on branch head
  `14b6d371396de22c58c19412222c0ddc9c57e13a` in run
  [46973489325](https://github.com/sentzunhat/zacatl/actions/runs/46973489325);
  all eight examples passed again.
- Dry-run compatibility fixes: `publish:dry:ci` now runs Vitest without file
  parallelism because parallel Mongo memory-server startup hit hosted
  `ETXTBSY`; consumer fixtures parse both array and object `npm pack --json`
  formats and explicitly permit sqlite3's native install script where used.
  The local serial test run with Node 26.14.0 and MongoDB 8.0.0 passed all 85
  files / 766 tests. System-default Node 18/npm 8 is not the repository pin.
- Existing audit residuals remain unchanged: 2 moderate root
  `glob`/`minimatch`, 1 high root `tar`, and a high `tar` finding in each of
  four SQLite example audits. No major override was forced.

PR is open and unmerged. `0.0.67` remains an unpublished candidate. npm OIDC
work remains the separate active HAWP item
`c875af4f-bf21-452e-a60d-cb1efa4c3d9f`; publisher settings and a successful
trusted publish are unverified. The unrelated dirty
`docs/guidelines/project-context.md` remains untouched.

## Follow-up: remaining npm audit fixes — 2026-12-02

The owner asked to complete the remaining dependency audits on the existing
review branch. In an isolated worktree, current npm reports were rechecked;
the remaining root paths were `@fastify/static` → glob/minimatch and
`sqlite3`/`node-gyp` → tar.

**Directly verified in the trial worktree:** `@fastify/static@11.0.0` resolves
glob 14.0.7 and minimatch 11.0.10; SQLite and node-gyp resolve tar 8.1.0 via
scoped overrides. Root full and production-only audits, and all nine example
audits, report zero findings. All 85 test files / 766 tests, type checks,
lint (zero errors), build, optional-peer checks, consumer smoke, and nine
example installs/builds passed. A live Fastify smoke served a normal file
(HTTP 200) and hid a dotfile (HTTP 404) with explicit `dotfiles: 'ignore'`.

The SQLite examples explicitly allow `sqlite3@6.0.1` lifecycle scripts under
npm 12. Their `npm ci` and build checks passed. Synthetic SQL consumer fixtures
may still report advisories in their independently installed SQLite/Sequelize
peers; package-level overrides cannot govern those external package roots.

The trial changes are being applied to the existing review branch and remain
subject to hosted CI, publish dry-run, Docker smoke, and PR review. No release
or publication occurred.

## Final hosted verification — 2026-12-02

The audit remediation was pushed to
`chore/deps/package-security-updates` at
`35f5386830942715d3f285c221030430570f9868` in the existing PR
[sentzunhat/zacatl#191](https://github.com/sentzunhat/zacatl/pull/191).

- Final lockfile audits: root full 0, root production-only 0, all nine
  example locks 0 vulnerabilities.
- Hosted PR CI
  [46977658775](https://github.com/sentzunhat/zacatl/actions/runs/46977658775)
  passed pending-release, CVE scan, and peer import.
- Hosted publish dry-run
  [46977674712](https://github.com/sentzunhat/zacatl/actions/runs/46977674712)
  passed tests, type/lint/build, package preparation, optional peers,
  consumer smoke, and npm dry-run. Nothing was published.
- Hosted Docker matrix
  [46977673688](https://github.com/sentzunhat/zacatl/actions/runs/46977673688)
  passed all eight configured example containers, health, CRUD, and SPA
  smoke.
- The synthetic SQLite/Sequelize consumer fixtures can still report findings
  in independently installed SQL peers. These are external consumer root
  dependencies and cannot be overridden by Zacatl's published manifest; all
  checked Zacatl example locks are clean.

PR #191 remains open for maintainer review; no merge or publication occurred.
The separate npm OIDC work item remains active for the January 2027 cutoff.

## Project readiness and archival update — 2026-12-02

### Before → During → After

- **Before:** the dependency audit item and its PR were active; PR #191 was at
  `91741c6418a8ffb829efdf51a110e4d4749e4d81`. Its plan header still read
  `plan-ready`, although the backlog and implementation state read
  `in-progress`.
- **During:** reviewed the PR against `main`, re-ran lockfile-only npm audits
  for the root and all nine examples, refreshed GitHub PR state, and ran the
  HAWP work validator. Corrected the stale plan header in the existing HAWP
  plan.
- **After:** commit `c64436014c99fb4e30e87ce6d2e48ae400cc62c0` is pushed to
  `chore/deps/package-security-updates`. PR #191 remains open and
  `REVIEW_REQUIRED`; no merge, tag, or package publication occurred.

### Verified current state

- All ten fresh `npm audit --package-lock-only --json` checks (root plus nine
  examples) reported zero findings. `git diff --check` passed.
- CI run
  [46980892184](https://github.com/sentzunhat/zacatl/actions/runs/46980892184)
  on `c6443601` passed pending-release, CVE scan, and peer-install checks.
  Its opt-in Docker and publish-dry-run jobs were skipped. On implementation
  commit `35f53868`, the hosted Docker matrix and publish dry-run both passed.
- The PR still requires maintainer review. A push notification reported 85
  open vulnerability alerts on the default branch; this differs from the
  clean candidate lockfile audits and should be rechecked after the PR is
  integrated. It is not evidence that the PR candidate audits are failing.
- The backlog records 12 active, 4 parked, and 10 recently closed items.
  HAWP validation passes backlog consistency, evidence integrity, verification
  clarity, and dead links. Overall validation still fails on historical
  closed-item completeness/legacy identifiers across 77 records.
- The social-card work remains a separate PR. The December 2 review used
  the older approval language from the dependency branch. The December 5
  evidence below corrects that reading.

### Team readiness and next sequence

Zacatl is partially ready for team contribution. Repository onboarding,
architecture descriptions, CI, example applications, and HAWP records provide
a useful base. The main friction is that several architecture/documentation
plans refer to older integration points and overlap source-layout work; refresh
those dependencies before parallelizing them. The immediate sequence is:

1. Complete human review of PR #191 and reconcile its overlapping Dependabot
   PRs.
2. Progress the existing npm OIDC plan before January 2027, after checking
   current npm/GitHub trust configuration and safe first-publish timing.
3. Review PR #183 separately for README integration. Check the live LinkedIn
   Featured item if its present display matters.
4. Refresh the composition, source-layout, path-generation, lifecycle, and
   documentation plans against current `main` before splitting work among
   contributors.

The HAWP validator findings in old closed items are historical record debt;
this review made no edits to those records. The checkout still has an unrelated
modified `docs/guidelines/project-context.md`; it was left untouched.

### Execution record update

- **Mode:** EXECUTE for the checkpoint update; project review remained
  read-only.
- **Canonical destination:** this existing file,
  `.hawp/work/status/2026/12/02/0b959aed/status.md`.
- **Files changed for this update:** this checkpoint only. The prior PR review
  fix to `.hawp/work/active/0b959aed/plan.md` was committed separately in
  `c64436014c99fb4e30e87ce6d2e48ae400cc62c0`.
- **Branch/PR:** `chore/deps/package-security-updates`, PR #191. Checkpoint
  commit and push result are reported after the archival commit; no merge or
  release is authorized by this record.
- **Privacy:** this public checkpoint contains project technical state only;
  it omits private account details, credentials, personal contact information,
  and machine-local paths.
- **Memory:** no memory update was performed. Existing memory was consulted
  for the social-card approval boundary; the repository HAWP item and PR are
  the project source of truth.
- **Verification limits:** npm registry/release status was checked on
  2026-12-02; PR #191's latest required checks passed, while Docker and
  publish-dry-run were skipped on the HAWP-only head. LinkedIn account state
  was not inspected.

## Verification refresh — 2026-12-05

- **Verified complete:** GitHub Actions run
  [46982173999](https://github.com/sentzunhat/zacatl/actions/runs/46982173999)
  finished successfully on December 2 at
  `cdfa63be367b2cd9665d57e82c1b39bfa12506d5`. Pending-release, CVE scan,
  and peer-install checks passed. The opt-in Docker and publish dry-run
  jobs skipped. Their successful implementation runs are linked above.
- **In progress:** At 17:30 UTC on December 5, GitHub still showed PR #191
  as open and `REVIEW_REQUIRED`. The npm registry's latest version and the
  [latest GitHub release](https://github.com/sentzunhat/zacatl/releases/tag/v0.0.66)
  both remained at 0.0.66. The 0.0.67 candidate awaits a maintainer decision.
  The preceding audit and implementation results were retained as dated
  evidence.
- **Decided and recorded:** The [social-card plan on the PR branch](https://github.com/sentzunhat/zacatl/blob/17bd6e67b1e5dc7bddd9cdaf5211f7f618b7b22c/.hawp/work/active/a7728e13-5fd4-42bb-ab62-28693f428172/plan.md)
  records owner approval and a signed-in LinkedIn display check on October 23.
  Those records supersede the earlier draft-only approval language. PR #183
  was open and review-required on December 5. Current LinkedIn display
  remains unverified in this refresh.
- **Execution record:** EXECUTE mode updated this existing status report
  only on `chore/deps/package-security-updates` for PR #191. Sources were
  GitHub PR and Actions metadata, npm registry metadata, the HAWP backlog,
  and the social-card plan at the revision linked above. The public diff
  uses repository-relative paths and public source links. The archive commit
  and push verification are recorded in the execution response.

**Resume from:** Open PR #191 at its current head and confirm check results.
The last verified implementation commit is `35f53868`.

**Next objective:** review PR #191 and record the human decision; then reconcile
overlapping dependency PRs and advance the separate npm OIDC work item.
