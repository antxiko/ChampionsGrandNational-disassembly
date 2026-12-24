# Secrets and bugs

## The message for whoever copies it

Between the drawings and the program there are 144 bytes the game does not use for anything (0xB270). It is a sign for whoever looks inside the tape:

    ****************
       Champions
    Program ver 1.02
    (C) PONY INC.
    (P) M.Ichinoseki

    プログラム ヲ
     コピー シチャ イケナイヨ!
    ****************

The last part means **"You mustn't copy the program!"**. No instruction points there.

![the signature](imagenes/firma.png)

*There is also a signature among the sprites (0xB230). Of the 64, it is the only one nobody uses.*

## The missing obstacle

The high hedge with water, worth 2,000 points, is all there on the tape (0xDF26), sign included. It does not appear on the course.

![the 2,000-point obstacle](imagenes/obstaculo_4.png)

## FIGHT

![the sign](imagenes/fight.png) ![when it appears](imagenes/fight.gif)

If the points for the previous jump are still on screen when you fall, on remounting they are replaced by a "FIGHT" with a smiling face and its own sound (0xBB9E).

## Champions, down to the last

"YOU ARE CHAMPIONS !!" appears whatever your place. Between the finish and the message nobody checks which it is (0xDB25). It has been verified by finishing 40th, with zero bonus points.

## The horse that turns into a post

![the post](imagenes/cambiado.gif)

***The power has been left almost at zero by hand**, at the top of the jump.*

Falling from the very top takes 25 steps, and the table of drawings for the fall has 24 (0xE647). The 25th is read from the table next door: a piece of post appears instead of the horse. It can only happen if the power or the time runs out at that very moment.

## Smaller things

- **OBSTACE.** The word is misspelt (0xE133) and is not used. At the end of the list there is another, spelt properly, which is the one that appears.
- **One routine too many.** The one at 0xCE7E would remove the game's interrupt. Nobody calls it.
- **The dot** on the notes lasts twice as long: it is in [THE SOUND](THE-SOUND.html).
