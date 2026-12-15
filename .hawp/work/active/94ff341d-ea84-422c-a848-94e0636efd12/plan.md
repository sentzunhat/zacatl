# Reconcile Zacatl marketing assets for review

**UUID:** `94ff341d-ea84-422c-a848-94e0636efd12`
**Type:** task
**Reported:** 2026-12-10
**Risk:** low for isolated proposal assets; medium for public default or website changes
**Status:** in-progress

## Reconciliation update — 2026-12-14

This update supersedes earlier branch, PR, website, and approval-gate statements below, which are retained as historical evidence. `feature/marketing` now contains `website/`, the approved README banner, discovery research, and package description. PR #205 targets `main`; current user direction authorizes its update and branch push, while excluding branch deletion, merge, and deployment. PR #183 is no longer open. The README banner embeds the unDraw Handcrafts Code illustration; its source, license and owner approval for README and LinkedIn use are recorded in `.hawp/work/active/a7728e13-5fd4-42bb-ab62-28693f428172/plan.md`. The v2 card variants remain proposals. The website has its own approved editable card and no approved public canonical host.

Preview and release-configuration builds pass. Chromium review at 1440×900, 390×844, and 320×720 found no horizontal overflow, missing images, broken fragment links, or page errors; theme and site-info controls opened. The project, examples and license links returned HTTP 200. Desktop and mobile captures are in `docs/marketing-preview/screenshots/`. Physical-device and deployed-host verification remain outstanding. The previous PR CI run failed its production CVE scan with 7 findings (4 moderate, 3 high); dependency remediation is tracked separately. No publish or deployment was performed.

## Input

Investigate website and social-card work across Zacatl and HAWP, then prepare a reviewable `feature/marketing` branch without changing `main`, `development`, the current public cards, or deployment settings. Do not publish or deploy. After review, request approval of the exact push and later deletion list.

## Goal

Create an isolated Zacatl marketing branch from a verified baseline. Include public-safe scoped card proposals and package discovery metadata with review evidence. Preserve all current defaults, unrelated work, unresolved branches, and website migration dependencies.

## Direct evidence

- `origin/main` at `ba5607aceae79e0e71d2e246ce5c3befac0e9fec` was the verified baseline. No local or remote `feature/marketing` existed when the worktree was created.
- Zacatl is public. Open PR #183 targets `main` from `zacatl-social-card-verification` at `17bd6e67b1e5dc7bddd9cdaf5211f7f618b7b22c`; it remains open and review-required.
- Zacatl `origin/development` is `e1fcba6032d3e7b53ed8a02fcbd487b7bfb9aba8`; it contains the v2 proposal files, the package discovery description, and their HAWP work records.
- The package description at that development tip is a separately scoped discovery-metadata change; its claims match the README, and its JSON is valid. It is now reconciled without changing the package version or lockfile.
- Older light/dark drafts on `zacatl-social-card-verification` explicitly mark image-rights records unknown; do not copy them. That ref also backs open PR #183 and contains README/default-card changes.
- HAWP `feature/website-improvements` local tip `ca4e6a77b830a23c898ac6db1dced23f9ea7475b` includes a React static-site migration, card drafts, and an alt-text fix. The alt-text change applies to `website/index.html`, which is introduced by that migration; hold the migration and dependent fix.
- Sentzunhat's Zacatl Quick start site entry is in the separate `website` repository and is outside this Zacatl branch.
- The selected Zacatl v2 project files import and render through Tlahcuiloa's project reader and renderer under Node 26.14.0. Rendered PNG hashes match the committed 1200 × 630 exports exactly.

## Plan

1. Compare the public remote, worktrees, branches, open PRs, and workflow triggers without pruning or modifying source branches.
2. Create `feature/marketing` from the verified `origin/main` baseline in an isolated worktree. Preserve existing worktrees and working-tree changes.
3. Add editable light/dark Tlahcuiloa projects, their embedded SVG artwork and PNG exports under `docs/assets/social-cards/v2/`. Keep these proposals out of README placement and all active defaults.
4. Reconcile the supported npm package discovery description from `origin/development`; preserve its meaning and avoid changing version, dependencies, or publishing.
5. Record public-safe review evidence and the website metadata dependency. Do not include ZIP contents, personal screenshots, credentials, or assets with unclear rights.
6. Verify project import/render, image dimensions, package metadata, local URLs/references, working-tree diff, and exact commit. After approval, push only `feature/marketing` and verify the remote SHA. Do not deploy.
7. After push approval and target-SHA verification, identify only fully accounted source branches. Recheck tips and wait for approval of the exact deletion list before any deletion.

## Constraints and blockers

- The existing social-card PR #183 remains open and review-required; do not close, merge, or rewrite it.
- PR #183 records owner approval on 2026-10-23 for the hand-drawn banner on the README and LinkedIn, plus historical crop and LinkedIn verification. It remains review-required. Preserve the current README/default under the present task constraints.
- Zacatl has no website source or Open Graph/Twitter metadata in this repository. Website metadata changes are held for the correct website repository and explicit surface selection.
- HAWP's local alt-text fix depends on the broader React static website migration and is held with that dependency.
- Keep all deployment settings unchanged. `main` must not be pushed. The approved marketing branch may be pushed; do not open a PR, deploy, or delete branches without a separately approved exact deletion list.
- Keep the `feature/marketing` branch available without an open PR. Branch deletion still requires an exact approved list and a fresh tip check.

## Acceptance

- [x] An isolated worktree is based on the verified `origin/main` SHA.
- [x] Editable light/dark proposal projects and matching 1200 × 630 exports remain separate from current defaults.
- [x] Tlahcuiloa import/render reproduces both PNG exports byte-for-byte.
- [x] Source state and blockers are recorded with exact refs and SHAs.
- [x] Package summary parses as JSON, matches the README's implemented architecture, and makes no performance/ranking promise; no package publish occurred.
- [x] User reviewed and approved the exact initial diff and SHA before the public feature-branch push.
- [ ] After approved push, user reviews the exact cleanup list before source-branch deletion.

## Current state

Card proposals and the supported package discovery description are on public `feature/marketing`; prior remote SHAs were verified. Draft PR #197 was closed at the user's direction; the branch remains available without an open PR. CI on the initial proposal commit passed peer-install and failed the CVE scan on production dependency findings. The later package change only updates `description`; version, dependencies, and lockfiles remain unchanged. No website metadata or existing public card has changed. No deployment occurred.

## Next action

Keep `feature/marketing` available without a PR. The user approved deleting the local development-candidate branch, which was deleted after tip and recovery verification. The verification branch still contains rights-unknown drafts and an open PR. No further branch is eligible for deletion while worktrees and unresolved work remain.
