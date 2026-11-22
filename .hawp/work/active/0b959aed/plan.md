# Review and plan Zacatl dependency updates

**Backlog ID (Legacy):** — (UUID-native item)
**UUID:** `0b959aed-8edc-4173-a3da-cd23e61e5c3a`
**Type:** infrastructure
**Reported:** 2026-10-15
**Status:** plan-ready · **Priority:** P2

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

### Current dependency analysis and proposed update order — 2026-10-29

This is a read-only recheck on `origin/main` at `ba5607ac` (package version
`0.0.66`) following the consumer website audit lead. The consumer report itself
is not treated as proof. The root Zacatl lockfile and example lockfiles were
audited directly; no package manifest, lockfile, source, or install state was
changed. Registry and advisory state must be rechecked when implementation
starts.

#### Observed dependency inventory and compatibility surface

- Root `package.json`: 14 production `dependencies`, 36 `devDependencies`, and
  six `peerDependencies`; every peer is marked optional in
  `peerDependenciesMeta`. The lockfile is version 3 and its root metadata
  matches package version `0.0.66` and manifest ranges.
- Production direct dependencies and manifest ranges:
  `@fastify/http-proxy@^11.6.4`, `@fastify/static@^10.1.6`,
  `express@^5.3.0`, `fastify@^5.12.7`,
  `fastify-type-provider-zod@^7.0.0`, `i18n@0.15.4`,
  `js-yaml@^5.4.3`, `jsonc-parser@^3.3.1`, `pino@^10.4.0`,
  `pino-pretty@^13.2.0`, `reflect-metadata@^0.2.2`,
  `tsyringe@^4.10.0`, `uuid@^14.0.3`, and `zod@^4.6.7`.
- Development direct dependencies and manifest ranges:
  `@eslint/js@^9.39.4`, `@playwright/test@^1.63.0`,
  `@sveltejs/vite-plugin-svelte@^7.3.1`, `@types/express@^5.0.6`,
  `@types/i18n@^0.13.12`, `@types/js-yaml@^4.0.9`,
  `@types/node@^26.6.5`, `@types/react@^19.3.0`,
  `@types/react-dom@^19.3.0`, `@typescript-eslint/eslint-plugin@^8.71.2`,
  `@typescript-eslint/parser@^8.71.2`, `@vitejs/plugin-react@^6.1.2`,
  `@vitest/coverage-istanbul@^4.1.12`, `eslint@^9.39.4`,
  `eslint-import-resolver-typescript@^4.4.5`,
  `eslint-plugin-import@^2.32.0`, `get-tsconfig@^4.14.3`,
  `http-proxy-middleware@^4.2.0`, `mongodb@^7.2.0`,
  `mongodb-memory-server@^11.3.0`, `mongoose@^9.11.2`, `pg@^8.23.1`,
  `pg-mem@^3.0.14`, `playwright@^1.63.0`, `prettier@^3.9.10`,
  `react@^19.3.0`, `react-dom@^19.3.0`, `sequelize@^6.37.8`,
  `sqlite3@^6.0.1`, `svelte@^5.57.2`, `tsc-alias@^1.9.7`,
  `tsx@^4.23.15`, `typescript@^6.0.3`,
  `typescript-eslint@^8.71.2`, `vite@^8.3.4`, and `vitest@^4.1.12`.
- Optional peers and ranges: `http-proxy-middleware@^4.2.0`,
  `mongodb@^7.2.0`, `mongoose@^9.7.4`, `pg@^8.22.0`,
  `sequelize@^6.37.8`, and `sqlite3@^6.0.1`. Adapter entrypoints and optional
  peer imports need coverage whenever runtime dependencies move.
- Nine example `package-lock.json` files exist. Examples declare Node
  `>=26.3.0` and npm `>=11.0.0`; root declares Node `>=26.0.0` and npm
  `>=11.0.0`. Workflows pin Node `26.3.0`. Local audit used Node `26.3.0` and
  npm `11.17.0`, meeting those requirements.
- `.github/workflows/cve-scan.yml` runs
  `npm audit --omit=dev --audit-level=high`. `.github/workflows/ci.yml`
  invokes that scan and peer-install verification on PRs. The publish dry-run
  is label-gated and covers `npm ci`, tests, types, lint, build, optional peers,
  and consumer smokes. The eight-entry Docker matrix is separately
  label-gated. CI does not audit all nine example locks; its CVE step audits
  only the root production graph. No CI run was started by this planning-only
  recheck.

#### Current audit findings — directly verified

On 2026-10-29, `npm audit --json` against the root lockfile reports six
vulnerable package nodes: two high, two moderate, two low; zero critical.
`npm audit --omit=dev --json` still reports four affected production package
nodes: two high and two moderate. This differs from the 2026-10-22 checkpoint,
which reported a clean production audit; these findings supersede that
historical snapshot. The current CVE workflow's high threshold is therefore
expected to fail against this lockfile until both high paths are resolved.

| Root lock node and path | Classification and finding | Registry fix verified on 2026-10-29 |
| --- | --- | --- |
| `body-parser@2.3.0` ← `express@5.3.0` | Production; high DoS via compressed-body trailing bytes ([GHSA-27r3-jxmh-p828](https://github.com/advisories/GHSA-27r3-jxmh-p828)). Express `5.3.0` is still npm `latest` and declares `body-parser@^2.3.0`. | `body-parser@2.4.0` is published, satisfies that range, requires Node `>=18`, and fits Zacatl's Node support. |
| `qs@6.16.0` ← Express and body-parser | Production; moderate DoS when comma-array stringification receives a hostile element ([GHSA-6pq8-jhm2-2vcw](https://github.com/advisories/GHSA-6pq8-jhm2-2vcw)). | Patched `6.16.1` and registry latest `6.17.1` are within the existing `^6.16.0` / `^6.16.1` ranges. |
| `fast-uri@4.2.1` and four `fast-uri@3.1.8` nodes ← Fastify, `fast-json-stringify`, AJV, format/resolver packages | Production; four reviewed advisories cover encoded-scheme spoofing, path equivalence, host confusion, and scheme injection. Highest severity is moderate ([GHSA-w74x-v6f9-j3xg](https://github.com/advisories/GHSA-w74x-v6f9-j3xg); also GHSA-xhq7-xmqj-769h, GHSA-wjr9-j795-jxcr, GHSA-333x-w4r6-6crp). | Patched `4.2.3` and `3.1.9` are published and satisfy observed `^4.0.0` and `^3.0.0` consumer ranges. |
| `undici@7.30.0` ← `@fastify/reply-from@12.6.4` ← `@fastify/http-proxy@11.6.4` | Production; multiple advisories, including high TLS validation bypass, cross-origin cache poisoning/disclosure, and denial of service; also moderate findings ([GHSA-4w7w-5xrc-9h26](https://github.com/advisories/GHSA-4w7w-5xrc-9h26)). | Patched `7.30.1` satisfies `@fastify/reply-from`'s `^7.0.0` range and requires Node `>=20.18.1`. `@fastify/http-proxy@11.6.5` and `@fastify/reply-from@12.8.0` are also available within observed parent ranges; verify the resolved graph rather than assume a parent bump alone fixes it. |
| `undici@6.29.0` ← optional `node-gyp@12.4.0` ← `sqlite3@6.0.1` | Root development install/build tooling; in four SQLite example locks, an optional child of the example's production `sqlite3` dependency, not an application-level `undici` import. | Patched `6.29.1` satisfies observed `node-gyp` range `^6.25.0` and requires Node `>=18.17`. Recheck platform-specific native-install behavior. |
| `deepmerge@4.3.1` ← `@sveltejs/vite-plugin-svelte@7.3.1` | Development-only; low prototype-poisoning advisory ([GHSA-gcqx-w48m-w2h4](https://github.com/advisories/GHSA-gcqx-w48m-w2h4)). | No patched release; npm reports `fixAvailable: false`, and `4.3.1` remains registry latest. |
| `@sveltejs/vite-plugin-svelte@7.3.1` | Development-only low finding surfaced through `deepmerge`; npm reports no fix available. | Plugin `7.3.1` is registry latest and still depends on `deepmerge@^4.3.1`. Track upstream; do not use an unrelated major or unverified override. |

Four example lockfiles have findings: `examples/express-sqlite-react/`,
`examples/fastify-sqlite-react/`, `examples/express-sqlite-svelte/`, and
`examples/fastify-sqlite-svelte/`. Each reports high `undici@6.29.0` in the
optional `node-gyp` install/build path. The two Svelte examples also report the
development-only plugin and `deepmerge` low findings. The other five example
lockfiles report zero findings on this date. These are example-owned lockfile
results, not evidence of consumer Tailwind exposure.

#### Registry update inventory and recommendation

`npm outdated --json` and targeted `npm view` checks confirmed these direct
same-major patch/minor candidates as of 2026-10-29. They are candidates, not
automatic requirements; first resolve the production advisories above.
The `npm outdated` `current` field reflects the existing `node_modules`
snapshot; Vite, Vitest, and `@vitest/coverage-istanbul` are behind the committed
lockfile there. The table uses committed lock versions as its baseline.

| Current locked direct version(s) | Compatible registry target(s) |
| --- | --- |
| `@fastify/http-proxy@11.6.4`, `@fastify/static@10.1.6` | `11.6.5`, `10.1.8` |
| `@playwright/test@1.63.0`, `playwright@1.63.0` | `1.64.1` for both |
| `@types/node@26.6.5` | `26.6.6` |
| `@typescript-eslint/eslint-plugin@8.71.2`, `@typescript-eslint/parser@8.71.2`, `typescript-eslint@8.71.2` | `8.72.1` for all three |
| `http-proxy-middleware@4.2.0`, `js-yaml@5.4.3`, `mongoose@9.11.2` | `4.2.1`, `5.5.0`, `9.11.4` |
| `react@19.3.0`, `react-dom@19.3.0`, `svelte@5.57.2`, `tsc-alias@1.9.7` | `19.3.1` for both React packages, `5.57.3`, `1.9.9` |
| Root `vite@8.3.5` | Already at registry target `8.3.5`; the existing `node_modules` snapshot was behind at `8.3.4`. Use the committed lockfile, not a stale install, as the baseline. |

Do not bundle major toolchain jumps into security remediation: npm reports
`eslint`/`@eslint/js` `10.x`, `vitest` and coverage provider `5.x`, and
TypeScript `7.x` as latest while current ranges remain on `9.x`, `4.x`, and
`6.x`. These require separate config, plugin, type, and test-runner compatibility
review even though their engine ranges include Node 26. The latest `undici`
dist-tag is `8.12.3`, but patched `7.30.1` fits the current `7.x` range and
avoids an unnecessary major migration.

#### Prioritized proposed sequence for a later approved implementation

1. **P1 — clear production high findings.** Refresh the lock graph to
   `body-parser@2.4.0`, `undici@7.30.1`, and the compatible optional
   `undici@6.29.1` build-tool node. Prefer satisfying current parent ranges;
   use a parent bump or override only if a concrete tested resolution requires
   it. Avoid `npm audit fix --force` and blanket downgrades.
2. **P1 — close production moderate findings in the same bounded security
   slice.** Resolve `qs` to at least `6.16.1` (registry latest `6.17.1`) and all
   3.x/4.x `fast-uri` instances to patched `3.1.9`/`4.2.3`. Confirm no
   vulnerable duplicate remains.
3. **P1 — refresh and audit all nine example locks.** Regenerate only locks
   justified by changed package metadata or advisory resolutions; preserve
   optional-peer setup. Confirm all four SQLite locks clear `undici@6.29.0` and
   the five clean locks remain clean.
4. **P2 — consider compatible direct patch/minor candidates** from the table
   above in a separate reviewable slice. Keep framework/runtime behavior
   changes apart from security remediation where feasible.
5. **P3 — handle unresolved development and major candidates separately.**
   Track the `deepmerge`/Svelte low findings until upstream patches exist;
   review ESLint 10, Vitest 5, and TypeScript 7 separately before changing
   toolchain ranges.

#### Compatibility and regression risks

- Candidate security releases are patch-level updates within current
  transitive ranges and their declared Node engines are below Zacatl's
  supported Node floor. This supports compatibility but does not prove runtime
  behavior. The findings affect compressed request parsing, proxy transport,
  query serialization, and URL parsing.
- Representative consumer risk is highest for Express compressed request
  handling, Fastify schema/URL parsing, `@fastify/http-proxy` redirects/TLS,
  and sqlite3 native install/build behavior. Zacatl publishes optional Express,
  Fastify, database, and proxy adapters; direct runtime smoke alone is not
  enough.
- Do not change package engine range, peer range, public export, or release
  behavior in the initial security slice unless separately justified and
  reviewed. Re-run peer and representative consumer checks before accepting
  such a change.
- Keep the consumer website's Tailwind report consumer-owned unless a distinct
  Zacatl dependency path is shown. The findings above are separate,
  lockfile-proven Zacatl paths.

#### Checks required during later implementation

- Recheck `npm view` versions/dist-tags and `npm audit` just before selecting
  versions. Save full and `--omit=dev` JSON summaries by package/advisory; use
  `npm explain` to prove paths and verify no vulnerable duplicate remains.
- Run `npm ci`; `npm test`; `npm run type:check`; `npm run lint:silent`;
  `npm run build`; `npm run check:optional-peers`; and
  `npm run smoke:consumers`. Add focused regressions for compressed Express
  bodies, qs comma-array serialization, Fastify URL/schema parsing, proxy
  redirects/TLS, and sqlite3 native install paths as relevant.
- Audit root with and without `--omit=dev` and audit all nine example locks.
  Verify the current reusable CVE scan (`--audit-level=high`) and peer-install
  workflow. Request the `publish-dry-run` and `docker-smoke` CI labels only
  when the owner approves broader release-candidate verification; Docker
  covers eight examples.
- Compare example lock/package metadata, optional-peer imports, package
  exports, and packed-consumer behavior. Review the complete diff and
  changelog/version implications separately. Do not publish or release from
  this analysis without a later explicit implementation/release decision.

#### Outcome of this planning pass

The existing item `0b959aed-8edc-4173-a3da-cd23e61e5c3a` owns this intent, so no
duplicate item was created. Evidence supports a bounded production-security
update led by `body-parser`, `undici`, `qs`, and `fast-uri`, followed by the
four affected SQLite example locks. The development-only Svelte/deepmerge
findings remain unresolved upstream; major toolchain updates stay separate.
This turn only inspected and planned; dependency changes and release decisions
remain for a later approved task.
