# Status Report: Zacatl marketing reconciliation

## Intent

Reconcile reviewed marketing content from Zacatl sibling branches while keeping the current public cards, README placement, website/deployment settings, and unrelated source work intact. Prepare an exact cleanup candidate list and wait for approval before deleting refs.

## Current State

`feature/marketing` is pushed from the verified `origin/main` baseline at `ba5607aceae79e0e71d2e246ce5c3befac0e9fec`. It now contains the v2 card proposal, the validated package discovery description, and their HAWP records. Draft PR #197 was opened as a review carrier, then closed at the user's direction; the branch remains without an open PR. No merge, deployment, publication, or source-branch deletion occurred.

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
- Carried the source card-proposal plan onto the marketing branch and archived the completed package-description plan with verification.
- Added the package discovery description from the development candidate; its version, dependencies, and lockfiles are unchanged.
- Did not change `README.md`, existing public/default card assets, deployment configuration, or source branches.
- Pushed the approved SHA and a checkpoint-only update to `origin/feature/marketing`; after the user directed that no PR remain open, closed draft PR #197 without deleting the branch.

## What Was Directly Verified

- Zacatl is public at `https://github.com/sentzunhat/zacatl`, with `main` as the default branch.
- PR #183 is open, targets `main`, and has review decision `REVIEW_REQUIRED`. The remote verification branch remains at `17bd6e67...`; its local worktree is at `ead70df...` and contains additional light/dark draft assets.
- `origin/development` and `agent/zacatl-dev-candidate-20261210` have the same tip `e1fcba6032d3e7b53ed8a02fcbd487b7bfb9aba8`; the feature branch now carries the v2 assets, package description, and HAWP source plans from that candidate. Its clean worktree `/private/tmp/zacatl-dev-candidate` was removed after confirming no ignored or untracked files; the local branch remains. `origin/development` remains explicitly excluded.
- `agent/zacatl-cards-20261210` (`2413bd1a0621a7b42cffe1192767b91f193cca14`) shares the v2 payload and package description but is based on the social-card verification line, includes that line's separate README/default-card work, and has an active worktree. It is not a deletion candidate.
- The exact package description from `origin/development` is supported by the README. Node 26.14.0 JSON parsing and `npm pkg get description` passed. The package version/dependencies and lockfiles are unchanged; no package was published.
- The older light/dark proposal README on local `zacatl-social-card-verification` states image-rights records are unknown; those drafts were not copied. PR #183's README/default-card changes also remain excluded.
- HAWP's local `feature/website-improvements` includes a site migration before the card commits. The local alt-text fix is coupled to that website source; its design assets belong to HAWP and are not copied into Zacatl.
- Tlahcuiloa's project reader and renderer validated and rendered both projects under Node 26.14.0. Re-rendered PNG SHA-256 values exactly match the checked-in exports: light `b7d2654625f7d0d0984d628c4e17e060b5164a0403a811230a3b973092079bf1`; dark `e904bb8c0574e5ee54fd90c63e1d83d306cc645edf2eead385e950f06d31e334`.
- The card projects declare 1200 × 630 canvases. Rendered exports are 1200 × 630; source illustration PNGs are 500 × 390. Both SVGs have accessible title/description elements. Project art is embedded and needs no remote asset URL.
- Zacatl CI runs on pushes to `main` and PRs targeting `dev` or `main`; release workflows use version tags, a successful `main` workflow, or manual dispatch. No website deployment workflow was found in the inspected `.github/workflows/` files. The Pages API returned 404 (no Pages site information was available); no repository setting was changed.
- Removed the clean `/private/tmp/zacatl-dev-candidate` worktree after confirming its status was clean even with ignored files included; its branch remains. The unrelated prunable detached dependency-audit worktree was not pruned.
- The Zacatl v2 proposal payload is duplicated byte-for-byte under the v2 asset paths in source commits `e8b8fbb40e8b70509d72aafbab53067bc84e4f29` and `302ab74845bebf24c8d7891f89bf9f2945b3c795`; the latter is on `origin/development`. Other changes on those branches differ and remain unresolved.
- Draft PR #197's `Check pending release` and peer-install checks passed. The CVE scan failed at the production dependency audit because it found high-severity vulnerabilities; the later metadata change did not touch dependency fields or lockfiles. Docker smoke and publish dry-run were skipped.
- Proposed deletion candidate, pending your exact approval: local `refs/heads/agent/zacatl-dev-candidate-20261210` at `e1fcba6032d3e7b53ed8a02fcbd487b7bfb9aba8`. Its v2 card files, package description, and HAWP records are represented on `feature/marketing`; its clean worktree was removed. Recovery ref: `refs/remotes/origin/development` at the same SHA, which remains untouched and excluded.
- Other sibling refs are not candidates: `agent/zacatl-cards-20261210` (`2413bd1a0621a7b42cffe1192767b91f193cca14`) has an active worktree and unresolved PR-base changes; local `zacatl-social-card-verification` (`ead70df485153c1b803ead1529bf82959bb1f120`) has an active worktree and rights-unknown drafts; remote `zacatl-social-card-verification` (`17bd6e67b1e5dc7bddd9cdaf5211f7f618b7b22c`) backs open PR #183; dependency and Codex branches hold separate active work. `main`, `development`, and `feature/marketing` are excluded.

## What Remains Unproven

- Founder approval of either v2 design and of its intended public surface.
- Canonical Zacatl website URL, actual Open Graph/Twitter metadata location, and final deployed preview; this repository has no website source or metadata tags.
- Whether the GitHub Pages API 404 means Pages is disabled versus unavailable through the current API context.
- Whether you approve deleting the exact local candidate branch listed below; recovery remains available at `origin/development`.

## Constraints

Do not push `main`, open a PR, deploy, publish, change current card/default placement or deployment settings, merge, or delete branches before the exact deletion list is approved and every tip is rechecked. Keep ZIP contents, personal screenshots, private notes, credentials, and unclear-rights assets out of the branch.

## Help Wanted

Approve or reject deletion of exactly `refs/heads/agent/zacatl-dev-candidate-20261210` at `e1fcba6032d3e7b53ed8a02fcbd487b7bfb9aba8`. Recovery is `refs/remotes/origin/development` at the same SHA, plus the reconciled changes on `feature/marketing`. No branch was deleted. Keep the public card/default and website metadata decisions separate.

## Suggested Next Step

After reviewing the exact cleanup list, approve or reject it. Design selection and canonical website URL remain separate owner decisions.

## Follow-up — remaining card drafts and cleanup

The user approved deletion of `refs/heads/agent/zacatl-dev-candidate-20261210` at `e1fcba6032d3e7b53ed8a02fcbd487b7bfb9aba8`; it was deleted after the local tip, absence of a worktree, and recovery point `origin/development` at that exact SHA were verified. The previous proposed-deletion text above is historical.

PR #183 remains open at `17bd6e67b1e5dc7bddd9cdaf5211f7f618b7b22c` with review required and no submitted reviews. Its work record explicitly records owner approval on 2026-10-23 for the hand-drawn banner on the README and LinkedIn, and historical LinkedIn verification. The earlier claim that this concept awaited owner approval was incorrect. The current task still preserves the current README and public cards; the PR is not merged or closed.

Local `zacatl-social-card-verification` at `ead70df485153c1b803ead1529bf82959bb1f120` adds a separate light/dark set whose README marks image-rights records unknown. Keep these drafts out of the public marketing branch pending rights review. Local `agent/zacatl-cards-20261210` at `2413bd1a0621a7b42cffe1192767b91f193cca14` has the same v2 proposal files and package description already on marketing, but also contains the PR #183 base changes. Both local branches have active worktrees. No source branch currently meets the requested deletion criteria; deletion list is empty.
