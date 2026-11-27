[English](README.md) | [Português (BR)](README.pt-BR.md) | [Español](README.es.md)

# Live Stats Hub — eFootball PES 2021

Central universal e agnóstica a patches de estatísticas em tempo real para **eFootball PES 2021** (Master Liga e Rumo ao Estrelato).

<p align="center">
  <img src="preview/live_stats_hub_preview.gif" alt="Live Stats Hub Preview" width="768" />
</p>

## Campeonatos e Copas no Menu Inicial da Master Liga

<p align="center">
  <img src="preview/preview-mlhome-carousel.gif" alt="Carrossel de Campeonatos e Copas na Master Liga" width="768" />
</p>

## Sincronização de Histórico Real no Primeiro Save

<p align="center">
  <img src="preview/preview-firstsave.gif" alt="Sincronização de Histórico Real" width="768" />
</p>

## Recursos
- **Carrossel ao Vivo no Menu da Master Liga:** Navegue por todas as ligas, copas e países do mundo direto na tela inicial (`L1/R1` ou `[ / ]` para país, `L2/R2` ou `- / =` para liga/copa, `R3` ou `F6` para estatísticas rápidas).
- **Central Completa (`L3+R3` ou `F7` / `Insert`):** Classificação, Chaveamento de Copas, Artilharia, Assistências, Seleção XI, Elencos, Arquivo Histórico (`Temporada`, `Semana`, `Mês`, `6 Meses`, `Todos`) e Lista de Observação sincronizada com os Favoritos do jogo.
- **Histórico Real & Ex-Clubes:** Sincronização 100% em C++ nativo de jogos, gols, assistências e ex-clubes reais anteriores ao início da Master Liga com escudos HD + filtro em 3 modos (`Completo`, `Só Master Liga`, `Só Carreira Real`).
- **Vaia Dinâmica — Lei do Ex (`F11`):** Detecção em tempo real do jogador com a bola para reação da torcida contra ex-jogadores.
- **Controles & Teclado Universais:** Detecção automática de **Xbox**, **PlayStation (DualShock 4 / DualSense)**, **Nintendo Switch Pro**, **DirectInput/HID** e **Teclado** com atalhos sem conflito.
- **Multilíngue (`PT-BR` / `EN` / `ES`):** Detecção automática pelo idioma do jogo/Windows + troca instantânea com `F8`.

## Instalação
1. Baixe o `LiveStatsHub_v*.zip` mais recente em **Releases** (ou Patreon) e confira o hash `SHA-256`.
2. Extraia a pasta `modules` dentro da pasta do Sider do seu PES 2021.
3. Confirme `luajit.ext.enabled = 1` no `sider.ini` e adicione:
   ```ini
   lua.module = "LiveStatsHub.lua"
   ```
4. Inicie o PES 2021 pelo Sider e abra sua Master Liga.

## Privacidade e Segurança
- Acesso à internet ocorre **somente** na sincronização inicial de histórico real (salvo em cache local em `modules\LiveStatsHub\data\`). Nenhuma telemetria ou dado pessoal sai do seu PC.
- Binários compilados com Control Flow Guard (`/guard:cf`), ASLR 64-bit, DEP e verificáveis via SHA-256 (`certutil -hashfile LiveStatsHub.dll SHA256`).

## Apoio e Licença
- Apoie o projeto: [Ko-fi](https://ko-fi.com/uWaazy)
- Licença: Proprietária — consulte [LICENSE](LICENSE).
