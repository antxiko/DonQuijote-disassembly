; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - lleva a su sitio los dibujos (BLOQUE, cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d3ef


; ======================================================================
; CODIGO 0xd3ef..0xd417  (40 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los dibujos van a la RAM que queda detras del BASIC: casi todos a la pagina 0, y dos en los huecos de la 1.
; ----------------------------------------------------------------------
muda_dibujos:
	call 0da92h		;d3ef   ; pone la RAM en las paginas 0 y 1
	ld hl,08800h		;d3f2   ; los dibujos, donde los deja la cinta
	ld de,00000h		;d3f5   ; a la pagina 0
	ld bc,03fe2h		;d3f8   ; lo que ocupan
	ldir		;d3fb
	ld hl,0c7e2h		;d3fd   ; el de los campos y los acantilados
	ld de,06a4ah		;d400   ; entre las palabras y el motor
	ld bc,005a3h		;d403   ; lo que ocupa
	ldir		;d406
	ld hl,0cd85h		;d408   ; el de la cocina
	ld de,077d0h		;d40b   ; detras del motor
	ld bc,0066ah		;d40e   ; lo que ocupa
	ldir		;d411
	call 0df73h		;d413   ; vuelve a poner el BASIC
	ret			;d416
