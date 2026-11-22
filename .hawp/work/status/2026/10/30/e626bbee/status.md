---

### Status Report

#### Intent

Carry forward the initial design map for a future, opt-in React SSR pages capability and reusable website metadata contract in Zacatl.

#### Current State

New planning item `e626bbee` is plan-ready for owner review. It proposes an API/design review only; implementation, package changes, publication, and consumer migration are explicitly out of scope.

#### What Was Inspected

- `src/service/platforms/server/page/page-server.ts` and `src/service/platforms/server/types/server-config.ts`.
- Fastify and Express page adapters under `src/service/platforms/server/providers/`.
- React example frontends and the root `package.json` dependency classification.
- The current consumer-rendering shape described during this discussion; product-specific paths and data are intentionally not copied into the public Zacatl work item.

#### What Changed

- Created `active/e626bbee/plan.md` and added it to `BACKLOG.md` as `plan-ready`.
- Recorded existing static/SPA behavior, the custom page registration hook, design alternatives, metadata requirements, route/lifecycle concerns, and acceptance boundaries.
- Kept the planning item separate from the active dependency review `0b959aed` and all current implementation/release work.

#### What Was Directly Verified

- Zacatl's `PageServer` supports static assets, optional SPA fallback, and custom registration; the Fastify and Express adapters provide the corresponding transport behavior.
- The existing React examples use client-side `createRoot`; no first-party React SSR renderer or site-neutral metadata contract was found in the inspected paths.
- React and React DOM are development dependencies in the current package manifest, so an optional runtime integration needs an explicit dependency/package design.

#### What Remains Unproven

- Which API shape best fits Zacatl: an optional React adapter or a framework-neutral rendering callback plus optional React integration.
- Whether streaming is needed initially, how SSR and SPA fallback/route ordering should coexist, and whether both HTTP server adapters can offer equivalent behavior.
- Consumer demand beyond the motivating site and the public metadata surface required by multiple sites.

#### Constraints

Keep Zacatl independent from Vite, specific website route maps, private content, brand metadata, and application database models. Preserve existing behavior by default. Keep static prerendering valid when all page content and metadata are available at build time.

#### Help Wanted

Review the proposed public API and dependency strategy before creating or authorizing an implementation slice.

#### Suggested Next Step

Owner review `active/e626bbee/plan.md`; resolve the design questions and acceptance matrix. Create an implementation item only after the API direction is approved.
uuid: e626bbee
title: "React SSR and metadata planning baseline"
type: status
date: 2026-10-30
---
