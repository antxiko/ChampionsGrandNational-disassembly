# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `grandnational.cas` (23,838 bytes, sha1 `29e573f4df2503f96c065329220435f16058cb6b`):

    make comprueba    # the sha256 of the dump
    make              # trace, listing, the tape rebuilt byte for byte and checks
    make test_juego   # the game tests (they need an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the races and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what runs
    make web          # the pages, with Jekyll

`make verify` reassembles the loader and the game, builds the tape again with them and compares the whole of it with the original.

## The figures

| | |
|---|---|
| bytes of the game | 23,264 |
| of them, code | 9,968 |
| and data, named | 13,296 |
| unidentified bytes | 0 |
| instructions | 4,835 |
| commented instructions | 2,323 (48.0%) |
| routines and labels | 441 |

864 frames of a whole race, drawn from the tape's data, are the same dot by dot as those of the game running. The positions come from the game; everything else, from the tape. The timing comes from counting cycles in our emulator: it has not been measured on an MSX.

## The race loop

`bucle_de_carrera` (0xCCE3) goes round every two frames, about 30 times a second: it looks at the whip (`velocidad_con_latigo`, 0xB6DE) and the button (`boton`, 0xBC7D), moves the 39 rivals (`mueve_un_rival`, 0xBF71), compares the height with the obstacle (`mira_choque`, 0xBD5C) and draws.

When there is no obstacle to draw there is time to spare, and the race would run in jerks. To hide it, `iguala_el_tiempo` (0xCEA0) uses it up by writing the same tile up to 34 times.

## The scroll, ready made

The MSX cannot move the background dot by dot. Here that is solved with memory: the trees come on the tape drawn eight times, each one shifted by a dot, and each obstacle in eight positions (0x9000 and 0xA820). The program only has to choose. A metre is eight dots.

The obstacles have 15 sprites on top, and the MSX only draws four per line: that is why you sometimes see a black box when a horse goes by. `manda_sprites` (0xB82B) sorts them so that whoever is lower down covers the rest.

## The rivals

Each has a 20-byte record: where it starts, how fast and in which lane (0xE677). `velocidad_del_rival` (0xC19A) changes their speed every so often, between 64 and 100, and slows them down on the sharp bends.

## The clock

It counts a tenth every six frames (`interrupcion`, 0xCE1A), which is right for a Japanese MSX, at 60 a second. On a European one, at 50, the game's 500 seconds would be 600 real ones. This is worked out, not tested.

## The memory

| Area | What is there |
|---|---|
| 0x8001 | the BASIC loader, 504 bytes |
| 0x8800-0x8D76 | the variables |
| 0x9000-0xB26F | the drawings |
| 0xB270-0xB2FF | the hidden message |
| 0xB300-0xDEE5 | the program |
| 0xDEE6-0xEADF | the tables: obstacles, course, texts, jumps, bends, rivals and bonuses |
