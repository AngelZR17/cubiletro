# Changelog — CUBILETRO

Todas las versiones notables de **CUBILETRO** se documentan aquí y se etiquetan en Git (`vX.Y`).

## [v4.13] - 2027-01-01 (`versionCode 18`)
### Añadido
- **Anuncio de reto/desventaja al iniciar la Ciega Jefe (`#boss-intro`)**: al elegir una Ciega Jefe aparece una tarjeta destacada durante ~4.2 segundos (con barra de cuenta regresiva y opción de tocar o pulsar Back/Espacio/Enter para empezar al instante) que muestra el nombre del Jefe, la explicación completa de su desventaja, el puntaje objetivo y el premio; al cerrarse, caen los 5 dados desde lo alto de la pantalla.

### Mejorado
- **Descripciones mucho más claras en todo el juego**: se reescribieron los textos de los 28 Amuletos (comodines), las 10 Cartas de Lotería, los 7 materiales de dado, los 6 Vales, los 4 Cubiletes, los 8 Jefes, las 9 jugadas, los Mezcales y el modal de Reglas eliminando abreviaturas confusas (`F`/`M`) por explicaciones directas (`Fichas`, `Multi`, `Re-tiros`).
- **Más contexto en pantalla**: ahora se explica también el efecto de las ediciones especiales (**Foil**, **Holo**, **Policromo**) tanto en La Cantina como al tocar un Amuleto, y se muestra el premio exacto de cada etiqueta al **Saltar** Ciega.

## [v4.12] - 2027-01-01 (`versionCode 17`)
### Cambiado
- **Animación de caída exclusiva al iniciar cada Ciega**: se retiró la lluvia de dados sobre la pantalla de selección de Ciegas (dejándola totalmente limpia) y ahora los 5 dados caen sin recorte desde el borde superior de toda la pantalla directamente hasta sus casillas sobre el tapete justo al pulsar **ELEGIR** en una Ciega, con física de gravedad, sombras crecientes, 3 rebotes con chispas doradas y micro-vibración de mesa.

## [v4.11] - 2027-01-01 (`versionCode 16`)
### Añadido
- **Animación de caída de dados al iniciar una nueva partida (`IntroDrop`)**: al pulsar **Iniciar Partida**, los 5 dados reales del cubilete elegido (incluyendo materiales especiales como Oro o Vidrio) caen en cascada 3D desde arriba de la pantalla, rebotan con gravedad física, sonido de impacto y chispas doradas sin bloquear los clics.
- **Caída vertical escalonada al entrar a cada Ciega (`Arena.dropDice`)**: al comenzar una Ciega sobre el tapete, los 5 dados caen uno tras otro desde lo alto con física de gravedad, sombra creciente en el tapete, 3 rebotes progresivos, chispas de impacto y una sutil micro-vibración de mesa (mientras que **Re-tirar** conserva el lanzamiento lateral con el cubilete de cuero).

## [v4.10] - 2027-01-01 (`versionCode 15`)
### Cambiado
- **Nueva forma de fondo (sin espiral, manteniendo la estética retro shader de 3 bandas)**: reemplaza el vórtice en espiral por un shader animado de **ondas romboidales concéntricas y tejido talavera líquido** (`288×162` con tramas de píxel, dithering sutil y viñeta CRT).
- **Paletas de colores originales para CUBILETRO** (distintas a las de Balatro):
  - **Menú Principal**: *Noche de Obsidiana, Amatista y Ámbar* (índigo oscuro, púrpura amatista y ámbar cempasúchil).
  - **Mesa de Juego**: *Agave y Talavera Nocturna* (petróleo profundo, verde agave y turquesa luminoso).
  - **Ciega Jefe**: *Eclipse Volcánico* (obsidiana violeta, vino magenta y cobre fundido).
  - **La Cantina · Tienda**: *Mezcal y Caoba* (caoba espresso, terracota especiada y miel dorada).

## [v4.9] - 2027-01-01 (`versionCode 14`)
### Mejorado
- **Diseños grabados y mucho más detallados en las 6 caras (`64×64` multitono)**:
  - **As (`♠`)**: Pica negra grabada estilo naipe clásico con doble marco interior calado, medallón de filigrana central, destello metálico en el filo, anillos en el tallo y estrellas grabadas en las 4 esquinas.
  - **Rey (`K`) en rojo**: grabado doble con corona de cruz y joyas caladas, rizos reales, bigote y barba esculpidos, manto carmesí con entramado diagonal, broche central, **espada real** lateral y `K` con serifa y diamante.
  - **Reina (`Q`) en verde**: grabado doble con tiara de flor de lis, cabello ondulado con aretes y collar de perlas, vestido bordado con broche esmeralda, **rosa real** lateral y `Q` con serifa y diamante.
  - **Joto (`J`) en azul**: grabado doble con boina de caballero y pluma curva, gola plisada, jubón heráldico cruzado, **alabarda** lateral y `J` con serifa y diamante.
  - **Rojas (`10`)**: 10 corazones rojos esculpidos (`11×10`) con brillo especular y sombra carmesí profunda.
  - **Negras (`9`)**: 9 picas negras esculpidas (`11×11`) con destello metálico y pedestal definido.
- **Relieve sutil en la cara superior de los dados**: sombreado inferior suave y doble bisel interior para un acabado más artesanal sobre el tapete.

## [v4.8] - 2027-01-01 (`versionCode 13`)
### Mejorado
- **Resolución interna 4× en los lienzos del juego**: tanto la mesa de dados (`#dice-canvas`) como los dados 3D del menú (`#menu-bg-dice`) ahora renderizan a resolución nativa `1:1` (4 veces más píxeles), logrando bordes redondeados más suaves, etiquetas nítidas (`GUARDADO`, `+chips`, flotantes) y animaciones más finas sin perder el estilo pixel art.
- **Caras de dados minimalistas en alta definición (`64×64` nativo y `128×128` 2×)**: mayor detalle en la **Pica negra del As (`♠`)**, los **10 corazones rojos (`♥`)**, las **9 picas negras (`♠`)** y las figuras dobles minimalistas del **Rey rojo (`K`)**, **Reina verde (`Q`)** y **Joto azul (`J`)**.
- **Sprites mejorados en todo el juego**: los 14 íconos de Amuletos/Mazos/Tienda suben de `12×10` a **`16×16` HD** con sombreado y brillos, el cubilete de cuero sube a **`24×24` HD**, el fondo remolino estilo Balatro sube a **`288×162`**, las llamas de puntaje caliente a **`240×128`**, el As del logo a **`128×128`** y las líneas CRT se afinan para no restar nitidez.

## [v4.7] - 2026-12-31 (`versionCode 12`)
### Mejorado
- **As de Picas (`♠`)**: reemplaza el Trébol por una **Pica negra minimalista** limpia y centrada (tanto en los dados como en la carta del logo del menú).
- **Diseños más minimalistas en las 6 caras (`32×32`)**: trazos abiertos y limpios sin tramado saturado en **Rey rojo (`K`)**, **Reina verde (`Q`)** y **Joto azul (`J`)**, junto con **10 corazones rojos (`♥`)** y **9 picas negras (`♠`)** más aireados.

## [v4.6] - 2026-12-31 (`versionCode 11`)
### Mejorado
- Caras de dados rediseñadas en pixel art de alta resolución **`32×32` nativo** siguiendo fielmente los dados reales de cubilete tradicional mexicano:
  - **As**: **Trébol negro (`♣`)** limpio y centrado.
  - **Rey (`K`)**: grabado doble clásico de naipe en **rojo**.
  - **Reina (`Q`)**: grabado doble clásico de naipe en **verde**.
  - **Joto (`J`)**: grabado doble clásico de naipe en **azul**.
  - **Rojas**: **10 corazones rojos (`♥`)** en patrón `4-2-4`.
  - **Negras**: **9 picas negras (`♠`)** en patrón `4-1-4`.

## [v4.5] - 2026-12-31 (`versionCode 10`)
### Mejorado
- Simbología auténtica de dados de cubilete reales en pixel art (sin números ni letras en ninguna cara):
  - **As**: solo figura ornamentada de Pica (negra con gema roja y base dorada).
  - **Rey**: figura de Rey en **rojo** (corona, rostro, bigote, barba y manto).
  - **Reina**: figura de Reina en **verde** (tiara, cabello largo, collar y vestido).
  - **Joto**: figura de Joto en **azul** (boina con pluma, cuello y jubón).
  - **Rojas**: valor en **10 puntos rojos**.
  - **Negras**: valor en **9 puntos negros**.
- Las miniaturas de caras dentro de los modales **Tus 5 Dados** y selector de **Lotería** ahora también muestran las figuras reales en pixel art.

## [v4.4] - 2026-12-31 (`versionCode 9`)
### Mejorado
- Márgenes y espaciado más amplios entre todos los botones del juego, contemplando el relieve 3D inferior de 5 px para evitar que se toquen o se recorten: dock del menú principal, botones laterales (`Jugadas`/`Opciones`), barra de mesa (`Jugar Mano`, `Guardar`/`Soltar`/`5 Dados`, `Re-tirar`), torres de Ciegas, **La Cantina** (`Siguiente`, `Renovar`, `USAR`/`BOLSA`, `COMPRAR`, `BEBER`, `CANJEAR`), popover de amuletos y modales (`Opciones y Pausa`, `Jugar`).

## [v4.3] - 2026-12-31 (`versionCode 8`)
### Añadido
- Banda sonora adaptativa procedural estilo Balatro en compás de **7/4** (piano eléctrico Rhodes, bajo, melodía con eco tipo cinta y percusión con escobillas), con mezclas dinámicas para **Menú**, **Mesa**, **Jefe de Mesa**, **La Cantina** y filtro de **Pausa/Modales**.
- Más de **28 efectos de sonido únicos** (foley distinto para botones, cerrar, pestañas, guardar/soltar dados, rebotes según material, cubilete, fichas ascendentes, `×Multi`, mezcales, lotería, vales y tienda).
- Controles independientes de **Música** y **Vol. Música** (`Bajo / Medio / Alto`) en **Opciones y Pausa**.

## [v4.2] - 2026-12-31 (`versionCode 7`)
### Mejorado
- Esquinas redondeadas en todos los dados del juego: silueta 3D redondeada con caras biseladas en el menú y al girar en el aire, esquinas pixel art (~22% de radio) en los dados asentados en mesa, ícono de dado y vista de `5 Dados`.

## [v4.1] - 2026-12-31 (`versionCode 6`)
### Corregido y Mejorado
- Eliminado el parpadeo de iluminación en los dados 3D mediante sombreado Lambert direccional continuo y desvanecimiento suave de caras en ángulos rasantes.
- Interfaz más compacta, espaciada y responsiva (verificada en pantallas horizontales compactas de `760×350`).
- Precios integrados sin traslapes en **La Cantina**, botón `BOLSA` sin desbordes, encabezado lateral `LA CANTINA · TIENDA` y separación entre etiquetas `GUARDADO` y material del dado.

## [v4.0] - 2026-12-31 (`versionCode 5`)
### Mejorado
- Curva de dificultad elevada (Ciegas desde `500 / 750 / 1,125+` en Mesa 1 hasta `900,000+` en Mesa 8, `3` tiros base).
- 6 caras físicas únicas por dado al girar en 3D (sin repetir caras durante la rotación).
- Dados 1:1 perfectamente cuadrados con sprites nativos sin deformación.
