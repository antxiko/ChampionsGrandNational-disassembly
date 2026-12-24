# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `grandnational.cas` (23.838 bytes, sha1 `29e573f4df2503f96c065329220435f16058cb6b`):

    make comprueba    # el sha256 del volcado
    make              # trazado, listado, la cinta montada byte a byte y comprobaciones
    make test_juego   # las pruebas del juego (necesitan una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las carreras y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla el cargador y el juego, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes del juego | 23.264 |
| de ellos, código | 9.968 |
| y datos, con nombre | 13.296 |
| bytes sin identificar | 0 |
| instrucciones | 4.835 |
| instrucciones comentadas | 2.323 (48,0 %) |
| rutinas y etiquetas | 441 |

864 cuadros de una carrera entera, dibujados con los datos de la cinta, son iguales punto por punto que los del juego ejecutado. Las posiciones salen de la partida; lo demás, de la cinta. El ritmo sale de contar ciclos en nuestro emulador: no está medido en un MSX.

## El bucle de la carrera

`bucle_de_carrera` (0xCCE3) da una vuelta cada dos cuadros, unas 30 por segundo: mira el látigo (`velocidad_con_latigo`, 0xB6DE), el botón (`boton`, 0xBC7D), mueve a los 39 rivales (`mueve_un_rival`, 0xBF71), compara la altura con el obstáculo (`mira_choque`, 0xBD5C) y pinta.

Cuando no hay obstáculo que pintar sobra tiempo, y la carrera iría a tirones. Para que no se note, `iguala_el_tiempo` (0xCEA0) lo gasta escribiendo la misma casilla hasta 34 veces.

## El movimiento, ya hecho

El MSX no sabe mover el fondo punto a punto. Aquí está resuelto con memoria: los árboles vienen en la cinta dibujados ocho veces, cada una corrida un punto, y cada obstáculo, en ocho posiciones (0x9000 y 0xA820). El programa solo tiene que elegir. Un metro son ocho puntos.

Los obstáculos llevan encima 15 sprites, y el MSX solo pinta cuatro por línea: por eso a veces se ve un recuadro negro cuando pasa un caballo. `manda_sprites` (0xB82B) los ordena para que quien va más abajo tape a los demás.

## Los rivales

Cada uno lleva una ficha de 20 bytes: dónde empieza, a qué velocidad y en qué calle (0xE677). `velocidad_del_rival` (0xC19A) les cambia la velocidad cada poco, entre 64 y 100, y los frena en las curvas cerradas.

## El reloj

Cuenta una décima cada seis cuadros (`interrupcion`, 0xCE1A), que es lo que toca en un MSX japonés, a 60 por segundo. En uno europeo, a 50, los 500 segundos del juego serían 600 de verdad. Esto está calculado, no probado.

## La memoria

| Zona | Qué hay |
|---|---|
| 0x8001 | el cargador en BASIC, 504 bytes |
| 0x8800-0x8D76 | las variables |
| 0x9000-0xB26F | los dibujos |
| 0xB270-0xB2FF | el mensaje escondido |
| 0xB300-0xDEE5 | el programa |
| 0xDEE6-0xEADF | las tablas: obstáculos, recorrido, textos, saltos, curvas, rivales y premios |
