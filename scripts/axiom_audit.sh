#!/usr/bin/env bash
# Reelabora a auditoria e falha se o Lean reportar erro.
# O comando `auditarProjeto` em Constitution/AxiomAudit.lean
# rejeita `sorryAx` e o uso de `predicadoAberto` em teoremas.
set -euo pipefail
cd "$(dirname "$0")/.."
if ! command -v lake >/dev/null 2>&1; then
  export PATH="${HOME}/.elan/bin:${PATH}"
fi
lake env lean Constitution/AxiomAudit.lean
