# The game

A steeplechase: 7,220 metres, 30 obstacles and 39 rivals. The player's horse is the white one.

![the opening](imagenes/presentacion.gif)

*The title and the instructions.*

## The start

![choosing the lane](imagenes/eleccion.gif)

*The number spins from 1 to 8 and stops with the space bar: it is the starting lane.*

![the start](imagenes/salida.gif)

*The eight horses walk into the stalls. The other 32 rivals are already ahead.*

## Riding

**Left and right are the whip.** Each press raises the speed, and it drops by itself without them. Holding the key down is no use: you have to alternate them, and the faster you go, the quicker you have to press.

![the whip](imagenes/latigo.gif)

*The speed falls when you stop pressing, and jumps up with the space bar.*

The space bar does two things. With no obstacle in sight it is a hard crack of the whip, at the cost of tiring the horse. With one in sight, it jumps.

| | Keyboard | Joystick |
|---|---|---|
| whip | left and right, alternating | the same |
| lane up | A, or the cursor key | up |
| lane down | Z, or the cursor key | down |
| jump or whip | space | button |

**POWER** starts at 96 and only goes down: from running, and by 8 on every fall. If it reaches zero, the horse falls and it is all over.

## The falls

![a fall](imagenes/caida.gif)

*Not jumping: three seconds on the ground, and back in the saddle.*

You also fall by touching a rival or by running off the track. The rivals never fall.

![into a rival](imagenes/rival.gif) ![a bend](imagenes/curva.gif)

*A collision, and a bend taken without slowing down.*

There are two spare horses, and at 10,000 points you get another. The race ends when you fall with no spares, with no power left, or at 500 seconds.

![GAME OVER](imagenes/game_over.gif) ![time](imagenes/tiempo_agotado.gif)

*A fall with no spares (**set to zero by hand** for the picture), and 500 seconds without leaving the start.*

![lapped](imagenes/doblado.gif)

*Whoever stays behind sees the rivals come back: at 174 seconds they go past again, now in red.*

## The finish

![the finish](imagenes/meta.gif)

*The end of a race won.*

- **The place**: 50,000 points for first, 40,000 for second, 35,000, 30,000... down to 500 for 35th. From 36th to 40th, nothing.
- **The time**: 10 points for each tenth of a second short of 500.
- **Along the way**: 10 every 100 metres, and whatever each obstacle cleared is worth.

There is no second race.

## A faultless race

A program has played it with the keys (`tools/partida.py`): 30 obstacles cleared out of 30, no falls, first place, 325 seconds and **113,910 points**. It presses at a rate no person could keep up.

![29 cleared](imagenes/veintinueve.gif)

*From the 29th clean obstacle on, each one is worth 10,000 points instead of its own.*

## The demo

![the demo](imagenes/demostracion.gif)

*It always loses: it only knows how to jump in five places, and it falls at the sixth obstacle unless a rival brings it down first.*
