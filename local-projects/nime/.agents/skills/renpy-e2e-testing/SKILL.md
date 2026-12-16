---
name: renpy-e2e-testing
description: >-
  Use this skill when writing or running Cypress-style End-to-End (E2E)
  windowed tests in Ren'Py 8.x using native `testcase` scripts (`renpy.sh . test`).
---

# Ren'Py Windowed E2E Testing (Cypress-Style)

Guia prático para criar e rodar testes E2E automatizados em janela real no Ren'Py 8.4.1+.

## 1. Isolamento de Saves (Sempre Primeira Vez)
- Todo teste E2E **deve** rodar com `--savedir /tmp/nime_e2e_savedir` limpo antes da execução (já configurado em `e2e_sandbox/run_e2e.sh`) e chamar `_e2e_reset_clean_first_play()` no início do `testcase` para zerar `persistent`, `played_chapters`, `player_stats`, `points_*`, `status_*` e `shared_memories`.

## 2. Estrutura dos Testes (`game/e2e_tests.rpy`)
No Ren'Py 8.x, blocos `testcase <nome>:` ficam dormentes no jogo normal e só executam quando chamados via CLI:
```bash
/Volumes/320GB/Documents/renpy-8.4.1-sdk/renpy.sh /Volumes/320GB/Documents/Projects/nime/nime test <nome_do_testcase>
```

### Primitivas Principais (`renpy.test`)
- `click "Texto do Botão"` — clica em botões/escolhas visíveis na tela (ou `click pos (x, y)` / `click "Texto" always`).
- `type "texto\n"` — digita texto e pressiona Enter.
- `pause 0.2` — aguarda animações/transições.
- `label <nome_label>` — aguarda ou verifica chegada a uma label.
- `assert <expressao_python>` — falha o teste se a expressão for `False`.
- `until <condicao>` — repete o bloco até a condição ser verdadeira (ex.: avançar diálogos até aparecer um menu/screen).

## 2. Cobertura Obrigatória
1. **Smoke & Idioma (`e2e_smoke_english`)**:
   - Abre o jogo, troca idioma para `english`, inicia partida, passa por `intro`, `capitulo1` e `end_of_chapter_validation("capitulo2")`, validando que `chapter_results` e o `jump` seguinte não dão `NameError`.
2. **Mapa & Energia (`e2e_map_and_rest`)**:
   - Testa `mapa_modal` com `energy < 10`, clica em `"Descansar / Avançar Período"` / `"Rest / Advance Period"` e valida que não há soft-lock.
3. **Todas as Rotas & Finais (`e2e_all_routes`)**:
   - Valida transições de `capitulo10`–`capitulo15` para todas as 7 rotas (`nicole`, `katia`, `larissa`, `huey`, `samantha`, `camille`, `harem`) e status (`ruina`, `amizade`, `romance`, `none` fallback).

## 3. Verificação Pós-Execução
- Confira o exit code do comando `renpy.sh ... test ...`.
- Inspecione `traceback.txt` caso o teste falhe em runtime.
- Reporte exatamente os testcases executados, tempo e eventuais falhas observadas.
