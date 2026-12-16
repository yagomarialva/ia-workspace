#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CODEX_SKILLS_DIR="${HOME}/.agents/skills"

echo "==> Instalando skills em ${CODEX_SKILLS_DIR}..."
mkdir -p "${CODEX_SKILLS_DIR}"

for skill_dir in "${REPO_DIR}/skills"/*/; do
  skill_name="$(basename "${skill_dir}")"
  rm -rf "${CODEX_SKILLS_DIR}/${skill_name}"
  cp -R "${skill_dir}" "${CODEX_SKILLS_DIR}/${skill_name}"
done

echo "==> $(ls -1 "${CODEX_SKILLS_DIR}" | wc -l | tr -d ' ') skills copiadas para ${CODEX_SKILLS_DIR}"
echo ""
echo "==> Próximos passos no PC do trabalho (Codex):"
echo "1. (Opcional) Instale os MCP servers globais:"
echo "   npm install -g context-mode"
echo "   uv tool install graphifyy   # ou pipx install graphifyy"
echo "2. Adicione o conteúdo de codex/config.toml ao seu ~/.codex/config.toml"
echo "3. Em qualquer projeto novo, copie o template de workflow:"
echo "   cp -R \"${REPO_DIR}/workflow-template/\"{AGENTS.md,.agents} /caminho/do/projeto/"
