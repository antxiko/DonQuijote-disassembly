; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - lleva a su sitio los dibujos (BLOQUE, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d146


; ======================================================================
; CODIGO 0xd146..0xd158  (18 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los dibujos van a la RAM que queda detras del BASIC, en las paginas 0 y 1. Se paran en 0x4946; los textos no empiezan hasta 0x4AEA.
; ----------------------------------------------------------------------
muda_dibujos:
	call 0da92h		;d146   ; pone la RAM en las paginas 0 y 1
	ld hl,08800h		;d149   ; los dibujos, donde los deja la cinta
	ld de,00000h		;d14c   ; a la pagina 0
	ld bc,04946h		;d14f   ; lo que ocupan
	ldir		;d152
	call 0df73h		;d154   ; vuelve a poner el BASIC
	ret			;d157
