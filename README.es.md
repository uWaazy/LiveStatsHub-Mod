[English](README.md) | [Português (BR)](README.pt-BR.md) | [Español](README.es.md)

# Live Stats Hub — eFootball PES 2021

Central universal e independiente de parches de estadísticas en tiempo real para **eFootball PES 2021** (Liga Master y Ser una Leyenda).

<p align="center">
  <img src="preview/live_stats_hub_preview.gif" alt="Live Stats Hub Preview" width="768" />
</p>

## Ligas y Copas en el Menú Principal de Liga Master

<p align="center">
  <img src="preview/preview-mlhome-carousel.gif" alt="Carrusel de Ligas y Copas en Liga Master" width="768" />
</p>

## Sincronización de Historial Real en Nueva Partida

<p align="center">
  <img src="preview/preview-firstsave.gif" alt="Sincronización de Historial Real" width="768" />
</p>

## Características
- **Carrusel en Vivo en el Menú de Liga Master:** Navega por todas las ligas, copas y países del mundo directamente en el menú principal (`L1/R1` o `[ / ]` para país, `L2/R2` o `- / =` para liga/copa, `R3` o `F6` para estadísticas rápidas).
- **Central Completa (`L3+R3` o `F7` / `Insert`):** Clasificación, Llaves de Copas, Goleadores, Asistencias, Once Ideal, Plantillas, Archivo Histórico y Lista de Observación sincronizada con Favoritos del juego.
- **Historial Real y Ex-Clubes:** Sincronización 100% nativa en C++ de partidos, goles, asistencias y clubes anteriores con escudos HD + filtro de 3 modos (`Completo`, `Solo Liga Master`, `Solo Carrera Real`).
- **Abucheos Dinámicos — Ley del Ex (`F11`):** Detecta al jugador con el balón en partido para activar la reacción de la afición.
- **Soporte Universal de Mandos y Teclado:** Detecta automáticamente **Xbox**, **PlayStation (DualShock 4 / DualSense)**, **Nintendo Switch Pro**, **DirectInput/HID** y **Teclado** con atajos sin conflictos.
- **Multilenguaje (`ES` / `EN` / `PT-BR`):** Detección automática del idioma del juego/sistema + cambio instantáneo con `F8`.

## Instalación
1. Descarga el último `LiveStatsHub_v*.zip` desde **Releases** (o Patreon) y verifica su hash `SHA-256`.
2. Extrae la carpeta `modules` dentro de tu carpeta de Sider de PES 2021.
3. Asegúrate de tener `luajit.ext.enabled = 1` en `sider.ini` y añade:
   ```ini
   lua.module = "LiveStatsHub.lua"
   ```
4. Inicia PES 2021 mediante Sider y carga tu Liga Master.

## Privacidad y Seguridad
- El acceso a red ocurre **únicamente** en la sincronización inicial del historial real (guardado en caché local en `modules\LiveStatsHub\data\`). No se recopilan datos personales ni telemetría.
- Binarios compilados con Control Flow Guard (`/guard:cf`), ASLR 64-bit, DEP y verificables vía SHA-256.

## Apoyo y Licencia
- Apoya el proyecto: [Ko-fi](https://ko-fi.com/uWaazy)
- Licencia: Propietaria — ver [LICENSE](LICENSE).
