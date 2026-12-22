# Document fresh setup and verification for the Zacatl Svelte greetings example

**Backlog ID (Legacy):** — (UUID-native item)
**UUID:** `d5a3da63-f7fa-499b-b459-b9acd1c2153e`
**Type:** improvement
**Reported:** 2026-12-22

---

## Input (verbatim)

> Add a HAWP work item for ZACATL and HAWP to improve the docs based on the findings here please

## Intake Summary

A developer following the greetings Quick Start from a fresh checkout can install the example successfully and still fail to launch the backend. Make the path from clone to the first saved greeting reproducible.

## Current Context and Investigation

- At `3d5b3d6e1a4f3a85f6e8ac2cd96e59527e3468d4`, `examples/fastify-sqlite-svelte/README.md` starts inside the example. Its `package.json` links Zacatl through `file:../../`. The backend dev script calls `tsx` and its TypeScript paths reference root build output. The root `package.json` supplies the development tool.
- In an isolated macOS copy, example-only installation led to `sh: tsx: command not found`. After installing and building at the root and rerunning example setup, Chrome returned HTTP 200 for GET, POST and GET on `/api/greetings`. After refresh, “Hello Winnipeg” appeared with language `en` from input `EN`.
- Evidence limits: Node 26.14.0, npm 11.21.3, cached packages with offline flags and loopback-only test bindings. A cold install, minimum versions, Docker and other platforms remain unverified. The failure establishes missing tooling, not that every omitted step fails independently.

## Mission

Give a new developer one copyable local setup and explain the real request flow through a single observable result.

## Constraints and review

Low-risk documentation work. Keep the existing UI, API, database, dependencies and release process intact. Coordinate layout corrections with `04b3e320`. Companion HAWP item `sentzunhat/human-ai-workflow-protocol:a2b95b34` owns the learning handoff. The world clock is a proposed extension only.

## Plan

1. Recheck the target revision against the manifests and configuration. Update `examples/fastify-sqlite-svelte/README.md` and link it from `examples/README.md`. Label example-specific minimums (Node 26.3.0+, npm 11+ at the recorded revision), full checkout and a local branch. Show fresh and existing-checkout starting points.
2. Document root `npm ci` then `npm run build`, followed by `cd examples/fastify-sqlite-svelte`, `npm install` and `npm run dev`. Explain recovery from missing tsx or compiled modules without global installs. Prefer the printed frontend URL. Distinguish local defaults 5001/8081 from Compose mapping 8086 at the snapshot. Explain network bindings and check Docker instructions separately.
3. Trace one message from `apps/frontend/src/App.svelte` through Fastify, the Zod request schema, handler, domain normalization and Sequelize repository to SQLite. Show how Zacatl registers the layers in `apps/backend/src/config.ts` relative to the example. Correct stale workspace paths and distinguish actual dependencies from architectural possibilities.

## Output and acceptance checks

- [x] The linked guide works from an isolated full checkout with no global tsx or existing build output. Follow only the published instructions and log revision, platform, versions, cache and any overrides.
- [x] Submit “Hello Winnipeg” with `EN`, refresh and verify the same greeting shows `en`. Record the POST and subsequent GET. Separate observed results from untested alternatives.
- [x] Check relative links, paths and commands against the same revision. Include a repeatable smoke-test checklist and identify any follow-up for CI without expanding this item into infrastructure work.

## Backlog + Plan Link

**Status now:** done (branch implementation; not released)
**Plan file:** `.hawp/work/closed/2026/12/22/d5a3da63/plan.md`
**Backlog:** [Work index](../../../../../BACKLOG.md)

## Outcome

The example and both entry guides now describe a full checkout, the root build, example-local dependencies, and the first real UI check. The original UI, data model, endpoints and persistence behavior are unchanged. This implementation also includes the separately requested dependency maintenance and single patch candidate (0.0.70).

## Verification

- Tested a clean candidate snapshot derived from development `95a0ebb3` (the work item on top of released `v0.0.69`). macOS arm64, Node 26.14.0/npm 12.2.3: empty npm cache, no existing build output, no global tsx. Root `npm ci` and `npm run build`, example `npm ci` and `npm run dev` passed. The separate example production build passed too.
- Headless Chrome followed the documented local UI flow: entered **Hello Winnipeg** and **EN**, POST returned 200 and ID 1 with language `en`; after a page reload, GET returned 200 with the same ID, text and `en`. A fresh temporary checkout and SQLite file prevented interference with existing user data.
- Repeated the root build, example installation and same browser check on the minimum declared Node version (26.3.0) with npm 11.17.0 and a warm cache. npm 11.0.0 itself and native Windows were not tested.
- Docker (Linux arm64): fresh image and non-root container healthy on loopback port 8086. The same Chrome form, POST and GET passed, and the SQLite row survived restarting the container. The test used a unique Compose project/name and temporary bind-mounted data.
- All ten source links in the example guide resolve. Repository-wide HAWP checks found no new broken links or work-index inconsistencies. The existing historical closed-task-completeness check still fails on the same prior records.
- CI follow-up if desired: automate the same UI acceptance on an isolated SQLite file in addition to the existing HTTP/Docker checks. No new CI workflow or product release was introduced.

## Close Checklist

- [x] Example-specific guide, runnable path, request-flow links and persistence check provided.
- [x] Verified against actual sources and disposable app data; limits recorded separately.
- [x] Synced the work index. Companion HAWP item `a2b95b34` owns the Markdown teaching handoff, not these install commands.
