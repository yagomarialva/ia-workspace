---
name: renpy-debug-and-l10n
description: >-
  Use this skill when debugging Ren'Py errors (traceback.txt, errors.txt, log.txt),
  running script checks (lint), testing save compatibility, or auditing/fixing
  Ren'Py translation blocks (translate).
---

# Ren'Py Debugging, Lint & Localization

Runbook para diagnosticar erros, validar scripts e manter traduções seguras em Ren'Py 8.x.

## 1. Triagem de Logs Locais
Antes de propor correções, inspecione os arquivos de diagnóstico na raiz do projeto (quando existirem):
1. `traceback.txt`: leia a exceção e o frame mais recente apontando para `.rpy` / `.py` do jogo.
2. `errors.txt`: verifique erros de sintaxe, indentação ou parser do Ren'Py.
3. `log.txt`: arquivo frequentemente grande (~300 KB). Use `tail -n 80 log.txt`, `rg -n` ou `context-mode` para checar versão do Ren'Py, plataforma, carregamento de módulos e avisos de runtime sem ler o arquivo inteiro.

## 2. Uso Correto do `lint` e Seus Pontos Cegos
O `lint` (`Check Script`) detecta:
- Alvos quebrados de `jump` / `call`.
- Erros de sintaxe, arquivos de imagem/áudio ausentes e definições duplicadas.

**Fallback quando o CLI/SDK do Ren'Py não está no PATH:**
Execute verificações estáticas via Python/shell antes de concluir:
- Checagem de sintaxe Python (`python3 -m py_compile` em arquivos `.py` como `parse_and_translate.py`).
- Varredura de indentação e blocos órfãos (`if`/`elif`/`else` após linhas não-bloco) nos `.rpy` alterados.
- Validação cruzada de alvos `jump` / `call` contra `label <nome>:` existentes com `rg -n`.
- Checagem de paridade de tags `[variavel]` entre `game/` e `game/tl/`.
*(Deixe explícito ao usuário quando apenas checagens estáticas foram rodadas em vez do `lint`/runtime oficial do Ren'Py.)*

**O que o `lint` NÃO detecta (verifique manualmente):**
1. Mutação acidental de variáveis `define` ou `init python` (que quebram rollback/save).
2. `NameError` ao carregar **saves antigos** quando variáveis foram inicializadas via `$ var = ...` em vez de `default`.
3. Incompatibilidade de `pickle` ao renomear/remover classes Python salvas.
4. Tags de interpolação (`[player_name]`) divergentes entre o script base e blocos `translate`.

## 3. Segurança em Traduções (`translate`)
- **Interpolação idêntica**: Toda tag `[nome_var]` no texto original deve existir exatamente igual na tradução, evitando `KeyError` em runtime.
- **Zero lógica de estado**: Blocos `translate <idioma>` devem conter apenas texto, voz e propriedades visuais. Nunca modifique variáveis de gameplay dentro de `translate`.

## 4. Checklist Pós-Correção
- [ ] `errors.txt` / `traceback.txt` analisados e causa raiz confirmada.
- [ ] `lint` executado sem novos erros (quando o SDK/CLI estiver disponível).
- [ ] Variáveis de interpolação `[...]` conferidas em todas as traduções afetadas.
- [ ] Teste de regressão com save antigo planejado ou executado após mudanças de estado/classe.
