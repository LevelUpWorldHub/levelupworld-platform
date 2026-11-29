# LevelUpWorld Platform

Multi-tenant SaaS core with two product surfaces:

- **Academy**: courses, lessons, progress, student project workspaces.
- **Grants**: opportunity database, application workspace, mentor review.

## Layout

- `apps/web`: Next.js (App Router) app, deployed on Vercel.
- `packages/db`: SQL migrations. Every tenant table carries `org_id` and Postgres row-level security.
- `.github/workflows/ci.yml`: install, typecheck, lint, build.

## Quick start

```bash
pnpm install
cp .env.example .env.local
psql "$DATABASE_URL" -f packages/db/migrations/0001_init.sql
pnpm dev
```

## Roadmap

1. Auth (Clerk or Auth.js) and org membership
2. Academy MVP: courses, lessons, progress, certificates
3. Project workspaces and AI mentor
4. Grants module
5. Stripe billing and usage metering
6. Audit log and compliance hardening

## Rules

- Resolve the tenant server-side; never trust a client-supplied org id.
- Stripe webhooks: verify signatures and be idempotent on event id.
- Never commit secrets.
