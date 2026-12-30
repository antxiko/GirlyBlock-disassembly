# Los contrarios

## Los robots

Llevan las mismas piezas que tú, siempre con el primer cuerpo. En los 26 combates hay **89 robots**, y son de tres clases:

- **59 normales**, que disparan como tú.
- **22 que solo usan el rayo**, andan a la mitad de velocidad y brillan un segundo antes de soltarlo.
- **8 con las dos cosas**, todos en los edificios 23, 28, 29 y 31.

![el rayo](../imagenes/rayo.gif)

*El robot del edificio 12, con el rayo adelantado desde la memoria.*

El rayo quita **100 de vida**: toda la que tienes en el nivel 1. Mientras brilla no se mueve, así que da tiempo a saltar.

Recién salidos parpadean en rojo 128 cuadros, sin moverse ni disparar.

### Cómo piensan

Cada 16 cuadros miran a qué distancia estás, quién tiene más vida, más combustible y más experiencia, y si alguien está en el aire. Con eso leen dos tablas, una común y otra para cada tipo de piernas, y deciden qué pulsar. **Si hay un premio en pantalla se olvidan de ti y van a por él.** *Esto está leído en el listado, no medido en partidas.*

![un robot cae](../imagenes/robot_cae.gif)

*El último golpe está puesto en la memoria.*

## La bola

![la bola](../imagenes/bola.gif)

Suelta cuatro balas y, cuando desaparecen, otras cuatro. Cae con cinco tiros. Si no la rompes en 68 segundos **estalla sola**, y sale el siguiente.

## El gusano

![el gusano](../imagenes/gusano.gif)

Avanza a saltos hacia la izquierda. Si te toca, te quita 16. Cae con cinco tiros o toques, pero muchos disparos se pierden: el tiro se gasta y el gusano no lo nota. A los 15 segundos llega al otro lado y **se marcha**.

*La bola y el gusano están puestos en la memoria en el sitio del primer contrario.*

## Omega

![Omega](../imagenes/jefe.gif)

*Puesto en la memoria como primer contrario del último edificio, y con la vida siempre llena.*

Antes que él salen **17 contrarios más**: ocho robots, seis gusanos y tres bolas.

Omega abre y cierra el ojo cada 256 cuadros, algo más de cuatro segundos. **Solo se le puede dar durante un segundo**, justo después de abrirlo, y es entonces cuando suelta balas y un rayo. El blanco no es el ojo, sino **uno de los tres focos que se abren debajo**, elegido al azar en cada vuelta.

Cada tiro le quita 2 de 255, sea cual sea tu arma: hacen falta **128**. Está contado en el emulador.

![Omega cae](../imagenes/jefe_cae.gif)

*El último golpe está puesto en la memoria.*
