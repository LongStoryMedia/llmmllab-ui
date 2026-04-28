# CLAUDE.md

This file provides guidance for working with the llmmllab-ui codebase.

## Commands

```bash
make start           # Start dev server (Vite + HMR on port 5173)
make build           # Production build
make preview         # Preview production build locally
make test            # Run tests (Vitest)
make lint            # ESLint
make validate        # Lint + TypeScript type check
make generate-types  # Generate TS types from OpenAPI schema
```

## Architecture

### Structure

```
llmmllab-ui/
  src/
    main.tsx         React entry point
    Router.tsx       Route definitions
    api/             API client modules (conversation, message, image, config, etc.)
    auth/            OIDC auth provider and hooks
    chat/            Chat providers, hooks, stream handler
    components/      UI components (Chat, Image, Layout, Settings, Shared)
    types/           TypeScript type definitions
  public/            Static assets
```

### Key Patterns

**API Layer**: `src/api/` contains typed clients for each backend resource. Base client in `src/api/base.ts` handles auth headers and error handling.

**State Management**: React Context + custom hooks. `src/chat/ChatProvider.tsx` manages conversation state. `src/auth/AuthProvider.tsx` manages OIDC session.

**Streaming**: Chat responses streamed via SSE. `src/chat/hooks/useStreamHandler.tsx` handles token streaming and tool-call events.

**Styling**: Tailwind CSS 4 + Material UI + Radix UI primitives.

### Configuration

- TypeScript: `tsconfig.json` (ESNext, paths aliased `@/*` → `./src/*`, strict: false)
- ESLint: `eslint.config.js` + `.eslintrc.cjs` (xo preset + React hooks)
- Vite: `vite.config.ts`
- Testing: Vitest
