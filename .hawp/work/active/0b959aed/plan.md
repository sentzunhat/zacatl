# Audit and refresh Zacatl dependencies after 0.0.64

**Backlog ID (Legacy):** — (UUID-native item)
**UUID:** `0b959aed-8edc-4173-a3da-cd23e61e5c3a`
**Type:** infrastructure
**Reported:** 2026-10-15
**Status:** in-progress · **Priority:** P2

---

## Input (verbatim)

> Review the root runtime and development dependency graph plus all example lockfiles; reconcile current registry versions and advisories, prioritize security fixes, and apply compatible updates with full repository and consumer verification. Keep consumer-owned Tailwind findings separate.

## Intake Summary

This is a fresh maintenance pass after the 0.0.64 release and the completed
`DEPS-063` update. The supplied 2026-10-15 downstream consumer report says Zacatl
0.0.64 is still its consumer range/latest published version at report time and
its production dependency audit is clean. It also reports Tailwind-only
development advisories in that consumer; those belong to the consumer, not this item.
Re-check registry and advisories when implementation begins.

## Current Context

The previous Zacatl dependency pass deliberately deferred some newly published
or major-version candidates, including `pino`, `mongoose`, `@types/node`,
TypeScript 7, Vitest 5 and ESLint 10. Those are candidates to evaluate, not
automatic upgrade instructions. The project has nine examples and release
gates for tests, type checking, lint, build, optional peers, consumer smoke,
publish dry-run and Docker smoke.

## Initial Analysis

**Directly verified:**

- `.hawp/work/closed/2026/10/04/DEPS-063-minor-patch-dependency-updates.md`
  documents the previous root and example-lockfile refresh and its exclusions.
- `.hawp/work/evidence/2026/10/04/bacf99c4-236e-4bd1-ae54-8d96713b383a/evidence.md`
  records the 0.0.64 release and dependency verification.
- This task is planning only; no package manifest, lockfile, or runtime
  dependency has been changed.

**Inferred (not yet proven):**

- Candidates deferred in the prior pass may now have compatible patch/minor
  releases or advisories that justify action. Re-resolve this rather than
  carrying forward old version numbers.

**Likely scope:**

- Root runtime and development dependencies, all example manifests and
  lockfiles, peer/optional-peer compatibility, and direct/transitive audit
  results. Major upgrades remain separate decisions if compatibility risk or
  migration work is material.
- Do not include the downstream consumer's Tailwind toolchain findings unless a
  separate Zacatl dependency path is demonstrated.

## Risk + Review Gate

**Risk:** medium (dependency changes can affect published runtime behavior and
consumer installs).
**Gate:** review the candidate matrix before changing majors, peer ranges,
published API, or release configuration. Prefer compatible updates; do not use
`npm audit fix --force` or unsafe downgrades as a blanket remedy.

## Plan

1. Confirm current `dev`/`main` base, package version, Node/npm requirements,
   and registry latest/dist-tags. Record the checked date.
2. Inventory outdated direct dependencies and inspect transitive advisories
   with `npm outdated`, `npm ls`, `npm explain`, `npm audit` and
   `npm audit --omit=dev`; separate runtime from development-only findings.
3. Review each candidate's release notes/engine and peer constraints. Group
   compatible updates; split major migrations or unresolved vulnerabilities
   into follow-up work items rather than bundling blindly.
4. Update root dependencies and all nine example lockfiles where justified.
   Preserve package-manager consistency and avoid changing example app
   behavior unrelated to dependency compatibility.
5. Verify clean installs, tests, type-check, lint, build, optional-peer checks,
   packed-consumer smokes, all example builds and the eight-example Docker
   matrix. Re-run full and production-only audits.
6. Review the complete diff and changelog/release implications. Do not merge,
   tag, or publish without owner approval.

## Acceptance Criteria

- Current dependency and advisory state is evidenced and categorized by
  production/development and root/example ownership.
- Every applied bump has an explicit compatibility/security rationale; major
  changes are separately approved or split out.
- Root and example dependency trees install reproducibly, with required CI,
  consumer and Docker gates green.
- No consumer-only Tailwind advisory is misreported as a Zacatl finding.
- The final diff and release implications are reviewed; no merge or publish is
  performed by this work item without owner approval.

## Verification

Run `npm ci`, `npm test`, `npm run type:check`, `npm run lint:silent`,
`npm run build`, `npm run check:optional-peers`, consumer smoke, all example
builds, `npm audit`, and `npm audit --omit=dev`; run the PR publish dry-run and
Docker smoke workflows for the release candidate. Exact commands may be
adjusted to the then-current scripts after inspecting `package.json`.

## Backlog + Plan Link

**Status now:** in-progress
**Plan file:** .hawp/work/active/0b959aed/plan.md

## Next Step

- [x] Investigation recorded above (initial evidence only; current versions
  must be re-resolved before implementation)
- [x] Write or update the plan file
- [x] Move backlog status to plan-ready

## Implementation checkpoint — 2026-10-16

Patch/minor dependency versions in the root `package.json` and lockfile have been refreshed in the current working tree. `npm ci`, source/test/script type checking, source/test/script linting, and the Zacatl build pass. The focused service tests also pass under Node 26 x86_64.

This is not full completion of the dependency audit: the install reports seven high-severity advisories, and registry/advisory review, example lockfiles, optional peers, consumer smokes, Docker matrix, and production-only audit remain to be checked. Keep this item in progress until those acceptance criteria are addressed.

### Release candidate dependency review — 2026-10-17

The release candidate on `codex/release-0.0.65` includes the compatible root
dependency refresh already on `dev` and refreshes all nine example lockfiles
to their linked root package metadata. Each example now resolves
`source-map-js@1.2.2`; before refresh, audits of the root and the
`express-sqlite-react` example showed respectively seven high development-only
findings and one high `source-map-js` finding. The example lockfile refresh
removes the latter. Root `npm audit --omit=dev --audit-level=moderate` reports
zero vulnerabilities. Root `npm audit` still reports seven high findings
under development tooling (`braces`, `chokidar`, `fast-glob`, `globby`,
`http-proxy-middleware`, `micromatch`, `tsc-alias`); npm's offered fixes are
breaking major downgrades, so they are not applied. ESLint 10 and Vitest 5
proposals remain out of this release because their compatibility work is not
complete. The remaining full nine-example build/Docker matrix is a release
gate and has now passed as the eight-container matrix in CI run
[355](https://github.com/sentzunhat/zacatl/actions/runs/39059892471). The
repository's full publish dry-run and consumer smokes also passed in that run.

Consumer smoke fixtures also show that consumers which explicitly install
Sequelize continue to receive the moderate advisory through
`sequelize/node_modules/uuid`; Zacatl's scoped override cannot enforce a
consumer repository's dependency tree. Keep that separately tracked under the
existing website Sequelize/UUID work item.

The lockfile change from Dependabot PR #137 is absorbed across the affected
example locks. PR #137 and compatible older proposals whose versions are
superseded by `dev` were closed, and their stale branch refs were removed.
Breaking-major proposals remain open for separate compatibility decisions:
ESLint 10 (#131, #86), Vitest 5 (#127), and coverage-istanbul 5 (#125).

### Targeted compatible security refresh — 2026-10-22

Updated root `vitest` and `@vitest/coverage-istanbul` from `4.1.11` to
`4.1.12`, and root Vite from `8.3.4` to `8.3.5`, within declared semver
ranges. Refreshed all nine example lockfiles: Vite entries moved from
`8.1.4`/`8.1.5` to `8.3.5` within `^8.1.4`; the separate
`fastify-sqlite-react` Vitest lock entry moved to `4.1.12`. Root package
metadata was synchronized in each example lockfile. A comparison against the
base lockfiles found no package-major updates.

**Verified:** `npm ci`, 85 test files / 765 tests, `npm run type:check`,
`npm run build`, optional-peer checks (309 entrypoint builds), consumer smoke
fixtures, and `git diff --check` passed. Audits report zero vulnerabilities
for all nine examples and zero root production vulnerabilities. The root full
audit retains seven high-severity development-only transitive findings; npm
fixes would require breaking downgrades, so none were applied. The two SQL
consumer fixtures continue to report consumer-owned Sequelize/UUID advisories.

`npm run lint:silent` remains failing on service import-order findings and a
`console` no-undef error in the unrelated local graphics generator; no files
in those paths changed in this dependency slice. The full example build and
Docker matrix were not rerun. Keep this item active until compatible handling
of the remaining development findings and the broader compatibility matrix
are decided and verified.

### Targeted Dependabot review — 2026-11-28

Reviewed the Nov 28 GitHub Dependabot digest against every repository
`package-lock.json` and current GitHub advisories. No manifests or lockfiles
were changed. Detailed evidence and the test environment limitation are in
`.hawp/work/status/2026/11/28/0b959aed/status.md`.

#### Investigation findings

- **Confirmed, critical/high, production dependency tree:** root
  `package-lock.json` resolves `body-parser@2.3.0` and `undici@7.30.0`;
  three example locks resolve `undici@6.29.0`. The advisories require
  `body-parser@2.4.0` / `1.20.9` and `undici@6.29.1`, `7.30.1`, or `8.12.2`
  respectively. Body-parser's compressed request path can terminate the
  process on one crafted request when parsing is mounted; Undici's vulnerable
  Fetch path can terminate a Node process on a malicious response.
- **Confirmed, critical/high, production example dependency:**
  `examples/express-mongodb-react/package-lock.json` resolves
  `mongoose@9.7.4`; `examples/fastify-mongodb-react/package-lock.json` resolves
  `mongoose@9.8.0`. Both predate the `9.9.2` critical fix for
  `countDocuments()` filter sanitization and the `9.11.4` high fix for
  connection-level `sanitizeFilter`. Root `mongoose@9.11.2` is dev-only and
  clears the critical threshold but not the later high fix. Zacatl declares
  Mongoose as an optional peer; exploitability depends on a consumer's Mongoose
  query path and attacker-controlled filters.
- **Confirmed, production transitive dependency:** root
  `package-lock.json` resolves `fast-uri@4.2.1` and four nested
  `fast-uri@3.1.8` copies. All are below the advisory fixes `4.2.3` and
  `3.1.9`. Impact depends on using the affected URI parsing/normalization
  behavior with attacker-controlled references or host-policy checks; source
  inspection did not prove those specific options are invoked by Zacatl.
- **Confirmed, critical but development-only:** root and all nine example
  locks resolve `vite@8.3.5`. The digest's CVE-2026-112942 fix is already
  included in 8.3.5, but the newer critical GHSA-p4f5-76q4-ffq7 affects
  8.3.0–8.3.6 and is fixed in 8.3.7. Exploitation requires the Vite dev
  server to be exposed to the network; recommend at least 8.3.7 after the
  registry/release check at implementation time.
- **Already patched in inspected locks:** root and
  `examples/fastify-sqlite-react/package-lock.json` contain
  `@vitest/mocker@4.1.12`, the fix for the digest's `4.1.11` alert. No change
  is indicated for this package based on that alert.

#### Reviewable fix slices

1. **Runtime/transitive security patch set (high):** update body-parser,
   Undici, and all `fast-uri` copies within compatible majors in the root and
   affected example lockfiles. Verify root production audit, all affected
   example audits, Express compressed-body handling, and Fastify/example
   smokes.
2. **Mongoose security patch set (high):** align the root dev dependency and
   both MongoDB example dependencies/locks to at least `9.11.4` (re-check
   current advisory and registry state first). Keep the public optional-peer
   range semver-compatible; verify Mongoose adapter tests and both Mongo
   example builds/smokes. Do not change the peer's major line without review.
3. **Vite dev-tooling security patch set (critical advisory, dev-only):**
   update root and all nine example lockfiles to at least `8.3.7`, then run
   the Vite-backed example build/smoke matrix. Keep the advisory's network
   exposure precondition explicit.
4. **No-op confirmation:** retain `@vitest/mocker@4.1.12`; confirm its alert
   stays resolved against the current default branch before any further
   Vitest update.

These were candidate slices under this existing dependency-audit work item.
The owner authorized implementation on 2026-12-02; the implementation and
current verification state are recorded below.

### Compatible security update implementation — 2026-12-02

#### Evidence checked

- Repository root was `sentzunhat/zacatl`; starting branch `main` and HEAD
  `ba5607aceae79e0e71d2e246ce5c3befac0e9fec`, with no upstream changes after
  `git fetch origin main`. Node was `v26.3.0`, npm `11.17.0`, matching the
  repository's declared Node `>=26.0.0` and npm `>=11.0.0` engines.
- The root manifest, nine example lockfiles, example manifests, CI workflows,
  and npm audit trees were inspected. The checked package is `0.0.66`; npm
  registry latest and the GitHub latest release both still report `0.0.66`
  (GitHub release `v0.0.66`, published 2026-10-22). No version bump was made.
- The initial root audit reported 18 findings (1 critical, 7 high,
  10 moderate); `npm audit --omit=dev` reported 7 production-path findings
  (3 high, 4 moderate). The nine example audits exposed Mongoose critical
  findings in both Mongo examples and high findings in the four SQLite
  examples. This is current lockfile evidence, not proof that every vulnerable
  code path is reachable in every consumer deployment.
- Current npm registry versions checked included body-parser `2.4.0`, Undici
  `8.14.0`, fast-uri `4.2.4`, Mongoose `9.13.1`, Vite `8.4.1`,
  `@typescript-eslint/eslint-plugin` `8.74.0`, cross-spawn `8.0.0`, ws
  `8.23.1`, tar `8.0.5`, and http-proxy-middleware `4.2.2`. For compatibility,
  updates below stay in existing major lines; the Vite fix uses the minimal
  patched Vite 8.3 line at `8.3.8` rather than moving to 8.4.

#### Updates applied

- Root `package-lock.json`: body-parser `2.4.0`; Undici `7.30.3` and nested
  `6.29.1`; fast-uri `4.2.4` and nested `3.1.9`; cross-spawn `7.1.2`;
  follow-redirects `1.16.3`; glob `13.0.7`; http-proxy-middleware `4.2.2`;
  Mongoose `9.13.1`; qs `6.17.1`; tar `7.5.24`; ws `8.23.1`; and the
  TypeScript-ESLint packages `8.74.0`. Vite is `8.3.8`.
- Both MongoDB example locks now resolve Mongoose `9.13.1`. The four SQLite
  example locks now resolve Undici `6.29.1`; their tar resolution remains on
  `7.5.22` because the parent ranges are `^7.5.4` / `^7.5.10` and current tar
  advisories require `8.0.2` or later.
- Root Vite and the eight frontend manifests/locks now set a minimum of
  `8.3.8`, which is in their existing Vite 8 major range. The ninth example,
  `examples/node-sqlite-store/`, has no Vite resolution. `@vitest/mocker`
  remains at the already-patched `4.1.12`.
- No runtime source, optional-peer range, unrelated dependency, or Zacatl
  package version was changed.

#### Dependency inventory and path classification

| Finding / path | Observed scope and risk | Implementation state |
| --- | --- | --- |
| body-parser | Root production tree at 2.3.0; high request-triggered DoS advisory. | Updated to 2.4.0. |
| Undici | Root production 7.30.0; four SQLite example production locks at 6.29.0; high DoS/TLS/redirect advisories. | Root 7.30.3; examples 6.29.1, staying in each major. |
| fast-uri | Root production tree at 4.2.1 and four nested 3.1.8 copies; moderate URI parsing advisories. | Updated to 4.2.4 and 3.1.9. |
| ws / qs | Root production tree: ws 8.21.3 through @fastify/http-proxy; qs 6.16.0 through request parsing. | Updated to ws 8.23.1 and qs 6.17.1. |
| glob / minimatch | Root production path: @fastify/static 10.1.6 → glob 13.0.7 → minimatch 10.2.6; moderate findings. Minimatch is also shared with dev tooling. | Remain unresolved. Existing parent ranges do not select a patched version; review parent majors or a scoped override and regression coverage. |
| tar | Root dev path through sqlite3 6.0.1 / node-gyp; four SQLite example production locks use the same dependency family. High advisories affect tar 7.x; fix starts at 8.0.2. | Root moved 7.5.22 → 7.5.24 but remains vulnerable; example locks stay 7.5.22. No major override applied. |
| cross-spawn | Root dev tooling through ESLint; critical Windows batch-file command injection when untrusted arguments reach batch files. | Updated 7.0.6 → 7.1.2 within major 7. Windows-specific behavior remains a regression test risk. |
| follow-redirects | Root dev-only path through mongodb-memory-server; high finding. | Updated 1.16.1 → 1.16.3. |
| http-proxy-middleware | Root dev dependency / optional peer tooling; high findings. | Updated 4.2.0 → 4.2.2; optional-peer range unchanged. |
| Mongoose | Root dev dependency 9.11.2; production direct dependencies in both Mongo examples at 9.7.4 / 9.8.0; critical/high filter-sanitization advisories. | Root and both examples now use 9.13.1 in major 9; optional-peer range unchanged. |
| TypeScript-ESLint | Root dev-only packages at 8.71.2; moderate findings in its parser/tooling tree. | Compatible 8.x packages updated to 8.74.0; TypeScript remains in the supported <6.1.0 peer range. |
| Vite | Root and eight frontend dev-tooling locks; upstream critical dev-server RCE through 8.3.6 if the server is network-exposed. | Root and eight frontends use 8.3.8; the ninth example has no Vite resolution. |
| @vitest/mocker | Root and a SQLite example already at patched 4.1.12. | No change. |

Example-level npm audits now show five clean lockfiles and one remaining high
tar finding in each of the four SQLite examples. The Postgres and Mongo
examples audit clean after their applicable updates.

#### Current audit findings and deferred decisions

- Root full audit is reduced from 18 to 3 findings: moderate `glob` and
  `minimatch`, plus high `tar`. Root production-only audit reports the two
  moderate `glob`/`minimatch` paths. `glob` is resolved under
  `@fastify/static@10.1.6` with `glob@^13.0.0`; the current glob fix is newer
  than the lockfile's compatible line. `minimatch` is shared by the glob and
  TypeScript-ESLint trees; npm's patched line is 11.x while parent ranges
  resolve 10.x. Assess parent-major compatibility or a narrowly scoped
  override before changing either path.
- Each Mongo/Postgres/no-database example audit is clean. Each of the four
  SQLite example audits retains one high `tar` finding. Fixing it requires
  moving beyond the locked tar 7.x ranges in `sqlite3@6.0.1` / `node-gyp`; do
  not force tar 8 into those parents without install/build compatibility
  evidence.
- Vite's upstream critical advisory GHSA-p4f5-76q4-ffq7 affects versions
  through 8.3.6 and lists 8.3.7 as patched; Vite `8.3.8` is selected. The
  advisory requires the development server to be exposed to the network.
  npm's audit report did not include this Vite advisory at the time checked;
  the upstream Vite advisory was separately inspected.
- The consumer smoke fixture passed; its SQL fixtures still report the known
  Sequelize-owned `uuid` advisory, and the SQLite fixture reports the tar
  advisory. These are not newly attributed to Zacatl's own direct runtime
  source.

#### Verification and next sequence

- **Passed:** `npm ci`; `npm test` (85 files, 766 tests); `npm run type:check`;
  `npm run lint:silent` (0 errors, 45 warnings); `npm run build`;
  `npm run check:optional-peers` (311 entrypoint builds);
  `npm run smoke:consumers`; and `git diff --check`.
- **Audit result:** root full `npm audit` exits nonzero for the remaining
  three findings; root `npm audit --omit=dev` has two moderate findings. All
  nine example lockfiles were audited: five are clean; the four SQLite
  examples each retain one high tar finding. The audit exit failures are
  documented residuals, not passing checks.
- **Passed on the review PR:** hosted CI run
  [46950424981](https://github.com/sentzunhat/zacatl/actions/runs/46950424981)
  passed the pending-release check, production CVE scan, and peer-install
  check. Publish dry-run and the integrated Docker job were correctly skipped
  by the PR workflow because there is no new package version and no opt-in
  label. The separate eight-example Docker CRUD matrix
  [46950334556](https://github.com/sentzunhat/zacatl/actions/runs/46950334556)
  completed successfully for all eight configured examples.
- Review PR: [#191](https://github.com/sentzunhat/zacatl/pull/191), branch
  `chore/deps/package-security-updates`. The implementation and toolchain
  checks were run at `f42ae71771c25e07f9f4bbccef9351c54a0093f5`; no merge,
  publish, or release was performed. Package version remains `0.0.66`.
- After the HAWP-only follow-up, PR synchronization CI run
  [46951205235](https://github.com/sentzunhat/zacatl/actions/runs/46951205235)
  passed on head `4b5d2e86b743ac019bfc33786485ff9915f48cba`; the manually
  dispatched CI run [46951272233](https://github.com/sentzunhat/zacatl/actions/runs/46951272233)
  passed on the same head. The Docker run was completed before that docs-only
  follow-up, at `f42ae717`; application and workflow files were unchanged.
- Keep this item active for review of the patch-only PR and a separate
  compatibility decision for the `@fastify/static` 11 dotfile behavior and
  SQLite `tar` 8 path. Do not claim the residual audits are clean.

### Owner-approved patch release preparation — 2026-12-02

After rechecking npm and GitHub, the owner authorized preparing the next patch
version because `0.0.66` is already published. npm latest and the latest
GitHub release remain `0.0.66`; the new `0.0.67` version is not published.
Updated `package.json`, the root lock, all eight example lockfiles that embed
the local Zacatl package, and `docs/changelog.md` for the `0.0.67` release
candidate. The release changelog now records that `0.0.66` was published on
2026-10-22. `.node-version` and `.npm-version` now match the already tested
Node `26.14.0` and npm `12.2.3` toolchain, as do `packageManager` and CI/release
workflow pins.

**Directly verified:** root `npm ci` and `npm run prepublish:guard` pass;
the guard confirms version/changelog alignment for
`@sentzunhat/zacatl@0.0.67` and that `0.0.67` is not yet published. All nine
example directories installed and their available builds completed under
Node `26.14.0` / npm `12.2.3`; the Neutralino experiment has no production
build scaffold, and npm 12 blocked native SQLite install scripts under
example-local policy. No tag, merge, or npm publish has been made. Full
publish dry-run, Docker, and PR CI for the updated `0.0.67` candidate are to
be run on the updated PR head before review completion.

The request to migrate the publisher is owned by existing P0 item
`NPM-OIDC-001` (`c875af4f-bf21-452e-a60d-cb1efa4c3d9f`); it has been
reactivated at
`.hawp/work/active/c875af4f-bf21-452e-a60d-cb1efa4c3d9f/plan.md` rather than
duplicated. Its plan is ready for review; actual npm/GitHub publisher
settings and successful OIDC publication remain unverified and are outside
this dependency PR.

Sources: `.hawp/work/status/2026/11/28/0b959aed/status.md`, current root and
example `package-lock.json` files, `.github/workflows/ci.yml`,
`.github/workflows/docker-smoke.yml`, and upstream advisories:
[body-parser](https://github.com/advisories/GHSA-27r3-jxmh-p828),
[Undici](https://github.com/advisories/GHSA-xjj6-f33q-929c),
[cross-spawn](https://github.com/advisories/GHSA-ghv9-86vm-4v8m),
[Vite](https://github.com/vitejs/vite/security/advisories/GHSA-p4f5-76q4-ffq7),
[tar](https://github.com/advisories/GHSA-7c32-79xj-j3jp), and
[Mongoose](https://github.com/advisories/GHSA-gg4r-jv3p-qx3c).

### Dependency review PR verification — 2026-12-02

The registry and GitHub latest release were rechecked before the review PR:
`@sentzunhat/zacatl@0.0.66` remains npm `latest`, and the latest GitHub release
is `v0.0.66`. The package version is unchanged. Node `v26.14.0` is the current
Node 26 LTS and npm `12.2.3` is the current npm latest. The repository had
declared `packageManager: npm@12.0.0` and pinned Node `26.3.0` in its CI and
release workflows. This branch updates the package-manager declaration and
workflow pins to Node `26.14.0` plus explicit npm `12.2.3` installs; both were
used for local verification. Official references: [Node downloads](https://nodejs.org/en/download/current/),
[Node release schedule](https://github.com/nodejs/Release), and
[npm registry package](https://www.npmjs.com/package/npm).

#### Remaining advisory parent review

- **glob/minimatch:** current root path is `@fastify/static@10.1.6` →
  `glob@13.0.7` → `minimatch@10.2.6`. Registry metadata shows
  `@fastify/static@11.0.0` moves the parent to `glob@^14.0.0`, where
  `glob@14.0.6` is outside the current advisory range and resolves patched
  `minimatch@11.0.10`. However, v11 changes the default for serving dotfiles
  from `allow` to `ignore`; this changes observable static-file behavior.
  Keeping v10 and forcing glob/minimatch across the declared major ranges is
  also unverified. Defer this path from this compatible patch set pending
  explicit compatibility policy and regression coverage.
- **tar:** current root and SQLite example path is `sqlite3@6.0.1` /
  `node-gyp@12.4.0` → `tar@7.5.24`. `sqlite3@6.0.1` declares tar `^7.5.10`
  and peer `node-gyp@12.x`; `node-gyp@12.4.0` declares tar `^7.5.7`. Current
  patched tar is `8.0.5`; current `node-gyp@13.1.0` still declares tar 7 and
  does not satisfy sqlite3's node-gyp peer. A tar 8 override crosses both
  parents' declared major ranges, so no override was made without native
  install/build evidence.

#### Local verification under latest Node/npm

- **Passed:** root install, type-check, lint (0 errors; 45 warnings), build,
  optional-peer checks (311 entrypoint builds), consumer smoke, and all 766
  tests. The first full test run had a shared MongoDB 8.2.6 download/MD5 lock
  failure; rerunning with the already cached MongoDB 8.0.0 and Vitest
  `--fileParallelism=false` passed all 85 files and 766 tests.
- **Passed:** clean install and build across all nine example directories.
  The Neutralino experiment has no committed lockfile; it used a no-save,
  no-lock install and its build script reports that no production build is
  scaffolded. npm 12 blocked SQLite example install scripts under each
  example's allow-scripts policy; installs and TypeScript/Vite builds passed.
  Docker CRUD matrix remains the check for actual container/native runtime
  behavior.
- **Audit residuals:** root full audit reports 2 moderate (`glob`,
  `minimatch`) and 1 high (`tar`); root `--omit=dev` reports the 2 moderates.
  Five example audits are clean; four SQLite example audits each report the
  same high `tar` advisory. These findings are documented as unresolved, not
  passing audits.
- `git diff --check` passed before the final HAWP/CI edits. Docker matrix and
  hosted CI are pending on the review PR. No publish dry-run or version bump
  is included because `0.0.66` is already published.

#### Updated review PR verification — 2026-12-02

The owner approved preparing patch `0.0.67` and running the full hosted review
checks. Registry guard confirms `0.0.67` is not published. To make the dry-run
compatible with pinned npm 12, the branch serializes Vitest file execution for
the dry-publish command and updates the consumer smoke helper for npm 12's
object-shaped `npm pack --json` output. The fixture now explicitly allows
sqlite3's native install script where that peer is used.

- Hosted CI on final implementation head
  `f121efc6b24540b3d5ca62147758e401c3be30d3` passed pending-release, production
  CVE scan, and peer-install checks. PR-conditional publish and Docker jobs
  remain skipped by design.
- Manual publish dry-run
  [46972648849](https://github.com/sentzunhat/zacatl/actions/runs/46972648849)
  passed all 766 tests, type checks, lint, build, publish preparation, 311
  optional-peer entrypoint checks, consumer install/build smokes, and npm
  publish dry-run. No publication occurred.
- Manual Docker smoke
  [46970309457](https://github.com/sentzunhat/zacatl/actions/runs/46970309457)
  passed all eight configured examples, including container health, CRUD, and
  SPA smoke.
- Repeated the Docker matrix at final PR head
  `14b6d371396de22c58c19412222c0ddc9c57e13a` in run
  [46973489325](https://github.com/sentzunhat/zacatl/actions/runs/46973489325);
  all eight example containers passed health, CRUD, and SPA smoke.
- An initial parallel test attempt failed one Mongo memory-server suite with
  `spawn ETXTBSY`; the serial dry-run adjustment passed on hosted CI. A local
  Node 26 rerun with MongoDB 8.0.0 and file parallelism disabled passed all
  85 files / 766 tests. The system default Node 18/npm 8 is below this repo's
  pin; explicit Node 26.14.0 was used locally.

The open PR is
[sentzunhat/zacatl#191](https://github.com/sentzunhat/zacatl/pull/191), current
head `f121efc6b24540b3d5ca62147758e401c3be30d3`. The root full audit still has
2 moderate `glob`/`minimatch` and 1 high `tar`; four SQLite example audits
retain high `tar`. These compatibility risks remain outside this patch set.
The prior pending-verification statements above are superseded by this result.

#### Remaining audit remediation — 2026-12-02

Rechecked current registry versions and npm audit data after the hosted 0.0.67
dry-run. Current root tree was `@fastify/static@10.1.6` → `glob@13.0.7` →
`minimatch@10.2.6`, and `sqlite3@6.0.1` / `node-gyp@12.4.0` → `tar@7.5.24`.
Current npm advisories affect glob through `14.0.5`, minimatch through
`11.0.7`, and tar through `8.0.1`. Registry fixes are available in
`glob@14.0.6+`, `minimatch@11.0.8+`, and `tar@8.0.2+` (rechecked latest
resolutions: glob 14.0.7, minimatch 11.0.10, tar 8.1.0).

Applied the compatible remediation in the review branch:

- Updated `@fastify/static` to `^11.0.0`; this parent selects patched glob 14
  and minimatch 11. To make hidden-file behavior explicit and stable,
  Fastify static registration sets `dotfiles: 'ignore'`. This is an intentional
  security hardening from the prior allow-by-default behavior. The adapter
  unit test asserts the option, and a real Fastify HTTP smoke returned 200 for
  a public file and 404 for a dotfile.
- Scoped root overrides force `tar@^8.1.0` only under `sqlite3` and
  `node-gyp`. The four SQLite examples use the same scoped overrides. The
  example manifests explicitly permit the `sqlite3@6.0.1` native lifecycle
  script under npm 12's `allowScripts` policy.

Trial worktree verification on Node 26.14.0/npm 12.2.3:

- `npm audit` and `npm audit --omit=dev`: 0 findings in root.
- `npm audit`: 0 findings in all nine example lockfiles.
- `npm ls tar glob minimatch --all`: static resolves glob 14.0.7 → minimatch
  11.0.10; `sqlite3` and `node-gyp` resolve tar 8.1.0; remaining minimatch
  3.1.5 copies are within their unaffected v3 advisory scope.
- Unit suite: 85 files / 766 tests passed with MongoDB 8.0.0 and serial file
  execution. Type checks, lint (0 errors; existing warnings), build, 311
  optional-peer checks, packed consumer smokes, and all nine example clean
  installs/builds passed. SQLite install scripts were allowed; only optional
  `fsevents` scripts remained skipped on macOS.
- The synthetic SQL consumer smoke can still report tar/uuid findings when
  that independent consumer installs its own sqlite3/Sequelize peers. Zacatl
  cannot impose its npm overrides on a consuming root project. The shipped
  SQLite examples' own locks are clean; retain the smoke results as
  consumer-owned findings rather than attributing them to Zacatl's package.

#### Final branch verification — 2026-12-02

The remediation is committed at `35f5386830942715d3f285c221030430570f9868`
on `chore/deps/package-security-updates`. Repeated audits against the final
branch lockfiles report 0 root findings, 0 root production findings, and 0
findings in each of the nine example lockfiles.

- Hosted PR CI
  [46977658775](https://github.com/sentzunhat/zacatl/actions/runs/46977658775)
  passed pending-release, production CVE scan, and peer-install checks.
- Hosted publish dry-run
  [46977674712](https://github.com/sentzunhat/zacatl/actions/runs/46977674712)
  passed end to end: all 766 tests, type-check, lint, build, package prep,
  optional-peer checks, consumer smoke, and npm publish dry-run. No package
  was published.
- Hosted Docker smoke
  [46977673688](https://github.com/sentzunhat/zacatl/actions/runs/46977673688)
  passed all eight example containers, health checks, CRUD, and SPA smoke.

The PR remains open for review; no merge, tag, or release occurred. Keep the
HAWP item active until the review outcome is recorded. The npm OIDC migration
remains a separate active work item.

#### Follow-up on 0.0.67 — 2026-12-16

PR #191 merged at `42654a1e`. The next audit found MongoDB 7.5.0 nested
under the memory-server test fixture and affected semver versions in the
root and six example locks. On `chore/refresh-dependencies`, memory-server
12 uses the existing MongoDB 7.9.1 driver. The semver patches are 6.3.2
and 7.8.6. This refresh also supersedes Dependabot PRs #214–217.

Local verification on Node 26.14.0 / npm 12.2.3: zero root, production and
example audit findings; 766 tests passed with MongoDB 8.0.0. Type checks,
lint, build, peer imports, all 311 optional-peer checks, nine example builds
and five packed consumer smokes passed. The dry pack matched the published
0.0.67 SHA-512. Separate installs against published 0.0.67 reproduced the
SQL fixture findings: Sequelize/uuid for both and tar for SQLite. These
remain consumer-owned. After merge, recheck the default-branch alerts.

#### Prepare 0.0.68 on PR #218 — 2026-12-17

The opt-in [hosted dry-run](https://github.com/sentzunhat/zacatl/actions/runs/49882348008)
stopped at the duplicate-version guard because 0.0.67 is already on npm.
The pending-release, peer-install, and CVE jobs passed before the dry-run;
Docker did not run. Follow [the version-update guide](../../../../docs/skills/version-updates.md)
for the patch candidate. Align the root manifest, changelog, and the linked
package metadata in the root and nine example lockfiles. Verify the new PR
head with CI; do not merge, tag, or publish as part of this preparation.

### Root lockfile follow-up — 2026-12-18 (historical checkpoint)

- **Base:** `main` at `3d5b3d6e1a4f3a85f6e8ac2cd96e59527e3468d4`. PR #218 merged; npm `0.0.68` is already published. Neither `dev` nor `development` exists remotely at this checkpoint.
- **Scope:** consolidate the exact root lockfile changes proposed in Dependabot #222–#225. Retain the declared version ranges, optional peers, example lockfiles, and release version. This is a maintenance candidate, not a release; no merge, tag or publish.
- **Candidate:** `@types/node` 26.6.5 → 26.6.12, Prettier 3.9.10 → 3.10.3, tsx 4.23.15 → 4.23.16, and runtime js-yaml 5.4.3 → 5.6.0. The js-yaml release introduces a nested argparse 3.0.4 while the existing development-only argparse 2.0.1 remains for other tooling.
- **Evidence before integration:** the four incoming PRs are based on the same main SHA and each reports a successful ordinary CI run. The consolidated lock JSON was compared structurally against all four exact PR heads: six dependency records changed and the root package metadata is identical. The combined PR's hosted checks must still run. Do not treat individual green PRs as aggregate verification.
- **Review gate:** run clean install/CVE and peer checks on the candidate. Use the existing verification workflow before treating the runtime YAML change as release-ready. Example upgrades and repository-wide audit follow-ups remain on this plan. Leave incoming bot PRs open until the consolidation is reviewed.

### Release-candidate handoff — 2026-12-22

- **Current scope:** [draft PR #226](https://github.com/sentzunhat/zacatl/pull/226) prepares the single `0.0.68` → `0.0.69` patch release. The root manifest, root and nine example lockfiles, and changelog agree. Example lockfile edits only synchronize the linked Zacatl version; runtime and optional peer ranges, public APIs, and release workflows are unchanged.
- **Verified implementation:** `1d72a98904dcf06cc2f28aa7314a022c48e05dea`; [GitHub Actions run 50653108196](https://github.com/sentzunhat/zacatl/actions/runs/50653108196) passed all 12 jobs, including the publish dry run and eight Docker example smokes. This handoff edit does not change the tested implementation. Check CI for the current PR head before merging.
- **Next:** Maintainer reviews the draft and verifies the current head and branch requirements before choosing to merge. No merge, tag, or publication is part of this handoff.

### 2026-12-22: 0.0.70 documentation and compatible dependency candidate

- Rechecked the release state: PR #226 merged, tag `v0.0.69` and npm `0.0.69` are live. Prepared one new patch, 0.0.70, and synchronized the linked framework version in all nine example locks.
- Refreshed root and Fastify/SQLite/Svelte example lockfile resolutions within their existing direct ranges. This includes the previously omitted tsc-alias and Vite updates, plus Fastify, js-yaml, Svelte and testing/build tooling. The backend declares its own tsx dev dependency and imports the Zod compilers from Zacatl's public Fastify module. Preserve consumer peer ranges; the shared MongoDB driver remains 7.9.1 to satisfy Mongoose's `~7.9`. Do not take TypeScript 7, Vitest 5, ESLint 10 or MongoDB 8 migrations implicitly.
- Node 26.14.0/npm 12.2.3: release dry run passed: 85 files/766 tests, types, lint, framework build, 311 optional-peer entry checks, five packed consumer build/runtime smoke tests, and dry-run packaging. Tests used the cached MongoDB 8.0.0 binary. No publish was performed.
- All nine examples installed from their locks and built. Root and all nine example lockfile audits reported zero findings. This does not cover arbitrary downstream installs: the un-overridden Sequelize SQLite consumer audit still reports one high and three moderate findings; the Sequelize Postgres fixture reports three moderate findings. Preserve those diagnostics; optional peer package choices and overrides belong to the consumer.
- Fresh local walkthrough and a fresh Docker-image browser/restart test are recorded in the [completed onboarding item](../../closed/2026/12/22/d5a3da63/plan.md). Only this example was run through Docker for this patch, not the full eight-image CI matrix.

### 2027-01-01: isolated MongoDB driver 8 migration draft

- Base: merged consolidated maintenance PR #253, main `7ce051a9e9e6195c70e3f06885be5174cff57f9d`. The unreleased package remains `0.0.76`.
- Investigate Dependabot #232 as a separate major-dependency lane. Advance the root development driver to MongoDB 8.0.0/BSON 8 while retaining optional peer compatibility with MongoDB 7 and adding MongoDB 8. Mongoose 9.13.7 and the memory-server retain their own compatible MongoDB 7/BSON 7 installations; do not force them to driver 8. Node 26 meets driver 8's engine requirement. The nine linked example lock records mirror the revised manifest without replacing example resolutions.
- Add a native driver/Mongoose shared-database regression using string ID interchange across BSON majors and packed consumer fixtures for both native driver majors. Clean npm 12.2.3 installation and test TypeScript compilation passed. Runtime, package and release checks are separate evidence; the new PR remains draft.
- Main's strict consumer audits are still blocked by Fastify/static/glob. Do not lower audit thresholds, skip required checks, merge, mark ready, tag, or publish in this migration. Vitest 5 is a separate subsequent draft.

### 2027-01-01: Vitest 5 migration, second dependency draft

- Base: MongoDB compatibility branch at `303a2270e9f42de11ad5c389261f42288c40a5ce` (draft PR #255), itself directly based on merged PR #253/main. Supersedes the coverage-only proposal in #231 after review; leave original PRs unchanged.
- Upgrade root development-only runner and Istanbul provider together from 4.1.12 to 5.1.2. Provider declares the exact runner peer; both resolve to 5.1.2 on a fresh npm 12.2.3 install. No runtime/package peer ranges, shipped dependencies, examples, release version, test configuration, or audit policy changed relative to the first branch. Production lock records are unchanged.
- Native Node 26.14.0 baseline on main: 85 files / 776 passing tests on Vitest 4.1.12. Independent Vitest 5.1.2 trial: same counts, byte-identical LCOV (99 source files). Stacked candidate: all 86 files / 777 tests pass, including the new MongoDB regression, both in normal serial mode and using the actual `test:coverage` script with `VITEST_MAX_WORKERS=1`. JSON reporter and README coverage updater completed (generated README badge diff intentionally excluded). Coverage statements 92.68%, branches 82.31%, functions 94.37%, lines 92.96%; all 99 source-file coverage totals remain unchanged.
- Clean install, all type checks, lint (zero errors), ESM/CJS build, package prep, 311 optional-peer entry-point checks, all six peer imports and pending-version guard passed. Version 0.0.76 remains unpublished.
- All six packed consumer fixtures installed, compiled and ran, including MongoDB 7 and 8 Mongoose consumers. The unchanged strict audit policy still fails four required consumer audits (non-SQL, Node SQLite, Mongoose driver 7, Mongoose driver 8) via Fastify/static/glob; two SQL fixtures also report consumer-owned findings. Full release-check and Docker are not green; do not mark ready, merge, tag or publish while blocked.
