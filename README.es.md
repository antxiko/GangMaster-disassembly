# Gang Master - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Gang Master** (ASCII, 1983) para MSX, un cartucho de 16 KB.

- **100 %** del binario explicado: 12.732 bytes de programa y 3.652 de datos con nombre; ni un byte sin asignar.
- Las **294 líneas de BASIC** explicadas, 30 rutinas con nombre.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Todo el juego es BASIC, sin código máquina. En texto, en `src/gangmaster.bas`.
- La aventura entera, traducida: [LA HISTORIA](docs/es/LA-HISTORIA.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/Gang Master-disassembly/es/>
(en inglés: <https://antxiko.github.io/Gang Master-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `gangmaster.rom` (sha1 `1ce1ebbb...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
