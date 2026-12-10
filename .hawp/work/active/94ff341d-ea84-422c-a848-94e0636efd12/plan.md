# Reconcile Zacatl marketing assets for review

**UUID:** `94ff341d-ea84-422c-a848-94e0636efd12`
**Type:** task
**Reported:** 2026-12-10
**Risk:** low for isolated proposal assets; medium for public default or website changes
**Status:** in-progress

## Input

Investigate website and social-card work across Zacatl and HAWP, then prepare a reviewable `feature/marketing` branch without changing `main`, `development`, the current public cards, or deployment settings. Do not publish or deploy. After review, request approval of the exact push and later deletion list.

## Goal

Create an isolated, locally committed Zacatl marketing proposal from a verified baseline. Include only public-safe, scoped card assets and review evidence. Preserve all current defaults, unrelated work, unresolved branches, and website migration dependencies.

## Direct evidence

- `origin/main` at `ba5607aceae79e0e71d2e246ce5c3befac0e9fec` was the verified baseline. No local or remote `feature/marketing` existed when the worktree was created.
- Zacatl is public. Open PR #183 targets `main` from `zacatl-social-card-verification` at `17bd6e67b1e5dc7bddd9cdaf5211f7f618b7b22c`; it remains open and review-required.
- Zacatl `origin/development` is `e1fcba6032d3e7b53ed8a02fcbd487b7bfb9aba8`; it contains proposal drafts plus an unrelated package metadata commit.
- HAWP `feature/website-improvements` local tip `ca4e6a77b830a23c898ac6db1dced23f9ea7475b` includes a React static-site migration, card drafts, and an alt-text fix. The alt-text change applies to `website/index.html`, which is introduced by that migration; hold the migration and dependent fix.
- Sentzunhat's Zacatl Quick start site entry is in the separate `website` repository and is outside this Zacatl branch.
- The selected Zacatl v2 project files import and render through Tlahcuiloa's project reader and renderer under Node 26.14.0. Rendered PNG hashes match the committed 1200 × 630 exports exactly.

## Plan

1. Compare the public remote, worktrees, branches, open PRs, and workflow triggers without pruning or modifying source branches.
2. Create `feature/marketing` from the verified `origin/main` baseline in an isolated worktree. Preserve existing worktrees and working-tree changes.
3. Add editable light/dark Tlahcuiloa projects, their embedded SVG artwork and PNG exports under `docs/assets/social-cards/v2/`. Keep these proposals out of README placement and all active defaults.
4. Record public-safe review evidence and the website metadata dependency. Do not include ZIP contents, personal screenshots, credentials, or assets with unclear rights.
5. Verify project import/render, image dimensions, local URLs/references, metadata scope, working-tree diff, and exact commit. After approval, push only `feature/marketing` and verify the remote SHA. Do not deploy.
6. After push approval and target-SHA verification, identify only fully accounted source branches. Recheck tips and wait for approval of the exact deletion list before any deletion.

## Constraints and blockers

- The existing social-card PR #183 remains open and review-required; do not close, merge, or rewrite it.
- The older hand-drawn Zacatl Featured concept remains pending owner approval and crop review; do not promote it to README/default assets.
- Zacatl has no website source or Open Graph/Twitter metadata in this repository. Website metadata changes are held for the correct website repository and explicit surface selection.
- HAWP's local alt-text fix depends on the broader React static website migration and is held with that dependency.
- Keep all deployment settings unchanged. `main` must not be pushed. The approved marketing branch may be pushed; do not open a PR, deploy, or delete branches without a separately approved exact deletion list.
- The `feature/marketing` branch remains open until the user reviews the diff and approves the next action.

## Acceptance

- [x] An isolated worktree is based on the verified `origin/main` SHA.
- [x] Editable light/dark proposal projects and matching 1200 × 630 exports remain separate from current defaults.
- [x] Tlahcuiloa import/render reproduces both PNG exports byte-for-byte.
- [x] Source state and blockers are recorded with exact refs and SHAs.
- [x] User reviewed and approved the exact initial diff and SHA before the public feature-branch push.
- [ ] After approved push, user reviews the exact cleanup list before source-branch deletion.

## Current state

Assets are on public `feature/marketing`; the approved proposal commit and a checkpoint-only follow-up were pushed and each remote SHA was verified. Draft PR #197 was closed at the user's direction; the branch remains available without an open PR. CI peer-install passed; the CVE scan failed on production dependency vulnerabilities while package files were unchanged. No website metadata or existing public card has changed. No deployment occurred.

## Next action

Keep `feature/marketing` available for review without a PR. The source-branch deletion list is empty because all marketing-adjacent source refs are explicitly excluded, active in worktrees, or contain unrelated/unresolved changes. Revisit metadata only after the user selects the public surface and canonical URL in the separate website repository.
