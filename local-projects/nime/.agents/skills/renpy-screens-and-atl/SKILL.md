---
name: renpy-screens-and-atl
description: >-
  Use this skill when building, refactoring, or animating UI in Ren'Py 8.x using
  Screen Language (modular components with use, Actions, SensitiveIf) and ATL
  (Animation and Transformation Language).
---

# Ren'Py Screen Language & ATL

Procedimentos para criar interfaces modulares e animações limpas em Ren'Py 8.x.

## 1. Screen Language Modular
Evite telas monolíticas. Extraia subcomponentes reutilizáveis usando `use` com parâmetros:

```renpy
screen inventory_screen():
    frame:
        xalign 0.5 yalign 0.5
        vbox:
            text "Inventário" style "title_text"
            use item_grid(items=player_inventory_list)

screen item_grid(items):
    grid 4 3:
        spacing 10
        for item in items:
            textbutton "[item.name]":
                action [Function(item.use), SensitiveIf(item.can_use())]
```

### Regras de Ouro para Screens
- **Camada de View apenas**: Screens devem ler estado e disparar `Action`s (`Function`, `SetVariable`, `Show`, `Hide`, `Call`, `Return`, `SensitiveIf`). Não coloque cálculos complexos dentro da árvore de UI.
- **Atualizações dinâmicas**: Se código Python em background alterar dados exibidos por uma screen aberta, garanta reavaliação via ações do Ren'Py ou `renpy.restart_interaction()` / `Notify(...)`.

## 2. ATL (Animation & Transformation Language)
Declare transforms reutilizáveis em um arquivo dedicado (ex: `definitions/transforms.rpy`) em vez de repetir blocos longos dentro de scripts ou screens:

```renpy
transform pan_in_center(t=0.5):
    alpha 0.0
    zoom 0.9
    easein t alpha 1.0 zoom 1.0

transform floating_icon:
    parallel:
        easein 1.5 yoffset -15
        easeout 1.5 yoffset 15
        repeat
    parallel:
        alpha 0.8
        easein 1.5 alpha 1.0
        easeout 1.5 alpha 0.8
        repeat
```

Uso em script e screen:
- Script: `show personagem feliz at pan_in_center(1.0)`
- Screen: `at floating_icon` dentro de `imagebutton` ou `add`.

## 3. Checklist de Verificação
- [ ] Subcomponentes repetidos foram extraídos com `use`.
- [ ] Botões condicionais usam `SensitiveIf(...)` em vez de lógica imperativa frágil.
- [ ] Transforms ATL reutilizáveis estão centralizados e parametrizados.
