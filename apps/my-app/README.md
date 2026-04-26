# Mashsia POS Dashboard

Next.js dashboard app for the Mashsia POS system.

## Run (dev)

From repo root:

```bash
pnpm --filter my-app dev
```

Or inside this directory:

```bash
pnpm dev
```

## Run (Docker)

The dashboard is built and served via `docker-compose.yml` at the repo root (Nginx proxies it at `/`).

Dashboard container listens on **port 4000** inside Docker so Nginx can reach it at `dashboard:4000`.

## Environment

- `NEXT_PUBLIC_API_URL`: API base URL used by the dashboard.
  - In Docker it is set to **`/api`** so API calls go through Nginx (same origin).
