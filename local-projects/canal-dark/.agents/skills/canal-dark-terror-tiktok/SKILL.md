---
name: canal-dark-terror-tiktok
description: >-
  Produz roteiros, descrição/hashtags para upload no TikTok e vídeos verticais
  de terror (TikTok 9:16, ~1m40s) exclusivamente nesta pasta (`canal dark/`),
  usando o motor central determinístico `engine/produce_episode.py` (5 blocos
  cronológicos, voz feminina `pt-BR-ThalitaMultilingualNeural` com
  `WordBoundary`, curadoria OpenCV de B-roll Pexels no `mr-scrapper` e pipeline
  VFX found-footage v2).
---

# Produção de Vídeos — Canal Dark de Terror (TikTok 9:16)

Use esta skill sempre que criar um novo roteiro, produzir o próximo episódio da fila (`fila_roteiros.json`) ou publicar no TikTok dentro de `/Volumes/320GB/Documents/Projects/canal dark/cronicas-da-meia-noite/`.

## 1. Template Obrigatório de Roteiro (5 Blocos • ~1m40s)

```text
Roteiro Estruturado: [Título do Roteiro]

Bloco 1 (Gancho e Tensão - 0:00 a 0:18)
Visual (B-Roll): [cena 1 em inglês] / [cena 2 em inglês] / [cena 3 em inglês]
Termos para Pesquisa (Google/YouTube): [termo 1] / [termo 2] / [termo 3]
Narração: [45–65 palavras em PT-BR com gancho nos primeiros 3s]

Bloco 2 (O Desenvolvimento do Medo - 0:18 a 0:38)
Visual (B-Roll): [cena 1 em inglês] / [cena 2 em inglês] / [cena 3 em inglês]
Termos para Pesquisa (Google/YouTube): [termo 1] / [termo 2] / [termo 3]
Narração: [45–65 palavras escalando sinais estranhos e paranoia]

Bloco 3 (A Revelação Aterrorizante - 0:38 a 0:58)
Visual (B-Roll): [cena 1 em inglês] / [cena 2 em inglês] / [cena 3 em inglês]
Termos para Pesquisa (Google/YouTube): [termo 1] / [termo 2] / [termo 3]
Narração: [45–65 palavras com prova irrefutável do horror]

Bloco 4 (O Clímax e a Fuga - 0:58 a 1:18)
Visual (B-Roll): [cena 1 em inglês] / [cena 2 em inglês] / [cena 3 em inglês]
Termos para Pesquisa (Google/YouTube): [termo 1] / [termo 2] / [termo 3]
Narração: [45–65 palavras de pico de adrenalina e fuga]

Bloco 5 (Fechamento e CTA - 1:18 a 1:40)
Visual (B-Roll): [cena 1 em inglês] / [cena 2 em inglês] / [cena 3 em inglês]
Termos para Pesquisa (Google/YouTube): [termo 1] / [termo 2] / [termo 3]
Narração: [45–65 palavras em final aberto + pergunta polarizadora binária: "...X ou Y? Responda com 1 ou 2."]

Descrição para Upload (TikTok):
[Gancho curto de 1-2 linhas em PT-BR criando curiosidade sem spoiler]
[Pergunta polarizadora binária alinhada ao Bloco 5 terminando com "Responda com 1 ou 2."]

#terror #historiasdeterror #relatosdeterror #suspense #[tema1] #[tema2] #[tema3] #terrornotiktok #fyp
```

### Checklist de roteiro
- **Duração alvo:** ~1m40s (até ~2m15s com pausas dramáticas).
- **Nunca** colocar "H.P. Lovecraft" no título, subtítulo, card de abertura, descrição ou hashtags (nada de `#lovecraft` / `#hplovecraft`).
- **Voz:** somente feminina (`pt-BR-ThalitaMultilingualNeural`).
- **Descrição e Hashtags (TikTok):** `180–400` caracteres, `6` a `10` hashtags (`3–4` nicho terror PT-BR + `2–3` temáticas + `1–2` descoberta), sem spoilers, `0–2` emojis discretos, salva em texto puro em `<slug>/descricao_tiktok.txt`.

## 2. Pipeline Otimizado via Motor Central (`engine/`)

**Nunca copie `build_audio.py` ou `render_video.py` para pastas de episódios.** Todo o processamento determinístico vive em `/Volumes/320GB/Documents/Projects/canal dark/cronicas-da-meia-noite/engine/`:

### Passo 1 — Consultar fila e próximo `ARQUIVO XX`
```bash
python3 "/Volumes/320GB/Documents/Projects/canal dark/cronicas-da-meia-noite/engine/queue_manager.py" next
```
- Retorna o próximo `slug` pendente de `fila_roteiros.json` e o próximo número livre `ARQUIVO XX`.
- Somente se `queue_empty` for `true` (ou se o usuário pedir uma história específica fora da fila), crie `<slug>/roteiro.md` e `<slug>/descricao_tiktok.txt` seguindo o template da Seção 1.

### Passo 2 — Produzir episódio completo em 1 comando (B-Roll + TTS WordBoundary + Render VFX + QA)
```bash
python3 "/Volumes/320GB/Documents/Projects/canal dark/cronicas-da-meia-noite/engine/produce_episode.py" --slug <slug> --arquivo "<ARQUIVO XX>"
```
O comando executa automaticamente:
1. **`engine/roteiro_parser.py`**: faz parse e valida os 5 blocos, contagem de palavras, ausência de *Lovecraft* e sincroniza `descricao_tiktok.txt`.
2. **`engine/broll_catalog.py`**: usa `engine/catalog_index.json` (clipes Pexels do `mr-scrapper` pré-avaliados via OpenCV para descartar cenas claras/diurnas, quadros mortos e slugs fora de tema), pontua semântica + escuridão + bitrate + ineditismo, baixa os 15 `.mp4`, valida com `ffprobe`, grava `broll/manifest.json` e gera **1 único mosaico `broll/contact_sheet.jpg` (`3×5`)**.
   - *(Opcional)* Para importar novos vídeos verticais direto da API oficial do Pexels quando o scraper do `mr-scrapper` falhar: `PEXELS_API_KEY=... python3 "/Volumes/320GB/Documents/Projects/canal dark/cronicas-da-meia-noite/engine/pexels_direct.py" --query "<termo>" --count 5`.
3. **`engine/build_audio.py`**: gera locução feminina `pt-BR-ThalitaMultilingualNeural` (`rate="-9%"`, `pitch="-8Hz"`) capturando eventos nativos **`WordBoundary`** para legendas sincronizadas palavra por palavra, aplica cadeia de terror + drone sub-grave + `loudnorm -14 LUFS` (`audio_feminino_v2/mix_14lufs.m4a`, `timeline_feminino_v2.json` e `captions_feminino_v2.srt`).
4. **`engine/render_video.py`**: normaliza B-roll (`1080×1920 @ 24fps`) e renderiza `tiktok_<slug>_feminino_v2.mp4` abrindo direto no B-Roll em movimento (sem tela preta inicial), com título + `<ARQUIVO XX>  •  RELATO DE TERROR` sobrepostos nos primeiros 2s, névoa parallax, poeira, HUD `REC`, RGB split, pulsos nos Blocos 3 e 4 e legendas queimadas (`y ≈ 1430`).
5. **`engine/qa_video.py`**: valida codecs/resolução/duração via `ffprobe`, verifica luminância em todos os 5 blocos via OpenCV (zero quadros pretos) e extrai `preview_hook.jpg` e `preview_climax.jpg`.

### Passo 3 — Conferência Visual Rápida (3 imagens apenas)
- Inspecione `<slug>/broll/contact_sheet.jpg`, `<slug>/preview_hook.jpg` e `<slug>/preview_climax.jpg` com `read_file`.
- Caso algum slot do mosaico precise de troca manual, rode `produce_episode.py` passando `--override b2_03=<prefixo_id>`.

### Passo 4 — Publicação no TikTok Studio e Registro Atômico
1. Copie o `.mp4` para `<Artifact Directory Path>/browser_sandbox/uploads/tiktok_<slug>.mp4` e use o subagente `browser` (`Model: "flash"`) em `https://www.tiktok.com/tiktokstudio/upload` para enviar o vídeo, digitar o gancho + pergunta e inserir **cada hashtag individualmente** (confirmando `span.mention` ativo antes de clicar em `Post` -> `Post now`).
2. Registre a publicação nos dois arquivos de controle (`episodios_publicados.json` e `fila_roteiros.json`):
```bash
python3 "/Volumes/320GB/Documents/Projects/canal dark/cronicas-da-meia-noite/engine/queue_manager.py" mark-published --slug <slug> --arquivo "<ARQUIVO XX>" --tiktok-url "<url>"
```
