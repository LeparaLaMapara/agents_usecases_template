Quick project status check:

1. `git branch --show-current`
2. `git log --oneline -3`
3. `npm run build 2>&1 | tail -3`
4. `npm run test 2>&1 | tail -5`
5. `ls docs/tasks/todo/` — pending tasks
6. `ls docs/tasks/done/ | wc -l` — completed count

Report in compact format:

```
Branch: [name] | Build: [pass/fail] | Tests: [X/Y] | Done: [N] | Todo: [N]
Last: [most recent commit message]
Next: [highest priority pending work]
```
