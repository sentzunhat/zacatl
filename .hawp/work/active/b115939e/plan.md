# Clarify APP_ENV and NODE_ENV roles and environment-specific MongoDB database naming

**Backlog ID (Legacy):** — (UUID-native item)
**UUID:** `b115939e-5fd7-4c38-b9ac-e111f0a043f5`
**Type:** decision
**Reported:** 2026-10-31

---

## Input (verbatim)

> Keep APP_ENV=development and NODE_ENV=development in place for now. Add a Zacatl planning item to review whether APP_ENV and NODE_ENV have distinct supported meanings or should be consolidated, and to define a safe convention for using one MongoDB connection string while selecting a separate environment-specific database per application service. Evaluate the existing Zacatl APP_ENV uses for Mongoose index lifecycle and structured logging, the NODE_ENV runtime behavior, ENV compatibility uses, and the Mongoose adapter serviceName database-name fallback. Do not change source, documentation, environment files, or database state in this planning item.

## Intake Summary

Review Zacatl's environment-variable contract and MongoDB database selection so consumers can use one MongoDB connection string while keeping development and production databases distinct. Preserve `APP_ENV` and `NODE_ENV` in consumer configuration until this review establishes whether their meanings are distinct or can be safely consolidated. This item is a planning and recommendation task; it does not implement the resulting choice.

## Current Context

The Mongoose adapter at `src/service/platforms/server/database/adapters/mongoose.ts` extracts a database name from the MongoDB URI and otherwise passes the `serviceName` argument as `dbName`. Therefore a URI with a database path takes precedence over a service-specific database name; a shared URI intended to select databases by service name must omit that path.

Zacatl currently gives `APP_ENV` and `NODE_ENV` separate documented roles. `APP_ENV` is used as an application/deployment environment label in structured logging and in Mongoose index lifecycle decisions. `NODE_ENV` controls runtime behavior such as logger output mode and is also considered by the index lifecycle policy for tests. `ENV` remains present in CI workflows as a test-mode variable and needs compatibility review before any consolidation proposal treats it as unused.

## Initial Analysis

**Directly verified:**

- `src/service/platforms/server/database/adapters/mongoose.ts` uses a database name in the URI when present; otherwise it uses the supplied `serviceName` as `dbName`.
- `src/service/layers/infrastructure/orm/mongoose/index-policy.ts` reads both `APP_ENV` and `NODE_ENV` to choose environment-aware index behavior.
- `src/logs/pino/config.ts` uses `NODE_ENV` for logger environment defaults and `APP_ENV` as the structured log environment label.
- `docs/third-party/orm/mongoose-index-lifecycle.md` documents local/development index creation and production/staging index boot-off behavior, using `APP_ENV` and `NODE_ENV`.
- `.github/workflows/publish-dry.yml` and `.github/workflows/release.yml` set both `NODE_ENV=test` and `ENV=test`; other source/config uses of `ENV` need to be inventoried before recommending removal.
- The website consumer's desired direction is one MongoDB connection string, with a distinct database selected for each product and environment through an environment-specific service/database name.

**Inferred (not yet proven):**

- The consumer's environment-specific `serviceName` could provide the database name without adding a separate database-name variable, if the connection URI has no database path and if Zacatl's other service-name semantics remain appropriate.
- Because `serviceName` can also appear in logs and service registrations, deriving it from deployment environment may affect more than MongoDB database selection; impact needs review before a recommendation.
- Keeping `APP_ENV` and `NODE_ENV` distinct may be the least disruptive outcome because they currently have documented, observable roles. Consolidation is only safe if those roles and `ENV` compatibility are explicitly preserved or migrated.

**Likely scope:**

- Audit canonical source, examples, docs, CI workflows, and type/config contracts for `APP_ENV`, `NODE_ENV`, `ENV`, and `serviceName` semantics.
- Compare keeping the variables distinct with a carefully defined consolidation or alias/deprecation path.
- Define a generic MongoDB naming convention that allows one URI and isolates product/environment databases, including URI-path precedence, service-name effects, validation, and migration guidance.
- Produce a recommendation, consumer configuration example, compatibility notes, and a separate implementation scope if changes are warranted.

## Risk + Review Gate

**Risk:** medium — changing environment semantics or the service-name/database mapping can alter production logging, index creation, and database selection.
**Gate:** review first; this item is planning only and makes no runtime or deployment changes.

## Plan

1. Inventory every supported read and write of `APP_ENV`, `NODE_ENV`, `ENV`, and `serviceName` across runtime source, examples, docs, tests, and CI. Separate public contract from incidental or legacy uses.
2. Record the current behavior matrix for development, test, staging, and production, including logger formatting/labels, Mongoose index boot mode, and any framework/runtime behavior tied to `NODE_ENV` or `ENV`.
3. Compare at least two environment-variable options: keep `APP_ENV` and `NODE_ENV` with clearly documented roles; or consolidate them with an explicit compatibility/deprecation path that preserves current behaviors. Include `ENV` in the compatibility analysis.
4. Trace MongoDB name resolution end to end. Document that a URI database path overrides the `serviceName` fallback, and identify whether `serviceName` is a suitable generic environment-specific database identity or whether Zacatl needs an explicit database-name option.
5. Evaluate the owner-preferred use case: one connection string per application, with different product and environment databases. Propose a generic naming pattern such as `<application>-<environment>` (for example, `sentzunhat-website-development` and `sentzunhat-website-production`) while keeping the consumer's app identity and any unrelated Mochilada configuration out of Zacatl-specific defaults.
6. Assess misconfiguration and isolation risks, including missing/unknown environment values, an unintended URI database path, same-credential access across databases, and a production process selecting the development database or vice versa. Recommend validation or guardrails at the appropriate framework or consumer boundary.
7. Return the recommended contract, alternatives, migration and compatibility guidance, a consumer-facing configuration example, focused acceptance criteria, and a bounded follow-up implementation proposal. Stop for owner review before changing code or standards.

## Acceptance

- The roles of `APP_ENV`, `NODE_ENV`, and `ENV` are supported by source and repository-wide usage evidence, with legacy and CI-only uses identified.
- The recommendation explicitly says whether `APP_ENV` and `NODE_ENV` should remain distinct or be consolidated, and preserves documented logger and index lifecycle behavior.
- MongoDB database selection precedence is documented accurately, including URI database-path precedence over the `serviceName` fallback.
- The proposed database convention supports separate databases by product and environment while allowing the same connection string per product when its URI omits a database path.
- The proposal explains `serviceName` side effects and the safeguards needed to prevent accidental cross-environment database selection.
- Any implementation or documentation changes are left for a separately reviewed scope; this item makes no runtime, env-file, or database changes.

## Backlog + Plan Link

**Status now:** plan-ready; owner review requested for the environment-variable and database-naming direction.
**Plan file:** `.hawp/work/active/b115939e/plan.md`

## Next Step

- [x] Inspect existing Zacatl environment and MongoDB naming behavior
- [x] Record a bounded planning scope and acceptance criteria
- [ ] Owner review of the recommendation scope
- [ ] Zacatl agent completes the comparison and returns a reviewed recommendation
- [ ] Create a separate implementation item only if a framework change is approved
