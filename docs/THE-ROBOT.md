# The robot

Four parts with four models each: **256 different robots**. Here are the 64 you can tell apart; the option does not show.

![the 64 robots](imagenes/robots.png)

*Drawn from the ROM. Each row is a set of legs; across, the four bodies with four arms each.*

![the workshop](imagenes/taller.gif)

*The workshop, driven with the keys.*

## The legs (MOVING UNIT)

| | | Dots per second | Jump | |
|---|---|---|---|---|
| ![2-LEGS](imagenes/pieza_piernas_0.png) | **2-LEGS** | 56 | 60 dots | the best jumper |
| ![4-LEGS](imagenes/pieza_piernas_1.png) | **4-LEGS** | 70 | 40 dots | the fastest |
| ![BELT](imagenes/pieza_piernas_2.png) | **BELT** | 35 | - | cannot jump; it crouches |
| ![HOVER](imagenes/pieza_piernas_3.png) | **HOVER** | 42 | 56 dots | it glides |

![2-LEGS](imagenes/piernas_0.gif) ![BELT](imagenes/piernas_2.gif)

![4-LEGS](imagenes/piernas_1.gif) ![HOVER](imagenes/piernas_3.gif)

*In order: 2-LEGS, BELT, 4-LEGS and HOVER. With the keys; the parts are set in memory.*

The height of each jump is measured in the emulator, holding up until landing. **BELT cannot jump**: down shrinks it to half its height, and it cannot shoot like that. **HOVER** weighs 16 times less than the tracks and takes twice as long as the ordinary legs to land.

## The body (BASIC UNIT)

![GRF-K2](imagenes/pieza_cuerpo_0.png) ![IBV-07](imagenes/pieza_cuerpo_1.png) ![PKD](imagenes/pieza_cuerpo_2.png) ![JPH-K8](imagenes/pieza_cuerpo_3.png)

GRF-K2, IBV-07, PKD and JPH-K8. **Pick the one you like best, because only the drawing changes.** The workshop shows a very different defence bar (DEF.) for each, but the fight does not use it. [Here is the check](SECRETS-AND-BUGS.html).

## The arm (ARMS)

![the arms in the workshop](imagenes/taller_armas.png)

### BOMBER

![BOMBER](imagenes/pieza_arma_0.png) ![BOMBER](imagenes/arma_0.gif)

Falls in an arc and works out the distance by itself: it aims at where the other robot is. It takes off **16**.

### LAUNCH

![LAUNCH](imagenes/pieza_arma_1.png) ![LAUNCH](imagenes/arma_1.gif)

Straight and fast. It takes off **12**.

### SPIN

![SPIN](imagenes/pieza_arma_2.png) ![SPIN](imagenes/arma_2.gif)

Moves in loops and **is not used up when it hits**. It takes off **8**.

### WAVE

![WAVE](imagenes/pieza_arma_3.png) ![WAVE](imagenes/arma_3.gif)

Goes up and down in waves. It takes off **12**.


*In all four, player 1 is at level 7 and the second player does not move; the arm and the levels are set in memory.*

The strength in the table gains one point at level 3, two at 5 and three at 7. At those same levels **the number of shots you can have in the air** also grows, from one to four. Beware: if they are all out, the button still burns fuel and nothing comes out.

## The option (OPTION UNIT)

![the options in the workshop](imagenes/taller_opciones.png)

| | | What it does |
|---|---|---|
| ![ERG-T](imagenes/pieza_opcion_0.png) | **ERG-T** | 20 more life and fuel |
| ![ZENOQ](imagenes/pieza_opcion_1.png) | **ZENOQ.** | hits throw you half as far |
| ![BOOST](imagenes/pieza_opcion_2.png) | **BOOST.** | you jump higher: one dot more per frame at take-off |
| ![SHIELD](imagenes/pieza_opcion_3.png) | **SHIELD** | hits take off half |

ERG-T, BOOST. and SHIELD are checked in the emulator; ZENOQ. is read in the listing.

## What each level gives

Each level adds 16 life and fuel (you start with 100), and some speed and jump. From level 1 to level 8 you go from 100 life to 212, and walk almost twice as fast.
