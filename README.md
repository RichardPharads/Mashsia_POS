# Mashsia POS

Monorepo for a Point-of-Sale system:

- **API**: `apps/api` (Fastify + TypeScript)
- **Dashboard**: `apps/my-app` (Next.js) served behind Nginx
- **POS Terminal**: `apps/pos-terminal` (Vite + React + Tauri)
- **Shared UI**: `packages/ui` (shadcn/ui-style component library)

## Repo layout

```
apps/
  api/
  my-app/          # Dashboard (Next.js)
  pos-terminal/    # Desktop app (Tauri)
packages/
  ui/
  types/
deployments/
nginx/
docker-compose.yml
```

## Quick start (Docker)

### Prerequisites

- Node.js 20+ and `pnpm`
- Docker + Docker Compose

### Start the full stack

```bash
docker compose up -d --build
```

Then open:

- **Dashboard**: `http://localhost/`
- **API (via Nginx)**: `http://localhost/api/`
- **API (direct)**: `http://localhost:3000/health`
- **MinIO S3 endpoint**: `http://localhost:9000`
- **MinIO console**: `http://localhost:9001`

### What “connected” means here

All services are on a shared Docker network and reference each other by **service name**:

- API → Postgres at `postgres:5432`
- API → Redis at `redis:6379`
- Nginx → Dashboard at `dashboard:4000`
- Nginx → API at `api:3000`
- Nginx → MinIO at `minio:9000` and `minio:9001`

Compose healthchecks are enabled for Postgres/Redis/API so startup ordering is reliable.

## Local development (pnpm)

Install dependencies at repo root:

```bash
pnpm install
```

Run everything:

```bash
pnpm dev
```

Common commands:

```bash
pnpm build
pnpm type-check

pnpm db:generate
pnpm db:push
pnpm db:seed
pnpm db:studio
```

## Deployment compose files

- **Dev stack**: `docker-compose.yml`
- **Alternate deployment stack**: `deployments/docker-compose.yml`
- **Prod example**: `deployments/docker-compose.prod.yml` (uses `deployments/.env.prod`)
- **Pi / tunnel only**: `deployments/docker-compose.pi.yml`

## Environment variables

- **API**: `apps/api/.env` (loaded by docker-compose)
- **Dashboard**: uses `NEXT_PUBLIC_API_URL` (in compose it is set to `/api` so calls stay same-origin behind Nginx)
- **Prod compose**: copy/edit `deployments/.env.prod`

## Troubleshooting

- **Dashboard container won’t build**: ensure you’re using `apps/my-app` (not `apps/dashboard`) in compose.
- **API can’t reach database**: confirm `DATABASE_URL` points at `postgres` (service name), not `localhost`.
- **Nginx returns 502**: check service health and container logs; API health endpoint is `/health`.

