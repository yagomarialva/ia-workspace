---
name: renpy-architecture-and-state
description: >-
  Use this skill when designing, refactoring, or auditing Ren'Py 8.x project structure,
  Python 3 integration, variable declarations (default vs define vs init python),
  rollback safety, and save-file compatibility.
---

# Ren'Py Architecture & Save-State Safety

Guia prático para estruturar projetos Ren'Py 8.x (Python 3) de forma modular e segura para rollback e saves.

## 1. Estrutura Modular Recomendada
O Ren'Py carrega arquivos `.rpy` em ordem alfabética entre pastas. Separe responsabilidades:
- `00_config/` (`00_settings.rpy`, `01_styles.rpy`): constantes e estilos globais.
- `definitions/` (`characters.rpy`, `images.rpy`, `transforms.rpy`): personagens, sprites/layeredimages e ATL reutilizáveis.
- `python_code/`: lógica Python 3 pura (inventário, minigames, máquinas de estado).
- `screens/`: telas modulares (`hud.rpy`, `inventory_ui.rpy`, etc.).
- `scripts/` ou `capitulos/`: fluxo narrativo separado por capítulos/rotas.

## 2. Regras de Declaração de Variáveis
Escolha corretamente entre `default`, `define` e `init python`:

| Declaração | Quando usar | Salva no Save? | Suporta Rollback? |
| :--- | :--- | :--- | :--- |
| `default` | Todo estado mutável de gameplay (ouro, flags, inventário, afinidade) | Sim | Sim |
| `define` | Constantes, `Character(...)`, configs, assets imutáveis | Não | Não |
| `init python` | Classes, funções auxiliares, constantes de sistema | Não | Não |

### Armadilhas Comuns
- **Nunca** inicialize variáveis de gameplay com `$ var = 0` dentro de `label start:` (quebra ao pular cenas ou carregar saves antigos). Use `default var = 0`.
- **Nunca** faça mutação em objetos criados com `define` (ex: `define lista = []` seguido de `$ lista.append(x)`). As mudanças somem ao recarregar e corrompem o rollback.

## 3. Classes Customizadas e Compatibilidade de Saves
1. Faça classes armazenadas no estado herdarem de `store.object` dentro de `init python`:
   ```renpy
   init python:
       import store

       class Item(store.object):
           def __init__(self, name, value):
               self.name = name
               self.value = value
   ```
2. **Não renomeie nem delete** classes/módulos já serializados em saves publicados sem implementar `__setstate__` ou alias de compatibilidade (caso contrário o `pickle` lança `AttributeError`).
3. Ao adicionar novos atributos em patches, prefira `default nova_var = valor_padrao` para que saves antigos recebam o valor automaticamente.

## 4. Checklist de Verificação
- [ ] Todas as variáveis mutáveis usam `default` (ou `persistent.` para dados entre playthroughs).
- [ ] Nenhuma estrutura em `define` ou `init python` sofre mutação durante o jogo.
- [ ] Lógica pesada está isolada em Python, separada de labels e screens.
