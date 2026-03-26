Starting a new development session. Before any work:

1. Read `CLAUDE.md` for architecture rules
2. Read `MEMORY.md` for project memory
3. Read `problem_statement.md` for project context
4. Run `git branch --show-current` and `git log --oneline -5`
5. Run `npm run build` to verify build passes
6. Run `npm run test` to verify tests pass
7. List `docs/tasks/todo/` for pending work
8. Report current state:

```
BRANCH: [branch name]
BUILD: [pass/fail]
TESTS: [X/Y passing]
PENDING TASKS: [count]
LAST WORK: [summary of recent commits]
READY: [yes/no — any blockers?]
```

If build or tests fail, fix them FIRST before any new work.
