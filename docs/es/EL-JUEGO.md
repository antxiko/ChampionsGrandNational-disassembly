# El juego

Una carrera de obstáculos a caballo: 7.220 metros, 30 obstáculos y 39 rivales. El caballo del jugador es el blanco.

![el principio](../imagenes/presentacion.gif)

*El título y las instrucciones.*

## La salida

![elegir la calle](../imagenes/eleccion.gif)

*El número da vueltas del 1 al 8 y se para con la barra: es la calle de salida.*

![la salida](../imagenes/salida.gif)

*Los ocho caballos entran en los cajones. Los otros 32 rivales ya van por delante.*

## Correr

**Izquierda y derecha son el látigo.** Cada pulsación sube la velocidad, y sin pulsar baja sola. Dejar la tecla apretada no sirve: hay que alternarlas, y cuanto más se corre, más deprisa.

![el látigo](../imagenes/latigo.gif)

*La velocidad cae al dejar de pulsar, y sube a golpes con la barra.*

La barra hace dos cosas. Sin obstáculo a la vista es un latigazo fuerte, a cambio de cansar al caballo. Con uno a la vista, salta.

| | Teclado | Mando |
|---|---|---|
| látigo | izquierda y derecha, alternadas | igual |
| subir de calle | A, o el cursor | arriba |
| bajar de calle | Z, o el cursor | abajo |
| saltar o latigazo | barra | botón |

**La fuerza** (POWER) empieza en 96 y solo baja: por correr, y 8 en cada caída. Si llega a cero, el caballo se cae y se acaba.

## Las caídas

![una caída](../imagenes/caida.gif)

*No saltar: al suelo tres segundos, y otra vez a caballo.*

También se cae por tocar a un rival o por salirse de la pista. Los rivales no se caen nunca.

![contra un rival](../imagenes/rival.gif) ![una curva](../imagenes/curva.gif)

*Un choque, y una curva tomada sin frenar.*

Hay dos caballos de reserva, y a los 10.000 puntos dan otro. La carrera se acaba al caerse sin reservas, sin fuerza o a los 500 segundos.

![GAME OVER](../imagenes/game_over.gif) ![el tiempo](../imagenes/tiempo_agotado.gif)

*Una caída sin reservas (**puestas a cero a mano** para la imagen), y 500 segundos sin moverse de la salida.*

![doblado](../imagenes/doblado.gif)

*Quien se queda atrás ve volver a los rivales: a los 174 segundos pasan otra vez, ahora en rojo.*

## La meta

![la meta](../imagenes/meta.gif)

*El final de una carrera ganada.*

- **El puesto**: 50.000 puntos el primero, 40.000 el segundo, 35.000, 30.000... hasta 500 para el 35.º. Del 36.º al 40.º, nada.
- **El tiempo**: 10 puntos por cada décima que falte para los 500 segundos.
- **Por el camino**: 10 cada 100 metros, y lo que valga cada obstáculo pasado limpio.

No hay segunda carrera.

## Una carrera sin fallos

Un programa la ha jugado con las teclas (`tools/partida.py`): 30 obstáculos limpios de 30, ninguna caída, primer puesto, 325 segundos y **113.910 puntos**. Pulsa a un ritmo que una persona no aguanta.

![29 limpios](../imagenes/veintinueve.gif)

*A partir del 29.º obstáculo limpio, cada uno vale 10.000 puntos en vez de los suyos.*

## La demostración

![la demostración](../imagenes/demostracion.gif)

*Siempre pierde: solo sabe saltar en cinco sitios, y se cae en el sexto obstáculo si no la tira antes un rival.*
