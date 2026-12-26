"""El BASIC del MSX, del formato con fichas (tokens) de la memoria a texto. No sabe nada de ningun juego.

lineas(m, desde) recorre un programa tal como esta en la memoria: enlace a la linea siguiente (2 bytes), numero (2), fichas y un 0; acaba con un
enlace a 0. Devuelve [(direccion, numero, bytes de la linea con su 0, texto)].
"""
import struct
import sys

FICHAS = dict(zip(range(0x81, 0xDA), """END FOR NEXT DATA INPUT DIM READ LET GOTO RUN IF RESTORE GOSUB RETURN REM STOP PRINT CLEAR LIST NEW ON WAIT DEF POKE CONT CSAVE
CLOAD OUT LPRINT LLIST CLS WIDTH ELSE TRON TROFF SWAP ERASE ERROR RESUME DELETE AUTO RENUM DEFSTR DEFINT DEFSNG DEFDBL LINE OPEN FIELD GET PUT CLOSE LOAD
MERGE FILES LSET RSET SAVE LFILES CIRCLE COLOR DRAW PAINT BEEP PLAY PSET PRESET SOUND SCREEN VPOKE SPRITE VDP BASE CALL TIME KEY MAX MOTOR BLOAD BSAVE
DSKO$ SET NAME KILL IPL COPY CMD LOCATE""".split()))
FICHAS.update(dict(zip(range(0xD9, 0xFD), "TO THEN TAB( STEP USR FN SPC( NOT ERL ERR STRING$ USING INSTR ' VARPTR CSRLIN ATTR$ DSKI$ OFF INKEY$ POINT > = < + - * / ^ AND OR XOR EQV IMP MOD \\".split())))
FUNCIONES = dict(zip(range(0x81, 0xB1), """LEFT$ RIGHT$ MID$ SGN INT ABS SQR RND SIN LOG EXP COS TAN ATN FRE INP POS LEN STR$ VAL ASC CHR$ PEEK VPEEK SPACE$ OCT$ HEX$
LPOS BIN$ CINT CSNG CDBL FIX STICK STRIG PDL PAD DSKF FPOS CVI CVS CVD EOF LOC LOF MKI$ MKS$ MKD$""".split()))


def _bcd(b):
    """Un numero en coma flotante del MSX: exponente en exceso de 64 y cifras BCD."""
    if not b[0]:
        return "0"
    e, dig = (b[0] & 0x7F) - 64, b[1:].hex()
    d = dig.rstrip("0")
    if e <= 0:
        s = "." + "0" * -e + d
    elif e >= len(d):
        s = d + "0" * (e - len(d))
    else:
        s = d[:e] + "." + d[e:]
    return ("-" if b[0] & 0x80 else "") + s


def texto(b):
    """Las fichas de una linea, sin el 0 del final."""
    o, i, comillas, crudo = "", 0, False, False
    while i < len(b):
        c = b[i]
        if comillas or crudo:
            if c == 0x22:
                comillas = not comillas if not crudo else comillas
            if crudo == "DATA" and c == 0x3A:
                crudo = False
            o += chr(c) if 32 <= c < 127 else "\\x%02X" % c
            i += 1
        elif c == 0x22:
            comillas, o, i = True, o + '"', i + 1
        elif c == 0x0B:
            o, i = o + "&O%o" % struct.unpack_from("<H", b, i + 1)[0], i + 3
        elif c == 0x0C:
            o, i = o + "&H%X" % struct.unpack_from("<H", b, i + 1)[0], i + 3
        elif c == 0x0D:                                        # un numero de linea que ya es una direccion: RUN lo ha resuelto
            o, i = o + "@%04X" % struct.unpack_from("<H", b, i + 1)[0], i + 3
        elif c == 0x0E:
            o, i = o + "%d" % struct.unpack_from("<H", b, i + 1)[0], i + 3
        elif c == 0x0F:
            o, i = o + "%d" % b[i + 1], i + 2
        elif 0x11 <= c <= 0x1A:
            o, i = o + str(c - 0x11), i + 1
        elif c == 0x1C:
            o, i = o + "%d" % struct.unpack_from("<h", b, i + 1)[0], i + 3
        elif c == 0x1D:
            o, i = o + _bcd(b[i + 1:i + 5]) + "!", i + 5
        elif c == 0x1F:
            o, i = o + _bcd(b[i + 1:i + 9]) + "#", i + 9
        elif c == 0x3A and b[i + 1:i + 3] == b"\x8f\xe6":
            o, i, crudo = o + "'", i + 3, True
        elif c == 0x3A and b[i + 1:i + 2] == b"\xa1":
            o, i = o + "ELSE", i + 2
        elif c == 0xFF:
            o, i = o + FUNCIONES.get(b[i + 1], "\\xFF%02X" % b[i + 1]), i + 2
        elif c >= 0x81:
            t = FICHAS.get(c, "\\x%02X" % c)
            crudo = {"DATA": "DATA", "REM": True}.get(t, False)
            o, i = o + t, i + 1
        else:
            o, i = o + (chr(c) if c >= 32 else "\\x%02X" % c), i + 1
    return o


def lineas(m, desde=0x8001):
    out, p = [], desde
    while m[p] | m[p + 1] << 8:
        sig, num = struct.unpack_from("<HH", m, p)
        q = p + 4
        while m[q]:                                            # un 0 dentro de un numero no acaba la linea
            q += {0x0B: 3, 0x0C: 3, 0x0D: 3, 0x0E: 3, 0x0F: 2, 0x1C: 3, 0x1D: 5, 0x1F: 9, 0xFF: 2}.get(m[q], 1)
        out.append((p, num, bytes(m[p:q + 1]), texto(bytes(m[p + 4:q]))))
        p = sig if sig == q + 1 else q + 1
    return out


if __name__ == "__main__":
    ruta, carga, desde = sys.argv[1], int(sys.argv[2], 0), int(sys.argv[3], 0)
    d = open(ruta, "rb").read()
    mem = bytearray(65536)
    mem[carga:carga + len(d)] = d
    for a, n, b, t in lineas(mem, desde):
        print("%04X %5d %s" % (a, n, t))
