# Security Audit Log

**Project:** [Project Name]
**Last Updated:** [date]

---

## Summary

| Severity | Found | Fixed | Pending |
|----------|-------|-------|---------|
| Critical | 0 | 0 | 0 |
| High | 0 | 0 | 0 |
| Medium | 0 | 0 | 0 |
| Low | 0 | 0 | 0 |

---

## Findings

<!--
Security findings are added here by /security-review before each commit.
Format:

### SR[N]. [Title]

- **Severity:** HIGH/MEDIUM/LOW
- **Status:** FIXED / PENDING / WONT_FIX
- **File:** `path/to/file.ts:line`
- **Issue:** [Description of the vulnerability]
- **Fix:** [What was done to fix it]
-->

---

## Security Checklist

- [ ] Authentication on all protected routes
- [ ] Authorization checks (user can only access own data)
- [ ] Input validation on all API routes
- [ ] Rate limiting on sensitive endpoints
- [ ] CSRF protection on mutation routes
- [ ] No secrets in client-side code
- [ ] No PII in logs
- [ ] SQL injection prevention (parameterized queries)
- [ ] XSS prevention (no dangerouslySetInnerHTML with user input)
- [ ] Secure file upload (type/size validation)
- [ ] HTTPS enforced
- [ ] Security headers (CSP, X-Frame-Options, etc.)
