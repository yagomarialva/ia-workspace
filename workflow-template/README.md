# Template de Workflow (Antigravity + Gemini)

Copie este template para a raiz de qualquer projeto seu (ex: `minerva`, `new-ares`, `bots`):

```bash
cp -R /Users/yagobentes/.gemini/antigravity/scratch/workflow-template/{AGENTS.md,.agents} /caminho/do/seu/projeto/
```

## O que vem aqui dentro
- `AGENTS.md` — Manual curto do projeto (stack, comandos de teste/build, pastas permitidas e regras).
- `.agents/agents/verifier.md` — Agente revisor *read-only* (`@verifier`) que confere arquivos e roda os comandos antes de aprovar.
- `.agents/hooks.json` + `.agents/hooks/no_done_while_red.py` — Trava automática que impede o agente de finalizar enquanto `npm test` ou `pytest` estiver falhando (máx. 3 tentativas).

## Como usar no dia a dia
1. Edite os 3 campos com `<...>` e os comandos no `AGENTS.md` do projeto.
2. Para tarefas médias/grandes, selecione o modo **Orchestrator** no seletor de modelos.
3. Peça `/plan` antes de editar, e chame `@verifier` ao final para conferir.
4. No fim da sessão, rode `/learn` para salvar lições aprendidas.
