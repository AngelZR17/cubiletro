# CUBILETRO

Roguelike de dados de cubilete mexicano inspirado en **Balatro**, hecho en pixel art, 100% offline y optimizado en orientación estrictamente horizontal (`sensorLandscape`) para Android.

## Características principales
- **Interfaz y estética Balatro en pixel art**: fuente personalizada `CubiletroPixel` (103 glifos con acentos en español), fondo de remolino dinámico por pantalla y filtro CRT opcional.
- **Dados 3D redondeados y físicos**: 5 dados de póker (`9`, `10`, `J`, `Q`, `K`, `A`) con giro 3D, iluminación Lambert continua sin parpadeos, 6 caras físicas únicas por dado y rebotes con sonido según el material.
- **Profundidad roguelike**:
  - 9 jugadas de cubilete mejorables con **Mezcales**
  - 28 **Amuletos** (comunes, poco comunes, raros y legendarios, con ediciones Foil, Holo y Policroma)
  - 10 cartas de **Lotería**, 6 **Vales de Mesa**, 8 **Ciegas Jefe** y 4 **Cubiletes** jugables
  - Curva de dificultad exigente de Mesa 1 a Mesa 8 + Modo Infinito
- **Audio procedural 100% offline**:
  - Banda sonora adaptativa estilo Balatro en compás de **7/4** que cambia dinámicamente entre Menú, Mesa, Jefe de Mesa, La Cantina y Pausa
  - Más de 28 efectos de sonido distintos (foley de dados, botones, fichas crecientes, `×Multi`, mezcales, lotería y tienda)

## Estructura del proyecto
- `cubiletro_v3_tpl.html` — Plantilla fuente principal del juego (HTML/CSS/JS + motor 3D y Web Audio)
- `build_balatro_font.py` — Generador de la fuente pixel art (`balatro_pixel.woff2` / `.ttf`)
- `assets/index.html` — Versión lista para WebView con la fuente incrustada en Base64
- `AndroidManifest.xml` & `src/com/cubiletro/roguelike/MainActivity.java` — Envoltorio Android fullscreen horizontal con puente háptico
- `res/` — Íconos de lanzador pixel art (`mipmap-*`)
- `build_apk.sh` — Script reproducible para generar y firmar el APK

## Compilar una nueva versión
```bash
# 1. Actualiza versionCode y versionName en AndroidManifest.xml (y ver-tag en cubiletro_v3_tpl.html)
# 2. Compila y firma el APK (requiere cubiletro.jks local, ignorado por Git):
./build_apk.sh
```

## Versionamiento y Releases
Cada versión estable se etiqueta con Semantic Versioning (`vX.Y`, por ejemplo `v4.3`) y publica su APK firmado en la pestaña **Releases** de GitHub. Consulta [CHANGELOG.md](CHANGELOG.md) para el historial completo.
