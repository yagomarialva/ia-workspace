# AGENTS.md

## Project
<Descreva em 2-3 linhas: o que este projeto faz, stack (ex: Angular + Go / Python + Docker), e como subir localmente.>

## Commands (agentes podem rodar sem pedir permissão)
- status/config Docker: `docker compose config`
- build/typecheck (ajuste para sua stack): `npm run build` / `npx tsc --noEmit` / `go build ./...`
- testes/sanidade (ajuste para sua stack): `npm test` / `pytest` / `python3 -m py_compile`

## Ownership
- `frontend/` -> apenas UI, estilos e componentes
- `backend/` -> apenas API, regras de negócio e banco
- `docker-compose.yml` e `.env*` -> não alterar sem aprovação explícita

## Done means
- Comandos de build/teste acima passaram (colar as últimas 15 linhas da saída)
- Toda afirmação de alteração cita o caminho relativo e o número da linha
- O que não foi testado deve ser marcado explicitamente como "não verificado"

## Never
- Nunca tocar, ler ou commitar `.env*`, chaves ou senhas
- Nunca fazer `push` ou `deploy` sem pedido explícito
- Nunca alterar arquivos fora das pastas permitidas no escopo da tarefa
- Nunca afrouxar ou apagar testes para fazer passar
- Nunca inventar métricas ou resultados: se não mediu, escreva "não medido"
