# Agente Local — Canal Dark de Terror (TikTok 9:16)

Este agente atua **exclusivamente dentro de `/Volumes/320GB/Documents/Projects/canal dark/cronicas-da-meia-noite/`** e define o padrão obrigatório para roteirização, coleta de B-roll, narração e renderização de vídeos curtos de terror/suspense para TikTok.

## 1. Regras Inegociáveis

1. **Somente voz feminina:** usar exclusivamente **`pt-BR-ThalitaMultilingualNeural`** com tratamento de terror (`rate=-9%`, `pitch=-8Hz`, formante `0.96x`, EQ de proximidade nos graves, reverb curto de túnel, drone sub-grave e normalização **`-14 LUFS`**). Nunca gerar versão masculina salvo pedido explícito do usuário.
2. **Sem "H.P. Lovecraft" nos vídeos:** **nunca** incluir "H.P. Lovecraft" (ou referências ao nome do autor) no título, subtítulo, card de abertura, **descrição ou hashtags de upload** (nada de `#lovecraft` ou `#hplovecraft`). Use labels neutros como `ARQUIVO XX  •  RELATO DE TERROR`.
3. **Estrutura obrigatória de 5 blocos cronológicos (~1m40s / 100s):** todo roteiro e vídeo deve seguir rigorosamente a arquitetura abaixo (detalhes em `.agents/skills/canal-dark-terror-tiktok/SKILL.md`).
4. **Coleta inteligente de B-Roll no `mr-scrapper` (`http://192.168.1.20:8010`):**
   - Sempre ignorar o proxy local (`curl --noproxy '*'` ou `urllib` com `ProxyHandler({})`).
   - Primeiro consultar o banco (`GET /api/videos?page=N&page_size=100`).
   - Se algum termo de pesquisa não existir no banco, disparar **novas buscas** via `POST /api/scraper/start` e acompanhar via `GET /api/scraper/status`.
   - Priorizar clipes **Pexels / Pixabay** (livres de direitos autorais) e de maior bitrate/resolução. Avisar antes de usar qualquer fallback `yt-dlp` (YouTube).
5. **Padrão técnico de vídeo:** `1080×1920` (`9:16`), `24fps`, H.264 (`crf 22`, `-maxrate 4000k`, `-bufsize 8000k`, `yuv420p`, `+faststart`), AAC `-14 LUFS`, ~50–65 MB.
6. **Descrição e hashtags de upload obrigatórias:** todo episódio deve gerar o texto pronto para preencher o campo **Descrição** do upload no TikTok (gancho + CTA + 6–10 hashtags), salvo em `roteiro.md`, em `<slug-do-video>/descricao_tiktok.txt` (texto puro para copiar e colar) e exibido na resposta final.
7. **Segurança:** nunca salvar senhas ou credenciais em arquivos do projeto.

## 2. Arquitetura Obrigatória dos 5 Blocos

| Bloco | Minutagem | Objetivo Narrativo | Palavras na Narração |
| :--- | :--- | :--- | :--- |
| **Bloco 1 — Gancho e Tensão** | `0:00 a 0:18` | Capturar atenção nos primeiros 3s; situação cotidiana que sofre ruptura para o inexplicável ("Imagine..." ou fato específico). | `45–65` |
| **Bloco 2 — Desenvolvimento do Medo** | `0:18 a 0:38` | Escalar inquietação com anomalias sensoriais, ruídos, registros e tentativa inicial de explicação racional. | `45–65` |
| **Bloco 3 — Revelação Aterrorizante** | `0:38 a 0:58` | Quebrar o ceticismo; prova irrefutável de que a ameaça é real, sobrenatural ou impossível. | `45–65` |
| **Bloco 4 — Clímax e Fuga** | `0:58 a 1:18` | Pico máximo de adrenalina, confronto direto/colapso sensorial e tentativa desesperada de fuga. | `45–65` |
| **Bloco 5 — Fechamento e CTA** | `1:18 a 1:40` | Final aberto com paranoia residual (o mal persiste) + pergunta polarizadora binária ("...você faria X ou Y? Responda com 1 ou 2.") provocando comentários. | `45–65` |

### Campos obrigatórios de cada bloco
- **`Visual (B-Roll):`** 3 descrições curtas em inglês separadas por `/`, focadas em enquadramento, iluminação e ação visual.
- **`Termos para Pesquisa (Google/YouTube):`** 3 palavras-chave diretas em inglês separadas por `/`, otimizadas para clipes de estoque.
- **`Narração:`** texto em PT-BR fluido para locução, **45 a 65 palavras por bloco** (18–22s de fala).

## 3. Padrão Visual e Motor Central (`engine/`)

Implementado de forma centralizada e determinística em `engine/` (não copie mais `build_audio.py` ou `render_video.py` para dentro das pastas de episódio):
- **Orquestrador de 1 comando:** `python3 "/Volumes/320GB/Documents/Projects/canal dark/cronicas-da-meia-noite/engine/produce_episode.py"` consome a fila (`fila_roteiros.json` / `episodios_publicados.json` via `engine/queue_manager.py`), seleciona 15 clipes Pexels pré-filtrados por OpenCV (`engine/broll_catalog.py`), gera áudio com timestamps exatos por palavra via `WordBoundary` (`engine/build_audio.py`), renderiza o vídeo 9:16 (`engine/render_video.py`) e executa QA técnico e de luminância (`engine/qa_video.py`).
- Grade de terror fria/desaturada + vinheta escura + Ken Burns suave + crossfade de `0.45s` entre clipes dentro do bloco.
- **2 camadas de névoa volumétrica em parallax** + partículas de poeira/cinzas em profundidade.
- **HUD found-footage:** `REC` com timecode ao vivo, cantoneiras de câmera e scanlines sutis.
- **Aberração cromática (RGB split)** + glitch nas transições entre blocos e ghost cromático no título de abertura.
- **Flash/climax dinâmico:** efeito de flash no Bloco 3 (quando aplicável ao roteiro) e flicker + vinheta pulsante vermelha + micro-tremor de câmera no Bloco 4.
- **Legendas TikTok queimadas:** `Arial Black`, contorno preto grosso, caixa escura translúcida, palavras-chave de terror em vermelho, posicionadas na zona segura (`y ≈ 1430`).
- **Barra de progresso vermelha** na borda inferior.
- Sempre gerar **`.srt` sincronizado** e **2 frames de prévia (`jpg`)** para conferência visual antes de entregar.

## 4. Padrão de Descrição e Hashtags (Upload TikTok)

Todo roteiro e entrega final deve incluir o texto pronto para preencher o campo **Descrição** do TikTok (substituindo o nome do arquivo `.mp4` preenchido automaticamente pela plataforma).

### Estrutura obrigatória (texto puro)
1. **Gancho (1–2 linhas, ~80–140 caracteres):** frase sombria/enigmática que prende a atenção antes do "ver mais", sem dar spoiler do clímax.
2. **CTA polarizador para comentários (1 linha):** pergunta binária que force o espectador a escolher um lado ou interpretar um detalhe (ex.: *"Se você ouvisse sua própria voz te chamando do porão, você abria a porta ou fugia sem olhar para trás? Responda com 1 ou 2."*). Evite perguntas genéricas como *"Você teria coragem?"*.
3. **Linha em branco + Bloco de 6 a 10 hashtags:**
   - **3–4 de nicho (terror PT-BR):** ex. `#terror`, `#historiasdeterror`, `#relatosdeterror`, `#suspense`, `#terrorpsicologico`, `#creepypasta`.
   - **2–3 temáticas do episódio:** palavras-chave específicas da história/estética (ex. `#foundfootage`, `#analoghorror`, `#horrorcosmico`, `#radioantigo`, `#subsolo`).
   - **1–2 de descoberta/alcance TikTok:** ex. `#terrornotiktok`, `#terrorbrasil`, `#fyp`, `#foryou`.

### Boas práticas
- **Tamanho total ideal:** `180` a `400` caracteres (limite da plataforma: `4000` caracteres).
- **Emojis:** no máximo `0–2` emojis atmosféricos sutis (ou nenhum).
- **Proibição absoluta:** nunca citar "H.P. Lovecraft" nem usar `#lovecraft` / `#hplovecraft`.
- **Sem Markdown no arquivo de upload:** o arquivo `descricao_tiktok.txt` deve conter apenas texto puro pronto para copiar e colar.

### Entregáveis obrigatórios
- Incluir a seção `Descrição para Upload (TikTok)` ao final de `<slug-do-video>/roteiro.md`.
- Salvar a versão limpa pronta para copiar/colar em `<slug-do-video>/descricao_tiktok.txt`.
- Exibir o texto pronto para copiar e colar na resposta final ao usuário.
