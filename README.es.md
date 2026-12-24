# Champions - Grand National - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Champions - Grand National** (Pony / Ponyca, 1984) para MSX, una cinta con un cargador en BASIC y un juego de 23.264 bytes en código máquina.

- **100 %** del binario explicado: 9.968 bytes de código y 13.296 de datos con nombre; ni un byte sin asignar.
- **48,0 %** de las instrucciones comentadas, 441 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los nueve obstáculos, desde dónde se saltan y el recorrido entero: [LOS OBSTÁCULOS](docs/es/LOS-OBSTACULOS.md).
- El mensaje para quien copie, el obstáculo que no sale y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en un Z80 escrito en Python.

La web: <https://antxiko.github.io/ChampionsGrandNational-disassembly/es/>
(en inglés: <https://antxiko.github.io/ChampionsGrandNational-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `grandnational.cas` (sha1 `29e573f4...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
