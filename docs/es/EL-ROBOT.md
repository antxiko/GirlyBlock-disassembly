# El robot

Son cuatro piezas con cuatro modelos cada una: **256 robots distintos**. Aquí están los 64 que se distinguen a la vista; la opción no se ve.

![los 64 robots](../imagenes/robots.png)

*Dibujados desde la ROM. En cada fila, unas piernas; en columnas, los cuatro cuerpos con las cuatro armas de cada uno.*

![el taller](../imagenes/taller.gif)

*El taller, manejado con las teclas.*

## Las piernas (MOVING UNIT)

| | | Puntos por segundo | Salto | |
|---|---|---|---|---|
| ![2-LEGS](../imagenes/pieza_piernas_0.png) | **2-LEGS** | 56 | 60 puntos | la más saltarina |
| ![4-LEGS](../imagenes/pieza_piernas_1.png) | **4-LEGS** | 70 | 40 puntos | la más rápida |
| ![BELT](../imagenes/pieza_piernas_2.png) | **BELT** | 35 | - | no salta; se encoge |
| ![HOVER](../imagenes/pieza_piernas_3.png) | **HOVER** | 42 | 56 puntos | planea |

![2-LEGS](../imagenes/piernas_0.gif) ![BELT](../imagenes/piernas_2.gif)

![4-LEGS](../imagenes/piernas_1.gif) ![HOVER](../imagenes/piernas_3.gif)

*Por orden: 2-LEGS, BELT, 4-LEGS y HOVER. Con teclas; el montaje está puesto en la memoria.*

Lo que sube cada uno está medido en el emulador, con arriba pulsado hasta volver al suelo. **BELT no salta**: abajo lo encoge a la mitad, y encogido no dispara. **HOVER** pesa 16 veces menos que las orugas y tarda el doble que las piernas normales en volver al suelo.

## El cuerpo (BASIC UNIT)

![GRF-K2](../imagenes/pieza_cuerpo_0.png) ![IBV-07](../imagenes/pieza_cuerpo_1.png) ![PKD](../imagenes/pieza_cuerpo_2.png) ![JPH-K8](../imagenes/pieza_cuerpo_3.png)

GRF-K2, IBV-07, PKD y JPH-K8. **Elige el que más te guste, porque solo cambia el dibujo.** El taller enseña para cada uno una barra de defensa (DEF.) muy distinta, pero el combate no la usa. [Aquí está la comprobación](SECRETOS-Y-FALLOS.html).

## El arma (ARMS)

![las armas en el taller](../imagenes/taller_armas.png)

### BOMBER

![BOMBER](../imagenes/pieza_arma_0.png) ![BOMBER](../imagenes/arma_0.gif)

Cae en arco y calcula solo la distancia: apunta a donde está el otro. Quita **16**.

### LAUNCH

![LAUNCH](../imagenes/pieza_arma_1.png) ![LAUNCH](../imagenes/arma_1.gif)

Recto y rápido. Quita **12**.

### SPIN

![SPIN](../imagenes/pieza_arma_2.png) ![SPIN](../imagenes/arma_2.gif)

Avanza dando vueltas y **no se gasta al dar**. Quita **8**.

### WAVE

![WAVE](../imagenes/pieza_arma_3.png) ![WAVE](../imagenes/arma_3.gif)

Sube y baja en ondas. Quita **12**.


*En los cuatro, el jugador 1 está en el nivel 7 y el segundo no se mueve; el arma y los niveles están puestos en la memoria.*

A la fuerza de la tabla se le suma un punto en el nivel 3, dos en el 5 y tres en el 7. En esos mismos niveles crece también **el número de tiros que puedes tener en el aire**: de uno a cuatro. Cuidado: si ya están todos fuera, el botón gasta combustible igual y no sale nada.

## La opción (OPTION UNIT)

![las opciones en el taller](../imagenes/taller_opciones.png)

| | | Qué hace |
|---|---|---|
| ![ERG-T](../imagenes/pieza_opcion_0.png) | **ERG-T** | 20 más de vida y de combustible |
| ![ZENOQ](../imagenes/pieza_opcion_1.png) | **ZENOQ.** | los golpes te lanzan la mitad de lejos |
| ![BOOST](../imagenes/pieza_opcion_2.png) | **BOOST.** | saltas más: un punto más por cuadro al salir |
| ![SHIELD](../imagenes/pieza_opcion_3.png) | **SHIELD** | los golpes quitan la mitad |

ERG-T, BOOST. y SHIELD están comprobados en el emulador; ZENOQ., leído en el listado.

## Lo que da cada nivel

Cada nivel suma 16 de vida y de combustible (se empieza con 100), y algo de velocidad y de salto. Del nivel 1 al 8 se pasa de 100 de vida a 212, y se anda casi el doble de deprisa.
