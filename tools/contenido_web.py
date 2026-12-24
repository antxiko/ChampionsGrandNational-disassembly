#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Champions - Grand National'
EDITOR = 'Pony'
ANIO = 1984
REPOSITORIO = 'https://github.com/antxiko/ChampionsGrandNational-disassembly'
SHA1 = '29e573f4df2503f96c065329220435f16058cb6b'
TAM = 23264
CODIGO = 9968
DATOS = 13296
RUTINAS = 441
INSTRUCCIONES = 4835
COMENTARIOS = 2323


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Champions - Grand National</em> es un juego de Pony de 1984, con la marca Ponyca, para MSX. Todos los derechos sobre '
       'el juego siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la '
       'imagen del original no se distribuye.',
 'en': '<em>Champions - Grand National</em> is a 1984 Pony (Ponyca) game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Champions - Grand National - desensamblado comentado',
        'claim': 'Una carrera de caballos de 7.220 metros, con 30 obst&aacute;culos y 39 rivales. Aqu&iacute; est&aacute; entera '
                 'y comentada, con el recorrido, desde d&oacute;nde se salta cada obst&aacute;culo y <b>una carrera jugada sin '
                 'un solo fallo</b>. Y sus secretos: <b>un mensaje para quien copie el programa</b>, un obst&aacute;culo de '
                 '2.000 puntos que no sale nunca y un caballo que se convierte en poste.',
        'ficha': ['Pony, marca Ponyca - <b>(c) 1984</b>',
                  'por <b>M. Ichinoseki</b>',
                  'cinta de <b>23.838 bytes</b>',
                  '<b>MSX</b>',
                  'Volcado <b>29e573f4...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un Z80 escrito en Python, y las carreras est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': 'Champions - Grand National - commented disassembly',
        'claim': 'A 7,220-metre horse race with 30 obstacles and 39 rivals. Here it is whole and commented, with the course, '
                 'where to jump each obstacle from and <b>a race run without a single fault</b>. And its secrets: <b>a message '
                 'for whoever copies the program</b>, a 2,000-point obstacle that never appears and a horse that turns into a '
                 'post.',
        'ficha': ['Pony, Ponyca label - <b>(c) 1984</b>',
                  'by <b>M. Ichinoseki</b>',
                  '<b>23,838-byte</b> tape',
                  '<b>MSX</b>',
                  'Dump <b>29e573f4...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on a Z80 written in Python, and the races are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'how to ride, the whip, the rivals and the points',
   'c&oacute;mo se corre, el l&aacute;tigo, los rivales y los puntos'),
  ('THE-OBSTACLES.html',
   'LOS-OBSTACULOS.html',
   'The obstacles',
   'Los obst&aacute;culos',
   'all nine, where to jump from, the course and the bends',
   'los nueve, desde d&oacute;nde se saltan, el recorrido y las curvas'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the horses, the trees and the screens',
   'los caballos, los &aacute;rboles y las pantallas'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'five tunes and 35 effects, in MP3',
   'cinco m&uacute;sicas y 35 efectos, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, and who signs it',
   'todo lo que escribe, traducido, y qui&eacute;n lo firma')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the hidden message, the missing obstacle and the horse that turns into a post',
   'el mensaje escondido, el obst&aacute;culo que falta y el caballo que se vuelve poste')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the tape, the race loop, the scroll and the memory',
   'rehacer la cinta, el bucle de la carrera, el movimiento y la memoria')]]

VIEJAS = {}

LOGOTIPO = 'titulo.png'
