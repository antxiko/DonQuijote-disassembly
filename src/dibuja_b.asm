; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - el que dibuja y los puentes con el BASIC (MENU, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d800


; ======================================================================
; CODIGO 0xd800..0xd81c  (28 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Dibuja lo que diga la lista que empieza en la direccion que manda el BASIC (USR9). En vez de llevar rutinas propias, escribe detras de cada orden los
; numeros como los guardaria el BASIC en una linea de programa, <<(x,y)-(x,y),,BF>>, y llama a la rutina del BASIC que la ejecuta.
; El mismo codigo que en la cara A, 0x156 bytes mas abajo: esta parte necesita mas sitio para el programa y lleva sus marcas en otra direccion.
; ----------------------------------------------------------------------
dibuja:
	ld hl,(0f7f8h)		;d800   ; el numero que manda el BASIC con USR
otra_orden:
	call lee_byte		;d803
	cp 0ffh		;d806   ; 0xFF: el dibujo se ha acabado
	ret z			;d808
	inc hl			;d809
	push hl			;d80a
	dec a			;d80b   ; las ordenes empiezan en la 1
	ld h,000h		;d80c
	ld l,a			;d80e
	add hl,hl			;d80f   ; dos bytes por orden
	ld de,0d81ch		;d810   ; las seis ordenes
	add hl,de			;d813
	ld a,(hl)			;d814
	inc hl			;d815
	ld h,(hl)			;d816
	ld l,a			;d817
	jp (hl)			;d818   ; a la rutina de esa orden
vuelve_a_por_otra:
	jp otra_orden		;d819

; ----------------------------------------------------------------------
; DATOS rutinas: las seis ordenes: PAINT, LINE de punto a punto, LINE hasta un
;   punto, COLOR, CIRCLE y PSET
;   0xd81c..0xd828  (12 bytes)
DATA_rutinas:
	defw 0d828h	; d81c  -> orden_paint
	defw 0d841h	; d81e  -> orden_line
	defw 0d890h	; d820  -> orden_line_hasta
	defw 0d8d2h	; d822  -> orden_color
	defw 0d8e5h	; d824  -> orden_circle
	defw 0d906h	; d826  -> orden_pset

; ======================================================================
; CODIGO 0xd828..0xd949  (289 bytes)
; ======================================================================


orden_paint:
	pop hl			;d828
	call numero		;d829   ; donde se vuelca
	ld (0d94ah),de		;d82c
	call numero		;d830   ; la X
	ld (0d94dh),de		;d833
	push hl			;d837   ; el BASIC lee la linea desde HL
	ld hl,0d949h		;d838   ; lo que se ejecuta con PAINT
	call 059c5h		;d83b   ; BASIC: la orden PAINT
	pop hl			;d83e
	jr $-38		;d83f
orden_line:
	pop hl			;d841
	call numero		;d842
	ld (0d952h),de		;d845   ; la X de salida
	call numero		;d849
	ld (0d955h),de		;d84c   ; la Y de salida
	call numero		;d850
	ld (0d95ah),de		;d853   ; la X de llegada
	call numero		;d857
	ld (0d95dh),de		;d85a   ; la Y de llegada
	call lee_byte		;d85e   ; el modo
	inc hl			;d861
	cp 000h		;d862
	jr z,raya		;d864   ; una raya
	cp 001h		;d866
	jr z,caja		;d868   ; una caja
	ld de,04642h		;d86a   ; las letras B y F: una caja llena
pinta_la_raya:
	ld (0d962h),de		;d86d
	push hl			;d871
	ld hl,0d951h		;d872   ; lo que se ejecuta con LINE
	call 04b0eh		;d875   ; BASIC: la orden LINE
	ld de,02c2ch		;d878   ; dos comas: no se dice el color
	ld (0d960h),de		;d87b
	pop hl			;d87f
	jr $-103		;d880
raya:
	ld de,00000h		;d882   ; nada detras del parentesis
	ld (0d960h),de		;d885
	jr pinta_la_raya		;d889
caja:
	ld de,00042h		;d88b   ; la letra B y el final
	jr pinta_la_raya		;d88e
orden_line_hasta:
	pop hl			;d890
	call numero		;d891
	ld (0d967h),de		;d894   ; la X
	call numero		;d898
	ld (0d96ah),de		;d89b   ; la Y
	call lee_byte		;d89f   ; el modo
	inc hl			;d8a2
	cp 000h		;d8a3
	jr z,raya_hasta		;d8a5   ; una raya
	cp 001h		;d8a7
	jr z,caja_hasta		;d8a9   ; una caja
	ld de,04642h		;d8ab   ; las letras B y F: una caja llena
pinta_hasta:
	ld (0d96fh),de		;d8ae
	push hl			;d8b2
	ld hl,0d965h		;d8b3   ; lo mismo desde el ultimo punto
	call 04b0eh		;d8b6   ; BASIC: la orden LINE
	ld de,02c2ch		;d8b9   ; dos comas: no se dice el color
	ld (0d96dh),de		;d8bc
	pop hl			;d8c0
	jp vuelve_a_por_otra		;d8c1
raya_hasta:
	ld de,00000h		;d8c4   ; nada detras del parentesis
	ld (0d96dh),de		;d8c7
	jr pinta_hasta		;d8cb
caja_hasta:
	ld de,00042h		;d8cd   ; la letra B y el final
	jr pinta_hasta		;d8d0
orden_color:
	pop hl			;d8d2
	call numero		;d8d3
	ld (0d972h),de		;d8d6   ; el numero
	push hl			;d8da
	ld hl,0d972h		;d8db   ; el numero de COLOR
	call 07980h		;d8de   ; BASIC: la orden COLOR
	pop hl			;d8e1
	jp vuelve_a_por_otra		;d8e2
orden_circle:
	pop hl			;d8e5
	call numero		;d8e6
	ld (0d976h),de		;d8e9   ; la X
	call numero		;d8ed
	ld (0d979h),de		;d8f0   ; la Y
	call numero		;d8f4
	ld (0d97dh),de		;d8f7   ; el radio
	push hl			;d8fb
	ld hl,0d975h		;d8fc   ; lo que se ejecuta con CIRCLE
	call 05b11h		;d8ff   ; BASIC: la orden CIRCLE
	pop hl			;d902
	jp vuelve_a_por_otra		;d903
orden_pset:
	pop hl			;d906
	call numero		;d907
	ld (0d981h),de		;d90a   ; la X
	call numero		;d90e
	ld (0d984h),de		;d911   ; la Y
	push hl			;d915
	ld hl,0d980h		;d916   ; lo que se ejecuta con PSET
	call 057eah		;d919   ; BASIC: la orden PSET
	pop hl			;d91c
	jp vuelve_a_por_otra		;d91d
numero:
	call lee_byte		;d920
	inc hl			;d923
	cp 00ah		;d924   ; hasta 9, el BASIC gasta un solo byte
	jr c,cifra		;d926
	ld e,00fh		;d928   ; la marca de un numero de un byte
	ld d,a			;d92a
	ret			;d92b
cifra:
	add a,011h		;d92c   ; 0x11 es el 0
	ld e,020h		;d92e   ; un espacio para llenar el sitio que sobra
	ld d,a			;d930
	ret			;d931

; ----------------------------------------------------------------------
; El dibujo esta en la RAM que tapa el BASIC: se cambia de memoria para leer cada byte y se vuelve.
; ----------------------------------------------------------------------
lee_byte:
	call pon_la_ram		;d932
	ld a,(hl)			;d935   ; el byte
	push af			;d936
	call pon_el_basic		;d937   ; vuelve a poner el BASIC
	pop af			;d93a
	ret			;d93b
pon_la_ram:
	di			;d93c   ; sin interrupciones mientras no este la BIOS
	ld a,(0dfcch)		;d93d   ; las ranuras con toda la RAM, que las encontro SLOT
	out (0a8h),a		;d940   ; las ranuras primarias
	ld a,(0dfcah)		;d942   ; las ranuras secundarias con la RAM delante
	ld (0ffffh),a		;d945   ; guarda las ranuras secundarias
	ret			;d948

; ----------------------------------------------------------------------
; DATOS linea_paint: lo que se ejecuta con PAINT: (x,y)
;   0xd949..0xd951  (8 bytes)
DATA_linea_paint:
	defb 028h,020h,011h,02ch,020h,011h,029h,000h	; d949  ( ., .).

; ----------------------------------------------------------------------
; DATOS linea_line: lo que se ejecuta con LINE: (x,y)-(x,y),,BF
;   0xd951..0xd965  (20 bytes)
DATA_linea_line:
	defb 028h,020h,011h,02ch,020h,011h,029h,0f2h,028h,020h,011h,02ch,020h,011h,029h,02ch	; d951  ( ., .).( ., .),
	defb 02ch,000h,000h,000h	; d961

; ----------------------------------------------------------------------
; DATOS linea_line_hasta: lo mismo desde el ultimo punto: -(x,y),,BF
;   0xd965..0xd972  (13 bytes)
DATA_linea_line_hasta:
	defb 0f2h,028h,020h,011h,02ch,020h,011h,029h,02ch,02ch,000h,000h,000h	; d965  .( ., .),,...

; ----------------------------------------------------------------------
; DATOS linea_color: el numero de COLOR
;   0xd972..0xd975  (3 bytes)
DATA_linea_color:
	defb 020h,011h,000h	; d972

; ----------------------------------------------------------------------
; DATOS linea_circle: lo que se ejecuta con CIRCLE: (x,y),radio
;   0xd975..0xd980  (11 bytes)
DATA_linea_circle:
	defb 028h,020h,011h,02ch,020h,011h,029h,02ch,020h,011h,000h	; d975  ( ., .), ..

; ----------------------------------------------------------------------
; DATOS linea_pset: lo que se ejecuta con PSET: (x,y)
;   0xd980..0xd988  (8 bytes)
DATA_linea_pset:
	defb 028h,020h,011h,02ch,020h,011h,029h,000h	; d980  ( ., .).

; ----------------------------------------------------------------------
; DATOS resto_de_la_a: restos del mismo codigo para la direccion de la cara A
;   (0xDADE menos): nadie llega aqui
;   0xd988..0xd9eb  (99 bytes)
DATA_resto_de_la_a:
	defb 0c9h,0edh,053h,0a3h,0dah,0e5h,021h,09fh,0dah,0cdh,0c5h,059h,0e1h,018h,0d8h,0e1h	; d988  ..S...!....Y....
	defb 0cdh,076h,0dah,0edh,053h,0a8h,0dah,0cdh,076h,0dah,0edh,053h,0abh,0dah,0cdh,076h	; d998  .v..S...v..S...v
	defb 0dah,0edh,053h,0b0h,0dah,0cdh,076h,0dah,0edh,053h,0b3h,0dah,0cdh,088h,0dah,023h	; d9a8  ..S...v..S.....#
	defb 0feh,000h,028h,01ch,0feh,001h,028h,021h,011h,042h,046h,0edh,053h,0b8h,0dah,0e5h	; d9b8  ..(...(!.BF.S...
	defb 021h,0a7h,0dah,0cdh,00eh,04bh,011h,02ch,02ch,0edh,053h,0b6h,0dah,0e1h,018h,097h	; d9c8  !....K.,,.S.....
	defb 011h,000h,000h,0edh,053h,0b6h,0dah,018h,0e2h,011h,042h,000h,018h,0ddh,0e1h,0cdh	; d9d8  ....S.....B.....
	defb 076h,0dah,0edh	; d9e8

; ----------------------------------------------------------------------
; DATOS hambre: las ordenes dadas desde la ultima comida: a las 50 avisa y a
;   las 60 mata. Debajo hay restos de la cara A
;   0xd9eb..0xd9ec  (1 bytes)
DATA_hambre:
	defb 053h	; d9eb

; ----------------------------------------------------------------------
; DATOS descansos: las veces que se ha descansado con la pierna mal: a las 9
;   mata
;   0xd9ec..0xd9ed  (1 bytes)
DATA_descansos:
	defb 0bdh	; d9ec

; ----------------------------------------------------------------------
; DATOS dolor: las ordenes desde la caida o el ultimo descanso: a las 15 avisa
;   y a las 20 mata
;   0xd9ed..0xd9ee  (1 bytes)
DATA_dolor:
	defb 0dah	; d9ed

; ----------------------------------------------------------------------
; DATOS ingredientes: los que se han echado al caldero
;   0xd9ee..0xd9ef  (1 bytes)
DATA_ingredientes:
	defb 0cdh	; d9ee

; ----------------------------------------------------------------------
; DATOS marcas: las marcas de la aventura, una por bit: la marca M esta en el
;   bit M y 7 del byte M / 8
;   0xd9ef..0xda10  (33 bytes)
DATA_marcas:
	defb 076h,0dah,0edh,053h,0c0h,0dah,0cdh,088h,0dah,023h,0feh,000h,028h,01dh,0feh,001h	; d9ef  v..S.....#..(...
	defb 028h,022h,011h,042h,046h,0edh,053h,0c5h,0dah,0e5h,021h,0bbh,0dah,0cdh,00eh,04bh	; d9ff  (".BF.S...!....K
	defb 011h	; da0f

; ----------------------------------------------------------------------
; DATOS sitios: la ficha de cada sitio: su numero y 19 parejas de objeto y
;   peso, 39 bytes. Lo que viene en la cinta son restos de la cara A; 0x73F0
;   lo rehace
;   0xda10..0xdf3e  (1326 bytes)
DATA_sitios:
	defb 02ch,02ch,0edh,053h,0c3h,0dah,0e1h,0c3h,06fh,0d9h,011h,000h,000h,0edh,053h,0c3h,0dah,018h,0e1h,011h,042h,000h,018h,0dch,0e1h,0cdh,076h,0dah,0edh,053h,0c8h,0dah,0e5h,021h,0c8h,0dah,0cdh,080h,079h	; da10  ,,.S....o.....S.....B.....v..S...!....y
	defb 0e1h,0c3h,06fh,0d9h,0e1h,0cdh,076h,0dah,0edh,053h,0cch,0dah,0cdh,076h,0dah,0edh,053h,0cfh,0dah,0cdh,076h,0dah,0edh,053h,0d3h,0dah,0e5h,021h,0cbh,0dah,0cdh,011h,05bh,0e1h,0c3h,06fh,0d9h,0e1h,0cdh	; da37  ..o...v..S...v..S...v..S...!....[..o...
	defb 076h,0dah,0edh,053h,0d7h,0dah,0cdh,076h,0dah,0edh,053h,0dah,0dah,0e5h,021h,0d6h,0dah,0cdh,0eah,057h,0e1h,0c3h,06fh,0d9h,0cdh,088h,0dah,023h,0feh,00ah,038h,004h,01eh,00fh,057h,0c9h,0c6h,011h,01eh	; da5e  v..S...v..S...!....W..o....#..8...W....
	defb 020h,057h,0c9h,0cdh,092h,0dah,07eh,0f5h,0cdh,073h,0dfh,0f1h,0c9h,0f3h,03ah,0cch,0dfh,0d3h,0a8h,03ah,0cah,0dfh,032h,0ffh,0ffh,0c9h,028h,020h,011h,02ch,020h,011h,029h,000h,028h,020h,011h,02ch,020h	; da85   W....~..s....:....:..2...( ., .).( ., 
	defb 011h,029h,0f2h,028h,020h,011h,02ch,020h,011h,029h,02ch,02ch,000h,000h,000h,0f2h,028h,020h,011h,02ch,020h,011h,029h,02ch,02ch,000h,000h,000h,020h,011h,000h,028h,020h,011h,02ch,020h,011h,029h,02ch	; daac  .).( ., .),,....( ., .),,... ..( ., .),
	defb 020h,011h,000h,028h,020h,011h,02ch,020h,011h,029h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dad3   ..( ., .).............................
	defb 000h,000h,000h,000h,000h,000h,000h,002h,005h,004h,003h,005h,003h,007h,001h,008h,001h,009h,062h,00ah,032h,00ch,002h,064h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dafa  ..................b.2..d...............
	defb 001h,006h,00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h	; db21  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db48  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db6f  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db96  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbbd  .......................................
	defb 000h,000h,000h,007h,001h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h	; dbe4  .................................... ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,022h,000h,000h,000h,000h,000h,000h,000h,000h	; dc0b  .............................."........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc32  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc59  ..................,....................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc80  ............+..........................
	defb 000h,000h,000h,000h,000h,000h,02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dca7  ......*................................
	defb 029h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,016h,000h,000h,000h,000h,000h	; dcce  )......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,00bh,00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcf5  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd1c  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd43  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd6a  .......................................
	defb 000h,000h,000h,02dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02eh,00fh,032h	; dd91  ...-..................................2
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,00dh,01eh,000h,000h,000h,000h,000h,000h	; ddb8  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dddf  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de06  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de2d  .......................................
	defb 000h,000h,000h,000h,000h,000h,012h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de54  .......................................
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,000h,000h,000h,000h,000h	; de7b  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dea2  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dec9  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,003h,00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; def0  .......................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,021h,00eh,046h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df17  .........!.F...........................

; ----------------------------------------------------------------------
; DATOS hueco: un byte entre las fichas y lo que llevas
;   0xdf3e..0xdf3f  (1 bytes)
DATA_hueco:
	defb 000h	; df3e

; ----------------------------------------------------------------------
; DATOS llevas: los objetos que llevas, uno por byte (19)
;   0xdf3f..0xdf53  (20 bytes)
DATA_llevas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df3f  ................
	defb 000h,000h,000h,000h	; df4f

; ----------------------------------------------------------------------
; DATOS peso: lo que pesa lo que llevas
;   0xdf53..0xdf54  (1 bytes)
DATA_peso:
	defb 000h	; df53

; ----------------------------------------------------------------------
; DATOS sitio: el sitio donde estas
;   0xdf54..0xdf55  (1 bytes)
DATA_sitio:
	defb 001h	; df54

; ----------------------------------------------------------------------
; DATOS respuestas: lo que el motor contesta al BASIC
;   0xdf55..0xdf57  (2 bytes)
DATA_respuestas:
	defb 000h,000h	; df55

; ----------------------------------------------------------------------
; DATOS traslado: que objeto se mueve y a que sitio
;   0xdf57..0xdf59  (2 bytes)
DATA_traslado:
	defb 000h,000h	; df57

; ======================================================================
; CODIGO 0xdf59..0xdfc9  (112 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los puentes entre el BASIC y el motor. El motor esta en la RAM de la pagina 1, debajo del BASIC: cada puente la pone, llama y vuelve a dejar el BASIC.
; USR0: llama a la direccion que se le mande.
; ----------------------------------------------------------------------
puente_usr0:
	call pon_el_motor		;df59   ; pone la RAM del motor en la pagina 1
	ld hl,(0f7f8h)		;df5c   ; la direccion que manda el BASIC
	call salta_a_hl		;df5f   ; salta a HL
	call pon_el_basic		;df62   ; vuelve a poner el BASIC
	ret			;df65
salta_a_hl:
	jp (hl)			;df66
pon_el_motor:
	ld a,(0dfc9h)		;df67   ; las ranuras con la RAM delante
	out (0a8h),a		;df6a   ; las ranuras primarias
	ld a,(0dfcah)		;df6c   ; las ranuras secundarias con la RAM delante
	ld (0ffffh),a		;df6f   ; guarda las ranuras secundarias
	ret			;df72
pon_el_basic:
	ld a,(0dfcbh)		;df73   ; las ranuras con el BASIC delante
	out (0a8h),a		;df76   ; las ranuras primarias
	ret			;df78
puente_usr6:
	call pon_el_motor		;df79   ; pone la RAM del motor en la pagina 1
	call 074fch		;df7c   ; mira si el objeto esta aqui o lo llevas
	call pon_el_basic		;df7f   ; vuelve a poner el BASIC
	ret			;df82
puente_usr8:
	call pon_el_motor		;df83   ; pone la RAM del motor en la pagina 1
	call 07506h		;df86   ; mira si llevas el objeto
	call pon_el_basic		;df89   ; vuelve a poner el BASIC
	ret			;df8c
puente_usr7:
	call pon_el_motor		;df8d   ; pone la RAM del motor en la pagina 1
	call 070a0h		;df90   ; escribe la descripcion del sitio
	call pon_el_basic		;df93   ; vuelve a poner el BASIC
	ret			;df96
puente_usr4:
	call pon_el_motor		;df97   ; pone la RAM del motor en la pagina 1
	call 0764bh		;df9a   ; deja un objeto
	call pon_el_basic		;df9d   ; vuelve a poner el BASIC
	ret			;dfa0
puente_usr3:
	call pon_el_motor		;dfa1   ; pone la RAM del motor en la pagina 1
	call 075e7h		;dfa4   ; coge un objeto
	call pon_el_basic		;dfa7   ; vuelve a poner el BASIC
	ret			;dfaa
puente_usr5:
	call pon_el_motor		;dfab   ; pone la RAM del motor en la pagina 1
	call 074d9h		;dfae   ; mira si el objeto esta en este sitio
	call pon_el_basic		;dfb1   ; vuelve a poner el BASIC
	ret			;dfb4
puente_usr2:
	call pon_el_motor		;dfb5   ; pone la RAM del motor en la pagina 1
	call 07694h		;dfb8   ; escribe un mensaje y salta de linea
	call pon_el_basic		;dfbb   ; vuelve a poner el BASIC
	ret			;dfbe
puente_usr1:
	call pon_el_motor		;dfbf   ; pone la RAM del motor en la pagina 1
	call 074bah		;dfc2   ; escribe la cadena que manda el BASIC
	call pon_el_basic		;dfc5   ; vuelve a poner el BASIC
	ret			;dfc8

; ----------------------------------------------------------------------
; DATOS ranuras: las ranuras con la RAM, sus secundarias, las del BASIC y las
;   que encontro SLOT: las escriben el cargador y SLOT
;   0xdfc9..0xdfcd  (4 bytes)
DATA_ranuras:
	defb 0fch,0aah,0f0h,0ffh	; dfc9

; ======================================================================
; CODIGO 0xdfcd..0xdfe2  (21 bytes)
; ======================================================================


borra_el_dibujo:
	ld hl,00000h		;dfcd   ; los dos tercios de arriba
	ld bc,01000h		;dfd0
	push bc			;dfd3
	xor a			;dfd4
	call 00056h		;dfd5   ; BIOS FILVRM - Fills VRAM with value
	ld hl,02000h		;dfd8   ; ni un punto
	pop bc			;dfdb   ; los colores
	ld a,0f1h		;dfdc
	call 00056h		;dfde   ; BIOS FILVRM - Fills VRAM with value
	ret			;dfe1   ; blanco sobre negro
