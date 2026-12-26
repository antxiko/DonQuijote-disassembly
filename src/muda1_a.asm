; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - lleva a su sitio los textos y el motor (QUIJ1, cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c039


; ======================================================================
; CODIGO 0xc039..0xc056  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los textos y el motor se cargan altos y aqui se bajan a la RAM de la pagina 1, tapando el BASIC por un momento.
; ----------------------------------------------------------------------
muda_textos:
	call 0df67h		;c039   ; pone la RAM del motor en la pagina 1
	ld hl,08e20h		;c03c   ; los textos, donde los deja la cinta
	ld de,04000h		;c03f   ; a la pagina 1
	ld bc,02a49h		;c042   ; lo que ocupan
	ldir		;c045
	ld hl,0b869h		;c047   ; el motor
	ld de,07000h		;c04a   ; detras de los textos
	ld bc,007d0h		;c04d   ; lo que ocupa
	ldir		;c050
	call 0df73h		;c052   ; vuelve a poner el BASIC
	ret			;c055
