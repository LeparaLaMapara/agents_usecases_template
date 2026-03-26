Complete a security review of the pending changes on the current branch.

## Steps

1. Run `git diff --name-only` to see changed files
2. For each changed file that contains API routes, auth logic, or data handling:
   - Check for authentication/authorization bypasses
   - Check for input validation gaps (SQL injection, XSS, command injection)
   - Check for IDOR vulnerabilities (can user A affect user B's data?)
   - Check for missing rate limiting on sensitive endpoints
   - Check for exposed secrets or PII in logs
   - Check for unsafe URL handling (javascript:, data: schemes)
   - Check for race conditions on state transitions
   - Check for business logic bypasses (self-referral, self-payout, etc.)
3. For each finding:
   - Assess severity (HIGH/MEDIUM/LOW)
   - Assess confidence (1-10, only report >= 8)
   - Describe the exploit scenario
   - Apply the fix immediately
4. Update `docs/security.md` with new findings and their status
5. Report summary:

```
SECURITY REVIEW: [date]
FILES REVIEWED: [count]
FINDINGS: [count] HIGH, [count] MEDIUM, [count] LOW
FIXES APPLIED: [count]
STATUS: [PASS — safe to commit / FAIL — issues remain]
```

## What NOT to flag (false positives)
- React/JSX XSS (React escapes by default — only flag dangerouslySetInnerHTML)
- Missing Origin header in CSRF (browsers always send on cross-origin mutations)
- Environment variables (trusted values)
- Client-side permission checks (backend handles auth)
- Log spoofing
- Denial of service / rate limiting gaps (unless extreme)
- Theoretical race conditions without concrete exploit path
