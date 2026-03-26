# CLAUDE.md — [Project Name]

<!--
INSTRUCTIONS: Replace all [bracketed] values with your project specifics.
Delete these instruction comments when done.
-->

## Project Overview
[One-line description of the project]

**Stack:** [e.g., Next.js 16, React 19, TypeScript 5, Tailwind v4, Supabase]
**Repo:** [GitHub URL]
**Live:** [Production URL]
**Database:** [e.g., Supabase project URL]

## Architecture Rules

### Single Source of Truth
- ALL business info comes from `lib/constants.ts`
- Never hardcode prices, phone numbers, emails, URLs, or business terms in any file
- If a value might change, it lives in constants.ts or the database — nowhere else

### Provider Abstraction
- ALL provider calls go through abstraction layers in `lib/` — never import SDKs directly in pages or API routes
- `lib/ai/` → AI providers
- `lib/payments/` → Payment providers
- `lib/storage/` → Storage providers
- `lib/email/` → Email providers
- Env vars control which provider is active

### Authentication & Authorization
- [Describe your auth rules: who can access what]
- All `/api/admin/*` routes: check session AND check admin role
- All `/dashboard/*` routes: check session via middleware

### Theming
- [Dark theme only / Light theme only / Both]
- Primary background: [color]
- Accent color: [color]

### Rendering Strategy
<!--
Define which routes are dynamic vs static vs ISR:
-->
- `force-dynamic`: dashboard/, admin/, api/ routes
- `revalidate = 60`: public content pages
- Static: legal/, login/, register/

## File Ownership & Structure

```
lib/
├── constants.ts          # Single source of truth for business values
├── ai/                   # AI provider abstraction
├── payments/             # Payment provider abstraction
├── storage/              # Storage provider abstraction
├── email/                # Email provider abstraction
├── auth/                 # Auth utilities (requireAuth, requireAdmin, rateLimit)
├── cron/                 # Cron job auth
├── data/                 # Data utilities (event logging)
└── supabase/             # Database client helpers
    ├── client.ts
    ├── server.ts
    └── queries/          # Typed query functions
```

## Code Style

### TypeScript
- Strict mode
- Explicit types on function params and returns
- No `any` unless unavoidable — use `unknown` and narrow

### Imports
- Use `@/` path alias for all project imports
- Never import provider SDKs directly in pages — always through `lib/` abstraction

### API Routes
- Every route: check auth where needed, validate input, handle errors with try/catch
- Admin routes: check session + check admin role
- Return proper status codes: 200, 201, 400, 401, 403, 404, 429, 500
- Never expose stack traces to client in production

### Pricing
- All prices in [currency]
- Rates come from constants.ts or database
- VAT: [rate]%

## Branch Strategy
- `main` — production, auto-deploys
- `develop` — integration branch, deploys to preview
- `feature/*` — branch from develop, merge back via PR
- `hotfix/*` — branch from main for urgent fixes

## Testing
- `npm run test` — unit tests
- `npm run build` — production build
- Both must pass before merging to main

## Documentation
- `docs/processes/` — business process design docs
- `docs/tasks/` — task tracking (done/ and todo/)
- `docs/design/` — design audits
- `docs/strategy.md` — roadmap and vision
- `docs/security.md` — security audit log

## Agent Teams

Use parallel agent teams when a task is large enough to benefit from concurrent work.

### Team: research
**When:** Any task that references a process doc or needs database/codebase context before coding.
**What:** Front-load all context gathering in parallel so coding starts immediately.
```
Spawn agents to read in parallel:
  - Relevant docs/processes/ files
  - Database schemas
  - Existing code patterns in lib/ and app/
  - Related type definitions
Return: summarized context to coordinator
```

### Team: build
**When:** A task touches 3+ independent file groups.
**What:** Split work across isolated worktrees so agents code in parallel without conflicts.
```
Agent "api" (worktree):     API routes
Agent "frontend" (worktree): Page components
Agent "infra" (worktree):    Shared lib code, types, cron jobs
Coordinator:                 Merge worktrees, resolve conflicts, final integration
```

### Team: qa
**When:** Every coding task. Run in background alongside build work.
**What:** Continuous quality checks.
```
Background checks:
  - npm run build (type errors, import errors)
  - npm run test (regression)
  - /check-constants (no hardcoded business values)
  - /verify-abstractions (no direct SDK imports)
  - /security-review (no auth bypasses, no exposed secrets)
```

### Routing Rules
```
Task size < 3 files         → work solo (no teams)
Task size 3-6 files         → research + qa teams
Task size 7+ files          → research + build + qa teams
Task references process doc → always spawn research team
```

## Do NOT
- Modify files outside the scope of the current task
- Refactor working code that isn't part of the current task
- Hardcode prices, emails, phone numbers, or URLs
- Import provider SDKs directly in pages (use lib/ abstraction)
- Remove or modify existing passing tests
- Expose user data to other users
