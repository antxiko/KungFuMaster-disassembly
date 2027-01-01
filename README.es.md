# Kung Fu Master - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Kung Fu Master** (ASCII, 1984) para MSX, un cartucho de 16 KB.

- **100 %** del binario explicado: 10.713 bytes de código y 5.671 de datos con nombre; ni un byte sin asignar.
- **42,6 %** de las instrucciones comentadas, 773 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- La fase de la llave, jugada entera: [LAS VASIJAS](docs/es/LAS-VASIJAS.md).
- Dónde está el trozo de llave, y por qué los tres niveles son uno: [SECRETOS](docs/es/SECRETOS.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/KungFuMaster-disassembly/es/>
(en inglés: <https://antxiko.github.io/KungFuMaster-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `kungfumaster.rom` (sha1 `c1dfc86c...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
