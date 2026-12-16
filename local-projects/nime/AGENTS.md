# NIME — Project Rules & Agent Guide

## Project Overview
- **Title**: NIME (Visual Novel em Ren'Py 8.x + adaptação/roteiro Light Novel).
- **Setting & Canon**: Faculdade Solária (`prompt_livro_nime.md`, `PROMPTS_PERSONAGENS.md`, `PROMPTS_VOZES_PERSONAGENS.md`, `PROMPTS_CENARIOS.md`, `PROMPTS_CENAS_ESPECIAIS.md`).
- **Structure**:
  - `game/capitulos/`: Capítulos principais e rotas (`capitulo1.rpy`–`capitulo15_*.rpy`, `intro.rpy`, `final.rpy`, `creditos.rpy`, `fim_jogo.rpy`).
  - `game/eventos/`: Eventos por capítulo (`capitulo_1/`–`capitulo_9/`).
  - `game/cenas/`: Cenas avulsas (`parque.rpy`, `shopping.rpy`, etc.).
  - `game/tl/english/`: Traduções em inglês e guias (`TRADUCAO_GUIA_utf8.md`, `COMO_APLICAR_TRADUCAO.md`, `ESTRUTURA_TRADUCAO_CORRETA.md`, `parse_and_translate.py`).
  - `game/`: Sistemas (`script.rpy`, `personagens.rpy`, `scenarios.rpy`, `hud.rpy`, `celular.rpy`, `inventory.rpy`, `minigames.rpy`, `minigames_cap10.rpy`, `minigames_cap11.rpy`, `language_config.rpy`, `simple_language_config.rpy`, `language_menu.rpy`, `music.rpy`, `gui.rpy`, `options.rpy`).
  - Root diagnostics: `errors.txt`, `traceback.txt`, `log.txt` (~296 KB — never read whole file at once).

## Subagent Routing (`.agents/agents/`)
- **`renpy-developer`**: Correção de erros (`errors.txt`, `traceback.txt`), código Ren'Py 8.x / Python 3, screens, ATL, saves/rollback, minigames e auditoria de `game/tl/english/`.
- **`game-tester`**: QA e análise de gameplay (fluxo de rotas, soft-locks, balanceamento de afinidade/energia, minigames, UI, saves/rollback e experiência bilíngue), usando `.agents/skills/renpy-game-testing/SKILL.md`.
- **`renpy-e2e-runner`**: Automação End-to-End (E2E) em janela real estilo Cypress via `renpy.sh . test` e `game/e2e_tests.rpy`, usando `.agents/skills/renpy-e2e-testing/SKILL.md`.
- **`light-novel-creator`**: Criação/adaptação de capítulos, cenas e escaletas de Light Novel ou roteiros narrativos alinhados ao cânone de NIME.
- **`light-novel-reviewer`**: Revisão crítica em 3 passagens (Estrutura/Ritmo, Continuidade/Cânone, Show Don't Tell/Voz) sem sobrescrever rascunhos sem permissão.

## Newly Installed PC Tools & Global Skills
Aproveite as ferramentas e skills globais instaladas em `~/.gemini/config/`:
- **`graphify` (Skill + MCP)**: Este projeto tem 180+ arquivos `.rpy` e `.md`. Se `graphify-out/graph.json` existir, consulte o grafo antes de buscas amplas; se precisar mapear dependências entre capítulos, labels, eventos e documentos de lore, sugira ou construa o grafo com `/graphify`.
- **`context-mode` (MCP)**: Use para processar saídas grandes (ex.: `log.txt`, diffs extensos, varreduras em `game/tl/`) sem poluir a janela de contexto.
- **Skills globais aplicáveis**:
  - `using-agent-skills` & `context-engineering`: Carregue apenas os trechos relevantes (`rg -n` + `read_file` com `StartLine`/`EndLine`).
  - `debugging-and-error-recovery`: Comece pelos logs (`errors.txt`, `traceback.txt`), isole a causa raiz e verifique após corrigir.
  - `incremental-implementation` & `code-review-and-quality`: Faça mudanças cirúrgicas, sem refatorações não solicitadas.
  - `doubt-driven-development`: Questione suposições em mudanças de estado/save, traduções ou continuidade narrativa.
  - `git-workflow-and-versioning`: Há dezenas de arquivos modificados e não rastreados no repo; nunca reverta ou descarte mudanças existentes sem pedir.

## Verification & Quality Bar
- Sempre verifique se há `renpy` CLI no ambiente; se não houver, execute verificações estáticas (sintaxe Python, indentação `.rpy`, alvos de `jump`/`call`, paridade de tags `[variavel]` em `game/tl/english/`).
- Nunca declare uma correção como testada em runtime se o jogo/lint não foi executado de fato.
