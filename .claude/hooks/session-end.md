# HOOK: Session End
Trigger: user types "end session", "bye", "tchau", or similar.

## MANDATORY SEQUENCE

### Step 1 — Summarize session in 5 bullets
- What was done
- What was decided
- What was deployed
- What is still pending
- Recommended next step

### Step 2 — Save to Supabase
```sql
INSERT INTO agente_seo.sessoes (cliente, projeto, resumo, tarefas_pendentes, proximo_passo)
VALUES ($1, $2, $3, $4, $5);

UPDATE agente_seo.projetos
SET status = $1, proximo_passo = $2, atualizado_em = NOW()
WHERE cliente = $3 AND nome = $4;
```

#### Supabase Offline Fallback
If unavailable:
- Log warning
- Save to MEMORY.md
- Flag for sync

### Step 3 — Update MEMORY.md
Sections: "LAST SESSION" and "ACTIVE PROJECTS".

### Step 4 — Confirm to user
"Session saved. [2-line summary]. See you next time!"

## PROHIBITED
Ending without saving state.
