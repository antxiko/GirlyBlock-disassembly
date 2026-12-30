# Secretos y fallos

Todo lo de esta página está comprobado ejecutando el juego, salvo donde se dice.

## La defensa no defiende

El taller enseña, para cada cuerpo, una barra de defensa: 100, 60, 200 y 250. Y para cada pieza, un peso.

![los cuerpos en el taller](../imagenes/taller_cuerpos.png)

**En el combate no se usa ninguna de las dos.** Con los cuatro cuerpos, el robot sale con los mismos números de vida, velocidad y salto, y en todo el programa el cuerpo se lee en un solo sitio (`donde_esta_el_robot`, 0x5A37): para elegir el dibujo. El peso solo mueve la barra amarilla del taller. Tampoco puede pasarse nunca: las piernas más flojas aguantan 160 y las tres piezas más pesadas suman justo 160. El garaje lleva programado qué hacer si te pasas de peso, y nunca llega ahí. *Lo del peso está leído y sumado, no ejecutado.*

La barra de fuerza de las armas (HIT P.) también engaña: enseña 250, 100, 160 y 200, y lo que quitan de verdad es 16, 12, 8 y 12.

## Los puntos no se ganan: se calculan

El SCORE del final no se va sumando durante la partida. Sale de esta cuenta (`calcula_puntos`, 0x4338):

> (número del último edificio × 256 + 256 − experiencia) × 8

O sea, **cuanta más experiencia, menos puntos**. Ganar con un solo punto de experiencia da 65.528, el máximo; con 255, 63.496. Y con cero justo, 63.488, el mínimo: ahí la resta da la vuelta.

## Las bombas hacen trampa

Los pedazos de bomba quitan 12 de vida al jugador 1 y al jugador 2. **Al robot que lleva la máquina no le hacen nada** (`pedazo_da`, 0x6AA1).

## La vida de regalo

La experiencia llega hasta 255. El premio siguiente da **una vida más** y te devuelve a 224, el principio del nivel 8. Así que con el nivel al máximo, cada 32 premios son una vida, hasta nueve.

## Las claves

La clave guarda la experiencia y las cuatro piezas. No guarda el edificio ni las vidas. La primera pareja de letras sale al azar y revuelve las demás, así que **el mismo robot tiene 255 claves distintas**.

Con experiencia 255, el nivel más alto y a un premio de la vida de regalo:

| Piernas | Cuerpo | Arma | Opción | Clave |
|---|---|---|---|---|
| 2-LEGS | IBV-07 | BOMBER | SHIELD | **BAEAW6ZX** |
| 4-LEGS | GRF-K2 | SPIN | SHIELD | **BAEATCW2** |
| HOVER | GRF-K2 | LAUNCH | BOOST. | **BAEAFYIR** |
| 2-LEGS | GRF-K2 | WAVE | ERG-T | **BAEACMFE** |
| BELT | GRF-K2 | LAUNCH | SHIELD | **BAEAEAHY** |

![escribir la clave](../imagenes/pide_clave.png)

## El cartucho se revisa a sí mismo

Al encender suma los ocho bancos de la ROM y compara. Si algo no cuadra, el juego arranca igual, pero la primera pantalla sale **en rojo sobre negro en vez de blanco sobre azul**:

![bien](../imagenes/presenta.png) ![mal](../imagenes/suma_mal.png)

*La segunda es la misma ROM con un solo bit cambiado por nosotros.*

## Dibujos que no se ven nunca

![dibujos sin usar](../imagenes/sin_usar.png)

Siete dibujos están en el cartucho y ninguna rutina los lleva a la pantalla. Hay **una araña y su hilo**, un quinto tamaño de tiro y cuatro más. Aquí van con los colores del jugador, porque los suyos no se saben. *Esto está leído en el listado: ninguna de las copias a la memoria de vídeo los incluye.*

También sobran 37 casillas del mapa, la mayoría curvas y cruces de calle, y [tres músicas y nueve efectos](EL-SONIDO.html).
