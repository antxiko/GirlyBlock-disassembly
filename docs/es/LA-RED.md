# La red, los otros cartuchos y las copias

## THE LINKS

![la primera pantalla](../imagenes/presenta.png)

Lo único que firma el cartucho es **THE LINKS PRESENTS**. Era un servicio al que se entraba por teléfono con un número de usuario y una contraseña, y tenía su propio adaptador para MSX: el cartucho NGA.

*Girly Block* busca ese adaptador en las demás ranuras al encender. Si lo encuentra, la opción **LINKS** del menú le pasa el mando:

![la pantalla de entrada de The Links](../imagenes/red.png)

*El juego en nuestro emulador con la ROM del NGA II en la otra ranura. Esta pantalla es del adaptador, no del juego. La línea en japonés dice: «Si te equivocas al teclear, mueve el cursor».*

Antes le ha dejado escrita una ficha: `CMP001`, los puntos, la experiencia y las piezas del robot. A la vuelta lee otra ficha igual, monta con ella un contrario y empieza un combate en el que **lo maneja la máquina**. Es decir, se peleaba contra el robot de otra persona, no contra la persona. *De la conexión en adelante está solo leído: no hemos podido pasar de esa pantalla.*

Sin el adaptador, la opción LINKS no hace nada.

## Guarda la partida en otro juego

El cartucho busca además, en las otras ranuras, uno que tenga las letras `THE ` en un sitio concreto. Hemos mirado todas las ROM de MSX que tenemos y solo casan dos: una de 2009, que no puede ser, y ***Dires - Giger Loop*** (Bothtec, 1987), que en ese sitio lleva justamente su propio **THE LINKS PRESENTS**.

El cartucho de *Dires* lleva una memoria para guardar su partida. *Girly Block* usa un hueco de ella: deja la marca `G.B.` y guarda el robot cada vez que sales de un garaje. Después, PASSWORD lo recupera **sin pedir la clave**.

*Comprobado en nuestro emulador con las dos ROM puestas: el robot se guarda y se recupera.* En la pantalla no hay ningún aviso de que esto pase.

## Quién lo hizo

El nombre del fichero que circula dice Telenet Japan, y hay quien se lo atribuye a Compile. **La ROM no nombra a ninguna de las dos**, ni trae créditos, autores ni año: el 1988 sale del nombre del fichero.

Lo que sí se puede medir es el motor de sonido: **1.562 de sus bytes son idénticos a los del motor de *Golvellius***, de Compile, en trozos de 12 bytes o más. Comparado con las ROM originales de MSX que tenemos, ningún otro juego se parece tanto. Así que ese motor es el de Compile. Quién escribió el resto no lo dice la ROM.

## Los volcados

- **El cartucho**: 131.072 bytes, MegaROM ASCII de 16 KB. Las ocho sumas que lleva dentro cuadran, así que está entero.
- **Cuatro disquetes**, copias del cartucho hechas por aficionados. El juego es el mismo en los cuatro, partido en ocho ficheros, y solo cambian tres bytes: la rutina que cambia de banco (0x7F19) llama a otra en la memoria. Entre ellos no se diferencian más que en el arranque. Con ese cambio la suma del primer banco ya no cuadra, así que la primera pantalla debería salir en rojo. *Esto último está calculado, no ejecutado.*
- No hemos encontrado traducciones ni versiones retocadas.
