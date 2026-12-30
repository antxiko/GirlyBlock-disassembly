#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Girly Block'
EDITOR = 'The Links'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/GirlyBlock-disassembly'
SHA1 = 'bb99fe7702733ab0f9e8856e91f5ddcb55d30b5f'
TAM = 131072
CODIGO = 14077
DATOS = 116995
RUTINAS = 791
INSTRUCCIONES = 6452
COMENTARIOS = 2606


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Girly Block</em> es un juego de The Links de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Girly Block</em> is a The Links (1988) game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Girly Block - desensamblado comentado',
        'claim': 'Monta un robot con cuatro piezas y &aacute;brete paso, combate a combate, hasta Omega. Aqu&iacute; '
                 'est&aacute;n <b>el mapa entero</b>, <b>los 140 contrarios de cada edificio</b> y <b>todas las piezas</b>. Y lo '
                 'que no se cuenta jugando: <b>una defensa que no defiende</b>, <b>unos puntos que bajan con la experiencia</b> '
                 'y <b>una partida que se guarda, sin avisar, dentro de otro juego</b>.',
        'ficha': ['<b>The Links</b>', '<b>1988</b>', '<b>128 KB</b>', '<b>MSX2</b>', 'Volcado <b>bb99fe77...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Girly Block - commented disassembly',
        'claim': 'Build a robot from four parts and fight your way, one bout at a time, up to Omega. Here are <b>the whole '
                 'map</b>, <b>the 140 opponents, building by building</b>, and <b>every part</b>. And what you never learn by '
                 'playing: <b>a defence that does not defend</b>, <b>a score that drops with experience</b> and <b>a game that '
                 'quietly saves itself inside another game</b>.',
        'ficha': ['<b>The Links</b>', '<b>1988</b>', '<b>128 KB</b>', '<b>MSX2</b>', 'Dump <b>bb99fe77...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the controls, the bars, the modes and the endings',
   'los mandos, las barras, los modos y los finales'),
  ('THE-ROBOT.html',
   'EL-ROBOT.html',
   'The robot',
   'El robot',
   'the four parts, and what each one really does',
   'las cuatro piezas, y lo que hace de verdad cada una'),
  ('THE-MAP.html',
   'EL-MAPA.html',
   'The map',
   'El mapa',
   'the whole of it, with the 25 fights and the six garages',
   'entero, con los 25 combates y los seis garajes'),
  ('THE-OPPONENTS.html',
   'LOS-CONTRARIOS.html',
   'The opponents',
   'Los contrarios',
   'the robots, the ball, the worm and Omega',
   'los robots, la bola, el gusano y Omega'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'eleven tunes and nineteen effects, in MP3',
   'once m&uacute;sicas y diecinueve efectos, en MP3')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the useless defence, the odd score, passwords and unused drawings',
   'la defensa in&uacute;til, los puntos raros, las claves y los dibujos sin usar'),
  ('THE-NETWORK.html',
   'LA-RED.html',
   'The network and the copies',
   'La red y las copias',
   'the modem mode, the save inside another game, who made it and the other dumps',
   'el modo por m&oacute;dem, la partida dentro de otro juego, qui&eacute;n lo hizo y los otros volcados')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the ROM, the object records and the slot switching',
   'rehacer la ROM, las fichas de los objetos y los cambios de ranura')]]

VIEJAS = {}

LOGOTIPO = 'logotipo.png'
