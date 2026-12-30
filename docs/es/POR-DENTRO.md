# Por dentro

## Rehacer la ROM

`make listado verify sanity` traza el programa, escribe los ocho listados, los reensambla y comprueba que dan la ROM byte a byte.

| | |
|---|---|
| Código | 14.077 bytes |
| Datos con nombre | 116.995 bytes |
| Instrucciones | 6.452 |
| Comentadas | 2.606 (40,4 %) |
| ... escritas a mano | 1.294 |
| ... automáticas | 1.312 |

Los comentarios automáticos dicen qué variable o qué campo toca la instrucción, sacado de una lista escrita a mano.

## Los bancos

| Banco | Qué lleva |
|---|---|
| 0 | el juego, fijo en 0x4000 |
| 1 | el sonido, las partituras y las pantallas |
| 2 y 3 | las casillas de los cinco fondos |
| 4 | las del jefe y las del taller |
| 5 | las del título, las paletas y las letras |
| 6 | el mapa y las fotos del taller |
| 7 | los sprites |

Los bancos del 1 al 7 se turnan en 0x8000 con `pon_banco` (0x7F16).

## El combate

Hay 24 fichas de 32 bytes desde 0xE000: los dos robots, cuatro tiros para cada uno y doce objetos más. El primer byte es el tipo, y `mueve_todo` (0x5531) salta con él a una de 64 rutinas. Los tipos por debajo de 0x20 preparan la ficha; al sumarles 0x20 pasan a moverse.

`reparte_sprites` (0x7E53) reparte las fichas entre 16 parejas de sprites. Un cuadro empieza por la primera ficha y el siguiente por la última, para que si no caben parpadeen todas en vez de faltar siempre las mismas.

Los dibujos de los robots se copian enteros a una zona de la memoria de vídeo que no se ve. Para animarlos, `copia_figura` (0x66A5) pide al chip gráfico que copie 128 bytes de un sitio a otro.

## Los fondos

Cada pantalla es una tabla de palabras: nueve bits para la casilla, tres para el banco y dos para darle la vuelta. `pinta_casilla` (0x7A03) la coloca del derecho, en espejo, boca abajo o girada. Hay cinco fondos, y los 25 combates parecen distintos porque **cada uno lleva sus ocho colores**.

Comparados con el juego en marcha, los 25 fondos y siete tramos del mapa (6.912 casillas) coinciden byte a byte con los que dibujamos desde la ROM.

## Cambiar de ranura

Para mirar los otros cartuchos hay que quitar de en medio el propio, y el programa que lo hace no puede estar en él. `corre_en_ram` (0x4491) copia cada rutina a 0xDE40 y la ejecuta allí: `ram_busca_la_red` (0x44BC), `ram_llama_a_la_red` (0x450D), `ram_copia_con_dires` (0x4530) y `ram_busca_dires` (0x4555).

## La clave

Cuatro bytes: una llave al azar, la experiencia, las piezas y la suma de los tres. La llave es el principio de una serie de números (`azar`, 0x7767) que se suman a los otros tres. Cada byte se escribe con dos letras que repiten dos bits.

## Lo que no usa nadie

Cuatro rutinas a las que nada llama: `marca_puerta` (0x4E5C), `busca_tiro_mio` (0x584B), `da_a_un_tiro_suyo` (0x58FE) y `de_la_vram` (0x7872). Hemos buscado sus direcciones en toda la ROM.

La rutina que toca un sonido mira antes la variable 0xE42B para saber si está callado. Nadie la pone nunca a otra cosa que cero.
