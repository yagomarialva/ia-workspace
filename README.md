# ia-workspace

Repositório com os **agentes, workflows, hooks, MCP servers e skills de IA** instalados no meu ambiente (Antigravity), organizados para versionamento e reutilização no PC do trabalho com **OpenAI Codex**.

---

## Estrutura do Repositório

```text
ia-workspace/
├── README.md
├── workflow-template/          # Template copiável para a raiz de qualquer projeto
│   ├── AGENTS.md               # Regras, comandos, ownership e critérios de "Done"
│   ├── README.md               # Guia rápido do template
│   └── .agents/
│       ├── agents/
│       │   └── verifier.md     # Agente revisor read-only (@verifier)
│       ├── hooks.json          # Configuração de hook automático (Antigravity)
│       └── hooks/
│           └── no_done_while_red.py  # Bloqueia finalização se testes falharem
├── skills/                     # 33 skills globais no padrão SKILL.md (compatível com Codex)
├── local-projects/             # Agentes, skills e AGENTS.md locais de projetos específicos
│   ├── nime/                   # 5 agentes + 7 skills (Ren'Py 8.x & Light Novel)
│   ├── apps-ipad-mini/         # 2 skills (iOS legado & sincronização Homelab)
│   └── canal-dark/             # 1 skill (roteiro, B-roll, narração e render TikTok 9:16)
├── mcp/
│   └── mcp_config.antigravity.json   # Referência dos MCP servers instalados
└── codex/
    ├── config.toml             # Configuração dos MCP servers para ~/.codex/config.toml
    └── install-codex.sh        # Script para instalar as skills no Codex (~/.agents/skills)
```

---

## 1. Template de Workflow (`workflow-template/`)

Conjunto base para padronizar como agentes de IA trabalham em qualquer repositório:

| Arquivo | O que faz | Onde usar |
| :--- | :--- | :--- |
| `AGENTS.md` | Define stack, comandos de build/teste permitidos, ownership de pastas, critérios de *Done* e regras *Never* (ex: nunca tocar `.env*`, nunca inventar métricas). | **Antigravity e Codex** (ambos leem `AGENTS.md` na raiz do projeto). |
| `.agents/agents/verifier.md` | Agente revisor **somente leitura** (`@verifier`) que confere escopo, valida caminhos/linhas citados e re-executa os comandos de teste/build antes de aprovar (`[accepted]` / `[rejected]`). | **Antigravity** (como subagente `@verifier`) e **Codex** (pode ser invocado como referência de checklist/revisão). |
| `.agents/hooks.json` + `no_done_while_red.py` | Hook de `Stop` que detecta `package.json` (`npm test`) ou `pytest.ini`/`pyproject.toml` (`pytest -q`) e impede o agente de encerrar enquanto os testes estiverem falhando (máx. 3 tentativas). | **Antigravity** (execução automática via `hooks.json`). No Codex, use como comando de verificação no `AGENTS.md`. |

---

## 2. MCP Servers Instalados (`mcp/`)

Configurados globalmente em `mcp_config.json`:

| MCP Server | Pacote / Versão | Para que serve |
| :--- | :--- | :--- |
| **context-mode** | `context-mode@2.2.11` (npm) | Reduz consumo da janela de contexto executando comandos/lotes em sandbox e indexando/buscando saídas grandes (`ctx_execute`, `ctx_batch`, `ctx_index`, `ctx_search`). |
| **graphify** | `graphifyy v0.9.129` (`uv tool` / `graphify-mcp`) | Gera e consulta um grafo de conhecimento persistente do codebase (`graphify-out/`) com *god nodes*, detecção de comunidades e mapeamento de dependências antes de sair lendo arquivos soltos. |

---

## 3. Skills Instaladas (`skills/`)

Todas as **33 skills** abaixo seguem o padrão aberto `SKILL.md` (frontmatter YAML + instruções), funcionando tanto no Antigravity quanto no **Codex CLI**.

### Descoberta, Planejamento & Especificação
| Skill | Quando utilizar |
| :--- | :--- |
| `using-agent-skills` | Meta-skill que ajuda a descobrir qual skill aplicar em cada fase do desenvolvimento. |
| `interview-me` | Entrevista estruturada para clarificar requisitos antes de começar um projeto ou feature. |
| `idea-refine` | Refinar ideias vagas gerando variantes e testando premissas antes de fechar um plano. |
| `spec-driven-development` | Criar especificações técnicas claras antes de escrever código. |
| `constraint-driven-development` | Definir barra de qualidade em `CONSTRAINTS.md` (cobertura, lint, performance) e impedir que o agente afrouxe regras. |
| `planning-and-task-breakdown` | Quebrar uma spec em tarefas ordenadas e implementáveis. |
| `deep-research` | Pesquisa profunda multi-ângulo / comparações técnicas complexas. |
| `context-engineering` | Otimizar arquivos de regras e contexto quando a qualidade do agente cai ou ao iniciar sessões. |
| `source-driven-development` | Garantir que decisões de implementação sigam a documentação oficial atualizada. |

### Implementação, Arquitetura & UI
| Skill | Quando utilizar |
| :--- | :--- |
| `incremental-implementation` | Entregar mudanças em fatias pequenas e verificáveis. |
| `frontend-ui-engineering` | Construir interfaces responsivas, acessíveis e com acabamento de produção. |
| `gemini-frontend-design` | Design e construção de sites/web apps completos (layout, tipografia, cor, motion). |
| `api-and-interface-design` | Projetar APIs REST/GraphQL, contratos de tipos e fronteiras entre módulos. |
| `accessibility-engineering` | Auditoria e correção de acessibilidade (WCAG 2.2 AA, axe-core, leitores de tela). |
| `code-simplification` | Refatorar código complexo para maior clareza sem alterar comportamento. |
| `deprecation-and-migration` | Migrações seguras (APIs, bancos de dados, expand/contract sem downtime). |

### Qualidade, Testes, Segurança & Debug
| Skill | Quando utilizar |
| :--- | :--- |
| `test-driven-development` | Fluxo TDD (red-green-refactor) para novas features e correções. |
| `doubt-driven-development` | Verificação rigorosa para código crítico ou desconhecido (alto risco). |
| `debugging-and-error-recovery` | Investigação sistemática de causa raiz quando testes ou builds quebram. |
| `code-review-and-quality` | Revisão de código multi-eixo antes de mergear PRs ou diffs. |
| `browser-testing-with-devtools` | Testes reais no navegador via Chrome DevTools MCP (DOM, console, rede, performance). |
| `security-and-hardening` | Revisão de segurança, secrets, autenticação, sanitização e hardening. |
| `performance-optimization` | Otimização de queries (N+1), Core Web Vitals, bundle e gargalos de backend/frontend. |
| `observability-and-instrumentation` | Logs estruturados, métricas, tracing e alertas para produção. |

### Git, CI/CD, Documentação & Lançamento
| Skill | Quando utilizar |
| :--- | :--- |
| `git-workflow-and-versioning` | Padrões de commits, branches, PRs e versionamento semântico. |
| `ci-cd-and-automation` | Configuração e automação de pipelines de CI/CD e quality gates. |
| `documentation-and-adrs` | Documentação técnica, ADRs (Architecture Decision Records) e detecção de docs defasados. |
| `shipping-and-launch` | Checklist de pré-lançamento, rollout gradual e estratégia de rollback. |

### Grafo de Conhecimento
| Skill | Quando utilizar |
| :--- | :--- |
| `graphify` | Consultar arquitetura, relações entre arquivos e módulos usando `graphify-out/`. |

### Vídeo, Animação & Visual (Criativos / Opcionais)
| Skill | Origem / Uso |
| :--- | :--- |
| `explainer-video` | [doorlessai/explainer-video](https://github.com/doorlessai/explainer-video) — Geração de vídeos explicativos com IA. |
| `GPT-code-video-skills` (`video-code-studio`) | [zhenbai123/GPT-code-video-skills](https://github.com/zhenbai123/GPT-code-video-skills) — Engenharia reversa de vídeos e animações em código. |
| `banana3-25d-parallax` | [maobao-ai/banana3-25d-parallax](https://github.com/maobao-ai/banana3-25d-parallax) — Workflow de vídeo 2.5D parallax. |
| `nano-banana-parallax` | Microsites/storytelling scroll-driven 2.5D parallax com transparência e QA de contraste. |

---

## 4. Agentes e Skills Locais por Projeto (`local-projects/`)

Além das configurações globais, foram encontrados **5 agentes** e **10 skills** instalados localmente dentro de 3 projetos em `/Volumes/320GB/Documents/Projects/`:

### `local-projects/nime/` (Visual Novel Ren'Py 8.x + Light Novel)
- **`AGENTS.md`**: Regras do projeto NIME, roteamento de subagentes e integração com `graphify` / `context-mode`.
- **Agentes (`.agents/agents/`)**:
  - `renpy-developer`: Correção de erros (`errors.txt`, `traceback.txt`), código Ren'Py 8.x / Python 3, screens, ATL, saves/rollback e tradução.
  - `game-tester`: QA e análise de gameplay (fluxo de rotas, soft-locks, balanceamento, minigames, UI).
  - `renpy-e2e-runner`: Automação E2E em janela real via `renpy.sh . test` e `game/e2e_tests.rpy`.
  - `light-novel-creator`: Criação/adaptação de capítulos e cenas alinhados ao cânone de NIME.
  - `light-novel-reviewer`: Revisão crítica em 3 passagens (Estrutura/Ritmo, Continuidade/Cânone, Show Don't Tell/Voz).
- **Skills (`.agents/skills/`)**: `renpy-architecture-and-state`, `renpy-screens-and-atl`, `renpy-debug-and-l10n`, `renpy-game-testing`, `renpy-e2e-testing`, `light-novel-writing`, `light-novel-review`.

### `local-projects/apps-ipad-mini/` (Apps iOS legados + Homelab)
- **`AGENTS.md`**: Mapa de portas e integração dos apps iOS (Hestia, Minerva, Ares, CineVault, MrScrapper) com APIs do Homelab.
- **Skills (`.agents/skills/`)**:
  - `legacy-ios-build`: Build e instalação USB (`ideviceinstaller`) para iOS legado (iPad Mini).
  - `homelab-frontend-sync`: Espelhamento de paleta, tipografia, ícones e formulários OpenAPI com os serviços do Homelab.

### `local-projects/canal-dark/` (Canal Dark de Terror — TikTok 9:16)
- **`AGENTS.md`**: Arquitetura obrigatória de 5 blocos (~1m40s), regras de narração feminina (`pt-BR-ThalitaMultilingualNeural`, `-14 LUFS`), coleta de B-roll no `mr-scrapper` e padrão de renderização `1080×1920`.
- **Skill (`.agents/skills/`)**:
  - `canal-dark-terror-tiktok`: Pipeline completo de roteiro, B-roll, TTS, renderização e descrição/hashtags de upload.

---

## 5. Plugins do Antigravity (Referência)

Além dos itens versionados neste repo, o ambiente local também possui plugins instalados via Marketplace oficial/parceiros do Antigravity (não copiados para cá por serem específicos da plataforma Antigravity):

- **Dev / Web / Cloud / Mobile**: `android-cli-plugin`, `chrome-devtools-plugin`, `firebase`, `figma`, `google-cloud-developer`, `google-developer-knowledge`, `google-antigravity-sdk`, `modern-web-guidance-plugin`, `mobbin`, `wordpress`, `swarm`
- **Google Workspace**: `gcalendar`, `gdocs`, `gdrive`, `gmail`, `gsheets`, `gslides`
- **Ciência**: `chemistry`, `genomics`, `scientific-literature`, `structural-biology`, `science-overview`

---

## 6. Como Reutilizar no PC do Trabalho (OpenAI Codex)

O **Codex CLI** é compatível diretamente com `AGENTS.md`, com o padrão `SKILL.md` e com servidores MCP via TOML.

### Passo 1: Clonar o repositório
```bash
git clone https://github.com/yagomarialva/ia-workspace.git
cd ia-workspace
```

### Passo 2: Instalar todas as skills no Codex
```bash
chmod +x codex/install-codex.sh
./codex/install-codex.sh
```
Isso copia todas as skills de `skills/` para `~/.agents/skills/` (diretório lido nativamente pelo Codex).

### Passo 3: Configurar os MCP Servers no Codex (opcional, recomendado)
Instale os binários globais:
```bash
npm install -g context-mode
uv tool install graphifyy   # ou: pipx install graphifyy
```
E adicione o conteúdo de [`codex/config.toml`](codex/config.toml) ao seu arquivo `~/.codex/config.toml`:
```toml
[mcp_servers.context-mode]
command = "context-mode"
args = ["server"]

[mcp_servers.graphify]
command = "graphify-mcp"
args = []
```

### Passo 4: Aplicar o workflow em qualquer projeto do trabalho
```bash
cp -R workflow-template/{AGENTS.md,.agents} /caminho/do/seu/projeto/
```
Depois, edite os `<...>` no `AGENTS.md` do projeto com a stack e os comandos de teste/build da empresa.

> **Nota sobre o hook `no_done_while_red.py` no Codex:**
> O arquivo `.agents/hooks.json` é disparado automaticamente pelo Antigravity. No Codex, inclua no `AGENTS.md` a instrução para o agente sempre rodar os testes (`npm test` / `pytest`) e validar os 4 critérios de `.agents/agents/verifier.md` antes de concluir qualquer tarefa.
