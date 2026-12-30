# Under the hood

## Rebuilding the ROM

`make listado verify sanity` traces the program, writes the eight listings, reassembles them and checks that they give the ROM byte for byte.

| | |
|---|---|
| Code | 14,077 bytes |
| Named data | 116,995 bytes |
| Instructions | 6,452 |
| Commented | 2,606 (40.4%) |
| ... written by hand | 1,294 |
| ... automatic | 1,312 |

The automatic comments say which variable or field the instruction touches, taken from a list written by hand. The listings are commented in Spanish.

## The banks

| Bank | What it holds |
|---|---|
| 0 | the game, fixed at 0x4000 |
| 1 | the sound, the scores and the screens |
| 2 and 3 | the tiles of the five backgrounds |
| 4 | those of the boss and the workshop |
| 5 | those of the title, the palettes and the letters |
| 6 | the map and the workshop pictures |
| 7 | the sprites |

Banks 1 to 7 take turns at 0x8000 through `pon_banco` (0x7F16).

## The fight

There are 24 records of 32 bytes from 0xE000: the two robots, four shots for each and twelve other objects. The first byte is the type, and `mueve_todo` (0x5531) uses it to jump to one of 64 routines. Types below 0x20 prepare the record; add 0x20 and they start to move.

`reparte_sprites` (0x7E53) shares out 16 pairs of sprites among the records. One frame starts with the first record and the next with the last, so that if they do not all fit they flicker instead of the same ones always going missing.

The robots' drawings are copied whole to a part of video memory that is not shown. To animate them, `copia_figura` (0x66A5) asks the graphics chip to copy 128 bytes from one place to another.

## The backgrounds

Each screen is a table of words: nine bits for the tile, three for the bank and two to flip it. `pinta_casilla` (0x7A03) draws it straight, mirrored, upside down or turned. There are five backgrounds, and the 25 fights look different because **each has eight colours of its own**.

Compared with the running game, the 25 backgrounds and seven stretches of the map (6,912 tiles) match byte for byte what we draw from the ROM.

## Switching slots

To look at the other cartridges, this one has to be moved out of the way, and the program that does it cannot be inside it. `corre_en_ram` (0x4491) copies each routine to 0xDE40 and runs it there: `ram_busca_la_red` (0x44BC), `ram_llama_a_la_red` (0x450D), `ram_copia_con_dires` (0x4530) and `ram_busca_dires` (0x4555).

## The password

Four bytes: a random key, the experience, the parts and the sum of the three. The key starts a series of numbers (`azar`, 0x7767) that are added to the other three. Each byte is written with two letters that repeat two bits.

## What nobody uses

Four routines that nothing calls: `marca_puerta` (0x4E5C), `busca_tiro_mio` (0x584B), `da_a_un_tiro_suyo` (0x58FE) and `de_la_vram` (0x7872). We looked for their addresses all over the ROM.

The routine that plays a sound first checks variable 0xE42B to see whether it is muted. Nobody ever sets it to anything but zero.
