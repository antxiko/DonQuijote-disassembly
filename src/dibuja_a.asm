; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - el que dibuja y los puentes con el BASIC (MENU, cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d956


; ======================================================================
; CODIGO 0xd956..0xd972  (28 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Dibuja lo que diga la lista que empieza en la direccion que manda el BASIC (USR9). En vez de llevar rutinas propias, escribe detras de cada orden los
; numeros como los guardaria el BASIC en una linea de programa, <<(x,y)-(x,y),,BF>>, y llama a la rutina del BASIC que la ejecuta.
; ----------------------------------------------------------------------
dibuja:
	ld hl,(0f7f8h)		;d956   ; el numero que manda el BASIC con USR
otra_orden:
	call lee_byte		;d959   ; lee un byte del dibujo
	cp 0ffh		;d95c   ; 0xFF: el dibujo se ha acabado
	ret z			;d95e
	inc hl			;d95f
	push hl			;d960
	dec a			;d961   ; las ordenes empiezan en la 1
	ld h,000h		;d962
	ld l,a			;d964
	add hl,hl			;d965   ; dos bytes por orden
	ld de,0d972h		;d966   ; las seis ordenes
	add hl,de			;d969
	ld a,(hl)			;d96a
	inc hl			;d96b
	ld h,(hl)			;d96c
	ld l,a			;d96d
	jp (hl)			;d96e   ; a la rutina de esa orden
vuelve_a_por_otra:
	jp otra_orden		;d96f

; ----------------------------------------------------------------------
; DATOS rutinas: las seis ordenes: PAINT, LINE de punto a punto, LINE hasta un
;   punto, COLOR, CIRCLE y PSET
;   0xd972..0xd97e  (12 bytes)
DATA_rutinas:
	defw 0d97eh	; d972  -> orden_paint
	defw 0d997h	; d974  -> orden_line
	defw 0d9e6h	; d976  -> orden_line_hasta
	defw 0da28h	; d978  -> orden_color
	defw 0da3bh	; d97a  -> orden_circle
	defw 0da5ch	; d97c  -> orden_pset

; ======================================================================
; CODIGO 0xd97e..0xda9f  (289 bytes)
; ======================================================================


orden_paint:
	pop hl			;d97e
	call numero		;d97f   ; donde se vuelca
	ld (0daa0h),de		;d982
	call numero		;d986   ; la X
	ld (0daa3h),de		;d989
	push hl			;d98d   ; el BASIC lee la linea desde HL
	ld hl,0da9fh		;d98e   ; lo que se ejecuta con PAINT
	call 059c5h		;d991   ; BASIC: la orden PAINT
	pop hl			;d994
	jr $-38		;d995
orden_line:
	pop hl			;d997
	call numero		;d998   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0daa8h),de		;d99b   ; la X de salida
	call numero		;d99f   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0daabh),de		;d9a2   ; la Y de salida
	call numero		;d9a6   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0dab0h),de		;d9a9   ; la X de llegada
	call numero		;d9ad   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0dab3h),de		;d9b0   ; la Y de llegada
	call lee_byte		;d9b4   ; el modo
	inc hl			;d9b7
	cp 000h		;d9b8
	jr z,raya		;d9ba   ; una raya
	cp 001h		;d9bc
	jr z,caja		;d9be   ; una caja
	ld de,04642h		;d9c0   ; las letras B y F: una caja llena
pinta_la_raya:
	ld (0dab8h),de		;d9c3
	push hl			;d9c7
	ld hl,0daa7h		;d9c8   ; lo que se ejecuta con LINE
	call 04b0eh		;d9cb   ; BASIC: la orden LINE
	ld de,02c2ch		;d9ce   ; dos comas: no se dice el color
	ld (0dab6h),de		;d9d1
	pop hl			;d9d5
	jr $-103		;d9d6
raya:
	ld de,00000h		;d9d8   ; nada detras del parentesis
	ld (0dab6h),de		;d9db
	jr pinta_la_raya		;d9df
caja:
	ld de,00042h		;d9e1   ; la letra B y el final
	jr pinta_la_raya		;d9e4
orden_line_hasta:
	pop hl			;d9e6
	call numero		;d9e7   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0dabdh),de		;d9ea   ; la X
	call numero		;d9ee   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0dac0h),de		;d9f1   ; la Y
	call lee_byte		;d9f5   ; el modo
	inc hl			;d9f8
	cp 000h		;d9f9
	jr z,raya_hasta		;d9fb   ; una raya
	cp 001h		;d9fd
	jr z,caja_hasta		;d9ff   ; una caja
	ld de,04642h		;da01   ; las letras B y F: una caja llena
pinta_hasta:
	ld (0dac5h),de		;da04
	push hl			;da08
	ld hl,0dabbh		;da09   ; lo mismo desde el ultimo punto
	call 04b0eh		;da0c   ; BASIC: la orden LINE
	ld de,02c2ch		;da0f   ; dos comas: no se dice el color
	ld (0dac3h),de		;da12
	pop hl			;da16
	jp vuelve_a_por_otra		;da17
raya_hasta:
	ld de,00000h		;da1a   ; nada detras del parentesis
	ld (0dac3h),de		;da1d
	jr pinta_hasta		;da21
caja_hasta:
	ld de,00042h		;da23   ; la letra B y el final
	jr pinta_hasta		;da26
orden_color:
	pop hl			;da28
	call numero		;da29   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0dac8h),de		;da2c   ; el numero
	push hl			;da30
	ld hl,0dac8h		;da31   ; el numero de COLOR
	call 07980h		;da34   ; BASIC: la orden COLOR
	pop hl			;da37
	jp vuelve_a_por_otra		;da38
orden_circle:
	pop hl			;da3b
	call numero		;da3c   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0dacch),de		;da3f   ; la X
	call numero		;da43   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0dacfh),de		;da46   ; la Y
	call numero		;da4a   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0dad3h),de		;da4d   ; el radio
	push hl			;da51
	ld hl,0dacbh		;da52   ; lo que se ejecuta con CIRCLE
	call 05b11h		;da55   ; BASIC: la orden CIRCLE
	pop hl			;da58
	jp vuelve_a_por_otra		;da59
orden_pset:
	pop hl			;da5c
	call numero		;da5d   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0dad7h),de		;da60   ; la X
	call numero		;da64   ; lee un numero del dibujo y lo deja como lo escribe el BASIC
	ld (0dadah),de		;da67   ; la Y
	push hl			;da6b
	ld hl,0dad6h		;da6c   ; lo que se ejecuta con PSET
	call 057eah		;da6f   ; BASIC: la orden PSET
	pop hl			;da72
	jp vuelve_a_por_otra		;da73
numero:
	call lee_byte		;da76   ; lee un byte del dibujo
	inc hl			;da79
	cp 00ah		;da7a   ; hasta 9, el BASIC gasta un solo byte
	jr c,cifra		;da7c
	ld e,00fh		;da7e   ; la marca de un numero de un byte
	ld d,a			;da80
	ret			;da81
cifra:
	add a,011h		;da82   ; 0x11 es el 0
	ld e,020h		;da84   ; un espacio para llenar el sitio que sobra
	ld d,a			;da86
	ret			;da87

; ----------------------------------------------------------------------
; El dibujo esta en la RAM que tapa el BASIC: se cambia de memoria para leer cada byte y se vuelve.
; ----------------------------------------------------------------------
lee_byte:
	call pon_la_ram		;da88   ; pone la RAM en las paginas 0 y 1
	ld a,(hl)			;da8b   ; el byte
	push af			;da8c
	call pon_el_basic		;da8d   ; vuelve a poner el BASIC
	pop af			;da90
	ret			;da91
pon_la_ram:
	di			;da92   ; sin interrupciones mientras no este la BIOS
	ld a,(0dfcch)		;da93   ; las ranuras con toda la RAM, que las encontro SLOT
	out (0a8h),a		;da96   ; las ranuras primarias
	ld a,(0dfcah)		;da98   ; las ranuras secundarias con la RAM delante
	ld (0ffffh),a		;da9b   ; guarda las ranuras secundarias
	ret			;da9e

; ----------------------------------------------------------------------
; DATOS linea_paint: lo que se ejecuta con PAINT: (x,y)
;   0xda9f..0xdaa7  (8 bytes)
DATA_linea_paint:
	defb 028h,020h,011h,02ch,020h,011h,029h,000h	; da9f  ( ., .).

; ----------------------------------------------------------------------
; DATOS linea_line: lo que se ejecuta con LINE: (x,y)-(x,y),,BF
;   0xdaa7..0xdabb  (20 bytes)
DATA_linea_line:
	defb 028h,020h,011h,02ch,020h,011h,029h,0f2h,028h,020h,011h,02ch,020h,011h,029h,02ch	; daa7  ( ., .).( ., .),
	defb 02ch,000h,000h,000h	; dab7

; ----------------------------------------------------------------------
; DATOS linea_line_hasta: lo mismo desde el ultimo punto: -(x,y),,BF
;   0xdabb..0xdac8  (13 bytes)
DATA_linea_line_hasta:
	defb 0f2h,028h,020h,011h,02ch,020h,011h,029h,02ch,02ch,000h,000h,000h	; dabb  .( ., .),,...

; ----------------------------------------------------------------------
; DATOS linea_color: el numero de COLOR
;   0xdac8..0xdacb  (3 bytes)
DATA_linea_color:
	defb 020h,011h,000h	; dac8

; ----------------------------------------------------------------------
; DATOS linea_circle: lo que se ejecuta con CIRCLE: (x,y),radio
;   0xdacb..0xdad6  (11 bytes)
DATA_linea_circle:
	defb 028h,020h,011h,02ch,020h,011h,029h,02ch,020h,011h,000h	; dacb  ( ., .), ..

; ----------------------------------------------------------------------
; DATOS linea_pset: lo que se ejecuta con PSET: (x,y)
;   0xdad6..0xdade  (8 bytes)
DATA_linea_pset:
	defb 028h,020h,011h,02ch,020h,011h,029h,000h	; dad6  ( ., .).

; ----------------------------------------------------------------------
; DATOS hambre: las ordenes dadas desde la ultima comida: a las 40 avisa y a
;   las 50 mata (lineas 5002-5004 del BASIC)
;   0xdade..0xdadf  (1 bytes)
DATA_hambre:
	defb 000h	; dade

; ----------------------------------------------------------------------
; DATOS marcas: 256 marcas de la aventura, una por bit: la marca M esta en el
;   bit M y 7 del byte M / 8
;   0xdadf..0xdaff  (32 bytes)
DATA_marcas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dadf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; daef  ................

; ----------------------------------------------------------------------
; DATOS marcas_detras: lo borra la linea 32 con las marcas
;   0xdaff..0xdb00  (1 bytes)
DATA_marcas_detras:
	defb 000h	; daff

; ----------------------------------------------------------------------
; DATOS sitios: la ficha de cada sitio: su numero y 16 parejas de objeto y
;   peso. Aqui viene como la deja 0x73F0 al empezar
;   0xdb00..0xdf42  (1090 bytes)
DATA_sitios:
	defb 000h,002h,005h,004h,003h,005h,003h,007h,001h,008h,001h,009h,062h,00ah,032h,00ch,002h,064h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db00  ............b.2..d...............
	defb 001h,006h,00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db21  .................................
	defb 002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db42  .................................
	defb 003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db63  .................................
	defb 004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db84  .................................
	defb 005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dba5  .................................
	defb 006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbc6  .................................
	defb 007h,001h,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbe7  .................................
	defb 020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc08   ................................
	defb 022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc29  "................................
	defb 01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc4a  .................................
	defb 02ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc6b  ,................................
	defb 02bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dc8c  +................................
	defb 02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcad  *................................
	defb 029h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcce  )................................
	defb 016h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dcef  .................................
	defb 015h,00bh,00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd10  .................................
	defb 019h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd31  .................................
	defb 01ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd52  .................................
	defb 01bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd73  .................................
	defb 02dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dd94  -................................
	defb 02eh,00fh,032h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddb5  ..2..............................
	defb 00eh,00dh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddd6  .................................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ddf7  .................................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de18  .................................
	defb 011h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de39  .................................
	defb 012h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de5a  .................................
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de7b  .................................
	defb 00dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; de9c  .................................
	defb 009h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; debd  .................................
	defb 008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dede  .................................
	defb 00ah,003h,00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; deff  .................................
	defb 021h,00eh,046h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df20  !.F..............................
	defb 000h	; df41

; ----------------------------------------------------------------------
; DATOS llevas: los objetos que llevas, uno por byte
;   0xdf42..0xdf53  (17 bytes)
DATA_llevas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; df42  ................
	defb 000h	; df52

; ----------------------------------------------------------------------
; DATOS peso: lo que pesan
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
