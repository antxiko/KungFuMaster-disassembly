# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| Code | 10,713 bytes |
| Data | 5,671 bytes |
| Instructions | 4,850 |
| Commented | 2,066, 42.6% |
| Routines and labels | 773 |
| sha1 of the dump | `c1dfc86c441e1128194f3ab490c94e29275b5df9` |

The listing reassembles into **the same cartridge, byte for byte**. Of the comments, 116 are written by hand, on top of the routine names; the rest say which variable, which data or which routine each thing is. Of the 773 labels, 498 are inner steps with an automatic name: their routine's plus a number.

## The sprites

![the drawings](imagenes/figuras.png)

*The 64 loaded at the start. The gaps are filled on the fly: that is where the enemies go, in their five sizes.*

The cartridge only carries the master facing one way. The other **is made by mirroring** the drawings, dot by dot.

## Sums done on the screen

The score is not in any variable. The game **adds straight onto the digits written on the screen**: it reads the character, adds to it, and carries one if it goes past "9". `suma_puntos` (0xA030) does it. Enemies left, masters and time work the same way.

## Five sprites on a line

The MSX shows only four sprites per line; the fifth vanishes. But the chip reports which one was lost, and the game uses that: **it reads the report and changes the order**, so that it is not always the same one missing.

## The only chance

There is no real randomness. The key and its pieces depend on the master's column. Everything else runs on counters.

## Left over

- Three routines nobody calls, at `9190`, `A30E` and `BCCB`. The last one would have silenced the other two voices.
- Ten loose bytes at `B1C8` that nobody reads.

## What has been checked

- The first phase, complete and with the keys, at the normal and arcade levels. The second one, complete too, starting in it. The program tries each move on a copy of the machine, which a player cannot do.
- The remaining phases we have read, not played. The same goes for two-player games and the joystick.
- It has not been tested on a real MSX.
