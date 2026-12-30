# Investigate TypeScript 7 compatibility

**ID**: 5af38a2c
**Type**: tooling
**Status**: parked
**Updated**: 2026-12-22

## Input

Evaluate whether Zacatl can move to TypeScript 7 without disrupting its existing starter, tooling, or consumers. Do not upgrade as part of routine dependency maintenance.

## Context

- npm reports stable `typescript@latest` at `7.1.2` (the `next` channel is a 7.2 development build). See [TypeScript 7.1](https://devblogs.microsoft.com/typescript/announcing-typescript-7-1/) and the [TypeScript 7.0 migration notes](https://devblogs.microsoft.com/typescript/announcing-typescript-7-0/). The primary TypeScript package now carries the native compiler; do not plan around the old preview package.
- Zacatl locks TypeScript `6.0.3`. As of the checked main lock, `@typescript-eslint/parser`, `@typescript-eslint/eslint-plugin`, and `typescript-eslint` are `8.77.0` with a `>=4.8.4 <6.1.0` TypeScript peer range.
- TypeScript 7 removes `baseUrl`. Several example configs still rely on it or use `ignoreDeprecations`. The shared path mapping logic lives in `examples/shared/zacatl-build-paths.json`; the build also uses `tsc-alias`, an ESM fixup script, and generated public exports. Rebase paths to the config that declares them before removing `baseUrl`; do not mechanically strip settings.
- [Dependency refresh](../active/0b959aed/plan.md) remains the routine maintenance item. [ESLint 10](ESLINT-010.md) and [the devcontainer](DEVX-001.md) are separate; neither should silently change in this experiment.

## Mission

Produce an evidence-based adopt or defer decision using a disposable trial branch. Begin when the lint toolchain declares TypeScript 7 support, or when there is an explicitly approved alternative.

## Constraints

Keep TypeScript 6 as the shipping compiler until the compatibility gates pass. Do not force peers, widen Zacatl's public peer ranges to manufacture a clean install, or change the Node/npm pins, Docker base image, ESLint major, or released artifacts as part of this investigation.

## Output

1. Compare the current TypeScript 6 baseline and trial TypeScript 7 with identical Node/npm versions. Record npm peer ranges and fresh installs without legacy peer resolution.
2. Verify project-relative aliases and declarations in root, scripts, tests, and all examples; compare ESM/CJS output, rewritten imports, and public export paths. Test tooling that depends on the JavaScript compiler API separately from tools that only invoke `tsc`.
3. Run type checks, lint, Vitest, and a full release dry run with packed consumer smokes. Verify the example matrix, including Svelte checks and a Docker run of the Fastify/Sequelize/SQLite/Svelte starter with create/reload/restart persistence.
4. Record failures and release impact. Recommend a separate migration PR only if those checks pass with supported tooling.
