# El juego

*Girly Block* es un juego de combates entre robots para MSX2. Montas el tuyo con cuatro piezas, recorres un mapa lleno de edificios y en cada uno te espera una fila de contrarios. Arriba del todo está el jefe, **Omega**, que tiene a una chica secuestrada.

![el título](../imagenes/titulo.png)

![un combate](../imagenes/combate.gif)

*Un combate, jugado con las teclas. El montaje, el nivel y la vida llena están puestos en la memoria, y las bombas y los premios, quitados.*

## Los mandos

| | En el combate | En el mapa |
|---|---|---|
| izquierda y derecha | andar | andar |
| arriba | saltar | andar |
| abajo | agacharse, solo con orugas; con HOVER, caer antes | andar |
| la barra o el botón A | disparar; con arriba, en diagonal | |
| STOP | pausa, y otra vez STOP para seguir | |

El jugador 1 puede usar los cursores o el mando del puerto 1. El jugador 2 necesita un mando en el puerto 2. En los menús, RETURN o el botón B vuelven atrás.

## Las barras

- **LIFE**, la vida. Un golpe te deja a salvo unos 33 cuadros, poco más de medio segundo. Cuando la barra se queda vacía **todavía aguantas**: te tira el golpe siguiente.
- **FUEL**, el combustible. Cada salto y cada disparo gastan un punto. Sin combustible no se salta y solo se puede tener un tiro en el aire.
- **LEVEL**, el nivel, de uno a ocho cuadros. La cifra roja de la derecha es lo que llevas del nivel actual: cada 32 puntos subes uno.

## Lo que cae del cielo

![una bomba](../imagenes/bomba.gif) ![un premio](../imagenes/premio.gif)

*Las dos cosas, sacadas antes de tiempo desde la memoria.*

**Las bombas** caen hacia uno de los dos robots y se parten en dos pedazos; cada pedazo quita 12 de vida. La primera tarda algo más de cuatro segundos, y cada una llega un poco antes que la anterior, hasta quedarse en una por segundo.

**Los premios** cruzan el aire más o menos cada ocho segundos y medio, se paran un segundo y caen. También los deja, a veces, un robot al estallar. Cada uno da 16 de vida, 16 de combustible y **un punto de experiencia. Es la única forma de subir de nivel**: ganar combates no da nada.

![los ladrillos](../imagenes/ladrillos.gif)

**Los ladrillos** van de lado a lado y te llevan encima.

*Aquí el robot está puesto sobre el ladrillo desde la memoria, y el contrario, quitado.*

## Los modos

![el primer menú](../imagenes/menu.png) ![el menú de un jugador](../imagenes/menu_uno.png)

- **BATTLE MODE**, con un jugador, es la partida entera: el [mapa](EL-MAPA.html).
- **CONSTRUCTION**, para [montar el robot](EL-ROBOT.html).
- **PASSWORD**, para recuperar uno con su clave.
- **LINKS**, para jugar por módem. [Es una historia aparte](LA-RED.html).

Con dos jugadores se elige robot y se pelea en la calle verde, sin mapa:

![dos jugadores](../imagenes/dos_jugadores.gif)

*Los dos robots y su nivel están puestos en la memoria.*

## Los finales

Se empieza con tres vidas. Al perder un combate se elige entre **CONTINUE** y **NEW GAME**. CONTINUE vuelve al menú con tu robot y su nivel; al entrar otra vez en BATTLE MODE sales de la puerta donde has caído, con todos los edificios por visitar.

![continuar](../imagenes/continuar.png)

![al ganar](../imagenes/gana.png) ![al perder](../imagenes/pierde.png)

![al perder la última vida](../imagenes/fin_de_partida.png)

*Llegando a cada final desde la memoria.*

| En el juego | En español |
|---|---|
| GREAT! YOU DESTROYED OMEGA. AND RESCUED THE GIRL'S LIFE. | ¡Genial! Has destruido a Omega y has salvado la vida de la chica. |
| SHE SAYS, "WONDERFUL! I LOVE YOU". | Ella dice: «¡Maravilloso! Te quiero». |
| NO! NO! OH! MY GOD! YOUR MISSION ENDED IN FAILED. | ¡No! ¡No! ¡Ay, Dios mío! Tu misión ha acabado en fracaso. |
| WHAT A MISERABLE CHAP! | ¡Qué tipo tan desgraciado! |

El juego no tiene ni una palabra en japonés: todo está en inglés, y ese *ended in failed* sale así en la ROM.
