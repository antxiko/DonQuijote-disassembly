; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - pone en marcha la aventura (QUIJ2, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b20f


; ----------------------------------------------------------------------
; DATOS hueco: un byte entre el programa y este trozo
;   0xb20f..0xb210  (1 bytes)
DATA_hueco:
	defb 077h	; b20f

; ======================================================================
; CODIGO 0xb210..0xb224  (20 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Pone la aventura, que es un programa en BASIC, en 0x8000 y la echa a andar.
; ----------------------------------------------------------------------
arranca_la_aventura:
	ld hl,08800h		;b210   ; el programa, donde lo deja la cinta
	ld de,08000h		;b213   ; donde tiene que estar un programa en BASIC
	ld bc,02a0fh		;b216   ; lo que ocupa
	ldir		;b219
	ld hl,0aa0fh		;b21b   ; donde acaba
	ld (0f6c2h),hl		;b21e   ; VARTAB: detras van las variables
	jp 073ach		;b221   ; el BASIC lo pone en marcha
