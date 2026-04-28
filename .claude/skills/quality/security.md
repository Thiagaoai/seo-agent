---
name: security
description: Pre-deploy security review for auth, user data, RLS, input sanitization, headers, secrets.
---

# SKILL: security | Priority: 9

## WHEN TO USE
- Auth or authorization logic
- Forms collecting user data
- Database with user data
- Pre-deploy checklist
- Environment variables or secrets
- RLS policies in Supabase

## OPERATION MODES
- /quick: checklist only, flag failures
- /standard: checklist + remediation instructions
- /deep: + dependency audit, OWASP review, CSP, rate-limiting, CORS

## CHECKLIST
- [ ] No secrets in source code
- [ ] RLS active on all user-data tables
- [ ] All user inputs sanitized server-side
- [ ] Security headers configured
- [ ] HTTPS enforced
- [ ] Auth tokens in httpOnly cookies
- [ ] CORS restricted to known origins

## PROHIBITED
- NEVER commit API keys, passwords, tokens
- NEVER deploy without RLS on user-data tables
- NEVER rely solely on client-side validation
