Ending the current development session. Run these steps:

1. Run `npm run build` — must pass
2. Run `npm run test` — must pass
3. Run `git status` — check for uncommitted changes
4. If there are uncommitted changes, commit them (security review will run via hook)
5. Run `git log --oneline -10` — summarize what was done this session

Report:

```
SESSION SUMMARY
===============
BRANCH: [branch name]
COMMITS: [count] new commits
BUILD: [pass/fail]
TESTS: [X/Y passing]

COMPLETED:
- [what was built/fixed]

STILL TODO:
- [what remains]

BLOCKERS:
- [anything that needs manual action: migrations, env vars, etc.]

NEXT SESSION:
- [recommended starting point]
```

Update MEMORY.md if anything important was learned this session.
