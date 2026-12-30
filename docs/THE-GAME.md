# The game

*Girly Block* is a robot fighting game for the MSX2. You build your robot from four parts and cross a map full of buildings; in each one a line of opponents is waiting. At the very top is the boss, **Omega**, who is holding a girl.

![the title](imagenes/titulo.png)

![a fight](imagenes/combate.gif)

*A fight, played with the keys. The parts, the level and the full life are set in memory, and bombs and prizes are removed.*

## The controls

| | In a fight | On the map |
|---|---|---|
| left and right | walk | walk |
| up | jump | walk |
| down | crouch, with tracks only; with HOVER, drop sooner | walk |
| space or button A | shoot; with up, diagonally | |
| STOP | pause, and STOP again to go on | |

Player 1 can use the cursor keys or the joystick in port 1. Player 2 needs a joystick in port 2. In the menus, RETURN or button B goes back.

## The bars

- **LIFE**. A hit leaves you safe for some 33 frames, a little over half a second. When the bar is empty **you are still standing**: it is the next hit that brings you down.
- **FUEL**. Every jump and every shot costs one point. With no fuel you cannot jump, and only one shot can be in the air.
- **LEVEL**, from one to eight squares. The red figure on the right is how far you are into the current level: every 32 points you go up one.

## What falls from the sky

![a bomb](imagenes/bomba.gif) ![a prize](imagenes/premio.gif)

*Both brought forward from memory.*

**Bombs** fall towards one of the two robots and break into two pieces; each piece takes off 12 life. The first takes a little over four seconds, and each one comes slightly sooner than the last, down to one per second.

**Prizes** cross the air about every eight and a half seconds, stop for one second and fall. A robot sometimes leaves one when it blows up. Each gives 16 life, 16 fuel and **one point of experience. It is the only way to go up a level**: winning fights gives nothing.

![the bricks](imagenes/ladrillos.gif)

**The bricks** go from side to side and carry you on top.

*Here the robot is placed on the brick from memory, and the opponent removed.*

## The modes

![the first menu](imagenes/menu.png) ![the one-player menu](imagenes/menu_uno.png)

- **BATTLE MODE**, for one player, is the whole game: the [map](THE-MAP.html).
- **CONSTRUCTION**, to [build the robot](THE-ROBOT.html).
- **PASSWORD**, to get one back.
- **LINKS**, to play by modem. [A story of its own](THE-NETWORK.html).

With two players, each picks a robot and they fight in the green street, with no map:

![two players](imagenes/dos_jugadores.gif)

*Both robots and their levels are set in memory.*

## The endings

You start with three lives. After losing a fight you choose between **CONTINUE** and **NEW GAME**. CONTINUE goes back to the menu with your robot and its level; entering BATTLE MODE again puts you at the door where you fell, with every building unvisited.

![continue](imagenes/continuar.png)

![on winning](imagenes/gana.png) ![on losing](imagenes/pierde.png)

![on losing the last life](imagenes/fin_de_partida.png)

*Each ending reached from memory.*

The game has not one word of Japanese: everything is in English, and *YOUR MISSION ENDED IN FAILED* is how the ROM puts it.
