# Los obstáculos

Hay nueve clases (tabla en 0xDEE6). La altura es la que tiene que llevar el caballo mientras lo cruza, y el salto más alto llega a 15.

![los nueve](../imagenes/obstaculos.png)

| | Puntos | Altura | Qué es | Cuántos |
|---|---|---|---|---|
| ![0](../imagenes/obstaculo_0.png) | 500 | 11 | seto ancho | 4 |
| ![1](../imagenes/obstaculo_1.png) | 1.000 | 14 | seto ancho y alto | 4 |
| ![2](../imagenes/obstaculo_2.png) | 300 | 11 | seto estrecho | 10 |
| ![3](../imagenes/obstaculo_3.png) | 1.000 | 11 | seto ancho y agua | 2 |
| ![4](../imagenes/obstaculo_4.png) | 2.000 | 14 | seto ancho y alto, y agua | **0** |
| ![5](../imagenes/obstaculo_5.png) | 500 | 11 | seto estrecho y agua | 4 |
| ![6](../imagenes/obstaculo_6.png) | 3.000 | 11 | seto ancho y mucha agua | 1 |
| ![7](../imagenes/obstaculo_7.png) | 4.000 | 14 | seto ancho y alto, y mucha agua | 2 |
| ![8](../imagenes/obstaculo_8.png) | 1.000 | 11 | seto estrecho y mucha agua | 3 |

Si faltan de 1 a 4 puntos de altura, el caballo lo roza: pierde velocidad y no puntúa. Si faltan 5 o más, al suelo. Y si cae en el agua, chapotea: tampoco puntúa.

![rozar](../imagenes/roce.gif) ![el agua](../imagenes/chapoteo.gif)

## Los siete saltos

![los saltos](../imagenes/saltos.png)

*Hay uno por cada ocho puntos de velocidad, desde 40, y cuanto más deprisa, más alto y más largo.*

## Desde dónde saltar

Los puntos que tiene que haber entre el caballo y el obstáculo para pasarlo limpio. Sale de las tablas del juego (`tools/salto.py`) y se ha comprobado saltando las nueve clases.

| Velocidad | Seto ancho | Seto alto | Seto estrecho |
|---|---|---|---|
| menos de 72 | nunca | nunca | nunca |
| 72 a 79 | 32 a 41 | nunca | 32 a 46 |
| 80 a 87 | 36 a 44 | nunca | 36 a 49 |
| 88 a 93 | 31 a 54 | 41 a 44 | 31 a 59 |
| 94 y 95 | 34 a 67 | 46 a 55 | 34 a 72 |

O sea: los altos, los de 1.000 y 4.000 puntos, piden ir casi a tope.

## Saltados uno a uno

![0](../imagenes/salta_0.gif) ![1](../imagenes/salta_1.gif) ![2](../imagenes/salta_2.gif)

![3](../imagenes/salta_3.gif) ![4](../imagenes/salta_4.gif) ![5](../imagenes/salta_5.gif)

![6](../imagenes/salta_6.gif) ![7](../imagenes/salta_7.gif) ![8](../imagenes/salta_8.gif)

*En el mismo orden que la tabla. **El quinto está puesto a mano en la memoria**: en el recorrido no sale. En el octavo se pasa de 10.000 puntos y dan el caballo de regalo.*

## El recorrido

![el circuito](../imagenes/plano_obstaculos.png)

*El plano del juego, ampliado, con los 16 primeros obstáculos. Los números son nuestros.*

Los metros de cada uno, y lo que vale:

535 (300), 675 (300), 805 (500), 925 (300), 1085 (500), 1305 (1.000), 1435 (500), 1695 (300), 1855 (500), 2015 (1.000), 2165 (1.000), 2305 (4.000), 3015 (1.000), 3155 (300), 3415 (3.000), 3545 (1.000).

Después da otra vuelta y repite los catorce primeros en el mismo orden, 3.600 metros más allá.

## Las curvas

El caballo se abre solo hacia abajo, más cuanto más corre. Hay nueve. Siete se corrigen subiendo de calle; las otras dos, **de los metros 1730 a 1780 y 5330 a 5380**, no: a más de 80 de velocidad se abre más de lo que se puede subir. Hay que frenar o entrar por arriba.
