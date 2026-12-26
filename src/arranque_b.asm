; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - el programa que carga todo, en BASIC (QUIJ2, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cero: el 0 que va delante de un programa en BASIC
;   0x8000..0x8001  (1 bytes)
DATA_cero:
	defb 000h	; 8000

; ----------------------------------------------------------------------
; DATOS linea_1: 1 CLEAR200,&HD750:COLOR15,1,1:SCREEN2:POKE&HFCAB,1  ==> El
;   BASIC, por debajo del que dibuja; 0xFCAB a 1: mayusculas
;   0x8001..0x801f  (30 bytes)
DATA_linea_1:
	defb 01fh,080h,001h,000h,092h,00fh,0c8h,02ch,00ch,050h,0d7h,03ah,0bdh,00fh,00fh,02ch	; 8001  .......,.P.:...,
	defb 012h,02ch,012h,03ah,0c5h,013h,03ah,098h,00ch,0abh,0fch,02ch,012h,000h	; 8011  .,.:..:....,..

; ----------------------------------------------------------------------
; DATOS linea_2: 2 BLOAD"cas:":BLOAD"cas:",R  ==> Carga MENU sin arrancarlo, y
;   SLOT, que busca donde esta la RAM y la deja en 0xDFCC
;   0x801f..0x8035  (22 bytes)
DATA_linea_2:
	defb 035h,080h,002h,000h,0cfh,022h,063h,061h,073h,03ah,022h,03ah,0cfh,022h,063h,061h	; 801f  5...."cas:":."ca
	defb 073h,03ah,022h,02ch,052h,000h	; 802f

; ----------------------------------------------------------------------
; DATOS linea_3: 3 A=INP(&HA8):C=A:A=INT(A/2):A=INT(A/2):A=(A AND 12) OR
;   C:POKE&HDFC9,A:POKE&HDFCB,C:A=NOT(PEEK(-1)AND255):A=(A AND
;   192)/64:A=A*64+A*16+A*4+A:POKE-1,A:POKE&HDFCA,A  ==> Prepara lo mismo a
;   mano, en 0xDFC9-0xDFCB: las ranuras con la RAM delante y las que hay ahora
;   0x8035..0x80b4  (127 bytes)
DATA_linea_3:
	defb 0b4h,080h,003h,000h,041h,0efh,0ffh,090h,028h,00ch,0a8h,000h,029h,03ah,043h,0efh	; 8035  ....A...(...):C.
	defb 041h,03ah,041h,0efh,0ffh,085h,028h,041h,0f4h,013h,029h,03ah,041h,0efh,0ffh,085h	; 8045  A:A...(A..):A...
	defb 028h,041h,0f4h,013h,029h,03ah,041h,0efh,028h,041h,020h,0f6h,020h,00fh,00ch,029h	; 8055  (A..):A.(A . ..)
	defb 020h,0f7h,020h,043h,03ah,098h,00ch,0c9h,0dfh,02ch,041h,03ah,098h,00ch,0cbh,0dfh	; 8065   . C:....,A:....
	defb 02ch,043h,03ah,041h,0efh,0e0h,028h,0ffh,097h,028h,0f2h,012h,029h,0f6h,00fh,0ffh	; 8075  ,C:A..(..(..)...
	defb 029h,03ah,041h,0efh,028h,041h,020h,0f6h,020h,00fh,0c0h,029h,0f4h,00fh,040h,03ah	; 8085  ):A.(A . ..)..@:
	defb 041h,0efh,041h,0f3h,00fh,040h,0f1h,041h,0f3h,00fh,010h,0f1h,041h,0f3h,015h,0f1h	; 8095  A.A..@.A....A...
	defb 041h,03ah,098h,0f2h,012h,02ch,041h,03ah,098h,00ch,0cah,0dfh,02ch,041h,000h	; 80a5  A:...,A:....,A.

; ----------------------------------------------------------------------
; DATOS linea_4: 4 BLOAD"cas:",R:BLOAD"cas:",R:BLOAD"cas:",R:BLOAD"cas:",R
;   ==> La pantalla, los textos, los dibujos y la aventura
;   0x80b4..0x80e0  (44 bytes)
DATA_linea_4:
	defb 0e0h,080h,004h,000h,0cfh,022h,063h,061h,073h,03ah,022h,02ch,052h,03ah,0cfh,022h	; 80b4  ....."cas:",R:."
	defb 063h,061h,073h,03ah,022h,02ch,052h,03ah,0cfh,022h,063h,061h,073h,03ah,022h,02ch	; 80c4  cas:",R:."cas:",
	defb 052h,03ah,0cfh,022h,063h,061h,073h,03ah,022h,02ch,052h,000h	; 80d4  R:."cas:",R.

; ----------------------------------------------------------------------
; DATOS fin_del_programa: el enlace a 0 que acaba el programa
;   0x80e0..0x80e2  (2 bytes)
DATA_fin_del_programa:
	defb 000h,000h	; 80e0

; ----------------------------------------------------------------------
; DATOS detras: un byte de mas
;   0x80e2..0x80e3  (1 bytes)
DATA_detras:
	defb 03ah	; 80e2
