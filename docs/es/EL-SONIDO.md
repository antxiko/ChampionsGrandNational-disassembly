# El sonido

Cinco músicas y 35 efectos. Los MP3 salen de ejecutar el motor del juego y sintetizar lo que escribe en el chip de sonido (`tools/sonidos.py`): no están grabados de un MSX.

| Las músicas | |
|---|---|
| Elegir la calle (0xD8A4) | <audio controls src="../audio/musica_eleccion.mp3"></audio> |
| «Buena suerte» (0xD8DF) | <audio controls src="../audio/musica_buena_suerte.mp3"></audio> |
| La llamada de la salida (0xD7D2) | <audio controls src="../audio/musica_salida.mp3"></audio> |
| La llegada (0xD82F) | <audio controls src="../audio/musica_llegada.mp3"></audio> |
| GAME OVER (0xD918) | <audio controls src="../audio/musica_game_over.mp3"></audio> |

La de GAME OVER no suena si se ha llegado a la meta.

| Los efectos | |
|---|---|
| Los cascos (0xD58A) | <audio controls src="../audio/fx_galope.mp3"></audio> |
| Rozar el seto (0xD594) | <audio controls src="../audio/fx_roce.mp3"></audio> |
| La caída, 23 efectos seguidos (0xD5B9) | <audio controls src="../audio/fx_caida.mp3"></audio> |
| El golpe contra el suelo (0xD69F) | <audio controls src="../audio/fx_golpe.mp3"></audio> |
| Mientras gira la calle, tres notas (0xD6B2) | <audio controls src="../audio/fx_eleccion.mp3"></audio> |
| Se abren los cajones (0xD6D0) | <audio controls src="../audio/fx_cajones.mp3"></audio> |
| El agua (0xD6E3) | <audio controls src="../audio/fx_agua.mp3"></audio> |
| Un obstáculo limpio (0xD6F6) | <audio controls src="../audio/fx_puntos.mp3"></audio> |
| El caballo de regalo (0xD724) | <audio controls src="../audio/fx_caballo_de_regalo.mp3"></audio> |
| 29 limpios (0xD752) | <audio controls src="../audio/fx_29_limpios.mp3"></audio> |
| FIGHT (0xD7AD) | <audio controls src="../audio/fx_fight.mp3"></audio> |

El título, las instrucciones y la demostración son mudos.

## Cómo está escrita

Las músicas son textos, como los de la orden `PLAY` del BASIC: letras para las notas y números para lo que duran. El programa lleva su propio intérprete, y tiene un fallo: el puntillo, que debería alargar la nota una vez y media, **la hace durar el doble** (`calcula_duracion`, 0xD0EB).
