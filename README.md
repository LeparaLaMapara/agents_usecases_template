# Claude Autonomous Development Template

A reusable workflow template for autonomous project development with Claude Code.

## How to Use

1. **Copy this entire folder** into your new project root
2. **Fill in `problem_statement.md`** — describe what you're building
3. **Customize `CLAUDE.md`** — adapt the architecture rules to your stack
4. **Customize `docs/strategy.md`** — define your roadmap levels
5. **Run `/lets-go`** — Claude reads the problem statement, assesses the current state, and builds autonomously

## What's Included

```
├── CLAUDE.md                          # Architecture rules, code style, agent teams
├── problem_statement.md               # YOUR project description (fill this in)
├── .claude/
│   ├── commands/
│   │   ├── lets-go.md                 # Autonomous build command
│   │   ├── new-session.md             # Session startup checklist
│   │   ├── end-session.md             # Session wrap-up
│   │   ├── status.md                  # Quick project status
│   │   ├── security-review.md         # Pre-commit security review
│   │   ├── check-constants.md         # No hardcoded values check
│   │   └── verify-abstractions.md     # Provider abstraction check
│   └── settings.local.json.example    # Hook config (copy to settings.local.json)
├── docs/
│   ├── strategy.md                    # Roadmap levels (customize per project)
│   ├── security.md                    # Security audit log
│   ├── processes/                     # Business process docs (add yours here)
│   ├── tasks/
│   │   ├── todo/                      # Pending tasks
│   │   └── done/                      # Completed tasks
│   └── design/                        # Design docs and audits
└── MEMORY.md                          # Claude's project memory index
```

## The Workflow

```
You: /lets-go
Claude: [reads problem_statement.md + strategy.md]
      → [assesses current state: build, tests, what's built]
      → [determines strategy level and next priority]
      → [reports plan, waits for "go"]
      → [executes with agent teams if large]
      → [runs security review before commit]
      → [commits, reports what's done + what's next]
```

## Key Concepts

### Priority Chain
Claude follows a strict priority order — never skips ahead:
1. Fix broken (build/tests must pass)
2. Core feature X (whatever blocks your MVP)
3. Core feature Y
4. ... (you define these in strategy.md)
5. Nice-to-haves

### Agent Teams
For large tasks (7+ files), work is parallelized:
- **Research team**: Reads docs + existing code in parallel
- **Build team**: Works in isolated worktrees
- **QA team**: Runs build/test/security checks in background

### Security Gate
A pre-commit hook automatically triggers security review before every commit.

### Memory System
Claude builds persistent memory across sessions — who you are, what works, what to avoid.
