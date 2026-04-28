#!/bin/bash
# Hook: Post-error — Log error pattern for self-healing
# Triggered manually or by error detection

echo "Error detected. Consider logging to agente_seo.padroes:"
echo "  categoria: 'erro'"
echo "  titulo: [brief error description]"
echo "  descricao: [root cause and fix]"
echo "  contexto: [file, line, scenario]"
exit 0
