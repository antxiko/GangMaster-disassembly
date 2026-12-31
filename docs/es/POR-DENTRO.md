# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Líneas de BASIC | 294, todas explicadas |
| Bytes de programa | 12.732 |
| Todo lo demás | 3.652 bytes |
| Rutinas con nombre | 30 |
| sha1 del volcado | `1ce1ebbb0f62224aa776c4523e2ef708154e7b52` |

**No hay ni una instrucción en código máquina.** Todo el juego es un programa en MSX BASIC, que el MSX ejecuta directamente desde el cartucho.

El listado reensambla en el mismo cartucho, byte a byte. El programa en texto está en `src/gangmaster.bas`, y vuelto a convertir da los mismos bytes. Las notas van a veces por grupos: una para varias líneas seguidas.

## Los dibujos son guiones

Ninguna viñeta está guardada como imagen. Cada una es una **lista de órdenes**: una caja aquí, una raya allá, rellena esto. La rutina `dibuja_guion` (0xA5E5, línea 4480) las lee de la ROM y las dibuja una por una. Por eso se ve cómo se van pintando.

| Número | Qué hace |
|---|---|
| 200 | una caja llena |
| 201 | una caja vacía |
| 202 | rellena de color |
| 203 | un círculo |
| 204 | cambia de color |
| 205 | se coloca en un punto |
| 206 | una raya suelta |
| menos de 200 | otra raya, desde el último punto |
| 255 | se acabó |

Hay dieciséis guiones, el primero en `guion_guarda`, 0xB715. El coche entero son 84 bytes, y el avión, 82.

## Los sprites

![los sprites](../imagenes/sprites.png)

*Las fichas, la mano abierta y cerrada, las letras de la portada y las manchas que cruzan.*

## Qué se ha comprobado

- La aventura entera, de la portada al final, con las teclas en nuestro emulador.
- Un fallo en la primera prueba y otro en las puertas.
- No hemos probado los joysticks.
- No está probado en un MSX de verdad.
