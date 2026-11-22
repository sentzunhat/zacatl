# Plan a reusable React SSR pages integration and metadata contract

**Backlog ID (Legacy):** — (UUID-native item)
**UUID:** `e626bbee-a10d-4749-b2f1-5ca6dbde04fb`
**Type:** improvement
**Reported:** 2026-10-30

---

## Input (verbatim)

> Plan React SSR pages functionality for Zacatl and a metadata interface reusable across websites. Keep static prerendering valid for consumer sites whose public page content and metadata can be generated completely from build-time content; do not make those consumers depend on request-time SSR.

## Intake Summary

Plan and review a reusable, opt-in React SSR integration for Zacatl, including a website-neutral page-metadata contract. This item is architecture and API planning only; it does not implement React SSR or change any consumer. Keep application route selection, content, data loading, branding, and build output application-owned. Static prerendering remains a valid and preferred choice for sites whose pages can be generated completely from build-time content.

## Current Context

Zacatl already has a `PageServer` that configures static asset serving and SPA fallback for Fastify and Express. `PageServerConfig.customRegister` can register application-owned page behavior against the raw server and resolve services from the scoped container. This is a general extension point, not a React renderer.

Current React example applications use client-side `createRoot`; the package lists React and React DOM as development dependencies, not production runtime dependencies or optional peers. No first-party Zacatl React SSR renderer or general page metadata contract was found in the inspected source.

A private React/Vite consumer pattern reviewed during this discussion uses a Vite-built server entry, an application backend adapter, and a site-owned HTML template helper. Its database models, product data, Vite paths, route map, fixed HTML IDs, and locale-specific metadata are consumer-owned and must not be copied into Zacatl. This pattern motivates a reusable contract but does not establish the final Zacatl API.

## Initial Analysis

**Directly verified:**

- `src/service/platforms/server/page/page-server.ts` configures static files, optional SPA fallback, and optional custom page registration.
- `src/service/platforms/server/types/server-config.ts` defines `PageRegistrationContext` (`adapter`, `rawServer`, API-prefix check, scoped dependency resolver) and `PageServerConfig` (`staticDir`, `spaFallback`, `prefixes`, `cache`, `customRegister`).
- `src/service/platforms/server/providers/fastify/page-adapter.ts` and `src/service/platforms/server/providers/express/page-adapter.ts` implement static serving and SPA fallback for both supported HTTP servers.
- The React example frontends call `ReactDOM.createRoot`; the repository package manifest lists `react` and `react-dom` under `devDependencies`.
- The current React SSR consumer uses `react-dom/server` in its frontend render entry and application-owned route metadata; its backend loads the built Vite server entry and fills site-specific HTML templates.
- No Zacatl-owned `renderToString`, `renderToPipeableStream`, or common website metadata contract was found in the inspected `src/service/platforms/server` and React example paths.

**Inferred (not yet proven):**

- An opt-in React adapter could fit alongside `PageServer` while leaving its static and SPA behavior intact, but the public API, route registration lifecycle, and dependency packaging need design review.
- A framework-neutral metadata contract could be shared by React and non-React websites, but the interface must not encode one site's locale, fixed template IDs, brand claims, or route status.
- Consumer demand beyond the motivating website has not yet been established; the API should be validated against a minimal generic example before implementation scope is approved.

**Likely scope:**

- Compare a generic caller-provided page renderer with a first-party optional React adapter; decide how renderer, route data, metadata, HTML, status, headers, and errors cross the Zacatl boundary.
- Define a reusable page metadata interface for title, description, canonical URL, social metadata, robots directives, language alternates, and structured data. Keep HTTP status/not-found outcome separate from metadata.
- Decide how a request is mapped to application routes and how SSR interacts with existing API-prefix exclusions, static assets, SPA fallback, hydration assets, and custom registration for both Fastify and Express.
- Decide whether initial React support uses `renderToString` only or includes streaming; document runtime/Node constraints and optional React/React DOM peer packaging.
- Produce a reviewed design/API proposal and a small consumer/example validation plan. Implementation, publishing, release, and migration of any private consumer remain out of scope.

## Risk + Review Gate

**Risk:** medium — page registration order, optional peer packaging, rendering failures, metadata escaping, and public API design could affect consumer server behavior.
**Gate:** planning and proposal only. Do not change Zacatl source, package exports, dependencies, examples, or release state in this item. Return the proposed contract for owner review before implementation is separately authorized.

## Plan

1. Map the existing `PageServer`, Fastify/Express page adapters, server startup order, and custom route registration contract; record which behavior is transport/platform infrastructure and which is application-owned.
2. Compare two integration shapes: a Zacatl React adapter that calls React DOM server APIs, and a framework-neutral renderer callback with React supplied by an optional adapter. Recommend one with dependency and compatibility consequences.
3. Propose a site-neutral metadata type and safe output contract. Include title/description, canonical, Open Graph/social, robots, alternate-language, and structured data fields; separate metadata from HTTP status and route outcomes. Identify escaping, absent-field, existing-head-template, and duplicate-tag handling.
4. Define route/render lifecycle behavior for Fastify and Express: API exclusion, registered route precedence, static assets, SPA fallback coexistence, errors/status/headers, request context, hydration/client assets, and optional streaming boundaries.
5. Validate the proposal with a minimal generic React consumer/example and a metadata-only non-React consumer shape on paper or in a focused spike proposal; do not embed one website's models, content, template, Vite paths, or brand assumptions.
6. Produce an API sketch, alternatives and trade-offs, dependency/export impact, migration guidance, acceptance criteria, and focused verification matrix. Stop for owner review before implementation.

## Acceptance

- The proposal clearly distinguishes existing static/SPA support from new request-time React SSR behavior.
- Existing Zacatl users retain current behavior unless they explicitly opt into the new capability.
- The metadata interface is website-neutral and does not encode a specific locale, HTML root ID, route table, brand, or storage model.
- Application route resolution, data fetching, page components, content, and build output remain application-owned.
- Fastify and Express integration, API/static/fallback precedence, status/error behavior, asset/hydration contract, and optional dependency strategy are explicitly addressed.
- Static prerendering is documented as sufficient when all public page content and metadata are available at build time; consumers are not required to adopt request-time SSR.
- The item contains a reviewable API/design proposal and verification plan; no implementation, package release, or consumer migration is claimed.

## Backlog + Plan Link

**Status now:** plan-ready; awaiting owner review of the proposed API/design questions.
**Plan file:** work/active/e626bbee/plan.md
**Checkpoint:** work/status/2026/10/30/e626bbee/status.md

## Next Step

- [x] Investigation recorded above (source inspection; proposal questions remain)
- [x] Write the bounded planning scope and acceptance direction
- [x] Move backlog status to plan-ready for owner review
- [ ] Resolve the API/design questions and approve a separate implementation scope
