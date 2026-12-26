; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - lleva a su sitio los textos y el motor (QUIJ1, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0bb6c


; ======================================================================
; CODIGO 0xbb6c..0xbb89  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los textos y el motor se cargan altos y aqui se bajan a la RAM de la pagina 1, tapando el BASIC por un momento.
; ----------------------------------------------------------------------
muda_textos:
	call 0df67h		;bb6c   ; pone la RAM del motor en la pagina 1
	ld hl,08e20h		;bb6f   ; los textos, sin la primera ficha, que esta en 0x8DA9: la del molino
	ld de,04aeah		;bb72   ; a la pagina 1
	ld bc,02514h		;bb75   ; un byte mas de la cuenta
	ldir		;bb78
	ld hl,0b333h		;bb7a   ; el motor
	ld de,07000h		;bb7d   ; detras de los textos
	ld bc,00839h		;bb80   ; lo que ocupa
	ldir		;bb83
	call 0df73h		;bb85   ; vuelve a poner el BASIC
	ret			;bb88
