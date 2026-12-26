; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - pone en marcha la aventura (QUIJ2, cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b638


; ----------------------------------------------------------------------
; DATOS hueco: un byte entre el programa y este trozo
;   0xb638..0xb639  (1 bytes)
DATA_hueco:
	defb 012h	; b638

; ======================================================================
; CODIGO 0xb639..0xb64d  (20 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Pone la aventura, que es un programa en BASIC, en 0x8000 y la echa a andar.
; ----------------------------------------------------------------------
arranca_la_aventura:
	ld hl,08800h		;b639   ; el programa, donde lo deja la cinta
	ld de,08000h		;b63c   ; donde tiene que estar un programa en BASIC
	ld bc,02e38h		;b63f   ; lo que ocupa
	ldir		;b642
	ld hl,0ae38h		;b644   ; donde acaba
	ld (0f6c2h),hl		;b647   ; VARTAB: detras van las variables
	jp 073ach		;b64a   ; el BASIC lo pone en marcha

; ----------------------------------------------------------------------
; DATOS detras: un byte de mas
;   0xb64d..0xb64e  (1 bytes)
DATA_detras:
	defb 016h	; b64d
