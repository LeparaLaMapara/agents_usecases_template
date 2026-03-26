Autonomous development command. Figure out what to build next and do it.

## Step 1 — Assess Current State

Run these checks (in parallel where possible):

1. `git branch --show-current` and `git log --oneline -3`
2. `npm run build` — must pass before any work
3. `npm run test` — note passing/failing count
4. Read `problem_statement.md` — understand the project
5. Read `docs/strategy.md` — understand the roadmap levels
6. List files in `docs/tasks/todo/` — these are pending tasks
7. List files in `docs/tasks/done/` — count completed tasks

## Step 2 — Determine Strategy Level

Cross-reference what's built against the strategy levels in `docs/strategy.md`.

For each checklist item, verify by checking if the relevant code/routes/tables exist. Report:
- Current level: "Level X — [name] (V[version])"
- Completion: "X/Y items done for current level"
- Blocking items: what's missing for the NEXT level

## Step 3 — Pick Next Work (Priority Order)

Follow this priority chain strictly. Always pick the HIGHEST priority item that isn't done:

```
PRIORITY 1 — FIX BROKEN (blocks everything)
  Check: Does the build pass? Do tests pass?
  Check: Are there critical bugs in docs/tasks/todo/?
  If yes → fix these first before any new features.

PRIORITY 2 — CURRENT LEVEL BLOCKERS
  What items in the current strategy level are incomplete?
  Pick the most impactful one and build it.

PRIORITY 3 — NEXT LEVEL PREP
  What items in the next strategy level can be started?
  Pick the foundational ones first.

PRIORITY 4 — NICE-TO-HAVES
  Tasks in docs/tasks/todo/ that aren't blocking any level.
  Only work on these if priorities 1-3 are complete.
```

## Step 4 — Report Plan Before Executing

Before writing any code, report:

```
STRATEGY LEVEL: Level [X] — [name] ([version])
COMPLETION: [X/Y] items for current level
NEXT WORK: [Priority N] — [description]
SCOPE: [small/medium/large] — [estimated file count]
AGENT TEAMS: [which teams will be used and why]
APPROACH: [bullet points of what will be built]
RISKS: [what could break, how to mitigate]
```

Wait for user confirmation ("go" or similar) before executing. If user says nothing or confirms, proceed.

## Step 5 — Execute With Agent Teams

Follow the routing rules from CLAUDE.md Agent Teams section:
- < 3 files → work solo
- 3-6 files → research + qa teams
- 7+ files → research + build + qa teams

For each piece of work:
1. Research team reads relevant process docs + checks existing code
2. Build team works in isolated worktrees if scope is large
3. QA team runs build + tests + checks in background
4. Coordinator merges and verifies

## Step 6 — Verify & Update

After completing work:
1. Run `npm run build` — must pass
2. Run `npm run test` — must pass
3. Run `/check-constants` — no hardcoded values
4. Run `/verify-abstractions` — no direct SDK imports
5. If a task from docs/tasks/todo/ was completed, move it to docs/tasks/done/
6. Report what was done and what the next priority is

## Rules

- NEVER skip a priority level. Fix broken things before building new things.
- NEVER break existing functionality. QA team catches regressions.
- ALWAYS read the relevant process doc before building a feature from it.
- ALWAYS use constants from lib/constants.ts for business values.
- ALWAYS use provider abstractions from lib/ — never import SDKs directly.
- If a task is too large for one session, break it into phases and complete phase 1.
- If something is blocked (e.g., needs a migration run manually), report it and move to the next unblocked priority.
