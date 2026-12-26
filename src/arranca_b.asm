; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - pone en marcha el BASIC que carga (QUIJ2, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x088e3


; ======================================================================
; CODIGO 0x88e3..0x88f7  (20 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El fichero trae un programa en BASIC en fichas y este trozo, que lo pone en 0x8000 y lo echa a andar.
; ----------------------------------------------------------------------
arranca:
	ld hl,08800h		;88e3   ; el programa, donde lo deja la cinta
	ld de,08000h		;88e6   ; donde tiene que estar un programa en BASIC
	ld bc,000e2h		;88e9   ; sus 226 bytes
	ldir		;88ec
	ld hl,080e2h		;88ee   ; donde acaba
	ld (0f6c2h),hl		;88f1   ; VARTAB: detras van las variables
	jp 073ach		;88f4   ; el BASIC lo pone en marcha
