# Architecture review follow-up — existing 04b3e320

Plan scope retained; no new work ID, no implementation. Public main baseline
`c01a91489543bd2f1f9fef32170f841f9fb7716a` (v0.0.70).

Confirmed small documentation misalignments:
- Root `README.md` sample uses `DatabaseVendor.NODE_SQLITE` but the actual
  enum is `SQLITE` in `src/service/platforms/server/database/port.ts:14`.
- `docs/error/README.md:26,50` describes ValidationError as 400 and
  BadResourceError as 422, while their actual source codes are 422 and
  400 respectively. Verify declarations before the docs-only correction.
- `docs/service/dependency-exports.md:9` instructs against direct package
  imports while README directly imports Fastify. Resolve whether the rule
  applies to framework internals versus consumers; document the chosen
  boundary, do not change exports or dependency policy silently.

Acceptance: confirm the exact source symbols, run bounded documentation link
and example checks, preserve existing starter and release scopes, and keep
these corrections reviewable. Existing 04b3e320 status remains unchanged.
