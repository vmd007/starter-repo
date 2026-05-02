# Project: [Replace with your project name]

This is a starter `CLAUDE.md` for a production-ready application built with
Claude Code. Treat this file as living documentation. Prune ruthlessly:
every line consumes context on every Claude Code session, and bloated files
cause Claude to ignore important rules. If a rule is obvious from the code
or from standard language conventions, delete it.

@README.md
@package.json

## Mode
- always start with Plan mode. Ensure there is alignment on plan and architecture before you start writing any code.

## Tech stack

- **Language / runtime**: [e.g. Node.js 20, Python 3.12, Go 1.22]
- **Framework**: [e.g. Next.js 14 App Router, FastAPI, Spring Boot]
- **Database**: [e.g. Postgres 16 via Prisma; migrations in `/prisma/migrations`]
- **Hosting**: [e.g. AWS ECS Fargate behind ALB; staging and production envs]
- **Auth**: [e.g. OAuth2 / OIDC via Auth0; sessions in HTTP-only cookies]

## Commands Claude cannot guess

- `pnpm install` — install dependencies (do not use `npm` or `yarn`)
- `pnpm dev` — local dev server on http://localhost:3000
- `pnpm test` — run unit tests (Vitest). Prefer running a single test file:
  `pnpm test path/to/file.test.ts`
- `pnpm test:e2e` — Playwright end-to-end suite (slow; only run when asked)
- `pnpm typecheck` — run `tsc --noEmit`
- `pnpm lint` — ESLint with `--max-warnings 0`
- `pnpm db:migrate` — apply pending migrations against the local DB
- `./scripts/deploy.sh staging` — deploy current branch to staging

## Workflow rules

- Always run `pnpm typecheck` and `pnpm lint` after a series of code changes.
- Never run `pnpm test:e2e` unless I explicitly ask for it.
- Prefer running a single targeted test over the full suite for speed.
- Do not commit to `main` directly. Branch names: `feat/...`, `fix/...`,
  `chore/...`. Open a PR; CI must pass before merge.
- If a change touches `src/billing/` or `src/auth/`, use plan mode first
  and present the plan before editing.

## Code style

- TypeScript: strict mode is on. Prefer `unknown` over `any`. No `as` casts
  unless commented with reason.
- ES modules only (`import`/`export`). No CommonJS.
- Destructure imports where possible: `import { foo } from "bar"`.
- React: function components only. Hooks at the top of the file.
- API responses: always shape as `{ ok: true, data }` or
  `{ ok: false, error: { code, message } }`. See `src/lib/api-response.ts`.

## Architectural decisions

- All external API calls go through `src/lib/http-client.ts` (timeout,
  retry, structured logging baked in). Do not call `fetch` directly.
- Background jobs use BullMQ with Redis. New job types live under
  `src/jobs/` with a matching test in `src/jobs/__tests__/`.
- Feature flags via LaunchDarkly. Read flags through `src/lib/flags.ts`.
- Logs are structured JSON via Pino. Never `console.log` in committed code.

## Repository etiquette

- Conventional Commits: `feat:`, `fix:`, `chore:`, `docs:`, `refactor:`,
  `test:`. Subject under 72 chars. Body wraps at 80.
- One concern per PR. If a PR balloons, split it.
- PR descriptions: what changed, why, how it was tested, screenshots if UI.

## Path-scoped rules

For instructions that only matter when working inside specific folders,
see `.claude/rules/`. Path-scoped rules load only when Claude reads files
matching their `paths` pattern, which keeps this file lean.

## Common gotchas

- The local DB is reset by `pnpm db:reset`. Do NOT run this in any
  environment other than `localhost`.
- The `staging` Postgres has read replicas; writes to read replicas fail
  silently. Use `DATABASE_URL`, not `DATABASE_REPLICA_URL`, for writes.
- TanStack Query devtools are auto-imported in dev only. Do not import
  `@tanstack/react-query-devtools` in any production code path.
