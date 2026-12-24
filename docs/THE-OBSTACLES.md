# The obstacles

There are nine kinds (table at 0xDEE6). The height is what the horse must have while crossing it, and the highest jump reaches 15.

![all nine](imagenes/obstaculos.png)

| | Points | Height | What it is | How many |
|---|---|---|---|---|
| ![0](imagenes/obstaculo_0.png) | 500 | 11 | wide hedge | 4 |
| ![1](imagenes/obstaculo_1.png) | 1,000 | 14 | wide, high hedge | 4 |
| ![2](imagenes/obstaculo_2.png) | 300 | 11 | narrow hedge | 10 |
| ![3](imagenes/obstaculo_3.png) | 1,000 | 11 | wide hedge and water | 2 |
| ![4](imagenes/obstaculo_4.png) | 2,000 | 14 | wide, high hedge and water | **0** |
| ![5](imagenes/obstaculo_5.png) | 500 | 11 | narrow hedge and water | 4 |
| ![6](imagenes/obstaculo_6.png) | 3,000 | 11 | wide hedge and a lot of water | 1 |
| ![7](imagenes/obstaculo_7.png) | 4,000 | 14 | wide, high hedge and a lot of water | 2 |
| ![8](imagenes/obstaculo_8.png) | 1,000 | 11 | narrow hedge and a lot of water | 3 |

If you are 1 to 4 dots short of the height, the horse brushes it: it loses speed and scores nothing. If you are 5 or more short, you go down. And if you land in the water, you splash: no points either.

![brushing it](imagenes/roce.gif) ![the water](imagenes/chapoteo.gif)

## The seven jumps

![the jumps](imagenes/saltos.png)

*There is one for every eight points of speed, from 40 up, and the faster, the higher and longer.*

## Where to jump from

The dots there must be between the horse and the obstacle to clear it. It comes from the game's own tables (`tools/salto.py`) and has been checked by jumping all nine kinds.

| Speed | Wide hedge | High hedge | Narrow hedge |
|---|---|---|---|
| under 72 | never | never | never |
| 72 to 79 | 32 to 41 | never | 32 to 46 |
| 80 to 87 | 36 to 44 | never | 36 to 49 |
| 88 to 93 | 31 to 54 | 41 to 44 | 31 to 59 |
| 94 and 95 | 34 to 67 | 46 to 55 | 34 to 72 |

In other words: the high ones, worth 1,000 and 4,000 points, call for almost top speed.

## Jumped one by one

![0](imagenes/salta_0.gif) ![1](imagenes/salta_1.gif) ![2](imagenes/salta_2.gif)

![3](imagenes/salta_3.gif) ![4](imagenes/salta_4.gif) ![5](imagenes/salta_5.gif)

![6](imagenes/salta_6.gif) ![7](imagenes/salta_7.gif) ![8](imagenes/salta_8.gif)

*In the same order as the table. **The fifth has been put in memory by hand**: it is not on the course. On the eighth the score goes over 10,000 and the extra horse is awarded.*

## The course

![the circuit](imagenes/plano_obstaculos.png)

*The game's map, enlarged, with the first 16 obstacles. The numbers are ours.*

The metre mark of each one, and what it is worth:

535 (300), 675 (300), 805 (500), 925 (300), 1085 (500), 1305 (1,000), 1435 (500), 1695 (300), 1855 (500), 2015 (1,000), 2165 (1,000), 2305 (4,000), 3015 (1,000), 3155 (300), 3415 (3,000), 3545 (1,000).

Then it goes round again and repeats the first fourteen in the same order, 3,600 metres further on.

## The bends

The horse drifts downwards by itself, more the faster it goes. There are nine. Seven are corrected by moving up a lane; the other two, **from metres 1730 to 1780 and 5330 to 5380**, are not: above a speed of 80 it drifts more than you can climb. You have to slow down or go in from the top.
