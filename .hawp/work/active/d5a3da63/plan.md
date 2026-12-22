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

- [ ] The linked guide works from an isolated full checkout with no global tsx or existing build output. Follow only the published instructions and log revision, platform, versions, cache and any overrides.
- [ ] Submit “Hello Winnipeg” with `EN`, refresh and verify the same greeting shows `en`. Record the POST and subsequent GET. Separate observed results from untested alternatives.
- [ ] Check relative links, paths and commands against the same revision. Include a repeatable smoke-test checklist and identify any follow-up for CI without expanding this item into infrastructure work.

## Backlog + Plan Link

**Status now:** plan-ready
**Plan file:** `.hawp/work/active/d5a3da63/plan.md`
**Backlog:** [Active work](../../BACKLOG.md)
