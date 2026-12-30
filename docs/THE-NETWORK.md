# The network, the other cartridges and the copies

## THE LINKS

![the first screen](imagenes/presenta.png)

The only signature in the cartridge is **THE LINKS PRESENTS**. It was a service reached by telephone with a user number and a password, and it had its own MSX adapter: the NGA cartridge.

*Girly Block* looks for that adapter in the other slots when switched on. If it finds it, the **LINKS** option of the menu hands over control:

![The Links entry screen](imagenes/red.png)

*The game in our emulator with the NGA II ROM in the other slot. This screen belongs to the adapter, not to the game. The Japanese line says: "If you mistype, move the cursor".*

Before that it leaves a record: `CMP001`, the score, the experience and the parts of the robot. On the way back it reads another record like it, builds an opponent from it and starts a fight in which **the machine drives it**. So you fought another person's robot, not the person. *From the connection onwards this is only read: we could not get past that screen.*

Without the adapter, the LINKS option does nothing.

## It saves your game inside another game

The cartridge also looks in the other slots for one with the letters `THE ` in a particular place. We looked at every MSX ROM we have and only two match: one from 2009, which cannot be it, and ***Dires - Giger Loop*** (Bothtec, 1987), which in that very place has its own **THE LINKS PRESENTS**.

The *Dires* cartridge has some memory to save its game. *Girly Block* uses a gap in it: it leaves the mark `G.B.` and stores the robot every time you leave a garage. Later, PASSWORD gets it back **without asking for the password**.

*Checked in our emulator with both ROMs in place: the robot is saved and recovered.* Nothing on screen tells you this happens.

## Who made it

The name of the file in circulation says Telenet Japan, and some credit it to Compile. **The ROM names neither**, and it has no credits, authors or year: the 1988 comes from the name of the file.

What can be measured is the sound engine: **1,562 of its bytes are identical to those of the engine in *Golvellius***, by Compile, in pieces of 12 bytes or more. Of all the original MSX ROMs we have, no other game comes as close. So that engine is Compile's. Who wrote the rest, the ROM does not say.

## The dumps

- **The cartridge**: 131,072 bytes, 16 KB ASCII MegaROM. The eight sums it carries add up, so it is complete.
- **Four disks**, copies of the cartridge made by enthusiasts. The game is the same on all four, split into eight files, and only three bytes change: the routine that switches banks (0x7F19) calls another one in memory. The disks differ only in how they start. With that change the sum of the first bank no longer adds up, so the first screen should come out red. *That last part is worked out, not run.*
- We found no translations or altered versions.
