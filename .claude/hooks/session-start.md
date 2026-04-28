# HOOK: Session Start
Execute at the beginning of every session.

## MANDATORY SEQUENCE

### Step 1 — Load memory from Supabase
Query schema agente_seo:
```sql
SELECT cliente, nome, status, proximo_passo, atualizado_em
FROM agente_seo.projetos
WHERE status != 'arquivado'
ORDER BY atualizado_em DESC
LIMIT 10;

SELECT resumo, tarefas_pendentes, created_at
FROM agente_seo.sessoes
ORDER BY created_at DESC
LIMIT 1;
```

#### Supabase Offline Fallback
If unavailable:
- Log warning: "Supabase offline — working from local state"
- Continue with local MEMORY.md
- Flag for sync when back

### Step 2 — Load local MEMORY.md
Read MEMORY.md at project root.

### Step 3 — Consult patterns
Query agente_seo.padroes where categoria = 'erro' and projeto ativo.

### Step 4 — Ask user
"Which client and project are we working on today?"

### Step 5 — Confirm context
- Active project
- Last known state
- Pending next step
