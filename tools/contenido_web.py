#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Kung Fu Master'
EDITOR = 'ASCII'
ANIO = 1984
REPOSITORIO = 'https://github.com/antxiko/KungFuMaster-disassembly'
SHA1 = 'c1dfc86c441e1128194f3ab490c94e29275b5df9'
TAM = 16384
CODIGO = 10713
DATOS = 5671
RUTINAS = 773
INSTRUCCIONES = 4850
COMENTARIOS = 2066


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Kung Fu Master</em> es un juego de Mass Tael para ASCII, de 1984 para MSX. Todos los derechos sobre el juego siguen '
       'siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Kung Fu Master</em> is a 1984 ASCII/Mass Tael game for the MSX. All rights in the game remain with their holders. '
       'This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Kung Fu Master - desensamblado comentado',
        'claim': 'Los rojos caen con el pu&ntilde;o y los azules, con la patada. Aqu&iacute; est&aacute; c&oacute;mo se pelea, '
                 '<b>d&oacute;nde salen los trozos de la llave</b>, que el juego no cuenta, y por qu&eacute; sus tres niveles '
                 'son en realidad uno solo.',
        'ficha': ['<b>ASCII, 1984</b>', 'hecho por <b>Mass Tael</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Volcado <b>c1dfc86c...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Kung Fu Master - commented disassembly',
        'claim': 'Reds fall to the punch and blues to the kick. Here is how the fighting works, <b>where the pieces of the key '
                 'turn up</b>, which the game never tells, and why its three levels are really just one.',
        'ficha': ['<b>ASCII, 1984</b>', 'made by <b>Mass Tael</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Dump <b>c1dfc86c...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the fight, the halls, the star and the knife',
   'la pelea, los salones, la estrella y el cuchillo'),
  ('THE-VASES.html', 'LAS-VASIJAS.html', 'The vases', 'Las vasijas', 'the key in three pieces', 'la llave en tres trozos'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'twelve, in MP3', 'doce, en MP3')],
 [('SECRETS.html',
   'SECRETOS.html',
   'Secrets',
   'Secretos',
   'where the key is, and a typo',
   'd&oacute;nde est&aacute; la llave, y una errata')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
