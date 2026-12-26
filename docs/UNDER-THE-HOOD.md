# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `quijote_a.tsx` (54,629 bytes, sha1 `6f4cfadae11143c8146d7ab0e9ecdb1b1b75493c`) and `quijote_b.tsx` (51,818 bytes, sha1 `80b313df019fb379066e0b780764f297ceeb7972`):

    make              # trace, listings, the tapes rebuilt byte for byte and checks
    make test         # the listing's tests
    make test_juego   # the game's tests, with both solutions (they need gcc and an MSX BIOS)
    make web          # the pages, with Jekyll

`make verify` reassembles the 25 listings, rebuilds both sides from them and compares them whole with the originals.

## The numbers

| | |
|---|---|
| bytes in the 25 listings | 96,989 |
| of them, code | 4,558 |
| and data, named | 92,431 |
| unidentified bytes | 0 |
| instructions | 2,387 |
| commented instructions | 1,337 (56.0%) |
| routines and labels | 370 |

It has not been tried on a real MSX.

## It is a BASIC program

**The whole adventure is written in BASIC**: 340 lines in part one and 301 in part two (`programa_a.asm` and `programa_b.asm`, with every line decoded). Each place has its own, starting at its number times a hundred: the library is place 1 and runs from 100 to 110.

There are three things BASIC does not do well, and for those there is machine code:

| | |
|---|---|
| The engine (0x7000) | writes the texts, understands the sentence and moves the objects. BASIC calls it with ten USRs |
| The drawer (0xD956 on side A, 0xD800 on side B) | makes the pictures |
| The ones that look for RAM and put everything in place | |

| Routine | | |
|---|---|---|
| `escribe` (0x702D) | `motor_a.asm`, `motor_b.asm` | writing a text |
| `lee_frase` (0x712F) | `motor_a.asm`, `motor_b.asm` | reading the sentence |
| `busca_palabra` (0x72F7) | `motor_a.asm`, `motor_b.asm` | looking up a word |
| `describe` (0x7457) | `motor_a.asm`, `motor_b.asm` | describing the place |
| `coge` (0x75E7) | `motor_a.asm`, `motor_b.asm` | taking an object |
| `a_ver_si_cabe` (0x760A) | `motor_a.asm`, `motor_b.asm` | the weight limit |
| `deja` (0x764B) | `motor_a.asm`, `motor_b.asm` | dropping an object |
| `puente_usr0` (0xDF59) | `dibuja_a.asm`, `dibuja_b.asm` | the bridge for the first USR |
| `pon_el_motor` (0xDF67) | `dibuja_a.asm`, `dibuja_b.asm` | opening the engine's window |
| `pon_el_basic` (0xDF73) | `dibuja_a.asm`, `dibuja_b.asm` | going back to BASIC |
| `arranca` (0x88E3) | `arranca_a.asm`, `arranca_b.asm` | starting a BASIC program |
| `a_la_vram` (0x8831) | `pantalla.asm` | the loading screen, to VRAM |

## Other curiosities

- **The drawer writes lines of BASIC for BASIC.** Each picture is a list of orders. The program turns them into text, something like `(x,y)-(x,y),,BF`, and calls the PAINT, LINE, CIRCLE and PSET routines of BASIC itself. That is why it is slow and you can watch it being done.
- **The pictures are put together from pieces.** There are 17 in each part. The trees are a single one, painted in eight places.
- **The program changes itself.** Line 3 is a GOTO, and line 90 writes over it the line number of the place you are in.
- **The pictures live under the BIOS and the texts under BASIC**, in memory that is not normally seen. Little bridges of code open and close those windows on every call (0xDF59).
- **A system of its own.** The house's later adventures use DAAD, which has nothing to do with this.
