# Status Report

## Intent

Triage the Nov 28, 2026 Dependabot digest for `sentzunhat/zacatl`, confirm current vulnerable lockfile resolutions and advisories, and leave reviewable remediation slices without upgrading or dismissing alerts.

## Current State

Investigation is recorded in the existing dependency-audit plan at `.hawp/work/active/0b959aed/plan.md`. No dependency manifests or lockfiles were changed. Four candidate slices are ready for review: runtime/transitive security patches, Mongoose patches, Vite dev-tooling patches, and confirmation that `@vitest/mocker` is already patched.

## What Was Inspected

- Nov 28 GitHub Dependabot digest email for `sentzunhat/zacatl`.
- Root `package.json`, all repository `package-lock.json` files, selected runtime adapter/Mongoose source references, `.hawp/work/BACKLOG.md`, and the existing dependency audit plan.
- GitHub Advisory Database entries for CVE-2026-112942, GHSA-p4f5-76q4-ffq7, CVE-2026-109869, CVE-2026-111181, CVE-2026-125120, CVE-2026-125119, CVE-2026-110725, CVE-2026-110095, CVE-2026-110180, CVE-2026-110306, and the Vitest `@vitest/mocker` code-injection advisory.

## What Changed

Updated the existing dependency-audit plan and backlog next action with confirmed findings and candidate fix slices. Added no new work item because this review belongs to the already active dependency-audit intent.

## What Was Directly Verified

- Root lockfile versions: `body-parser@2.3.0` (production), `undici@7.30.0` (production), nested `undici@6.29.0` (dev/optional), `mongoose@9.11.2` (dev-only), `vite@8.3.5` (dev-only), `@vitest/mocker@4.1.12` (dev-only), `fast-uri@4.2.1` and four nested `fast-uri@3.1.8` copies (production dependency graph).
- Example locks: `undici@6.29.0` appears in three production lockfiles; `mongoose@9.7.4` in `examples/express-mongodb-react/package-lock.json`; `mongoose@9.8.0` in `examples/fastify-mongodb-react/package-lock.json`; `vite@8.3.5` appears in all nine example lockfiles. `@vitest/mocker@4.1.12` appears in `examples/fastify-sqlite-react/package-lock.json`.
- Advisory fix thresholds: body-parser 2.x `2.4.0`; Undici 6.x `6.29.1` and 7.x `7.30.1`; Mongoose 9.x `9.9.2` for CVE-2026-125120 and `9.11.4` for CVE-2026-125119; fast-uri 4.x `4.2.3` and 3.x `3.1.9`; Vite 8.3.x `8.3.7` for the critical dev-server RCE; `@vitest/mocker@4.1.12` fixes its digest range.
- The email's Vite CVE-2026-112942 remedy (8.1.6) is not a correct target for this lockfile: the current root/example resolution is 8.3.5. That version is outside CVE-2026-112942's affected range, but remains affected by newer GHSA-p4f5-76q4-ffq7 through 8.3.6.
- The `npm test` command was attempted and failed at Vitest startup because the active runtime is Node v18.19.0/npm 8.19.2, while the repository requires Node >=26/npm >=11. Failure: installed Rolldown imports `styleText` from `node:util`, which Node 18 does not export. No test assertions ran.

## What Remains Unproven

- Exploitability in consumer deployments depends on application configuration and inputs: body-parser compressed request middleware must be mounted; Undici's vulnerable `fetch()` response path must be used; Mongoose vulnerable query methods need attacker-controlled query filters; Vite's dev server must be exposed to the network; and fast-uri impact depends on affected parsing/normalization/host-policy call patterns. Source inspection did not prove those call patterns for every downstream consumer.
- Full compatibility and tests for the proposed versions are unverified. Re-check latest releases/advisories and run verification with the declared Node/npm toolchain before dependency edits.
- Current GitHub alert state was not queried through authenticated repository APIs; the alert digest and checked-out lockfiles are the evidence used here.

## Constraints

No package upgrades, alert dismissals, merges, or deployments. Findings are bounded to inspected repository lockfiles and identified advisories; the digest may reflect a different default-branch lockfile than this checked-out revision.

## Help Wanted

Review the proposed slices and confirm priority before implementation, especially whether the critical Vite dev-server fix should be included in the same dependency-audit change or isolated for faster review.

## Suggested Next Step

Under `.hawp/work/active/0b959aed/plan.md`, implement the production/runtime and Mongoose fixes in compatible majors, update Vite in a separate dev-tooling slice, and verify full tests, type checks, builds, example smokes, and audits using Node >=26/npm >=11.

## Sources

- [CVE-2026-112942 — Vite/launch-editor](https://github.com/advisories/GHSA-587h-7wmj-h5pm)
- [GHSA-p4f5-76q4-ffq7 — Critical Vite dev-server RCE](https://github.com/vitejs/vite/security/advisories/GHSA-p4f5-76q4-ffq7)
- [CVE-2026-109869 — Undici](https://github.com/advisories/GHSA-xjj6-f33q-929c)
- [CVE-2026-111181 — body-parser](https://github.com/advisories/GHSA-27R3-JXMH-P828)
- [CVE-2026-125120 — Mongoose countDocuments sanitization](https://github.com/advisories/GHSA-pcrw-h46h-c93h)
- [CVE-2026-125119 — Mongoose connection-level sanitizeFilter](https://github.com/advisories/GHSA-gg4r-jv3p-qx3c)
- [CVE-2026-110725 — fast-uri](https://github.com/advisories/GHSA-333x-w4r6-6crp)
- [CVE-2026-110095 — fast-uri](https://github.com/advisories/GHSA-xhq7-xmqj-769h)
- [CVE-2026-110180 — fast-uri](https://github.com/fastify/fast-uri/security/advisories/GHSA-wjr9-j795-jxcr)
- [CVE-2026-110306 — fast-uri](https://github.com/advisories/GHSA-w74x-v6f9-j3xg)
- [GHSA-qxg6-89mg-rqv8 — `@vitest/mocker`](https://github.com/vitest-dev/vitest/security/advisories/GHSA-qxg6-89mg-rqv8)
