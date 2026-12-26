#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Don Quijote'
EDITOR = 'Dinamic'
ANIO = 1987
REPOSITORIO = 'https://github.com/antxiko/DonQuijote-disassembly'
SHA1 = '6f4cfadae11143c8146d7ab0e9ecdb1b1b75493c'
TAM = 96989
CODIGO = 4558
DATOS = 92431
RUTINAS = 370
INSTRUCCIONES = 2387
COMENTARIOS = 1337


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Don Quijote</em> es un juego de Aventuras AD y Dinamic de 1987 para MSX. Todos los derechos sobre el juego siguen '
       'siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Don Quijote</em> is a 1987 Aventuras AD / Dinamic game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Don Quijote - desensamblado comentado',
        'claim': 'Un hidalgo, una escalera con un escal&oacute;n suelto y un b&aacute;lsamo que cura la pierna. Aqu&iacute; '
                 'est&aacute; <b>el mapa de las dos partes para moverse por &eacute;l</b>, con sus 66 pantallas, <b>la '
                 'soluci&oacute;n entera</b> y todos los textos. Y sus fallos: <b>un molino que se qued&oacute; sin '
                 'descripci&oacute;n</b> y una segunda parte que se abre diciendo <b>LA SOPA</b>.',
        'ficha': ['Aventuras AD / Dinamic - <b>1987</b>',
                  'programa de <b>Egroj</b>',
                  'versi&oacute;n MSX de <b>Marcos Jour&oacute;n</b>',
                  'cinta de <b>dos caras</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 partes</b>, con clave',
                  'Volcado <b>6f4cfada...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada pantalla la dibuja <b>el propio juego</b>, ejecutado '
                 'en un emulador nuestro, llev&aacute;ndolo a cada sitio.'},
 'en': {'titulo': 'Don Quijote - commented disassembly',
        'claim': 'A gentleman, a staircase with a loose step and a balm that heals a leg. Here is <b>a map of both parts to move '
                 'around</b>, with its 66 screens, <b>the whole solution</b> and every text, translated. And its bugs: <b>a mill '
                 'left without a description</b> and a second part that opens if you say <b>THE SOUP</b>.',
        'ficha': ['Aventuras AD / Dinamic - <b>1987</b>',
                  'program by <b>Egroj</b>',
                  'MSX version by <b>Marcos Jour&oacute;n</b>',
                  '<b>two-sided</b> tape',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 parts</b>, with a password',
                  'Dump <b>6f4cfada...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every screen is drawn by <b>the game itself</b>, '
                 'run on an emulator of ours and taken to each place.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'how to talk to it, and what kills you',
   'c&oacute;mo se le habla, y lo que te mata'),
  ('PART-ONE.html',
   'PRIMERA-PARTE.html',
   'Part one',
   'Primera parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('PART-TWO.html',
   'SEGUNDA-PARTE.html',
   'Part two',
   'Segunda parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'both parts, order by order',
   'las dos partes, orden a orden'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'a beep, and that is all', 'un pitido, y ya est&aacute;'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it answers, translated', 'todo lo que contesta')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the mill, the soup and the stone you cannot climb',
   'el molino, la sopa y la piedra a la que no se sube')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'an adventure written in BASIC',
   'una aventura escrita en BASIC')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_de_carga.png'
