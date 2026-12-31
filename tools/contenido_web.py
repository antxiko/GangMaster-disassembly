#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Gang Master'
EDITOR = 'ASCII'
ANIO = 1983
REPOSITORIO = 'https://github.com/antxiko/Gang Master-disassembly'
SHA1 = '1ce1ebbb0f62224aa776c4523e2ef708154e7b52'
TAM = 16384
CODIGO = 12732
DATOS = 3652
RUTINAS = 30
INSTRUCCIONES = 294
COMENTARIOS = 294


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Gang Master</em> es un juego de ASCII de 1983 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Gang Master</em> is a 1983 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Gang Master - desensamblado comentado',
        'claim': 'Robar un banco <b>jugando a adivinar combinaciones</b>: con el guarda, con la alarma, con la caja fuerte y '
                 'hasta en el peaje. Est&aacute; en japon&eacute;s, y aqu&iacute; se cuenta <b>la aventura entera, '
                 'traducida</b>. Es <b>todo BASIC</b>.',
        'ficha': ['<b>ASCII, 1983</b>', 'de <b>S. Shigematsu</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Volcado <b>1ce1ebbb...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Gang Master - commented disassembly',
        'claim': 'Robbing a bank by <b>guessing combinations</b>: with the guard, the alarm, the safe and even at the toll '
                 'booth. It is in Japanese, and here <b>the whole adventure is told, translated</b>. It is <b>all BASIC</b>.',
        'ficha': ['<b>ASCII, 1983</b>', 'by <b>S. Shigematsu</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Dump <b>1ce1ebbb...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'how to play Hit & Blow', 'c&oacute;mo se juega al Hit & Blow'),
  ('THE-STORY.html',
   'LA-HISTORIA.html',
   'The story',
   'La historia',
   'every scene, translated, ending included',
   'todas las escenas, traducidas, con el final'),
  ('CAN-IT-BE-WON.html',
   'SE-PUEDE-GANAR.html',
   'Can it be won?',
   '&iquest;Se puede ganar?',
   'how often each test is solved',
   'cu&aacute;ntas veces se saca cada prueba'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the title screen and three tunes, in MP3',
   'la portada y tres m&uacute;sicas, en MP3')],
 [('SECRETS.html',
   'SECRETOS.html',
   'What was left inside',
   'Lo que se qued&oacute; dentro',
   'a date, a time and a piece of another game',
   'una fecha, una hora y un trozo de otro juego')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'portada.png'
