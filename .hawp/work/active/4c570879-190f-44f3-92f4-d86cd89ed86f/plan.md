# Tighten npm package discovery summary

**UUID:** `4c570879-190f-44f3-92f4-d86cd89ed86f`
**Type:** improvement
**Reported:** 2026-12-10
**Risk:** low; package metadata is branch-only until a separately authorized publish
**Status:** in-progress

## Goal

Make Zacatl's package summary identify its audience and implemented differentiators plainly for npm/package discovery. Do not promise search placement, AI answers, or rankings. The repository's documentation already includes `docs/llms.txt`; this change does not create a second machine-readable summary or modify the separate website.

## Change

Replace the vague performance and scalability phrasing with a concrete description of modular Node.js services, Application/Domain/Infrastructure boundaries, dependency injection, and Fastify/Express adapters. These terms match the package README and public implementation surface. Package metadata in this branch does not change the live npm listing until a later release/publish.

## Acceptance

- [x] Description is accurate against current README architecture and adapter support.
- [x] The proposed text avoids unverifiable performance or ranking promises.
- [ ] Confirm JSON validity and package metadata checks before local commit.
- [ ] Keep publish/release out of scope; no npm publish.
