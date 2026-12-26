# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `quijote_a.tsx` (54.629 bytes, sha1 `6f4cfadae11143c8146d7ab0e9ecdb1b1b75493c`) y `quijote_b.tsx` (51.818 bytes, sha1 `80b313df019fb379066e0b780764f297ceeb7972`):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego, con las dos soluciones (necesitan gcc y una BIOS de MSX)
    make web          # las páginas, con Jekyll

`make verify` reensambla los 25 listados, monta con ellos las dos caras y las compara enteras con las originales.

## Las cifras

| | |
|---|---|
| bytes en los 25 listados | 96.989 |
| de ellos, código | 4.558 |
| y datos, con nombre | 92.431 |
| bytes sin identificar | 0 |
| instrucciones | 2.387 |
| instrucciones comentadas | 1.337 (56,0 %) |
| rutinas y etiquetas | 370 |

No se ha probado en un MSX de verdad.

## Es un programa en BASIC

**La aventura entera está escrita en BASIC**: 340 líneas en la primera parte y 301 en la segunda (`programa_a.asm` y `programa_b.asm`, con cada línea descifrada). Cada sitio tiene las suyas, que empiezan en su número por cien: la biblioteca es el sitio 1 y va de la 100 a la 110.

El BASIC no sabe hacer bien tres cosas, y para eso hay código máquina:

| | |
|---|---|
| El motor (0x7000) | escribe los textos, entiende la frase y mueve los objetos. El BASIC lo llama con diez USR |
| El que dibuja (0xD956 en la cara A, 0xD800 en la B) | hace los dibujos |
| Los que buscan la RAM y colocan cada cosa | |

| Rutina | | |
|---|---|---|
| `escribe` (0x702D) | `motor_a.asm`, `motor_b.asm` | escribir un texto |
| `lee_frase` (0x712F) | `motor_a.asm`, `motor_b.asm` | leer la frase |
| `busca_palabra` (0x72F7) | `motor_a.asm`, `motor_b.asm` | buscar una palabra |
| `describe` (0x7457) | `motor_a.asm`, `motor_b.asm` | describir el sitio |
| `coge` (0x75E7) | `motor_a.asm`, `motor_b.asm` | coger un objeto |
| `a_ver_si_cabe` (0x760A) | `motor_a.asm`, `motor_b.asm` | el límite de peso |
| `deja` (0x764B) | `motor_a.asm`, `motor_b.asm` | dejar un objeto |
| `puente_usr0` (0xDF59) | `dibuja_a.asm`, `dibuja_b.asm` | el puente del primer USR |
| `pon_el_motor` (0xDF67) | `dibuja_a.asm`, `dibuja_b.asm` | abrir la ventana del motor |
| `pon_el_basic` (0xDF73) | `dibuja_a.asm`, `dibuja_b.asm` | volver al BASIC |
| `arranca` (0x88E3) | `arranca_a.asm`, `arranca_b.asm` | arrancar un programa en BASIC |
| `a_la_vram` (0x8831) | `pantalla.asm` | la pantalla de carga, a la VRAM |

## Otras curiosidades

- **El que dibuja le escribe líneas de BASIC al BASIC.** Cada dibujo es una lista de órdenes. El programa las convierte en texto, algo como `(x,y)-(x,y),,BF`, y llama a las rutinas PAINT, LINE, CIRCLE y PSET del propio BASIC. Por eso va despacio y se ve cómo se hace.
- **Los dibujos se montan con trozos.** Hay 17 en cada parte. Los árboles son uno solo, que se pinta en ocho sitios.
- **El programa se cambia a sí mismo.** La línea 3 es un GOTO, y la 90 le escribe encima el número de la línea del sitio donde estás.
- **Los dibujos viven debajo de la BIOS y los textos debajo del BASIC**, en la memoria que normalmente no se ve. Unos puentes de código abren y cierran esas ventanas en cada llamada (0xDF59).
- **Un sistema propio.** Las aventuras siguientes de la casa usan DAAD, que no tiene nada que ver con esto.
