# Zacatl v2 social-card review

## Scope

These are separate light and dark proposals for review. The repository's existing social-card assets and README placement are unchanged. The proposals are not a website/default switch or publication approval.

## Direct verification

- Both `.tlahcuiloa.json` projects loaded through Tlahcuiloa's project-file reader and passed project validation.
- Tlahcuiloa rendered both projects at 1200 × 630. Rendered PNG SHA-256 values match the checked-in PNG exports byte-for-byte.
- Each embedded 500 × 390 PNG exactly matches a Tlahcuiloa rasterization of its paired source SVG. The illustration is repository-local vector geometry with no external image reference.
- Both SVG source illustrations include a `<title>` and `<desc>`. Project image artwork is embedded; no external asset URL is required.
- The two theme exports were visually inspected at native size. The layers are labeled Application, Domain, and Infrastructure.
- No source ZIP contents, personal screenshots, credentials, or private notes are included in this proposal directory.

## Review needed

- Owner approval is still needed before either design is used on a public surface.
- This repository does not contain the Zacatl website source or its Open Graph/Twitter tags. The Sentzunhat site's Zacatl Quick start entry is maintained in a different repository. Select the target surface and verify its canonical URL and image metadata there before changing it.
- The hand-drawn Featured card and open PR #183 are separate review items. PR #183's work record says the owner approved that banner for README and LinkedIn use on 2026-10-23 and records a historical LinkedIn verification; the PR still requires review. These proposals do not change either surface.

## Suggested accessible descriptions

- Light: “Zacatl modular services, shown as three connected layers labeled Application, Domain, and Infrastructure on a light background.”
- Dark: “Zacatl modular services, shown as three connected layers labeled Application, Domain, and Infrastructure on a dark background.”

## Candidate website metadata (not installed)

- Title: `Zacatl — Modular TypeScript Services`
- Description: `Compose TypeScript services with clear Application, Domain, and Infrastructure boundaries.`
- Image: choose the matching light or dark 1200 × 630 export for the selected surface.
- Canonical image URL and Open Graph/Twitter tags remain unverified because this repository has no website source. Do not copy a guessed URL into site metadata.

## Package discovery description

The reconciled `package.json` description is: “A TypeScript framework for modular Node.js services, with layered Application, Domain, and Infrastructure boundaries, dependency injection, and Fastify or Express server adapters.” It matches the public README and removes unverified performance/scalability claims. JSON parsing and `npm pkg get description` were checked with Node 26.14.0. This branch does not change package version, dependencies, or lockfiles, and no package was published.

## Other card provenance

The local verification branch's older light/dark projects mark the artwork rights as unknown, while their records describe it as original project-local SVG geometry with no third-party images. On review, rasterizing each paired background SVG with Tlahcuiloa's Resvg dependency reproduced the PNG embedded in its project byte-for-byte. This establishes the embedded image's source within the branch, but does not independently establish authorship of the paths. Those drafts remain held for owner rights review.

PR #183's hand-drawn banner is a distinct composition. Its generator includes the unDraw Handcrafts Code illustration, as recorded in the PR's work plan. The [Handcrafts license](https://handcrafts.undraw.co/license) permits commercial and personal project use and modification, subject to its restrictions on asset packs, competing services, and training automated systems. A script that embeds a third-party path does not remove that license. If project-owned artwork without third-party content is desired, author original geometry and retain its source and provenance; do not copy or trace the Handcrafts element.
