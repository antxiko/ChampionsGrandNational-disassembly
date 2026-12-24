; ==========================================================================
; Champions - Grand National (Pony Inc., 1984)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ----------------------------------------------------------------------
; DATOS arboles: Los arboles, en ocho pasos de un pixel: 64 dibujos de 8 x 8
;   0x9000..0x9200  (512 bytes)

; ----------------------------------------------------------------------
; ===== LOS GRAFICOS =====
; ----------------------------------------------------------------------
DATA_arboles:
	defb 007h,01bh,02eh,05fh,07bh,0bdh,0f7h,0bbh	; 9000  ..._{...
	defb 0cbh,06fh,0bbh,0dfh,053h,02bh,002h,007h	; 9008  .o..S+..
	defb 0c0h,0b0h,068h,064h,0dch,066h,0beh,06ah	; 9010  ..hd.f.j
	defb 0f8h,0aah,0d2h,006h,0c4h,0a8h,080h,040h	; 9018  .......@
	defb 00eh,03fh,02eh,05fh,07bh,075h,0fdh,0f7h	; 9020  .?._{u..
	defb 0bbh,0ebh,0b7h,0dbh,067h,03fh,006h,00fh	; 9028  ....g?..
	defb 060h,0f8h,0d8h,07ch,0f4h,0dch,02ah,0eeh	; 9030  `..|..*.
	defb 07ah,0dah,032h,0e2h,044h,0f8h,080h,040h	; 9038  z.2.D..@
	defb 00fh,037h,05ch,0beh,0f7h,07ah,0efh,076h	; 9040  .7\..z.v
	defb 097h,0dfh,077h,0beh,0a7h,057h,005h,00eh	; 9048  ..w..W..
	defb 080h,060h,0d0h,0c8h,0b8h,0cch,07dh,0d5h	; 9050  .`....}.
	defb 0f1h,055h,0a5h,00dh,088h,050h,000h,080h	; 9058  .U...P..
	defb 01ch,07fh,05dh,0beh,0f7h,0ebh,0fah,0efh	; 9060  ..].....
	defb 076h,0d7h,06eh,0b7h,0ceh,07fh,00dh,01eh	; 9068  v.n.....
	defb 0c0h,0f0h,0b0h,0f8h,0e8h,0b9h,055h,0ddh	; 9070  ......U.
	defb 0f5h,0b4h,065h,0c5h,088h,0f0h,000h,080h	; 9078  ..e.....
	defb 01fh,06eh,0b9h,07dh,0efh,0f5h,0deh,0edh	; 9080  .n.}....
	defb 02fh,0beh,0efh,07ch,04fh,0aeh,00ah,01dh	; 9088  /..|O...
	defb 000h,0c0h,0a0h,091h,071h,099h,0fbh,0abh	; 9090  ....q...
	defb 0e2h,0abh,04ah,01bh,011h,0a0h,000h,000h	; 9098  ..J.....
	defb 039h,0ffh,0bbh,07dh,0efh,0d7h,0f4h,0dfh	; 90a0  9..}....
	defb 0edh,0afh,0dch,06fh,09dh,0ffh,01ah,03dh	; 90a8  ...o...=
	defb 080h,0e0h,060h,0f1h,0d1h,072h,0abh,0bah	; 90b0  ..`..r..
	defb 0ebh,069h,0cah,08bh,011h,0e0h,000h,000h	; 90b8  .i......
	defb 03eh,0ddh,073h,0fbh,0deh,0ebh,0bdh,0dbh	; 90c0  >.s.....
	defb 05fh,07dh,0deh,0f8h,09eh,05dh,014h,03ah	; 90c8  _}...].:
	defb 000h,081h,041h,022h,0e3h,033h,0f7h,057h	; 90d0  ..A".3.W
	defb 0c5h,057h,095h,036h,023h,041h,000h,000h	; 90d8  .W.6#A..
	defb 073h,0ffh,076h,0fbh,0dfh,0aeh,0e9h,0bfh	; 90e0  s.v.....
	defb 0dbh,05eh,0b9h,0dfh,03ah,0ffh,034h,07ah	; 90e8  .^..:.4z
	defb 000h,0c0h,0c1h,0e2h,0a3h,0e5h,057h,075h	; 90f0  ......Wu
	defb 0d6h,0d3h,095h,016h,022h,0c1h,000h,000h	; 90f8  ...."...
	defb 07ch,0bbh,0e6h,0f6h,0bdh,0d6h,07bh,0b6h	; 9100  |.....{.
	defb 0bfh,0fah,0bdh,0f0h,03ch,0bah,028h,074h	; 9108  ....<.(t
	defb 000h,003h,082h,045h,0c7h,067h,0efh,0afh	; 9110  ...E.g..
	defb 08bh,0aeh,02bh,06dh,046h,083h,000h,000h	; 9118  ..+mF...
	defb 0e6h,0ffh,0edh,0f7h,0bfh,05dh,0d2h,07eh	; 9120  .....].~
	defb 0b7h,0bdh,073h,0beh,074h,0ffh,068h,0f4h	; 9128  ..s.t.h.
	defb 000h,081h,082h,0c5h,047h,0cbh,0afh,0ebh	; 9130  ....G...
	defb 0ach,0a6h,02bh,02dh,045h,082h,000h,000h	; 9138  ..+-E...
	defb 0f8h,076h,0cdh,0ech,07bh,0ach,0f7h,06dh	; 9140  .v..{..m
	defb 07fh,0f5h,07ah,0e0h,078h,075h,050h,0e8h	; 9148  ..z.xuP.
	defb 001h,007h,005h,08bh,08fh,0ceh,0dfh,05eh	; 9150  .......^
	defb 017h,05dh,056h,0dbh,08ch,007h,000h,001h	; 9158  .]V.....
	defb 0cch,0ffh,0dbh,0efh,07eh,0bbh,0a5h,0fdh	; 9160  ....~...
	defb 06fh,07bh,0e6h,07ch,0e8h,0ffh,0d0h,0e8h	; 9168  o{.|....
	defb 000h,003h,005h,08bh,08fh,097h,05eh,0d7h	; 9170  ......^.
	defb 059h,04dh,057h,05bh,08ah,005h,000h,000h	; 9178  YMW[....
	defb 0f0h,0ech,09ah,0d9h,0f7h,059h,0efh,0dah	; 9180  .....Y..
	defb 0feh,0eah,0f4h,0c1h,0f1h,0eah,0a0h,0d0h	; 9188  ........
	defb 003h,00fh,00bh,017h,01eh,09dh,0bfh,0bdh	; 9190  ........
	defb 02eh,0bah,0adh,0b6h,019h,00fh,001h,003h	; 9198  ........
	defb 098h,0feh,0b6h,0dfh,0fdh,077h,04ah,0fbh	; 91a0  .....wJ.
	defb 0deh,0f6h,0cch,0f8h,0d1h,0feh,0a0h,0d0h	; 91a8  ........
	defb 001h,006h,00bh,017h,01eh,02fh,0bdh,0aeh	; 91b0  ...../..
	defb 0b2h,09bh,0aeh,0b7h,014h,00ah,000h,001h	; 91b8  ........
	defb 0e0h,0d8h,034h,0b2h,0eeh,0b3h,0dfh,0b5h	; 91c0  ..4.....
	defb 0fch,0d5h,0e9h,083h,0e2h,0d4h,040h,0a0h	; 91c8  ......@.
	defb 007h,01fh,017h,02fh,03dh,03ah,07eh,07bh	; 91d0  .../=:~{
	defb 05dh,075h,05bh,06dh,033h,01fh,003h,007h	; 91d8  ]u[m3...
	defb 030h,0fch,06ch,0beh,0fah,0eeh,095h,0f7h	; 91e0  0.l.....
	defb 0bdh,0edh,099h,0f1h,0a2h,0fch,040h,0a0h	; 91e8  ......@.
	defb 003h,00dh,017h,02fh,03dh,05eh,07bh,05dh	; 91f0  .../=^{]
	defb 065h,037h,05dh,06fh,029h,015h,001h,003h	; 91f8  e7]o)...

; ----------------------------------------------------------------------
; DATOS letras: El alfabeto del juego: 64 letras de 8 x 8
;   0x9200..0x9400  (512 bytes)
DATA_letras:
	defb 038h,04ch,0c6h,0c6h,0c6h,064h,038h,000h	; 9200  8L...d8.
	defb 018h,038h,018h,018h,018h,018h,03ch,000h	; 9208  .8....<.
	defb 07ch,0c6h,006h,01ch,070h,0c0h,0feh,000h	; 9210  |...p...
	defb 07ch,0c6h,006h,01ch,006h,0c6h,07ch,000h	; 9218  |.....|.
	defb 01ch,03ch,06ch,0cch,0cch,0feh,00ch,000h	; 9220  .<l.....
	defb 0feh,0c0h,0fch,006h,006h,0c6h,07ch,000h	; 9228  ......|.
	defb 03ch,060h,0c0h,0fch,0c6h,0c6h,07ch,000h	; 9230  <`....|.
	defb 0feh,0c6h,006h,00ch,018h,030h,030h,000h	; 9238  .....00.
	defb 07ch,0c6h,0c6h,07ch,0c6h,0c6h,07ch,000h	; 9240  |..|..|.
	defb 07ch,0c6h,0c6h,07eh,006h,00ch,078h,000h	; 9248  |..~..x.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9250  ........
	defb 038h,06ch,0c6h,0c6h,0feh,0c6h,0c6h,000h	; 9258  8l......
	defb 0fch,0c6h,0c6h,0fch,0c6h,0c6h,0fch,000h	; 9260  ........
	defb 03ch,066h,0c0h,0c0h,0c0h,066h,03ch,000h	; 9268  <f...f<.
	defb 0f8h,0cch,0c6h,0c6h,0c6h,0cch,0f8h,000h	; 9270  ........
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0feh,000h	; 9278  ........
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0c0h,000h	; 9280  ........
	defb 03ch,066h,0c0h,0ceh,0c6h,066h,03eh,000h	; 9288  <f...f>.
	defb 0c6h,0c6h,0c6h,0feh,0c6h,0c6h,0c6h,000h	; 9290  ........
	defb 07eh,018h,018h,018h,018h,018h,07eh,000h	; 9298  ~.....~.
	defb 006h,006h,006h,006h,0c6h,0c6h,07ch,000h	; 92a0  ......|.
	defb 0c6h,0cch,0d8h,0f0h,0d8h,0cch,0c6h,000h	; 92a8  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0feh,000h	; 92b0  ........
	defb 0c6h,0eeh,0feh,0feh,0d6h,0c6h,0c6h,000h	; 92b8  ........
	defb 0c6h,0e6h,0f6h,0feh,0deh,0ceh,0c6h,000h	; 92c0  ........
	defb 07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h	; 92c8  |.....|.
	defb 0fch,0c6h,0c6h,0c6h,0fch,0c0h,0c0h,000h	; 92d0  ........
	defb 07ch,0c6h,0c6h,0c6h,0d6h,0cch,07ah,000h	; 92d8  |.....z.
	defb 0fch,0c6h,0c6h,0c6h,0fch,0cch,0c6h,000h	; 92e0  ........
	defb 07ch,0c6h,0c0h,07ch,006h,0c6h,07ch,000h	; 92e8  |..|..|.
	defb 07eh,018h,018h,018h,018h,018h,018h,000h	; 92f0  ~.......
	defb 0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h	; 92f8  ......|.
	defb 0c6h,0c6h,0c6h,0c6h,06ch,038h,010h,000h	; 9300  ....l8..
	defb 0c6h,0c6h,0d6h,0feh,0feh,0eeh,0c6h,000h	; 9308  ........
	defb 0c6h,0eeh,07ch,038h,07ch,0eeh,0c6h,000h	; 9310  ..|8|...
	defb 066h,066h,066h,03ch,018h,018h,018h,000h	; 9318  fff<....
	defb 07eh,006h,00ch,018h,030h,060h,07eh,000h	; 9320  ~...0`~.
	defb 000h,000h,000h,000h,000h,018h,018h,000h	; 9328  ........
	defb 006h,00eh,00ch,018h,010h,000h,040h,000h	; 9330  ......@.
	defb 000h,000h,000h,07ch,000h,000h,000h,000h	; 9338  ...|....
	defb 000h,000h,0feh,0dbh,0dbh,0dbh,0dbh,000h	; 9340  ........
	defb 000h,0c0h,060h,07ch,07ah,088h,044h,000h	; 9348  ..`|z.D.
	defb 00ch,018h,030h,030h,030h,018h,00ch,000h	; 9350  ..000...
	defb 060h,030h,018h,018h,018h,030h,060h,000h	; 9358  `0...0`.
	defb 000h,000h,000h,007h,00fh,01ch,018h,018h	; 9360  ........
	defb 000h,000h,000h,0e0h,0f0h,038h,018h,018h	; 9368  .....8..
	defb 018h,018h,01ch,00fh,007h,000h,000h,000h	; 9370  ........
	defb 018h,018h,038h,0f0h,0e0h,000h,000h,000h	; 9378  ..8.....
	defb 000h,000h,000h,0ffh,0ffh,000h,000h,000h	; 9380  ........
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; 9388  ........
	defb 010h,030h,07eh,0feh,07eh,030h,010h,000h	; 9390  .0~.~0..
	defb 010h,018h,0fch,0feh,0fch,018h,010h,000h	; 9398  ........
	defb 000h,044h,028h,010h,028h,044h,000h,000h	; 93a0  .D(.(D..
	defb 014h,034h,02ch,028h,000h,000h,000h,000h	; 93a8  .4,(....
	defb 008h,008h,018h,010h,000h,000h,000h,000h	; 93b0  ........
	defb 010h,038h,07ch,0feh,038h,038h,038h,000h	; 93b8  .8|.888.
	defb 038h,038h,038h,0feh,07ch,038h,010h,000h	; 93c0  888.|8..
	defb 030h,0fch,030h,0fch,030h,030h,030h,000h	; 93c8  0.0.000.
	defb 060h,0fch,06ch,06ch,06ch,0cch,0cch,000h	; 93d0  `.lll...
	defb 07ch,06ch,0cch,00ch,00ch,018h,070h,000h	; 93d8  |l....p.
	defb 060h,0feh,066h,064h,060h,060h,03ch,000h	; 93e0  `.fd``<.
	defb 00ch,00ch,018h,030h,0d8h,018h,018h,000h	; 93e8  ...0....
	defb 04ch,0feh,04ch,04ch,00ch,018h,070h,000h	; 93f0  L.LL..p.
	defb 000h,000h,000h,000h,000h,000h,07ch,000h	; 93f8  ......|.

; ----------------------------------------------------------------------
; DATOS obstaculos_y_hierba: 51 dibujos: los obstaculos por pasos de un pixel,
;   el agua y las matas de hierba
;   0x9400..0x9598  (408 bytes)
DATA_obstaculos_y_hierba:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9400  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 9408  ........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 9410  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; 9418  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 9420  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 9428  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 9430  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 9438  ........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 9440  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; 9448  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 9450  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 9458  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 9460  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 9468  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9470  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 9478  ........
	defb 0ffh,0feh,0ffh,0feh,0ffh,0feh,0ffh,0feh	; 9480  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9488  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 9490  ........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 9498  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; 94a0  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 94a8  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 94b0  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 94b8  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 94c0  ........
	defb 0ffh,0feh,0ffh,0feh,0ffh,0feh,0ffh,0feh	; 94c8  ........
	defb 0ffh,0fch,0ffh,0fch,0ffh,0fch,0ffh,0fch	; 94d0  ........
	defb 0feh,0f8h,0feh,0f8h,0feh,0f8h,0feh,0f8h	; 94d8  ........
	defb 0fch,0f0h,0fch,0f0h,0fch,0f0h,0fch,0f0h	; 94e0  ........
	defb 0f8h,0e0h,0f8h,0e0h,0f8h,0e0h,0f8h,0e0h	; 94e8  ........
	defb 0f0h,0c0h,0f0h,0c0h,0f0h,0c0h,0f0h,0c0h	; 94f0  ........
	defb 0e0h,080h,0e0h,080h,0e0h,080h,0e0h,080h	; 94f8  ........
	defb 0c0h,000h,0c0h,000h,0c0h,000h,0c0h,000h	; 9500  ........
	defb 080h,000h,080h,000h,080h,000h,080h,000h	; 9508  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9510  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9518  ........
	defb 000h,000h,010h,094h,054h,068h,000h,000h	; 9520  ....Th..
	defb 000h,000h,000h,001h,000h,000h,000h,000h	; 9528  ........
	defb 000h,000h,020h,028h,0a8h,0d0h,000h,000h	; 9530  .. (....
	defb 000h,000h,000h,002h,001h,001h,000h,000h	; 9538  ........
	defb 000h,000h,040h,050h,050h,0a0h,000h,000h	; 9540  ..@PP...
	defb 000h,000h,000h,004h,002h,003h,000h,000h	; 9548  ........
	defb 000h,000h,080h,0a0h,0a0h,040h,000h,000h	; 9550  .....@..
	defb 000h,000h,001h,009h,005h,006h,000h,000h	; 9558  ........
	defb 000h,000h,000h,040h,040h,080h,000h,000h	; 9560  ...@@...
	defb 000h,000h,002h,012h,00ah,00dh,000h,000h	; 9568  ........
	defb 000h,000h,000h,080h,080h,000h,000h,000h	; 9570  ........
	defb 000h,000h,004h,025h,015h,01ah,000h,000h	; 9578  ...%....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9580  ........
	defb 000h,000h,008h,04ah,02ah,034h,000h,000h	; 9588  ...J*4..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9590  ........

; ----------------------------------------------------------------------
; DATOS colores_de_obstaculos: Los colores de esos 51 dibujos, uno por linea
;   0x9598..0x9730  (408 bytes)
DATA_colores_de_obstaculos:
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 9598  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 95a0  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 95a8  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 95b0  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 95b8  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 95c0  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 95c8  ........
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 95d0  ........
	defb 017h,017h,017h,017h,017h,017h,017h,017h	; 95d8  ........
	defb 017h,017h,017h,017h,017h,017h,017h,017h	; 95e0  ........
	defb 017h,017h,017h,017h,017h,017h,017h,017h	; 95e8  ........
	defb 017h,017h,017h,017h,017h,017h,017h,017h	; 95f0  ........
	defb 017h,017h,017h,017h,017h,017h,017h,017h	; 95f8  ........
	defb 017h,017h,017h,017h,017h,017h,017h,017h	; 9600  ........
	defb 017h,017h,017h,017h,017h,017h,017h,017h	; 9608  ........
	defb 017h,017h,017h,017h,017h,017h,017h,017h	; 9610  ........
	defb 017h,017h,017h,017h,017h,017h,017h,017h	; 9618  ........
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 9620  ........
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 9628  ........
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 9630  ........
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 9638  ........
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 9640  ........
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 9648  ........
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 9650  ........
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; 9658  ........
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 9660  ||||||||
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 9668  ||||||||
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 9670  ||||||||
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 9678  ||||||||
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 9680  ||||||||
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 9688  ||||||||
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 9690  ||||||||
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 9698  ||||||||
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 96a0  ||||||||
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 96a8  ||||||||
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 96b0  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 96b8  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 96c0  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 96c8  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 96d0  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 96d8  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 96e0  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 96e8  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 96f0  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 96f8  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 9700  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 9708  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 9710  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 9718  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 9720  <<<<<<<<
	defb 03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch	; 9728  <<<<<<<<

; ----------------------------------------------------------------------
; DATOS plano_salida: Los tres primeros puntos del plano: X, Y. Solo se pasa
;   por ellos en la salida
;   0x9730..0x9736  (6 bytes)
DATA_plano_salida:
	defb 000h,0abh	; 9730
	defb 002h,0abh	; 9732
	defb 005h,0abh	; 9734

; ----------------------------------------------------------------------
; DATOS plano_vuelta: Los puntos de la vuelta: X, Y de la marca, uno cada 50
;   metros
;   0x9736..0x97b2  (124 bytes)
DATA_plano_vuelta:
	defb 007h,0abh	; 9736
	defb 00ah,0abh	; 9738
	defb 00ch,0abh	; 973a
	defb 00fh,0abh	; 973c
	defb 011h,0abh	; 973e
	defb 014h,0abh	; 9740
	defb 016h,0abh	; 9742
	defb 019h,0abh	; 9744
	defb 01bh,0abh	; 9746
	defb 01eh,0abh	; 9748
	defb 020h,0abh	; 974a
	defb 023h,0abh	; 974c
	defb 025h,0abh	; 974e
	defb 028h,0abh	; 9750
	defb 02ah,0abh	; 9752
	defb 02dh,0abh	; 9754
	defb 02fh,0abh	; 9756
	defb 032h,0abh	; 9758
	defb 034h,0abh	; 975a
	defb 037h,0abh	; 975c
	defb 039h,0abh	; 975e
	defb 03ch,0abh	; 9760
	defb 03eh,0abh	; 9762
	defb 041h,0abh	; 9764
	defb 043h,0abh	; 9766
	defb 045h,0abh	; 9768
	defb 047h,0abh	; 976a
	defb 049h,0a8h	; 976c
	defb 04ah,0a7h	; 976e
	defb 04bh,0a5h	; 9770
	defb 04ch,0a3h	; 9772
	defb 04ch,0a2h	; 9774
	defb 04ch,09eh	; 9776
	defb 04bh,09ch	; 9778
	defb 049h,09bh	; 977a
	defb 046h,099h	; 977c
	defb 044h,097h	; 977e
	defb 042h,096h	; 9780
	defb 03fh,094h	; 9782
	defb 03dh,093h	; 9784
	defb 03bh,092h	; 9786
	defb 038h,090h	; 9788
	defb 035h,08eh	; 978a
	defb 033h,08dh	; 978c
	defb 031h,08bh	; 978e
	defb 02fh,08ah	; 9790
	defb 02dh,089h	; 9792
	defb 02bh,088h	; 9794
	defb 02ah,087h	; 9796
	defb 029h,086h	; 9798
	defb 028h,086h	; 979a
	defb 026h,085h	; 979c
	defb 025h,085h	; 979e
	defb 023h,084h	; 97a0
	defb 021h,084h	; 97a2
	defb 01eh,086h	; 97a4
	defb 01ch,087h	; 97a6
	defb 019h,089h	; 97a8
	defb 016h,08bh	; 97aa
	defb 014h,08dh	; 97ac
	defb 013h,08eh	; 97ae
	defb 010h,090h	; 97b0

; ----------------------------------------------------------------------
; DATOS plano_fin_de_vuelta: El final de la vuelta, hasta empalmar con el
;   principio
;   0x97b2..0x97c6  (20 bytes)
DATA_plano_fin_de_vuelta:
	defb 00eh,093h	; 97b2
	defb 00ch,096h	; 97b4
	defb 00ch,098h	; 97b6
	defb 00ah,09bh	; 97b8
	defb 009h,09eh	; 97ba
	defb 009h,09fh	; 97bc
	defb 008h,0a1h	; 97be
	defb 006h,0a4h	; 97c0
	defb 005h,0a6h	; 97c2
	defb 004h,0a8h	; 97c4

; ----------------------------------------------------------------------
; DATOS plano_recta_de_meta: La recta de meta: la segunda vez se va por aqui
;   0x97c6..0x97d8  (18 bytes)
DATA_plano_recta_de_meta:
	defb 00dh,092h	; 97c6
	defb 00ah,094h	; 97c8
	defb 009h,096h	; 97ca
	defb 007h,098h	; 97cc
	defb 006h,09ah	; 97ce
	defb 006h,09ch	; 97d0
	defb 004h,09eh	; 97d2
	defb 003h,0a1h	; 97d4
	defb 001h,0a4h	; 97d6

; ----------------------------------------------------------------------
; DATOS plano_meta: La meta, dos veces, y el final de la lista
;   0x97d8..0x97e0  (8 bytes)
DATA_plano_meta:
	defb 001h,0a4h	; 97d8
	defb 001h,0a4h	; 97da
	defb 0ffh,0ffh	; 97dc
	defb 0ffh,0ffh	; 97de

; ----------------------------------------------------------------------
; DATOS plano_del_circuito: El dibujo del circuito, 10 x 6 casillas
;   0x97e0..0x99c0  (480 bytes)
DATA_plano_del_circuito:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 97e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 97e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 97f0  ........
	defb 000h,000h,000h,000h,000h,000h,003h,007h	; 97f8  ........
	defb 000h,000h,000h,000h,000h,0fch,0ffh,083h	; 9800  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h	; 9808  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9810  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9818  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9820  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9828  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9830  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9838  ........
	defb 000h,000h,000h,002h,002h,007h,04eh,01ch	; 9840  ......N.
	defb 00eh,03ch,070h,0e0h,040h,000h,040h,000h	; 9848  .<p.@.@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9850  ........
	defb 0f0h,038h,00eh,007h,001h,000h,000h,000h	; 9858  .8......
	defb 000h,000h,000h,080h,0e8h,040h,018h,04eh	; 9860  .....@.N
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9868  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9870  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9878  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9880  ........
	defb 000h,000h,003h,007h,00fh,03fh,07eh,0eeh	; 9888  .....?~.
	defb 058h,0e0h,0d0h,0c0h,080h,000h,000h,000h	; 9890  X.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9898  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 98a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 98a8  ........
	defb 007h,001h,000h,000h,000h,000h,000h,000h	; 98b0  ........
	defb 090h,0c0h,010h,0b8h,00eh,007h,001h,000h	; 98b8  ........
	defb 000h,000h,000h,000h,000h,0a0h,080h,030h	; 98c0  .......0
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 98c8  ........
	defb 000h,001h,001h,003h,003h,007h,006h,00eh	; 98d0  ........
	defb 0cch,0dch,09ch,098h,038h,030h,088h,060h	; 98d8  ....80.`
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 98e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 98e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 98f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 98f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9900  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9908  ........
	defb 0b8h,00eh,007h,003h,000h,001h,000h,000h	; 9910  ........
	defb 000h,040h,000h,040h,060h,038h,01ch,00eh	; 9918  .@.@`8..
	defb 00ch,01ch,019h,039h,034h,073h,067h,006h	; 9920  ...94sg.
	defb 0e0h,0c0h,0c0h,080h,040h,000h,000h,000h	; 9928  ....@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9930  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9938  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9940  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9948  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9950  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9958  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9960  ........
	defb 00eh,011h,00eh,00ch,00ch,01ch,018h,038h	; 9968  .......8
	defb 00eh,00ch,00eh,007h,0ffh,0ffh,000h,000h	; 9970  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,000h,000h	; 9978  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,000h,000h	; 9980  ........
	defb 000h,000h,000h,008h,0f7h,0f7h,008h,000h	; 9988  ........
	defb 000h,000h,000h,010h,0efh,0efh,010h,000h	; 9990  ........
	defb 000h,000h,000h,020h,0dfh,0dfh,020h,000h	; 9998  ... .. .
	defb 000h,000h,000h,040h,0bfh,0bfh,040h,000h	; 99a0  ...@..@.
	defb 000h,000h,000h,040h,0bfh,0bfh,040h,000h	; 99a8  ...@..@.
	defb 000h,001h,000h,020h,0dfh,0dfh,020h,000h	; 99b0  ... .. .
	defb 030h,070h,020h,080h,0d0h,080h,000h,000h	; 99b8  0p .....

; ----------------------------------------------------------------------
; DATOS sprites_1: Los sprites 0x00 a 0x7C, de 16 x 16: postes, cajones,
;   puntos, carteles y salpicadura
;   0x99c0..0x9dc0  (1024 bytes)
DATA_sprites_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 99c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01dh,01fh,017h,01fh	; 99d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 99e0  ................
	defb 01fh,01fh,01fh,01dh,01fh,017h,01fh,01fh,01fh,01fh,01fh,01dh,01fh,017h,01fh,01fh	; 99f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a00  ................
	defb 01fh,01fh,01fh,01dh,01fh,017h,01fh,01fh,000h,000h,000h,000h,000h,000h,000h,000h	; 9a10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01bh,03fh,06fh,07fh	; 9a30  .............?o.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a40  ................
	defb 07fh,07fh,07fh,07fh,07bh,07fh,06fh,07fh,07fh,07fh,07fh,07fh,07bh,07fh,06fh,07fh	; 9a50  ....{.o.....{.o.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a60  ................
	defb 07fh,07fh,07fh,07fh,07bh,07fh,06fh,07fh,000h,000h,000h,000h,000h,000h,000h,000h	; 9a70  ....{.o.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03bh,077h,03fh	; 9a90  .............;w?
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9aa0  ................
	defb 07fh,03bh,07fh,02fh,07fh,03bh,077h,03fh,07fh,03bh,07fh,02fh,07fh,03bh,077h,03fh	; 9ab0  .;./.;w?.;./.;w?
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ac0  ................
	defb 07fh,03bh,07fh,02fh,07fh,03bh,077h,03fh,000h,000h,000h,000h,000h,000h,000h,000h	; 9ad0  .;./.;w?........
	defb 000h,000h,000h,007h,01dh,03ah,06eh,0fbh,0f4h,0aah,0fdh,0d2h,0bdh,0fah,0d7h,0b9h	; 9ae0  .....:n.........
	defb 000h,000h,000h,0f0h,058h,068h,0d0h,058h,0a8h,0e8h,038h,0c8h,070h,0a8h,048h,038h	; 9af0  ....Xh.X..8.p.H8
	defb 0fch,0dbh,0b7h,0f8h,0f3h,0fch,0ebh,0b9h,076h,0fbh,0ddh,0f4h,079h,0e6h,0dah,0fdh	; 9b00  ........v...y...
	defb 0d8h,048h,038h,0c8h,098h,060h,0a8h,028h,098h,068h,028h,088h,078h,0a0h,0a8h,058h	; 9b10  .H8..`.(.h(.x..X
	defb 0fch,0dbh,0b7h,0f8h,0f3h,0fch,0ebh,0b9h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b20  ................
	defb 0d8h,048h,038h,0c8h,098h,060h,0a8h,028h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b30  .H8..`.(........
	defb 000h,000h,007h,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b40  ....?...........
	defb 000h,000h,0f0h,0f8h,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 9b50  ................
	defb 000h,000h,002h,00ch,014h,038h,072h,0dch,0b4h,0e8h,052h,09ch,0b4h,068h,0d2h,09ch	; 9b60  .....8r...R..h..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b70  ................
	defb 0b4h,068h,0d2h,09ch,034h,0e8h,0d2h,01ch,0b4h,0e8h,052h,09ch,0b4h,068h,0d2h,09ch	; 9b80  .h..4.....R..h..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b90  ................
	defb 0b4h,068h,0d2h,09ch,034h,0e8h,0d2h,01ch,000h,000h,000h,000h,000h,000h,000h,000h	; 9ba0  .h..4...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bb0  ................
	defb 000h,000h,00eh,03eh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 9bc0  ...>............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bd0  ................
	defb 0fch,0aah,055h,02ah,055h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9be0  ..U*U...........
	defb 070h,070h,070h,0f0h,030h,050h,060h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 9bf0  ppp.0P`ppppppppp
	defb 0fch,0aah,055h,02ah,055h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c00  ..U*U...........
	defb 000h,000h,07ch,082h,07dh,07eh,03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c10  ..|.}~?.........
	defb 031h,04ah,00ah,032h,00ah,04ah,031h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c20  1J.2.J1.........
	defb 08ch,052h,052h,052h,052h,052h,08ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c30  .RRRRR..........
	defb 079h,042h,072h,00ah,00ah,04ah,031h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c40  yBr..J1.........
	defb 08ch,052h,052h,052h,052h,052h,08ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c50  .RRRRR..........
	defb 013h,014h,014h,014h,014h,014h,013h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c60  ................
	defb 06ch,092h,092h,092h,092h,092h,06ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c70  l.....l.........
	defb 0e3h,014h,014h,064h,084h,084h,0f3h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c80  ...d............
	defb 06ch,092h,092h,092h,092h,092h,06ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c90  l.....l.........
	defb 063h,094h,014h,064h,014h,094h,063h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ca0  c..d..c.........
	defb 06ch,092h,092h,092h,092h,092h,06ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cb0  l.....l.........
	defb 033h,054h,094h,094h,094h,0fch,013h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cc0  3T..............
	defb 06ch,092h,092h,092h,092h,092h,06ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cd0  l.....l.........
	defb 0ebh,08ah,0eah,08ah,08ah,08bh,000h,000h,047h,0aah,04eh,048h,05fh,07bh,03ch,03fh	; 9ce0  ........G.NH_{<?
	defb 0afh,02ah,02ah,0bah,0aah,0aah,000h,000h,070h,0a8h,0e9h,089h,0fah,0dch,03ch,0fch	; 9cf0  .**.....p.....<.
	defb 025h,045h,0f5h,0f7h,042h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d00  %E..B"..........
	defb 075h,055h,055h,055h,055h,077h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d10  uUUUUw..........
	defb 0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,010h,042h,005h,01ah,007h	; 9d40  ............B...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,0a0h,040h,0a8h,0d0h	; 9d50  .............@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,010h,002h,005h	; 9d60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,0c0h,028h,090h	; 9d70  ............ .(.
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 9d80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d90  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; 9da0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9db0  ................

; ----------------------------------------------------------------------
; DATOS herradura: Trozos de la herradura del puesto
;   0x9dc0..0x9ec0  (256 bytes)
DATA_herradura:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9dc0  ........
	defb 000h,000h,001h,003h,007h,007h,00fh,00fh	; 9dc8  ........
	defb 000h,000h,000h,000h,001h,007h,00fh,01fh	; 9dd0  ........
	defb 07fh,0ffh,0cfh,0cfh,0fch,0f0h,0f0h,0e0h	; 9dd8  ........
	defb 000h,000h,000h,01fh,0ffh,0ffh,09fh,09fh	; 9de0  ........
	defb 0ffh,0ffh,0e0h,000h,000h,000h,000h,000h	; 9de8  ........
	defb 000h,000h,07fh,0ffh,0ffh,0cfh,0cfh,0ffh	; 9df0  ........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; 9df8  ........
	defb 00fh,00eh,00eh,00fh,007h,007h,007h,003h	; 9e00  ........
	defb 003h,001h,001h,000h,000h,000h,000h,038h	; 9e08  .......8
	defb 0e0h,060h,060h,0e0h,0e0h,0f0h,0f0h,0f8h	; 9e10  .``.....
	defb 098h,098h,0fch,0fch,0fch,07eh,07eh,066h	; 9e18  .....~~f
	defb 000h,000h,0feh,0ffh,0ffh,0f3h,0f3h,0ffh	; 9e20  ........
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; 9e28  ........
	defb 000h,000h,000h,0f8h,0ffh,0ffh,0f9h,0f9h	; 9e30  ........
	defb 0ffh,0ffh,007h,000h,000h,000h,000h,000h	; 9e38  ........
	defb 000h,000h,000h,000h,080h,0e0h,0f0h,0f8h	; 9e40  ........
	defb 0feh,0ffh,0f3h,0f3h,03fh,00fh,00fh,007h	; 9e48  ....?...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9e50  ........
	defb 000h,000h,080h,0c0h,0e0h,0e0h,0f0h,0f0h	; 9e58  ........
	defb 007h,006h,006h,007h,007h,00fh,00fh,01fh	; 9e60  ........
	defb 019h,019h,03fh,03fh,03fh,07eh,07eh,066h	; 9e68  ..???~~f
	defb 0f0h,070h,070h,0f0h,0e0h,0e0h,0e0h,0c0h	; 9e70  .pp.....
	defb 0c0h,080h,080h,000h,000h,000h,000h,01ch	; 9e78  ........
	defb 07fh,07fh,079h,079h,03fh,00fh,000h,000h	; 9e80  ..yy?...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9e88  ........
	defb 0e6h,0feh,0fch,0fch,0f8h,0e0h,000h,000h	; 9e90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9e98  ........
	defb 067h,07fh,03fh,03fh,01fh,007h,000h,000h	; 9ea0  g.??....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9ea8  ........
	defb 0feh,0feh,09eh,09eh,0fch,0f0h,000h,000h	; 9eb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9eb8  ........

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Las diez cifras de dos casillas de alto, un hueco y el
;   caracter "puesto" (4 casillas). 0xC63E carga del 1 al 8
;   0x9ec0..0x9f90  (208 bytes)
DATA_cifras_grandes:
	defb 038h,07ch,0ceh,0c6h,0c6h,0c6h,0c6h,0c6h	; 9ec0  8|......
	defb 0c6h,0c6h,0c6h,0e6h,07ch,038h,000h,000h	; 9ec8  ....|8..
	defb 018h,038h,078h,018h,018h,018h,018h,018h	; 9ed0  .8x.....
	defb 018h,018h,018h,018h,07eh,07eh,000h,000h	; 9ed8  ....~~..
	defb 07ch,0feh,0c6h,0c6h,006h,006h,00eh,01ch	; 9ee0  |.......
	defb 078h,060h,0c0h,0c0h,0feh,0feh,000h,000h	; 9ee8  x`......
	defb 07ch,0feh,0c6h,0c6h,006h,006h,03ch,03ch	; 9ef0  |.....<<
	defb 006h,006h,0c6h,0c6h,0feh,07ch,000h,000h	; 9ef8  .....|..
	defb 01ch,01ch,03ch,03ch,06ch,06ch,0cch,0cch	; 9f00  ..<<ll..
	defb 0cch,0feh,0feh,00ch,00ch,00ch,000h,000h	; 9f08  ........
	defb 0feh,0feh,0c0h,0c0h,0c0h,0fch,0feh,0c6h	; 9f10  ........
	defb 006h,006h,006h,0c6h,0feh,07ch,000h,000h	; 9f18  .....|..
	defb 03ch,07ch,0e0h,0c0h,0c0h,0c0h,0fch,0feh	; 9f20  <|......
	defb 0c6h,0c6h,0c6h,0c6h,0feh,07ch,000h,000h	; 9f28  .....|..
	defb 0feh,0feh,0c6h,0c6h,006h,00ch,00ch,018h	; 9f30  ........
	defb 018h,030h,030h,030h,030h,030h,000h,000h	; 9f38  .00000..
	defb 07ch,0feh,0c6h,0c6h,0c6h,0c6h,07ch,07ch	; 9f40  |.....||
	defb 0c6h,0c6h,0c6h,0c6h,0feh,07ch,000h,000h	; 9f48  .....|..
	defb 07ch,0feh,0c6h,0c6h,0c6h,0c6h,07eh,07eh	; 9f50  |.....~~
	defb 006h,006h,006h,00eh,07ch,078h,000h,000h	; 9f58  ....|x..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9f60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9f68  ........
	defb 000h,00ch,00dh,00dh,018h,018h,031h,039h	; 9f70  ......19
	defb 079h,0d8h,018h,018h,01bh,01bh,000h,000h	; 9f78  y.......
	defb 070h,030h,0fch,0fch,000h,004h,00ch,00ch	; 9f80  p0......
	defb 088h,088h,098h,010h,0feh,0feh,000h,000h	; 9f88  ........

; ----------------------------------------------------------------------
; DATOS logo_ponyca: El logotipo de PONYCA: PC y el nombre, 18 casillas
;   0x9f90..0xa020  (144 bytes)
DATA_logo_ponyca:
	defb 000h,00fh,03fh,07fh,07fh,0ffh,0ffh,0ffh	; 9f90  ..?.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 9f98  ........
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fa0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h	; 9fa8  ........
	defb 000h,0e0h,0f8h,0fch,0fch,0feh,0feh,0feh	; 9fb0  ........
	defb 0feh,0feh,0fch,0fch,0f8h,0e0h,000h,000h	; 9fb8  ........
	defb 000h,007h,01fh,03fh,03fh,07fh,07fh,07fh	; 9fc0  ...??...
	defb 07fh,07fh,03fh,03fh,01fh,007h,000h,000h	; 9fc8  ..??....
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0f0h	; 9fd0  ........
	defb 0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,000h	; 9fd8  ........
	defb 000h,0f0h,0fch,0feh,0feh,0ffh,000h,000h	; 9fe0  ........
	defb 000h,0ffh,0feh,0feh,0fch,0f0h,000h,000h	; 9fe8  ........
	defb 01fh,019h,019h,01fh,018h,018h,000h,000h	; 9ff0  ........
	defb 01eh,0b3h,0b3h,033h,033h,01eh,000h,000h	; 9ff8  ...33...
	defb 066h,076h,07eh,06eh,066h,066h,000h,000h	; a000  fv~nff..
	defb 0cch,0cdh,0cdh,079h,031h,030h,000h,000h	; a008  ...y10..
	defb 0f1h,09bh,083h,083h,09bh,0f3h,000h,000h	; a010  ........
	defb 0e0h,030h,030h,0f0h,030h,030h,000h,000h	; a018  .00.00..

; ----------------------------------------------------------------------
; DATOS casillas_de_arboles: Las dos filas de arboles en 32 pasos de un pixel:
;   32 casillas de arriba y 32 de abajo por paso
;   0xa020..0xa820  (2048 bytes)
DATA_casillas_de_arboles:
	defb 080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h	; a020  ................................
	defb 081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h	; a040  ................................
	defb 088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh	; a060  ................................
	defb 089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh	; a080  ................................
	defb 090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h	; a0a0  ................................
	defb 091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h	; a0c0  ................................
	defb 098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh	; a0e0  ................................
	defb 099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh	; a100  ................................
	defb 0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h	; a120  ................................
	defb 0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h	; a140  ................................
	defb 0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh	; a160  ................................
	defb 0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh	; a180  ................................
	defb 0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h	; a1a0  ................................
	defb 0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h	; a1c0  ................................
	defb 0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh	; a1e0  ................................
	defb 0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh	; a200  ................................
	defb 082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h	; a220  ................................
	defb 083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h	; a240  ................................
	defb 08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h	; a260  ................................
	defb 08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h	; a280  ................................
	defb 092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h	; a2a0  ................................
	defb 093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h	; a2c0  ................................
	defb 09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h	; a2e0  ................................
	defb 09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h	; a300  ................................
	defb 0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h	; a320  ................................
	defb 0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h	; a340  ................................
	defb 0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h	; a360  ................................
	defb 0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h	; a380  ................................
	defb 0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h	; a3a0  ................................
	defb 0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h	; a3c0  ................................
	defb 0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h	; a3e0  ................................
	defb 0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h	; a400  ................................
	defb 084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h	; a420  ................................
	defb 085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h	; a440  ................................
	defb 08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah	; a460  ................................
	defb 08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh	; a480  ................................
	defb 094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h	; a4a0  ................................
	defb 095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h	; a4c0  ................................
	defb 09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah	; a4e0  ................................
	defb 09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh	; a500  ................................
	defb 0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h	; a520  ................................
	defb 0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h	; a540  ................................
	defb 0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah	; a560  ................................
	defb 0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh	; a580  ................................
	defb 0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h	; a5a0  ................................
	defb 0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h	; a5c0  ................................
	defb 0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah	; a5e0  ................................
	defb 0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh	; a600  ................................
	defb 086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h,086h,080h,082h,084h	; a620  ................................
	defb 087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h,087h,081h,083h,085h	; a640  ................................
	defb 08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch,08eh,088h,08ah,08ch	; a660  ................................
	defb 08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh,08fh,089h,08bh,08dh	; a680  ................................
	defb 096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h,096h,090h,092h,094h	; a6a0  ................................
	defb 097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h,097h,091h,093h,095h	; a6c0  ................................
	defb 09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch,09eh,098h,09ah,09ch	; a6e0  ................................
	defb 09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh,09fh,099h,09bh,09dh	; a700  ................................
	defb 0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h,0a6h,0a0h,0a2h,0a4h	; a720  ................................
	defb 0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h,0a7h,0a1h,0a3h,0a5h	; a740  ................................
	defb 0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach,0aeh,0a8h,0aah,0ach	; a760  ................................
	defb 0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh,0afh,0a9h,0abh,0adh	; a780  ................................
	defb 0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h,0b6h,0b0h,0b2h,0b4h	; a7a0  ................................
	defb 0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h,0b7h,0b1h,0b3h,0b5h	; a7c0  ................................
	defb 0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch,0beh,0b8h,0bah,0bch	; a7e0  ................................
	defb 0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh,0bfh,0b9h,0bbh,0bdh	; a800  ................................

; ----------------------------------------------------------------------
; DATOS casillas_de_obstaculos: Ocho formas de obstaculo, en ocho pasos de un
;   pixel, 8 casillas por paso
;   0xa820..0xaa20  (512 bytes)
DATA_casillas_de_obstaculos:
	defb 0c0h,0d1h,0d1h,0d7h,0c0h,0c0h,0c0h,0c0h	; a820  ........
	defb 0c1h,0d1h,0d1h,0d8h,0c0h,0c0h,0c0h,0c0h	; a828  ........
	defb 0c2h,0d1h,0d1h,0c0h,0c0h,0c0h,0c0h,0c0h	; a830  ........
	defb 0c3h,0d1h,0d2h,0c0h,0c0h,0c0h,0c0h,0c0h	; a838  ........
	defb 0c4h,0d1h,0d3h,0c0h,0c0h,0c0h,0c0h,0c0h	; a840  ........
	defb 0c5h,0d1h,0d4h,0c0h,0c0h,0c0h,0c0h,0c0h	; a848  ........
	defb 0c6h,0d1h,0d5h,0c0h,0c0h,0c0h,0c0h,0c0h	; a850  ........
	defb 0c7h,0d1h,0d6h,0c0h,0c0h,0c0h,0c0h,0c0h	; a858  ........
	defb 0c0h,0d1h,0d1h,0d5h,0c0h,0c0h,0c0h,0c0h	; a860  ........
	defb 0c1h,0d1h,0d1h,0d6h,0c0h,0c0h,0c0h,0c0h	; a868  ........
	defb 0c2h,0d1h,0d1h,0d7h,0c0h,0c0h,0c0h,0c0h	; a870  ........
	defb 0c3h,0d1h,0d1h,0d8h,0c0h,0c0h,0c0h,0c0h	; a878  ........
	defb 0c4h,0d1h,0d1h,0c0h,0c0h,0c0h,0c0h,0c0h	; a880  ........
	defb 0c5h,0d1h,0d2h,0c0h,0c0h,0c0h,0c0h,0c0h	; a888  ........
	defb 0c6h,0d1h,0d3h,0c0h,0c0h,0c0h,0c0h,0c0h	; a890  ........
	defb 0c7h,0d1h,0d4h,0c0h,0c0h,0c0h,0c0h,0c0h	; a898  ........
	defb 0c0h,0d1h,0d3h,0c0h,0c0h,0c0h,0c0h,0c0h	; a8a0  ........
	defb 0c1h,0d1h,0d4h,0c0h,0c0h,0c0h,0c0h,0c0h	; a8a8  ........
	defb 0c2h,0d1h,0d5h,0c0h,0c0h,0c0h,0c0h,0c0h	; a8b0  ........
	defb 0c3h,0d1h,0d6h,0c0h,0c0h,0c0h,0c0h,0c0h	; a8b8  ........
	defb 0c4h,0d1h,0d7h,0c0h,0c0h,0c0h,0c0h,0c0h	; a8c0  ........
	defb 0c5h,0d1h,0d8h,0c0h,0c0h,0c0h,0c0h,0c0h	; a8c8  ........
	defb 0c6h,0d1h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; a8d0  ........
	defb 0c7h,0d2h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; a8d8  ........
	defb 0c0h,0d1h,0d1h,0cch,0e2h,0deh,0c0h,0c0h	; a8e0  ........
	defb 0c1h,0d1h,0d1h,0cdh,0e2h,0dfh,0c0h,0c0h	; a8e8  ........
	defb 0c2h,0d1h,0d1h,0e2h,0e2h,0e0h,0c0h,0c0h	; a8f0  ........
	defb 0c3h,0d1h,0cfh,0e2h,0d9h,0e1h,0c0h,0c0h	; a8f8  ........
	defb 0c4h,0d1h,0c8h,0e2h,0dah,0c0h,0c0h,0c0h	; a900  ........
	defb 0c5h,0d1h,0c9h,0e2h,0dbh,0c0h,0c0h,0c0h	; a908  ........
	defb 0c6h,0d1h,0cah,0e2h,0dch,0c0h,0c0h,0c0h	; a910  ........
	defb 0c7h,0d1h,0cbh,0e2h,0ddh,0c0h,0c0h,0c0h	; a918  ........
	defb 0c0h,0d1h,0c8h,0e2h,0dah,0c0h,0c0h,0c0h	; a920  ........
	defb 0c1h,0d1h,0c9h,0e2h,0dbh,0c0h,0c0h,0c0h	; a928  ........
	defb 0c2h,0d1h,0cah,0e2h,0dch,0c0h,0c0h,0c0h	; a930  ........
	defb 0c3h,0d1h,0cbh,0e2h,0ddh,0c0h,0c0h,0c0h	; a938  ........
	defb 0c4h,0d1h,0cch,0e2h,0deh,0c0h,0c0h,0c0h	; a940  ........
	defb 0c5h,0d1h,0cdh,0e2h,0dfh,0c0h,0c0h,0c0h	; a948  ........
	defb 0c6h,0d1h,0e2h,0e2h,0e0h,0c0h,0c0h,0c0h	; a950  ........
	defb 0c7h,0cfh,0e2h,0d9h,0e1h,0c0h,0c0h,0c0h	; a958  ........
	defb 0c0h,0d1h,0d1h,0cch,0e2h,0e2h,0deh,0c0h	; a960  ........
	defb 0c1h,0d1h,0d1h,0cdh,0e2h,0e2h,0dfh,0c0h	; a968  ........
	defb 0c2h,0d1h,0d1h,0e2h,0e2h,0e2h,0e0h,0c0h	; a970  ........
	defb 0c3h,0d1h,0cfh,0e2h,0e2h,0d9h,0e1h,0c0h	; a978  ........
	defb 0c4h,0d1h,0c8h,0e2h,0e2h,0dah,0c0h,0c0h	; a980  ........
	defb 0c5h,0d1h,0c9h,0e2h,0e2h,0dbh,0c0h,0c0h	; a988  ........
	defb 0c6h,0d1h,0cah,0e2h,0e2h,0dch,0c0h,0c0h	; a990  ........
	defb 0c7h,0d1h,0cbh,0e2h,0e2h,0ddh,0c0h,0c0h	; a998  ........
	defb 0c0h,0d1h,0d1h,0cah,0e2h,0e2h,0dch,0c0h	; a9a0  ........
	defb 0c1h,0d1h,0d1h,0cbh,0e2h,0e2h,0ddh,0c0h	; a9a8  ........
	defb 0c2h,0d1h,0d1h,0cch,0e2h,0e2h,0deh,0c0h	; a9b0  ........
	defb 0c3h,0d1h,0d1h,0cdh,0e2h,0e2h,0dfh,0c0h	; a9b8  ........
	defb 0c4h,0d1h,0d1h,0e2h,0e2h,0e2h,0e0h,0c0h	; a9c0  ........
	defb 0c5h,0d1h,0cfh,0e2h,0e2h,0d9h,0e1h,0c0h	; a9c8  ........
	defb 0c6h,0d1h,0c8h,0e2h,0e2h,0dah,0c0h,0c0h	; a9d0  ........
	defb 0c7h,0d1h,0c9h,0e2h,0e2h,0dbh,0c0h,0c0h	; a9d8  ........
	defb 0c0h,0d1h,0c8h,0e2h,0e2h,0dah,0c0h,0c0h	; a9e0  ........
	defb 0c1h,0d1h,0c9h,0e2h,0e2h,0dbh,0c0h,0c0h	; a9e8  ........
	defb 0c2h,0d1h,0cah,0e2h,0e2h,0dch,0c0h,0c0h	; a9f0  ........
	defb 0c3h,0d1h,0cbh,0e2h,0e2h,0ddh,0c0h,0c0h	; a9f8  ........
	defb 0c4h,0d1h,0cch,0e2h,0e2h,0deh,0c0h,0c0h	; aa00  ........
	defb 0c5h,0d1h,0cdh,0e2h,0e2h,0dfh,0c0h,0c0h	; aa08  ........
	defb 0c6h,0d1h,0e2h,0e2h,0e2h,0e0h,0c0h,0c0h	; aa10  ........
	defb 0c7h,0cfh,0e2h,0e2h,0d9h,0e1h,0c0h,0c0h	; aa18  ........

; ----------------------------------------------------------------------
; DATOS barras: Las nueve casillas de las barras de fuerza y velocidad
;   0xaa20..0xaa68  (72 bytes)
DATA_barras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aa20  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; aa28  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; aa30  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; aa38  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; aa40  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; aa48  ........
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; aa50  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; aa58  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa60  ........

; ----------------------------------------------------------------------
; DATOS relleno_de_barras: Ocho ceros
;   0xaa68..0xaa70  (8 bytes)
DATA_relleno_de_barras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aa68  ........

; ----------------------------------------------------------------------
; DATOS rotulo: CHAMPIONS, 32 x 4 casillas
;   0xaa70..0xae70  (1024 bytes)
DATA_rotulo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aa70  ........
	defb 000h,000h,001h,003h,007h,007h,00fh,00fh	; aa78  ........
	defb 03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; aa80  ?.......
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh	; aa88  .......?
	defb 001h,081h,0c1h,0e1h,0f1h,0f1h,0f9h,0f9h	; aa90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa98  ........
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; aaa0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaa8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aab0  ........
	defb 03fh,03fh,07fh,07fh,07fh,0ffh,0ffh,0ffh	; aab8  ??......
	defb 0e0h,0e0h,0f0h,0f0h,0f0h,0f8h,0f8h,0f8h	; aac0  ........
	defb 007h,007h,007h,007h,007h,007h,007h,007h	; aac8  ........
	defb 0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aad0  ........
	defb 000h,001h,001h,001h,083h,083h,083h,0c7h	; aad8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aae0  ........
	defb 0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh	; aae8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaf0  ........
	defb 0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaf8  ........
	defb 007h,007h,0c7h,0c7h,0e7h,0e7h,0e7h,0f7h	; ab00  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; ab08  ........
	defb 003h,00fh,01fh,01fh,03fh,03fh,07fh,07fh	; ab10  ....??..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c1h	; ab18  ........
	defb 0c0h,0f0h,0fch,0fch,0feh,0ffh,0ffh,0ffh	; ab20  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,08fh,08fh	; ab28  ........
	defb 0f0h,0f8h,0f8h,0fch,0fch,0feh,0feh,0ffh	; ab30  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; ab38  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e1h,0e1h,0e3h,0e3h	; ab40  ........
	defb 00fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab48  ........
	defb 0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab50  ........
	defb 000h,080h,0c0h,0e0h,0f0h,0f0h,0f8h,0f8h	; ab58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ab60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ab68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ab70  ........
	defb 01fh,01fh,01fh,03fh,03fh,03fh,03fh,03fh	; ab78  ...?????
	defb 0f8h,0f0h,0e0h,0e0h,0e0h,0c0h,0c0h,0c0h	; ab80  ........
	defb 00fh,00fh,007h,007h,007h,000h,000h,000h	; ab88  ........
	defb 0f9h,0fdh,0fdh,0fdh,0fdh,001h,001h,001h	; ab90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab98  ........
	defb 001h,001h,001h,001h,0ffh,0ffh,0ffh,0ffh	; aba0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aba8  ........
	defb 000h,001h,001h,001h,003h,003h,003h,007h	; abb0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,0fdh,0fch,0f8h	; abb8  ........
	defb 0f8h,0fch,0fch,0fch,0feh,0feh,0feh,07fh	; abc0  ........
	defb 007h,007h,007h,007h,007h,007h,007h,007h	; abc8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abd0  ........
	defb 0c7h,0c7h,0efh,0efh,0efh,0ffh,0ffh,0ffh	; abd8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abe0  ........
	defb 0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh	; abe8  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0ffh,0ffh,0ffh	; abf0  ........
	defb 03fh,01fh,01fh,01fh,03fh,0ffh,0ffh,0ffh	; abf8  ?...?...
	defb 0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0e7h,0e7h	; ac00  ........
	defb 0f8h,0f8h,0f8h,0f9h,0f9h,0f9h,0f9h,0f9h	; ac08  ........
	defb 0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0feh	; ac10  ........
	defb 080h,000h,000h,000h,000h,000h,000h,000h	; ac18  ........
	defb 07fh,07fh,03fh,03fh,03fh,03fh,01fh,01fh	; ac20  ..????..
	defb 0cfh,0cfh,0cfh,0efh,0efh,0efh,0efh,0efh	; ac28  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac30  ........
	defb 08fh,08fh,0cfh,0cfh,0efh,0efh,0ffh,0ffh	; ac38  ........
	defb 0e7h,0e7h,0e7h,0e7h,0e3h,0e3h,0e1h,0e0h	; ac40  ........
	defb 0ffh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac48  ........
	defb 00fh,007h,003h,000h,0e0h,0fch,0ffh,0ffh	; ac50  ........
	defb 0f8h,0fch,0fch,000h,000h,000h,080h,0e0h	; ac58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac70  ........
	defb 03fh,03fh,03fh,03fh,01fh,01fh,01fh,00fh	; ac78  ????....
	defb 0c0h,0c0h,0c0h,0e0h,0f0h,0f0h,0f8h,0ffh	; ac80  ........
	defb 000h,000h,007h,007h,00fh,00fh,01fh,0ffh	; ac88  ........
	defb 001h,001h,0fdh,0fdh,0fdh,0f9h,0f9h,0f9h	; ac90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac98  ........
	defb 0ffh,0ffh,0ffh,001h,001h,001h,001h,001h	; aca0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aca8  ........
	defb 007h,007h,00fh,00fh,00fh,01fh,01fh,01fh	; acb0  ........
	defb 0f8h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acb8  ........
	defb 07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acc0  ........
	defb 007h,007h,087h,087h,087h,0c7h,0c7h,0c7h	; acc8  ........
	defb 0ffh,0ffh,0fbh,0fbh,0fbh,0f9h,0f9h,0f9h	; acd0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acd8  ........
	defb 0ffh,0ffh,0bfh,0bfh,0bfh,03fh,03fh,03fh	; ace0  .....???
	defb 0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh	; ace8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0f8h,0f8h	; acf0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h	; acf8  ........
	defb 0e7h,0c7h,0c7h,007h,007h,007h,007h,007h	; ad00  ........
	defb 0f9h,0f9h,0f9h,0f9h,0f8h,0f8h,0f8h,0f8h	; ad08  ........
	defb 0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,07fh	; ad10  ........
	defb 000h,000h,000h,000h,000h,080h,0c0h,0e1h	; ad18  ........
	defb 01fh,01fh,03fh,03fh,03fh,07fh,07fh,0ffh	; ad20  ..???...
	defb 0efh,0efh,0efh,0efh,0cfh,0cfh,0cfh,08fh	; ad28  ........
	defb 0ffh,0efh,0efh,0e7h,0e3h,0e3h,0e1h,0e1h	; ad30  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad38  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e7h,0e7h,0e3h	; ad40  ........
	defb 07fh,03fh,00fh,001h,000h,0fch,0fch,0feh	; ad48  .?......
	defb 0ffh,0ffh,0ffh,0ffh,00fh,007h,007h,00fh	; ad50  ........
	defb 0f0h,0f0h,0f8h,0fch,0fch,0fch,0fch,0fch	; ad58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ad60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ad68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ad70  ........
	defb 00fh,007h,007h,001h,000h,000h,000h,000h	; ad78  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,03fh,000h,000h	; ad80  .....?..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h	; ad88  ........
	defb 0f9h,0f1h,0e1h,0e1h,081h,001h,000h,000h	; ad90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; ad98  ........
	defb 001h,001h,001h,001h,001h,001h,000h,000h	; ada0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; ada8  ........
	defb 01fh,03fh,03fh,03fh,07fh,07fh,000h,000h	; adb0  .???....
	defb 0ffh,0ffh,0c0h,080h,080h,000h,000h,000h	; adb8  ........
	defb 0ffh,0ffh,01fh,01fh,00fh,00fh,000h,000h	; adc0  ........
	defb 0c7h,0e7h,0e7h,0e7h,0f7h,0f7h,000h,000h	; adc8  ........
	defb 0f9h,0f8h,0f8h,0f8h,0f8h,0f8h,000h,000h	; add0  ........
	defb 0feh,0feh,0feh,0feh,07ch,07ch,000h,000h	; add8  ....||..
	defb 03fh,03fh,03fh,03fh,03fh,03fh,000h,000h	; ade0  ??????..
	defb 0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,000h,000h	; ade8  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,000h,000h	; adf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; adf8  ........
	defb 007h,007h,007h,007h,007h,007h,000h,000h	; ae00  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,000h,000h	; ae08  ........
	defb 07fh,03fh,03fh,01fh,007h,000h,000h,000h	; ae10  .??.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; ae18  ........
	defb 0ffh,0ffh,0ffh,0feh,0fch,0e0h,000h,000h	; ae20  ........
	defb 08fh,00fh,00fh,00fh,00fh,00fh,000h,000h	; ae28  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,000h,000h	; ae30  ........
	defb 0ffh,07fh,07fh,03fh,03fh,01fh,000h,000h	; ae38  ...??...
	defb 0e3h,0e1h,0e1h,0e0h,0e0h,0e0h,000h,000h	; ae40  ........
	defb 0ffh,0ffh,0ffh,0ffh,07fh,00fh,000h,000h	; ae48  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; ae50  ........
	defb 0fch,0f8h,0f8h,0f0h,0f0h,080h,000h,000h	; ae58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ae68  ........

; ----------------------------------------------------------------------
; DATOS sprites_2: Los sprites 0x80 a 0xFC, de 16 x 16: el galope, el salto,
;   el paso, la caida, el jinete, la firma y 10000
;   0xae70..0xb270  (1024 bytes)
DATA_sprites_2:
	defb 000h,000h,000h,001h,003h,003h,01dh,0ffh,0beh,03fh,01ch,008h,014h,00ah,00ah,000h	; ae70  .........?......
	defb 000h,000h,030h,0f0h,0c0h,027h,09fh,07dh,0f8h,0f0h,0f8h,034h,014h,038h,020h,040h	; ae80  ..0..'.}...4.8 @
	defb 000h,000h,000h,001h,003h,003h,01dh,0bfh,0feh,03fh,01eh,00eh,01ah,00dh,004h,002h	; ae90  .........?......
	defb 000h,000h,030h,0f0h,0c0h,027h,09fh,07dh,0f8h,0f0h,078h,018h,024h,034h,0c8h,000h	; aea0  ..0..'.}..x.$4..
	defb 000h,001h,003h,003h,003h,001h,01ch,03fh,0ffh,0bfh,01eh,00ch,00ah,009h,004h,004h	; aeb0  .......?........
	defb 000h,0b0h,0f0h,040h,043h,0afh,0bdh,078h,070h,0f0h,018h,014h,064h,004h,080h,000h	; aec0  ...@C..xp...d...
	defb 000h,001h,003h,003h,003h,001h,01ch,03fh,0ffh,0bfh,01ch,01ch,034h,022h,022h,041h	; aed0  .......?....4""A
	defb 000h,0b0h,0f0h,040h,047h,0afh,0bdh,078h,078h,0f0h,078h,014h,008h,00eh,010h,000h	; aee0  ...@G..xx.x.....
	defb 000h,001h,003h,003h,003h,001h,01ch,0bfh,0ffh,03fh,01fh,016h,034h,068h,048h,084h	; aef0  .........?..4hH.
	defb 000h,0b0h,0f0h,040h,047h,0afh,0bdh,078h,078h,0f0h,078h,016h,009h,004h,004h,000h	; af00  ...@G..xx.x.....
	defb 000h,000h,001h,003h,003h,003h,01ch,0bfh,0feh,03fh,01eh,00eh,03ch,050h,0a0h,000h	; af10  .........?..<P..
	defb 000h,0b0h,0f0h,040h,047h,0afh,0bdh,078h,0f8h,0f0h,0f8h,024h,042h,041h,080h,080h	; af20  ...@G..x...$BA..
	defb 000h,000h,000h,001h,003h,003h,01dh,03fh,0feh,0bfh,01eh,00ch,018h,024h,045h,000h	; af30  .......?.....$E.
	defb 000h,000h,030h,0f0h,0c7h,02fh,0bdh,078h,0f8h,0f0h,070h,030h,050h,050h,088h,008h	; af40  ..0../.x..p0PP..
	defb 000h,001h,003h,007h,006h,003h,01eh,07eh,0bfh,0bfh,01eh,008h,014h,00ch,00ah,00ah	; af50  .......~........
	defb 060h,0e0h,080h,047h,02fh,07dh,0f8h,0f8h,0f0h,0f0h,018h,014h,068h,010h,000h,000h	; af60  `..G/}......h...
	defb 000h,001h,003h,007h,006h,002h,01eh,07dh,0bfh,0bfh,01eh,00ch,01ch,018h,028h,024h	; af70  .......}......($
	defb 060h,0e0h,087h,05fh,07dh,0f8h,0f8h,0f0h,0f0h,038h,00ch,034h,008h,000h,000h,000h	; af80  `.._}....8.4....
	defb 000h,003h,007h,006h,007h,002h,01eh,07dh,0bfh,0bfh,01eh,00ch,01ch,018h,028h,028h	; af90  .......}......((
	defb 060h,0e0h,087h,05fh,07dh,0f8h,0f8h,0f0h,0f0h,038h,00ch,014h,028h,000h,000h,000h	; afa0  `.._}....8..(...
	defb 000h,003h,007h,006h,007h,002h,01eh,07dh,0bfh,0bfh,01eh,00ch,018h,010h,020h,020h	; afb0  .......}......  
	defb 060h,0e0h,087h,05fh,07dh,0f8h,0f8h,0f0h,0f8h,00ch,00ch,014h,000h,000h,000h,000h	; afc0  `.._}...........
	defb 000h,003h,007h,006h,007h,002h,01eh,07dh,0bfh,0bfh,01eh,00ch,018h,020h,020h,000h	; afd0  .......}.....  .
	defb 060h,0e0h,080h,047h,05fh,0fdh,0f8h,0f0h,0f0h,038h,00ch,00ch,014h,000h,000h,000h	; afe0  `..G_....8......
	defb 000h,003h,007h,006h,007h,002h,01eh,07dh,0bfh,0bfh,01eh,00ch,038h,020h,020h,000h	; aff0  .......}....8  .
	defb 060h,0e0h,080h,040h,047h,0ffh,0fdh,0f8h,0f0h,038h,00ch,00ch,014h,004h,000h,000h	; b000  `..@G....8......
	defb 000h,003h,007h,006h,003h,01dh,0beh,0fdh,03fh,01fh,01ch,078h,040h,080h,000h,000h	; b010  ........?..x@...
	defb 060h,0e0h,080h,040h,040h,02fh,0ffh,0f9h,0f0h,0f0h,078h,018h,004h,004h,004h,000h	; b020  `..@@/....x.....
	defb 000h,003h,007h,006h,003h,01dh,0beh,0fdh,03fh,01fh,01ch,078h,040h,080h,000h,000h	; b030  ........?..x@...
	defb 060h,0e0h,080h,040h,040h,02fh,0ffh,0f9h,0f0h,0f0h,0f0h,018h,00ch,004h,002h,000h	; b040  `..@@/..........
	defb 000h,003h,007h,006h,003h,01dh,0beh,0fdh,03fh,01fh,01ch,078h,020h,020h,040h,000h	; b050  ........?..x  @.
	defb 060h,0e0h,080h,040h,047h,03fh,0fdh,0f8h,0f0h,0f0h,0f0h,038h,014h,014h,00ah,008h	; b060  `..@G?.....8....
	defb 000h,003h,007h,006h,003h,01dh,0beh,0fdh,03fh,01fh,01ch,070h,020h,010h,010h,000h	; b070  ........?..p ...
	defb 060h,0e0h,080h,040h,047h,03fh,0fdh,0f8h,0f0h,0f0h,0f0h,038h,028h,028h,014h,010h	; b080  `..@G?.....8((..
	defb 000h,003h,007h,006h,003h,01dh,0beh,0fdh,03fh,01fh,01ch,030h,018h,008h,00ch,000h	; b090  ........?..0....
	defb 060h,0e0h,080h,040h,047h,03fh,0fdh,0f8h,0f0h,0f0h,0f0h,030h,028h,028h,048h,044h	; b0a0  `..@G?.....0((HD
	defb 001h,001h,001h,003h,003h,003h,01dh,07fh,0bfh,0bfh,09ch,018h,028h,030h,018h,010h	; b0b0  ............(0..
	defb 080h,080h,000h,08eh,05eh,03ah,0f8h,078h,070h,0f0h,070h,030h,010h,038h,068h,008h	; b0c0  ....^:.xp.p0.8h.
	defb 001h,001h,001h,003h,003h,003h,01dh,07fh,0bfh,0bfh,09ch,038h,048h,028h,024h,004h	; b0d0  ...........8H($.
	defb 080h,080h,000h,087h,05fh,03dh,0f8h,078h,070h,0f0h,070h,038h,028h,048h,044h,084h	; b0e0  ...._=.xp.p8(HD.
	defb 001h,001h,001h,003h,003h,003h,01dh,07fh,0bfh,0bfh,09ch,018h,038h,024h,022h,022h	; b0f0  ............8$""
	defb 080h,080h,000h,087h,05fh,03dh,0f8h,078h,070h,0f0h,070h,038h,024h,028h,028h,020h	; b100  ...._=.xp.p8$(( 
	defb 001h,001h,001h,003h,003h,003h,01dh,07fh,0bfh,0bfh,09ch,018h,030h,010h,008h,008h	; b110  ............0...
	defb 080h,080h,000h,08eh,05eh,03ah,0f8h,078h,070h,0f0h,070h,038h,028h,024h,044h,004h	; b120  ....^:.xp.p8($D.
	defb 0c0h,020h,019h,01dh,03fh,0beh,0beh,09dh,07fh,031h,000h,000h,000h,007h,000h,000h	; b130  . ..?....1......
	defb 000h,0d8h,0f8h,040h,020h,0a0h,0f0h,0f8h,0fch,0fch,0efh,047h,0c3h,083h,000h,000h	; b140  ...@ ......G....
	defb 003h,000h,008h,019h,02fh,007h,003h,000h,000h,001h,023h,017h,00ch,000h,003h,003h	; b150  ..../.....#.....
	defb 080h,040h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0c0h,0c0h,080h	; b160  .@..............
	defb 000h,000h,001h,003h,001h,000h,010h,010h,013h,00fh,007h,003h,033h,03fh,01ch,000h	; b170  ............3?..
	defb 000h,084h,002h,072h,0fch,0fch,078h,0f8h,0f8h,0f0h,0e0h,0e0h,080h,000h,000h,000h	; b180  ...r..x.........
	defb 000h,000h,000h,000h,000h,000h,000h,006h,008h,018h,0cch,0c7h,0efh,07fh,03fh,00fh	; b190  ..............?.
	defb 000h,000h,000h,000h,000h,000h,010h,008h,00ch,038h,070h,0f0h,0f8h,0f8h,0fch,0f3h	; b1a0  .........8p.....
	defb 001h,001h,001h,000h,006h,001h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; b1b0  ................
	defb 000h,000h,080h,0c0h,0c0h,0c0h,0c0h,080h,080h,000h,000h,000h,000h,000h,000h,000h	; b1c0  ................
	defb 000h,000h,000h,000h,00eh,00fh,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1d0  ................
	defb 000h,000h,040h,090h,0a8h,0e4h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1e0  ..@.............
	defb 001h,001h,003h,003h,003h,003h,003h,001h,001h,002h,002h,000h,000h,000h,000h,000h	; b1f0  ................
	defb 080h,080h,000h,080h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b200  ....@@..........
	defb 000h,000h,000h,000h,001h,013h,00ah,004h,000h,000h,000h,000h,000h,000h,000h,000h	; b210  ................
	defb 000h,000h,000h,018h,0f8h,0e0h,040h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; b220  ......@0........
	defb 06fh,0cch,0cch,0cch,0cfh,0cch,06ch,000h,000h,0feh,0ffh,0dbh,0dbh,0dbh,0dbh,000h	; b230  o.....l.........
	defb 0cch,066h,066h,066h,0c6h,006h,00ch,000h,000h,00eh,00eh,00eh,00eh,06eh,06eh,000h	; b240  .fff.........nn.
	defb 000h,092h,0adh,0adh,0adh,0adh,0adh,092h,000h,000h,000h,000h,000h,000h,000h,000h	; b250  ................
	defb 000h,048h,0b4h,0b4h,0b4h,0b4h,0b4h,048h,000h,000h,000h,000h,000h,000h,000h,000h	; b260  .H.....H........

; ----------------------------------------------------------------------
; DATOS mensaje_escondido: En ASCII y katakana de medio ancho: Champions,
;   Program ver 1.02, (C) PONY INC., (P) M.Ichinoseki y "programa wo copy
;   shicha ikenai yo!" (no se puede copiar el programa)
;   0xb270..0xb300  (144 bytes)
DATA_mensaje_escondido:
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	; b270  ****************
	defb 020h,020h,020h,043h,068h,061h,06dh,070h,069h,06fh,06eh,073h,020h,020h,020h,020h	; b280     Champions    
	defb 050h,072h,06fh,067h,072h,061h,06dh,020h,076h,065h,072h,020h,031h,02eh,030h,032h	; b290  Program ver 1.02
	defb 028h,043h,029h,020h,050h,04fh,04eh,059h,020h,049h,04eh,043h,02eh,020h,020h,020h	; b2a0  (C) PONY INC.   
	defb 028h,050h,029h,020h,04dh,02eh,049h,063h,068h,069h,06eh,06fh,073h,065h,06bh,069h	; b2b0  (P) M.Ichinoseki
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; b2c0                  
	defb 0cch,0dfh,0dbh,0b8h,0deh,0d7h,0d1h,020h,0a6h,020h,020h,020h,020h,020h,020h,020h	; b2d0  ....... .       
	defb 020h,0bah,0cbh,0dfh,0b0h,020h,0bch,0c1h,0ach,020h,0b2h,0b9h,0c5h,0b2h,0d6h,021h	; b2e0   .... ... .....!
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	; b2f0  ****************

; ======================================================================
; CODIGO 0xb300..0xb7ae  (1198 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CHAMPIONS - GRAND NATIONAL =====
;
; La memoria: el cargador en BASIC queda en 0x8001-0x81F8; las variables, de 0x8800 a 0x8D76;
; la pila, debajo de 0x8FFF; y el juego, de 0x9000 a 0xEADF.
; En los comentarios, un cuadro es una interrupcion y una vuelta, una pasada del bucle de la carrera (0xCCE3).
; ----------------------------------------------------------------------
arranca:		; Aqui salta el BLOAD"CAS:",R del cargador
	ld (0893ch),sp		;b300   ; se guarda la pila del BASIC, pero nadie la recupera: el juego no vuelve
	call pantalla_limpia		;b304   ; modo grafico 2, pantalla y colores a cero
	jp empieza_todo		;b307

; ----------------------------------------------------------------------
; ===== LOS OBSTACULOS =====
; ----------------------------------------------------------------------
pinta_obstaculo:		; Las 11 filas del obstaculo, lo que quepa de el, y sus postes
	xor a			;b30a   ; sin columnas todavia
	ld (08850h),a		;b30b   ; a cero: columnas del obstaculo que se ven
	ld a,(08802h)		;b30e   ; hay obstaculo a la vista
	or a			;b311
	ret z			;b312   ; no hay ninguno a la vista
	ld a,(08809h)		;b313   ; columna del obstaculo, con signo
	ld c,a			;b316
	ld a,020h		;b317
	ld de,00000h		;b319   ; DE: columnas del dibujo que se salen por la izquierda
	sub c			;b31c   ; 32 menos la columna: las que quedan hasta el borde derecho
	jr nc,entra_por_la_derecha		;b31d   ; positivo: entra entero por la izquierda
	ld a,(08809h)		;b31f   ; columna del obstaculo, con signo
	neg		;b322   ; columna negativa: asoma por la izquierda
	cp 008h		;b324   ; el dibujo mide 8 columnas
	jr nc,ya_ha_salido		;b326   ; ya ha salido entero: se acabo este obstaculo
	ld e,a			;b328   ; se salta las columnas que ya no se ven
	ld c,000h		;b329   ; y se pinta desde la columna 0
	ld a,008h		;b32b
	sub e			;b32d   ; 8 menos las que se saltan
	ld (08850h),a		;b32e   ; columnas del obstaculo que se ven
	jr busca_el_dibujo		;b331
ya_ha_salido:
	jp siguiente_obstaculo		;b333
entra_por_la_derecha:
	cp 008h		;b336   ; si le caben 8, 8
	jr c,guarda_ancho		;b338
	ld a,008h		;b33a
guarda_ancho:
	ld (08850h),a		;b33c   ; columnas del obstaculo que se ven
busca_el_dibujo:
	ld a,(08853h)		;b33f   ; la forma del que se pinta
	ld l,a			;b342   ; 64 bytes por forma: 8 pasos de 8 casillas
	ld h,000h		;b343
	add hl,hl			;b345
	add hl,hl			;b346
	add hl,hl			;b347
	add hl,hl			;b348
	add hl,hl			;b349
	add hl,hl			;b34a
	push hl			;b34b
	ld a,(0880bh)		;b34c   ; paso fino, de 0 a 7
	ld l,a			;b34f   ; mas 8 por cada pixel del paso fino
	ld h,000h		;b350
	add hl,hl			;b352
	add hl,hl			;b353
	add hl,hl			;b354
	add hl,de			;b355   ; mas las que se salta por la izquierda
	ld de,0a820h		;b356   ; las casillas de los obstaculos
	add hl,de			;b359
	pop de			;b35a
	add hl,de			;b35b
	push hl			;b35c
	ld h,c			;b35d   ; columna
	ld l,003h		;b35e   ; fila 3
	call sitio		;b360
	ex de,hl			;b363
	pop hl			;b364
	exx			;b365   ; el dibujo y la pantalla se guardan en los otros registros mientras van los sprites
	call manda_postes		;b366   ; primero los postes, para que vayan a la vez que el dibujo
	exx			;b369
	ld b,00bh		;b36a   ; 11 filas iguales, de la 3 a la 13
otra_fila_del_obstaculo:
	push bc			;b36c   ; se guardan las vueltas que faltan
	push hl			;b36d   ; la misma fila de casillas, once veces
	push de			;b36e
	ld a,(08850h)		;b36f   ; cuantas columnas
	ld b,a			;b372   ; las columnas
	call manda_a_vram		;b373   ; a la VRAM
	pop de			;b376
	ld hl,00020h		;b377   ; una fila mas abajo
	add hl,de			;b37a
	ex de,hl			;b37b
	pop hl			;b37c   ; el dibujo no avanza: todas las filas son la misma
	pop bc			;b37d
	djnz otra_fila_del_obstaculo		;b37e
	ret			;b380
manda_postes:		; Los 15 sprites de los postes, del 16 al 30
	ld hl,08814h		;b381   ; su copia en la memoria
	ld de,01b40h		;b384   ; atributos del sprite 16
	ld b,03ch		;b387   ; 15 sprites de 4 bytes
	call manda_a_vram		;b389
	ret			;b38c
siguiente_obstaculo:		; Quita el obstaculo y prepara el que viene
	xor a			;b38d   ; ya no hay ninguno
	ld (08802h),a		;b38e   ; a cero: hay obstaculo a la vista
	call lee_obstaculo		;b391
	ret			;b394
mueve_obstaculo:		; Corre el obstaculo, sus postes y los dos bordes con los que se juzga el salto
	ld a,(08802h)		;b395   ; hay obstaculo a la vista
	or a			;b398
	ret z			;b399
	ld a,(0880ah)		;b39a   ; columnas que ha corrido la pantalla en esta vuelta
	ld c,a			;b39d
	ld a,(08809h)		;b39e   ; columna del obstaculo, con signo
	sub c			;b3a1   ; una columna mas a la izquierda, o ninguna
	cp 020h		;b3a2   ; dentro de la pantalla
	jr c,sigue_a_la_vista		;b3a4
	cp 0f9h		;b3a6   ; de -7 a -1: asoma por la izquierda
	jr nc,sigue_a_la_vista		;b3a8
	cp 0f8h		;b3aa   ; justo -8
	jr z,en_menos_ocho		;b3ac
	jp siguiente_obstaculo		;b3ae   ; mas alla: fuera
en_menos_ocho:
	ld c,a			;b3b1
	ld a,(0880bh)		;b3b2   ; si el paso fino no es 0 todavia se ve una punta
	or a			;b3b5
	ld a,c			;b3b6
	jr nz,sigue_a_la_vista		;b3b7
	jp siguiente_obstaculo		;b3b9
sigue_a_la_vista:
	ld (08809h),a		;b3bc   ; columna del obstaculo, con signo
	call mueve_postes		;b3bf   ; los postes
	ld a,(08800h)		;b3c2   ; pixeles que corre la pantalla en esta vuelta
	ld c,a			;b3c5
	ld a,(08925h)		;b3c6   ; el borde de delante, en pixeles
	sub c			;b3c9
	ld (08925h),a		;b3ca   ; borde de delante del obstaculo
	ld a,(08926h)		;b3cd   ; y el de detras
	sub c			;b3d0
	ld (08926h),a		;b3d1   ; borde de detras
	ret			;b3d4
mueve_postes:		; Los dos postes del obstaculo y la pieza que los junta
	ld ix,0880ch		;b3d5   ; el poste de delante
	ld hl,08814h		;b3d9   ; sus siete sprites
	call mueve_un_poste		;b3dc
	ld ix,08810h		;b3df   ; el poste de detras
	ld hl,08830h		;b3e3   ; los 15 sprites de los postes
	call mueve_un_poste		;b3e6
	ld hl,08830h		;b3e9   ; el sprite 15 va pegado al primero del poste de detras
	ld de,0884ch		;b3ec   ; los 15 sprites de los postes
	ldi		;b3ef   ; copia Y
	ldi		;b3f1   ; copia X
	inc hl			;b3f3
	inc de			;b3f4
	ld a,(hl)			;b3f5   ; su color sale negro (1)
	and 080h		;b3f6   ; se queda solo el bit de adelantar 32 pixeles
	or 001h		;b3f8
	ld (de),a			;b3fa
	ret			;b3fb
mueve_un_poste:		; IX: estado, X, resto y color. HL: sus sprites
	ld a,(ix+000h)		;b3fc   ; estado del poste
	or a			;b3ff
	ret z			;b400   ; estado 0: nada
	cp 003h		;b401   ; estado 3: ya sale por la izquierda
	jr z,poste_por_la_izquierda		;b403
	cp 001h		;b405   ; estado 1: todavia no ha entrado por la derecha
	jr nz,poste_a_la_vista		;b407
	ld a,(08800h)		;b409   ; pixeles que corre la pantalla en esta vuelta
	ld c,a			;b40c   ; lo que corre la pantalla
	ld a,(ix+002h)		;b40d   ; lo que le falta para entrar
	sub c			;b410
	ld (ix+002h),a		;b411   ; lo que le falta para entrar
	ret nc			;b414   ; todavia no
	ld (ix+000h),002h		;b415   ; entra: estado 2, a la vista
	ld (ix+001h),a		;b419   ; con la X que toque
	push hl			;b41c
	call alturas_poste		;b41d   ; le pone sus alturas
	pop hl			;b420
	jr pasa_x_y_color		;b421
poste_por_la_izquierda:
	ld a,(08800h)		;b423   ; pixeles que corre la pantalla en esta vuelta
	ld c,a			;b426   ; lo que corre
	ld a,(ix+001h)		;b427   ; su X
	sub c			;b42a   ; corre con la pantalla
	ld (ix+001h),a		;b42b   ; su X
	jr c,esconde_poste		;b42e   ; se ha salido del todo
	sub 010h		;b430   ; menos de 16 con el bit de adelanto: ya no se ve
	jr c,esconde_poste		;b432
	jr pasa_x_y_color		;b434   ; aun se ve
poste_a_la_vista:
	ld a,(08800h)		;b436   ; pixeles que corre la pantalla en esta vuelta
	ld c,a			;b439
	ld a,(ix+001h)		;b43a   ; su X
	sub c			;b43d   ; a la izquierda
	ld (ix+001h),a		;b43e   ; su X
	jr nc,pasa_x_y_color		;b441   ; sigue dentro
	ld a,(ix+001h)		;b443   ; ha pasado de 0
	add a,020h		;b446   ; 32 mas a la derecha...
	ld (ix+001h),a		;b448   ; su X
	set 7,(ix+003h)		;b44b   ; ...y el bit 7 del color, que en el VDP resta 32: asi se esconde poco a poco por el borde
	ld (ix+000h),003h		;b44f   ; estado 3
	jr pasa_x_y_color		;b453
esconde_poste:
	ld b,007h		;b455   ; siete sprites
	ld de,00004h		;b457
esconde_sprite:
	ld (hl),0cfh		;b45a   ; Y = 0xCF: debajo de la pantalla
	add hl,de			;b45c
	djnz esconde_sprite		;b45d
	ret			;b45f
pasa_x_y_color:
	ld b,007h		;b460
otro_sprite_del_poste:
	inc hl			;b462
	ld a,(ix+001h)		;b463   ; la misma X para los siete
	ld (hl),a			;b466
	inc hl			;b467
	inc hl			;b468
	ld a,(ix+003h)		;b469   ; y el mismo color
	ld (hl),a			;b46c
	inc hl			;b46d
	djnz otro_sprite_del_poste		;b46e
	ret			;b470
mira_si_toca_obstaculo:		; Cuando la carrera llega a su metro, saca el obstaculo por la derecha
	ld a,(08802h)		;b471   ; hay obstaculo a la vista
	or a			;b474
	ret nz			;b475   ; ya hay uno
	ld hl,(08803h)		;b476   ; donde va la carrera
	ld de,(08806h)		;b479   ; donde esta el siguiente
	call compara		;b47d
	ret nz			;b480   ; todavia no toca
	ld a,(08805h)		;b481   ; los dieciseisavos de metro ya recorridos...
	srl a		;b484   ; ...entre 8: una columna o ninguna
	srl a		;b486
	srl a		;b488
	ld c,a			;b48a
	ld a,01fh		;b48b   ; columna 31 menos eso
	sub c			;b48d
	ld (08809h),a		;b48e   ; columna del obstaculo, con signo
	ld a,(08856h)		;b491   ; la forma del dibujo
	ld (08853h),a		;b494   ; la forma del que se pinta
	call prepara_postes		;b497   ; y sus postes
	ld a,001h		;b49a   ; hay obstaculo
	ld (08802h),a		;b49c   ; hay obstaculo a la vista
	ld ix,(08851h)		;b49f   ; su ficha
	ld a,(ix+008h)		;b4a3   ; lo ancho de la zona en la que se choca
	ld (0892ah),a		;b4a6   ; ancho de la zona de choque
	ld a,(ix+009h)		;b4a9   ; lo alto que hay que ir para pasarlo
	ld (0892bh),a		;b4ac   ; altura que hay que llevar
	ld a,(ix+00bh)		;b4af   ; el dibujo de los puntos
	ld (08928h),a		;b4b2   ; dibujo de los puntos
	ld a,(ix+00ch)		;b4b5   ; y su color
	ld (08929h),a		;b4b8   ; su color
	ld h,(ix+00dh)		;b4bb   ; los puntos, en BCD
	ld l,(ix+00eh)		;b4be   ; y el bajo
	ld (0893ah),hl		;b4c1   ; los puntos del obstaculo
	ld a,(08809h)		;b4c4   ; columna por 8: pixeles
	add a,a			;b4c7
	add a,a			;b4c8
	add a,a			;b4c9
	ld c,a			;b4ca
	ld a,(08805h)		;b4cb   ; dieciseisavos de metro
	srl a		;b4ce   ; mas el resto fino
	add a,c			;b4d0
	ld c,a			;b4d1
	add a,004h		;b4d2   ; borde de delante
	ld (08925h),a		;b4d4   ; borde de delante del obstaculo
	ld a,(ix+00ah)		;b4d7   ; la ficha dice cuanto mide
	add a,c			;b4da
	ld (08926h),a		;b4db   ; borde de detras
	xor a			;b4de
	ld (08d6ch),a		;b4df   ; sin juzgar todavia
	ret			;b4e2
prepara_postes:		; Dibujo, color y sitio de los postes, segun la ficha del obstaculo
	ld ix,(08851h)		;b4e3   ; la ficha del obstaculo
	ld hl,08817h		;b4e7   ; color del primer sprite del poste de delante
	ld a,(ix+003h)		;b4ea   ; color del poste de delante
	ld (0880fh),a		;b4ed   ; su color
	call siete_iguales		;b4f0
	ld a,(ix+004h)		;b4f3   ; color del de detras
	ld (08813h),a		;b4f6   ; su color
	call siete_iguales		;b4f9
	ld (hl),001h		;b4fc   ; el sprite 15, negro
	ld hl,08816h		;b4fe   ; los 15 sprites de los postes
	ld de,00004h		;b501
	ld c,002h		;b504   ; dos postes
otro_poste:
	ld a,(ix+005h)		;b506   ; el dibujo de la punta de arriba
	ld (hl),a			;b509
	add hl,de			;b50a
	ld b,005h		;b50b   ; cinco tramos iguales
	add a,004h		;b50d   ; el del medio es el siguiente dibujo
otro_tramo:
	ld (hl),a			;b50f
	add hl,de			;b510
	djnz otro_tramo		;b511
	add a,004h		;b513   ; y el pie, el que sigue
	ld (hl),a			;b515
	add hl,de			;b516
	inc ix		;b517   ; la ficha guarda seguidos los de los dos postes
	dec c			;b519
	jr nz,otro_poste		;b51a
	ld ix,(08851h)		;b51c   ; la ficha del obstaculo
	ld a,(ix+007h)		;b520   ; el dibujo del sprite 15
	ld (hl),a			;b523
	ld a,(08809h)		;b524   ; columna del obstaculo en pixeles
	add a,a			;b527
	add a,a			;b528
	add a,a			;b529
	ld c,a			;b52a
	ld a,(0880bh)		;b52b   ; paso fino, de 0 a 7
	ld b,a			;b52e
	ld a,008h		;b52f   ; 8 menos el paso fino
	sub b			;b531
	add a,c			;b532
	ld c,a			;b533   ; se guarda en C
	ld hl,08815h		;b534   ; los 15 sprites de los postes
	ld a,(ix+000h)		;b537   ; lo que se aparta el poste de delante (con signo)
	add a,c			;b53a   ; con acarreo si pasa de 255
	ld (0880dh),a		;b53b   ; su X
	call siete_iguales		;b53e
	ld a,(ix+001h)		;b541   ; y el de detras
	add a,c			;b544
	ld (08811h),a		;b545   ; su X
	ld (08812h),a		;b548   ; si aun no cabe en la pantalla, esto es lo que le falta
	push af			;b54b   ; se guarda el acarreo
	call siete_iguales		;b54c
	ld (hl),a			;b54f
	pop af			;b550
	ld a,002h		;b551   ; estado 2: a la vista
	jr nc,mira_columna		;b553   ; la suma no se ha pasado de 255
	ld a,001h		;b555   ; estado 1: esperando
mira_columna:
	dec c			;b557   ; C era 0: obstaculo pegado al borde
	inc c			;b558
	jr nz,guarda_estado		;b559
	ld a,001h		;b55b
guarda_estado:
	ld (08810h),a		;b55d   ; poste de detras: estado
	ld a,002h		;b560   ; el de delante siempre a la vista
	ld (0880ch),a		;b562   ; poste de delante: estado
	ld hl,08814h		;b565   ; los 15 sprites de los postes
	call alturas_poste		;b568
	ld a,(08810h)		;b56b   ; poste de detras: estado
	cp 002h		;b56e   ; si el de detras espera, sus sprites van escondidos
	ld a,0cfh		;b570
	push af			;b572
	call nz,siete_iguales		;b573
	pop af			;b576
	push af			;b577
	call z,alturas_poste		;b578
	pop af			;b57b
	ld a,007h		;b57c
	jr z,ultimo_sprite		;b57e   ; el sprite 15 sigue al poste de detras
	ld a,0cfh		;b580
ultimo_sprite:
	ld (hl),a			;b582
	ret			;b583
siete_iguales:		; Pone A en siete sprites seguidos (el campo al que apunta HL)
	ld de,00004h		;b584
	ld b,007h		;b587
otro_igual:
	ld (hl),a			;b589
	add hl,de			;b58a
	djnz otro_igual		;b58b
	ret			;b58d
alturas_poste:		; Las siete Y de un poste, de 16 en 16 desde la 7
	ld de,00004h		;b58e
	ld b,007h		;b591
	ld a,007h		;b593   ; la primera, en la linea 7
otra_altura:
	ld (hl),a			;b595
	add hl,de			;b596
	add a,010h		;b597   ; el siguiente sprite, 16 lineas mas abajo
	djnz otra_altura		;b599
	ret			;b59b
lee_obstaculo:		; Del recorrido: en que metro esta el siguiente y que ficha tiene
	ld ix,(08854h)		;b59c   ; por donde va el recorrido
	ld l,(ix+000h)		;b5a0   ; el metro, dos bytes
	ld h,(ix+001h)		;b5a3   ; el metro, byte alto
	ld (08806h),hl		;b5a6   ; el metro del proximo obstaculo
	ld l,(ix+002h)		;b5a9   ; el numero de ficha
	ld h,000h		;b5ac
	add hl,hl			;b5ae   ; por 16
	add hl,hl			;b5af
	add hl,hl			;b5b0
	add hl,hl			;b5b1
	ld de,0dee6h		;b5b2   ; las fichas
	add hl,de			;b5b5
	ld (08851h),hl		;b5b6   ; la ficha del obstaculo
	inc hl			;b5b9
	inc hl			;b5ba
	ld a,(hl)			;b5bb   ; la forma del dibujo va en el tercer byte
	ld (08856h),a		;b5bc   ; la forma del siguiente
	ld de,00004h		;b5bf   ; cuatro bytes por obstaculo
	add ix,de		;b5c2
	ld (08854h),ix		;b5c4   ; por donde va el recorrido
	ret			;b5c8
compara:		; Compara HL con DE sin tocar HL: acarreo si es menor, cero si son iguales
	push hl			;b5c9
	or a			;b5ca
	sbc hl,de		;b5cb
	pop hl			;b5cd
	ret			;b5ce

; ----------------------------------------------------------------------
; ===== LA MARCA DEL PLANO =====
; ----------------------------------------------------------------------
mueve_marca_del_plano:		; La marca del plano avanza un punto cada 50 metros
	ld hl,(08803h)		;b5cf   ; el metro de la carrera
	ld de,(08857h)		;b5d2   ; el metro de la ultima vez
	ld (08857h),hl		;b5d6   ; donde va, para la proxima
	or a			;b5d9   ; metros recorridos en esta vuelta
	sbc hl,de		;b5da   ; metros desde la ultima vez
	ld de,(08859h)		;b5dc   ; metros de sobra
	add hl,de			;b5e0   ; mas los que sobraron
	ld de,00032h		;b5e1   ; 50 metros
	call compara		;b5e4
	ld de,00000h		;b5e7   ; menos de 50: la marca no se mueve
	ld bc,00000h		;b5ea
	jr c,guarda_sobra		;b5ed
	ld de,00064h		;b5ef
	call compara		;b5f2   ; de 50 a 99: un punto (dos bytes)
	ld de,00032h		;b5f5
	ld bc,00002h		;b5f8
	jr c,guarda_sobra		;b5fb
	ld de,00064h		;b5fd   ; 100 o mas: dos puntos
	ld bc,00004h		;b600
guarda_sobra:
	or a			;b603
	sbc hl,de		;b604   ; lo que sobra se guarda
	ld (08859h),hl		;b606   ; metros de sobra
	ld hl,(0885bh)		;b609   ; el punto del plano
	add hl,bc			;b60c   ; avanza por la lista de puntos
	push hl			;b60d
	ld hl,(08803h)		;b60e   ; el metro de la carrera
	ld de,01c34h		;b611   ; 7220 metros: la meta
	call compara		;b614
	pop hl			;b617   ; recupera el punto
	jr c,no_ha_llegado		;b618
	ld hl,097d8h		;b61a   ; el ultimo punto del plano
	jr pinta_marca		;b61d
no_ha_llegado:
	ld de,097b2h		;b61f   ; el cruce, donde se separan la segunda vuelta y la recta final
	call compara		;b622
	jr nz,mira_fin_de_vuelta		;b625
	ld a,(08863h)		;b627   ; ya ha dado una vuelta?
	or a			;b62a
	jr z,pinta_marca		;b62b   ; no: sigue por la vuelta
	ld hl,097c6h		;b62d   ; si: por la recta de meta
	jr pinta_marca		;b630
mira_fin_de_vuelta:
	ld de,097c6h		;b632   ; el final de la vuelta
	call compara		;b635
	jr nz,pinta_marca		;b638
	push hl			;b63a
	ld hl,(08803h)		;b63b   ; el metro de la carrera
	ld de,00fa0h		;b63e   ; y aun no lleva 4000 metros
	call compara		;b641
	pop hl			;b644
	jr nc,pinta_marca		;b645
	ld hl,09736h		;b647   ; otra vez al principio, un poco mas adelante
	ld a,001h		;b64a
	ld (08863h),a		;b64c   ; la segunda vuelta
pinta_marca:
	ld (0885bh),hl		;b64f   ; el punto del plano
	ld a,(0885dh)		;b652   ; cuenta del parpadeo
	dec a			;b655   ; parpadea cada 12 vueltas
	ld (0885dh),a		;b656   ; cada vuelta
	jr nz,elige_color		;b659
	ld a,00ch		;b65b
	ld (0885dh),a		;b65d   ; cuenta del parpadeo
	ld a,(0885eh)		;b660   ; encendido o apagado
	xor 001h		;b663   ; cambia de color
	ld (0885eh),a		;b665   ; encendido o apagado
elige_color:
	ld a,(0885eh)		;b668   ; encendido o apagado
	or a			;b66b
	ld a,001h		;b66c   ; negro
	jr z,manda_marca		;b66e
	ld a,009h		;b670   ; o rojo
manda_marca:
	ld c,a			;b672
	ld d,(hl)			;b673   ; los puntos son X, Y
	inc hl			;b674
	ld e,(hl)			;b675
	ld b,06ch		;b676   ; el dibujo de un punto de 2 x 2
	ld a,01fh		;b678   ; el sprite 31
	call manda_sprite		;b67a
	ret			;b67d
pinta_distancia:		; Lo que falta para la meta, en metros
	ld hl,01c34h		;b67e   ; 7220
	ld de,(08803h)		;b681   ; el metro de la carrera
	or a			;b685
	sbc hl,de		;b686
	jr nc,pinta_metros		;b688   ; pasada la meta, cero
	ld hl,00000h		;b68a
pinta_metros:
	ex de,hl			;b68d
	ld h,005h		;b68e   ; columna 5, fila 22
	ld l,016h		;b690
	call pinta_numero		;b692
	ret			;b695

; ----------------------------------------------------------------------
; ===== EL AZAR =====
; ----------------------------------------------------------------------
azar:		; Un numero al azar a partir del anterior y del registro R
	push hl			;b696
	ld hl,(0887ah)		;b697   ; la semilla del azar
	ld a,r		;b69a   ; R cambia con cada instruccion
	cp 03fh		;b69c   ; el acarreo sale de R
	adc hl,hl		;b69e   ; la semilla, girada
	adc hl,hl		;b6a0
	ld a,r		;b6a2
	adc a,h			;b6a4   ; y mezclada dos veces mas con R
	ld h,a			;b6a5
	ld a,r		;b6a6
	adc a,l			;b6a8
	adc a,h			;b6a9
	ld l,a			;b6aa
	ld (0887ah),hl		;b6ab   ; la semilla del azar
	xor h			;b6ae   ; mezcla los dos bytes
	pop hl			;b6af
	ret			;b6b0
azar_0_a_10:		; De 0 a 10; del 3 al 7 sale el doble de veces
	call azar		;b6b1
	and 00fh		;b6b4   ; de 0 a 15
	cp 00bh		;b6b6   ; de 0 a 10 vale
	ret c			;b6b8
	sub 008h		;b6b9   ; de 11 a 15 se quedan en 3 a 7
	ret			;b6bb
azar_0_a_7:
	push bc			;b6bc
	ld a,r		;b6bd   ; R girado...
	rlca			;b6bf
	rla			;b6c0
	ld c,a			;b6c1
	ld a,r		;b6c2
	rla			;b6c4
	xor c			;b6c5   ; ...con R otra vez
	ld c,a			;b6c6
	ld a,(0887ah)		;b6c7   ; la semilla del azar
	add a,c			;b6ca   ; y la semilla, solo el byte bajo
	ld (0887ah),a		;b6cb   ; la semilla del azar
	and 007h		;b6ce   ; de 0 a 7
	pop bc			;b6d0
	ret			;b6d1
azar_0_a_31:
	call azar		;b6d2
	and 01fh		;b6d5
	ret			;b6d7
azar_0_a_15:
	call azar		;b6d8
	and 00fh		;b6db
	ret			;b6dd

; ----------------------------------------------------------------------
; ===== EL LATIGO =====
; ----------------------------------------------------------------------
velocidad_con_latigo:		; Cada pulsacion nueva de izquierda o derecha acelera, y mas cuanto menos tiempo hace de la anterior
	ld a,(08911h)		;b6de   ; caida: 0 no, 1 cayendo, 2 en el suelo
	or a			;b6e1
	ret nz			;b6e2   ; caido: no
	ld a,(0891ch)		;b6e3   ; 0 en carrera, 2 cruzada la meta, 3 premios
	cp 002h		;b6e6
	ret nc			;b6e8   ; cruzada la meta: no
	call hay_pulsacion_nueva		;b6e9
	or a			;b6ec   ; ha habido pulsacion nueva?
	jr nz,acelera		;b6ed
	ld a,(08884h)		;b6ef   ; vueltas desde la ultima pulsacion
	inc a			;b6f2   ; cuenta las vueltas que hace de la ultima
	jr nz,frena		;b6f3
	ld a,0ffh		;b6f5   ; sin pasar de 255
frena:
	ld (08884h),a		;b6f7   ; vueltas desde la ultima pulsacion
	ld hl,08886h		;b6fa   ; cuenta para frenar
	dec (hl)			;b6fd
	jr nz,fin_de_frena		;b6fe   ; el contador vuelve siempre a 1: frena en todas las vueltas
	ld a,001h		;b700
	ld (08886h),a		;b702   ; cuenta para frenar
	ld a,(0887fh)		;b705   ; la velocidad
	sub 001h		;b708   ; uno menos de velocidad
	jr nc,guarda_velocidad		;b70a
	ld a,000h		;b70c   ; sin bajar de 0
guarda_velocidad:
	ld (0887fh),a		;b70e   ; a cero: la velocidad
fin_de_frena:
	ret			;b711
acelera:
	ld c,006h		;b712   ; como mucho cinco puntos por pulsacion
otro_punto:
	ld a,(0887fh)		;b714   ; cuanto mas corre, mas deprisa hay que pulsar
	ld e,a			;b717
	ld d,000h		;b718
	ld hl,0e3aeh		;b71a   ; tabla de vueltas por velocidad
	add hl,de			;b71d
	ld a,(08884h)		;b71e   ; vueltas desde la ultima pulsacion
	cp (hl)			;b721   ; llega a tiempo?
	jr z,a_tiempo		;b722
	jr nc,cuenta_de_cero		;b724   ; no: se acabo
a_tiempo:
	ld a,(0887fh)		;b726   ; la velocidad
	cp 05fh		;b729   ; 95 es el tope
	jr nc,cuenta_de_cero		;b72b
	dec c			;b72d
	jr z,cuenta_de_cero		;b72e
	ld hl,0887fh		;b730   ; la velocidad
	inc (hl)			;b733   ; un punto mas de velocidad
	jr otro_punto		;b734
cuenta_de_cero:
	xor a			;b736
	ld (08884h),a		;b737   ; a cero: vueltas desde la ultima pulsacion
	ret			;b73a
latigo_de_la_demo:		; En la demostracion el juego se pulsa solo
	ld hl,(08803h)		;b73b   ; el metro de la carrera
	ld de,00005h		;b73e   ; los primeros 5 metros, siempre
	call compara		;b741
	ld a,001h		;b744
	ret c			;b746
	xor a			;b747
	ld hl,08d74h		;b748   ; cuenta atras
	dec (hl)			;b74b
	ret nz			;b74c
	call azar_0_a_7		;b74d   ; y despues, cada 2 a 5 vueltas al azar
	and 003h		;b750
	inc a			;b752
	inc a			;b753
	ld (08d74h),a		;b754   ; cuenta de la demostracion
	ld a,001h		;b757   ; como si se hubiera pulsado
	ret			;b759
hay_pulsacion_nueva:		; A = 1 si acaba de pulsarse izquierda o derecha. Dejarla apretada no cuenta
	ld a,(08d71h)		;b75a   ; demostracion
	or a			;b75d
	jr nz,latigo_de_la_demo		;b75e   ; en la demostracion pulsa el juego
	call lee_direcciones		;b760   ; lo que hay pulsado ahora
	ld c,a			;b763
	ld d,000h		;b764
	ld a,(08885h)		;b766   ; teclas sueltas
	ld b,a			;b769   ; lo que estaba suelto en la vuelta anterior
	bit 2,c		;b76a   ; izquierda
	jr z,izquierda_suelta		;b76c
	bit 2,b		;b76e   ; estaba suelta?
	jr z,mira_derecha		;b770
	ld d,001h		;b772   ; si: pulsacion nueva
	res 2,b		;b774
	jr mira_derecha		;b776
izquierda_suelta:
	set 2,b		;b778
mira_derecha:
	bit 3,c		;b77a   ; derecha, lo mismo
	jr z,derecha_suelta		;b77c
	bit 3,b		;b77e
	jr z,guarda_teclas		;b780
	ld d,001h		;b782
	res 3,b		;b784
	jr guarda_teclas		;b786
derecha_suelta:
	set 3,b		;b788
guarda_teclas:
	ld a,b			;b78a
	ld (08885h),a		;b78b   ; teclas sueltas
	ld a,d			;b78e
	ret			;b78f
lee_direcciones:		; Los cursores y el mando 1, juntos: bit 0 arriba, 1 abajo, 2 izquierda, 3 derecha
	ld a,000h		;b790   ; los cursores
	call 000d5h		;b792   ; BIOS GTSTCK - Returns the joystick status
	call direccion_a_bits		;b795
	ld a,d			;b798
	push af			;b799
	ld a,001h		;b79a   ; el mando 1
	call 000d5h		;b79c   ; BIOS GTSTCK - Returns the joystick status
	call direccion_a_bits		;b79f
	pop af			;b7a2
	or d			;b7a3   ; vale cualquiera de los dos
	ret			;b7a4
direccion_a_bits:		; De las nueve direcciones de la BIOS a cuatro bits
	ld e,a			;b7a5
	ld d,000h		;b7a6   ; la direccion hace de indice
	ld hl,0b7aeh		;b7a8   ; nueve bytes
	add hl,de			;b7ab
	ld d,(hl)			;b7ac   ; los cuatro bits
	ret			;b7ad

; ----------------------------------------------------------------------
; DATOS bits_de_direccion: Los cuatro bits de cada direccion de GTSTCK: nada,
;   arriba, arriba-derecha...
;   0xb7ae..0xb7b7  (9 bytes)
DATA_bits_de_direccion:
	defb 000h,001h,009h,008h,00ah,002h,006h,004h,005h	; b7ae  .........

; ======================================================================
; CODIGO 0xb7b7..0xc55f  (3496 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS CAJONES Y EL ORDEN DE LOS SPRITES =====
; ----------------------------------------------------------------------
mueve_cajones:		; Los ocho cajones de salida se quedan atras cuando arranca la carrera
	ld a,(0888ah)		;b7b7   ; su estado
	or a			;b7ba
	ret z			;b7bb   ; ya no estan
	ld a,(0888ah)		;b7bc   ; su estado
	cp 002h		;b7bf   ; 2: saliendo por la izquierda
	jr z,cajones_saliendo		;b7c1
	ld a,(08800h)		;b7c3   ; corren con la pantalla
	ld c,a			;b7c6
	ld a,(08888h)		;b7c7   ; X de los cajones
	sub c			;b7ca
	ld (08888h),a		;b7cb   ; X de los cajones
	jr nc,pinta_cajones		;b7ce   ; siguen dentro
	add a,020h		;b7d0   ; 32 mas y el bit 7 del color, para esconderse poco a poco por el borde
	ld (08888h),a		;b7d2   ; X de los cajones
	ld a,002h		;b7d5
	ld (0888ah),a		;b7d7   ; estado 2
	ld hl,0888bh		;b7da   ; su color
	set 7,(hl)		;b7dd
	jr pinta_cajones		;b7df
cajones_saliendo:
	ld a,(08800h)		;b7e1   ; pixeles que corre la pantalla en esta vuelta
	ld c,a			;b7e4
	ld a,(08888h)		;b7e5   ; X de los cajones
	sub c			;b7e8
	ld (08888h),a		;b7e9   ; X de los cajones
	jr c,cajones_fuera		;b7ec   ; fuera
	cp 010h		;b7ee   ; quedan mas de 16: aun se ven
	jr nc,pinta_cajones		;b7f0
cajones_fuera:
	xor a			;b7f2
	ld (0888ah),a		;b7f3   ; fuera de la pantalla
	ld (08888h),a		;b7f6   ; X de los cajones
pinta_cajones:
	ld hl,(0890dh)		;b7f9   ; al final de la lista de sprites
	ld b,008h		;b7fc   ; ocho cajones
	ld c,011h		;b7fe   ; el primero en la linea 17
otro_cajon:
	ld (hl),c			;b800
	inc hl			;b801
	ld a,(08888h)		;b802   ; X de los cajones
	ld (hl),a			;b805
	inc hl			;b806   ; cerrado (0x44) o abierto (0x48)
	ld a,(08889h)		;b807   ; la misma para los ocho
	ld (hl),a			;b80a
	inc hl			;b80b
	ld a,(0888bh)		;b80c   ; azul, o azul con el bit 7
	ld (hl),a			;b80f
	inc hl			;b810
	ld a,00bh		;b811   ; uno cada 11 lineas: una calle
	add a,c			;b813
	ld c,a			;b814
	djnz otro_cajon		;b815
	ld (0890dh),hl		;b817   ; final de la lista de sprites
	ld a,(0890ch)		;b81a   ; sprites en la lista
	add a,008h		;b81d   ; ocho sprites mas en la lista
	ld (0890ch),a		;b81f   ; sprites en la lista
	ret			;b822
manda_por_altura:		; Ordena los sprites de abajo a arriba y los manda: el que esta mas abajo tapa a los demas
	call borra_copia		;b823
	ld a,(0890ch)		;b826   ; cuantos hay
	jr ordena_por_altura		;b829
manda_sprites:		; Los sprites del cuadro, con el jugador en su sitio
	ld a,(0888ah)		;b82b   ; su estado
	or a			;b82e
	jp z,en_dos_mitades		;b82f   ; sin cajones: se ordena de otra manera, mas rapida
	call borra_copia		;b832   ; borra la copia
	ld hl,08d0ch		;b835   ; el del jugador
	ld de,(0890dh)		;b838   ; al final de la lista, como uno mas
	ldi		;b83c
	ldi		;b83e
	ldi		;b840
	ldi		;b842
	ld a,(0890ch)		;b844   ; sprites en la lista
	inc a			;b847   ; uno mas
	ld (0890ch),a		;b848   ; sprites en la lista
ordena_por_altura:
	ld b,a			;b84b
	ld de,08c88h		;b84c   ; la copia que va a la VRAM
otro_mas_abajo:
	push bc			;b84f   ; quedan estos por colocar
	push de			;b850
	ld hl,0888ch		;b851   ; la lista
	ld de,00004h		;b854
	ld a,(0890ch)		;b857   ; mira todos
	ld b,a			;b85a
	ld c,000h		;b85b   ; el mayor hasta ahora
mira_uno:
	ld a,(hl)			;b85d   ; su Y
	cp c			;b85e   ; mas abajo que el mejor?
	jr c,siguiente_de_la_lista		;b85f
	ld c,a			;b861
	ld (0890fh),hl		;b862   ; apunta cual
siguiente_de_la_lista:
	add hl,de			;b865
	djnz mira_uno		;b866
	pop de			;b868   ; el elegido se copia
	ld hl,(0890fh)		;b869   ; el elegido
	ldi		;b86c   ; Y, X, dibujo y color
	ldi		;b86e
	ldi		;b870
	ldi		;b872
	ld hl,(0890fh)		;b874   ; el elegido
	ld (hl),000h		;b877   ; y se borra de la lista con Y = 0
	pop bc			;b879
	djnz otro_mas_abajo		;b87a
	ld hl,08c88h		;b87c   ; la copia de los sprites
	ld de,01b00h		;b87f   ; atributos del sprite 0
	ld b,040h		;b882   ; los 16 primeros
	call manda_a_vram		;b884
	ret			;b887
borra_copia:		; Esconde los 16 sprites de la copia
	ld hl,08c88h		;b888   ; la copia de los sprites
	ld de,00004h		;b88b
	ld b,010h		;b88e
	ld a,0c8h		;b890   ; 0xC8: debajo de la pantalla
borra_uno:
	ld (hl),a			;b892
	add hl,de			;b893
	djnz borra_uno		;b894
	ret			;b896
en_dos_mitades:		; Los que estan mas abajo que el jugador, delante de el; los demas, detras
	call borra_detras		;b897
	ld hl,08d0ch		;b89a   ; el jugador va en medio
	ld a,(hl)			;b89d
	ld de,08cc8h		;b89e   ; en la posicion 16 de la copia
	ldi		;b8a1
	ldi		;b8a3
	ldi		;b8a5
	ldi		;b8a7
	ld hl,08cc4h		;b8a9   ; los de delante crecen hacia atras
	ld (08d08h),hl		;b8ac   ; sitio para el siguiente de delante
	ld hl,08ccch		;b8af   ; y los de detras, hacia delante
	ld (08d0ah),hl		;b8b2   ; y para el siguiente de detras
	ld c,a			;b8b5   ; la Y del jugador
	ld a,(0890ch)		;b8b6   ; sprites en la lista
	or a			;b8b9
	jr z,manda_desde_el_primero		;b8ba   ; no hay nadie mas
	ld b,a			;b8bc
	ld hl,0888ch		;b8bd   ; la lista de los rivales
otro_rival_a_su_sitio:
	push bc			;b8c0
	ld a,c			;b8c1   ; la Y del jugador
	cp (hl)			;b8c2   ; mas abajo que el jugador?
	jr c,delante		;b8c3
	ld de,(08d0ah)		;b8c5   ; no: detras
	ldi		;b8c9   ; cuatro bytes
	ldi		;b8cb
	ldi		;b8cd
	ldi		;b8cf
	ld (08d0ah),de		;b8d1   ; el sitio del siguiente de detras
	jr siguiente_rival		;b8d5
delante:
	ld de,(08d08h)		;b8d7   ; si: delante
	ldi		;b8db
	ldi		;b8dd
	ldi		;b8df
	ldi		;b8e1
	push hl			;b8e3
	ld hl,0fff8h		;b8e4   ; el siguiente, 4 bytes antes de este
	add hl,de			;b8e7   ; 4 bytes atras, contando los que ya ha andado ldi
	ld (08d08h),hl		;b8e8   ; sitio para el siguiente de delante
	pop hl			;b8eb
siguiente_rival:
	pop bc			;b8ec
	djnz otro_rival_a_su_sitio		;b8ed
manda_desde_el_primero:
	ld hl,(08d08h)		;b8ef   ; sitio para el siguiente de delante
	ld de,00004h		;b8f2   ; el primero de delante es donde empieza lo que se manda
	add hl,de			;b8f5
	ld de,01b00h		;b8f6
	ld b,040h		;b8f9   ; 16 sprites
	call manda_a_vram		;b8fb
	ret			;b8fe
borra_detras:		; Esconde los quince sitios de detras del jugador
	ld hl,08ccch		;b8ff   ; la copia de los sprites
	ld b,00fh		;b902
	ld de,00004h		;b904
	ld a,0c8h		;b907
borra_otro:
	ld (hl),a			;b909
	add hl,de			;b90a
	djnz borra_otro		;b90b
	ret			;b90d

; ----------------------------------------------------------------------
; ===== EL JUGADOR =====
; ----------------------------------------------------------------------
jugador:		; Mueve al jugador y prepara su sprite: caballo y jinete juntos, o cada uno por su lado si se ha caido
	call segun_estado		;b90e
	ld a,(08911h)		;b911   ; caida: 0 no, 1 cayendo, 2 en el suelo
	or a			;b914
	jr nz,sprites_de_caido		;b915   ; caido
	ld hl,08d0ch		;b917   ; el sprite del jugador
	ld a,(0891eh)		;b91a   ; Y del caballo
	ld (hl),a			;b91d   ; Y
	inc hl			;b91e
	ld a,(0891dh)		;b91f   ; X del caballo
	ld (hl),a			;b922   ; X
	inc hl			;b923
	ld a,(08920h)		;b924   ; dibujo del caballo
	ld (hl),a			;b927   ; el dibujo del caballo
	inc hl			;b928
	ld (hl),00fh		;b929   ; blanco
	ret			;b92b
sprites_de_caido:
	ld a,(0891bh)		;b92c   ; el paso de la caida
	or a			;b92f
	jr z,dibujo_de_caida		;b930   ; el 0 y el 1 usan el mismo dibujo
	dec a			;b932
dibujo_de_caida:
	add a,a			;b933   ; dos dibujos por paso: caballo y jinete
	ld e,a			;b934
	ld d,000h		;b935
	ld hl,0e647h		;b937   ; la tabla
	add hl,de			;b93a
	ex de,hl			;b93b
	ld hl,08d0ch		;b93c   ; el caballo
	ld a,(08912h)		;b93f   ; caida: Y del caballo
	ld (hl),a			;b942
	inc hl			;b943
	ld a,(08913h)		;b944   ; caida: X del caballo
	ld (hl),a			;b947
	inc hl			;b948
	ld a,(de)			;b949   ; su dibujo
	ld (hl),a			;b94a
	inc hl			;b94b
	ld (hl),00fh		;b94c
	ld hl,(0890dh)		;b94e   ; el jinete, como un sprite mas de la lista
	ld a,(08914h)		;b951   ; caida: Y del jinete
	or a			;b954
	jr nz,y_del_jinete		;b955   ; Y = 0 lo borraria la ordenacion: se cambia por 255
	dec a			;b957
y_del_jinete:
	ld (hl),a			;b958
	inc hl			;b959
	ld a,(08915h)		;b95a   ; caida: X del jinete
	ld (hl),a			;b95d
	inc hl			;b95e
	inc de			;b95f   ; el segundo de la pareja
	ld a,(08911h)		;b960   ; caida: 0 no, 1 cayendo, 2 en el suelo
	cp 002h		;b963   ; ya en el suelo?
	ld a,0ech		;b965   ; jinete tumbado
	jr z,pon_jinete		;b967
	ld a,(de)			;b969
pon_jinete:
	ld (hl),a			;b96a
	inc hl			;b96b
	ld (hl),00fh		;b96c
	inc hl			;b96e
	ld (0890dh),hl		;b96f   ; final de la lista de sprites
	ld hl,0890ch		;b972   ; un sprite mas en la lista
	inc (hl)			;b975
	ret			;b976
segun_estado:		; Que hace el jugador en esta vuelta
	ld a,(08911h)		;b977   ; caida: 0 no, 1 cayendo, 2 en el suelo
	cp 001h		;b97a   ; cayendo
	jp z,cayendo		;b97c
	cp 002h		;b97f   ; en el suelo
	jp z,en_el_suelo		;b981
	ld a,(0891ch)		;b984   ; 0 en carrera, 2 cruzada la meta, 3 premios
	cp 000h		;b987   ; 0 y 1: en carrera
	jp z,en_carrera		;b989
	cp 001h		;b98c
	jp z,en_carrera		;b98e
	cp 002h		;b991   ; 2: cruzada la meta
	jp z,se_va_por_la_derecha		;b993
	cp 003h		;b996   ; 3: los premios
	jp z,premios		;b998
	ret			;b99b
se_va_por_la_derecha:		; Cruzada la meta, el caballo sigue solo
	call galopa		;b99c   ; sigue galopando
	ld a,(0891dh)		;b99f   ; X del caballo
	add a,004h		;b9a2   ; 4 pixeles por vuelta
	ld (0891dh),a		;b9a4   ; X del caballo
	ret nc			;b9a7   ; todavia se ve
	ld a,0c8h		;b9a8   ; fuera: escondido
	ld (0891eh),a		;b9aa   ; Y del caballo
	ld a,003h		;b9ad   ; y a los premios
	ld (0891ch),a		;b9af   ; 0 en carrera, 2 cruzada la meta, 3 premios
	ret			;b9b2
en_carrera:
	ld a,(08d71h)		;b9b3   ; demostracion
	or a			;b9b6
	call nz,boton_nuevo		;b9b7   ; en la demostracion se mira si pulsan para jugar
	ld a,(0891fh)		;b9ba   ; saltando
	or a			;b9bd
	jr nz,saltando		;b9be   ; saltando
	call galopa		;b9c0   ; la zancada
	call boton		;b9c3   ; el salto o el latigo
	call cambia_de_calle		;b9c6   ; y cambiar de calle
	ret			;b9c9
saltando:
	ld hl,(08923h)		;b9ca   ; el siguiente paso del salto
	inc hl			;b9cd
	inc hl			;b9ce
	ld (08923h),hl		;b9cf   ; por donde va el salto
paso_del_salto:
	ld hl,(08923h)		;b9d2   ; por donde va el salto
	ld a,(hl)			;b9d5   ; el dibujo
	ld (08920h),a		;b9d6   ; dibujo del caballo
	inc hl			;b9d9
	ld a,(0891eh)		;b9da   ; su parte de altura, con signo
	add a,(hl)			;b9dd
	ld (0891eh),a		;b9de   ; Y del caballo
	ld a,(hl)			;b9e1
	neg		;b9e2   ; y con el signo cambiado
	ld c,a			;b9e4
	ld a,(08922h)		;b9e5   ; altura a la que va
	add a,c			;b9e8   ; se suma a la altura a la que va
	ld (08922h),a		;b9e9   ; altura a la que va
	ld hl,(08923h)		;b9ec   ; por donde va el salto
	inc hl			;b9ef
	inc hl			;b9f0
	ld a,(hl)			;b9f1
	cp 0ffh		;b9f2   ; el salto acaba en 0xFF
	ret nz			;b9f4
	ld a,080h		;b9f5   ; en el suelo: vuelve la zancada
	ld (08920h),a		;b9f7   ; dibujo del caballo
	xor a			;b9fa
	ld (0891fh),a		;b9fb   ; a cero: saltando
	ld (08922h),a		;b9fe   ; altura a la que va
	ld a,(08925h)		;ba01   ; donde esta el borde de delante del obstaculo
	cp 070h		;ba04   ; aun no lo ha alcanzado: ha caido antes
	jp nc,ha_caido_antes		;ba06
	ld a,(08926h)		;ba09   ; y el de detras
	sub 004h		;ba0c   ; los cascos de atras, 4 pixeles antes
	cp 070h		;ba0e   ; ha caido mas alla del borde de detras?
	jr c,lo_ha_pasado		;ba10   ; si: lo ha pasado
	ld a,020h		;ba12   ; no: ha caido dentro, 32 menos de velocidad
	call frena_a		;ba14
	ld a,01eh		;ba17   ; el chapoteo
	ld c,002h		;ba19   ; canal B
	call pide_efecto		;ba1b
	ld a,010h		;ba1e   ; 16 vueltas sin ruido de cascos
	ld (08d6dh),a		;ba20   ; vueltas sin ruido de cascos
	ld a,001h		;ba23   ; obstaculo juzgado
	ld (08d6ch),a		;ba25   ; obstaculo ya juzgado
	ld a,001h		;ba28   ; la salpicadura en vez de los puntos
	ld (08d6fh),a		;ba2a   ; salpicadura en vez de puntos
	ld a,(0891dh)		;ba2d   ; en la X del caballo
	ld (08935h),a		;ba30   ; X del cartel
	ld a,(0891eh)		;ba33   ; y en su Y
	ld (08c4ch),a		;ba36   ; Y del cartel
	ld a,070h		;ba39   ; el dibujo de la salpicadura
	ld (0893eh),a		;ba3b   ; dibujo del cartel
	ld a,00fh		;ba3e   ; blanca
	ld (08936h),a		;ba40   ; color del cartel
	ld a,001h		;ba43
	ld (08937h),a		;ba45   ; hay cartel de puntos
	ld a,014h		;ba48   ; 20 vueltas
	ld (08d70h),a		;ba4a   ; vueltas de salpicadura
	ret			;ba4d
lo_ha_pasado:
	ld a,001h		;ba4e   ; obstaculo juzgado
	ld (08d6ch),a		;ba50   ; obstaculo ya juzgado
	ld a,018h		;ba53   ; caer frena 24 puntos
	call frena_a		;ba55
	ld a,(08927h)		;ba58   ; lo ha rozado, o ha saltado tarde?
	or a			;ba5b
	ret nz			;ba5c   ; entonces no hay puntos
	ld a,001h		;ba5d   ; se ensenian los puntos
	ld (08937h),a		;ba5f   ; hay cartel de puntos
	ld a,(08926h)		;ba62   ; un poco mas alla del borde de detras
	add a,010h		;ba65
	ld (08935h),a		;ba67   ; X del cartel
	ld a,(08928h)		;ba6a   ; el dibujo de los que valen
	ld (0893eh),a		;ba6d   ; dibujo del cartel
	ld a,(08929h)		;ba70   ; en su color
	ld (08936h),a		;ba73   ; color del cartel
	ld a,067h		;ba76   ; linea 103
	ld (08c4ch),a		;ba78   ; Y del cartel
	xor a			;ba7b
	ld (08d6fh),a		;ba7c   ; a cero: salpicadura en vez de puntos
	ld hl,08d73h		;ba7f   ; obstaculos pasados limpiamente
	inc (hl)			;ba82
	ld a,(hl)			;ba83
	cp 01dh		;ba84   ; 29?
	jr nc,veintinueve_limpios		;ba86
	ld a,01fh		;ba88   ; los puntos suenan
	ld c,002h		;ba8a   ; canal B
	call pide_efecto		;ba8c
	ld de,(0893ah)		;ba8f   ; los de este obstaculo
	call suma_puntos		;ba93
	ret			;ba96
veintinueve_limpios:
	ld de,01000h		;ba97   ; 1000 en BCD: con el cero de la derecha, 10000 puntos
	call suma_puntos		;ba9a
	ld a,0fch		;ba9d   ; el dibujo de 10000
	ld (0893eh),a		;ba9f   ; dibujo del cartel
	ld a,021h		;baa2   ; y otra musiquilla
	ld c,002h		;baa4   ; canal B
	call pide_efecto		;baa6
	ret			;baa9
ha_caido_antes:
	ld a,018h		;baaa
	call frena_a		;baac
	ret			;baaf
frena_a:		; Le quita A a la velocidad, sin bajar de 0
	ld c,a			;bab0
	ld a,(0887fh)		;bab1   ; la velocidad
	sub c			;bab4
	jr nc,guarda_frenado		;bab5
	ld a,000h		;bab7   ; el sonido 0x00: un casco
guarda_frenado:
	ld (0887fh),a		;bab9   ; a cero: la velocidad
	ret			;babc
cayendo:		; La caida, un paso cada 4 vueltas
	ld hl,0893fh		;babd   ; vueltas hasta el paso siguiente
	dec (hl)			;bac0   ; cuenta atras
	ret nz			;bac1
	ld (hl),004h		;bac2   ; cuatro vueltas por paso
	ld a,(0891bh)		;bac4   ; cada paso tiene su sonido, del 2 en adelante
	add a,002h		;bac7
	ld c,002h		;bac9   ; canal B
	call pide_efecto		;bacb
	ld a,(0891bh)		;bace   ; paso de la caida
	inc a			;bad1
	ld (0891bh),a		;bad2   ; paso de la caida
	cp 005h		;bad5   ; los cuatro primeros pasos
	jr nc,jinete_por_tabla		;bad7
	call primeros_pasos		;bad9
	ret			;badc
jinete_por_tabla:
	cp 010h		;badd   ; del 5 al 15 el jinete va por tabla
	jr nc,rodando		;badf
	call vuelo_del_jinete		;bae1   ; y ya esta: el caballo no se mueve mas
	ret			;bae4
rodando:
	cp 010h		;bae5   ; justo en el 16
	jr nz,baja_al_jinete		;bae7
	ld a,(08918h)		;bae9   ; lo que ha bajado el caballo
	ld c,a			;baec   ; y lo alto que iba
	ld a,(08919h)		;baed   ; la altura de la que cae
	sub c			;baf0
	add a,00dh		;baf1   ; lo que le queda al jinete hasta el suelo
	ld (0891ah),a		;baf3   ; lo que le queda por bajar al jinete
	and 001h		;baf6   ; si es impar, un pixel ya
	jr z,baja_al_jinete		;baf8   ; par: de dos en dos
	ld hl,08914h		;bafa   ; caida: Y del jinete
	inc (hl)			;bafd
	ld hl,0891ah		;bafe   ; lo que le queda por bajar al jinete
	dec (hl)			;bb01
baja_al_jinete:
	ld a,(0891ah)		;bb02   ; lo que le queda por bajar al jinete
	or a			;bb05
	jr z,en_el_suelo_ya		;bb06
	ld hl,08914h		;bb08   ; caida: Y del jinete
	inc (hl)			;bb0b   ; dos pixeles por paso
	inc (hl)			;bb0c
	ld hl,0891ah		;bb0d   ; lo que le queda por bajar al jinete
	dec (hl)			;bb10   ; dos menos
	dec (hl)			;bb11
	jr z,en_el_suelo_ya		;bb12
	ret			;bb14
en_el_suelo_ya:
	ld a,019h		;bb15   ; el golpe
	ld c,002h		;bb17   ; canal B
	call pide_efecto		;bb19
	ld a,002h		;bb1c   ; estado 2: en el suelo
	ld (08911h),a		;bb1e   ; caida: 0 no, 1 cayendo, 2 en el suelo
	ld hl,00000h		;bb21   ; a contar tres segundos
	ld (08938h),hl		;bb24   ; a cero: la cuenta de cuadros
	ld a,(0887eh)		;bb27   ; cada caida cuesta 8 de fuerza
	sub 008h		;bb2a
	ld (0887eh),a		;bb2c   ; la fuerza
	jr nc,pinta_y_sale		;bb2f   ; sin bajar de 0
	xor a			;bb31
	ld (0887eh),a		;bb32   ; a cero: la fuerza
pinta_y_sale:
	call pinta_fuerza		;bb35
	ret			;bb38
en_el_suelo:		; Tres segundos, y a montar otra vez o se acabo
	ld hl,(08938h)		;bb39   ; la cuenta de cuadros
	ld de,000b4h		;bb3c   ; 180 cuadros
	call compara		;bb3f   ; compara con la cuenta de cuadros
	ret c			;bb42
	ld a,(08d71h)		;bb43   ; demostracion
	or a			;bb46
	jp nz,titulo		;bb47   ; en la demostracion, al titulo
	call esconde_postes		;bb4a   ; quita el obstaculo que hubiera
	call pinta_pista		;bb4d
	call pinta_hierba		;bb50   ; y vuelve a pintar la hierba
	xor a			;bb53
	ld (08911h),a		;bb54   ; ya no esta caido
	ld (0891fh),a		;bb57   ; saltando
	ld (08922h),a		;bb5a   ; altura a la que va
	ld (08d6ah),a		;bb5d   ; la velocidad del latigazo
	ld (0887fh),a		;bb60   ; la velocidad
	ld a,(08802h)		;bb63   ; hay obstaculo a la vista
	or a			;bb66
	call nz,siguiente_obstaculo		;bb67   ; pasa al siguiente obstaculo: no hay que repetir el salto
	ld a,(08d6eh)		;bb6a   ; tiempo agotado
	or a			;bb6d
	jp nz,fin_de_partida		;bb6e   ; se han pasado los 500 segundos: fin
	ld a,(0887eh)		;bb71   ; la fuerza
	or a			;bb74
	jp z,fin_de_partida		;bb75   ; sin fuerza: fin
	ld a,(08934h)		;bb78   ; caballos de reserva
	or a			;bb7b
	jp z,fin_de_partida		;bb7c   ; sin caballos de reserva: fin
	dec a			;bb7f   ; uno menos
	ld (08934h),a		;bb80   ; caballos de reserva
	call pinta_reservas		;bb83
	ld a,080h		;bb86
	ld (08920h),a		;bb88   ; dibujo del caballo
	ld a,012h		;bb8b   ; sale en la calle de arriba
	ld (0891eh),a		;bb8d   ; Y del caballo
	ld a,020h		;bb90   ; 32 vueltas sin chocar con nadie
	ld (08d6bh),a		;bb92   ; vueltas sin chocar
	xor a			;bb95
	ld (08d76h),a		;bb96   ; a cero: el cartel FIGHT tiene que sonar
	ld a,001h		;bb99   ; una vuelta sin ruido de cascos
	ld (08d6dh),a		;bb9b   ; vueltas sin ruido de cascos
	ld a,(08937h)		;bb9e   ; quedaban unos puntos en pantalla?
	or a			;bba1
	ret z			;bba2   ; no
	ld a,064h		;bba3   ; si: el cartel FIGHT con la cara del caballo
	ld (0893eh),a		;bba5   ; dibujo del cartel
	ld a,05fh		;bba8   ; linea 95
	ld (08c4ch),a		;bbaa   ; Y del cartel
	ld a,001h		;bbad   ; y que suene
	ld (08d76h),a		;bbaf   ; el cartel FIGHT tiene que sonar
	ret			;bbb2
primeros_pasos:		; Los pasos 1 a 4: el caballo cae y el jinete sale despedido
	cp 001h		;bbb3
	jp z,paso_1		;bbb5
	cp 002h		;bbb8
	jp z,paso_2		;bbba
	ld a,(08916h)		;bbbd   ; paso 3 y 4
	ld c,a			;bbc0   ; un cuarto de la altura
	ld a,(08912h)		;bbc1   ; caida: Y del caballo
	add a,c			;bbc4   ; baja
	ld (08912h),a		;bbc5   ; caida: Y del caballo
	ld b,a			;bbc8
	ld a,(08917h)		;bbc9   ; el resto
	or a			;bbcc   ; y un pixel mas mientras quede resto
	jr z,empuja		;bbcd
	dec a			;bbcf
	ld (08917h),a		;bbd0   ; el resto
	ld a,b			;bbd3
	inc a			;bbd4
	ld (08912h),a		;bbd5   ; caida: Y del caballo
empuja:
	ld a,(08913h)		;bbd8   ; caida: X del caballo
	add a,003h		;bbdb   ; el caballo resbala 3 pixeles
	ld (08913h),a		;bbdd   ; a la derecha
	ld a,(08915h)		;bbe0   ; caida: X del jinete
	add a,002h		;bbe3   ; el jinete, 2
	ld (08915h),a		;bbe5   ; dos pixeles
	ld a,(08914h)		;bbe8   ; caida: Y del jinete
	sub 002h		;bbeb   ; y sube 2
	ld (08914h),a		;bbed   ; hacia arriba
	ret			;bbf0
paso_1:
	ld a,(08916h)		;bbf1   ; el caballo baja un cuarto de lo que habia subido
	ld c,a			;bbf4
	ld a,(08912h)		;bbf5   ; caida: Y del caballo
	add a,c			;bbf8   ; baja
	ld (08912h),a		;bbf9   ; caida: Y del caballo
	ld b,a			;bbfc
	ld a,(08918h)		;bbfd   ; lo que lleva bajado
	add a,c			;bc00   ; y se apunta
	ld (08918h),a		;bc01   ; lo que ha bajado
	ld c,a			;bc04
	ld a,(08917h)		;bc05   ; el resto
	or a			;bc08   ; queda resto?
	jr z,resbala		;bc09
	dec a			;bc0b
	ld (08917h),a		;bc0c   ; el resto
	ld a,b			;bc0f   ; un pixel del resto
	inc a			;bc10
	ld (08912h),a		;bc11   ; caida: Y del caballo
	ld a,c			;bc14
	inc a			;bc15
	ld (08918h),a		;bc16   ; lo que ha bajado
resbala:
	ld a,(08913h)		;bc19   ; caida: X del caballo
	add a,003h		;bc1c
	ld (08913h),a		;bc1e   ; caida: X del caballo
	ret			;bc21
paso_2:		; Igual, y aparece el jinete
	ld a,(08916h)		;bc22   ; lo que baja por paso
	ld c,a			;bc25
	ld a,(08912h)		;bc26   ; caida: Y del caballo
	add a,c			;bc29
	ld (08912h),a		;bc2a   ; caida: Y del caballo
	ld b,a			;bc2d
	ld a,(08918h)		;bc2e   ; lo que ha bajado
	add a,c			;bc31
	ld (08918h),a		;bc32   ; lo que ha bajado
	ld c,a			;bc35
	ld a,(08917h)		;bc36   ; el resto
	or a			;bc39
	jr z,sale_el_jinete		;bc3a
	dec a			;bc3c
	ld (08917h),a		;bc3d   ; el resto
	ld a,b			;bc40
	inc a			;bc41
	ld (08912h),a		;bc42   ; caida: Y del caballo
	ld a,c			;bc45
	inc a			;bc46
	ld (08918h),a		;bc47   ; lo que ha bajado
sale_el_jinete:
	ld a,(08913h)		;bc4a   ; caida: X del caballo
	add a,003h		;bc4d
	ld (08913h),a		;bc4f   ; caida: X del caballo
	ld a,(08913h)		;bc52   ; a partir del sitio del caballo
	add a,008h		;bc55   ; 8 pixeles delante del caballo
	ld (08915h),a		;bc57   ; caida: X del jinete
	ld a,(08912h)		;bc5a   ; caida: Y del caballo
	add a,0fch		;bc5d   ; y 4 mas arriba
	ld (08914h),a		;bc5f   ; caida: Y del jinete
	ret			;bc62
vuelo_del_jinete:		; Los pasos 5 a 15, por tabla: X, Y
	sub 005h		;bc63   ; desde el paso 5
	add a,a			;bc65   ; dos bytes por paso
	ld e,a			;bc66
	ld d,000h		;bc67
	ld hl,0e631h		;bc69   ; la tabla
	add hl,de			;bc6c
	ld a,(08915h)		;bc6d   ; caida: X del jinete
	add a,(hl)			;bc70   ; X
	ld (08915h),a		;bc71   ; caida: X del jinete
	inc hl			;bc74
	ld a,(08914h)		;bc75   ; caida: Y del jinete
	add a,(hl)			;bc78   ; Y
	ld (08914h),a		;bc79   ; caida: Y del jinete
	ret			;bc7c
boton:		; El boton salta si hay un obstaculo a la vista, y si no, es un latigazo
	ld a,(08d71h)		;bc7d   ; demostracion
	or a			;bc80
	jp nz,salta_la_demo		;bc81   ; la demostracion salta sola
	call boton_nuevo		;bc84
	or a			;bc87
	jr nz,boton_pulsado		;bc88   ; pulsado
	ld a,(08d63h)		;bc8a   ; vueltas de empuje del latigazo
	or a			;bc8d
	ret z			;bc8e   ; el empuje del ultimo latigazo ha acabado
	dec a			;bc8f
	ld (08d63h),a		;bc90   ; vueltas de empuje del latigazo
	ld a,(08d6ah)		;bc93   ; mientras dura, la velocidad no baja
	ld (0887fh),a		;bc96   ; la velocidad
	ret			;bc99
boton_pulsado:
	ld a,(08802h)		;bc9a   ; hay obstaculo a la vista
	or a			;bc9d
	jr nz,salta		;bc9e   ; con obstaculo a la vista: saltar
	ld hl,(08c53h)		;bca0   ; sin el, latigo: cansa 220
	ld de,000dch		;bca3
	add hl,de			;bca6   ; se suma al cansancio
	ld (08c53h),hl		;bca7   ; cansancio acumulado
	ld a,004h		;bcaa   ; 4 vueltas
	ld (08d63h),a		;bcac   ; vueltas de empuje del latigazo
	ld a,(0887fh)		;bcaf   ; la velocidad
	add a,008h		;bcb2   ; 8 puntos mas de velocidad
	cp 060h		;bcb4
	jr c,guarda_empuje		;bcb6
	ld a,05fh		;bcb8   ; 95 como mucho
guarda_empuje:
	ld (0887fh),a		;bcba   ; la velocidad
	ld (08d6ah),a		;bcbd   ; la velocidad del latigazo
	ret			;bcc0
salta:
	ld a,(0891fh)		;bcc1   ; saltando
	or a			;bcc4
	ret nz			;bcc5   ; ya esta saltando
	ld a,(08d6ch)		;bcc6   ; obstaculo ya juzgado
	or a			;bcc9
	ret nz			;bcca   ; ya ha juzgado este obstaculo: un solo salto por cada uno
	ld a,(0887fh)		;bccb   ; la velocidad entre 8
	srl a		;bcce
	srl a		;bcd0
	srl a		;bcd2
	sub 005h		;bcd4   ; menos 5: por debajo de 40 no salta
	ret c			;bcd6
	ld l,a			;bcd7
	ld h,000h		;bcd8
	add hl,hl			;bcda   ; 64 bytes por salto
	add hl,hl			;bcdb
	add hl,hl			;bcdc
	add hl,hl			;bcdd
	add hl,hl			;bcde
	add hl,hl			;bcdf
	ld de,0e40eh		;bce0   ; el salto que toca: siete, cada uno mas alto
	add hl,de			;bce3   ; el principio de ese salto
	ld (08923h),hl		;bce4   ; por donde va el salto
	ld a,001h		;bce7
	ld (0891fh),a		;bce9   ; saltando
	ld a,001h		;bcec   ; de entrada, sin puntos
	ld (08927h),a		;bcee   ; este salto no da puntos
	ld a,(08802h)		;bcf1   ; hay obstaculo a la vista
	or a			;bcf4
	jp z,paso_del_salto		;bcf5
	ld a,(08925h)		;bcf8   ; borde de delante del obstaculo
	cp 080h		;bcfb   ; el obstaculo esta ya a menos de 128?
	jp c,paso_del_salto		;bcfd   ; si: ha saltado tarde, sin puntos
	xor a			;bd00
	ld (08927h),a		;bd01   ; no: ha saltado con sitio y puede puntuar
	jp paso_del_salto		;bd04
salta_la_demo:		; Salta en cinco metros fijos, a 13 metros (10 en el ultimo) del punto en que asoma cada uno de los cinco primeros obstaculos
	ld hl,(08803h)		;bd07   ; el metro de la carrera
	ld de,00224h		;bd0a   ; 548 metros
	call compara		;bd0d
	jp z,salta		;bd10
	ld de,002b0h		;bd13   ; 688
	call compara		;bd16
	jp z,salta		;bd19
	ld de,00332h		;bd1c   ; 818
	call compara		;bd1f
	jp z,salta		;bd22
	ld de,003aah		;bd25   ; 938
	call compara		;bd28
	jp z,salta		;bd2b
	ld de,00447h		;bd2e   ; 1095, solo 10 metros. Despues ya no salta mas
	call compara		;bd31
	jp z,salta		;bd34
	ret			;bd37
cambia_de_calle:		; Arriba y abajo, si va a mas de 16
	ld a,(0891fh)		;bd38   ; saltando
	or a			;bd3b
	ret nz			;bd3c   ; en el aire no
	ld a,(0887fh)		;bd3d   ; la velocidad
	cp 010h		;bd40
	ret c			;bd42   ; parado no
	call arriba_o_abajo		;bd43
	add a,a			;bd46   ; dos pixeles
	ld c,a			;bd47
	ld a,(0891eh)		;bd48   ; Y del caballo
	add a,c			;bd4b
	ld (0891eh),a		;bd4c   ; Y del caballo
	ld a,(0891eh)		;bd4f   ; Y del caballo
	cp 008h		;bd52   ; se ha salido por arriba?
	jr c,fuera_de_la_pista		;bd54
	cp 060h		;bd56   ; o por abajo?
	ret c			;bd58
fuera_de_la_pista:
	jp al_suelo		;bd59   ; fuera de la pista: al suelo
mira_choque:		; Entre los dos bordes del obstaculo hay que ir lo bastante alto
	ld a,(08911h)		;bd5c   ; caida: 0 no, 1 cayendo, 2 en el suelo
	or a			;bd5f
	ret nz			;bd60   ; ya caido
	ld a,(08802h)		;bd61   ; hay obstaculo a la vista
	or a			;bd64
	ret z			;bd65
	ld a,(08925h)		;bd66   ; borde de delante del obstaculo
	ld c,a			;bd69
	cp 080h		;bd6a   ; el obstaculo aun no ha llegado al caballo
	ret nc			;bd6c
	ld a,(0892ah)		;bd6d   ; el ancho de la zona
	add a,c			;bd70
	cp 070h		;bd71
	ret c			;bd73   ; ya la ha pasado
	ld a,(0892bh)		;bd74   ; lo alto que hay que ir
	ld c,a			;bd77
	ld a,(08922h)		;bd78   ; lo alto que va
	sub c			;bd7b
	ret nc			;bd7c   ; llega de sobra
	neg		;bd7d   ; los pixeles que le faltan
	cp 005h		;bd7f   ; de 5 en adelante, al suelo
	jp nc,al_suelo		;bd81
	ld a,008h		;bd84   ; de 1 a 4 lo roza: 8 menos de velocidad, en cada vuelta
	call frena_a		;bd86
	ld a,001h		;bd89   ; y no da puntos
	ld (08927h),a		;bd8b   ; este salto no da puntos
	ld a,018h		;bd8e
	ld (08d6dh),a		;bd90   ; 24 vueltas sin ruido de cascos
	ld a,001h		;bd93   ; el ruido de las ramas
	ld c,002h		;bd95   ; canal B
	call pide_efecto		;bd97
	ret			;bd9a
al_suelo:		; Empieza la caida
	ld a,001h		;bd9b
	ld (08911h),a		;bd9d   ; caida: 0 no, 1 cayendo, 2 en el suelo
	xor a			;bda0
	ld (08918h),a		;bda1   ; a cero: lo que ha bajado
	ld a,(0891dh)		;bda4   ; el caballo, donde estaba
	ld (08913h),a		;bda7   ; caida: X del caballo
	ld a,(0891eh)		;bdaa   ; Y del caballo
	ld (08912h),a		;bdad   ; caida: Y del caballo
	ld a,(08922h)		;bdb0   ; desde lo alto que iba
	ld (08919h),a		;bdb3   ; la altura de la que cae
	srl a		;bdb6   ; un cuarto por paso
	srl a		;bdb8
	ld (08916h),a		;bdba   ; lo que baja por paso
	ld a,(08919h)		;bdbd   ; y el resto
	and 003h		;bdc0
	ld (08917h),a		;bdc2   ; el resto
	ld a,0c8h		;bdc5   ; el jinete, escondido
	ld (08914h),a		;bdc7   ; caida: Y del jinete
	xor a			;bdca
	ld (0891bh),a		;bdcb   ; a cero: paso de la caida
	ld (0887fh),a		;bdce   ; parado
	ld a,001h		;bdd1   ; el primer paso, ya
	ld (0893fh),a		;bdd3   ; vueltas hasta el paso siguiente
	ret			;bdd6
se_abre_en_la_curva:		; En las curvas el caballo se va hacia abajo solo
	ld a,(0887fh)		;bdd7   ; la velocidad
	cp 010h		;bdda   ; parado no
	ret c			;bddc
	ld hl,0892ch		;bddd   ; vueltas hasta abrirse otro poco
	dec (hl)			;bde0   ; cada tantas vueltas
	jr nz,mira_tramo		;bde1
	ld a,(08932h)		;bde3   ; lo que se abre en este
	ld c,a			;bde6   ; lo que se va
	ld a,(0891eh)		;bde7   ; Y del caballo
	add a,c			;bdea
	ld (0891eh),a		;bdeb   ; Y del caballo
	ld a,(0887fh)		;bdee   ; cuanto mas corre, mas a menudo
	srl a		;bdf1   ; entre 16
	srl a		;bdf3
	srl a		;bdf5
	srl a		;bdf7
	ld l,a			;bdf9
	ld h,000h		;bdfa
	ld de,0e625h		;bdfc
	add hl,de			;bdff
	ld a,(hl)			;be00   ; el tiempo
	ld (0892ch),a		;be01   ; la espera hasta la proxima
mira_tramo:
	ld hl,(08803h)		;be04   ; el metro de la carrera
	ld de,(0892dh)		;be07   ; el siguiente cambio
	call compara		;be0b
	ret c			;be0e   ; aun no
	ld ix,(0892fh)		;be0f   ; pasa al tramo siguiente
	inc ix		;be13
	inc ix		;be15
	inc ix		;be17
	inc ix		;be19
	ld l,(ix+000h)		;be1b   ; el metro
	ld h,(ix+001h)		;be1e   ; el metro, byte alto
	ld (0892dh),hl		;be21   ; metro del siguiente tramo
	ld a,(08931h)		;be24   ; el tipo de curva que empieza
	ld e,a			;be27
	ld d,000h		;be28
	ld hl,0e61eh		;be2a   ; los pixeles de cada tipo
	add hl,de			;be2d   ; los pixeles
	ld a,(hl)			;be2e
	ld (08932h),a		;be2f   ; lo que se abre en este
	ld a,(ix+002h)		;be32   ; y se apunta el que viene
	ld (08931h),a		;be35   ; tipo del tramo que viene
	ld (0892fh),ix		;be38   ; por donde va la lista de tramos
	ret			;be3c
galopa:		; La zancada, y el ruido de los cascos en tres de sus dibujos
	call zancada		;be3d
	ld a,(08920h)		;be40   ; dibujo del caballo
	cp 080h		;be43   ; las tres veces que un casco pisa
	jr z,un_casco		;be45
	cp 08ch		;be47
	jr z,un_casco		;be49
	cp 094h		;be4b
	ret nz			;be4d
un_casco:
	ld a,(08d57h)		;be4e   ; el casco ya ha sonado
	or a			;be51
	ret nz			;be52   ; ya ha sonado con este dibujo
	ld a,(08d6dh)		;be53   ; vueltas sin ruido de cascos
	or a			;be56
	ret nz			;be57   ; callado por un salto o un roce
	ld a,000h		;be58   ; el sonido 0, por el canal A
	ld c,001h		;be5a   ; canal A
	call pide_efecto		;be5c
	ld a,001h		;be5f
	ld (08d57h),a		;be61   ; el casco ya ha sonado
	ret			;be64
zancada:
	ld a,(0887fh)		;be65   ; la velocidad
	cp 010h		;be68
	ret c			;be6a   ; parado no se mueve
	ld hl,08921h		;be6b   ; vueltas que le quedan al dibujo
	dec (hl)			;be6e
	ret nz			;be6f   ; todavia no toca
	xor a			;be70
	ld (08d57h),a		;be71   ; a cero: el casco ya ha sonado
	ld a,(08920h)		;be74   ; dibujo del caballo
	add a,004h		;be77   ; el dibujo siguiente
	cp 09ch		;be79   ; siete, de 0x80 a 0x98
	jr c,guarda_dibujo		;be7b
	ld a,080h		;be7d
guarda_dibujo:
	ld (08920h),a		;be7f   ; dibujo del caballo
	ld a,(0887fh)		;be82   ; cuanto mas corre, menos dura cada dibujo
	srl a		;be85   ; entre 16
	srl a		;be87
	srl a		;be89
	srl a		;be8b
	ld e,a			;be8d
	ld d,000h		;be8e
	ld hl,0e62bh		;be90
	add hl,de			;be93
	ld a,(hl)			;be94   ; las vueltas
	ld (08921h),a		;be95   ; vueltas que le quedan al dibujo
	ret			;be98
arriba_o_abajo:		; A = -1 si se pulsa arriba (A, cursor o mando), 1 si abajo (Z), 0 si nada
	ld a,(08d71h)		;be99   ; demostracion
	or a			;be9c
	jp nz,nada_en_la_demo		;be9d
	call lee_direcciones		;bea0
	ld e,a			;bea3
	ld a,002h		;bea4   ; la fila 2 del teclado
	call 00141h		;bea6   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;bea9   ; la A
	jr nz,mira_cursor_arriba		;beab
	ld a,0ffh		;bead
	ret			;beaf
mira_cursor_arriba:
	bit 0,e		;beb0   ; el bit 0 es arriba
	jr z,mira_z		;beb2
	ld a,0ffh		;beb4
	ret			;beb6
mira_z:
	ld a,005h		;beb7   ; la fila 5
	call 00141h		;beb9   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 7,a		;bebc   ; la Z
	jr nz,mira_cursor_abajo		;bebe
	ld a,001h		;bec0
	ret			;bec2
mira_cursor_abajo:
	bit 1,e		;bec3   ; el bit 1 es abajo
	ld a,000h		;bec5
	ret z			;bec7
	ld a,001h		;bec8
	ret			;beca
nada_en_la_demo:
	ld a,000h		;becb   ; nadie toca las direcciones
	ret			;becd
boton_nuevo:		; A = 0xFF si el boton acaba de pulsarse. En la demostracion, pulsarlo empieza una partida
	ld a,(08d71h)		;bece   ; demostracion
	or a			;bed1
	jp nz,boton_en_la_demo		;bed2
	ld a,000h		;bed5   ; la barra espaciadora
	call 000d8h		;bed7   ; BIOS GTTRIG - Returns current trigger status
	or a			;beda
	jr nz,apretado		;bedb
	ld a,001h		;bedd   ; el boton 1 del mando
	call 000d8h		;bedf   ; BIOS GTTRIG - Returns current trigger status
	or a			;bee2
	jr nz,apretado		;bee3
	xor a			;bee5
	ld (08933h),a		;bee6   ; suelto
	ret			;bee9
apretado:
	ld a,(08933h)		;beea   ; ya estaba apretado antes?
	or a			;beed
	ld a,0ffh		;beee
	ld (08933h),a		;bef0   ; el boton estaba apretado
	ret z			;bef3
	xor a			;bef4   ; si: no cuenta
	ret			;bef5
boton_en_la_demo:
	ld a,000h		;bef6
	call 000d8h		;bef8   ; BIOS GTTRIG - Returns current trigger status
	or a			;befb
	jr nz,a_jugar		;befc
	ld a,001h		;befe
	call 000d8h		;bf00   ; BIOS GTTRIG - Returns current trigger status
	or a			;bf03
	jr nz,a_jugar		;bf04
	ld a,000h		;bf06
	ret			;bf08
a_jugar:
	xor a			;bf09   ; vuelve el sonido
	ld (08d72h),a		;bf0a   ; a cero: mudo
	ld (08d71h),a		;bf0d   ; ya no es la demostracion
	jp partida_nueva		;bf10   ; a la eleccion de calle, sin volver de esta llamada: la pila se pone de nuevo alli

; ----------------------------------------------------------------------
; ===== LOS RIVALES =====
; ----------------------------------------------------------------------
cuenta_el_puesto:		; Cuantos rivales van por detras, y de ahi el puesto
	ld hl,(08803h)		;bf13   ; donde va el jugador
	ld a,(08805h)		;bf16   ; dieciseisavos de metro
	ld b,027h		;bf19   ; 39 rivales
	ld c,028h		;bf1b   ; se empieza por el puesto 40
	ld ix,08940h		;bf1d
otro_puesto:
	ld (ix+000h),009h		;bf21   ; 9: va por delante
	ld e,(ix+002h)		;bf25   ; donde va el
	ld d,(ix+003h)		;bf28   ; su metro, byte alto
	call compara		;bf2b
	jr c,siguiente_puesto		;bf2e
	jr z,mismo_metro		;bf30
	ld (ix+000h),008h		;bf32   ; 8: va por detras
	dec c			;bf36   ; un puesto menos
	jr siguiente_puesto		;bf37
mismo_metro:
	cp (ix+004h)		;bf39   ; los dieciseisavos deciden
	jr c,siguiente_puesto		;bf3c
	jr z,siguiente_puesto		;bf3e
	ld (ix+000h),008h		;bf40   ; delante (9) o detras (8)
	dec c			;bf44
siguiente_puesto:
	ld de,00014h		;bf45   ; 20 bytes por rival
	add ix,de		;bf48
	djnz otro_puesto		;bf4a
	ld a,(0891ch)		;bf4c   ; 0 en carrera, 2 cruzada la meta, 3 premios
	cp 002h		;bf4f   ; cruzada la meta, el puesto ya no cambia
	jr nc,pinta_el_puesto		;bf51
	ld a,c			;bf53   ; 40 menos los que van por detras
	ld (0887dh),a		;bf54   ; el puesto
pinta_el_puesto:
	ld a,(0887dh)		;bf57   ; el puesto
	call pinta_puesto		;bf5a
	ret			;bf5d
mueve_rivales:		; Los 39 rivales
	ld ix,08940h		;bf5e
	ld b,027h		;bf62
otro_rival:
	push bc			;bf64   ; quedan
	call mueve_un_rival		;bf65   ; este
	pop bc			;bf68
	ld de,00014h		;bf69   ; 20 bytes
	add ix,de		;bf6c
	djnz otro_rival		;bf6e   ; los 39
	ret			;bf70
mueve_un_rival:		; IX: su ficha de 20 bytes
	ld a,(ix+000h)		;bf71   ; delante (9) o detras (8)
	or a			;bf74
	ret z			;bf75   ; no hay
	ld l,(ix+002h)		;bf76   ; su metro
	ld h,(ix+003h)		;bf79   ; su metro, byte alto
	call velocidad_del_rival		;bf7c   ; su velocidad de ahora
	ld a,(ix+009h)		;bf7f   ; entre 8: dieciseisavos de metro por vuelta
	rrca			;bf82   ; entre 8
	rrca			;bf83
	rrca			;bf84
	and 00fh		;bf85
	add a,(ix+004h)		;bf87   ; dieciseisavos
	cp 010h		;bf8a   ; un metro entero?
	jr c,guarda_sitio_del_rival		;bf8c
	sub 010h		;bf8e
	inc hl			;bf90   ; y el metro siguiente
guarda_sitio_del_rival:
	ld (ix+004h),a		;bf91   ; dieciseisavos
	ld (ix+002h),l		;bf94   ; su metro
	ld (ix+003h),h		;bf97   ; su metro, byte alto
	ld e,(ix+00dh)		;bf9a   ; el metro en el que cambia algo para el
	ld d,(ix+00eh)		;bf9d   ; ese metro, byte alto
	call compara		;bfa0
	jr nz,en_el_aire		;bfa3   ; todavia no ha llegado
	ld l,(ix+00bh)		;bfa5   ; la lista de los rivales
	ld h,(ix+00ch)		;bfa8   ; la lista, byte alto
	push hl			;bfab   ; IY apunta a la entrada siguiente de su lista
	pop iy		;bfac
	ld a,(iy-002h)		;bfae   ; el tipo del que acaba de alcanzar
	cp 080h		;bfb1   ; con el bit 7 es una curva; sin el, un obstaculo
	jr c,salta_el_rival		;bfb3
	ld e,(hl)			;bfb5   ; el metro siguiente
	inc hl			;bfb6   ; byte alto
	ld d,(hl)			;bfb7
	inc hl			;bfb8
	inc hl			;bfb9
	inc hl			;bfba
	ld (ix+00dh),e		;bfbb   ; el metro del cambio que viene
	ld (ix+00eh),d		;bfbe   ; ese metro, byte alto
	ld (ix+00bh),l		;bfc1   ; por donde va su lista
	ld (ix+00ch),h		;bfc4   ; la lista, byte alto
	and 07fh		;bfc7   ; el tipo de curva
	ld e,a			;bfc9
	ld d,000h		;bfca
	ld hl,0e61eh		;bfcc   ; los pixeles de cada tipo
	add hl,de			;bfcf
	ld a,(hl)			;bfd0
	ld (ix+010h),a		;bfd1   ; lo que se abre en ella
	ld (ix+012h),003h		;bfd4   ; cada 3 vueltas
	ld (ix+013h),000h		;bfd8   ; 0 se abre, 1 corrige, 2 aguanta
	jr en_el_aire		;bfdc
salta_el_rival:
	ld de,0e58eh		;bfde   ; los rivales saltan siempre con el salto mas alto, y nunca fallan
	ld (ix+007h),e		;bfe1   ; por donde va el salto
	ld (ix+008h),d		;bfe4   ; el salto, byte alto
	ld (ix+006h),001h		;bfe7   ; saltando
	ld e,(hl)			;bfeb   ; el metro del cambio que viene
	inc hl			;bfec
	ld d,(hl)			;bfed
	inc hl			;bfee
	inc hl			;bfef
	inc hl			;bff0
	ld (ix+00bh),l		;bff1   ; por donde va su lista
	ld (ix+00ch),h		;bff4   ; la lista, byte alto
	ld (ix+00dh),e		;bff7   ; el metro del cambio que viene
	ld (ix+00eh),d		;bffa   ; y se guarda
en_el_aire:
	ld a,(ix+006h)		;bffd   ; saltando
	or a			;c000
	jr z,en_el_suelo_el_rival		;c001
	ld l,(ix+007h)		;c003   ; el paso del salto
	ld h,(ix+008h)		;c006   ; el salto, byte alto
	ld a,(hl)			;c009   ; el dibujo
	ld (ix+00ah),a		;c00a   ; su dibujo
	inc hl			;c00d
	ld a,(hl)			;c00e   ; y lo que sube o baja
	add a,(ix+001h)		;c00f   ; su Y
	ld (ix+001h),a		;c012   ; su Y
	inc hl			;c015
	ld (ix+007h),l		;c016   ; por donde va el salto
	ld (ix+008h),h		;c019   ; el salto, byte alto
	ld a,(hl)			;c01c   ; 0xFF: se acabo
	cp 0ffh		;c01d
	jr nz,salta_a_pintarlo		;c01f
	ld (ix+006h),000h		;c021   ; saltando
salta_a_pintarlo:
	jr se_ve_el_rival		;c025
en_el_suelo_el_rival:
	call zancada_del_rival		;c027
	call rival_en_la_curva		;c02a
se_ve_el_rival:
	ld hl,(08803h)		;c02d   ; el sitio del jugador, en dieciseisavos (24 bits)
	xor a			;c030
	add hl,hl			;c031   ; por 16
	adc a,a			;c032
	add hl,hl			;c033
	adc a,a			;c034
	add hl,hl			;c035
	adc a,a			;c036
	add hl,hl			;c037
	adc a,a			;c038
	ld b,a			;c039
	ld a,(08805h)		;c03a   ; mas la parte fina
	or l			;c03d
	ld l,a			;c03e
	ex de,hl			;c03f
	ld l,(ix+002h)		;c040   ; y el del rival, igual
	ld h,(ix+003h)		;c043   ; su metro, byte alto
	xor a			;c046
	add hl,hl			;c047   ; por 16
	adc a,a			;c048
	add hl,hl			;c049
	adc a,a			;c04a
	add hl,hl			;c04b
	adc a,a			;c04c
	add hl,hl			;c04d
	adc a,a			;c04e
	ld c,a			;c04f
	ld a,(ix+004h)		;c050   ; dieciseisavos
	or l			;c053
	ld l,a			;c054
	push de			;c055
	ld de,000ffh		;c056   ; 255 mas, para que la resta no salga negativa si va detras
	add hl,de			;c059
	pop de			;c05a
	ld a,c			;c05b   ; el byte de mas arriba
	adc a,000h		;c05c
	ld c,a			;c05e
	or a			;c05f
	sbc hl,de		;c060   ; la diferencia
	ld a,c			;c062
	sbc a,b			;c063
	ret c			;c064   ; mas de 255 por detras: no se ve
	ret nz			;c065   ; lejisimos por delante
	ex af,af'			;c066
	ld de,00220h		;c067   ; hasta 544 (272 pixeles)
	call compara		;c06a
	ld c,00bh		;c06d   ; amarillo
	jr c,a_pixeles		;c06f
	ld de,0e100h		;c071   ; una vuelta entera por delante?
	or a			;c074   ; 57600 dieciseisavos: 3600 metros
	sbc hl,de		;c075
	ret c			;c077
	ld de,00220h		;c078
	call compara		;c07b
	ret nc			;c07e
	ld c,009h		;c07f   ; el que lleva una vuelta de ventaja se ve en rojo
a_pixeles:
	or a			;c081   ; entre 2: pixeles
	rr h		;c082
	rr l		;c084
	ld de,00010h		;c086   ; los primeros 16, con el bit 7 del color
	call compara		;c089
	jr nc,dentro_de_la_pantalla		;c08c
	ld a,l			;c08e   ; que resta 32 a la X
	add a,010h		;c08f
	ld d,a			;c091
	set 7,c		;c092
	jr pon_rival_en_la_lista		;c094
dentro_de_la_pantalla:
	ld de,0fff0h		;c096
	add hl,de			;c099
	ld d,l			;c09a
pon_rival_en_la_lista:
	ld hl,(0890dh)		;c09b   ; final de la lista de sprites
	ld a,(ix+001h)		;c09e   ; su Y
	ld (hl),a			;c0a1
	inc hl			;c0a2
	ld (hl),d			;c0a3   ; su X
	inc hl			;c0a4
	ld a,(ix+00ah)		;c0a5   ; su dibujo
	ld (hl),a			;c0a8
	inc hl			;c0a9
	ld (hl),c			;c0aa
	inc hl			;c0ab
	ld (0890dh),hl		;c0ac   ; final de la lista de sprites
	ld hl,0890ch		;c0af   ; sprites en la lista
	inc (hl)			;c0b2   ; un sprite mas
	ld a,(08d6bh)		;c0b3   ; recien montado no se choca
	ld b,a			;c0b6
	ld a,(0891fh)		;c0b7   ; ni saltando
	ld c,a			;c0ba
	ld a,(08911h)		;c0bb   ; ni caido
	or c			;c0be
	or b			;c0bf
	or (ix+006h)		;c0c0   ; ni si salta el rival
	ret nz			;c0c3
	ld a,d			;c0c4   ; a la altura del caballo del jugador: X entre 98 y 125
	cp 062h		;c0c5
	ret c			;c0c7
	cp 07eh		;c0c8
	ret nc			;c0ca
	ld a,(0891eh)		;c0cb   ; y en la misma calle
	sub (ix+001h)		;c0ce   ; su Y
	cp 003h		;c0d1   ; a menos de 3 pixeles por debajo...
	jp c,al_suelo		;c0d3
	cp 0fdh		;c0d6   ; ...o por encima: al suelo el jugador; al rival no le pasa nada
	jp nc,al_suelo		;c0d8
	ret			;c0db
rival_en_la_curva:		; Se abre hacia abajo, y cada tanto corrige hacia arriba
	ld a,(ix+010h)		;c0dc   ; lo que se abre en la curva
	or a			;c0df
	ret z			;c0e0   ; no hay curva
	ld a,(ix+013h)		;c0e1   ; 0 se abre, 1 corrige, 2 aguanta
	cp 001h		;c0e4   ; 1: corrigiendo
	jr z,corrige		;c0e6
	jr nc,aguanta		;c0e8   ; 2: aguantando
	ld a,(ix+001h)		;c0ea   ; su Y
	cp 020h		;c0ed   ; muy arriba: todavia no corrige
	jr c,se_abre		;c0ef
	cp 050h		;c0f1   ; muy abajo: ya
	ld a,001h		;c0f3
	jr nc,empieza_espera		;c0f5
	ld a,r		;c0f7
	and 00fh		;c0f9   ; un numero de 0 a 15 sacado de R
	cp 002h		;c0fb   ; si no, una vez de cada ocho
	jr nc,se_abre		;c0fd
	ld a,(ix+010h)		;c0ff   ; lo que se abre en la curva
	cp 004h		;c102   ; en las curvas cerradas espera menos
	ld c,001h		;c104
	jr nc,espera_al_azar		;c106
	ld c,00ah		;c108
espera_al_azar:
	ld a,r		;c10a
	and 01fh		;c10c
	add a,c			;c10e
empieza_espera:
	ld (ix+011h),a		;c10f   ; cuenta de la correccion
	ld (ix+013h),002h		;c112   ; 0 se abre, 1 corrige, 2 aguanta
	jr se_abre		;c116
corrige:
	dec (ix+011h)		;c118   ; los pixeles que le quedan por subir
	jr nz,sube_uno		;c11b
	ld (ix+013h),000h		;c11d   ; 0 se abre, 1 corrige, 2 aguanta
	jr se_abre		;c121
sube_uno:
	ld a,(ix+001h)		;c123   ; su Y
	cp 00ah		;c126   ; sin salirse por arriba
	jr c,no_sube		;c128
	dec (ix+001h)		;c12a   ; su Y
no_sube:
	ret			;c12d
aguanta:
	dec (ix+011h)		;c12e   ; cuenta de la correccion
	jr nz,se_abre		;c131
	ld a,(ix+010h)		;c133   ; lo que se abre en la curva
	cp 003h		;c136   ; cuanto sube: mas en las curvas cerradas
	ld c,008h		;c138
	jr c,cuanto_corrige		;c13a
	ld c,012h		;c13c
cuanto_corrige:
	ld a,(ix+001h)		;c13e   ; su Y
	cp 050h		;c141   ; y 10 mas si va por debajo de 80
	jr c,mas_azar		;c143
	ld a,00ah		;c145
	add a,c			;c147
	ld c,a			;c148
mas_azar:
	ld a,r		;c149   ; de 0 a 15 mas
	and 00fh		;c14b
	add a,c			;c14d
	ld (ix+011h),a		;c14e   ; cuenta de la correccion
	ld (ix+013h),001h		;c151   ; a corregir
se_abre:
	dec (ix+012h)		;c155   ; una vez cada 3 vueltas
	ret nz			;c158
	ld (ix+012h),003h		;c159   ; cuenta de tres
	ld a,(ix+001h)		;c15d   ; su Y
	add a,(ix+010h)		;c160   ; lo que se abre en esta curva
	cp 05fh		;c163   ; sin salirse por abajo
	jr c,guarda_y_del_rival		;c165
	ld a,05fh		;c167
guarda_y_del_rival:
	ld (ix+001h),a		;c169   ; su Y
	ret			;c16c
zancada_del_rival:		; La misma del jugador, a su velocidad
	ld a,(ix+009h)		;c16d   ; su velocidad
	cp 010h		;c170
	ret c			;c172
	dec (ix+005h)		;c173   ; vueltas que le quedan al dibujo
	ret nz			;c176
	ld a,(ix+00ah)		;c177   ; su dibujo
	add a,004h		;c17a   ; el dibujo siguiente
	cp 09ch		;c17c   ; siete dibujos
	jr c,guarda_dibujo_rival		;c17e
	ld a,080h		;c180
guarda_dibujo_rival:
	ld (ix+00ah),a		;c182   ; su dibujo
	ld a,(ix+009h)		;c185   ; su velocidad
	rrca			;c188   ; la velocidad entre 16
	rrca			;c189
	rrca			;c18a
	rrca			;c18b
	and 00fh		;c18c
	ld e,a			;c18e
	ld d,000h		;c18f
	ld hl,0e62bh		;c191
	add hl,de			;c194
	ld a,(hl)			;c195   ; las vueltas de cada dibujo
	ld (ix+005h),a		;c196   ; vueltas que le quedan al dibujo
	ret			;c199
velocidad_del_rival:		; Cada poco, una velocidad nueva al azar cerca de la que lleva
	dec (ix+00fh)		;c19a   ; vueltas hasta cambiar de velocidad
	ret nz			;c19d   ; todavia no
	ld a,(ix+003h)		;c19e   ; el metro entre 256 elige la fila de la tabla
	add a,a			;c1a1   ; dos bytes por fila
	ld e,a			;c1a2
	ld d,000h		;c1a3
	ld iy,0e983h		;c1a5
	add iy,de		;c1a9
	call azar_0_a_15		;c1ab   ; de 0 a 15 vueltas mas lo que diga la tabla
	add a,(iy+000h)		;c1ae   ; cada cuanto cambia de velocidad
	ld (ix+00fh),a		;c1b1   ; vueltas hasta cambiar de velocidad
	ld a,(ix+010h)		;c1b4   ; lo que se abre en la curva
	ld c,064h		;c1b7   ; 100 como mucho
	cp 002h		;c1b9
	jr c,nueva_velocidad		;c1bb   ; en las curvas cerradas
	ld c,050h		;c1bd   ; 80
nueva_velocidad:
	call azar_0_a_15		;c1bf
	ld d,a			;c1c2
	ld a,(ix+003h)		;c1c3   ; su metro, byte alto
	cp 01ah		;c1c6   ; pasados 6656 metros, el final
	ld a,d			;c1c8
	jr nc,en_el_final		;c1c9
	sub 008h		;c1cb   ; hasta ahi, de -8 a 7
	jr suma_la_tabla		;c1cd
en_el_final:
	sub (ix+000h)		;c1cf   ; en el final los que van detras pierden un punto menos que los que van delante (8 o 9)
suma_la_tabla:
	add a,(iy+001h)		;c1d2   ; y en el final la tabla suma uno mas
	add a,(ix+009h)		;c1d5   ; su velocidad
	cp 040h		;c1d8   ; de 64 para arriba
	jr nc,no_pasa_del_tope		;c1da
	ld a,040h		;c1dc
	jr guarda_velocidad_rival		;c1de
no_pasa_del_tope:
	cp c			;c1e0   ; pasa del tope?
	jr c,guarda_velocidad_rival		;c1e1
	dec c			;c1e3
	ld a,c			;c1e4
guarda_velocidad_rival:
	ld (ix+009h),a		;c1e5   ; su velocidad
	ret			;c1e8

; ----------------------------------------------------------------------
; ===== PUNTOS, FUERZA Y META =====
; ----------------------------------------------------------------------
pinta_puntos:		; Los puntos y el record, que sube con ellos
	ld de,08c4dh		;c1e9   ; los puntos, en BCD
	ld h,006h		;c1ec   ; columna 6, fila 0
	ld l,000h		;c1ee
	call pinta_bcd		;c1f0   ; los puntos
	ld hl,08c50h		;c1f3   ; el record
	ld de,08c4dh		;c1f6   ; los puntos, en BCD
	call compara_bcd		;c1f9
	jr c,pinta_record		;c1fc   ; los puntos no lo pasan
	ld hl,08c4dh		;c1fe   ; el record nuevo son estos puntos
	ld de,08c50h		;c201   ; el record, en BCD
	ldi		;c204
	ldi		;c206
	ldi		;c208
pinta_record:
	ld de,08c50h		;c20a   ; el record, en BCD
	ld h,015h		;c20d   ; columna 21, fila 0
	ld l,000h		;c20f
	call pinta_bcd		;c211   ; y el record
	ret			;c214
compara_bcd:		; Los tres bytes de DE contra los de HL: acarreo si DE es menor
	ld a,(de)			;c215   ; el primer byte, el de mas peso
	cp (hl)			;c216
	ret nz			;c217   ; distintos: ya se sabe
	inc de			;c218
	inc hl			;c219
	ld a,(de)			;c21a   ; el segundo
	cp (hl)			;c21b
	ret nz			;c21c
	inc de			;c21d
	inc hl			;c21e
	ld a,(de)			;c21f   ; el tercero
	cp (hl)			;c220
	ret			;c221
suma_puntos:		; Suma a los puntos los cuatro digitos BCD de DE
	ld hl,08c4fh		;c222   ; empieza por el byte de la derecha
	ld a,e			;c225
	add a,(hl)			;c226
	daa			;c227   ; en BCD
	ld (hl),a			;c228
	dec hl			;c229
	ld a,d			;c22a   ; el acarreo pasa a los millares
	adc a,(hl)			;c22b
	daa			;c22c
	ld (hl),a			;c22d
	dec hl			;c22e
	ld a,000h		;c22f   ; y a las centenas de millar
	adc a,(hl)			;c231
	daa			;c232
	ld (hl),a			;c233
	call pinta_puntos		;c234   ; los pinta
	ld a,(08d5ch)		;c237   ; el caballo de regalo ya se ha dado?
	or a			;c23a
	ret nz			;c23b
	ld de,08c4dh		;c23c   ; 10000 puntos
	ld hl,08d5dh		;c23f   ; los puntos del caballo de regalo
	call compara_bcd		;c242
	ret c			;c245   ; todavia no
	ld hl,08934h		;c246   ; caballos de reserva
	inc (hl)			;c249   ; un caballo mas
	call pinta_reservas		;c24a
	ld a,020h		;c24d   ; y su musiquilla
	ld c,002h		;c24f   ; canal B
	call pide_efecto		;c251
	ld a,001h		;c254
	ld (08d5ch),a		;c256   ; solo uno por partida
	ret			;c259
pinta_puntos_ganados:		; El cartel de los puntos, que se queda atras con el obstaculo
	ld a,(08937h)		;c25a   ; hay cartel de puntos
	or a			;c25d
	ret z			;c25e   ; nada que ensenar
	ld a,(08d6fh)		;c25f   ; salpicadura en vez de puntos
	or a			;c262
	jp nz,salpica		;c263   ; es la salpicadura
	ld a,(08800h)		;c266   ; pixeles que corre la pantalla en esta vuelta
	ld c,a			;c269
	ld a,(08935h)		;c26a   ; X del cartel
	sub c			;c26d   ; corre con la pantalla
	ld (08935h),a		;c26e   ; X del cartel
	jr nc,pon_cartel		;c271
	add a,020h		;c273   ; ha pasado de 0: el truco de los 32 pixeles
	ld (08935h),a		;c275   ; X del cartel
	ld a,(08937h)		;c278   ; ya estaba saliendo?
	cp 002h		;c27b
	jr z,cartel_fuera		;c27d
	ld a,(08936h)		;c27f   ; color del cartel
	or 080h		;c282   ; bit 7 del color
	ld (08936h),a		;c284   ; color del cartel
	ld a,002h		;c287   ; estado 2
	ld (08937h),a		;c289   ; hay cartel de puntos
	jr pon_cartel		;c28c
cartel_fuera:
	xor a			;c28e
	ld (08937h),a		;c28f   ; a cero: hay cartel de puntos
	ret			;c292
pon_cartel:
	ld hl,(0890dh)		;c293   ; un sprite mas en la lista
	ld a,(08c4ch)		;c296   ; Y del cartel
	ld (hl),a			;c299
	inc hl			;c29a
	ld a,(08935h)		;c29b   ; X del cartel
	ld (hl),a			;c29e
	inc hl			;c29f
	ld a,(0893eh)		;c2a0   ; dibujo del cartel
	ld (hl),a			;c2a3
	inc hl			;c2a4
	ld a,(08936h)		;c2a5   ; color del cartel
	ld (hl),a			;c2a8
	inc hl			;c2a9
	ld (0890dh),hl		;c2aa   ; final de la lista de sprites
	ld hl,0890ch		;c2ad   ; sprites en la lista
	inc (hl)			;c2b0
	ld a,(08d76h)		;c2b1   ; el cartel FIGHT tiene que sonar
	or a			;c2b4
	ret z			;c2b5   ; el cartel FIGHT suena una sola vez
	xor a			;c2b6
	ld (08d76h),a		;c2b7   ; a cero: el cartel FIGHT tiene que sonar
	ld c,002h		;c2ba   ; el sonido 0x22, por el canal B
	ld a,022h		;c2bc   ; el sonido 0x22: el cartel FIGHT
	call pide_efecto		;c2be
	ret			;c2c1
salpica:		; La salpicadura alterna dos dibujos durante 20 vueltas
	ld hl,08d70h		;c2c2   ; vueltas de salpicadura
	dec (hl)			;c2c5
	jr nz,sigue_salpicando		;c2c6
	xor a			;c2c8   ; se acabo
	ld (08937h),a		;c2c9   ; a cero: hay cartel de puntos
	ld a,0c8h		;c2cc
	ld (08c4ch),a		;c2ce   ; Y del cartel
	jr pon_cartel		;c2d1
sigue_salpicando:
	ld a,(08800h)		;c2d3   ; corre con la pantalla
	ld c,a			;c2d6
	ld a,(08935h)		;c2d7   ; X del cartel
	sub c			;c2da
	ld (08935h),a		;c2db   ; X del cartel
	ld a,(08d70h)		;c2de   ; cada 4 vueltas...
	rrca			;c2e1
	rrca			;c2e2
	and 001h		;c2e3   ; un bit
	add a,a			;c2e5   ; ...cambia entre 0x70 y 0x74
	add a,a			;c2e6
	add a,070h		;c2e7
	ld (0893eh),a		;c2e9   ; dibujo del cartel
	jp pon_cartel		;c2ec
cansancio:		; Correr y dar latigazos gastan la fuerza; a cero, al suelo
	ld a,(0891ch)		;c2ef   ; 0 en carrera, 2 cruzada la meta, 3 premios
	cp 002h		;c2f2
	ret nc			;c2f4   ; cruzada la meta ya no
	ld a,(0887fh)		;c2f5   ; la velocidad
	srl a		;c2f8   ; la velocidad entre 16 en cada vuelta
	srl a		;c2fa
	srl a		;c2fc
	srl a		;c2fe
	ld e,a			;c300
	ld d,000h		;c301
	ld hl,(08c53h)		;c303   ; se acumula
	or a			;c306
	add hl,de			;c307
	ld (08c53h),hl		;c308   ; cansancio acumulado
	ld de,003e8h		;c30b   ; cada 1000...
	or a			;c30e
	sbc hl,de		;c30f   ; se ha llegado?
	ret c			;c311
	ld (08c53h),hl		;c312   ; cansancio acumulado
	ld a,(0887eh)		;c315   ; la fuerza
	dec a			;c318   ; ...un punto menos de fuerza
	ld (0887eh),a		;c319   ; la fuerza
	call pinta_fuerza		;c31c
	ld a,(0887eh)		;c31f   ; la fuerza
	or a			;c322
	ret nz			;c323   ; todavia le queda
	call al_suelo		;c324   ; sin fuerza se cae, y al levantarse se acaba la partida
	ret			;c327
mira_meta:
	ld hl,(08803h)		;c328   ; el metro de la carrera
	ld de,01c25h		;c32b   ; 7205 metros: asoma la meta
	call compara		;c32e
	jr nz,mira_llegada		;c331
	ld a,(08c55h)		;c333   ; la meta esta a la vista
	or a			;c336
	ret nz			;c337   ; ya se ve
	ld a,(08805h)		;c338   ; dieciseisavos de metro
	srl a		;c33b
	add a,0f8h		;c33d
	ld (08c56h),a		;c33f   ; a 248 menos lo recorrido
	ld a,001h		;c342
	ld (08c55h),a		;c344   ; la meta esta a la vista
	ret			;c347
mira_llegada:
	ld a,(0891ch)		;c348   ; 0 en carrera, 2 cruzada la meta, 3 premios
	cp 002h		;c34b
	ret nc			;c34d   ; ya ha llegado
	ld de,01c34h		;c34e   ; 7220 metros
	call compara		;c351
	ret nz			;c354
	ld a,002h		;c355   ; estado 2: fuera de juego, corre solo
	ld (0891ch),a		;c357   ; 0 en carrera, 2 cruzada la meta, 3 premios
	ret			;c35a
pinta_meta:		; El poste de la meta: seis sprites
	ld a,(08c55h)		;c35b   ; la meta esta a la vista
	or a			;c35e
	ret z			;c35f   ; no se ve
	ld a,(08800h)		;c360   ; pixeles que corre la pantalla en esta vuelta
	ld c,a			;c363
	ld a,(08c56h)		;c364   ; X de la meta
	sub c			;c367   ; corre con la pantalla
	jr nc,meta_a_la_vista		;c368
	xor a			;c36a   ; ha salido
	ld (08c55h),a		;c36b   ; a cero: la meta esta a la vista
	ld hl,08814h		;c36e   ; los 15 sprites de los postes
	ld de,00004h		;c371
	ld b,006h		;c374
borra_meta:
	ld (hl),0c8h		;c376
	add hl,de			;c378
	djnz borra_meta		;c379
	call manda_meta		;c37b
	ret			;c37e
meta_a_la_vista:
	ld (08c56h),a		;c37f   ; X de la meta
	ld d,a			;c382
	ld c,018h		;c383   ; desde la linea 24
	ld hl,08814h		;c385   ; los 15 sprites de los postes
	ld b,005h		;c388   ; cinco tramos
otro_tramo_de_meta:
	ld (hl),c			;c38a
	inc hl			;c38b
	ld (hl),d			;c38c
	inc hl			;c38d
	ld (hl),078h		;c38e   ; el dibujo de una barra
	inc hl			;c390
	ld (hl),003h		;c391   ; verde claro
	inc hl			;c393
	ld a,c			;c394
	add a,010h		;c395
	ld c,a			;c397
	djnz otro_tramo_de_meta		;c398
	ld (hl),c			;c39a
	inc hl			;c39b
	ld (hl),d			;c39c
	inc hl			;c39d
	ld (hl),07ch		;c39e   ; y el pie
	inc hl			;c3a0
	ld (hl),003h		;c3a1
	call manda_meta		;c3a3   ; a la pantalla
	ret			;c3a6
manda_meta:
	ld hl,08814h		;c3a7   ; los sprites de los postes de los obstaculos: aqui ya no queda ninguno
	ld de,01b40h		;c3aa
	ld b,018h		;c3ad
	call manda_a_vram		;c3af
	ret			;c3b2

; ----------------------------------------------------------------------
; ===== LA ENTRADA EN LOS CAJONES =====
; ----------------------------------------------------------------------
reparte_calles:		; Los siete primeros rivales y el jugador, cada uno en su cajon
	ld ix,08940h		;c3b3
	ld b,008h		;c3b7   ; ocho calles
	ld c,012h		;c3b9   ; la primera en la linea 18
	ld d,001h		;c3bb   ; calle 1
otra_calle:
	ld a,(08c87h)		;c3bd   ; la que ha tocado al jugador?
	cp d			;c3c0
	jr nz,calle_del_rival		;c3c1
	ld a,c			;c3c3
	ld (0891eh),a		;c3c4   ; si: para el
	jr siguiente_calle		;c3c7
calle_del_rival:
	ld (ix+001h),c		;c3c9   ; su Y
	push de			;c3cc
	ld de,00014h		;c3cd
	add ix,de		;c3d0
	pop de			;c3d2
siguiente_calle:
	ld a,c			;c3d3
	add a,00bh		;c3d4   ; 11 lineas por calle
	ld c,a			;c3d6
	inc d			;c3d7
	djnz otra_calle		;c3d8   ; las ocho
	ret			;c3da
prepara_entrada:		; Los ocho caballos que entran andando en los cajones
	ld ix,08c57h		;c3db
	ld b,008h		;c3df
	ld de,00006h		;c3e1
	ld a,012h		;c3e4
otro_que_entra:
	ld (ix+000h),001h		;c3e6   ; andando
	ld (ix+001h),a		;c3ea   ; su Y
	push af			;c3ed
	call azar_0_a_7		;c3ee   ; cada uno sale de un sitio al azar
	push af			;c3f1
	add a,a			;c3f2   ; de 0 a 28
	add a,a			;c3f3
	ld (ix+002h),a		;c3f4   ; su X mas 64
	pop af			;c3f7
	and 003h		;c3f8
	add a,a			;c3fa   ; y con un dibujo al azar de los cuatro del paso
	add a,a			;c3fb
	add a,0c8h		;c3fc   ; de 0xC8 a 0xD4
	ld (ix+003h),a		;c3fe   ; su dibujo
	ld (ix+004h),00bh		;c401   ; amarillo
	add ix,de		;c405
	pop af			;c407
	add a,00bh		;c408
	djnz otro_que_entra		;c40a
	ld a,(08c87h)		;c40c   ; la calle del jugador
	dec a			;c40f
	add a,a			;c410
	ld c,a			;c411   ; por 6
	add a,a			;c412   ; por 6
	add a,c			;c413
	ld e,a			;c414
	ld d,000h		;c415
	ld hl,08c57h		;c417   ; los ocho que entran en los cajones
	add hl,de			;c41a
	ld de,00004h		;c41b
	add hl,de			;c41e
	ld (hl),00fh		;c41f   ; a el, en blanco
	ret			;c421
entran_en_los_cajones:		; Hasta que los ocho estan en su sitio
	xor a			;c422
	ld (08d10h),a		;c423   ; a cero: ya estan todos en los cajones
	call prepara_entrada		;c426
otro_cuadro_de_entrada:
	xor a			;c429
	ld (0890ch),a		;c42a   ; lista de sprites vacia
	ld hl,0888ch		;c42d   ; la lista de sprites
	ld (0890dh),hl		;c430   ; final de la lista de sprites
	call mueve_los_que_entran		;c433   ; los caballos
	call mueve_cajones		;c436   ; los cajones
	call manda_por_altura		;c439   ; y a la pantalla
	ld hl,00000h		;c43c
	ld (08938h),hl		;c43f   ; un paso cada 10 cuadros
espera_entrada:
	call boton_nuevo		;c442   ; mientras, se mira el boton, para que cuente como apretado
	ld hl,(08938h)		;c445   ; la cuenta de cuadros
	ld de,0000ah		;c448   ; 10 cuadros
	call compara		;c44b
	jr c,espera_entrada		;c44e
	ld a,(08d10h)		;c450   ; han llegado todos?
	or a			;c453
	jr z,otro_cuadro_de_entrada		;c454
	ret			;c456
mueve_los_que_entran:
	ld ix,08c57h		;c457
	ld b,008h		;c45b
	ld c,000h		;c45d
	ld de,00006h		;c45f
otro_a_la_lista:
	call anda_uno		;c462
	ld a,(ix+000h)		;c465   ; cuenta los que siguen andando
	add a,c			;c468
	ld c,a			;c469
	ld hl,(0890dh)		;c46a   ; final de la lista de sprites
	ld a,(ix+001h)		;c46d   ; Y
	ld (hl),a			;c470
	inc hl			;c471
	ld a,(ix+005h)		;c472   ; X
	ld (hl),a			;c475
	inc hl			;c476
	ld a,(ix+003h)		;c477   ; dibujo
	ld (hl),a			;c47a
	inc hl			;c47b
	ld a,(ix+004h)		;c47c   ; color
	ld (hl),a			;c47f
	inc hl			;c480
	ld (0890dh),hl		;c481   ; final de la lista de sprites
	ld hl,0890ch		;c484   ; sprites en la lista
	inc (hl)			;c487
	add ix,de		;c488
	djnz otro_a_la_lista		;c48a
	ld a,c			;c48c
	or a			;c48d
	ret nz			;c48e   ; quedan
	ld a,001h		;c48f   ; todos dentro
	ld (08d10h),a		;c491   ; ya estan todos en los cajones
	ret			;c494
anda_uno:		; Cuatro pixeles por paso
	ld a,(ix+000h)		;c495   ; andando
	or a			;c498
	ret z			;c499   ; ya esta en su sitio
	ld a,(ix+002h)		;c49a   ; su X mas 64
	add a,004h		;c49d   ; adelante
	ld (ix+002h),a		;c49f   ; su X mas 64
	cp 0b1h		;c4a2   ; ha llegado
	jr c,todavia_anda		;c4a4
	ld (ix+002h),070h		;c4a6   ; X = 112: donde va el caballo toda la carrera
	ld (ix+000h),000h		;c4aa   ; andando
	ret			;c4ae
todavia_anda:
	sub 040h		;c4af   ; la X de verdad es esta menos 64
	jr c,entrando		;c4b1   ; aun fuera de la pantalla
	ld (ix+005h),a		;c4b3   ; la X que se manda
	res 7,(ix+004h)		;c4b6   ; su color
dibujo_del_paso:
	ld a,(ix+003h)		;c4ba   ; su dibujo
	add a,004h		;c4bd   ; el siguiente de los cuatro del paso
	cp 0d8h		;c4bf
	jr c,guarda_paso		;c4c1
	ld a,0c8h		;c4c3
guarda_paso:
	ld (ix+003h),a		;c4c5   ; su dibujo
	ret			;c4c8
entrando:
	set 7,(ix+004h)		;c4c9   ; con el bit 7 del color puede asomar por la izquierda
	add a,010h		;c4cd
	ld (ix+005h),000h		;c4cf   ; la X que se manda
	ret nc			;c4d3   ; ni asi se ve
	add a,010h		;c4d4
	ld (ix+005h),a		;c4d6   ; la X que se manda
	jr dibujo_del_paso		;c4d9
prepara_rivales:		; Velocidad y primer metro de cada uno
	ld ix,08940h		;c4db
	ld b,027h		;c4df
otro_rival_nuevo:
	push bc			;c4e1
	call prepara_rival		;c4e2
	pop bc			;c4e5
	ld de,00014h		;c4e6   ; dibujos 0x02 en adelante, tercio 0
	add ix,de		;c4e9
	djnz otro_rival_nuevo		;c4eb
	ret			;c4ed
prepara_rival:
	ld (ix+000h),007h		;c4ee   ; delante (9) o detras (8)
	call azar_0_a_31		;c4f2
	inc a			;c4f5   ; dentro de 1 a 32 vueltas cambia de velocidad
	ld (ix+00fh),a		;c4f6   ; vueltas hasta cambiar de velocidad
	call azar_0_a_31		;c4f9
	add a,040h		;c4fc   ; y empieza entre 64 y 95
	ld (ix+009h),a		;c4fe   ; su velocidad
	ld l,(ix+002h)		;c501   ; su metro
	ld h,(ix+003h)		;c504   ; su metro, byte alto
	ld iy,0ea0fh		;c507   ; la lista de obstaculos y curvas
busca_su_metro:
	ld a,h			;c50b
	or l			;c50c
	push af			;c50d
	ld e,(iy+000h)		;c50e   ; el metro
	ld d,(iy+001h)		;c511   ; el metro, byte alto
	pop af			;c514
	jr z,apunta_su_metro		;c515   ; en el metro 0, la primera entrada
	call compara		;c517   ; busca la primera que tiene por delante
	jr c,apunta_su_metro		;c51a
	ld bc,00004h		;c51c
	add iy,bc		;c51f   ; 4 bytes por entrada
	jr busca_su_metro		;c521
apunta_su_metro:
	ld (ix+00dh),e		;c523   ; el metro del cambio que viene
	ld (ix+00eh),d		;c526   ; ese metro, byte alto
	push iy		;c529
	pop hl			;c52b
	ld bc,00004h		;c52c
	add hl,bc			;c52f   ; y la que sigue
	ld (ix+00bh),l		;c530   ; por donde va su lista
	ld (ix+00ch),h		;c533   ; la lista, byte alto
	ret			;c536

; ----------------------------------------------------------------------
; ===== PINTAR EN LA PANTALLA =====
; ----------------------------------------------------------------------
pantalla_limpia:		; Modo grafico 2, y dibujos y colores a cero
	ld hl,0c55fh		;c537   ; los siete primeros registros del VDP
	ld c,000h		;c53a
	ld b,007h		;c53c   ; siete
otro_registro:
	push bc			;c53e
	ld b,(hl)			;c53f
	call 00047h		;c540   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;c543
	inc hl			;c544
	inc c			;c545
	djnz otro_registro		;c546
	ld hl,00000h		;c548   ; los 6144 bytes de dibujos
	ld bc,01800h		;c54b
	ld a,000h		;c54e
	call 00056h		;c550   ; BIOS FILVRM - Fills VRAM with value
	ld hl,02000h		;c553   ; y los de colores
	ld bc,01800h		;c556
	ld a,0f0h		;c559   ; blanco sobre transparente
	call 00056h		;c55b   ; BIOS FILVRM - Fills VRAM with value
	ret			;c55e

; ----------------------------------------------------------------------
; DATOS registros_vdp: Registros 0 a 6: modo grafico 2, sprites de 16 x 16 sin
;   ampliar, casillas en 0x1800, colores en 0x2000, dibujos en 0x0000, sprites
;   en 0x1B00 y 0x3800
;   0xc55f..0xc566  (7 bytes)
DATA_registros_vdp:
	defb 002h,0e2h,006h,0ffh,003h,036h,007h	; c55f

; ----------------------------------------------------------------------
; DATOS sobra_registros: Un cero mas, el del registro 7: el bucle solo manda
;   siete, y el borde se queda con el COLOR del cargador
;   0xc566..0xc567  (1 bytes)
DATA_sobra_registros:
	defb 000h	; c566

; ======================================================================
; CODIGO 0xc567..0xd110  (2985 bytes)
; ======================================================================


dibuja_texto:		; Pone en la VRAM las letras de un texto como dibujos seguidos desde L, y el color
	push hl			;c567
	push bc			;c568
otra_letra:
	ld a,(de)			;c569   ; la letra
	cp 0ffh		;c56a   ; 0xFF: se acabo
	jr z,color_del_texto		;c56c
	push hl			;c56e
	push de			;c56f
	call dibuja_letra		;c570
	pop de			;c573   ; los dos punteros
	pop hl			;c574
	inc de			;c575   ; letra siguiente
	inc l			;c576   ; y dibujo siguiente
	jr otra_letra		;c577
color_del_texto:
	inc de			;c579
	push de			;c57a
	pop ix		;c57b   ; IX se queda en el texto siguiente
	pop bc			;c57d
	pop hl			;c57e
	ld a,b			;c57f   ; el color
	jr colorea		;c580
dibuja_letra:		; La letra A en el dibujo HL
	add hl,hl			;c582   ; 8 bytes por dibujo
	add hl,hl			;c583
	add hl,hl			;c584
	ex de,hl			;c585
	ld l,a			;c586
	ld h,000h		;c587   ; por 8
	add hl,hl			;c589
	add hl,hl			;c58a
	add hl,hl			;c58b
	ld bc,09200h		;c58c   ; el alfabeto del juego
	add hl,bc			;c58f
	ld bc,00008h		;c590   ; 8 bytes
	call 0005ch		;c593   ; BIOS LDIRVM - Block transfers to VRAM from memory | a la VRAM
	ret			;c596
colorea:		; C dibujos desde HL, del color A
	add hl,hl			;c597   ; por 8
	add hl,hl			;c598
	add hl,hl			;c599
	ld de,02000h		;c59a   ; la tabla de colores
	add hl,de			;c59d
	ld b,000h		;c59e
	sla c		;c5a0   ; 8 bytes por dibujo
	sla c		;c5a2
	sla c		;c5a4
	call 00056h		;c5a6   ; BIOS FILVRM - Fills VRAM with value
	ret			;c5a9
pinta_seguidos:		; B casillas seguidas desde la columna H, fila L, con los dibujos A, A+1...
	call sitio		;c5aa
otra_casilla:
	push af			;c5ad
	call 0004dh		;c5ae   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;c5b1
	inc a			;c5b2   ; el dibujo siguiente
	inc hl			;c5b3
	djnz otra_casilla		;c5b4
	ret			;c5b6
pinta_uno:		; Una casilla
	call sitio		;c5b7
	push af			;c5ba
	call 0004dh		;c5bb   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;c5be
	ret			;c5bf
pinta_numero:		; Cuatro cifras de DE en la columna H, fila L, sin ceros a la izquierda
	call sitio		;c5c0
	ld a,(00007h)		;c5c3   ; el puerto del VDP, de la BIOS
	ld c,a			;c5c6
	inc c			;c5c7
	ld a,l			;c5c8
	di			;c5c9   ; dos escrituras en el puerto de ordenes
	out (c),a		;c5ca
	ld a,h			;c5cc
	or 040h		;c5cd   ; bit 6: para escribir
	out (c),a		;c5cf
	ei			;c5d1
	dec c			;c5d2   ; el puerto de datos
	ex de,hl			;c5d3
	or a			;c5d4
	ex af,af'			;c5d5   ; sin acarreo guardado: todavia no ha salido ninguna cifra
	ld de,003e8h		;c5d6   ; los millares
	call una_cifra		;c5d9
	ld de,00064h		;c5dc   ; las centenas
	call una_cifra		;c5df
	ld de,0000ah		;c5e2   ; las decenas
	call una_cifra		;c5e5
	ld a,l			;c5e8   ; las unidades salen siempre
	out (c),a		;c5e9
	ret			;c5eb
una_cifra:
	xor a			;c5ec
resta_otra:
	sbc hl,de		;c5ed   ; cuantas veces cabe
	jr c,ya_no_cabe		;c5ef   ; no cabe
	inc a			;c5f1   ; una mas
	jr resta_otra		;c5f2
ya_no_cabe:
	add hl,de			;c5f4   ; deshace la ultima resta
	ex af,af'			;c5f5
	jr c,escribe_cifra		;c5f6   ; ya ha salido alguna: esta tambien, aunque sea 0
	ex af,af'			;c5f8
	or a			;c5f9
	jr nz,hay_cifra		;c5fa
	ld a,00ah		;c5fc   ; un cero a la izquierda se deja en blanco
	ex af,af'			;c5fe
	jr escribe_cifra		;c5ff
hay_cifra:
	ex af,af'			;c601
	scf			;c602   ; desde aqui, todas
escribe_cifra:
	ex af,af'			;c603
	out (c),a		;c604
	ret			;c606
letras_de_carrera:		; Los letreros del marcador y de la carrera, en los tres tercios de la pantalla
	ld ix,0e02ch		;c607   ; tercio de arriba
	ld h,000h		;c60b
	call dibuja_lista		;c60d
	ld ix,0e02ch		;c610   ; el del medio
	ld h,001h		;c614
	call dibuja_lista		;c616
	ld ix,0e0dfh		;c619   ; y otros para el de abajo
	ld h,002h		;c61d
	call dibuja_lista		;c61f
	ret			;c622
letras_de_eleccion:		; Las letras de la pantalla de elegir la calle, y las cifras grandes
	ld ix,0e120h		;c623
	ld h,000h		;c627
	call dibuja_lista		;c629
	ld ix,0e120h		;c62c
	ld h,001h		;c630
	call dibuja_lista		;c632
	ld ix,0e120h		;c635
	ld h,002h		;c639
	call dibuja_lista		;c63b
	ld de,00b90h		;c63e   ; a los dibujos 0x72 a 0x81 del tercio del medio
	ld hl,09ed0h		;c641   ; las cifras del 1 al 8, de dos casillas de alto
	ld bc,00080h		;c644   ; 128 bytes
	call 0005ch		;c647   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,02b90h		;c64a   ; colores del 0x72 en adelante, tercio 1
	ld bc,00080h		;c64d
	ld a,0f0h		;c650
	call 00056h		;c652   ; BIOS FILVRM - Fills VRAM with value
	ret			;c655
letras_del_titulo:		; Las del titulo, y el rotulo CHAMPIONS
	ld ix,0e1e5h		;c656
	ld h,000h		;c65a
	call dibuja_lista		;c65c
	ld ix,0e1e5h		;c65f
	ld h,001h		;c663
	call dibuja_lista		;c665
	ld ix,0e1e5h		;c668
	ld h,002h		;c66c
	call dibuja_lista		;c66e
	ld hl,0aa70h		;c671   ; el rotulo: 128 casillas
	ld de,001e8h		;c674   ; dibujos 0x3D en adelante, tercio 0
	ld bc,00400h		;c677   ; 1024 bytes
	call 0005ch		;c67a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0aa70h		;c67d
	ld de,009e8h		;c680   ; dibujos 0x3D en adelante, tercio 1
	ld bc,00400h		;c683   ; 1024 bytes
	call 0005ch		;c686   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,021e8h		;c689   ; en rojo oscuro
	ld bc,00400h		;c68c
	ld a,060h		;c68f
	call 00056h		;c691   ; BIOS FILVRM - Fills VRAM with value
	ld hl,029e8h		;c694   ; colores del 0x3D en adelante, tercio 1
	ld bc,00400h		;c697
	ld a,060h		;c69a
	call 00056h		;c69c   ; BIOS FILVRM - Fills VRAM with value
	ret			;c69f
letras_de_instrucciones:
	ld ix,0e27ch		;c6a0   ; los tres tercios, porque en modo grafico 2 cada uno tiene sus dibujos
	ld h,000h		;c6a4
	call dibuja_lista		;c6a6
	ld ix,0e27ch		;c6a9   ; el del medio
	ld h,001h		;c6ad
	call dibuja_lista		;c6af
	ld ix,0e27ch		;c6b2   ; y el de abajo
	ld h,002h		;c6b6
	call dibuja_lista		;c6b8
	ret			;c6bb
dibuja_lista:		; La lista de textos de IX en el tercio H
	ld b,(ix+000h)		;c6bc   ; cuantos son
	inc ix		;c6bf
otro_texto:
	push bc			;c6c1
	push hl			;c6c2
	ld l,(ix+000h)		;c6c3   ; el primer dibujo
	ld c,(ix+001h)		;c6c6   ; cuantos se colorean
	ld b,(ix+002h)		;c6c9   ; el color
	inc ix		;c6cc
	inc ix		;c6ce
	inc ix		;c6d0
	push ix		;c6d2   ; donde empiezan las letras
	pop de			;c6d4
	call dibuja_texto		;c6d5   ; dibuja y colorea
	pop hl			;c6d8
	pop bc			;c6d9
	djnz otro_texto		;c6da   ; el siguiente texto
	ret			;c6dc
dibujos_de_carrera:		; Todos los graficos de la carrera, a la VRAM
	ld hl,09000h		;c6dd   ; los arboles
	ld de,00400h		;c6e0   ; dibujos 0x80 en adelante, tercio 0
	ld bc,00200h		;c6e3   ; 512 bytes
	call 0005ch		;c6e6   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09000h		;c6e9
	ld de,00c00h		;c6ec   ; dibujos 0x80 en adelante, tercio 1
	ld bc,00200h		;c6ef   ; 512 bytes
	call 0005ch		;c6f2   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,02400h		;c6f5   ; colores del 0x80 en adelante, tercio 0
	ld bc,00200h		;c6f8
	ld a,030h		;c6fb   ; verde claro
	call 00056h		;c6fd   ; BIOS FILVRM - Fills VRAM with value
	ld hl,02c00h		;c700   ; colores del 0x80 en adelante, tercio 1
	ld bc,00200h		;c703
	ld a,030h		;c706
	call 00056h		;c708   ; BIOS FILVRM - Fills VRAM with value
	ld hl,09400h		;c70b   ; los obstaculos y la hierba
	ld de,00600h		;c70e   ; dibujos 0xC0 en adelante, tercio 0
	ld bc,00198h		;c711   ; 408 bytes
	call 0005ch		;c714   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09400h		;c717
	ld de,00e00h		;c71a   ; dibujos 0xC0 en adelante, tercio 1
	ld bc,00198h		;c71d   ; 408 bytes
	call 0005ch		;c720   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09598h		;c723   ; con sus colores, uno por linea
	ld de,02600h		;c726   ; colores del 0xC0 en adelante, tercio 0
	ld bc,00198h		;c729   ; 408 bytes
	call 0005ch		;c72c   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,09598h		;c72f
	ld de,02e00h		;c732   ; colores del 0xC0 en adelante, tercio 1
	ld bc,00198h		;c735   ; 408 bytes
	call 0005ch		;c738   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,097e0h		;c73b   ; el plano del circuito, y 12 dibujos mas que son sprites y no salen
	ld de,01400h		;c73e   ; dibujos 0x80 en adelante, tercio 2
	ld bc,00240h		;c741   ; 576 bytes
	call 0005ch		;c744   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,03400h		;c747   ; colores del 0x80 en adelante, tercio 2
	ld bc,00240h		;c74a
	ld a,0e0h		;c74d   ; gris
	call 00056h		;c74f   ; BIOS FILVRM - Fills VRAM with value
	ld hl,09dc0h		;c752   ; la herradura
	ld de,01640h		;c755   ; dibujos 0xC8 en adelante, tercio 2
	ld bc,00100h		;c758   ; 256 bytes
	call 0005ch		;c75b   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,03640h		;c75e   ; colores del 0xC8 en adelante, tercio 2
	ld bc,00100h		;c761
	ld a,0a0h		;c764   ; amarillo oscuro
	call 00056h		;c766   ; BIOS FILVRM - Fills VRAM with value
	ld hl,09f90h		;c769   ; el logotipo de PONYCA
	ld de,01740h		;c76c   ; dibujos 0xE8 en adelante, tercio 2
	ld bc,00090h		;c76f   ; 144 bytes
	call 0005ch		;c772   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,03740h		;c775   ; colores del 0xE8 en adelante, tercio 2
	ld bc,00090h		;c778
	ld a,080h		;c77b   ; rojo claro
	call 00056h		;c77d   ; BIOS FILVRM - Fills VRAM with value
	ld hl,0aa20h		;c780   ; las barras de la fuerza
	ld de,01370h		;c783   ; dibujos 0x6E en adelante, tercio 2
	ld bc,00048h		;c786   ; 72 bytes
	call 0005ch		;c789   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,03370h		;c78c   ; colores del 0x6E en adelante, tercio 2
	ld bc,00048h		;c78f
	ld a,091h		;c792   ; rojo claro sobre negro
	call 00056h		;c794   ; BIOS FILVRM - Fills VRAM with value
	ld hl,0aa20h		;c797   ; y las mismas para la velocidad
	ld de,013b8h		;c79a   ; dibujos 0x77 en adelante, tercio 2
	ld bc,00048h		;c79d   ; 72 bytes
	call 0005ch		;c7a0   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,033b8h		;c7a3   ; colores del 0x77 en adelante, tercio 2
	ld bc,00048h		;c7a6
	ld a,0a4h		;c7a9   ; amarillo oscuro sobre azul oscuro
	call 00056h		;c7ab   ; BIOS FILVRM - Fills VRAM with value
	ld hl,09ec0h		;c7ae   ; las cifras grandes y el caracter "puesto"
	ld de,010e8h		;c7b1   ; dibujos 0x1D en adelante, tercio 2
	ld bc,000d0h		;c7b4   ; 208 bytes
	call 0005ch		;c7b7   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,030e8h		;c7ba   ; colores del 0x1D en adelante, tercio 2
	ld bc,000d0h		;c7bd
	ld a,0f0h		;c7c0   ; blanco
	call 00056h		;c7c2   ; BIOS FILVRM - Fills VRAM with value
	ld hl,099c0h		;c7c5   ; los sprites 0x00 a 0x7F
	ld de,03800h		;c7c8
	ld bc,00400h		;c7cb   ; 1024 bytes
	call 0005ch		;c7ce   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0ae70h		;c7d1   ; y los 0x80 a 0xFF
	ld de,03c00h		;c7d4
	ld bc,00400h		;c7d7   ; 1024 bytes
	call 0005ch		;c7da   ; BIOS LDIRVM - Block transfers to VRAM from memory | pantalla en negro
	call borra_pantalla		;c7dd
	call pinta_pista		;c7e0   ; la pista
	call letras_de_carrera		;c7e3
	ret			;c7e6
pinta_plano:		; El plano del circuito, 10 x 6 casillas abajo a la izquierda
	ld h,000h		;c7e7   ; columna 0, fila 16
	ld l,010h		;c7e9
	call sitio		;c7eb
	ld a,080h		;c7ee   ; dibujos seguidos desde el 0x80
	ld de,00016h		;c7f0   ; lo que falta hasta la fila siguiente
	ld c,006h		;c7f3
otra_fila_del_plano:
	ld b,00ah		;c7f5
otra_del_plano:
	push af			;c7f7   ; una casilla
	call 0004dh		;c7f8   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;c7fb
	inc a			;c7fc   ; el dibujo siguiente
	inc hl			;c7fd
	djnz otra_del_plano		;c7fe
	add hl,de			;c800   ; a la fila siguiente
	dec c			;c801
	jr nz,otra_fila_del_plano		;c802
	ret			;c804
pinta_herradura:		; La herradura del puesto, 8 x 5 casillas
	ld h,018h		;c805   ; columna 24, fila 16
	ld l,010h		;c807
	call sitio		;c809
	ld de,0dff2h		;c80c   ; sus casillas
	ld c,005h		;c80f
otra_fila_de_herradura:
	ld b,008h		;c811
otra_de_herradura:
	ld a,(de)			;c813   ; su casilla
	call 0004dh		;c814   ; BIOS WRTVRM - Writes data in VRAM
	inc de			;c817
	inc hl			;c818
	djnz otra_de_herradura		;c819
	push de			;c81b
	ld de,00018h		;c81c   ; 24 mas: la fila siguiente
	add hl,de			;c81f
	pop de			;c820
	dec c			;c821
	jr nz,otra_fila_de_herradura		;c822
	ret			;c824
pinta_ponyca:		; El logotipo de PONYCA, 6 x 3, debajo de la herradura
	ld h,019h		;c825   ; columna 25, fila 21
	ld l,015h		;c827
	call sitio		;c829
	ld de,0e01ah		;c82c
	ld c,003h		;c82f
otra_fila_de_ponyca:
	ld b,006h		;c831
otra_de_ponyca:
	ld a,(de)			;c833   ; su casilla
	call 0004dh		;c834   ; BIOS WRTVRM - Writes data in VRAM
	inc de			;c837
	inc hl			;c838
	djnz otra_de_ponyca		;c839
	push de			;c83b
	ld de,0001ah		;c83c   ; 26 mas: la fila siguiente
	add hl,de			;c83f
	pop de			;c840
	dec c			;c841
	jr nz,otra_fila_de_ponyca		;c842
	ret			;c844
manda_sprite:		; Los cuatro bytes del sprite A: E = Y, D = X, B = dibujo, C = color
	ld l,a			;c845
	ld h,000h		;c846
	add hl,hl			;c848
	add hl,hl			;c849   ; 4 bytes por sprite
	ld a,01bh		;c84a   ; la tabla de atributos empieza en 0x1B00
	add a,h			;c84c
	ld h,a			;c84d
	push bc			;c84e
	ld a,(00007h)		;c84f
	ld c,a			;c852
	inc c			;c853
	di			;c854
	ld a,l			;c855
	out (c),a		;c856
	ld a,h			;c858
	or 040h		;c859
	out (c),a		;c85b
	ei			;c85d
	nop			;c85e   ; una espera, para el VDP
	nop			;c85f
	dec c			;c860
	pop hl			;c861
	ld a,e			;c862   ; Y
	out (c),a		;c863
	nop			;c865
	nop			;c866
	ld a,d			;c867   ; X
	out (c),a		;c868
	nop			;c86a
	nop			;c86b
	ld a,h			;c86c   ; dibujo
	out (c),a		;c86d
	nop			;c86f
	nop			;c870
	ld a,l			;c871   ; color
	out (c),a		;c872
	ret			;c874
pinta_letreros:		; Los letreros fijos del marcador
	ld h,001h		;c875   ; columna 1
	ld l,000h		;c877   ; fila 0
	ld a,00bh		;c879   ; "SCORE"
	ld b,005h		;c87b
	call pinta_seguidos		;c87d
	ld h,00dh		;c880   ; columna 13
	ld l,000h		;c882   ; fila 0
	ld a,010h		;c884   ; "HI-SCORE"
	ld b,008h		;c886
	call pinta_seguidos		;c888
	ld h,00bh		;c88b   ; columna 11
	ld l,010h		;c88d   ; fila 16
	ld a,00bh		;c88f   ; "POWER"
	ld b,005h		;c891
	call pinta_seguidos		;c893
	ld h,00bh		;c896   ; columna 11
	ld l,013h		;c898   ; fila 19
	ld a,010h		;c89a   ; "SPEED"
	ld b,005h		;c89c
	call pinta_seguidos		;c89e
	ld h,00bh		;c8a1   ; columna 11
	ld l,016h		;c8a3   ; fila 22
	ld a,019h		;c8a5   ; "TIME"
	ld b,004h		;c8a7
	call pinta_seguidos		;c8a9
	ld h,001h		;c8ac   ; columna 1
	ld l,016h		;c8ae   ; fila 22
	ld a,015h		;c8b0   ; "REST"
	ld b,004h		;c8b2
	call pinta_seguidos		;c8b4
	ld h,009h		;c8b7   ; columna 9
	ld l,016h		;c8b9   ; fila 22
	ld a,037h		;c8bb   ; "m"
	call pinta_uno		;c8bd
	ld h,010h		;c8c0   ; columna 16
	ld l,016h		;c8c2   ; fila 22
	ld a,039h		;c8c4   ; "  0.0"
	ld b,005h		;c8c6
	call pinta_seguidos		;c8c8
	ret			;c8cb
borra_pantalla:		; Todas las casillas con el dibujo 0xFF, que esta vacio
	ld hl,01800h		;c8cc
	ld bc,00300h		;c8cf
	ld a,0ffh		;c8d2
	call 00056h		;c8d4   ; BIOS FILVRM - Fills VRAM with value
	ret			;c8d7
sitio:		; HL = casilla de la columna H, fila L
	push bc			;c8d8
	ld c,h			;c8d9
	ld h,000h		;c8da
	add hl,hl			;c8dc   ; 32 casillas por fila
	add hl,hl			;c8dd   ; por 32
	add hl,hl			;c8de
	add hl,hl			;c8df
	add hl,hl			;c8e0
	ld b,018h		;c8e1   ; la tabla de casillas empieza en 0x1800
	add hl,bc			;c8e3   ; mas la columna
	pop bc			;c8e4
	ret			;c8e5
pinta_puesto_kanji:		; El caracter "puesto" (cuatro casillas), a la derecha del numero
	ld h,01ch		;c8e6
	ld l,013h		;c8e8
	call sitio		;c8ea
	ld a,033h		;c8ed   ; arriba a la izquierda
	call 0004dh		;c8ef   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;c8f2
	ld a,035h		;c8f3   ; arriba a la derecha
	call 0004dh		;c8f5   ; BIOS WRTVRM - Writes data in VRAM
	ld de,0001fh		;c8f8   ; la fila de abajo
	add hl,de			;c8fb
	ld a,034h		;c8fc   ; abajo a la izquierda
	call 0004dh		;c8fe   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;c901
	ld a,036h		;c902   ; abajo a la derecha
	call 0004dh		;c904   ; BIOS WRTVRM - Writes data in VRAM
	ret			;c907
pinta_puesto:		; El numero del puesto, dos cifras grandes
	ld h,01ah		;c908
	ld l,013h		;c90a
	call sitio		;c90c
	ld a,(0887dh)		;c90f   ; el puesto
	ld c,000h		;c912
otra_decena:
	cp 00ah		;c914   ; quedan diez o mas?
	jr c,dos_cifras		;c916
	inc c			;c918   ; una decena mas
	sub 00ah		;c919   ; menos diez
	jr otra_decena		;c91b
dos_cifras:
	ld b,a			;c91d
	ld a,c			;c91e
	or a			;c91f
	jr nz,pinta_las_dos		;c920   ; sin decenas
	ld a,00ah		;c922   ; un hueco en vez de un cero
pinta_las_dos:
	call cifra_grande		;c924
	inc hl			;c927
	ld a,b			;c928
	call cifra_grande		;c929
	ret			;c92c
cifra_grande:		; Una cifra de dos casillas de alto
	push hl			;c92d
	add a,a			;c92e   ; dos dibujos por cifra
	add a,01dh		;c92f   ; mas el primer dibujo de las cifras
	push af			;c931
	call 0004dh		;c932   ; BIOS WRTVRM - Writes data in VRAM
	ld de,00020h		;c935   ; la mitad de abajo, en la fila siguiente
	add hl,de			;c938
	pop af			;c939
	inc a			;c93a
	call 0004dh		;c93b   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;c93e
	ret			;c93f
pinta_fuerza:		; La barra de la fuerza
	ld h,00bh		;c940
	ld l,011h		;c942
	ld a,(0887eh)		;c944   ; lo que mide
	ld d,06eh		;c947   ; sus dibujos empiezan en el 0x6E
	call pinta_barra		;c949
	ret			;c94c
pinta_velocidad:		; La barra de la velocidad
	ld h,00bh		;c94d
	ld l,014h		;c94f
	ld a,(0887fh)		;c951   ; la velocidad
	ld d,077h		;c954   ; y los de esta en el 0x77
	call pinta_barra		;c956
	ret			;c959
pinta_barra:		; 12 casillas de 8 pasos cada una
	call sitio		;c95a   ; el sitio
	ld e,a			;c95d
	ld a,(00007h)		;c95e   ; el puerto del VDP
	ld c,a			;c961
	inc c			;c962
	di			;c963
	ld a,l			;c964   ; la direccion, en dos escrituras
	out (c),a		;c965
	ld a,h			;c967
	or 040h		;c968
	out (c),a		;c96a
	ei			;c96c
	dec c			;c96d
	ld b,00ch		;c96e   ; 12 casillas
otra_de_la_barra:
	ld a,e			;c970
	cp 008h		;c971   ; 8 o mas: casilla llena
	jr c,ultima_de_la_barra		;c973   ; menos de 8: la ultima con algo
	sub 008h		;c975   ; las que quedan para la siguiente
	ld e,a			;c977
	ld a,008h		;c978   ; llena
	jr pon_barra		;c97a
ultima_de_la_barra:
	ld e,000h		;c97c
pon_barra:
	add a,d			;c97e   ; A pasos de 0 a 8, mas el primer dibujo
	out (c),a		;c97f   ; a la pantalla
	djnz otra_de_la_barra		;c981
	ret			;c983
pinta_tiempo:		; Segundos y decimas
	ld a,(0891ch)		;c984   ; 0 en carrera, 2 cruzada la meta, 3 premios
	cp 002h		;c987
	ret nc			;c989   ; cruzada la meta se queda parado
	di			;c98a   ; sin que entre la interrupcion entre medias
	ld de,(08880h)		;c98b   ; segundos
	ld a,(08882h)		;c98f   ; decimas
	ei			;c992
	ld (08d60h),de		;c993   ; una copia, para el premio
	ld (08d62h),a		;c997   ; las decimas
	ld h,00fh		;c99a
	ld l,016h		;c99c
	call pinta_numero		;c99e
	ld a,(08d62h)		;c9a1   ; decimas, copia
	ld h,014h		;c9a4   ; columna 20, fila 22
	ld l,016h		;c9a6
	call sitio		;c9a8
	call 0004dh		;c9ab   ; BIOS WRTVRM - Writes data in VRAM
	ret			;c9ae
pinta_reservas:		; Los caballos de reserva, tres como mucho
	ld h,01ch		;c9af
	ld l,000h		;c9b1
	call sitio		;c9b3
	ld a,(08934h)		;c9b6   ; las que quedan
	ld c,a			;c9b9
	inc c			;c9ba   ; una de mas, porque se resta antes de mirar
	ld b,003h		;c9bb
otra_reserva:
	ld a,022h		;c9bd   ; el dibujo del caballo
	dec c			;c9bf   ; quedan?
	jr nz,pon_reserva		;c9c0
	inc c			;c9c2
	ld a,00ah		;c9c3   ; no: hueco
pon_reserva:
	call 0004dh		;c9c5   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;c9c8
	djnz otra_reserva		;c9c9
	ret			;c9cb
pinta_pista:		; La pista vacia: filas 3 a 13 con el dibujo 0xC0
	ld hl,01860h		;c9cc   ; fila 3
	ld bc,00160h		;c9cf   ; once filas
	ld a,0c0h		;c9d2
	call 00056h		;c9d4   ; BIOS FILVRM - Fills VRAM with value
	ret			;c9d7
esconde_postes:
	ld hl,01b40h		;c9d8   ; sprites 16 a 30
	ld de,00004h		;c9db
	ld b,00fh		;c9de
esconde_poste_n:
	ld a,0c8h		;c9e0
	call 0004dh		;c9e2   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;c9e5
	djnz esconde_poste_n		;c9e6
	ret			;c9e8
pinta_bcd:		; Seis cifras: cinco de los tres bytes BCD de DE y un 0 fijo detras
	call sitio		;c9e9
	ld a,(00007h)		;c9ec
	ld c,a			;c9ef
	inc c			;c9f0
	di			;c9f1   ; la direccion
	ld a,l			;c9f2
	out (c),a		;c9f3
	ld a,h			;c9f5
	or 040h		;c9f6
	out (c),a		;c9f8
	ei			;c9fa
	dec c			;c9fb
	ld h,000h		;c9fc   ; sin ceros a la izquierda
	ld a,(de)			;c9fe
	call cifra_baja		;c9ff   ; solo la cifra baja del primero
	inc de			;ca02
	ld a,(de)			;ca03   ; la cifra alta del segundo
	call cifra_alta		;ca04
	ld a,(de)			;ca07   ; y la baja
	call cifra_baja		;ca08
	inc de			;ca0b
	ld a,(de)			;ca0c   ; la alta del tercero
	call cifra_alta		;ca0d
	ld a,(de)			;ca10   ; y la baja
	call cifra_baja		;ca11
	xor a			;ca14   ; la ultima siempre es 0: los puntos se guardan entre 10
	out (c),a		;ca15
	ret			;ca17
cifra_alta:
	rlca			;ca18   ; las cuatro de arriba, abajo
	rlca			;ca19
	rlca			;ca1a
	rlca			;ca1b
cifra_baja:
	and 00fh		;ca1c
	bit 0,h		;ca1e   ; ya ha salido alguna?
	jr nz,saca_cifra		;ca20
	or a			;ca22   ; un cero a la izquierda
	ld h,000h		;ca23
	jr z,hueco		;ca25
	ld h,001h		;ca27
saca_cifra:
	out (c),a		;ca29
	ret			;ca2b
hueco:
	ld a,00ah		;ca2c
	jr saca_cifra		;ca2e
cifra_de_calle:		; El numero de calle, en grande
	call sitio		;ca30
	dec a			;ca33
	add a,a			;ca34
	add a,072h		;ca35   ; las cifras grandes de esta pantalla empiezan en el 0x72
	push af			;ca37
	call 0004dh		;ca38   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ca3b
	ld de,00020h		;ca3c   ; la mitad de abajo
	add hl,de			;ca3f
	inc a			;ca40
	call 0004dh		;ca41   ; BIOS WRTVRM - Writes data in VRAM
	ret			;ca44

; ----------------------------------------------------------------------
; ===== LA PARTIDA =====
; ----------------------------------------------------------------------
empieza_todo:		; Una sola vez, al cargar
	ld sp,08fffh		;ca45   ; la pila, justo debajo del juego
	xor a			;ca48
	ld (08d53h),a		;ca49   ; la musica y los sonidos, apagados
	ld (08d4ah),a		;ca4c   ; la musica esta sonando
	ld (08d11h),a		;ca4f   ; efecto del canal A en marcha
	ld (08d75h),a		;ca52   ; record ya puesto
	ld (08d1bh),a		;ca55   ; efecto del canal B en marcha
	ld (08d25h),a		;ca58   ; un tercer efecto que no existe
	ld a,0ffh		;ca5b   ; mudo: es la demostracion
	ld (08d72h),a		;ca5d   ; mudo
	ld (08d71h),a		;ca60   ; demostracion
	ld hl,08c50h		;ca63   ; el record, en BCD
	xor a			;ca66
	ld (hl),a			;ca67   ; el record: 00 10 00 en BCD, que en pantalla son 10000
	ld b,l			;ca68   ; BC, DE y A se cargan aqui con lo que sea: nadie usa el resultado
	ld c,h			;ca69
	ld de,01000h		;ca6a
	inc hl			;ca6d
	ld (hl),a			;ca6e
	ld a,(bc)			;ca6f
	or d			;ca70
	ld a,(de)			;ca71
	set 4,(hl)		;ca72   ; el 1 del 10
	inc hl			;ca74
	ld (hl),000h		;ca75
	call esconde_sprites		;ca77   ; ni un sprite
	ld hl,08d5dh		;ca7a   ; los puntos que dan un caballo de regalo: 10000
	ld (hl),000h		;ca7d
	inc hl			;ca7f
	ld (hl),010h		;ca80
	inc hl			;ca82
	ld (hl),000h		;ca83
	di			;ca85   ; pone la interrupcion del juego
	ld hl,interrupcion		;ca86   ; su rutina
	ld (0fda0h),hl		;ca89   ; en el gancho H.TIMI de la BIOS, que se llama en cada cuadro
	ld a,0c3h		;ca8c   ; un jp
	ld (0fd9fh),a		;ca8e
	ei			;ca91
	jp titulo		;ca92   ; al titulo
partida_nueva:		; Todo a cero, elegir calle, la salida y la carrera. Tambien la usa la demostracion
	ld sp,08fffh		;ca95
	call esconde_sprites		;ca98
	ld a,001h		;ca9b   ; en la demostracion, el primer latigazo ya
	ld (08d74h),a		;ca9d   ; cuenta de la demostracion
	xor a			;caa0
	ld (08d76h),a		;caa1   ; a cero: el cartel FIGHT tiene que sonar
	ld (08d73h),a		;caa4   ; obstaculos pasados limpiamente
	ld (08d6eh),a		;caa7   ; tiempo agotado
	ld (08d6ch),a		;caaa   ; obstaculo ya juzgado
	ld (08d63h),a		;caad   ; vueltas de empuje del latigazo
	ld (08d53h),a		;cab0   ; musica permitida
	ld (08d4ah),a		;cab3   ; la musica esta sonando
	ld (08d54h),a		;cab6   ; canal del efecto pedido
	ld (08937h),a		;cab9   ; hay cartel de puntos
	ld (08800h),a		;cabc   ; pixeles que corre la pantalla en esta vuelta
	ld (08801h),a		;cabf   ; paso de los arboles, de 0 a 31
	ld (0880bh),a		;cac2   ; paso fino, de 0 a 7
	ld (08863h),a		;cac5   ; segunda vuelta
	ld (08865h),a		;cac8   ; matas de hierba
	ld (08805h),a		;cacb   ; dieciseisavos de metro
	ld (08802h),a		;cace   ; hay obstaculo a la vista
	ld hl,00000h		;cad1   ; metro 0
	ld (08803h),hl		;cad4   ; a cero: el metro de la carrera
	ld a,000h		;cad7
	ld (08808h),a		;cad9   ; a cero: nadie la lee
	ld a,001h		;cadc
	ld (08921h),a		;cade   ; vueltas que le quedan al dibujo
	ld hl,0df76h		;cae1   ; el recorrido: 30 obstaculos
	ld (08854h),hl		;cae4   ; por donde va el recorrido
	call lee_obstaculo		;cae7
	ld hl,(08803h)		;caea   ; el metro de la carrera
	ld (08857h),hl		;caed   ; el metro de la ultima vez
	xor a			;caf0
	ld (08859h),a		;caf1   ; a cero: metros de sobra
	ld hl,09730h		;caf4   ; el primer punto del plano
	ld (0885bh),hl		;caf7   ; el punto del plano
	ld a,00ch		;cafa
	ld (0885dh),a		;cafc   ; cuenta del parpadeo
	xor a			;caff
	ld (0885eh),a		;cb00   ; a cero: encendido o apagado
	ld a,026h		;cb03   ; la primera mata de hierba, dentro de 38 pixeles
	ld (08864h),a		;cb05   ; pixeles hasta la proxima mata
	ld a,028h		;cb08   ; puesto 40
	ld (0887dh),a		;cb0a   ; el puesto
	ld a,060h		;cb0d   ; la fuerza: 96
	ld (0887eh),a		;cb0f   ; la fuerza
	ld hl,00000h		;cb12
	ld (08c53h),hl		;cb15   ; a cero: cansancio acumulado
	ld hl,00000h		;cb18
	ld (08d5ah),hl		;cb1b   ; a cero: metros desde los ultimos 10 puntos
	xor a			;cb1e
	ld (0887fh),a		;cb1f   ; a cero: la velocidad
	ld (08884h),a		;cb22   ; vueltas desde la ultima pulsacion
	ld (08c55h),a		;cb25   ; la meta esta a la vista
	ld a,001h		;cb28
	ld (08886h),a		;cb2a   ; cuenta para frenar
	ld a,078h		;cb2d   ; los cajones, en X = 120
	ld (08888h),a		;cb2f   ; X de los cajones
	ld a,044h		;cb32   ; cerrados
	ld (08889h),a		;cb34   ; su dibujo
	ld a,001h		;cb37
	ld (0888ah),a		;cb39   ; su estado
	ld a,004h		;cb3c   ; azules
	ld (0888bh),a		;cb3e   ; su color
	xor a			;cb41
	ld (0891ch),a		;cb42   ; a cero: 0 en carrera, 2 cruzada la meta, 3 premios
	ld a,080h		;cb45   ; el primer dibujo del galope
	ld (08920h),a		;cb47   ; dibujo del caballo
	ld a,070h		;cb4a   ; el caballo del jugador va siempre en X = 112
	ld (0891dh),a		;cb4c   ; X del caballo
	xor a			;cb4f
	ld (0891fh),a		;cb50   ; a cero: saltando
	ld (08922h),a		;cb53   ; altura a la que va
	ld (08911h),a		;cb56   ; caida: 0 no, 1 cayendo, 2 en el suelo
	ld (0891ch),a		;cb59   ; 0 en carrera, 2 cruzada la meta, 3 premios
	ld a,002h		;cb5c   ; dos caballos de reserva
	ld (08934h),a		;cb5e   ; caballos de reserva
	ld hl,0e5ceh		;cb61   ; los tramos de curva
	ld (0892fh),hl		;cb64   ; por donde va la lista de tramos
	ld hl,00000h		;cb67
	ld (0892dh),hl		;cb6a   ; a cero: metro del siguiente tramo
	xor a			;cb6d
	ld (08931h),a		;cb6e   ; a cero: tipo del tramo que viene
	ld (08932h),a		;cb71   ; lo que se abre en este
	ld hl,0e677h		;cb74   ; los 39 rivales
	ld de,08940h		;cb77   ; a su sitio en la memoria
	ld bc,0030ch		;cb7a   ; 39 fichas de 20 bytes
	ldir		;cb7d
	call prepara_rivales		;cb7f   ; y sus velocidades al azar
	ld hl,08c4dh		;cb82   ; los puntos, a cero
	xor a			;cb85
	ld (hl),a			;cb86
	inc hl			;cb87
	ld (08d5ch),a		;cb88   ; caballo de regalo ya dado
	ld (hl),a			;cb8b
	inc hl			;cb8c
	ld (hl),a			;cb8d
	call azar_0_a_7		;cb8e   ; una calle al azar
	inc a			;cb91
	ld (08c87h),a		;cb92   ; la calle del jugador
	ld a,(08d71h)		;cb95   ; si no es la demostracion...
	or a			;cb98
	call z,elige_calle		;cb99   ; ...la elige el jugador
	call borra_pantalla		;cb9c
	call dibujos_de_carrera		;cb9f   ; los graficos
	call pinta_plano		;cba2   ; y cada parte del marcador
	call pinta_letreros		;cba5
	call pinta_herradura		;cba8
	call pinta_puesto_kanji		;cbab
	call pinta_ponyca		;cbae
	call pinta_reservas		;cbb1
	call pinta_fuerza		;cbb4
	call pinta_velocidad		;cbb7
	call pinta_puntos		;cbba
	call pinta_distancia		;cbbd
	call cuenta_el_puesto		;cbc0
	call mueve_arboles		;cbc3
	ld a,(08d71h)		;cbc6   ; demostracion
	or a			;cbc9
	call nz,pinta_game_over		;cbca   ; en la demostracion, GAME OVER encima
	ld a,(08c87h)		;cbcd   ; el cartel <- YOU, a la altura de su calle
	dec a			;cbd0
	ld b,a			;cbd1
	add a,a			;cbd2   ; por 11
	add a,a			;cbd3
	ld c,a			;cbd4
	add a,a			;cbd5
	add a,c			;cbd6
	sub b			;cbd7
	add a,016h		;cbd8
	ld e,a			;cbda
	ld d,088h		;cbdb   ; X = 136
	ld b,068h		;cbdd   ; el dibujo de <- YOU
	ld c,00fh		;cbdf   ; blanco
	ld a,010h		;cbe1   ; sprite 16
	call manda_sprite		;cbe3
	call entran_en_los_cajones		;cbe6   ; entran los caballos
	call reparte_calles		;cbe9   ; cada uno en su calle
	ld a,001h		;cbec
	ld (08d53h),a		;cbee   ; musica permitida
	ld hl,0d7d2h		;cbf1   ; la llamada de la salida
	call empieza_musica		;cbf4
parpadea_ready:		; Mientras suena la musica, READY ! se enciende y se apaga
	ld h,016h		;cbf7   ; columna 22
	ld l,008h		;cbf9   ; fila 8
	ld a,06bh		;cbfb   ; "READY !"
	ld b,007h		;cbfd
	call pinta_seguidos		;cbff
	ld hl,00000h		;cc02
	ld (08938h),hl		;cc05   ; a cero: la cuenta de cuadros
espera_encendido:
	call boton_nuevo		;cc08
	ld hl,(08938h)		;cc0b   ; la cuenta de cuadros
	ld de,0000ah		;cc0e   ; 10 cuadros
	call compara		;cc11
	jr c,espera_encendido		;cc14
	ld h,016h		;cc16   ; columna 22
	ld l,008h		;cc18   ; fila 8
	ld a,072h		;cc1a   ; huecos
	ld b,007h		;cc1c
	call pinta_seguidos		;cc1e
	ld a,(08d4ah)		;cc21   ; la musica esta sonando
	or a			;cc24
	jr z,se_abren_los_cajones		;cc25
	ld hl,00000h		;cc27
	ld (08938h),hl		;cc2a   ; a cero: la cuenta de cuadros
espera_apagado:
	call boton_nuevo		;cc2d
	ld hl,(08938h)		;cc30   ; la cuenta de cuadros
	ld de,0000ah		;cc33   ; 10 cuadros
	call compara		;cc36
	jr c,espera_apagado		;cc39
	jr parpadea_ready		;cc3b
se_abren_los_cajones:
	ld e,0c8h		;cc3d   ; esconde el cartel <- YOU
	ld d,088h		;cc3f
	ld b,068h		;cc41
	ld c,00fh		;cc43
	ld a,010h		;cc45
	call manda_sprite		;cc47
	call psg_de_carrera		;cc4a
	ld hl,00000h		;cc4d
	ld (08938h),hl		;cc50   ; a cero: la cuenta de cuadros
espera_la_salida:
	call boton_nuevo		;cc53
	ld hl,(08938h)		;cc56   ; la cuenta de cuadros
	ld de,00014h		;cc59   ; 20 cuadros
	call compara		;cc5c
	jr c,espera_la_salida		;cc5f
	xor a			;cc61
	ld (08d53h),a		;cc62   ; a cero: musica permitida
	ld a,01dh		;cc65   ; se abren
	ld c,002h		;cc67   ; canal B
	call pide_efecto		;cc69
	ld a,010h		;cc6c
	ld (08d6dh),a		;cc6e   ; vueltas sin ruido de cascos
	jp a_correr		;cc71   ; a correr
pinta_premio:		; Cuatro cifras BCD de DE y un 0 detras
	call sitio		;cc74
	ld c,000h		;cc77   ; sin ceros a la izquierda
	ld a,d			;cc79
	call cifra_alta_del_premio		;cc7a   ; la primera cifra
	ld a,d			;cc7d
	call cifra_del_premio		;cc7e   ; la segunda
	ld a,e			;cc81
	call cifra_alta_del_premio		;cc82   ; la tercera
	ld a,e			;cc85
	call cifra_del_premio		;cc86   ; y la cuarta
	ld a,023h		;cc89   ; el 0 fijo
	call 0004dh		;cc8b   ; BIOS WRTVRM - Writes data in VRAM
	ret			;cc8e
cifra_alta_del_premio:
	rlca			;cc8f
	rlca			;cc90
	rlca			;cc91
	rlca			;cc92
cifra_del_premio:
	and 00fh		;cc93   ; una cifra
	bit 0,c		;cc95   ; ya ha salido alguna?
	jr nz,saca_cifra_del_premio		;cc97
	or a			;cc99
	ld c,000h		;cc9a
	jr z,siguiente_sitio		;cc9c
	ld c,001h		;cc9e
saca_cifra_del_premio:
	add a,023h		;cca0   ; las cifras de la carrera empiezan en el 0x23
	call 0004dh		;cca2   ; BIOS WRTVRM - Writes data in VRAM
siguiente_sitio:
	inc hl			;cca5
	ret			;cca6
borra_letrero:		; B casillas vacias desde la columna H, fila L
	call sitio		;cca7
otra_vacia:
	ld a,072h		;ccaa
	call 0004dh		;ccac   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;ccaf
	djnz otra_vacia		;ccb0
	ret			;ccb2
esconde_sprites:		; Los 32, debajo de la pantalla
	ld hl,01b00h		;ccb3
	ld de,00004h		;ccb6
	ld b,020h		;ccb9
esconde_otro:
	ld a,0c8h		;ccbb
	call 0004dh		;ccbd   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;ccc0
	djnz esconde_otro		;ccc1
	ret			;ccc3
a_correr:		; El reloj a cero y el bucle de la carrera
	di			;ccc4   ; sin interrupciones mientras se toca el reloj
	ld hl,00000h		;ccc5
	ld (08880h),hl		;ccc8   ; a cero: segundos
	xor a			;cccb
	ld (08882h),a		;cccc   ; a cero: decimas
	ld a,006h		;cccf   ; una decima cada 6 cuadros
	ld (08887h),a		;ccd1   ; cuadros para la proxima decima
	ld a,0ffh		;ccd4
	ld (08883h),a		;ccd6   ; nadie la lee
	xor a			;ccd9
	ld (08d6eh),a		;ccda   ; a cero: tiempo agotado
	ei			;ccdd
	ld a,048h		;ccde   ; los cajones, abiertos
	ld (08889h),a		;cce0   ; su dibujo
bucle_de_carrera:		; Una vuelta de la carrera. Casi siempre gasta dos cuadros: espera a la interrupcion y pintar no cabe en uno
	xor a			;cce3   ; la lista de sprites, vacia
	ld (0890ch),a		;cce4   ; a cero: sprites en la lista
	ld hl,0888ch		;cce7   ; la lista de sprites
	ld (0890dh),hl		;ccea   ; final de la lista de sprites
	call velocidad_con_latigo		;cced   ; el latigo
	call se_abre_en_la_curva		;ccf0   ; la curva
	call mueve_rivales		;ccf3   ; los rivales
	call jugador		;ccf6   ; el jugador
	call pinta_velocidad		;ccf9
	ld a,(0887fh)		;ccfc   ; de la velocidad a los pixeles por vuelta
	cp 05eh		;ccff   ; la velocidad entre 16...
	jr c,pixeles_por_cuadro		;cd01
	ld a,068h		;cd03   ; ...y a tope, 6 en vez de 5
pixeles_por_cuadro:
	srl a		;cd05
	srl a		;cd07
	srl a		;cd09
	srl a		;cd0b
	ld (08800h),a		;cd0d   ; pixeles que corre la pantalla en esta vuelta
	ld a,(0880bh)		;cd10   ; paso fino, de 0 a 7
	ld c,a			;cd13
	ld a,(08800h)		;cd14   ; pixeles que corre la pantalla en esta vuelta
	add a,c			;cd17   ; el paso fino de las casillas
	push af			;cd18
	and 007h		;cd19   ; de 0 a 7
	ld (0880bh),a		;cd1b   ; paso fino, de 0 a 7
	pop af			;cd1e
	srl a		;cd1f   ; y las columnas enteras
	srl a		;cd21
	srl a		;cd23
	ld (0880ah),a		;cd25   ; columnas enteras que ha corrido
	ld a,(08800h)		;cd28   ; pixeles que corre la pantalla en esta vuelta
	add a,a			;cd2b   ; medio pixel es un dieciseisavo de metro
	ld c,a			;cd2c
	ld a,(08805h)		;cd2d   ; dieciseisavos de metro
	add a,c			;cd30
	ld (08805h),a		;cd31   ; dieciseisavos de metro
	sub 010h		;cd34   ; 16: un metro
	jr c,cuentas_atras		;cd36
	ld (08805h),a		;cd38   ; dieciseisavos de metro
	ld hl,(08803h)		;cd3b   ; el metro de la carrera
	inc hl			;cd3e   ; un metro mas
	ld (08803h),hl		;cd3f   ; el metro de la carrera
	ld hl,(08d5ah)		;cd42   ; metros desde los ultimos 10 puntos
	inc hl			;cd45   ; y otra cuenta para los puntos
	ld (08d5ah),hl		;cd46   ; metros desde los ultimos 10 puntos
	ld de,00064h		;cd49   ; cada 100 metros
	call compara		;cd4c
	jr nz,cuentas_atras		;cd4f
	ld hl,00000h		;cd51
	ld (08d5ah),hl		;cd54   ; a cero: metros desde los ultimos 10 puntos
	ld de,00001h		;cd57   ; 10 puntos
	call suma_puntos		;cd5a
cuentas_atras:
	ld a,(08d6bh)		;cd5d   ; las vueltas sin chocar
	or a			;cd60
	jr z,cuenta_cascos		;cd61
	dec a			;cd63
	ld (08d6bh),a		;cd64   ; vueltas sin chocar
cuenta_cascos:
	ld a,(08d6dh)		;cd67   ; y las vueltas sin ruido de cascos
	or a			;cd6a
	jr z,espera_el_cuadro		;cd6b
	dec a			;cd6d
	ld (08d6dh),a		;cd6e   ; vueltas sin ruido de cascos
espera_el_cuadro:
	call mueve_obstaculo		;cd71   ; el obstaculo se mueve antes de esperar
	xor a			;cd74   ; a esperar la interrupcion
	ld (0887ch),a		;cd75   ; a cero: ha pasado un cuadro
espera_interrupcion:
	ld a,(0887ch)		;cd78   ; ha pasado un cuadro
	or a			;cd7b
	jr z,espera_interrupcion		;cd7c
	call mueve_arboles		;cd7e   ; y todo lo de la pantalla justo despues: los arboles
	call pinta_obstaculo		;cd81   ; el obstaculo
	call mira_si_toca_obstaculo		;cd84   ; mira si sale otro
	call pinta_puntos_ganados		;cd87   ; el cartel de los puntos
	call mueve_hierba		;cd8a   ; la hierba
	call pinta_hierba		;cd8d
	call siembra_hierba		;cd90
	call mueve_cajones		;cd93   ; los cajones
	call manda_sprites		;cd96   ; los sprites
	call pinta_meta		;cd99   ; la meta
	call mira_meta		;cd9c
	call mira_choque		;cd9f   ; el choque
	call pinta_distancia		;cda2   ; lo que falta
	call mueve_marca_del_plano		;cda5   ; la marca del plano
	call iguala_el_tiempo		;cda8   ; para que la vuelta dure lo mismo con obstaculo y sin el
	call cansancio		;cdab   ; la fuerza
	call pinta_tiempo		;cdae   ; el reloj
	call cuenta_el_puesto		;cdb1   ; y el puesto
	ld a,(08d71h)		;cdb4   ; demostracion
	or a			;cdb7
	call nz,pinta_game_over		;cdb8   ; en la demostracion, GAME OVER
	ld a,(08d6eh)		;cdbb   ; se han pasado los 500 segundos?
	or a			;cdbe
	jr z,otra_vuelta		;cdbf
	ld a,(08911h)		;cdc1   ; caida: 0 no, 1 cayendo, 2 en el suelo
	or a			;cdc4
	call z,al_suelo		;cdc5   ; si: al suelo
otra_vuelta:
	jp bucle_de_carrera		;cdc8
pinta_game_over:
	ld h,00bh		;cdcb   ; columna 11
	ld l,008h		;cdcd   ; fila 8
	ld a,018h		;cdcf   ; "GAME  OVER"
	ld b,00ah		;cdd1
	call pinta_seguidos		;cdd3
	ret			;cdd6
fin_de_partida:		; GAME OVER, y vuelta al titulo
	call esconde_sprites		;cdd7
	ld h,00bh		;cdda   ; columna 11
	ld l,008h		;cddc   ; fila 8
	ld a,018h		;cdde   ; "GAME  OVER"
	ld b,00ah		;cde0
	call pinta_seguidos		;cde2
	ld a,(0891ch)		;cde5   ; si ha terminado la carrera no hay musica
	cp 003h		;cde8
	jr nc,espera_fin		;cdea
	ld a,001h		;cdec
	ld (08d53h),a		;cdee   ; musica permitida
	ld hl,0d918h		;cdf1   ; la del final
	call empieza_musica		;cdf4
espera_fin:
	ld hl,00000h		;cdf7
	ld (08938h),hl		;cdfa   ; a cero: la cuenta de cuadros
espera_320:
	ld a,(08d71h)		;cdfd   ; demostracion
	or a			;ce00
	call nz,boton_nuevo		;ce01
	ld hl,(08938h)		;ce04   ; la cuenta de cuadros
	ld de,00140h		;ce07   ; 320 cuadros
	call compara		;ce0a
	jr c,espera_320		;ce0d
	ld a,0ffh		;ce0f   ; el titulo y la demostracion, mudos
	ld (08d71h),a		;ce11   ; demostracion
	ld (08d72h),a		;ce14   ; mudo
	jp titulo		;ce17

; ----------------------------------------------------------------------
; ===== LA INTERRUPCION =====
; ----------------------------------------------------------------------
interrupcion:		; En cada cuadro: el reloj, las cuentas de cuadros y el sonido
	ld a,001h		;ce1a   ; avisa al bucle
	ld (0887ch),a		;ce1c   ; el bucle lo esta esperando
	ld hl,(08938h)		;ce1f   ; la cuenta de los cuadros de espera
	inc hl			;ce22
	ld (08938h),hl		;ce23   ; la cuenta de cuadros
	ld hl,(08d58h)		;ce26   ; y otra
	inc hl			;ce29
	ld (08d58h),hl		;ce2a   ; la otra cuenta de cuadros
	ld hl,(08880h)		;ce2d   ; los segundos
	ld a,(08882h)		;ce30   ; las decimas
	ld c,a			;ce33
	ld a,(08887h)		;ce34   ; cada 6 cuadros
	dec a			;ce37
	ld (08887h),a		;ce38   ; cuadros para la proxima decima
	jr nz,guarda_reloj		;ce3b
	ld a,006h		;ce3d
	ld (08887h),a		;ce3f   ; vuelve a contar 6
	ld a,(08d6eh)		;ce42   ; tiempo agotado
	or a			;ce45   ; parado al acabarse el tiempo
	jr nz,guarda_reloj		;ce46
	inc c			;ce48   ; una decima mas
	ld a,c			;ce49
	cp 00ah		;ce4a   ; diez: un segundo
	jr nz,guarda_reloj		;ce4c
	ld c,000h		;ce4e
	inc hl			;ce50
guarda_reloj:
	ld a,c			;ce51
	ld (08882h),a		;ce52   ; decimas
	ld (08880h),hl		;ce55   ; segundos
	or a			;ce58
	ld de,001f4h		;ce59   ; 500 segundos
	sbc hl,de		;ce5c
	jr nz,suena_y_record		;ce5e
	ld a,001h		;ce60   ; se acabo el tiempo
	ld (08d6eh),a		;ce62   ; tiempo agotado
suena_y_record:
	call sonido		;ce65   ; los efectos y la musica
	ld a,(08d75h)		;ce68   ; la primera vez...
	or a			;ce6b
	ret nz			;ce6c
	ld a,001h		;ce6d
	ld (08d75h),a		;ce6f   ; record ya puesto
	ld hl,08c50h		;ce72   ; ...pone el record a 10000 otra vez
	xor a			;ce75
	ld (hl),a			;ce76
	inc hl			;ce77
	ld (hl),a			;ce78
	set 4,(hl)		;ce79
	inc hl			;ce7b
	ld (hl),a			;ce7c
	ret			;ce7d
quita_interrupcion:		; Quitaria el gancho. No la llama nadie: ninguna instruccion ni ninguna palabra del fichero dice 0xCE7E
	di			;ce7e
	ld a,0c9h		;ce7f   ; un ret
	ld (0fd9fh),a		;ce81
	ei			;ce84
	ret			;ce85
manda_a_vram:		; B bytes de HL a la direccion DE de la VRAM
	ld a,(00007h)		;ce86
	ld c,a			;ce89
	inc c			;ce8a
	di			;ce8b
	ld a,e			;ce8c
	out (c),a		;ce8d
	ld a,d			;ce8f
	or 040h		;ce90   ; bit 6: para escribir
	out (c),a		;ce92
	ei			;ce94
	nop			;ce95   ; una espera para el VDP
	nop			;ce96
	nop			;ce97
	dec c			;ce98
otro_byte:
	outi		;ce99
	nop			;ce9b   ; la VRAM no admite un byte cada menos de 29 ciclos
	nop			;ce9c
	jr nz,otro_byte		;ce9d
	ret			;ce9f
iguala_el_tiempo:		; Gasta lo que no se ha gastado pintando el obstaculo
	ld a,(08802h)		;cea0   ; hay obstaculo a la vista
	or a			;cea3
	ld a,022h		;cea4   ; 34 vueltas si no hay obstaculo
	jr z,gasta		;cea6
	ld a,(08850h)		;cea8   ; columnas del obstaculo que se ven
	or a			;ceab
	ret z			;ceac   ; o ninguna si no se ve
	ld c,a			;cead
	add a,a			;ceae   ; columnas por 11 filas
	add a,a			;ceaf
	add a,a			;ceb0
	add a,c			;ceb1
	add a,c			;ceb2
	add a,c			;ceb3
	srl a		;ceb4   ; entre 2
	ld c,a			;ceb6
	ld a,02ch		;ceb7   ; 44 menos eso
	sub c			;ceb9
	ret z			;ceba
gasta:
	ld b,a			;cebb
gasta_una:
	ld hl,01affh		;cebc   ; escribe siempre en la ultima casilla de la pantalla, un hueco sobre otro
	ld a,00ah		;cebf
	call 0004dh		;cec1   ; BIOS WRTVRM - Writes data in VRAM
	djnz gasta_una		;cec4
	ret			;cec6

; ----------------------------------------------------------------------
; ===== LOS ARBOLES Y LA HIERBA =====
; ----------------------------------------------------------------------
mueve_arboles:		; Las dos filas de arboles, arriba y abajo, 32 pasos de un pixel
	ld a,(08801h)		;cec7   ; paso de los arboles, de 0 a 31
	and 01fh		;ceca
	ld c,a			;cecc
	ld a,(08800h)		;cecd   ; pixeles que corre la pantalla en esta vuelta
	add a,c			;ced0
	and 01fh		;ced1   ; vuelve a empezar cada 32
	ld (08801h),a		;ced3   ; paso de los arboles, de 0 a 31
	ld l,a			;ced6
	ld h,000h		;ced7
	add hl,hl			;ced9   ; 64 bytes por paso
	add hl,hl			;ceda
	add hl,hl			;cedb
	add hl,hl			;cedc
	add hl,hl			;cedd
	add hl,hl			;cede
	ld de,0a020h		;cedf   ; las casillas de los 32 pasos
	add hl,de			;cee2
	ld de,01820h		;cee3   ; filas 1 y 2
	push hl			;cee6
	ld b,040h		;cee7
	call manda_a_vram		;cee9
	pop hl			;ceec
	ld de,019c0h		;ceed   ; y 14 y 15: las mismas
	ld b,040h		;cef0
	call manda_a_vram		;cef2
	ret			;cef5
mueve_hierba:		; Corre las matas de hierba y quita la que ha salido
	ld a,(08865h)		;cef6   ; matas de hierba
	or a			;cef9
	ret z			;cefa   ; no hay
	ld b,a			;cefb
	ld d,000h		;cefc
	ld a,(0880ah)		;cefe   ; las columnas que ha corrido la pantalla
	ld c,a			;cf01
	ld ix,08866h		;cf02   ; pares fila, columna
	inc ix		;cf06
otra_mata:
	ld a,(ix+000h)		;cf08   ; su columna
	sub c			;cf0b   ; lo que haya corrido
	ld (ix+000h),a		;cf0c   ; su columna
	cp 020h		;cf0f   ; dentro
	jr c,siguiente_mata		;cf11
	cp 0fdh		;cf13   ; asoma por la izquierda
	jr nc,siguiente_mata		;cf15
	ld d,001h		;cf17   ; esta ya ha salido
siguiente_mata:
	inc ix		;cf19
	inc ix		;cf1b
	djnz otra_mata		;cf1d
	dec d			;cf1f
	ret nz			;cf20   ; todas dentro
	ld hl,08868h		;cf21   ; quita la primera, que es la mas vieja
	ld de,08866h		;cf24   ; las matas de hierba: fila y columna
	ld bc,0000ch		;cf27
	ldir		;cf2a
	ld hl,08865h		;cf2c   ; matas de hierba
	dec (hl)			;cf2f   ; una menos
	ret			;cf30
pinta_hierba:
	ld a,(08865h)		;cf31   ; matas de hierba
	or a			;cf34
	ret z			;cf35
	ld b,a			;cf36
	ld ix,08866h		;cf37
otra_mata_a_pintar:
	push bc			;cf3b
	ld l,(ix+000h)		;cf3c   ; la fila
	ld h,(ix+001h)		;cf3f   ; la columna
	call pinta_mata		;cf42
	inc ix		;cf45
	inc ix		;cf47
	pop bc			;cf49
	djnz otra_mata_a_pintar		;cf4a
	ret			;cf4c
pinta_mata:		; Cuatro casillas, lo que quepa
	ld de,00000h		;cf4d   ; desde la primera casilla
	ld a,h			;cf50
	cp 020h		;cf51   ; columna negativa?
	jr c,mata_por_la_derecha		;cf53
	neg		;cf55   ; lo que se salta por la izquierda
	ld e,a			;cf57
	ld h,000h		;cf58
	ld a,004h		;cf5a   ; y lo que queda
	sub e			;cf5c
	ld b,a			;cf5d
	jr pinta_la_mata		;cf5e
mata_por_la_derecha:
	ld b,a			;cf60
	ld a,020h		;cf61
	sub b			;cf63
	cp 004h		;cf64   ; caben 4?
	jr c,ancho_de_mata		;cf66
	ld a,004h		;cf68
ancho_de_mata:
	ld b,a			;cf6a
pinta_la_mata:
	call sitio		;cf6b
	push hl			;cf6e
	ld a,(0880bh)		;cf6f   ; el paso fino elige el dibujo
	ld l,a			;cf72   ; cuatro casillas por paso
	ld h,000h		;cf73
	add hl,hl			;cf75
	add hl,hl			;cf76
	add hl,de			;cf77
	ld de,0e38eh		;cf78   ; ocho pasos de cuatro casillas
	add hl,de			;cf7b
	pop de			;cf7c
	call manda_a_vram		;cf7d
	ret			;cf80
siembra_hierba:		; Una mata nueva, a veces
	ld a,(08864h)		;cf81   ; pixeles hasta la proxima mata
	or a			;cf84
	jr z,mira_si_cabe_hierba		;cf85   ; toca?
	ld a,(08800h)		;cf87   ; pixeles que corre la pantalla en esta vuelta
	ld c,a			;cf8a
	ld a,(08864h)		;cf8b   ; pixeles hasta la proxima mata
	sub c			;cf8e
	jr nc,guarda_espera_hierba		;cf8f   ; todavia no
	ld a,000h		;cf91
guarda_espera_hierba:
	ld (08864h),a		;cf93   ; a cero: pixeles hasta la proxima mata
	ret			;cf96
mira_si_cabe_hierba:
	ld hl,(08806h)		;cf97   ; lo que falta para el obstaculo
	ld de,(08803h)		;cf9a   ; el metro de la carrera
	or a			;cf9e
	sbc hl,de		;cf9f
	ld de,00005h		;cfa1   ; menos de 5 metros: no, que no se pisen
	call compara		;cfa4
	ret c			;cfa7
	ld a,(08802h)		;cfa8   ; hay obstaculo a la vista
	or a			;cfab
	jr z,mete_mata		;cfac
	ld a,(08809h)		;cfae   ; y si hay uno en la pantalla
	cp 016h		;cfb1   ; que ya haya entrado bastante
	ret nc			;cfb3
mete_mata:
	ld a,(08865h)		;cfb4   ; matas de hierba
	cp 006h		;cfb7   ; seis como mucho
	ret nc			;cfb9
	call azar_0_a_10		;cfba   ; cinco veces de cada dieciseis, no
	cp 007h		;cfbd
	ret nc			;cfbf
	call azar_0_a_10		;cfc0   ; en una fila al azar, de la 3 a la 13
	add a,003h		;cfc3   ; de la 3 a la 13
	ld e,a			;cfc5
	ld a,(08865h)		;cfc6   ; matas de hierba
	ld l,a			;cfc9
	ld h,000h		;cfca
	add hl,hl			;cfcc   ; dos bytes por mata
	ld bc,08866h		;cfcd   ; las matas de hierba: fila y columna
	add hl,bc			;cfd0
	ld (hl),e			;cfd1
	inc hl			;cfd2
	ld (hl),01fh		;cfd3   ; columna 31
	ld hl,08865h		;cfd5   ; matas de hierba
	inc (hl)			;cfd8
	ld a,026h		;cfd9   ; y a esperar 38 pixeles
	ld (08864h),a		;cfdb   ; pixeles hasta la proxima mata
	ret			;cfde

; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; ----------------------------------------------------------------------
sonido:		; Los efectos y la musica, una vez por cuadro
	call efectos		;cfdf
	call musica		;cfe2
	ret			;cfe5
empieza_musica:		; HL: el texto de la melodia, con las voces separadas por comas
	xor a			;cfe6   ; corta los efectos
	ld (08d11h),a		;cfe7   ; a cero: efecto del canal A en marcha
	ld (08d1bh),a		;cfea   ; efecto del canal B en marcha
	ld (08d25h),a		;cfed   ; un tercer efecto que no existe
	call calla_psg		;cff0   ; calla el PSG
	call voces_nuevas		;cff3   ; y deja las tres voces como nuevas
	ld c,0feh		;cff6   ; voces apagadas: todas menos la primera
	ld (08d2fh),hl		;cff8   ; donde empieza la primera
	call busca_coma		;cffb   ; hay una coma?
	jr nc,voces_listas		;cffe
	inc hl			;d000
	ld (08d37h),hl		;d001   ; la voz B
	res 1,c		;d004   ; si: la segunda tambien suena
	call busca_coma		;d006
	jr nc,voces_listas		;d009
	inc hl			;d00b
	ld (08d3fh),hl		;d00c   ; la voz C
	res 2,c		;d00f   ; y la tercera
voces_listas:
	ld a,c			;d011
	ld (08d49h),a		;d012   ; voces acabadas
	ld e,a			;d015
	ld a,(08d72h)		;d016   ; mudo en la demostracion
	or e			;d019
	ld e,a			;d01a
	ld a,007h		;d01b   ; registro 7: que tonos y ruidos se abren
	call 00093h		;d01d   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;d020   ; a sonar
	ld (08d4ah),a		;d022   ; la musica esta sonando
	ret			;d025
musica:		; Un cuadro de las tres voces
	ld a,(08d53h)		;d026   ; musica permitida
	or a			;d029
	ret z			;d02a   ; no hay musica
	ld a,(08d4ah)		;d02b   ; la musica esta sonando
	or a			;d02e
	ret z			;d02f
	ld ix,08d2fh		;d030   ; la voz A
	xor a			;d034
	ld (08d47h),a		;d035   ; canal 0
	ld a,001h		;d038   ; su bit
	ld (08d48h),a		;d03a   ; su bit
	ld a,(08d49h)		;d03d   ; voces acabadas
	bit 0,a		;d040   ; suena?
	call z,voz		;d042
	ld ix,08d37h		;d045
	ld a,001h		;d049
	ld (08d47h),a		;d04b   ; la B
	ld a,002h		;d04e
	ld (08d48h),a		;d050   ; su bit
	ld a,(08d49h)		;d053   ; voces acabadas
	bit 1,a		;d056
	call z,voz		;d058
	ld ix,08d3fh		;d05b
	ld a,002h		;d05f
	ld (08d47h),a		;d061   ; la C
	ld a,004h		;d064
	ld (08d48h),a		;d066   ; su bit
	ld a,(08d49h)		;d069   ; voces acabadas
	bit 2,a		;d06c
	call z,voz		;d06e
	ld a,(08d49h)		;d071   ; voces acabadas
	ld e,a			;d074
	ld a,(08d72h)		;d075   ; mudo
	or e			;d078   ; mudo si toca
	ld e,a			;d079
	ld a,007h		;d07a   ; registro 7: que tonos y ruidos se abren
	call 00093h		;d07c   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(08d49h)		;d07f   ; voces acabadas
	cp 0ffh		;d082   ; han acabado las tres
	ret nz			;d084
	xor a			;d085
	ld (08d4ah),a		;d086   ; a cero: la musica esta sonando
	call psg_de_efectos		;d089
	ret			;d08c
voz:		; IX: su ficha. Cuando se acaba la nota, lee lo siguiente del texto
	ld l,(ix+002h)		;d08d   ; cuadros que le quedan a la nota
	ld h,(ix+003h)		;d090   ; los cuadros, byte alto
	dec hl			;d093   ; lo que le queda a la nota
	ld (ix+002h),l		;d094   ; cuadros que le quedan a la nota
	ld (ix+003h),h		;d097   ; los cuadros, byte alto
	ld a,h			;d09a
	or l			;d09b
	ret nz			;d09c   ; sigue
	ld e,(ix+000h)		;d09d   ; por donde va
	ld d,(ix+001h)		;d0a0   ; el texto
lee_lo_siguiente:
	ld a,(de)			;d0a3
	call nota_u_orden		;d0a4   ; una nota o una orden?
	jr nz,$+119		;d0a7   ; ni una cosa ni otra: a ver si es el final (0xD11E)
	inc de			;d0a9
	jr nc,orden		;d0aa   ; una orden
nota:
	ld a,(de)			;d0ac   ; un + o un - detras
	call sostenido		;d0ad
	ld a,(ix+004h)		;d0b0   ; la octava
	ld b,a			;d0b3
	add a,a			;d0b4   ; por 12
	add a,b			;d0b5
	add a,a			;d0b6
	add a,a			;d0b7
	add a,c			;d0b8   ; mas la nota
	add a,a			;d0b9
	ld c,a			;d0ba
	ld b,000h		;d0bb   ; BC
	ld hl,0d325h		;d0bd   ; los periodos de las 84 notas
	add hl,bc			;d0c0
	ld a,(ix+007h)		;d0c1   ; el volumen
	cp 010h		;d0c4   ; 16: con envolvente
	call z,dispara_envolvente		;d0c6   ; y entonces hay que volver a dispararla
	ld a,(08d47h)		;d0c9   ; el canal
	call pon_tono		;d0cc   ; el tono
	ld c,(ix+007h)		;d0cf   ; el volumen
pon_volumen:
	ld a,(08d47h)		;d0d2   ; el canal
	add a,008h		;d0d5
	call pon_registro		;d0d7   ; y el volumen
longitud:
	call numero_corto		;d0da   ; un numero detras: su longitud
	jr c,mira_puntillo		;d0dd
	ld c,(ix+005h)		;d0df   ; si no, la que diga la L
mira_puntillo:
	ld a,(de)			;d0e2   ; el caracter que sigue
	cp 02eh		;d0e3   ; un punto
	ld b,000h		;d0e5
	jr nz,calcula_duracion		;d0e7
	inc de			;d0e9
	ld b,c			;d0ea
calcula_duracion:
	ld a,c			;d0eb   ; longitud por 4
	add a,a			;d0ec
	add a,a			;d0ed
	sla b		;d0ee   ; con puntillo se le quita la mitad: la nota dura el doble, no una vez y media
	sub b			;d0f0
	ld (ix+000h),e		;d0f1   ; por donde va el texto
	ld (ix+001h),d		;d0f4   ; el texto, byte alto
	ld c,(ix+006h)		;d0f7   ; el tempo
	call duracion		;d0fa   ; 65280 entre longitud, por 4 y por el tempo
	ld (ix+002h),l		;d0fd   ; la cuenta nueva
	ld (ix+003h),h		;d100   ; los cuadros, byte alto
	ret			;d103
orden:
	ld hl,0d110h		;d104   ; las siete rutinas
	add hl,bc			;d107   ; lo que le quedaba a la busqueda es el numero de la orden
	add hl,bc			;d108
	push de			;d109
	ld e,(hl)			;d10a
	inc hl			;d10b
	ld d,(hl)			;d10c
	ex de,hl			;d10d
	pop de			;d10e
	jp (hl)			;d10f

; ----------------------------------------------------------------------
; DATOS ordenes_de_musica: Las rutinas de M, T, S, V, o, L y R
;   0xd110..0xd11e  (14 bytes)
DATA_ordenes_de_musica:
	defw 0d16bh,0d162h,0d14ah,0d159h,0d13eh,0d135h,0d131h	; d110

; ======================================================================
; CODIGO 0xd11e..0xd19d  (127 bytes)
; ======================================================================


fin_de_voz:		; Un 0 o una coma acaban la voz
	ld a,(de)			;d11e
	or a			;d11f
	jr z,apaga_voz		;d120
	cp 02ch		;d122
	ret nz			;d124   ; cualquier otra cosa: la voz no avanza y la nota se queda sonando
apaga_voz:
	ld a,(08d49h)		;d125   ; voces acabadas
	ld c,a			;d128
	ld a,(08d48h)		;d129   ; su bit
	or c			;d12c   ; se apunta como acabada
	ld (08d49h),a		;d12d   ; voces acabadas
	ret			;d130
orden_r:		; R: silencio
	ld c,000h		;d131   ; volumen 0, y la longitud como en una nota
	jr $-97		;d133
orden_l:		; L: longitud de las notas
	call numero_corto		;d135
	ld (ix+005h),c		;d138   ; la longitud
	jp lee_lo_siguiente		;d13b
orden_o:		; o: la octava
	ld a,(de)			;d13e
	call cifra		;d13f
	dec a			;d142   ; la 1 es la 0
	ld (ix+004h),a		;d143   ; la octava
	inc de			;d146
	jp lee_lo_siguiente		;d147
orden_s:		; S: la forma de la envolvente
	call numero_corto		;d14a
	ld a,00dh		;d14d   ; registro 13
	call pon_registro		;d14f
	ld (ix+007h),010h		;d152   ; desde aqui el volumen lo lleva la envolvente
	jp lee_lo_siguiente		;d156
orden_v:		; V: el volumen
	call numero_corto		;d159
	ld (ix+007h),c		;d15c   ; el volumen
	jp lee_lo_siguiente		;d15f
orden_t:		; T: el tempo
	call numero_largo		;d162
	ld (ix+006h),l		;d165   ; el tempo
	jp lee_lo_siguiente		;d168
orden_m:		; M: el periodo de la envolvente
	call numero_largo		;d16b
	ld a,00bh		;d16e   ; registros 11...
	ld c,l			;d170
	call pon_registro		;d171
	ld a,00ch		;d174   ; ...y 12
	ld c,h			;d176
	call pon_registro		;d177
	jp lee_lo_siguiente		;d17a
busca_coma:		; Acarreo si la hay antes del final
	ld a,(hl)			;d17d   ; hasta el 0 que acaba el texto
	or a			;d17e
	ret z			;d17f
	cp 02ch		;d180   ; una coma
	jr z,hay_coma		;d182
	inc hl			;d184
	jr busca_coma		;d185
hay_coma:
	scf			;d187
	ret			;d188
nota_u_orden:		; Cero si A esta en la lista: con acarreo, una nota; sin el, una orden. BC: cual
	ld hl,0d1a4h		;d189   ; las doce notas, de la B a la C
	ld bc,0000ch		;d18c
	cpir		;d18f   ; busca A en la lista
	scf			;d191
	ret z			;d192   ; encontrada
	ld hl,0d19dh		;d193   ; las siete ordenes
	ld bc,00007h		;d196
	or a			;d199
	cpir		;d19a
	ret			;d19c

; ----------------------------------------------------------------------
; DATOS letras_de_orden: R L o V S T M
;   0xd19d..0xd1a4  (7 bytes)
DATA_letras_de_orden:
	defb 052h,04ch,06fh,056h,053h,054h,04dh	; d19d

; ----------------------------------------------------------------------
; DATOS letras_de_nota: B a A g G f F E d D c C: las minusculas son los
;   bemoles
;   0xd1a4..0xd1b0  (12 bytes)
DATA_letras_de_nota:
	defb 042h,061h,041h,067h,047h,066h,046h,045h,064h,044h,063h,043h	; d1a4  BaAgGfFEdDcC

; ======================================================================
; CODIGO 0xd1b0..0xd1e2  (50 bytes)
; ======================================================================


sostenido:		; El + sube medio tono y el - lo baja
	cp 02bh		;d1b0
	jr z,mas_medio_tono		;d1b2   ; sostenido
	cp 02dh		;d1b4
	ret nz			;d1b6   ; ni + ni -
	dec c			;d1b7   ; medio tono menos
	inc de			;d1b8
	ret			;d1b9
mas_medio_tono:
	inc c			;d1ba   ; medio tono mas
	inc de			;d1bb
	ret			;d1bc
cifra:		; Acarreo si A es una cifra, y su valor
	cp 03ah		;d1bd   ; 0x3A es lo que va detras del 9
	ret nc			;d1bf
	sub 030h		;d1c0   ; de letra a numero
	ccf			;d1c2   ; menos de 0 tampoco vale
	ret			;d1c3
voces_nuevas:		; Las fichas de las tres voces: octava 4, longitud 4, tempo 100, volumen 12
	push hl			;d1c4
	ld de,08d2fh		;d1c5   ; las tres seguidas
	ld hl,0d1e2h		;d1c8   ; el molde
	ld bc,00008h		;d1cb
	ldir		;d1ce
	ld hl,0d1e2h		;d1d0   ; la segunda
	ld bc,00008h		;d1d3
	ldir		;d1d6
	ld hl,0d1e2h		;d1d8   ; y la tercera
	ld bc,00008h		;d1db
	ldir		;d1de
	pop hl			;d1e0
	ret			;d1e1

; ----------------------------------------------------------------------
; DATOS ficha_de_voz: Como empieza una voz: puntero, espera 1, octava 3 (la
;   cuarta), longitud 4, tempo 100, volumen 12
;   0xd1e2..0xd1ea  (8 bytes)
DATA_ficha_de_voz:
	defb 000h,000h,001h,000h,003h,004h,064h,00ch	; d1e2  ......d.

; ======================================================================
; CODIGO 0xd1ea..0xd325  (315 bytes)
; ======================================================================


duracion:		; HL = 65280 / (A x C), en cuadros
	call multiplica		;d1ea
	ex de,hl			;d1ed   ; el divisor
	ld hl,0ff00h		;d1ee   ; 65280
	call divide		;d1f1
	ret			;d1f4
multiplica:		; HL = A x C
	ld hl,00000h		;d1f5
	ld e,a			;d1f8
	ld d,000h		;d1f9
	ld b,008h		;d1fb
otro_bit:
	rrc c		;d1fd   ; bit a bit
	jr nc,no_suma		;d1ff
	add hl,de			;d201   ; suma el multiplicando
no_suma:
	ex de,hl			;d202
	add hl,hl			;d203   ; que se dobla en cada vuelta
	ex de,hl			;d204
	djnz otro_bit		;d205
	ret			;d207
divide:		; HL entre DE, a base de restas y desplazamientos
	ld a,d			;d208
	or e			;d209   ; entre cero no
	ret z			;d20a
	ex de,hl			;d20b
	ld b,001h		;d20c
alinea:
	bit 7,h		;d20e   ; alinea el divisor
	jr nz,empieza_division		;d210
	add hl,hl			;d212
	inc b			;d213
	jr alinea		;d214
empieza_division:
	ex de,hl			;d216
	exx			;d217
	ld hl,00000h		;d218
	exx			;d21b
otro_paso:
	push hl			;d21c
	exx			;d21d
	add hl,hl			;d21e
	exx			;d21f
	or a			;d220
	sbc hl,de		;d221   ; cabe?
	jr c,no_cabe		;d223   ; no cabe
	ex (sp),hl			;d225
	exx			;d226
	inc hl			;d227   ; un uno en el cociente
	exx			;d228
no_cabe:
	pop hl			;d229
	or a			;d22a
	rr d		;d22b   ; el divisor, a la mitad
	rr e		;d22d
	djnz otro_paso		;d22f
	exx			;d231
	ret			;d232
numero_corto:		; Un numero de una o dos cifras en C; acarreo si lo habia
	ld hl,08d4bh		;d233   ; las cifras leidas
	ld c,000h		;d236
	ld b,002h		;d238   ; dos cifras como mucho
otra_cifra_corta:
	ld a,(de)			;d23a   ; un caracter
	call cifra		;d23b   ; es una cifra?
	jr nc,junta_las_dos		;d23e
	ld (hl),a			;d240   ; guardada
	inc hl			;d241
	inc c			;d242   ; cuantas van
	inc de			;d243
	djnz otra_cifra_corta		;d244
junta_las_dos:
	ld a,c			;d246
	or a			;d247
	ret z			;d248   ; ninguna
	push de			;d249
	ld hl,08d4bh		;d24a   ; las cifras leidas
	cp 001h		;d24d   ; una sola?
	ld a,000h		;d24f
	jr z,guarda_corto		;d251
	ld c,(hl)			;d253
	ld d,00ah		;d254   ; la primera por 10
	inc c			;d256
suma_diez:
	dec c			;d257
	jr z,mas_la_segunda		;d258
	add a,d			;d25a
	jr suma_diez		;d25b
mas_la_segunda:
	inc hl			;d25d
guarda_corto:
	add a,(hl)			;d25e
	ld c,a			;d25f
	pop de			;d260
	scf			;d261
	ret			;d262
numero_largo:		; Un numero de hasta cinco cifras en HL
	ld hl,08d4bh		;d263   ; las cifras leidas
	ld c,000h		;d266
	ld b,005h		;d268
otra_cifra_larga:
	ld a,(de)			;d26a   ; un caracter
	call cifra		;d26b   ; es una cifra?
	jr nc,junta_las_cifras		;d26e
	ld (hl),a			;d270   ; guardada
	inc hl			;d271
	inc c			;d272   ; cuantas van
	inc de			;d273
	djnz otra_cifra_larga		;d274
junta_las_cifras:
	ld a,c			;d276
	or a			;d277
	ret z			;d278
	push de			;d279
	dec hl			;d27a   ; de derecha a izquierda: unidades
	ld e,(hl)			;d27b
	ld d,000h		;d27c
	ex de,hl			;d27e
	dec a			;d27f
	jr z,fin_del_numero		;d280   ; una sola cifra
	ld bc,0000ah		;d282   ; decenas
	call suma_cifra		;d285
	dec a			;d288
	jr z,fin_del_numero		;d289
	ld bc,00064h		;d28b   ; centenas
	call suma_cifra		;d28e
	dec a			;d291
	jr z,fin_del_numero		;d292
	ld bc,003e8h		;d294   ; millares
	call suma_cifra		;d297
	dec a			;d29a
	jr z,fin_del_numero		;d29b
	ld bc,02710h		;d29d   ; y decenas de millar
	call suma_cifra		;d2a0
fin_del_numero:
	pop de			;d2a3
	scf			;d2a4
	ret			;d2a5
suma_cifra:		; HL = HL + cifra x BC
	ex af,af'			;d2a6
	dec de			;d2a7   ; la cifra de antes
	ld a,(de)			;d2a8
	inc a			;d2a9
otra_vez_bc:
	dec a			;d2aa
	jr z,cifra_sumada		;d2ab
	add hl,bc			;d2ad   ; una vez mas
	jr otra_vez_bc		;d2ae
cifra_sumada:
	ex af,af'			;d2b0
	ret			;d2b1
pon_tono:		; Los dos registros del tono del canal A
	push de			;d2b2
	add a,a			;d2b3   ; dos registros por canal
	ld e,(hl)			;d2b4
	call 00093h		;d2b5   ; BIOS WRTPSG - Writes data to PSG-register | byte bajo
	inc a			;d2b8
	inc hl			;d2b9
	ld e,(hl)			;d2ba
	call 00093h		;d2bb   ; BIOS WRTPSG - Writes data to PSG-register | byte alto
	pop de			;d2be
	ret			;d2bf
pon_registro:		; C en el registro A del PSG
	push de			;d2c0
	ld e,c			;d2c1
	call 00093h		;d2c2   ; BIOS WRTPSG - Writes data to PSG-register
	pop de			;d2c5
	ret			;d2c6
dispara_envolvente:		; Vuelve a escribir la forma, que la hace empezar de nuevo
	push de			;d2c7
	ld a,00dh		;d2c8
	call 00096h		;d2ca   ; BIOS RDPSG - Reads value from PSG-register | la que hay puesta
	ld e,a			;d2cd
	ld a,00dh		;d2ce   ; registro 13: la forma de la envolvente
	call 00093h		;d2d0   ; BIOS WRTPSG - Writes data to PSG-register | la misma
	pop de			;d2d3
	ret			;d2d4
calla_psg:		; Todo apagado y los tres volumenes a 15
	ld a,007h		;d2d5   ; registro 7: ni tonos ni ruido
	ld e,0ffh		;d2d7
	call 00093h		;d2d9   ; BIOS WRTPSG - Writes data to PSG-register
	ld b,006h		;d2dc
tono_a_cero:
	ld e,000h		;d2de
	ld a,b			;d2e0
	dec a			;d2e1
	call 00093h		;d2e2   ; BIOS WRTPSG - Writes data to PSG-register
	djnz tono_a_cero		;d2e5
	ld e,00fh		;d2e7   ; volumen 15
	ld a,008h		;d2e9   ; registro 8: volumen de A
	call 00093h		;d2eb   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;d2ee   ; registro 9: volumen de B
	call 00093h		;d2f0   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ah		;d2f3   ; registro 10: volumen de C
	call 00093h		;d2f5   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;d2f8
psg_de_efectos:		; Lo mismo, y deja los tres tonos abiertos para los efectos
	ld a,007h		;d2f9   ; registro 7: que tonos y ruidos se abren
	ld e,0ffh		;d2fb
	call 00093h		;d2fd   ; BIOS WRTPSG - Writes data to PSG-register
	ld b,006h		;d300
tono_a_cero_2:
	ld e,000h		;d302
	ld a,b			;d304   ; los registros 0 a 5
	dec a			;d305
	call 00093h		;d306   ; BIOS WRTPSG - Writes data to PSG-register
	djnz tono_a_cero_2		;d309
	ld b,003h		;d30b
	ld a,008h		;d30d
volumen_a_15:
	ld e,00fh		;d30f
	push af			;d311
	call 00093h		;d312   ; BIOS WRTPSG - Writes data to PSG-register
	pop af			;d315
	inc a			;d316
	djnz volumen_a_15		;d317
	ld a,(08d72h)		;d319   ; mudo
	or 0b8h		;d31c   ; tonos si, ruido no
	ld e,a			;d31e
	ld a,007h		;d31f   ; registro 7: que tonos y ruidos se abren
	call 00093h		;d321   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;d324

; ----------------------------------------------------------------------
; DATOS periodos: Los periodos de las siete octavas, de C a B
;   0xd325..0xd3cd  (168 bytes)
DATA_periodos:
	defw 00d5ch,00c9ch,00be7h,00b3ch,00a9ah,00a02h,00972h,008eah,0086ah,007f1h,0077fh,00713h	; d325
	defw 006aeh,0064eh,005f3h,0059eh,0054dh,00501h,004b9h,00475h,00435h,003f8h,003bfh,00389h	; d33d
	defw 00357h,00327h,002f9h,002cfh,002a6h,00280h,0025ch,0023ah,0021ah,001fch,001dfh,001c4h	; d355
	defw 001abh,00193h,0017ch,00167h,00153h,00140h,0012eh,0011dh,0010dh,000feh,000efh,000e2h	; d36d
	defw 000d5h,000c9h,000beh,000b3h,000a9h,000a0h,00097h,0008eh,00086h,0007fh,00077h,00071h	; d385
	defw 0006ah,00064h,0005fh,00059h,00054h,00051h,0004bh,00047h,00043h,0003fh,0003bh,00038h	; d39d
	defw 00035h,00032h,0002fh,0002ch,0002ah,00028h,00025h,00023h,00021h,0001fh,0001dh,0001ch	; d3b5

; ======================================================================
; CODIGO 0xd3cd..0xd544  (375 bytes)
; ======================================================================


pide_efecto:		; El efecto A por el canal C (1 = A, 2 = B)
	ld l,a			;d3cd
	ld h,000h		;d3ce
	add hl,hl			;d3d0   ; dos bytes por efecto
	ld de,0d544h		;d3d1   ; la tabla de los 35 efectos
	add hl,de			;d3d4
	ld e,(hl)			;d3d5   ; donde empieza
	inc hl			;d3d6
	ld d,(hl)			;d3d7
	ex de,hl			;d3d8
	ld (08d55h),hl		;d3d9   ; el efecto pedido
	ld a,c			;d3dc   ; la interrupcion lo recogera
	ld (08d54h),a		;d3dd   ; canal del efecto pedido
	ret			;d3e0
efectos:		; Los dos canales de efectos
	ld a,(08d54h)		;d3e1   ; canal del efecto pedido
	or a			;d3e4
	call nz,recoge_efecto		;d3e5   ; hay uno pedido
	ld ix,08d11h		;d3e8   ; el canal A
	ld a,001h		;d3ec
	call un_efecto		;d3ee
	ld ix,08d1bh		;d3f1   ; y el B
	ld a,002h		;d3f5
	call un_efecto		;d3f7
	ret			;d3fa
recoge_efecto:
	cp 001h		;d3fb
	push af			;d3fd
	ld a,000h		;d3fe
	ld (08d54h),a		;d400   ; a cero: canal del efecto pedido
	pop af			;d403
	jr nz,efecto_en_b		;d404
	ld a,001h		;d406   ; en marcha, por el canal A
	ld (08d11h),a		;d408   ; efecto del canal A en marcha
	ld hl,(08d55h)		;d40b   ; el efecto pedido
	ld (08d12h),hl		;d40e   ; el efecto del canal A
	ld hl,00000h		;d411   ; sin esperar
	ld (08d14h),hl		;d414   ; a cero: el efecto del canal A
	ret			;d417
efecto_en_b:
	cp 002h		;d418
	ret nz			;d41a
	ld a,001h		;d41b
	ld (08d1bh),a		;d41d   ; efecto del canal B en marcha
	ld hl,(08d55h)		;d420   ; el efecto pedido
	ld (08d1ch),hl		;d423   ; el efecto del canal B
	ld hl,00000h		;d426
	ld (08d1eh),hl		;d429   ; a cero: el efecto del canal B
	ret			;d42c
un_efecto:		; IX: su ficha. A: el canal
	ex af,af'			;d42d
	ld a,(ix+000h)		;d42e   ; en marcha
	or a			;d431
	ret z			;d432   ; parado
	ld c,(ix+003h)		;d433   ; cuadros que le quedan al paso
	ld b,(ix+004h)		;d436   ; los cuadros, byte alto
	ld a,c			;d439
	or b			;d43a
	jr z,paso_de_efecto		;d43b   ; le toca el paso siguiente
	dec bc			;d43d   ; un cuadro menos
	ld (ix+003h),c		;d43e   ; cuadros que le quedan al paso
	ld (ix+004h),b		;d441   ; los cuadros, byte alto
	ret			;d444
paso_de_efecto:
	ld l,(ix+001h)		;d445   ; por donde va
	ld h,(ix+002h)		;d448   ; por donde va, byte alto
	ld a,(hl)			;d44b   ; 0: se acabo
	or a			;d44c
	jr nz,toca_paso		;d44d
	ld (ix+000h),000h		;d44f   ; en marcha
	ld (ix+003h),000h		;d453   ; cuadros que le quedan al paso
	ld (ix+004h),000h		;d457   ; los cuadros, byte alto
	ex af,af'			;d45b
	cp 001h		;d45c
	ld c,009h		;d45e   ; canal A: tono y ruido fuera
	jr z,cierra_canal		;d460
	ld c,012h		;d462   ; canal B
cierra_canal:
	ld a,007h		;d464
	call 00096h		;d466   ; BIOS RDPSG - Reads value from PSG-register | lo que hay en el registro 7
	or c			;d469   ; cierra los dos bits
	ld e,a			;d46a
	ld a,(08d72h)		;d46b   ; mudo
	or e			;d46e   ; y mudo en la demostracion
	ld e,a			;d46f
	ld a,007h		;d470   ; registro 7: que tonos y ruidos se abren
	call 00093h		;d472   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;d475
toca_paso:
	push af			;d476
	inc hl			;d477   ; el ruido
	ld e,(hl)			;d478
	ld a,006h		;d479   ; registro 6: el ruido
	call 00093h		;d47b   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;d47e
	ex af,af'			;d47f
	ld b,a			;d480
	ex af,af'			;d481
	ld a,b			;d482
	dec a			;d483   ; dos registros por canal
	add a,a			;d484
	ld b,a			;d485
	ld e,(hl)			;d486   ; el tono, byte bajo
	ld a,b			;d487
	call 00093h		;d488   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;d48b
	ld e,(hl)			;d48c   ; y el alto
	ld a,b			;d48d
	inc a			;d48e
	call 00093h		;d48f   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;d492
	ex af,af'			;d493
	ld c,a			;d494
	ex af,af'			;d495
	ld a,c			;d496
	cp 001h		;d497   ; el canal A no usa la envolvente...
	jr nz,envolvente_del_efecto		;d499
	inc hl			;d49b   ; ...y se salta sus bytes
	inc hl			;d49c
	jr duracion_del_efecto		;d49d
envolvente_del_efecto:
	ld e,(hl)			;d49f
	ld a,00bh		;d4a0   ; registro 11: envolvente, byte bajo
	call 00093h		;d4a2   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;d4a5
	ld e,(hl)			;d4a6
	ld a,00ch		;d4a7   ; registro 12: envolvente, byte alto
	call 00093h		;d4a9   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;d4ac
duracion_del_efecto:
	ld a,(hl)			;d4ad   ; cuantos cuadros dura
	ld (ix+003h),a		;d4ae   ; cuadros que le quedan al paso
	inc hl			;d4b1
	ld a,(hl)			;d4b2
	ld (ix+004h),a		;d4b3   ; los cuadros, byte alto
	inc hl			;d4b6
	ex af,af'			;d4b7
	cp 001h		;d4b8
	jr nz,lo_mismo_en_b		;d4ba
	ld a,007h		;d4bc
	call 00096h		;d4be   ; BIOS RDPSG - Reads value from PSG-register
	and 0f6h		;d4c1   ; abre tono y ruido del canal A
	ld e,a			;d4c3
	pop af			;d4c4
	bit 1,a		;d4c5   ; bit 1: lleva ruido
	ld d,000h		;d4c7
	jr nz,tono_del_efecto		;d4c9
	ld d,008h		;d4cb   ; no: se cierra
tono_del_efecto:
	and 001h		;d4cd   ; bit 0: lleva tono; en el PSG va al reves
	rra			;d4cf
	ccf			;d4d0
	rla			;d4d1
	or d			;d4d2
	or e			;d4d3
	ld e,a			;d4d4
	ld a,(08d72h)		;d4d5   ; mudo
	or e			;d4d8
	ld e,a			;d4d9
	ld a,007h		;d4da   ; registro 7: que tonos y ruidos se abren
	call 00093h		;d4dc   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;d4df   ; el ultimo byte, la forma, solo la usa el canal B
	ld (ix+001h),l		;d4e0   ; por donde va
	ld (ix+002h),h		;d4e3   ; por donde va, byte alto
	ret			;d4e6
lo_mismo_en_b:
	ld a,007h		;d4e7
	call 00096h		;d4e9   ; BIOS RDPSG - Reads value from PSG-register
	and 0edh		;d4ec   ; abre tono y ruido del canal B
	ld e,a			;d4ee
	pop af			;d4ef
	bit 1,a		;d4f0
	ld d,000h		;d4f2
	jr nz,tono_del_efecto_b		;d4f4
	ld d,010h		;d4f6
tono_del_efecto_b:
	and 001h		;d4f8
	rra			;d4fa
	ccf			;d4fb
	rla			;d4fc
	rlca			;d4fd
	or d			;d4fe
	or e			;d4ff
	ld e,a			;d500
	ld a,(08d72h)		;d501   ; mudo
	or e			;d504
	ld e,a			;d505
	ld a,007h		;d506   ; registro 7: que tonos y ruidos se abren
	call 00093h		;d508   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,(hl)			;d50b   ; la forma de la envolvente
	ld a,00dh		;d50c   ; registro 13: la forma de la envolvente
	call 00093h		;d50e   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;d511
	ld (ix+001h),l		;d512   ; por donde va
	ld (ix+002h),h		;d515   ; por donde va, byte alto
	ret			;d518
psg_de_carrera:		; El canal A a todo volumen y el B con envolvente
	ld a,007h		;d519   ; registro 7: que tonos y ruidos se abren
	ld e,0ffh		;d51b   ; todo cerrado
	call 00093h		;d51d   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00bh		;d520   ; registro 11: envolvente, byte bajo
	ld e,001h		;d522   ; envolvente de un cuadro
	call 00093h		;d524   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ch		;d527   ; registro 12: envolvente, byte alto
	ld e,000h		;d529
	call 00093h		;d52b   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00dh		;d52e   ; registro 13: la forma de la envolvente
	ld e,000h		;d530   ; forma 0
	call 00093h		;d532   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;d535   ; registro 8: volumen de A
	ld e,00fh		;d537   ; A al maximo
	call 00093h		;d539   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,009h		;d53c   ; registro 9: volumen de B
	ld e,010h		;d53e   ; B con envolvente
	call 00093h		;d540   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;d543

; ----------------------------------------------------------------------
; DATOS tabla_de_efectos: Donde empieza cada uno de los 35 efectos
;   0xd544..0xd58a  (70 bytes)
DATA_tabla_de_efectos:
	defw 0d58ah,0d594h,0d5b9h,0d5c3h,0d5cdh	; d544
	defw 0d5d7h,0d5e1h,0d5ebh,0d5f5h,0d5ffh	; d54e
	defw 0d609h,0d613h,0d61dh,0d627h,0d631h	; d558
	defw 0d63bh,0d645h,0d64fh,0d659h,0d663h	; d562
	defw 0d66dh,0d677h,0d681h,0d68bh,0d695h	; d56c
	defw 0d69fh,0d6b2h,0d6bch,0d6c6h,0d6d0h	; d576
	defw 0d6e3h,0d6f6h,0d724h,0d752h,0d7adh	; d580

; ----------------------------------------------------------------------
; DATOS efectos_de_sonido: Cada paso son 9 bytes: tono y ruido, ruido, tono
;   (2), envolvente (2), cuadros (2) y forma. Un 0 acaba el efecto
;   0xd58a..0xd7d2  (584 bytes)
DATA_efectos_de_sonido:
	defb 003h,00ah,000h,006h,000h,005h,001h,000h,000h	; d58a  .........
	defb 000h,002h,00ah,000h,006h,050h,001h,006h,000h	; d593  .....P...
	defb 00ah,002h,00dh,014h,001h,050h,001h,006h,000h	; d59c  .....P...
	defb 00ah,002h,012h,028h,001h,050h,001h,006h,000h	; d5a5  ...(.P...
	defb 00ah,001h,000h,000h,000h,001h,000h,001h,000h	; d5ae  .........
	defb 000h,000h,001h,01fh,0a0h,000h,001h,000h,006h	; d5b7  .........
	defb 000h,00bh,000h,001h,01fh,0b4h,000h,001h,000h	; d5c0  .........
	defb 006h,000h,00bh,000h,001h,01fh,0c8h,000h,001h	; d5c9  .........
	defb 000h,006h,000h,00bh,000h,001h,01fh,0dch,000h	; d5d2  .........
	defb 001h,000h,006h,000h,00bh,000h,001h,01fh,0f0h	; d5db  .........
	defb 000h,001h,000h,006h,000h,00bh,000h,001h,01fh	; d5e4  .........
	defb 004h,001h,001h,000h,006h,000h,00bh,000h,001h	; d5ed  .........
	defb 01fh,018h,001h,001h,000h,006h,000h,00bh,000h	; d5f6  .........
	defb 001h,01fh,02ch,001h,001h,000h,006h,000h,00bh	; d5ff  ..,......
	defb 000h,001h,01fh,040h,001h,001h,000h,006h,000h	; d608  ...@.....
	defb 00bh,000h,001h,01fh,054h,001h,001h,000h,006h	; d611  ....T....
	defb 000h,00bh,000h,001h,01fh,068h,001h,001h,000h	; d61a  .....h...
	defb 006h,000h,00bh,000h,001h,01fh,07ch,001h,001h	; d623  ......|..
	defb 000h,006h,000h,00bh,000h,001h,01fh,090h,001h	; d62c  .........
	defb 001h,000h,006h,000h,00bh,000h,001h,01fh,0a4h	; d635  .........
	defb 001h,001h,000h,006h,000h,00bh,000h,001h,01fh	; d63e  .........
	defb 0b8h,001h,001h,000h,006h,000h,00bh,000h,001h	; d647  .........
	defb 01fh,0cch,001h,001h,000h,006h,000h,00bh,000h	; d650  .........
	defb 001h,01fh,0e0h,001h,001h,000h,006h,000h,00bh	; d659  .........
	defb 000h,001h,01fh,0f4h,001h,001h,000h,006h,000h	; d662  .........
	defb 00bh,000h,001h,01fh,008h,002h,001h,000h,006h	; d66b  .........
	defb 000h,00bh,000h,001h,01fh,01ch,002h,001h,000h	; d674  .........
	defb 006h,000h,00bh,000h,001h,01fh,030h,002h,001h	; d67d  ......0..
	defb 000h,006h,000h,00bh,000h,001h,01fh,044h,002h	; d686  .......D.
	defb 001h,000h,006h,000h,00bh,000h,001h,01fh,058h	; d68f  ........X
	defb 002h,001h,000h,006h,000h,00bh,000h,003h,015h	; d698  .........
	defb 080h,003h,001h,008h,007h,000h,000h,003h,010h	; d6a1  .........
	defb 050h,003h,001h,008h,008h,000h,000h,000h,001h	; d6aa  P........
	defb 015h,08ch,001h,001h,000h,004h,000h,00bh,000h	; d6b3  .........
	defb 001h,015h,06eh,001h,001h,000h,004h,000h,00bh	; d6bc  ..n......
	defb 000h,001h,015h,05ah,001h,001h,000h,004h,000h	; d6c5  ...Z.....
	defb 00bh,000h,002h,015h,08ch,001h,001h,008h,002h	; d6ce  .........
	defb 000h,000h,002h,00eh,06eh,001h,001h,008h,00ch	; d6d7  ....n....
	defb 000h,000h,000h,002h,001h,08ch,001h,001h,008h	; d6e0  .........
	defb 002h,000h,000h,002h,005h,06eh,001h,001h,00ch	; d6e9  .....n...
	defb 012h,000h,000h,000h,001h,001h,014h,001h,001h	; d6f2  .........
	defb 008h,004h,000h,000h,001h,001h,050h,001h,001h	; d6fb  ......P..
	defb 008h,004h,000h,000h,001h,001h,06eh,001h,001h	; d704  ......n..
	defb 008h,004h,000h,000h,001h,001h,03ch,001h,001h	; d70d  ......<..
	defb 008h,004h,000h,000h,001h,005h,0e6h,000h,001h	; d716  .........
	defb 014h,012h,000h,000h,000h,001h,001h,032h,001h	; d71f  .......2.
	defb 001h,000h,005h,000h,00bh,001h,001h,050h,001h	; d728  .......P.
	defb 001h,000h,005h,000h,00bh,001h,001h,06eh,001h	; d731  .......n.
	defb 001h,000h,005h,000h,00bh,001h,001h,0c8h,000h	; d73a  .........
	defb 0c8h,001h,018h,000h,008h,001h,000h,000h,000h	; d743  .........
	defb 001h,000h,001h,000h,000h,000h,001h,000h,01eh	; d74c  .........
	defb 001h,064h,00dh,004h,000h,000h,001h,000h,032h	; d755  .d......2
	defb 001h,064h,00dh,004h,000h,000h,001h,000h,05ah	; d75e  .d......Z
	defb 001h,064h,00dh,004h,000h,000h,001h,000h,08ch	; d767  .d.......
	defb 001h,064h,00dh,004h,000h,000h,001h,000h,05ah	; d770  .d......Z
	defb 001h,064h,00dh,004h,000h,000h,001h,000h,032h	; d779  .d......2
	defb 001h,064h,00dh,004h,000h,000h,001h,000h,01eh	; d782  .d.......
	defb 001h,064h,00dh,004h,000h,000h,001h,000h,000h	; d78b  .d.......
	defb 001h,064h,00dh,004h,000h,000h,001h,000h,0b4h	; d794  .d.......
	defb 000h,0c8h,001h,014h,000h,008h,001h,000h,000h	; d79d  .........
	defb 000h,001h,000h,001h,000h,000h,000h,001h,000h	; d7a6  .........
	defb 078h,003h,064h,00ah,003h,000h,000h,001h,000h	; d7af  x.d......
	defb 064h,003h,064h,00ah,003h,000h,000h,001h,000h	; d7b8  d.d......
	defb 05ah,003h,064h,00ah,003h,000h,000h,001h,000h	; d7c1  Z.d......
	defb 050h,003h,064h,00dh,005h,000h,000h,000h	; d7ca  P.d.....

; ----------------------------------------------------------------------
; DATOS musica_salida: La llamada de la salida: una voz
;   0xd7d2..0xd82f  (93 bytes)
DATA_musica_salida:
	defb 054h,032h,031h,030h,053h,031h,033h,04dh,033h,030h,030h,06fh,033h,047h,038h,06fh,034h,043h,038h,045h,038h,06fh,034h,047h,034h,047h,031h,036h,047h,038h,02eh,045h	; d7d2  T210S13M300o3G8o4C8E8o4G4G16G8.E
	defb 034h,045h,031h,036h,045h,038h,02eh,043h,038h,045h,038h,043h,038h,06fh,033h,047h,034h,02eh,06fh,033h,047h,038h,06fh,034h,043h,038h,045h,038h,06fh,034h,047h,034h	; d7f2  4E16E8.C8E8C8o3G4.o3G8o4C8E8o4G4
	defb 047h,031h,036h,047h,038h,02eh,045h,034h,045h,031h,036h,045h,038h,02eh,06fh,033h,047h,034h,047h,031h,036h,047h,038h,02eh,06fh,034h,043h,032h,000h	; d812  G16G8.E4E16E8.o3G4G16G8.o4C2.

; ----------------------------------------------------------------------
; DATOS musica_llegada: La de la llegada: dos voces separadas por una coma
;   0xd82f..0xd8a4  (117 bytes)
DATA_musica_llegada:
	defb 054h,032h,030h,030h,056h,031h,035h,06fh,034h,04ch,034h,047h,032h,045h,034h,045h,038h,046h,038h,047h,032h,043h,032h,04ch,038h,044h,045h,046h,047h,046h,034h,045h	; d82f  T200V15o4L4G2E4E8F8G2C2L8DEFGF4E
	defb 034h,044h,031h,045h,046h,047h,041h,047h,035h,052h,036h,032h,047h,034h,06fh,035h,043h,032h,06fh,034h,047h,032h,04ch,034h,046h,045h,044h,034h,044h,038h,043h,031h	; d84f  4D1EFGAG5R62G4o5C2o4G2L4FED4D8C1
	defb 030h,052h,036h,032h,043h,031h,02ch,054h,032h,030h,030h,056h,031h,034h,06fh,033h,045h,032h,043h,032h,045h,032h,047h,032h,046h,032h,045h,032h,04ch,038h,047h,046h	; d86f  0R62C1,T200V14o3E2C2E2G2F2E2L8GF
	defb 047h,041h,047h,046h,045h,044h,047h,032h,045h,032h,043h,032h,045h,032h,043h,032h,047h,032h,045h,031h,000h	; d88f  GAGFEDG2E2C2E2C2G2E1.

; ----------------------------------------------------------------------
; DATOS musica_eleccion: La de elegir la calle: dos voces
;   0xd8a4..0xd8df  (59 bytes)
DATA_musica_eleccion:
	defb 054h,031h,038h,034h,053h,030h,04dh,031h,030h,030h,030h,030h,04ch,038h,06fh,034h,044h,043h,045h,046h,047h,034h,042h,034h,06fh,035h,043h,031h,02ch,054h,031h,038h	; d8a4  T184S0M10000L8o4DCEFG4B4o5C1,T18
	defb 034h,053h,030h,04dh,031h,030h,030h,030h,030h,06fh,033h,04ch,038h,046h,045h,043h,044h,043h,044h,043h,044h,043h,046h,045h,043h,032h,000h	; d8c4  4S0M10000o3L8FECDCDCDCFEC2.

; ----------------------------------------------------------------------
; DATOS musica_buena_suerte: La de despues de elegir: dos voces
;   0xd8df..0xd918  (57 bytes)
DATA_musica_buena_suerte:
	defb 054h,031h,038h,034h,053h,030h,04dh,031h,030h,030h,030h,030h,04ch,038h,06fh,034h,044h,041h,047h,046h,045h,044h,043h,044h,043h,031h,02ch,054h,031h,038h,034h,053h	; d8df  T184S0M10000L8o4DAGFEDCDC1,T184S
	defb 030h,04dh,031h,030h,030h,030h,030h,06fh,033h,04ch,038h,047h,047h,045h,045h,046h,046h,043h,043h,043h,043h,043h,043h,032h,000h	; d8ff  0M10000o3L8GGEEFFCCCCCC2.

; ----------------------------------------------------------------------
; DATOS musica_final: La de GAME OVER: dos voces
;   0xd918..0xd958  (64 bytes)
DATA_musica_final:
	defb 054h,031h,038h,034h,053h,030h,04dh,031h,030h,030h,030h,030h,06fh,034h,04ch,038h,044h,043h,044h,046h,045h,046h,045h,044h,04ch,031h,036h,045h,046h,045h,046h,045h	; d918  T184S0M10000o4L8DCDFEFEDL16EFEFE
	defb 046h,045h,046h,045h,032h,02ch,054h,031h,038h,034h,053h,030h,04dh,031h,030h,030h,030h,030h,06fh,033h,04ch,034h,047h,044h,045h,046h,045h,045h,02bh,045h,032h,000h	; d938  FEFE2,T184S0M10000o3L4GDEFEE+E2.

; ======================================================================
; CODIGO 0xd958..0xdee6  (1422 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ELEGIR LA CALLE =====
; ----------------------------------------------------------------------
elige_calle:		; La calle da vueltas del 1 al 8 hasta que se pulsa
	call borra_pantalla		;d958
	call letras_de_eleccion		;d95b
	ld h,009h		;d95e   ; columna 9
	ld l,003h		;d960   ; fila 3
	ld a,000h		;d962   ; "GRAND NATIONAL"
	ld b,00eh		;d964
	call pinta_seguidos		;d966
	ld h,003h		;d969   ; columna 3
	ld l,005h		;d96b   ; fila 5
	ld a,091h		;d96d   ; "OBSTACLE 30"
	ld b,00bh		;d96f
	call pinta_seguidos		;d971
	ld h,00fh		;d974   ; columna 15
	ld l,005h		;d976   ; fila 5
	ld a,018h		;d978   ; "DISTANCE 7220m"
	ld b,00eh		;d97a
	call pinta_seguidos		;d97c
	ld a,001h		;d97f
	ld (08d53h),a		;d981   ; musica permitida
	ld hl,0d8a4h		;d984   ; la musica
	call empieza_musica		;d987
espera_musica:
	ld a,(08d4ah)		;d98a   ; la musica esta sonando
	or a			;d98d
	jr nz,espera_musica		;d98e
	ld hl,00000h		;d990
	ld (08938h),hl		;d993   ; a cero: la cuenta de cuadros
espera_letreros:
	ld hl,(08938h)		;d996   ; la cuenta de cuadros
	ld de,00028h		;d999   ; 40 cuadros
	call compara		;d99c
	jr c,espera_letreros		;d99f
	call psg_de_carrera		;d9a1
	ld h,006h		;d9a4   ; columna 6
	ld l,009h		;d9a6   ; fila 9
	ld a,026h		;d9a8   ; "SELECT YOUR POSITION"
	ld b,014h		;d9aa
	call pinta_seguidos		;d9ac
	ld h,00dh		;d9af   ; columna 13
	ld l,00bh		;d9b1   ; fila 11
	ld a,082h		;d9b3   ; "#   #"
	ld b,005h		;d9b5
	call pinta_seguidos		;d9b7
	ld h,00dh		;d9ba   ; columna 13
	ld l,00ch		;d9bc   ; fila 12
	ld a,087h		;d9be   ; "#   #"
	ld b,005h		;d9c0
	call pinta_seguidos		;d9c2
	ld h,00dh		;d9c5   ; columna 13
	ld l,00dh		;d9c7   ; fila 13
	ld a,087h		;d9c9   ; "#   #"
	ld b,005h		;d9cb
	call pinta_seguidos		;d9cd
	ld h,00dh		;d9d0   ; columna 13
	ld l,00eh		;d9d2   ; fila 14
	ld a,08ch		;d9d4   ; "#   #"
	ld b,005h		;d9d6
	call pinta_seguidos		;d9d8
	ld a,005h		;d9db   ; empieza por la 5
	ld (08c87h),a		;d9dd   ; la calle del jugador
	ld h,00fh		;d9e0
	ld l,00ch		;d9e2
	call cifra_de_calle		;d9e4
	ld h,008h		;d9e7   ; columna 8
	ld l,010h		;d9e9   ; fila 16
	ld a,03ah		;d9eb   ; "PUSH SPACE KEY !!"
	ld b,011h		;d9ed
	call pinta_seguidos		;d9ef
	ld de,0006bh		;d9f2   ; 107 vueltas como mucho: si no se pulsa, sale sola
	ld c,001h		;d9f5
	ld b,000h		;d9f7
	ld a,001h		;d9f9   ; el sonido 0x01: el roce
	ld (08933h),a		;d9fb   ; el boton cuenta como apretado: hay que soltarlo antes
	ld hl,00000h		;d9fe
	ld (08938h),hl		;da01   ; a cero: la cuenta de cuadros
otra_calle_mas:
	push de			;da04
	push bc			;da05
	ld a,b			;da06
	add a,01ah		;da07   ; tres notas que van girando
	ld c,002h		;da09   ; canal B
	call pide_efecto		;da0b
	call boton_nuevo		;da0e   ; pulsado?
	pop bc			;da11
	pop de			;da12
	or a			;da13
	jr nz,calle_elegida		;da14
	ld a,(08c87h)		;da16   ; la calle del jugador
	inc a			;da19   ; la calle siguiente
	cp 009h		;da1a   ; del 8 se pasa al 1
	jr c,pinta_la_calle		;da1c
	ld a,001h		;da1e
pinta_la_calle:
	ld (08c87h),a		;da20   ; la calle del jugador
	push bc			;da23
	push de			;da24
	ld h,00fh		;da25
	ld l,00ch		;da27
	call cifra_de_calle		;da29
	pop de			;da2c
	pop bc			;da2d
	dec de			;da2e
	ld a,d			;da2f
	or e			;da30   ; se acabaron las vueltas
	jr z,calle_elegida		;da31
	push bc			;da33
	push de			;da34
	ld hl,(08938h)		;da35   ; la cuenta de cuadros
	ld de,0000ah		;da38   ; cada 10 cuadros
	call compara		;da3b
	pop de			;da3e
	pop bc			;da3f
	jr c,pinta_push		;da40
	ld a,c			;da42
	xor 001h		;da43   ; cambia el letrero
	ld c,a			;da45
	ld hl,00000h		;da46
	ld (08938h),hl		;da49   ; a cero: la cuenta de cuadros
pinta_push:
	push bc			;da4c
	push de			;da4d
	ld a,c			;da4e
	or a			;da4f
	ld a,03ah		;da50
	jr z,pon_push		;da52   ; con letras de color...
	ld a,04bh		;da54   ; ...o en negro
pon_push:
	ld h,008h		;da56   ; columna 8
	ld l,010h		;da58   ; fila 16
	ld b,011h		;da5a
	call pinta_seguidos		;da5c
	pop de			;da5f
	pop bc			;da60
	ld a,b			;da61
	inc a			;da62
	cp 003h		;da63   ; la nota siguiente
	jr c,guarda_nota		;da65
	ld a,000h		;da67
guarda_nota:
	ld b,a			;da69
	ld hl,00000h		;da6a
	ld (08d58h),hl		;da6d   ; a cero: la otra cuenta de cuadros
	push de			;da70
espera_3:
	ld hl,(08d58h)		;da71   ; la otra cuenta de cuadros
	ld de,00003h		;da74   ; 3 cuadros por calle
	call compara		;da77
	jr c,espera_3		;da7a
	pop de			;da7c
	jp otra_calle_mas		;da7d
calle_elegida:
	ld h,008h		;da80   ; columna 8
	ld l,010h		;da82   ; fila 16
	ld a,03ah		;da84   ; "PUSH SPACE KEY !!"
	ld b,011h		;da86
	call pinta_seguidos		;da88
	ld h,005h		;da8b   ; columna 5
	ld l,013h		;da8d   ; fila 19
	ld a,05ch		;da8f   ; "I WISH YOU GOOD LUCK !"
	ld b,016h		;da91
	call pinta_seguidos		;da93
	ld hl,00000h		;da96
	ld (08938h),hl		;da99   ; a cero: la cuenta de cuadros
espera_despedida:
	ld hl,(08938h)		;da9c   ; la cuenta de cuadros
	ld de,00028h		;da9f   ; 40 cuadros
	call compara		;daa2
	jr c,espera_despedida		;daa5
	ld a,001h		;daa7
	ld (08d53h),a		;daa9   ; musica permitida
	ld hl,0d8dfh		;daac   ; la musica
	call empieza_musica		;daaf
espera_musica_2:
	ld a,(08d4ah)		;dab2   ; la musica esta sonando
	or a			;dab5
	jr nz,espera_musica_2		;dab6
	xor a			;dab8
	ld (08d53h),a		;dab9   ; a cero: musica permitida
	ret			;dabc

; ----------------------------------------------------------------------
; ===== LOS PREMIOS =====
; ----------------------------------------------------------------------
premios:		; Pasada la meta: YOU ARE CHAMPIONS, el puesto, el tiempo y la suma
	call esconde_sprites		;dabd
	ld hl,00000h		;dac0
	ld (08938h),hl		;dac3   ; a cero: la cuenta de cuadros
espera_80:
	ld hl,(08938h)		;dac6   ; la cuenta de cuadros
	ld de,00050h		;dac9   ; 80 cuadros
	call compara		;dacc
	jr c,espera_80		;dacf
	ld a,001h		;dad1
	ld (08d53h),a		;dad3   ; musica permitida
	ld hl,0d82fh		;dad6   ; la musica de la llegada
	call empieza_musica		;dad9
	ld c,000h		;dadc
parpadea_enhorabuena:		; CONGRATULATIONS mientras suena la musica
	ld a,c			;dade
	xor 001h		;dadf
	ld c,a			;dae1
	push bc			;dae2
	or a			;dae3
	jr z,apaga_enhorabuena		;dae4
	ld h,007h		;dae6   ; columna 7
	ld l,008h		;dae8   ; fila 8
	ld a,041h		;daea   ; "CONGRATULATIONS !!"
	ld b,012h		;daec
	call pinta_seguidos		;daee
	jr espera_enhorabuena		;daf1
apaga_enhorabuena:
	ld h,007h		;daf3   ; columna 7
	ld l,008h		;daf5   ; fila 8
	ld b,012h		;daf7
	call borra_letrero		;daf9
espera_enhorabuena:
	ld hl,00000h		;dafc
	ld (08938h),hl		;daff   ; a cero: la cuenta de cuadros
espera_10:
	ld a,(08d4ah)		;db02   ; la musica esta sonando
	or a			;db05
	jr z,suma_los_premios		;db06
	ld hl,(08938h)		;db08   ; la cuenta de cuadros
	ld de,0000ah		;db0b   ; 10 cuadros
	call compara		;db0e
	jr c,espera_10		;db11
	pop bc			;db13
	jr parpadea_enhorabuena		;db14
suma_los_premios:
	ld hl,0d82fh		;db16   ; la misma musica otra vez
	call empieza_musica		;db19
	ld h,007h		;db1c   ; columna 7
	ld l,008h		;db1e   ; fila 8
	ld b,012h		;db20
	call borra_letrero		;db22
	ld h,006h		;db25   ; columna 6
	ld l,004h		;db27   ; fila 4
	ld a,02dh		;db29   ; "YOU ARE CHAMPIONS !!"
	ld b,014h		;db2b
	call pinta_seguidos		;db2d
	pop bc			;db30
	ld c,001h		;db31
	ld hl,00000h		;db33
	ld (08938h),hl		;db36   ; a cero: la cuenta de cuadros
	push bc			;db39
	ld h,00ah		;db3a   ; columna 10
	ld l,006h		;db3c   ; fila 6
	ld a,053h		;db3e   ; "-- BONUS --"
	ld b,00bh		;db40
	call pinta_seguidos		;db42
	pop bc			;db45
espera_puesto:
	call parpadea_campeones		;db46
	ld hl,(08938h)		;db49   ; la cuenta de cuadros
	ld de,00050h		;db4c   ; 80 cuadros
	call compara		;db4f
	jr c,espera_puesto		;db52
	push bc			;db54
	ld h,008h		;db55   ; columna 8
	ld l,008h		;db57   ; fila 8
	ld a,05eh		;db59   ; "RANK"
	ld b,004h		;db5b
	call pinta_seguidos		;db5d
	ld a,(0887dh)		;db60   ; el puesto
	dec a			;db63
	add a,a			;db64
	ld e,a			;db65
	ld d,000h		;db66   ; dos bytes por puesto
	ld hl,0e9bfh		;db68   ; cuarenta premios, uno por puesto
	add hl,de			;db6b
	ld e,(hl)			;db6c
	inc hl			;db6d
	ld d,(hl)			;db6e
	ld (08d64h),de		;db6f   ; se guarda
	ld h,012h		;db73
	ld l,008h		;db75
	call pinta_premio		;db77
	pop bc			;db7a
espera_tiempo:
	call parpadea_campeones		;db7b
	ld hl,(08938h)		;db7e   ; la cuenta de cuadros
	ld de,000a0h		;db81   ; 160 cuadros
	call compara		;db84
	jr c,espera_tiempo		;db87
	push bc			;db89
	ld h,008h		;db8a   ; columna 8
	ld l,00ah		;db8c   ; fila 10
	ld a,062h		;db8e   ; "TIME"
	ld b,004h		;db90
	call pinta_seguidos		;db92
	ld hl,(08d60h)		;db95   ; los segundos
	add hl,hl			;db98   ; por 10
	ld d,h			;db99   ; por 10
	ld e,l			;db9a
	add hl,hl			;db9b
	add hl,hl			;db9c
	add hl,de			;db9d
	ld a,(08d62h)		;db9e   ; mas las decimas
	ld e,a			;dba1
	ld d,000h		;dba2
	add hl,de			;dba4
	ex de,hl			;dba5
	ld hl,001f4h		;dba6   ; 500
	add hl,hl			;dba9   ; por 10: las decimas que hay en 500 segundos
	ld c,l			;dbaa
	ld b,h			;dbab
	add hl,hl			;dbac
	add hl,hl			;dbad
	add hl,bc			;dbae
	or a			;dbaf
	sbc hl,de		;dbb0   ; menos las gastadas: un punto por decima (diez en pantalla)
	ex de,hl			;dbb2
	ld hl,00000h		;dbb3
a_bcd:
	ld a,d			;dbb6   ; de binario a BCD, contando de uno en uno
	or e			;dbb7
	jr z,pinta_premio_de_tiempo		;dbb8
	dec de			;dbba   ; una menos
	ld a,l			;dbbb
	add a,001h		;dbbc   ; una mas en BCD
	daa			;dbbe
	ld l,a			;dbbf
	ld a,h			;dbc0
	adc a,000h		;dbc1
	daa			;dbc3
	ld h,a			;dbc4
	jr a_bcd		;dbc5
pinta_premio_de_tiempo:
	ld (08d66h),hl		;dbc7   ; premio del tiempo
	ex de,hl			;dbca
	ld h,012h		;dbcb
	ld l,00ah		;dbcd
	call pinta_premio		;dbcf
	pop bc			;dbd2
espera_total:
	call parpadea_campeones		;dbd3
	ld hl,(08938h)		;dbd6   ; la cuenta de cuadros
	ld de,000f0h		;dbd9   ; 240 cuadros
	call compara		;dbdc
	jr c,espera_total		;dbdf
	push bc			;dbe1
	ld h,008h		;dbe2   ; columna 8
	ld l,00ch		;dbe4   ; fila 12
	ld a,066h		;dbe6   ; "TOTAL"
	ld b,005h		;dbe8
	call pinta_seguidos		;dbea
	ld hl,(08d64h)		;dbed   ; premio del puesto
	ld de,(08d66h)		;dbf0   ; la suma, en BCD
	ld a,l			;dbf4   ; decenas y unidades
	add a,e			;dbf5
	daa			;dbf6
	ld l,a			;dbf7
	ld a,h			;dbf8
	adc a,d			;dbf9   ; millares y centenas
	daa			;dbfa
	ld h,a			;dbfb
	ld (08d68h),hl		;dbfc   ; el total
	ex de,hl			;dbff
	ld h,012h		;dc00
	ld l,00ch		;dc02
	call pinta_premio		;dc04
	pop bc			;dc07
espera_musica_3:
	call parpadea_campeones		;dc08
	ld a,(08d4ah)		;dc0b   ; la musica esta sonando
	or a			;dc0e
	jr nz,espera_musica_3		;dc0f
	ld h,006h		;dc11   ; columna 6
	ld l,004h		;dc13   ; fila 4
	ld a,02dh		;dc15   ; "YOU ARE CHAMPIONS !!"
	ld b,014h		;dc17
	call pinta_seguidos		;dc19
	ld a,001h		;dc1c   ; sin caballo de regalo: ya no sirve
	ld (08d5ch),a		;dc1e   ; caballo de regalo ya dado
	ld de,(08d68h)		;dc21   ; el total
	call suma_puntos		;dc25   ; a los puntos
	ld hl,00000h		;dc28
	ld (08938h),hl		;dc2b   ; a cero: la cuenta de cuadros
espera_final:
	ld hl,(08938h)		;dc2e   ; la cuenta de cuadros
	ld de,00140h		;dc31   ; 320 cuadros
	call compara		;dc34
	jr c,espera_final		;dc37
	call pinta_pista		;dc39
	call pinta_hierba		;dc3c
	jp fin_de_partida		;dc3f   ; y GAME OVER
parpadea_campeones:		; YOU ARE CHAMPIONS !! se enciende y se apaga cada 10 cuadros. Sale en cualquier puesto
	ld hl,(08d58h)		;dc42   ; la otra cuenta de cuadros
	ld de,0000ah		;dc45
	call compara		;dc48
	ret c			;dc4b
	ld a,c			;dc4c
	xor 001h		;dc4d
	ld c,a			;dc4f
	push bc			;dc50
	or a			;dc51
	jr z,apaga_campeones		;dc52
	ld h,006h		;dc54   ; columna 6
	ld l,004h		;dc56   ; fila 4
	ld a,02dh		;dc58   ; "YOU ARE CHAMPIONS !!"
	ld b,014h		;dc5a
	call pinta_seguidos		;dc5c
	jr cuenta_otra_vez		;dc5f
apaga_campeones:
	ld h,006h		;dc61   ; columna 6
	ld l,004h		;dc63   ; fila 4
	ld b,014h		;dc65
	call borra_letrero		;dc67
cuenta_otra_vez:
	pop bc			;dc6a
	ld hl,00000h		;dc6b
	ld (08d58h),hl		;dc6e   ; a cero: la otra cuenta de cuadros
	ret			;dc71

; ----------------------------------------------------------------------
; ===== EL TITULO Y LAS INSTRUCCIONES =====
; ----------------------------------------------------------------------
titulo:		; El titulo, las dos pantallas de instrucciones y la demostracion, en bucle y sin sonido
	ld sp,08fffh		;dc72
	call esconde_sprites		;dc75
	ld a,0ffh		;dc78
	ld (08d71h),a		;dc7a   ; demostracion
	ld (08d72h),a		;dc7d   ; mudo
vuelta_del_titulo:
	call pantalla_del_titulo		;dc80
	call instrucciones_teclado		;dc83
	call instrucciones_mando		;dc86
	call demostracion		;dc89   ; y la demostracion, que acaba volviendo aqui
	jr vuelta_del_titulo		;dc8c
pantalla_del_titulo:
	call borra_pantalla		;dc8e
	call letras_del_titulo		;dc91
	ld h,000h		;dc94   ; el rotulo, en las filas 4 a 7
	ld l,004h		;dc96
	call sitio		;dc98
	ld b,080h		;dc9b   ; 128 casillas
	ld a,03dh		;dc9d
otra_del_rotulo:
	push af			;dc9f
	call 0004dh		;dca0   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;dca3
	inc a			;dca4
	inc hl			;dca5
	djnz otra_del_rotulo		;dca6
	ld h,001h		;dca8   ; columna 1
	ld l,013h		;dcaa   ; fila 19
	ld a,000h		;dcac   ; "COPYRIGHT (C) 1984 BY PONY INC."
	ld b,01fh		;dcae
	call pinta_seguidos		;dcb0
	ld h,001h		;dcb3   ; columna 1
	ld l,015h		;dcb5   ; fila 21
	ld a,01fh		;dcb7   ; "COMPUTER DESIGN BY M.ICHINOSEKI"
	ld b,01fh		;dcb9
	call pinta_seguidos		;dcbb
	ld h,008h		;dcbe   ; columna 8
	ld l,00eh		;dcc0   ; fila 14
	ld a,0dfh		;dcc2   ; "KIKAKU---TOHO-TOWA"
	ld b,00fh		;dcc4
	call pinta_seguidos		;dcc6
	ld h,008h		;dcc9   ; columna 8
	ld l,010h		;dccb   ; fila 16
	ld a,0f1h		;dccd   ; "SEISAKU--"
	ld b,006h		;dccf
	call pinta_seguidos		;dcd1
	ld h,00eh		;dcd4   ; columna 14
	ld l,010h		;dcd6   ; fila 16
	ld a,016h		;dcd8   ; "PONY INC."
	ld b,009h		;dcda
	call pinta_seguidos		;dcdc
	ld h,008h		;dcdf   ; columna 8
	ld l,00bh		;dce1   ; fila 11
	ld a,0bdh		;dce3   ; "PUSH SPACE KEY !!"
	ld b,011h		;dce5
	call pinta_seguidos		;dce7
	ld c,001h		;dcea
	ld b,01fh		;dcec   ; 31 cambios de letrero
otro_parpadeo:
	ld hl,00000h		;dcee
	ld (08938h),hl		;dcf1   ; a cero: la cuenta de cuadros
espera_titulo:
	push bc			;dcf4
	call boton_nuevo		;dcf5
	pop bc			;dcf8
	ld hl,(08938h)		;dcf9   ; la cuenta de cuadros
	ld de,00019h		;dcfc   ; 25 cuadros
	call compara		;dcff
	jr c,espera_titulo		;dd02
	ld a,c			;dd04
	xor 001h		;dd05
	ld c,a			;dd07
	ld a,0bdh		;dd08
	jr nz,pon_letrero		;dd0a
	ld a,0ceh		;dd0c   ; el letrero, en negro
pon_letrero:
	push bc			;dd0e
	ld h,008h		;dd0f   ; columna 8
	ld l,00bh		;dd11   ; fila 11
	ld b,011h		;dd13
	call pinta_seguidos		;dd15
	pop bc			;dd18
	djnz otro_parpadeo		;dd19
	ret			;dd1b
instrucciones_teclado:
	call borra_pantalla		;dd1c
	call letras_de_instrucciones		;dd1f
	ld h,00ah		;dd22   ; columna 10
	ld l,003h		;dd24   ; fila 3
	ld a,000h		;dd26   ; "KEY FUNCTION"
	ld b,00ch		;dd28
	call pinta_seguidos		;dd2a
	ld h,008h		;dd2d   ; columna 8
	ld l,007h		;dd2f   ; fila 7
	ld a,00ch		;dd31   ; "--USE KEY BOARD--"
	ld b,011h		;dd33
	call pinta_seguidos		;dd35
	ld c,001h		;dd38
	ld b,004h		;dd3a   ; cuatro cambios
otro_parpadeo_2:
	ld hl,00000h		;dd3c
	ld (08938h),hl		;dd3f   ; a cero: la cuenta de cuadros
espera_28:
	push bc			;dd42
	call boton_nuevo		;dd43
	pop bc			;dd46
	ld hl,(08938h)		;dd47   ; la cuenta de cuadros
	ld de,0001ch		;dd4a   ; 28 cuadros
	call compara		;dd4d
	jr c,espera_28		;dd50
	ld a,c			;dd52
	xor 001h		;dd53
	ld c,a			;dd55
	push bc			;dd56
	or a			;dd57
	ld a,00ch		;dd58
	jr nz,pon_uso		;dd5a
	ld a,02eh		;dd5c   ; huecos
pon_uso:
	ld b,011h		;dd5e
	ld h,008h		;dd60   ; columna 8
	ld l,007h		;dd62   ; fila 7
	call pinta_seguidos		;dd64
	pop bc			;dd67
	djnz otro_parpadeo_2		;dd68
	ld h,002h		;dd6a   ; columna 2
	ld l,00bh		;dd6c   ; fila 11
	ld a,03fh		;dd6e   ; "###"
	ld b,003h		;dd70
	call pinta_seguidos		;dd72
	ld h,002h		;dd75   ; columna 2
	ld l,00ch		;dd77   ; fila 12
	ld a,045h		;dd79   ; "#A# - UP"
	ld b,008h		;dd7b
	call pinta_seguidos		;dd7d
	ld h,002h		;dd80   ; columna 2
	ld l,00dh		;dd82   ; fila 13
	ld a,042h		;dd84   ; "###"
	ld b,003h		;dd86
	call pinta_seguidos		;dd88
	ld h,003h		;dd8b   ; columna 3
	ld l,00eh		;dd8d   ; fila 14
	ld a,03fh		;dd8f   ; "###"
	ld b,003h		;dd91
	call pinta_seguidos		;dd93
	ld h,003h		;dd96   ; columna 3
	ld l,00fh		;dd98   ; fila 15
	ld a,04dh		;dd9a   ; "#Z# - DOWN"
	ld b,00ah		;dd9c
	call pinta_seguidos		;dd9e
	ld h,003h		;dda1   ; columna 3
	ld l,010h		;dda3   ; fila 16
	ld a,042h		;dda5   ; "###"
	ld b,003h		;dda7
	call pinta_seguidos		;dda9
	ld h,017h		;ddac   ; columna 23
	ld l,00bh		;ddae   ; fila 11
	ld a,057h		;ddb0   ; "######"
	ld b,006h		;ddb2
	call pinta_seguidos		;ddb4
	ld h,017h		;ddb7   ; columna 23
	ld l,00ch		;ddb9   ; fila 12
	ld a,05dh		;ddbb   ; "#<-##->#"
	ld b,006h		;ddbd
	call pinta_seguidos		;ddbf
	ld h,017h		;ddc2   ; columna 23
	ld l,00dh		;ddc4   ; fila 13
	ld a,063h		;ddc6   ; "######"
	ld b,006h		;ddc8
	call pinta_seguidos		;ddca
	ld h,016h		;ddcd   ; columna 22
	ld l,00eh		;ddcf   ; fila 14
	ld a,069h		;ddd1   ; "SPEED UP"
	ld b,008h		;ddd3
	call pinta_seguidos		;ddd5
	ld h,009h		;ddd8   ; columna 9
	ld l,011h		;ddda   ; fila 17
	ld a,071h		;dddc   ; "#############"
	ld b,00dh		;ddde
	call pinta_seguidos		;dde0
	ld h,009h		;dde3   ; columna 9
	ld l,012h		;dde5   ; fila 18
	ld a,07eh		;dde7   ; "#   SPACE   #"
	ld b,00dh		;dde9
	call pinta_seguidos		;ddeb
	ld h,009h		;ddee   ; columna 9
	ld l,013h		;ddf0   ; fila 19
	ld a,08bh		;ddf2   ; "#############"
	ld b,00dh		;ddf4
	call pinta_seguidos		;ddf6
	ld h,00ah		;ddf9   ; columna 10
	ld l,014h		;ddfb   ; fila 20
	ld a,098h		;ddfd   ; "JUMP OR WHIP"
	ld b,00ch		;ddff
	call pinta_seguidos		;de01
	ld hl,00000h		;de04
	ld (08938h),hl		;de07   ; a cero: la cuenta de cuadros
espera_480:
	call boton_nuevo		;de0a
	ld hl,(08938h)		;de0d   ; la cuenta de cuadros
	ld de,001e0h		;de10   ; 480 cuadros: 8 segundos
	call compara		;de13
	jr c,espera_480		;de16
	ret			;de18
instrucciones_mando:
	call borra_pantalla		;de19
	ld h,00ah		;de1c   ; columna 10
	ld l,003h		;de1e   ; fila 3
	ld a,000h		;de20   ; "KEY FUNCTION"
	ld b,00ch		;de22
	call pinta_seguidos		;de24
	ld h,008h		;de27   ; columna 8
	ld l,007h		;de29   ; fila 7
	ld a,01dh		;de2b   ; "--USE JOY STICK--"
	ld b,011h		;de2d
	call pinta_seguidos		;de2f
	ld c,001h		;de32
	ld b,004h		;de34
otro_parpadeo_3:
	ld hl,00000h		;de36
	ld (08938h),hl		;de39   ; a cero: la cuenta de cuadros
espera_28_mando:
	push bc			;de3c
	call boton_nuevo		;de3d
	pop bc			;de40
	ld hl,(08938h)		;de41   ; la cuenta de cuadros
	ld de,0001ch		;de44
	call compara		;de47
	jr c,espera_28_mando		;de4a
	ld a,c			;de4c
	xor 001h		;de4d
	ld c,a			;de4f
	push bc			;de50
	or a			;de51
	ld a,01dh		;de52
	jr nz,pon_uso_2		;de54
	ld a,02eh		;de56   ; huecos
pon_uso_2:
	ld b,011h		;de58
	ld h,008h		;de5a   ; columna 8
	ld l,007h		;de5c   ; fila 7
	call pinta_seguidos		;de5e
	pop bc			;de61
	djnz otro_parpadeo_3		;de62
	ld h,002h		;de64   ; columna 2
	ld l,010h		;de66   ; fila 16
	ld a,0a4h		;de68   ; "BUTTON--"
	ld b,008h		;de6a
	call pinta_seguidos		;de6c
	ld h,00ah		;de6f   ; columna 10
	ld l,00fh		;de71   ; fila 15
	ld a,098h		;de73   ; "JUMP"
	ld b,004h		;de75
	call pinta_seguidos		;de77
	ld h,00bh		;de7a   ; columna 11
	ld l,010h		;de7c   ; fila 16
	ld a,09dh		;de7e   ; "OR"
	ld b,002h		;de80
	call pinta_seguidos		;de82
	ld h,00ah		;de85   ; columna 10
	ld l,011h		;de87   ; fila 17
	ld a,0a0h		;de89   ; "WHIP"
	ld b,004h		;de8b
	call pinta_seguidos		;de8d
	ld h,011h		;de90   ; columna 17
	ld l,00dh		;de92   ; fila 13
	ld a,0ach		;de94   ; "<-.->"
	ld b,003h		;de96
	call pinta_seguidos		;de98
	ld h,015h		;de9b   ; columna 21
	ld l,00dh		;de9d   ; fila 13
	ld a,069h		;de9f   ; "SPEED UP"
	ld b,008h		;dea1
	call pinta_seguidos		;dea3
	ld h,012h		;dea6   ; columna 18
	ld l,010h		;dea8   ; fila 16
	ld a,0afh		;deaa   ; "^"
	call pinta_uno		;deac
	ld h,012h		;deaf   ; columna 18
	ld l,012h		;deb1   ; fila 18
	ld a,0b0h		;deb3   ; "v"
	call pinta_uno		;deb5
	ld h,015h		;deb8   ; columna 21
	ld l,010h		;deba   ; fila 16
	ld a,04bh		;debc   ; "UP"
	ld b,002h		;debe
	call pinta_seguidos		;dec0
	ld h,015h		;dec3   ; columna 21
	ld l,012h		;dec5   ; fila 18
	ld a,053h		;dec7   ; "DOWN"
	ld b,004h		;dec9
	call pinta_seguidos		;decb
	ld hl,00000h		;dece
	ld (08938h),hl		;ded1   ; a cero: la cuenta de cuadros
espera_480_mando:
	call boton_nuevo		;ded4
	ld hl,(08938h)		;ded7   ; la cuenta de cuadros
	ld de,001e0h		;deda
	call compara		;dedd
	jr c,espera_480_mando		;dee0
	ret			;dee2
demostracion:
	jp partida_nueva		;dee3

; ----------------------------------------------------------------------
; DATOS fichas_de_obstaculos: Nueve fichas de 16 bytes: X de los postes,
;   forma, colores, dibujos, pieza de detras, ancho y altura del choque, borde
;   de detras, cartel, su color y puntos en BCD
;   0xdee6..0xdf76  (144 bytes)

; ----------------------------------------------------------------------
; ===== LAS TABLAS =====
; ----------------------------------------------------------------------
DATA_fichas_de_obstaculos:
	defb 0f5h,005h,000h,009h,002h,000h,024h,030h,00ah,00bh,00ah,050h,00fh,000h,050h,000h	; dee6  ......$0...P..P.
	defb 0f7h,007h,001h,009h,002h,00ch,024h,030h,00ah,00eh,00ah,054h,00fh,001h,000h,000h	; def6  ......$0...T....
	defb 0f7h,007h,002h,006h,002h,018h,034h,040h,005h,00bh,005h,04ch,00fh,000h,030h,000h	; df06  ......4@...L..0.
	defb 0f5h,005h,003h,009h,002h,000h,024h,030h,00ah,00bh,01ah,054h,00fh,001h,000h,000h	; df16  ......$0...T....
	defb 0f7h,007h,004h,009h,002h,00ch,024h,030h,00ah,00eh,01ah,058h,00fh,002h,000h,000h	; df26  ......$0...X....
	defb 0f7h,007h,004h,006h,002h,018h,034h,040h,005h,00bh,015h,050h,00fh,000h,050h,000h	; df36  ......4@...P..P.
	defb 0f5h,005h,005h,009h,002h,000h,024h,030h,00ah,00bh,022h,05ch,00fh,003h,000h,000h	; df46  ......$0.."\....
	defb 0f7h,007h,006h,009h,002h,00ch,024h,030h,00ah,00eh,022h,060h,00fh,004h,000h,000h	; df56  ......$0.."`....
	defb 0f7h,007h,007h,006h,002h,018h,034h,040h,005h,00bh,01dh,054h,00fh,001h,000h,000h	; df66  ......4@...T....

; ----------------------------------------------------------------------
; DATOS recorrido: Los 30 obstaculos: metro (2 bytes), ficha y un 0. Acaba en
;   0xFFFF
;   0xdf76..0xdff2  (124 bytes)
DATA_recorrido:
	defb 017h,002h,002h,000h	; df76
	defb 0a3h,002h,002h,000h	; df7a
	defb 025h,003h,000h,000h	; df7e
	defb 09dh,003h,002h,000h	; df82
	defb 03dh,004h,005h,000h	; df86
	defb 019h,005h,003h,000h	; df8a
	defb 09bh,005h,000h,000h	; df8e
	defb 09fh,006h,002h,000h	; df92
	defb 03fh,007h,005h,000h	; df96
	defb 0dfh,007h,001h,000h	; df9a
	defb 075h,008h,008h,000h	; df9e
	defb 001h,009h,007h,000h	; dfa2
	defb 0c7h,00bh,001h,000h	; dfa6
	defb 053h,00ch,002h,000h	; dfaa
	defb 057h,00dh,006h,000h	; dfae
	defb 0d9h,00dh,008h,000h	; dfb2
	defb 027h,010h,002h,000h	; dfb6
	defb 0b3h,010h,002h,000h	; dfba
	defb 035h,011h,000h,000h	; dfbe
	defb 0adh,011h,002h,000h	; dfc2
	defb 04dh,012h,005h,000h	; dfc6
	defb 029h,013h,003h,000h	; dfca
	defb 0abh,013h,000h,000h	; dfce
	defb 0afh,014h,002h,000h	; dfd2
	defb 04fh,015h,005h,000h	; dfd6
	defb 0efh,015h,001h,000h	; dfda
	defb 085h,016h,008h,000h	; dfde
	defb 011h,017h,007h,000h	; dfe2
	defb 0d7h,019h,001h,000h	; dfe6
	defb 063h,01ah,002h,000h	; dfea
	defb 0ffh,0ffh,0ffh,0ffh	; dfee

; ----------------------------------------------------------------------
; DATOS casillas_de_herradura: 8 x 5
;   0xdff2..0xe01a  (40 bytes)
DATA_casillas_de_herradura:
	defb 0c8h,0cah,0cch,0ceh,0d4h,0d6h,0d8h,0dah	; dff2  ........
	defb 0c9h,0cbh,0cdh,0cfh,0d5h,0d7h,0d9h,0dbh	; dffa  ........
	defb 0d0h,0d2h,00ah,00ah,00ah,00ah,0dch,0deh	; e002  ........
	defb 0d1h,0d3h,00ah,00ah,00ah,00ah,0ddh,0dfh	; e00a  ........
	defb 0e0h,0e2h,00ah,00ah,00ah,00ah,0e4h,0e6h	; e012  ........

; ----------------------------------------------------------------------
; DATOS casillas_de_ponyca: 6 x 3
;   0xe01a..0xe02c  (18 bytes)
DATA_casillas_de_ponyca:
	defb 0e8h,0eah,0ech,0eeh,0f0h,0f2h	; e01a
	defb 0e9h,0ebh,0edh,0efh,0f1h,0f3h	; e020
	defb 0f4h,0f5h,0f6h,0f7h,0f8h,0f9h	; e026

; ----------------------------------------------------------------------
; DATOS textos_de_carrera: 14 textos: primer dibujo, cuantos se colorean,
;   color, letras y 0xFF
;   0xe02c..0xe0df  (179 bytes)
DATA_textos_de_carrera:
	defb 00eh,000h,00bh,0f0h,000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,0ffh	; e02c  ................
	defb 00bh,005h,0b0h,01dh,00dh,019h,01ch,00fh,0ffh,010h,008h,090h,012h,013h,027h,01dh	; e03c  ..............'.
	defb 00dh,019h,01ch,00fh,0ffh,018h,00ah,0fch,011h,00bh,017h,00fh,00ah,00ah,019h,020h	; e04c  ............... 
	defb 00fh,01ch,0ffh,022h,001h,0f0h,029h,0ffh,023h,00bh,0fch,000h,001h,002h,003h,004h	; e05c  ..."..).#.......
	defb 005h,006h,007h,008h,009h,00ah,0ffh,02dh,014h,0fch,023h,019h,01fh,00ah,00bh,01ch	; e06c  .......-..#.....
	defb 00fh,00ah,00dh,012h,00bh,017h,01ah,013h,019h,018h,01dh,00ah,026h,026h,0ffh,041h	; e07c  ............&&.A
	defb 012h,0fch,00dh,019h,018h,011h,01ch,00bh,01eh,01fh,016h,00bh,01eh,013h,019h,018h	; e08c  ................
	defb 01dh,00ah,026h,026h,0ffh,053h,00bh,0fch,027h,027h,00ah,00ch,019h,018h,01fh,01dh	; e09c  ..&&.S..''......
	defb 00ah,027h,027h,0ffh,05eh,004h,0fch,01ch,00bh,018h,015h,0ffh,062h,004h,0fch,01eh	; e0ac  .''.^.......b...
	defb 013h,017h,00fh,0ffh,066h,005h,0fch,01eh,019h,01eh,00bh,016h,0ffh,06bh,007h,0fch	; e0bc  ....f........k..
	defb 01ch,00fh,00bh,00eh,023h,00ah,026h,0ffh,072h,007h,0fch,00ah,00ah,00ah,00ah,00ah	; e0cc  ....#.&.r.......
	defb 00ah,00ah,0ffh	; e0dc

; ----------------------------------------------------------------------
; DATOS textos_del_marcador: 7 textos
;   0xe0df..0xe120  (65 bytes)
DATA_textos_del_marcador:
	defb 007h,000h,00ah,0f0h,000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,0ffh	; e0df  ................
	defb 00bh,005h,0f0h,01ah,019h,021h,00fh,01ch,0ffh,010h,005h,0f0h,01dh,01ah,00fh,00fh	; e0ef  .....!..........
	defb 00eh,0ffh,015h,004h,070h,01ch,00fh,01dh,01eh,0ffh,019h,004h,030h,01eh,013h,017h	; e0ff  ....p.......0...
	defb 00fh,0ffh,037h,002h,0f0h,028h,025h,0ffh,039h,005h,0f0h,00ah,00ah,000h,025h,000h	; e10f  ..7..(%.9.....%.
	defb 0ffh	; e11f

; ----------------------------------------------------------------------
; DATOS textos_de_eleccion: 14 textos. OBSTACE 30 (dibujos 0x0E a 0x17) esta
;   mal escrito y no se pinta: al final va otro OBSTACLE, que es el que sale
;   0xe120..0xe1e5  (197 bytes)
DATA_textos_de_eleccion:
	defb 00eh,000h,00eh,0b0h,011h,01ch,00bh,018h,00eh,00ah,018h,00bh,01eh,013h,019h,018h	; e120  ................
	defb 00bh,016h,0ffh,00eh,008h,030h,019h,00ch,01dh,01eh,00bh,00dh,00fh,00ah,0ffh,016h	; e130  .....0..........
	defb 002h,0f0h,003h,000h,0ffh,018h,009h,030h,00eh,013h,01dh,01eh,00bh,018h,00dh,00fh	; e140  .......0........
	defb 00ah,0ffh,021h,005h,0f0h,007h,002h,002h,000h,028h,0ffh,026h,014h,070h,01dh,00fh	; e150  ..!......(.&.p..
	defb 016h,00fh,00dh,01eh,00ah,023h,019h,01fh,01ch,00ah,01ah,019h,01dh,013h,01eh,013h	; e160  .....#..........
	defb 019h,018h,0ffh,03ah,011h,0f0h,01ah,01fh,01dh,012h,00ah,01dh,01ah,00bh,00dh,00fh	; e170  ...:............
	defb 00ah,015h,00fh,023h,00ah,026h,026h,0ffh,04bh,011h,000h,01ah,01fh,01dh,012h,00ah	; e180  ...#.&&.K.......
	defb 01dh,01ah,00bh,00dh,00fh,00ah,015h,00fh,023h,00ah,026h,026h,0ffh,05ch,016h,090h	; e190  ........#.&&.\..
	defb 013h,00ah,021h,013h,01dh,012h,00ah,023h,019h,01fh,00ah,011h,019h,019h,00eh,00ah	; e1a0  ..!....#........
	defb 016h,01fh,00dh,015h,00ah,026h,0ffh,082h,005h,0f0h,02ch,00ah,00ah,00ah,02dh,0ffh	; e1b0  .....&....,...-.
	defb 087h,005h,0f0h,031h,00ah,00ah,00ah,031h,0ffh,08ch,005h,0f0h,02eh,00ah,00ah,00ah	; e1c0  ...1...1........
	defb 02fh,0ffh,091h,009h,030h,019h,00ch,01dh,01eh,00bh,00dh,016h,00fh,00ah,0ffh,09ah	; e1d0  /...0...........
	defb 002h,0f0h,003h,000h,0ffh	; e1e0

; ----------------------------------------------------------------------
; DATOS textos_del_titulo: 8 textos. "KIKAKU" y "SEISAKU" van en katakana:
;   idea y produccion
;   0xe1e5..0xe27c  (151 bytes)
DATA_textos_del_titulo:
	defb 008h,000h,01fh,0b0h,00dh,019h,01ah,023h,01ch,013h,011h,012h,01eh,00ah,02ah,00dh	; e1e5  .......#......*.
	defb 02bh,00ah,001h,009h,008h,004h,00ah,00ch,023h,00ah,01ah,019h,018h,023h,00ah,013h	; e1f5  +.......#....#..
	defb 018h,00dh,025h,0ffh,01fh,01fh,070h,00dh,019h,017h,01ah,01fh,01eh,00fh,01ch,00ah	; e205  ..%...p.........
	defb 00eh,00fh,01dh,013h,011h,018h,00ah,00ch,023h,00ah,017h,025h,013h,00dh,012h,013h	; e215  ........#..%....
	defb 018h,019h,01dh,00fh,015h,013h,0ffh,0bdh,011h,030h,01ah,01fh,01dh,012h,00ah,01dh	; e225  .........0......
	defb 01ah,00bh,00dh,00fh,00ah,015h,00fh,023h,00ah,026h,026h,0ffh,0ceh,011h,000h,00ah	; e235  .......#.&&.....
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; e245  ................
	defb 0ffh,0dfh,006h,0f0h,039h,03ah,03bh,027h,027h,027h,0ffh,0e5h,009h,070h,01eh,019h	; e255  ....9:;'''...p..
	defb 012h,019h,027h,01eh,019h,021h,00bh,0ffh,0f0h,001h,070h,03fh,0ffh,0f1h,006h,0f0h	; e265  ..'..!....p?....
	defb 03ch,03dh,03eh,03bh,027h,027h,0ffh	; e275

; ----------------------------------------------------------------------
; DATOS textos_de_instrucciones: 24 textos
;   0xe27c..0xe38e  (274 bytes)
DATA_textos_de_instrucciones:
	defb 018h,000h,00ch,030h,015h,00fh,023h,00ah,010h,01fh,018h,00dh,01eh,013h,019h,018h	; e27c  ...0..#.........
	defb 0ffh,00ch,011h,0b0h,027h,027h,01fh,01dh,00fh,00ah,015h,00fh,023h,00ah,00ch,019h	; e28c  ....''......#...
	defb 00bh,01ch,00eh,027h,027h,0ffh,01dh,011h,090h,027h,027h,01fh,01dh,00fh,00ah,014h	; e29c  ...''....''.....
	defb 019h,023h,00ah,01dh,01eh,013h,00dh,015h,027h,027h,0ffh,02eh,011h,000h,00ah,00ah	; e2ac  .#......''......
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,0ffh	; e2bc  ................
	defb 03fh,003h,0f0h,02ch,030h,02dh,0ffh,042h,003h,0f0h,02eh,030h,02fh,0ffh,045h,006h	; e2cc  ?..,0-.B...0/.E.
	defb 0f0h,031h,00bh,031h,00ah,027h,00ah,0ffh,04bh,002h,0b0h,01fh,01ah,0ffh,04dh,006h	; e2dc  .1.1.'..K.....M.
	defb 0f0h,031h,024h,031h,00ah,027h,00ah,0ffh,053h,004h,0b0h,00eh,019h,021h,018h,0ffh	; e2ec  .1$1.'..S....!..
	defb 057h,006h,0f0h,02ch,030h,02dh,02ch,030h,02dh,0ffh,05dh,006h,0f0h,031h,032h,031h	; e2fc  W..,0-,0-.]..121
	defb 031h,033h,031h,0ffh,063h,006h,0f0h,02eh,030h,02fh,02eh,030h,02fh,0ffh,069h,008h	; e30c  131.c...0/.0/.i.
	defb 0b0h,01dh,01ah,00fh,00fh,00eh,00ah,01fh,01ah,0ffh,071h,00dh,0f0h,02ch,030h,030h	; e31c  ..........q..,00
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,02dh,0ffh,07eh,00dh,0f0h,031h,00ah	; e32c  000000000-.~..1.
	defb 00ah,00ah,01dh,01ah,00bh,00dh,00fh,00ah,00ah,00ah,031h,0ffh,08bh,00dh,0f0h,02eh	; e33c  ..........1.....
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,02fh,0ffh,098h,005h,0b0h	; e34c  00000000000/....
	defb 014h,01fh,017h,01ah,00ah,0ffh,09dh,003h,0f0h,019h,01ch,00ah,0ffh,0a0h,004h,0b0h	; e35c  ................
	defb 021h,012h,013h,01ah,0ffh,0a4h,008h,0f0h,00ch,01fh,01eh,01eh,019h,018h,027h,027h	; e36c  !.............''
	defb 0ffh,0ach,003h,0f0h,032h,025h,033h,0ffh,0afh,001h,0f0h,037h,0ffh,0b0h,001h,0f0h	; e37c  ....2%3....7....
	defb 038h,0ffh	; e38c

; ----------------------------------------------------------------------
; DATOS casillas_de_hierba: Una mata en ocho pasos de un pixel
;   0xe38e..0xe3ae  (32 bytes)
DATA_casillas_de_hierba:
	defb 0e3h,0e4h,0c0h,0c0h	; e38e
	defb 0e5h,0e6h,0c0h,0c0h	; e392
	defb 0e7h,0e8h,0c0h,0c0h	; e396
	defb 0e9h,0eah,0c0h,0c0h	; e39a
	defb 0ebh,0ech,0c0h,0c0h	; e39e
	defb 0edh,0eeh,0c0h,0c0h	; e3a2
	defb 0efh,0f0h,0c0h,0c0h	; e3a6
	defb 0f1h,0f2h,0c0h,0c0h	; e3aa

; ----------------------------------------------------------------------
; DATOS vueltas_por_velocidad: Para cada velocidad, las vueltas que puede
;   haber entre dos pulsaciones para seguir acelerando
;   0xe3ae..0xe40e  (96 bytes)
DATA_vueltas_por_velocidad:
	defb 032h,032h,032h,032h,030h,030h,030h,030h,02eh,02eh,02eh,02eh,02ah,02ah,02ah,02ah	; e3ae  22220000....****
	defb 028h,028h,028h,028h,026h,026h,026h,026h,024h,024h,024h,024h,022h,022h,022h,022h	; e3be  ((((&&&&$$$$""""
	defb 020h,020h,020h,020h,01eh,01eh,01eh,01eh,01ch,01ch,01ch,01ch,01ah,01ah,01ah,01ah	; e3ce      ............
	defb 018h,018h,018h,018h,016h,016h,016h,016h,014h,014h,014h,014h,013h,013h,013h,013h	; e3de  ................
	defb 011h,011h,011h,011h,010h,010h,010h,010h,00eh,00eh,00dh,00dh,00dh,00ch,00bh,00ah	; e3ee  ................
	defb 009h,008h,007h,006h,005h,004h,004h,003h,003h,002h,002h,001h,001h,001h,000h,000h	; e3fe  ................

; ----------------------------------------------------------------------
; DATOS saltos: Los siete saltos, segun la velocidad: 32 parejas de dibujo y
;   lo que cambia la Y. 0xFF los acaba. El ultimo es tambien el de los rivales
;   0xe40e..0xe5ce  (448 bytes)
DATA_saltos:
	defb 09ch,0feh,0a0h,0feh,0a0h,0ffh,0a4h,0ffh,0a4h,0ffh,0a8h,0ffh,0ach,0ffh,0ach,000h,0b0h,000h,0b0h,000h,0b0h,000h,0b0h,000h,0b0h,000h,0b4h,000h,0b4h,001h,0b8h,001h	; e40e  ................................
	defb 0bch,001h,0bch,001h,0c0h,001h,0c0h,002h,0c4h,002h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e42e  ................................
	defb 09ch,0feh,0a0h,0feh,0a4h,0feh,0a8h,0ffh,0ach,0ffh,0ach,0ffh,0ach,000h,0b0h,000h,0b0h,000h,0b4h,000h,0b4h,001h,0b4h,001h,0b8h,001h,0bch,002h,0c0h,002h,0c4h,002h	; e44e  ................................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e46e  ................................
	defb 09ch,0feh,0a0h,0feh,0a4h,0feh,0a8h,0feh,0ach,0ffh,0ach,0ffh,0ach,000h,0b0h,000h,0b0h,000h,0b0h,000h,0b0h,000h,0b4h,000h,0b4h,001h,0b4h,001h,0b8h,002h,0bch,002h	; e48e  ................................
	defb 0c0h,002h,0c4h,002h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e4ae  ................................
	defb 09ch,0fdh,0a0h,0feh,0a4h,0feh,0a8h,0feh,0ach,0ffh,0ach,0ffh,0b0h,000h,0b0h,000h,0b0h,000h,0b4h,001h,0b4h,001h,0b8h,002h,0bch,002h,0c0h,002h,0c4h,003h,0ffh,000h	; e4ce  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e4ee  ................................
	defb 09ch,0fdh,0a0h,0fdh,0a4h,0feh,0a8h,0feh,0a8h,0ffh,0ach,0ffh,0ach,0ffh,0b0h,000h,0b0h,000h,0b0h,000h,0b4h,001h,0b4h,001h,0b8h,001h,0b8h,002h,0bch,002h,0c0h,003h	; e50e  ................................
	defb 0c4h,003h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e52e  ................................
	defb 09ch,0fdh,0a0h,0fdh,0a4h,0feh,0a8h,0feh,0a8h,0feh,0ach,0ffh,0ach,0ffh,0b0h,000h,0b4h,001h,0b4h,001h,0b8h,002h,0b8h,002h,0bch,002h,0c0h,003h,0c4h,003h,0ffh,000h	; e54e  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e56e  ................................
	defb 09ch,0fdh,0a0h,0fdh,0a4h,0fdh,0a8h,0feh,0a8h,0feh,0ach,0ffh,0ach,0ffh,0b0h,000h,0b0h,000h,0b4h,001h,0b4h,001h,0b8h,002h,0b8h,002h,0bch,003h,0c0h,003h,0c4h,003h	; e58e  ................................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5ae  ................................

; ----------------------------------------------------------------------
; DATOS tramos: Las curvas para el jugador: metro, tipo y un 0
;   0xe5ce..0xe61e  (80 bytes)
DATA_tramos:
	defb 000h,000h,000h,000h	; e5ce
	defb 08ch,005h,001h,000h	; e5d2
	defb 0dch,005h,000h,000h	; e5d6
	defb 0c2h,006h,002h,000h	; e5da
	defb 0f4h,006h,000h,000h	; e5de
	defb 046h,00ah,003h,000h	; e5e2
	defb 04ah,00bh,000h,000h	; e5e6
	defb 09eh,00ch,004h,000h	; e5ea
	defb 0eeh,00ch,000h,000h	; e5ee
	defb 038h,00eh,005h,000h	; e5f2
	defb 09ch,00eh,000h,000h	; e5f6
	defb 0b0h,013h,001h,000h	; e5fa
	defb 0d8h,013h,000h,000h	; e5fe
	defb 0d2h,014h,002h,000h	; e602
	defb 004h,015h,000h,000h	; e606
	defb 056h,018h,003h,000h	; e60a
	defb 05ah,019h,000h,000h	; e60e
	defb 026h,01bh,006h,000h	; e612
	defb 062h,01bh,000h,000h	; e616
	defb 00fh,027h,000h,000h	; e61a

; ----------------------------------------------------------------------
; DATOS lo_que_se_abre: Los pixeles de cada tipo de curva
;   0xe61e..0xe625  (7 bytes)
DATA_lo_que_se_abre:
	defb 000h,002h,005h,001h,001h,003h,001h	; e61e

; ----------------------------------------------------------------------
; DATOS vueltas_de_curva: Cada cuantas vueltas, segun la velocidad
;   0xe625..0xe62b  (6 bytes)
DATA_vueltas_de_curva:
	defb 000h,00ah,008h,006h,004h,002h	; e625

; ----------------------------------------------------------------------
; DATOS vueltas_de_zancada: Las vueltas que dura cada dibujo del galope, segun
;   la velocidad
;   0xe62b..0xe631  (6 bytes)
DATA_vueltas_de_zancada:
	defb 014h,008h,005h,003h,002h,002h	; e62b

; ----------------------------------------------------------------------
; DATOS vuelo_del_jinete_xy: Once pasos: X, Y
;   0xe631..0xe647  (22 bytes)
DATA_vuelo_del_jinete_xy:
	defb 002h,0feh	; e631
	defb 002h,0ffh	; e633
	defb 002h,0ffh	; e635
	defb 002h,000h	; e637
	defb 002h,000h	; e639
	defb 002h,000h	; e63b
	defb 002h,001h	; e63d
	defb 002h,001h	; e63f
	defb 002h,002h	; e641
	defb 002h,002h	; e643
	defb 003h,002h	; e645

; ----------------------------------------------------------------------
; DATOS dibujos_de_caida: 24 pasos: el dibujo del caballo y el del jinete
;   0xe647..0xe677  (48 bytes)
DATA_dibujos_de_caida:
	defb 0d8h,000h	; e647
	defb 0dch,0e8h	; e649
	defb 0e0h,0ech	; e64b
	defb 0e4h,0f0h	; e64d
	defb 0e4h,0f4h	; e64f
	defb 0e4h,0e8h	; e651
	defb 0e4h,0ech	; e653
	defb 0e4h,0f0h	; e655
	defb 0e4h,0f4h	; e657
	defb 0e4h,0e8h	; e659
	defb 0e4h,0ech	; e65b
	defb 0e4h,0f0h	; e65d
	defb 0e4h,0f4h	; e65f
	defb 0e4h,0e8h	; e661
	defb 0e4h,0ech	; e663
	defb 0e4h,0f0h	; e665
	defb 0e4h,0f4h	; e667
	defb 0e4h,0e8h	; e669
	defb 0e4h,0ech	; e66b
	defb 0e4h,0f0h	; e66d
	defb 0e4h,0f4h	; e66f
	defb 0e4h,0e8h	; e671
	defb 0e4h,0ech	; e673
	defb 0e4h,0f0h	; e675

; ----------------------------------------------------------------------
; DATOS rivales: Los 39 rivales como salen, 20 bytes cada uno: Y (+1), metro
;   (+2), velocidad (+9), dibujo (+10) y lo que tarda en cambiar de velocidad
;   (+15)
;   0xe677..0xe983  (780 bytes)
DATA_rivales:
	defb 000h,01dh,000h,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,00ch,000h,000h,000h,000h	; e677  .........@..........
	defb 000h,028h,000h,000h,000h,001h,000h,000h,000h,04ah,084h,000h,000h,000h,000h,008h,000h,000h,000h,000h	; e68b  .(.......J..........
	defb 000h,033h,000h,000h,000h,001h,000h,000h,000h,040h,088h,000h,000h,000h,000h,00ah,000h,000h,000h,000h	; e69f  .3.......@..........
	defb 000h,03eh,000h,000h,000h,001h,000h,000h,000h,040h,08ch,000h,000h,000h,000h,004h,000h,000h,000h,000h	; e6b3  .>.......@..........
	defb 000h,049h,000h,000h,000h,001h,000h,000h,000h,040h,090h,000h,000h,000h,000h,008h,000h,000h,000h,000h	; e6c7  .I.......@..........
	defb 000h,054h,000h,000h,000h,001h,000h,000h,000h,040h,094h,000h,000h,000h,000h,002h,000h,000h,000h,000h	; e6db  .T.......@..........
	defb 000h,05fh,000h,000h,000h,001h,000h,000h,000h,040h,098h,000h,000h,000h,000h,003h,000h,000h,000h,000h	; e6ef  ._.......@..........
	defb 000h,027h,01fh,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,022h,000h,000h,000h,000h	; e703  .'.......@....."....
	defb 000h,03bh,025h,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,015h,000h,000h,000h,000h	; e717  .;%......@..........
	defb 000h,01dh,03fh,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,036h,000h,000h,000h,000h	; e72b  ..?......@.....6....
	defb 000h,05ah,046h,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,00bh,000h,000h,000h,000h	; e73f  .ZF......@..........
	defb 000h,045h,060h,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,020h,000h,000h,000h,000h	; e753  .E`......@..... ....
	defb 000h,050h,067h,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,029h,000h,000h,000h,000h	; e767  .Pg......@.....)....
	defb 000h,040h,06eh,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,00ch,000h,000h,000h,000h	; e77b  .@n......@..........
	defb 000h,013h,070h,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,021h,000h,000h,000h,000h	; e78f  ..p......@.....!....
	defb 000h,05ch,0a0h,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,00ch,000h,000h,000h,000h	; e7a3  .\.......@..........
	defb 000h,01dh,0b4h,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,017h,000h,000h,000h,000h	; e7b7  .........@..........
	defb 000h,04eh,0cfh,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,00bh,000h,000h,000h,000h	; e7cb  .N.......@..........
	defb 000h,031h,0efh,000h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,004h,000h,000h,000h,000h	; e7df  .1.......@..........
	defb 000h,059h,001h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,02bh,000h,000h,000h,000h	; e7f3  .Y.......@.....+....
	defb 000h,03bh,005h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,017h,000h,000h,000h,000h	; e807  .;.......@..........
	defb 000h,027h,040h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,01ah,000h,000h,000h,000h	; e81b  .'@......@..........
	defb 000h,036h,064h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,00ch,000h,000h,000h,000h	; e82f  .6d......@..........
	defb 000h,056h,067h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,013h,000h,000h,000h,000h	; e843  .Vg......@..........
	defb 000h,01dh,069h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; e857  ..i......@..........
	defb 000h,045h,06fh,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,036h,000h,000h,000h,000h	; e86b  .Eo......@.....6....
	defb 000h,05ah,07fh,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,00eh,000h,000h,000h,000h	; e87f  .Z.......@..........
	defb 000h,027h,087h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,032h,000h,000h,000h,000h	; e893  .'.......@.....2....
	defb 000h,01dh,08fh,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,022h,000h,000h,000h,000h	; e8a7  .........@....."....
	defb 000h,027h,090h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,00ch,000h,000h,000h,000h	; e8bb  .'.......@..........
	defb 000h,013h,09ah,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,02bh,000h,000h,000h,000h	; e8cf  .........@.....+....
	defb 000h,031h,09fh,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,020h,000h,000h,000h,000h	; e8e3  .1.......@..... ....
	defb 000h,05ah,0a0h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,01ah,000h,000h,000h,000h	; e8f7  .Z.......@..........
	defb 000h,027h,0a7h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,00eh,000h,000h,000h,000h	; e90b  .'.......@..........
	defb 000h,031h,0a9h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,00bh,000h,000h,000h,000h	; e91f  .1.......@..........
	defb 000h,01dh,0b2h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; e933  .........@..........
	defb 000h,013h,0bfh,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,003h,000h,000h,000h,000h	; e947  .........@..........
	defb 000h,01dh,0d0h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,01ch,000h,000h,000h,000h	; e95b  .........@..........
	defb 000h,03bh,0d7h,001h,000h,001h,000h,000h,000h,040h,080h,000h,000h,000h,000h,006h,000h,000h,000h,000h	; e96f  .;.......@..........

; ----------------------------------------------------------------------
; DATOS ritmo_de_la_carrera: Por cada 256 metros: cuanto tardan los rivales en
;   cambiar de velocidad y lo que se le suma
;   0xe983..0xe9bf  (60 bytes)
DATA_ritmo_de_la_carrera:
	defb 002h,000h	; e983
	defb 002h,000h	; e985
	defb 002h,000h	; e987
	defb 005h,000h	; e989
	defb 005h,000h	; e98b
	defb 005h,000h	; e98d
	defb 005h,000h	; e98f
	defb 005h,000h	; e991
	defb 005h,000h	; e993
	defb 005h,000h	; e995
	defb 005h,000h	; e997
	defb 005h,000h	; e999
	defb 005h,000h	; e99b
	defb 005h,000h	; e99d
	defb 005h,000h	; e99f
	defb 005h,000h	; e9a1
	defb 005h,000h	; e9a3
	defb 005h,000h	; e9a5
	defb 005h,000h	; e9a7
	defb 005h,000h	; e9a9
	defb 005h,000h	; e9ab
	defb 005h,000h	; e9ad
	defb 005h,000h	; e9af
	defb 005h,000h	; e9b1
	defb 002h,000h	; e9b3
	defb 002h,000h	; e9b5
	defb 005h,001h	; e9b7
	defb 001h,001h	; e9b9
	defb 001h,001h	; e9bb
	defb 001h,001h	; e9bd

; ----------------------------------------------------------------------
; DATOS premios_por_puesto: Los cuarenta premios, en BCD entre 10: 50000 al
;   primero
;   0xe9bf..0xea0f  (80 bytes)
DATA_premios_por_puesto:
	defw 05000h,04000h,03500h,03000h,02500h,02000h,01500h,01000h,00900h,00800h	; e9bf
	defw 00700h,00700h,00600h,00600h,00500h,00500h,00400h,00400h,00300h,00300h	; e9d3
	defw 00200h,00200h,00200h,00200h,00200h,00100h,00100h,00100h,00100h,00100h	; e9e7
	defw 00050h,00050h,00050h,00050h,00050h,00000h,00000h,00000h,00000h,00000h	; e9fb

; ----------------------------------------------------------------------
; DATOS recorrido_de_los_rivales: Los obstaculos y las curvas (bit 7) juntos:
;   metro, tipo y un 0. Detras, relleno
;   0xea0f..0xeae0  (209 bytes)
DATA_recorrido_de_los_rivales:
	defb 025h,002h,002h,000h	; ea0f
	defb 0b1h,002h,002h,000h	; ea13
	defb 033h,003h,000h,000h	; ea17
	defb 0abh,003h,002h,000h	; ea1b
	defb 04bh,004h,005h,000h	; ea1f
	defb 027h,005h,003h,000h	; ea23
	defb 08ch,005h,081h,000h	; ea27
	defb 0a9h,005h,000h,000h	; ea2b
	defb 0dch,005h,080h,000h	; ea2f
	defb 0adh,006h,002h,000h	; ea33
	defb 0c2h,006h,082h,000h	; ea37
	defb 0f4h,006h,080h,000h	; ea3b
	defb 04dh,007h,005h,000h	; ea3f
	defb 0edh,007h,001h,000h	; ea43
	defb 083h,008h,008h,000h	; ea47
	defb 00fh,009h,007h,000h	; ea4b
	defb 046h,00ah,083h,000h	; ea4f
	defb 04ah,00bh,080h,000h	; ea53
	defb 0d5h,00bh,001h,000h	; ea57
	defb 061h,00ch,002h,000h	; ea5b
	defb 09eh,00ch,084h,000h	; ea5f
	defb 0eeh,00ch,080h,000h	; ea63
	defb 065h,00dh,006h,000h	; ea67
	defb 0e7h,00dh,008h,000h	; ea6b
	defb 038h,00eh,085h,000h	; ea6f
	defb 09ch,00eh,080h,000h	; ea73
	defb 035h,010h,002h,000h	; ea77
	defb 0c1h,010h,002h,000h	; ea7b
	defb 043h,011h,000h,000h	; ea7f
	defb 0bbh,011h,002h,000h	; ea83
	defb 05bh,012h,005h,000h	; ea87
	defb 037h,013h,003h,000h	; ea8b
	defb 0b0h,013h,081h,000h	; ea8f
	defb 0b9h,013h,000h,000h	; ea93
	defb 0d8h,013h,080h,000h	; ea97
	defb 0bdh,014h,002h,000h	; ea9b
	defb 0d2h,014h,082h,000h	; ea9f
	defb 004h,015h,080h,000h	; eaa3
	defb 05dh,015h,005h,000h	; eaa7
	defb 0fdh,015h,001h,000h	; eaab
	defb 093h,016h,008h,000h	; eaaf
	defb 01fh,017h,007h,000h	; eab3
	defb 056h,018h,083h,000h	; eab7
	defb 05ah,019h,080h,000h	; eabb
	defb 0e5h,019h,001h,000h	; eabf
	defb 071h,01ah,002h,000h	; eac3
	defb 026h,01bh,086h,000h	; eac7
	defb 062h,01bh,080h,000h	; eacb
	defb 00fh,027h,080h,000h	; eacf
	defb 00eh,027h,080h,000h	; ead3
	defb 0ffh,0ffh,0ffh,0ffh	; ead7
	defb 0ffh,0ffh,0ffh,0ffh	; eadb
	defb 000h	; eadf
