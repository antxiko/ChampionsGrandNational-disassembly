# The sound

Five tunes and 35 effects. The MP3s come from running the game's own player and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX.

| The tunes | |
|---|---|
| Choosing the lane (0xD8A4) | <audio controls src="audio/musica_eleccion.mp3"></audio> |
| "Good luck" (0xD8DF) | <audio controls src="audio/musica_buena_suerte.mp3"></audio> |
| The call to the start (0xD7D2) | <audio controls src="audio/musica_salida.mp3"></audio> |
| The finish (0xD82F) | <audio controls src="audio/musica_llegada.mp3"></audio> |
| GAME OVER (0xD918) | <audio controls src="audio/musica_game_over.mp3"></audio> |

The GAME OVER one does not play if you have reached the finish.

| The effects | |
|---|---|
| The hooves (0xD58A) | <audio controls src="audio/fx_galope.mp3"></audio> |
| Brushing the hedge (0xD594) | <audio controls src="audio/fx_roce.mp3"></audio> |
| The fall, 23 effects in a row (0xD5B9) | <audio controls src="audio/fx_caida.mp3"></audio> |
| Hitting the ground (0xD69F) | <audio controls src="audio/fx_golpe.mp3"></audio> |
| While the lane spins, three notes (0xD6B2) | <audio controls src="audio/fx_eleccion.mp3"></audio> |
| The stalls open (0xD6D0) | <audio controls src="audio/fx_cajones.mp3"></audio> |
| The water (0xD6E3) | <audio controls src="audio/fx_agua.mp3"></audio> |
| An obstacle cleared (0xD6F6) | <audio controls src="audio/fx_puntos.mp3"></audio> |
| The extra horse (0xD724) | <audio controls src="audio/fx_caballo_de_regalo.mp3"></audio> |
| 29 cleared (0xD752) | <audio controls src="audio/fx_29_limpios.mp3"></audio> |
| FIGHT (0xD7AD) | <audio controls src="audio/fx_fight.mp3"></audio> |

The title, the instructions and the demo are silent.

## How it is written

The tunes are text, like that of BASIC's `PLAY` command: letters for the notes and numbers for how long they last. The program has its own interpreter, and it has a bug: the dot, which should make a note last half as long again, **makes it last twice as long** (`calcula_duracion`, 0xD0EB).
