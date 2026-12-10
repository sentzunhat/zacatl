# Status Report: Zacatl marketing reconciliation

## Intent

Prepare an isolated, reviewable marketing branch while keeping current public cards, default README placement, website/deployment settings, and source branches unchanged. The next decision is whether to approve a public push of the exact local commit.

## Current State

`feature/marketing` is pushed from the verified `origin/main` baseline at `ba5607aceae79e0e71d2e246ce5c3befac0e9fec`; the approved proposal commit and a checkpoint-only follow-up were each verified against the remote tip. Draft PR #197 was opened as a review carrier, then closed at the user's direction; the branch remains without an open PR. No merge, deployment, publication, or source-branch deletion occurred.

## What Was Inspected

- Zacatl remote identity and visibility, local/remote refs, active worktrees, open PRs, branch-triggered workflows, and GitHub Pages API response.
- Zacatl source branches: `origin/zacatl-social-card-verification` (`17bd6e67b1e5dc7bddd9cdaf5211f7f618b7b22c`), local `zacatl-social-card-verification` (`ead70df485153c1b803ead1529bf82959bb1f120`), `origin/development` (`e1fcba6032d3e7b53ed8a02fcbd487b7bfb9aba8`), local `agent/zacatl-cards-20261210` (`2413bd1a0621a7b42cffe1192767b91f193cca14`), and local `agent/zacatl-dev-candidate-20261210` (same SHA as `origin/development`).
- HAWP `origin/feature/website-improvements` (`aa1fec6f2d215afc78785c666645420fe748c4bf`), local `feature/website-improvements` (`ca4e6a77b830a23c898ac6db1dced23f9ea7475b`), and `origin/development` (`055b82753d039ee18d68f05d2b69b6f40ffef6ab`). The local feature tip has three commits beyond its remote ref: card drafts, metadata alt text, and card evidence. The local alt-text change modifies `website/index.html`, which was introduced in the same branch's React static-site migration; keep that dependency together and out of this Zacatl branch.
- HAWP's development card bundle is docs-only and includes editable projects, exports, UI captures, and a walkthrough. Its README says font/image rights are unknown in the Studio project metadata, so that bundle remains in HAWP and is not copied into Zacatl.
- The Sentzunhat site's Zacatl Quick start entry is in its separate `website` repository, so it is not a Zacatl-repo marketing change.

## What Changed

- Added light/dark Tlahcuiloa project JSON, embedded SVG artwork, and 1200 × 630 PNG exports under `docs/assets/social-cards/v2/`.
- Added `docs/assets/social-cards/v2/review.md` with direct evidence and suggested accessible descriptions.
- Added a HAWP active plan and this status report.
- Did not change `README.md`, existing public/default card assets, `package.json`, deployment configuration, or source branches.
- Pushed the approved SHA and a checkpoint-only update to `origin/feature/marketing`; after the user directed that no PR remain open, closed draft PR #197 without deleting the branch.

## What Was Directly Verified

- Zacatl is public at `https://github.com/sentzunhat/zacatl`, with `main` as the default branch.
- PR #183 is open, targets `main`, and has review decision `REVIEW_REQUIRED`. The remote verification branch remains at `17bd6e67...`; its local worktree is at `ead70df...` and contains additional light/dark draft assets.
- `origin/development` contains the v2 card proposal and unrelated package metadata work. `agent/zacatl-cards-20261210` also contains the v2 proposal plus unrelated package discovery metadata. The reviewed v2 artwork paths are the duplicate payload; unrelated branch changes remain unresolved.
- HAWP's local `feature/website-improvements` includes a site migration before the card commits. The local alt-text fix is coupled to that website source; its design assets belong to HAWP and are not copied into Zacatl.
- Tlahcuiloa's project reader and renderer validated and rendered both projects under Node 26.14.0. Re-rendered PNG SHA-256 values exactly match the checked-in exports: light `b7d2654625f7d0d0984d628c4e17e060b5164a0403a811230a3b973092079bf1`; dark `e904bb8c0574e5ee54fd90c63e1d83d306cc645edf2eead385e950f06d31e334`.
- The card projects declare 1200 × 630 canvases. Rendered exports are 1200 × 630; source illustration PNGs are 500 × 390. Both SVGs have accessible title/description elements. Project art is embedded and needs no remote asset URL.
- Zacatl CI runs on pushes to `main` and PRs targeting `dev` or `main`; release workflows use version tags, a successful `main` workflow, or manual dispatch. No website deployment workflow was found in the inspected `.github/workflows/` files. The Pages API returned 404 (no Pages site information was available); no repository setting was changed.
- The open worktree inventory includes other active work and one prunable detached worktree. None was pruned or modified.
- The Zacatl v2 proposal payload is duplicated byte-for-byte under the v2 asset paths in source commits `e8b8fbb40e8b70509d72aafbab53067bc84e4f29` and `302ab74845bebf24c8d7891f89bf9f2945b3c795`; the latter is on `origin/development`. Other changes on those branches differ and remain unresolved.
- Draft PR #197's `Check pending release` and peer-install checks passed. The CVE scan failed at the production dependency audit because it found high-severity vulnerabilities; package and lock files are unchanged on this marketing branch. Docker smoke and publish dry-run were skipped.
- Cleanup candidate list: empty. `origin/development` (`e1fcba6032d3e7b53ed8a02fcbd487b7bfb9aba8`) is explicitly excluded and has unrelated package work; `agent/zacatl-cards-20261210` (`2413bd1a0621a7b42cffe1192767b91f193cca14`) and `agent/zacatl-dev-candidate-20261210` (`e1fcba6032d3e7b53ed8a02fcbd487b7bfb9aba8`) have active worktrees; local `zacatl-social-card-verification` (`ead70df485153c1b803ead1529bf82959bb1f120`) has active work and PR #183; its remote ref is `17bd6e67b1e5dc7bddd9cdaf5211f7f618b7b22c`. No branch met deletion criteria.

## What Remains Unproven

- Founder approval of either v2 design and of its intended public surface.
- Canonical Zacatl website URL, actual Open Graph/Twitter metadata location, and final deployed preview; this repository has no website source or metadata tags.
- Whether the GitHub Pages API 404 means Pages is disabled versus unavailable through the current API context.
- Whether any source branch can be deleted. Cleanup requires an approved public push, verified target SHA, a complete exact deletion list, and a second tip check after approval.

## Constraints

Do not push `main`, open a PR, deploy, publish, change current card/default placement or deployment settings, merge, clean worktrees, or delete branches. Keep ZIP contents, personal screenshots, private notes, credentials, and unclear-rights assets out of the branch.

## Help Wanted

Review the public feature branch when useful. No source branch qualifies for deletion at this checkpoint; do not delete branches or worktrees.

## Suggested Next Step

Choose whether either design is approved for a public surface. If website metadata is desired, identify the website repo/surface and canonical URL. Reassess source branches only if their worktree/PR/unrelated-work status changes.
