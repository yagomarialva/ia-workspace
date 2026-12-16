---
name: renpy-game-testing
description: >-
  Use this skill when performing QA, playtest analysis, balance audits,
  minigame verification, route reachability checks, or soft-lock detection
  in Ren'Py 8.x projects (specifically NIME).
---

# Ren'Py Gameplay QA & Testing Runbook

Procedimento estruturado para o agente `game-tester` auditar a jogabilidade completa de um projeto Ren'Py 8.x.

## 1. Triagem Inicial & Compilação (`lint`)
1. Verifique `errors.txt` e `traceback.txt` na raiz; cheque apenas o final de `log.txt` (`tail -n 60 log.txt`).
2. Se o SDK existir (ex.: `/Volumes/320GB/Documents/renpy-8.4.1-sdk/renpy.sh`), execute:
   ```bash
   /Volumes/320GB/Documents/renpy-8.4.1-sdk/renpy.sh . lint
   ```
3. Classifique avisos reais de código (`game/` fora de `tl/`) separando-os de arquivos legados em `game/tl/`.

## 2. Auditoria de Fluxo de Gameplay & Soft-Locks
Verifique via `grep -rn` e scripts Python curtos:
- **Grafo de capítulos**: `start` -> `intro` -> `capitulo1`..`capitulo15_*` -> `creditos_finais`. Nenhum capítulo pode terminar sem `jump`, `call` ou `return` válido.
- **Menus condicionais**: todo `menu:` com opções condicionadas (`if ...:`) deve ter ao menos uma opção sempre disponível ou fallback, evitando menu vazio (que trava o jogo).
- **Loops de mapa/dia**: confira se contadores (`dia_atual`, flags de evento) avançam em todos os caminhos para não prender o jogador em loop infinito.

## 3. Auditoria de Balanceamento (Afinidade, Energia, Dinheiro)
- Mapeie onde `add_affinity_points(...)` e `end_of_chapter_validation(...)` definem metas ou limiares de rota (`ruina`, `amizade`, `romance`, `harem`).
- Confirme que os ganhos disponíveis até o capítulo de corte são matematicamente suficientes para atingir cada rota.
- Verifique se custos de `energy` / `money` nos minigames e eventos têm recuperação acessível.

## 4. Auditoria de Minigames, Celular & Screens Interativas
Para cada screen em `minigames*.rpy`, `celular.rpy`, `inventory.rpy`, `hud.rpy`:
- [ ] Estado mutável usa `default` (ou `SetScreenVariable`), nunca `define` ou `init python`.
- [ ] Nenhuma função com efeito colateral é chamada diretamente no corpo de renderização (ex.: dentro de `If(...)` no layout da screen sem `Function(...)` em `action` ou `timer`).
- [ ] Timers têm condição de parada (`repeat True` + `Return(False)` quando `time_left <= 0`).
- [ ] O retorno (`_return`) é tratado tanto para vitória quanto para derrota.

## 5. Formato do Relatório de QA
Organize os achados por severidade:
- **`[Blocker]`**: Crash, exceção ou soft-lock que impede avançar ou concluir uma rota.
- **`[Crítico]`**: Bug de lógica/minigame, save corrompido ou rota inalcançável por balanceamento.
- **`[Médio]`**: Bug visual/UI, tradução faltando em tela ativa, inconsistência de estado menor.
- **`[Polimento]`**: Melhoria de UX, feedback ao jogador ou ritmo de gameplay.

Sempre informe exatamente o que foi verificado via `lint`/análise estática versus o que depende de execução interativa no Ren'Py Launcher.
