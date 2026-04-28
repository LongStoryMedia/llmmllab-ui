# llmmllab-ui

React 19 + TypeScript frontend for the LLM ML Lab inference API.

## Quick Start

```bash
git clone <repo> && cd llmmllab-ui
cp .env.example .env.local
npm install
make start
```

The dev server will start on `http://localhost:5173`.

## Commands

```bash
make start          # Start dev server (Vite + HMR)
make build          # Production build
make preview        # Preview production build locally
make test           # Run tests (Vitest)
make lint           # ESLint
make validate       # Lint + TypeScript type check
make clean          # Remove build artifacts
make generate-types # Generate TS types from OpenAPI schema
```

## Configuration

Copy `.env.example` to `.env.local` and adjust:

| Variable | Description |
|----------|-------------|
| `VITE_API_BASE_URL` | Backend API URL (default: `http://localhost:8000`) |
| `VITE_AUTH_ISSUER` | OIDC issuer URL |
| `VITE_AUTH_CLIENT_ID` | OIDC client ID |
| `VITE_AUTH_REDIRECT_URI` | OIDC redirect URI |

## Project Structure

- `src/main.tsx` — React entry point
- `src/Router.tsx` — Route definitions
- `src/api/` — API client modules
- `src/auth/` — Authentication providers and hooks
- `src/chat/` — Chat providers, hooks, and utilities
- `src/components/` — Reusable UI components
- `src/types/` — TypeScript type definitions
- `public/` — Static assets

## Tech Stack

- React 19 with TypeScript
- Vite build tool
- Material UI + Radix UI components
- Tailwind CSS 4
- Vitest for testing
- ESLint (xo preset)

## Deployment

```bash
# Build and deploy via rsync
make deploy DEPLOY_USER=root DEPLOY_HOST=example.com DEPLOY_PATH=/var/www/app/

# Or deploy manually
make build
# Copy dist/ to your web server
```

The build output is a static `dist/` directory served by any HTTP server (nginx, Apache, etc.).
