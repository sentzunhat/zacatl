# Zacatl LinkedIn reference-card design review

**UUID:** c45c7c91-6e8b-4a9f-8821-0ea1c30cb452
**Type:** improvement
**Reported:** 2026-12-12
**Status:** in-progress · **Priority:** P2

## Input

Continue a reversible Zacatl design review in the feature/marketing worktree.
Use Diego's own public Zacatl LinkedIn reference card if it can be verified,
distinct Zacatl branding, and the Sentzunhat React booklet layout only as
inspiration where useful. Existing Studio card projects may be fallback
references only. Do not change or deploy the live Website product page.

## Goal

Locate and verify the exact owner-shared public card before attempting a
visual redesign. If inaccessible, record the limitation and hold promotion.
Keep existing light/dark artwork proposals and any earlier scratch intact.

## Investigation

**Verified on 2026-12-12:**

- Public search resolves the supplied LinkedIn URL
  https://www.linkedin.com/in/diego-beltran to Diego Beltran Escobar of
  Sentzunhat Corp. in the Greater Winnipeg area:
  https://ca.linkedin.com/in/diego-beltran
- Search queries for Zacatl-specific posts on that profile and for public posts
  by Diego mentioning Zacatl returned no matching card/post. The profile itself
  is inaccessible to the available public page reader. The exact reference card
  is therefore unavailable for direct inspection; no other person's profile,
  image, or post is used as a substitute.
- Zacatl docs and authoritative README material do not explain the origin or
  meaning of the name. No “Behind the name” copy is proposed.
- The existing v2 editable Studio projects are:
  docs/assets/social-cards/v2/zacatl-social-card-light.tlahcuiloa.json and
  docs/assets/social-cards/v2/zacatl-social-card-dark.tlahcuiloa.json.
  Their paired SVGs/PNGs and review notes describe design proposals, not
  approved public defaults. They may inform an internal discussion only.
- Their observed candidate palette is light: #17324D, #367D79, #66538B,
  #B75D4A, #DDCBB6, #FFFAF2; dark: #243440, #547080, #78C6BD, #B5A2DF,
  #E9A17D, #F7F2E9. These are colors present in the proposal SVGs, not a
  separately confirmed official Zacatl brand system or a rights clearance for
  reuse.
- The Sentzunhat Website React project page uses a booklet/section pattern:
  labeled “On this page” navigation, numbered content sections, FAQ and related
  project sections. This is layout inspiration only. No Website files or live
  routes are changed here.
- Existing untracked scratch under docs/marketing-preview/ predates this
  checkpoint and is intentionally preserved, unreviewed, and not included.

## Design direction — review only

- Wait for Diego's exact public reference URL or accessible image. Do not
  approximate its typography, composition, or palette from unrelated profiles.
- For an internal first pass after reference verification, keep Zacatl visually
  distinct and architecture-led: use its own product name and service-layer
  motif; compare against the candidate palette above, but treat color choices
  as provisional until confirmed. Avoid implying the colors are approved.
- If a card needs information hierarchy, borrow only the booklet rhythm (clear
  label, section number, short headline, one explanatory line). Do not turn the
  card into a copy of the Sentzunhat site layout.
- Keep editable source in Tlahcuiloa Studio and preserve light/dark as separate
  proposals. Do not switch README, LinkedIn, package, website, or release
  defaults, and do not claim rights that have not been verified.

## Plan

1. Confirm the exact LinkedIn post/card, or keep this item blocked on reference
   unavailability.
2. Reconcile the visual direction against the project's existing proposal
   files and source-backed color values.
3. If the owner reference becomes available, create an editable, reversible
   Studio proof; otherwise leave the existing proposals unchanged.
4. Record review artifacts and remaining choices. No publication, deployment,
   push, canonical-host decision, or live-route edit is in scope.

## Acceptance

- Exact owner-shared reference is directly identifiable, or unavailability is
  clearly recorded without substituting a third party.
- Any next proof is editable, proposal-labeled, and source-backed; existing
  assets and untracked scratch remain unchanged.
- Colors and layout inspiration are correctly described as provisional, not
  official approval.
- No unsupported name-story copy, live Website change, public posting, or
  release action occurs.

## Review gates

Owner input needed before using a particular LinkedIn card if it remains
inaccessible, confirming official brand colors, and selecting any proposal
for a public surface. Current outcome: reference not found; no new design is
approved.

## Current checkpoint (2026-12-12)

The exact LinkedIn card was not found in indexed public search and cannot be
opened by the public reader. A separate 1920 × 1080 private review sheet shows
only the two existing v2 proposals, each marked Proposal, and labels their
colors as candidates rather than official branding. It was rendered with a
fresh isolated headless Chrome profile from local files; no signed-in Chrome
session or network content was used. The PNG is at
/tmp/zacatl-card-review/zacatl-card-reference-review.png. No project asset,
editable Studio source, README default, LinkedIn post, Website route, or
package behavior was changed for this checkpoint.
