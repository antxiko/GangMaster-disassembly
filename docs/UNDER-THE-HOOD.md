# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| Lines of BASIC | 294, all explained |
| Bytes of program | 12,732 |
| Everything else | 3,652 bytes |
| Named routines | 30 |
| sha1 of the dump | `1ce1ebbb0f62224aa776c4523e2ef708154e7b52` |

**There isn't a single machine code instruction.** The whole game is an MSX BASIC program that the MSX runs straight from the cartridge.

The listing reassembles into the same cartridge, byte for byte. The program as text is in `src/gangmaster.bas`, and converted back it gives the same bytes. The notes sometimes cover a run of lines. They are in Spanish.

## The pictures are scripts

No scene is stored as an image. Each is a **list of orders**: a box here, a line there, fill this in. The routine `dibuja_guion` (0xA5E5, line 4480) reads them from the ROM and draws them one by one. That is why you see them being painted.

| Number | What it does |
|---|---|
| 200 | a filled box |
| 201 | an empty box |
| 202 | fill with colour |
| 203 | a circle |
| 204 | change colour |
| 205 | move to a point |
| 206 | a single line |
| under 200 | another line, from the last point |
| 255 | done |

There are sixteen scripts, the first at `guion_guarda`, 0xB715. The whole car takes 84 bytes, and the plane 82.

## The sprites

![the sprites](imagenes/sprites.png)

*The pieces, the hand open and closed, the letters of the title and the streaks that cross it.*

## What we checked

- The whole adventure, from the title screen to the ending, with the keys on our emulator.
- A failure in the first test and another at the doors.
- We haven't tried the joysticks.
- It has not been tried on a real MSX.
