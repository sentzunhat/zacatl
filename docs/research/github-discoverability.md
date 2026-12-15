# Zacatl GitHub discoverability research (draft)

**Checked:** 2026-12-12. **Scope:** `sentzunhat/zacatl` on GitHub, not its product website. Observations are a dated baseline, not a current inventory. Reconciled 2026-12-14: this research is now committed on `feature/marketing`, which also contains a README banner, package description and website; PR #205 is open against `main`.

## Verified state

The public repository API reports `main` as the default branch, description `blazing fast minimal straightforward library`, no homepage, no topics, public and unarchived, 2 stars, 0 forks, and 24 open issues (including pull requests). Its latest release is v0.0.66 (2026-10-22), matching the public package version; the npm package points back to the GitHub repository and README. Issues are enabled; Discussions are disabled.

The public `main` README already has a substantial description of Zacatl as a TypeScript framework for modular Node.js services, a quick start, package/license/CI badges, API and architecture material, several linked examples, documentation links, contributing guidance, and an Apache-2.0 license. `docs/start-here.md` is a contributor-oriented entry point; `examples/README.md` catalogs the reference applications and links to further setup. The repository has extensive docs and examples. `CONTRIBUTING.md` directs people to open an issue before making a branch. This makes first-run clarity and project metadata a more immediate gap than adding broad prose or unrelated keyword variants to the README.

At the time of the original review, the marketing feature branch's root README was byte-identical to `origin/main:README.md`. The current branch adds an approved social banner. Its package description was changed from the description currently on npm/main to a clearer modular Node.js services description; that edit is not on default `main` yet. The website files are outside this investigation and were not changed.

Search-provider spot checks for `"Zacatl" TypeScript framework modular services`, `"Zacatl Framework" Fastify Express`, and `"@sentzunhat/zacatl"` returned package/CDN pages and the owner profile among results, but not the repository page in the returned sample. This is a limited, time- and engine-dependent observation, not a claim that the repository is unindexed. The name also collides with unrelated Zacatl/Zacatlan place, music, and cultural results, so pairing the name with precise framework terms is useful.

## Recommended GitHub About metadata

**Description (truthful candidate):**

> A TypeScript framework for modular Node.js services, with layered architecture, dependency injection, and Fastify or Express adapters.

It accurately names the language, runtime, actual architectural model, and supported server adapters without claiming a benchmark result or implying distributed microservice orchestration.

**Topics (8):** `typescript`, `nodejs`, `backend-framework`, `dependency-injection`, `clean-architecture`, `layered-architecture`, `fastify`, `express`.

Review GitHub's topic autocomplete before saving: retain only canonical, relevant topics offered or supported there. These topics describe what the code is. Do not use `nestjs-alternative`, `microservices`, `high-performance`, or broad database/ORM topics as reach bait. Package keywords primarily help npm/package discovery, not GitHub topic search; the current npm keywords list is much broader than the repository's GitHub topic set needs to be.

**Homepage:** leave blank until a stable public project documentation/product destination is ready and verified. A candidate marketing URL is not a substitute for a live, maintained developer entry point.

## Ordered plan

1. Update GitHub's About description and add the focused topics above. This is a repository setting, not a file change; it requires a repository admin and a deliberate save.
2. Keep `main` as the source for README/docs visitors. The existing public README already covers purpose, setup, examples and contribution. When the separately maintained marketing README/package wording is ready, reconcile only relevant developer-facing changes against `main` through a reviewed PR; do not merge the marketing website just to publish metadata.
3. Improve only demonstrated friction in the default-branch entry path: verify that the top-level README's quick start succeeds for supported Node/npm, and ensure the install/use example is visible near the opening. Keep links to the runnable examples, `docs/start-here.md`, docs catalog, releases, and contribution guide working. Any README edit is a source change requiring a PR merged into `main` before it affects the default repository view.
4. Consider enabling GitHub Discussions only if maintainers are ready to answer questions and seed useful categories. It is currently disabled; enabling it is an admin setting and community participation cannot be manufactured by metadata.
5. Measure on a fixed baseline and repeat after changes: record repository-search results for `typescript backend framework`, `modular Node.js services`, `layered TypeScript framework`, and `Fastify Express TypeScript framework`; track whether Zacatl appears and its position, with date, engine, locale, and sign-in state. Separately track GitHub Insights → Traffic visitors/views, referring sites, and popular paths (the traffic view covers 14 days; search-engine referrals are excluded), plus npm package downloads and release/profile referral context. Compare similar periods and treat small counts as noisy; no search ranking is guaranteed.

## What can be prepared in a local branch vs settings/default branch

- The original research was drafted locally from `feature/marketing` at `a7d3683d287b49610ce5be7226004e081a6e86d4`; it is now preserved on the marketing branch.
- README/docs changes can be proposed in a branch, but GitHub surfaces the README from the default branch. The research branch is based on marketing work, so reconcile narrowly against `main` before preparing a mergeable change; do not switch branches or merge wholesale.
- About description, topics, homepage, Discussions, and default-branch selection are GitHub repository settings. They cannot be changed by this draft and require later authorized repository-admin action. No such setting was changed.
- The original research did not itself change repository settings or deploy the website.

## Evidence and references

- Public repository settings/state and release endpoints: <https://api.github.com/repos/sentzunhat/zacatl>, <https://api.github.com/repos/sentzunhat/zacatl/releases?per_page=3>, <https://github.com/sentzunhat/zacatl>.
- GitHub documents that repository search uses name, description, topics, and README (when qualified with `in:readme`): <https://docs.github.com/en/search-github/searching-on-github/searching-for-repositories>.
- GitHub says topics help others find repositories and can be searched/browsed: <https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/classifying-your-repository-with-topics>.
- GitHub says README is often the first thing repository visitors see and recognized READMEs in `.github`, root, or `docs` are surfaced: <https://docs.github.com/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-readmes>.
- GitHub traffic reports visitors, full clones, referring sites and popular content for the last 14 days; search engines and GitHub are excluded from referrer sites: <https://docs.github.com/en/repositories/viewing-activity-and-data-for-your-repository/viewing-traffic-to-a-repository>.
- Google Search crawling/indexing is a separate system, with its own crawler, metadata, URL, and indexing guidance; repository About changes do not guarantee external search placement: <https://developers.google.com/search/docs/crawling-indexing>.
- Search spot check: <https://www.jsdelivr.com/package/npm/%40sentzunhat/zacatl>, <https://github.com/sentzunhat>.
