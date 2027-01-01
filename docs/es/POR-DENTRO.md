# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Código | 10.713 bytes |
| Datos | 5.671 bytes |
| Instrucciones | 4.850 |
| Comentadas | 2.066, el 42,6 % |
| Rutinas y etiquetas | 773 |
| sha1 del volcado | `c1dfc86c441e1128194f3ab490c94e29275b5df9` |

El listado reensambla en **el mismo cartucho, byte a byte**. De los comentarios, 116 están escritos a mano, además de los nombres de las rutinas; el resto dicen qué variable, qué dato o qué rutina es cada cosa. De las 773 etiquetas, 498 son pasos interiores con nombre automático: el de su rutina y un número.

## Los sprites

![los dibujos](../imagenes/figuras.png)

*Los 64 que hay cargados al empezar. Los huecos se llenan sobre la marcha: por ahí pasan los enemigos en sus cinco tamaños.*

El cartucho solo trae al maestro mirando a un lado. El otro **lo fabrica dándoles la vuelta** a los dibujos, punto a punto.

## Las cuentas, en la pantalla

Los puntos no están en ninguna variable. El juego **suma directamente sobre las cifras escritas en la pantalla**: lee el carácter, le suma, y si pasa de "9" se lleva una. Lo hace `suma_puntos` (0xA030). Los enemigos que faltan, los maestros y el tiempo van igual.

## Cinco sprites en una línea

El MSX solo pinta cuatro sprites por línea; el quinto desaparece. Pero el chip avisa de cuál se ha perdido, y el juego lo aprovecha: **lee ese aviso y cambia el orden**, para que no falte siempre el mismo.

## Lo único al azar

No hay azar de verdad. La llave y los trozos dependen de la columna del maestro. Lo demás va por cuentas.

## Lo que sobra

- Tres rutinas que nadie llama, en `9190`, `A30E` y `BCCB`. La última habría callado las otras dos voces.
- Diez bytes sueltos en `B1C8` que no lee nadie.

## Qué se ha comprobado

- La primera fase, entera y con las teclas, en el nivel normal y en el de arcade. La segunda, también entera, empezando en ella. El programa ensaya cada jugada en una copia de la máquina, cosa que un jugador no puede hacer.
- El resto de las fases las hemos leído, no jugado. Tampoco las partidas a dos ni el joystick.
- No está probado en un MSX de verdad.
