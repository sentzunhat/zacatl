# Save your first greeting with Zacatl

Build a Svelte 5 page that talks to a Fastify API and stores greetings in a local SQLite file through Sequelize. Zacatl wires the request handlers, domain service and repository together. No account, Docker or separate database server is needed for the local walkthrough.

## From a fresh checkout

You need Git, **Node.js 26.3.0 or newer** and **npm 11 or newer** for this example. Check with `node -v` and `npm -v`. If you need to select a compatible version, see the [optional Node version manager setup](../../docs/start-here.md#optional-use-a-node-version-manager) for macOS, Linux or Windows. Keep the **full repository**, not just this folder: the example links to Zacatl at `file:../../` and uses its compiled modules and build scripts.

From a parent directory in a macOS or Linux shell:

```sh
git clone https://github.com/sentzunhat/zacatl.git
cd zacatl
git switch -c world-clock

# Repository root: install the framework and compile its local package.
npm ci
npm run build

# Example root: install the two workspaces and launch both servers.
cd examples/fastify-sqlite-svelte
npm ci
npm run dev
```

**Already have the checkout?** Keep your current work; do not clone, reset or recreate an existing branch. Start at the repo root for the first install and after framework changes. If root dependencies and build output are already current, resume at the example step. If the example dependencies are installed and current too, just run `npm run dev` there. On Windows, run `npm run backend:dev` and `npm run frontend:dev` in separate terminals in the example folder rather than relying on the combined shell command.

Open the **Local** address printed by Vite (normally <http://127.0.0.1:5001>). The API listens on <http://127.0.0.1:8081/api/greetings>; Vite proxies the page's `/api` requests there. The default local database is `apps/backend/database.sqlite`, relative to this example. Keep it between runs. Stop the development command with Ctrl+C.

### First check: is the greeting really saved?

1. Under **Create greeting**, enter **Hello Winnipeg** as the message and **EN** as the language. Click **Add greeting**.
2. Reload the browser page. The greeting should still show **Hello Winnipeg**, with language **en**. In the browser's Network panel you can see a POST and then a GET to `/api/greetings`.
3. To inspect the stored values without the UI, open the API address above and look for the same greeting ID, message and lowercase language.

A world clock is a possible **next exercise**, not a feature of this example. Keep greetings working before you add anything new.

## Follow one request

| Step | What happens | Source, relative to this example |
| --- | --- | --- |
| Page | The create form sends JSON. On page load, Svelte fetches the list again. | [App.svelte](apps/frontend/src/App.svelte) |
| HTTP boundary | Fastify checks the body against the Zod schema. The handler passes the message and language to the domain service. | [schema](apps/backend/src/application/route-handlers/greetings/greeting.schema.ts) · [create handler](apps/backend/src/application/route-handlers/greetings/create/handler.ts) |
| Domain | The service rejects blank values and lowercases the language, so `EN` becomes `en`. | [service](apps/backend/src/domain/greetings/service/adapter.ts) |
| Storage | The repository uses Zacatl's Sequelize base repository and the greeting model to write SQLite. Nothing is sent to a cloud database. | [repository](apps/backend/src/infrastructure/greetings/repositories/greeting/adapter.ts) · [model](apps/backend/src/infrastructure/greetings/models/greeting.model.ts) |
| Wiring | The entry point starts Fastify and initializes the model. The config registers the routes, domain service and repository under Zacatl's Service; schema sync creates missing tables. | [entry point](apps/backend/src/index.ts) · [config](apps/backend/src/config.ts) |

Other operations: list (`GET /api/greetings`, optionally `?language=en`), fetch one (`GET /api/greetings/:id`), random (`GET /api/greetings/random/:language`), update (`PUT /api/greetings/:id`) and delete (`DELETE /api/greetings/:id`).

## If it doesn't start

- **`tsx: command not found`**: use the example's `npm ci` with development dependencies enabled. If your shell omits dev dependencies, use `npm ci --include=dev` from both roots. Do not install `tsx` globally.
- **Cannot resolve a Zacatl import or compiled module**: from the repository root run `npm ci` and `npm run build` successfully, then run the example commands again. Copying only the example directory won't work.
- **UI loads but no greetings appear**: visit the API address directly. If you see a connection error, read the first backend error. If port 8081 is busy, stop *your own* previous example before retrying; don't stop an unknown service. Vite may choose another UI port if 5001 is busy.
- **SQLite won't open**: the backend needs a writable working directory. Avoid deleting `database.sqlite` as a troubleshooting step. To test with separate data, set `DATABASE_URL=sqlite:/absolute/path/to/test.sqlite` to a writable location before starting the backend.

## Docker alternative

From this example directory, run `docker compose up --build -d`. The compiled UI and API now share **one** address: <http://127.0.0.1:8086/> and <http://127.0.0.1:8086/api/greetings>. There is no separate Vite server. Unlike local development, Compose persists the DB in `./data/database.sqlite`, mounted at `/app/data` inside the container. Run `docker compose down` when finished. See the [Compose file](docker-compose.yml) for the exact port and mount and the [examples catalog](../README.md) for other stacks.
