# Secretos y fallos

## El mensaje para quien copie

Entre los dibujos y el programa hay 144 bytes que el juego no usa para nada (0xB270). Es un letrero para quien mire la cinta por dentro:

    ****************
       Champions
    Program ver 1.02
    (C) PONY INC.
    (P) M.Ichinoseki

    プログラム ヲ
     コピー シチャ イケナイヨ!
    ****************

Lo de abajo quiere decir **«¡No se puede copiar el programa!»**. Ninguna instrucción apunta ahí.

![la firma](../imagenes/firma.png)

*También hay una firma entre los sprites (0xB230). De los 64, es el único que no usa nadie.*

## El obstáculo que falta

El seto alto con agua, de 2.000 puntos, está entero en la cinta (0xDF26), con su cartel y todo. No sale en el recorrido.

![el obstáculo de 2.000](../imagenes/obstaculo_4.png)

## FIGHT

![el cartel](../imagenes/fight.png) ![cuándo sale](../imagenes/fight.gif)

Si al caerse todavía están en pantalla los puntos del salto anterior, al volver a montar se cambian por un «FIGHT» con una cara sonriente y su propio sonido (0xBB9E).

## Campeones, hasta el último

«YOU ARE CHAMPIONS !!» sale en cualquier puesto. Entre la meta y el letrero nadie mira cuál es (0xDB25). Se ha comprobado llegando el 40.º, con cero puntos de premio.

## El caballo que se vuelve poste

![el poste](../imagenes/cambiado.gif)

***La fuerza se ha dejado casi a cero a mano**, en lo más alto del salto.*

Caerse desde lo más alto necesita 25 pasos, y la tabla de dibujos de la caída tiene 24 (0xE647). El 25 se lee de la tabla de al lado: sale un trozo de poste en lugar del caballo. Solo puede pasar si la fuerza o el tiempo se acaban justo en ese momento.

## Cosas menores

- **OBSTACE.** El letrero está mal escrito (0xE133) y no se usa. Al final de la lista hay otro bien escrito, que es el que sale.
- **Una rutina de más.** La de 0xCE7E quitaría la interrupción del juego. No la llama nadie.
- **El puntillo** de las notas dura el doble: está en [EL SONIDO](EL-SONIDO.html).
