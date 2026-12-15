# Zacatl LinkedIn reference-card design review

**UUID:** c45c7c91-6e8b-4a9f-8821-0ea1c30cb452
**Type:** improvement
**Reported:** 2026-12-12
**Status:** in-progress · **Priority:** P2

## Input

Continue a reversible Zacatl marketing review in the feature/marketing
worktree. Use Diego's owner-verified LinkedIn Featured GitHub link card as
visual reference, keep artwork selection and public host undecided, and use the
Sentzunhat React booklet layout only as inspiration where useful. Do not change
or deploy the separate live Website product page.

## Goal

Record the owner-supplied public card reference and prepare the next host and
artwork decisions without selecting either. Keep existing light/dark artwork
proposals and earlier scratch intact.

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

**Owner reference update — 2026-12-12:** Diego later supplied a screenshot and
verified it is his public LinkedIn Featured GitHub link card. The visible
reference uses a parchment and navy treatment. This is user-reported visual
reference evidence, not approval of a Zacatl palette, a specific Zacatl card,
or a public destination. The earlier public-search limitation below is
historical and superseded for identifying the reference.

## Design direction — review only

- Use the owner-supplied Featured GitHub link card only as the identified visual
  reference. Its parchment and navy are observed in the supplied screenshot;
  they are not confirmed official Zacatl brand colors.
- Keep Zacatl visually distinct and architecture-led. Existing standalone SVG
  art and v2 light/dark Studio cards are separate review candidates, not
  approved defaults. Do not infer which artwork or palette Diego prefers.
- If a card needs information hierarchy, borrow only the booklet rhythm (clear
  label, section number, short headline, one explanatory line). Do not turn the
  card into a copy of the Sentzunhat site layout.
- Keep editable source in Tlahcuiloa Studio and preserve light/dark as separate
  proposals. Do not switch README, LinkedIn, package, website, or release
  defaults, and do not claim rights that have not been verified.

## Plan

1. Keep the owner-supplied Featured card as a visual reference; do not search
   again unless its source or identity becomes materially uncertain.
2. Ask the owner to choose the intended public host and canonical URL. No host
   or hosting workflow is established by this Zacatl repository.
3. Ask the owner to choose the artwork and the surface it is for: the standalone
   page's SVG card or one of the existing light/dark Studio proposals. Preserve
   current public defaults until that choice and an exact target are approved.
4. Only after those decisions, prepare a scoped implementation plan. No
   publication, deployment, push, package change, or Sentzunhat live-route edit
   is in scope here.

## Acceptance

- The owner-supplied reference is recorded as user-reported evidence, without
  substituting a third party or treating its colors as brand approval.
- Any next proof is editable, proposal-labeled, and source-backed; existing
  assets and untracked scratch remain unchanged.
- Colors and layout inspiration are correctly described as provisional, not
  official approval.
- No unsupported name-story copy, live Website change, public posting, or
  release action occurs.

## Review gates

Owner input is needed to select the public host and canonical URL, confirm
whether the reference colors should inform Zacatl artwork, and select the
artwork for a named public surface. No new design is approved.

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

## Continuation handoff — 2026-12-12

Diego subsequently supplied and identified the public Featured GitHub link
card screenshot. It shows a parchment/navy visual treatment; the screenshot
does not establish an official Zacatl palette or choose any Zacatl artwork.
The local review page remains a noindex review artifact. The Zacatl repository
has no hosting workflow or canonical public URL identified in the inspected
files. The separate Sentzunhat Website route is out of scope for this worktree.

The standalone page's FAQ was corrected to avoid an unsupported implication
about the name's origin, and its terminal caption was moved clear of the
decorative leaf overlap seen in the local render. Existing page art and both v2
light/dark Studio cards remain review options. Keep the untracked
`docs/marketing-preview/` draft untouched.

**Next owner decisions:** (1) choose whether and where this landing page should
be hosted, including its canonical URL; (2) choose the artwork and its target
surface (page/social metadata, LinkedIn, README, or another named surface).
Do not select a default, edit another repository, or publish until these are
resolved. No hosting/publication verification has been performed.
