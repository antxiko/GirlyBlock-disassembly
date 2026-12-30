# Secrets and bugs

Everything on this page was checked by running the game, except where noted.

## The defence does not defend

The workshop shows a defence bar for each body: 100, 60, 200 and 250. And for every part, a weight.

![the bodies in the workshop](imagenes/taller_cuerpos.png)

**The fight uses neither.** With any of the four bodies the robot starts with the same life, speed and jump, and the whole program reads the body in just one place (`donde_esta_el_robot`, 0x5A37): to pick the drawing. The weight only moves the yellow bar of the workshop. Nor can it ever be too much: the weakest legs carry 160, and the three heaviest parts add up to exactly 160. The garage has a routine for going over the weight, and it is never reached. *The part about weight is read and added up, not run.*

The strength bar of the arms (HIT P.) also misleads: it shows 250, 100, 160 and 200, and what they really take off is 16, 12, 8 and 12.

## The score is not earned: it is worked out

The final SCORE is not added up during the game. It comes from this sum (`calcula_puntos`, 0x4338):

> (number of the last building × 256 + 256 − experience) × 8

So **the more experience, the fewer points**. Winning with a single point of experience gives 65,528, the most possible; with 255, 63,496. And with exactly zero, 63,488, the least: there the subtraction wraps around.

## The bombs cheat

The pieces of a bomb take 12 life off player 1 and player 2. **They do nothing to the robot driven by the machine** (`pedazo_da`, 0x6AA1).

## The free life

Experience goes up to 255. The next prize gives **an extra life** and takes you back to 224, the start of level 8. So at the top level every 32 prizes are a life, up to nine.

## The passwords

The password keeps the experience and the four parts. It keeps neither the building nor the lives. The first pair of letters is picked at random and scrambles the rest, so **the same robot has 255 different passwords**.

With experience 255, the highest level and one prize short of the free life:

| Legs | Body | Arm | Option | Password |
|---|---|---|---|---|
| 2-LEGS | IBV-07 | BOMBER | SHIELD | **BAEAW6ZX** |
| 4-LEGS | GRF-K2 | SPIN | SHIELD | **BAEATCW2** |
| HOVER | GRF-K2 | LAUNCH | BOOST. | **BAEAFYIR** |
| 2-LEGS | GRF-K2 | WAVE | ERG-T | **BAEACMFE** |
| BELT | GRF-K2 | LAUNCH | SHIELD | **BAEAEAHY** |

![typing the password](imagenes/pide_clave.png)

## The cartridge checks itself

When switched on it adds up the eight banks of the ROM and compares. If something is wrong the game starts all the same, but the first screen comes out **red on black instead of white on blue**:

![good](imagenes/presenta.png) ![bad](imagenes/suma_mal.png)

*The second is the same ROM with a single bit changed by us.*

## Drawings nobody ever sees

![unused drawings](imagenes/sin_usar.png)

Seven drawings are in the cartridge and no routine takes them to the screen. There are **a spider and its thread**, a fifth size of shot and four more. They are shown in the player's colours, because their own are unknown. *This is read in the listing: none of the copies to video memory includes them.*

There are also 37 spare map tiles, most of them street bends and crossings, and [three tunes and nine effects](THE-SOUND.html).
