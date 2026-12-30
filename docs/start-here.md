# Start Here

Want to **run an app** before working on the framework? Start with the
[full-stack Svelte greetings walkthrough](../examples/fastify-sqlite-svelte/README.md).
The steps below are for framework contributors.

## 1) Prerequisites

- Node.js 26.0.0+
- npm 11+

The [Svelte greetings starter](../examples/fastify-sqlite-svelte/README.md)
needs Node.js 26.3.0+ and npm 11+. Check your current tools first:

```sh
node -v
npm -v
```

If your installed versions meet the requirements for what you are running,
keep them. You do not need a version manager.

### Optional: use a Node version manager

If you are starting fresh, clone the full repository using the walkthrough,
then pause before `npm ci`. Run the version-manager commands from the
repository root before resuming the install.

**macOS or Linux.** Follow the [official nvm installation
guide](https://github.com/nvm-sh/nvm#installing-and-updating), then open a new
terminal. The no-argument commands read the checkout’s
[`.nvmrc`](../.nvmrc):

```sh
nvm install
nvm use
node -v
npm -v
```

**Native Windows.** Use [NVM for Windows](https://github.com/nvm-windows/nvm),
which is separate from the macOS/Linux tool. Open a new PowerShell window
after installation. Pass the pin explicitly instead of assuming this tool
reads `.nvmrc`:

```powershell
$version = (Get-Content .nvmrc -Raw).Trim()
nvm install $version
nvm use $version
node -v
npm -v
```

Some Windows installations need administrator rights to update the active
Node link. If switching fails, or the old version still appears, use
`where.exe node` and the [NVM for Windows troubleshooting
guide](https://github.com/nvm-windows/nvm/wiki/Common-Issues) to check which
installation is first on PATH. Do not change machine policy just to run the
starter.

#### Which version setting applies?

| Setting | What it means for this checkout |
| --- | --- |
| [`.nvmrc`](../.nvmrc) | The exact Node version nvm selects when you follow the optional commands: **26.3.0**. |
| [`.node-version`](../.node-version) and [`.npm-version`](../.npm-version) | Existing pins for tools or workflows configured to read them: **26.14.0** and **12.2.3**. The nvm commands above do not use these files. |
| [`package.json`](../package.json) and the [starter manifest](../examples/fastify-sqlite-svelte/package.json) | `engines` declares the compatibility floor for each package. `packageManager` records its intended npm toolchain: **12.2.3** at the root and **11.18.0** for this starter. It does not tell nvm which Node version to select. |
| [CI publish dry-run](../.github/workflows/publish-dry.yml) | To reproduce this CI job, use its explicitly configured Node **26.14.0** and npm **12.2.3**, not the minimum-version nvm path. |

Check the package’s `engines` first. For ordinary local setup, reuse a
compatible installation or follow `.nvmrc` with nvm; for CI parity, follow
the specific job’s pins. Recheck `node -v` and `npm -v` before you install
dependencies. Then continue with contributor setup below or return to the
[Svelte greetings walkthrough](../examples/fastify-sqlite-svelte/README.md#from-a-fresh-checkout)
for its root build and starter steps.

## 2) First-Time Setup

```bash
npm run setup:dev
```

This installs dependencies from the root lockfile and checks peers.

## 3) Daily Workflow

```bash
npm run type:check
npm run lint
npm test
npm run build
```

Use the smallest relevant command first while iterating:

- Types only: `npm run type:check`
- Lint only: `npm run lint`
- Tests only: `npm test`

## 4) Project Shape (high level)

- `src/` — framework source code
- `test/` — unit tests
- `docs/` — architecture, module docs, and standards
- `scripts/` — build/dev/publish utilities
- `examples/` — reference apps

## 5) Read These Docs First

- `README.md`
- `docs/README.md`
- `docs/guidelines/framework-overview.md`
- `docs/guidelines/code-style.md`
- `docs/guidelines/documentation.md`
- `.github/CONTRIBUTING.md`

## 6) Useful Commands

```bash
npm run build:watch
npm run test:watch
npm run clean:build
npm run check:peers
```

## 7) Before Opening a PR

Run:

```bash
npm run type:check && npm run lint && npm test && npm run build
```

If your change affects release metadata, keep `package.json` version and `docs/changelog.md` aligned.
