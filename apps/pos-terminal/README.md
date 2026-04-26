# Mashsia POS Terminal

Desktop POS terminal built with **Vite + React + Tauri**.

## Prerequisites

- Node.js + `pnpm`
- Rust toolchain (for Tauri)

## Run (dev)

```bash
pnpm install
pnpm dev
```

## Configure API URL

Create `apps/pos-terminal/.env.local`:

```env
VITE_API_URL=http://localhost:3000
VITE_TERMINAL_ID=POS-001
```

If you run the full Docker stack with Nginx, you can also point it at:

```env
VITE_API_URL=http://localhost/api
```
