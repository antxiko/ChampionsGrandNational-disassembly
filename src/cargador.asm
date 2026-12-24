; GN, el cargador en BASIC de Champions - Grand National (Pony Inc., 1984)
; Generado por tools/basic.py

	org 08001h

; 100 '*****************************    <- el rotulo: comentarios, solo se ven con LIST
	defw 08026h,100	;8001
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,000h	;8005
; 110 '*         CHAMPIONS@        *
	defw 0804bh,110	;8026
	defb 03ah,08fh,0e6h,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,043h,048h,041h,04dh,050h,049h,04fh,04eh,053h,040h,020h,020h,020h,020h,020h,020h,020h,020h,02ah,000h	;802a
; 120 '*Copyright(C)1984byPONY INC.*    <- el copyright del juego
	defw 08070h,120	;804b
	defb 03ah,08fh,0e6h,02ah,043h,06fh,070h,079h,072h,069h,067h,068h,074h,028h,043h,029h,031h,039h,038h,034h,062h,079h,050h,04fh,04eh,059h,020h,049h,04eh,043h,02eh,02ah,000h	;804f
; 130 '*  Written by M.Ichinoseki  *    <- quien lo firma
	defw 08095h,130	;8070
	defb 03ah,08fh,0e6h,02ah,020h,020h,057h,072h,069h,074h,074h,065h,06eh,020h,062h,079h,020h,04dh,02eh,049h,063h,068h,069h,06eh,06fh,073h,065h,06bh,069h,020h,020h,02ah,000h	;8074
; 140 '*  (C)1984 EMBASSY PICTURES *    <- la productora de la pelicula
	defw 080bah,140	;8095
	defb 03ah,08fh,0e6h,02ah,020h,020h,028h,043h,029h,031h,039h,038h,034h,020h,045h,04dh,042h,041h,053h,053h,059h,020h,050h,049h,043h,054h,055h,052h,045h,053h,020h,02ah,000h	;8099
; 150 '*        ALL RIGHTS RESERVED*
	defw 080dfh,150	;80ba
	defb 03ah,08fh,0e6h,02ah,020h,020h,020h,020h,020h,020h,020h,020h,041h,04ch,04ch,020h,052h,049h,047h,048h,054h,053h,020h,052h,045h,053h,045h,052h,056h,045h,044h,02ah,000h	;80be
; 160 '*              1984.8.21    *    <- la fecha
	defw 08104h,160	;80df
	defb 03ah,08fh,0e6h,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,031h,039h,038h,034h,02eh,038h,02eh,032h,031h,020h,020h,020h,020h,02ah,000h	;80e3
; 170 '*              K35X5068     *    <- la referencia
	defw 08129h,170	;8104
	defb 03ah,08fh,0e6h,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04bh,033h,035h,058h,035h,030h,036h,038h,020h,020h,020h,020h,020h,02ah,000h	;8108
; 180 '*       @@           PONYCA *
	defw 0814eh,180	;8129
	defb 03ah,08fh,0e6h,02ah,020h,020h,020h,020h,020h,020h,020h,040h,040h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,050h,04fh,04eh,059h,043h,041h,020h,02ah,000h	;812d
; 190 '*****************************
	defw 08173h,190	;814e
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,000h	;8152
; 200 '
	defw 0817bh,200	;8173
	defb 03ah,08fh,0e6h,000h	;8177
; 210 CLEAR  100,&H87FF    <- 100 bytes para cadenas, y la memoria del BASIC acaba en 0x87FF: de ahi en adelante, para el juego
	defw 08188h,210	;817b
	defb 092h,020h,00fh,064h,02ch,00ch,0ffh,087h,000h	;817f
; 220 SCREEN  0,2,0:COLOR  15,1,1:CLS    <- texto, sprites de 16 x 16 y sin ruido de teclas; blanco sobre negro
	defw 0819fh,220	;8188
	defb 0c5h,020h,011h,02ch,013h,02ch,011h,03ah,0bdh,020h,00fh,00fh,02ch,012h,02ch,012h,03ah,09fh,000h	;818c
; 230 WIDTH  40:KEY  OFF    <- 40 columnas y sin la linea de las teclas de funcion
	defw 081ach,230	;819f
	defb 0a0h,020h,00fh,028h,03ah,0cch,020h,0ebh,000h	;81a3
; 290 LOCATE  6,10:PRINT "** Cargando el programa **"    <- en espaniol: la cinta es de una edicion para Espania
	defw 081d5h,290	;81ac
	defb 0d8h,020h,017h,02ch,00fh,00ah,03ah,091h,022h,02ah,02ah,020h,043h,061h,072h,067h,061h,06eh,064h,06fh,020h,065h,06ch,020h,070h,072h,06fh,067h,072h,061h,06dh,061h,020h,02ah,02ah,022h,000h	;81b0
; 300 LOCATE  0,22
	defw 081e0h,300	;81d5
	defb 0d8h,020h,011h,02ch,00fh,016h,000h	;81d9
; 310 BLOAD "CAS:",R    <- carga el fichero que va detras y salta a su arranque, 0xB300
	defw 081eeh,310	;81e0
	defb 0cfh,022h,043h,041h,053h,03ah,022h,02ch,052h,000h	;81e4

; El final del programa (dos ceros) y el relleno con el que se graba
	defs 11	;81ee
