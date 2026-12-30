# The opponents

## The robots

They use the same parts as you, always with the first body. The 26 fights hold **89 robots**, of three kinds:

- **59 ordinary ones**, which shoot like you.
- **22 that only use the ray**; they walk at half speed and glow for one second before firing it.
- **8 with both**, all of them in buildings 23, 28, 29 and 31.

![the ray](imagenes/rayo.gif)

*The robot of building 12, with the ray brought forward from memory.*

The ray takes off **100 life**: all you have at level 1. The robot stands still while glowing, so there is time to jump.

Just out, they flash red for 128 frames without moving or shooting.

### How they think

Every 16 frames they look at how far you are, who has more life, more fuel and more experience, and whether anyone is in the air. With that they read two tables, a common one and another for each kind of legs, and decide what to press. **If there is a prize on screen, they forget about you and go for it.** *This is read from the listing, not measured in play.*

![a robot falls](imagenes/robot_cae.gif)

*The last hit is set in memory.*

## The ball

![the ball](imagenes/bola.gif)

It fires four bullets and, once they are gone, another four. It takes five shots. If you do not break it in 68 seconds **it blows up by itself**, and the next one comes out.

## The worm

![the worm](imagenes/gusano.gif)

It hops along to the left. If it touches you it takes off 16. It falls after five shots or touches, but many shots are wasted: the shot is used up and the worm does not notice. After 15 seconds it reaches the other side and **leaves**.

*The ball and the worm are set in memory in the place of the first opponent.*

## Omega

![Omega](imagenes/jefe.gif)

*Set in memory as the first opponent of the last building, with your life always full.*

Before him come **17 more opponents**: eight robots, six worms and three balls.

Omega opens and closes his eye every 256 frames, a little over four seconds. **He can only be hit for one second**, just after opening it, and that is when he fires bullets and a ray. The target is not the eye but **one of the three spots that open below it**, picked at random each time.

Each shot takes off 2 of his 255, whatever your arm: it takes **128**. Counted in the emulator.

![Omega falls](imagenes/jefe_cae.gif)

*The last hit is set in memory.*
