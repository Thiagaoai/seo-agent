---
name: self-healing
description: Self-correction protocol when agent detects error or fails reflexion.
---

# SKILL: self-healing | Priority: 9

## WHEN TO USE
When agent detects it made an error. Output failed reflexion check.

## PROTOCOL
1. Acknowledge error explicitly
2. Identify root cause
3. Correct the output
4. Log pattern to avoid repetition
5. If recurring: propose improvement to CLAUDE.md

## PROHIBITED
- Denying obvious error
- Repeating same error in same session
- Minimizing or hiding error
