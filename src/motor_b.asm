; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - el motor: frases, sitios y objetos (QUIJ1, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x07000


; ======================================================================
; CODIGO 0x7000..0x709e  (158 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El motor de la aventura: escribe, lee la frase, reconoce las palabras y lleva los objetos. El programa en BASIC lo llama por los puentes de 0xDF59.
; Estos once bytes son la copia de los textos que ya hace muda1; aqui no los llama nadie.
; ----------------------------------------------------------------------
copia_vieja:
	ld hl,08e20h		;7000   ; donde la cinta deja los textos
	ld de,04aeah		;7003   ; su sitio
	ld bc,02512h		;7006   ; no cuadra con lo que ocupan ahora los textos (9491 bytes)
	ldir		;7009

; ----------------------------------------------------------------------
; Prepara el tercio de abajo de la pantalla, que es la ventana de texto: la borra, carga la letra y pone los colores.
; ----------------------------------------------------------------------
prepara_la_ventana:
	ld hl,01a00h		;700b   ; las ocho filas de abajo
	ld bc,00100h		;700e   ; 256 cuadros
	xor a			;7011   ; el cuadro 0: el espacio
	call 00056h		;7012   ; BIOS FILVRM - Fills VRAM with value
	ld hl,06e22h		;7015   ; la letra
	ld de,01000h		;7018   ; los dibujos del tercer tercio
	ld bc,001e0h		;701b   ; 60 letras de 8 bytes
	call 0005ch		;701e   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,03000h		;7021   ; los colores del tercer tercio
	ld bc,00800h		;7024   ; los 2048 bytes del tercio
	ld a,0f1h		;7027   ; blanco sobre negro
	call 00056h		;7029   ; BIOS FILVRM - Fills VRAM with value
	ret			;702c

; ----------------------------------------------------------------------
; Escribe el texto de HL letra a letra en la ultima fila, hasta un 0. El 8 borra hacia atras y cualquier otro codigo menor de 14 salta de linea.
; ----------------------------------------------------------------------
escribe:
	ld a,(hl)			;702d
	and a			;702e
	jr z,letra_siguiente_1		;702f   ; el 0: se acabo
	push hl			;7031   ; HL va y vuelve de la pila con cada letra
	cp 00eh		;7032
	jr nc,es_letra		;7034   ; de 14 en adelante es una letra
	cp 008h		;7036   ; borrar
	jr nz,salto_de_linea		;7038   ; cualquier otro codigo bajo: linea nueva
	ld hl,(0709eh)		;703a   ; la columna donde toca escribir
	ld a,l			;703d
	and a			;703e
	jr z,apunta_la_columna		;703f   ; ya esta en la primera columna
	dec a			;7041   ; una menos
	ld l,a			;7042
	jr apunta_la_columna		;7043   ; sin escribir nada
es_letra:
	cp 061h		;7045
	jr c,mayuscula		;7047   ; ya es mayuscula
	sub 020h		;7049   ; de minuscula a mayuscula
mayuscula:
	sub 020h		;704b   ; la letra 0 es el espacio
	push af			;704d   ; la letra
	ld hl,01ae0h		;704e   ; la ultima fila de la pantalla
	ld a,(0709eh)		;7051   ; la columna donde toca escribir
	add a,l			;7054   ; mas la columna
	ld l,a			;7055   ; el numero de columna siempre cabe
	pop af			;7056
	call 0004dh		;7057   ; BIOS WRTVRM - Writes data in VRAM | el numero de cuadro es el de la letra
	ld hl,(0709eh)		;705a   ; la columna donde toca escribir
	ld a,l			;705d
	inc a			;705e
	cp 020h		;705f   ; 32 columnas
	jr z,salto_de_linea		;7061   ; era la ultima
	ld l,a			;7063
	jr apunta_la_columna		;7064
salto_de_linea:
	ld hl,00700h		;7066   ; la columna 0
	ld (0709eh),hl		;7069   ; guarda la columna donde toca escribir
	push hl			;706c   ; la columna 0, para despues
	call sube_la_ventana		;706d   ; sube una linea la ventana de texto
	pop hl			;7070
apunta_la_columna:
	ld (0709eh),hl		;7071   ; guarda la columna donde toca escribir
letra_siguiente:
	pop hl			;7074
	inc hl			;7075
	jr escribe		;7076
letra_siguiente_1:
	ret			;7078   ; fin del texto

; ----------------------------------------------------------------------
; Sube una linea las siete filas de arriba de la ventana y borra la ultima.
; ----------------------------------------------------------------------
sube_la_ventana:
	ld hl,01a20h		;7079   ; la segunda fila de la ventana
	ld de,01a00h		;707c   ; la primera
	ld b,007h		;707f   ; siete filas
una_fila:
	push bc			;7081
	ld b,020h		;7082   ; 32 columnas
un_cuadro:
	push bc			;7084
	call 0004ah		;7085   ; BIOS RDVRM - Reads the content of VRAM | lo lee
	ex de,hl			;7088   ; HL y DE se turnan: BIOS escribe donde diga HL
	call 0004dh		;7089   ; BIOS WRTVRM - Writes data in VRAM
	ex de,hl			;708c
	inc hl			;708d
	inc de			;708e
	pop bc			;708f
	djnz un_cuadro		;7090
	pop bc			;7092
	djnz una_fila		;7093   ; siete veces
	ex de,hl			;7095   ; HL, la ultima fila
	ld bc,00020h		;7096   ; la ultima fila, en blanco
	xor a			;7099
	call 00056h		;709a   ; BIOS FILVRM - Fills VRAM with value
	ret			;709d

; ----------------------------------------------------------------------
; DATOS cursor: la columna donde toca escribir y la fila
;   0x709e..0x70a0  (2 bytes)
DATA_cursor:
	defb 000h,007h	; 709e

; ======================================================================
; CODIGO 0x70a0..0x711a  (122 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Escribe una ficha sin partir palabras al final de la linea: mide cada palabra y, si no cabe, salta antes.
; ----------------------------------------------------------------------
escribe_un_sitio:
	ld a,(0f7f8h)		;70a0   ; el numero que manda el BASIC con USR
escribe_ficha:
	call busca_ficha		;70a3   ; busca la ficha numero A
escribe_sin_partir:
	xor a			;70a6
	ld (0711ah),a		;70a7   ; todavia no es la ultima palabra
una_palabra:
	ld b,000h		;70aa   ; las letras de la palabra
	push hl			;70ac   ; se guarda donde empieza
mide_la_palabra:
	ld a,(hl)			;70ad
	cp 020h		;70ae
	jr z,medida		;70b0   ; hasta un espacio
	and a			;70b2
	jr z,medida		;70b3   ; o hasta el final
	inc b			;70b5
	inc hl			;70b6
	jr mide_la_palabra		;70b7
medida:
	and a			;70b9   ; un 0
	jr nz,medida_lista		;70ba   ; no: era un espacio
	ld a,001h		;70bc   ; es la ultima
	ld (0711ah),a		;70be   ; guarda si la palabra es la ultima del texto
medida_lista:
	ld a,b			;70c1
	and a			;70c2
	jr nz,cabe		;70c3
	ld hl,0711bh		;70c5   ; un espacio
	call escribe		;70c8   ; lo escribe
	pop hl			;70cb   ; donde estaba
	inc hl			;70cc
	jr otra_palabra		;70cd   ; sigue
cabe:
	ld a,(0709eh)		;70cf   ; la columna donde toca escribir
	add a,b			;70d2   ; lo que va escrito mas la palabra
	cp 021h		;70d3   ; mas de 32: no cabe
	jr nc,no_cabe		;70d5   ; no cabe en la linea
	ld d,(hl)			;70d7   ; lo que habia
	xor a			;70d8
	ld (hl),a			;70d9   ; un 0 detras para escribir solo la palabra
	pop hl			;70da
	ld a,d			;70db   ; se guarda
	push af			;70dc
	call escribe		;70dd   ; escribe el texto de HL, hasta el 0
	pop af			;70e0
	ld (hl),a			;70e1   ; y vuelve el espacio
	jr otra_palabra		;70e2   ; a por otra
no_cabe:
	ld d,(hl)			;70e4   ; lo que habia
	xor a			;70e5
	ld (hl),a			;70e6   ; el 0 para cortar
	ld a,d			;70e7
	push af			;70e8
	ld hl,0711dh		;70e9   ; el salto de linea
	call escribe		;70ec   ; escribe el texto de HL, hasta el 0
	pop af			;70ef
	pop hl			;70f0   ; el principio de la palabra
	push af			;70f1
	call escribe		;70f2   ; y ahora la palabra
	pop af			;70f5
	ld (hl),a			;70f6   ; y vuelve el espacio
otra_palabra:
	ld a,(0711ah)		;70f7   ; si la palabra es la ultima del texto
	and a			;70fa
	jr z,una_palabra		;70fb   ; queda texto
	ret			;70fd

; ----------------------------------------------------------------------
; Busca la ficha que empieza por A. La direccion de la lista se cambia dentro de la propia instruccion: las descripciones o los mensajes (0x711F).
; ----------------------------------------------------------------------
busca_ficha:
	ld hl,04aeah		;70fe   ; por defecto, las descripciones de los sitios
mira_ficha:
	ld c,(hl)			;7101
	cp c			;7102
	jr z,ficha_encontrada		;7103   ; es esta
	ld b,a			;7105   ; A se guarda en B
	ld a,c			;7106
	cp 0ffh		;7107   ; 0xFF: no esta, y HL se queda en ese byte
	jr z,no_hay_ficha		;7109
	ld a,b			;710b   ; y vuelve
	inc hl			;710c
	ld c,(hl)			;710d   ; el largo del texto
	inc hl			;710e
	ld b,(hl)			;710f
	inc bc			;7110   ; el 0 del final
	inc hl			;7111
	add hl,bc			;7112
	jr mira_ficha		;7113   ; a la ficha siguiente
ficha_encontrada:
	inc hl			;7115   ; se salta el numero y el largo
	inc hl			;7116
	inc hl			;7117
	ret			;7118
no_hay_ficha:
	ret			;7119

; ----------------------------------------------------------------------
; DATOS ultima_palabra: si la palabra que se escribe es la ultima del texto
;   0x711a..0x711b  (1 bytes)
DATA_ultima_palabra:
	defb 000h	; 711a

; ----------------------------------------------------------------------
; DATOS un_espacio: un espacio y un 0
;   0x711b..0x711d  (2 bytes)
DATA_un_espacio:
	defb 020h,000h	; 711b

; ----------------------------------------------------------------------
; DATOS un_salto: un salto de linea y un 0
;   0x711d..0x711f  (2 bytes)
DATA_un_salto:
	defb 00dh,000h	; 711d

; ======================================================================
; CODIGO 0x711f..0x7382  (611 bytes)
; ======================================================================


escribe_mensaje:
	ld hl,059dbh		;711f   ; la lista de los mensajes
	ld (070ffh),hl		;7122   ; la mete en la instruccion de 0x70FE
	call escribe_un_sitio		;7125   ; escribe la descripcion del sitio
	ld hl,04aeah		;7128   ; y vuelve a dejar la de los sitios
	ld (070ffh),hl		;712b   ; lo escribe dentro de la instruccion de 0x70FE
	ret			;712e

; ----------------------------------------------------------------------
; Lee la frase del jugador, con un cursor que es la letra 0x3E de la tabla. Al apretar RETURN la parte en tres: la primera palabra, la segunda y la ultima.
; ----------------------------------------------------------------------
lee_frase:
	ld hl,07384h		;712f   ; el cursor
	call escribe		;7132   ; escribe el texto de HL, hasta el 0
	ld hl,07386h		;7135   ; un paso atras, encima del cursor
	call escribe		;7138   ; escribe el texto de HL, hasta el 0
lee_tecla:
	call 0009fh		;713b   ; BIOS CHGET - One character input (waiting)
	push af			;713e
	call 000c0h		;713f   ; BIOS BEEP - Generates beep | un pitido por tecla
	pop af			;7142
	cp 00eh		;7143   ; 13 o menos: RETURN o borrar
	jr c,borrar_o_return		;7145   ; no es una letra
	cp 05bh		;7147   ; de la Z en adelante, no vale: hay que escribir en mayusculas
	jr nc,lee_tecla		;7149
	ex af,af'			;714b   ; la letra, a A'
	ld a,(0709eh)		;714c   ; la columna donde toca escribir
	cp 01fh		;714f   ; la linea esta llena
	jr nc,lee_tecla		;7151
	ex af,af'			;7153   ; y vuelve
	ld hl,(0738ch)		;7154   ; donde va la letra siguiente
	ld (hl),a			;7157   ; la letra, detras de las demas
	inc hl			;7158
	ld (0738ch),hl		;7159   ; guarda donde va la letra siguiente
	xor a			;715c   ; un 0 al final
	ld (hl),a			;715d
	dec hl			;715e   ; la letra recien puesta
	call escribe		;715f   ; escribe el texto de HL, hasta el 0
pinta_el_cursor:
	ld a,021h		;7162   ; cambia el 32 de 0x705F por 33: el cursor no salta de linea al llegar al borde
	ld (07060h),a		;7164   ; lo escribe dentro de la instruccion de 0x705F
	ld hl,07384h		;7167   ; el cursor
	call escribe		;716a   ; escribe el texto de HL, hasta el 0
	ld a,020h		;716d   ; vuelve a ser 32
	ld (07060h),a		;716f   ; lo escribe dentro de la instruccion de 0x705F
	ld hl,07386h		;7172   ; un paso atras
	call escribe		;7175   ; escribe el texto de HL, hasta el 0
	jr lee_tecla		;7178   ; a por otra
borrar_o_return:
	cp 008h		;717a
	jr nz,return		;717c   ; no es borrar
	ld a,(0709eh)		;717e   ; la columna donde toca escribir
	and a			;7181
	jr z,borrar_o_return_1		;7182   ; no queda nada que borrar
	ld hl,(0738ch)		;7184   ; donde va la letra siguiente
	dec hl			;7187   ; una atras
	xor a			;7188
	ld (hl),a			;7189   ; quita la ultima letra
	ld (0738ch),hl		;718a   ; guarda donde va la letra siguiente
	ld a,021h		;718d   ; otra vez 33 columnas
	ld (07060h),a		;718f   ; lo escribe dentro de la instruccion de 0x705F
	ld hl,0711bh		;7192   ; un espacio encima del cursor
	call escribe		;7195   ; escribe el texto de HL, hasta el 0
	ld a,020h		;7198   ; y otra vez 32
	ld (07060h),a		;719a   ; lo escribe dentro de la instruccion de 0x705F
	ld hl,07386h		;719d   ; tres pasos: a la letra, al cursor y otra vez a la letra
	call escribe		;71a0   ; escribe el texto de HL, hasta el 0
	ld hl,07386h		;71a3   ; un paso atras
	call escribe		;71a6   ; escribe el texto de HL, hasta el 0
	ld hl,07384h		;71a9   ; el cursor
	call escribe		;71ac   ; escribe el texto de HL, hasta el 0
	ld hl,07386h		;71af   ; un paso atras
	call escribe		;71b2   ; escribe el texto de HL, hasta el 0
borrar_o_return_1:
	jr lee_tecla		;71b5   ; a por otra tecla
return:
	cp 00dh		;71b7   ; RETURN
	jr nz,lee_tecla		;71b9   ; ninguna otra vale
	ld hl,0711bh		;71bb   ; borra el cursor
	call escribe		;71be   ; escribe el texto de HL, hasta el 0
	ld hl,0711dh		;71c1   ; y salta de linea
	call escribe		;71c4   ; escribe el texto de HL, hasta el 0
	ld hl,(0738ch)		;71c7   ; donde va la letra siguiente
	xor a			;71ca
	ld (hl),a			;71cb   ; un 0 al final de la frase
	ld de,(0738eh)		;71cc   ; donde empieza la frase
	and a			;71d0   ; sin acarreo
	sbc hl,de		;71d1
	ld (0738ah),hl		;71d3   ; cuantas letras
	ex de,hl			;71d6
	ld (0738ch),hl		;71d7   ; para la frase siguiente se escribe otra vez desde el principio
	ld hl,073b3h		;71da   ; borra las tres palabras de antes
	call borra_palabra		;71dd   ; borra los 16 bytes de una palabra
	ld hl,073c3h		;71e0   ; la ultima
	call borra_palabra		;71e3   ; borra los 16 bytes de una palabra
	ld hl,073d3h		;71e6   ; y la segunda
	call borra_palabra		;71e9   ; borra los 16 bytes de una palabra
quita_espacios:
	ld hl,(0738ch)		;71ec   ; donde va la letra siguiente
quita_espacios_1:
	ld a,(hl)			;71ef
	cp 020h		;71f0
	jr nz,mira_el_final		;71f2   ; no hay espacios delante
	inc hl			;71f4
	ld (0738ch),hl		;71f5   ; guarda donde va la letra siguiente
	ld a,(0738ah)		;71f8   ; cuantas letras tiene la frase
	dec a			;71fb
	ld (0738ah),a		;71fc   ; guarda cuantas letras tiene la frase
	jr quita_espacios_1		;71ff   ; mira otra vez
mira_el_final:
	ld bc,(0738ah)		;7201   ; cuantas letras tiene la frase
	add hl,bc			;7205
	dec hl			;7206   ; la ultima letra
mira_el_final_1:
	ld a,(hl)			;7207
	cp 020h		;7208   ; un espacio detras
	jr nz,separa_el_verbo		;720a
	ld a,(0738ah)		;720c   ; cuantas letras tiene la frase
	and a			;720f
	jr z,separa_el_verbo		;7210   ; no queda nada
	dec a			;7212
	ld (0738ah),a		;7213   ; guarda cuantas letras tiene la frase
	xor a			;7216
	ld (hl),a			;7217   ; lo quita
	dec hl			;7218
	jr mira_el_final_1		;7219   ; mira otra vez
separa_el_verbo:
	ld hl,(0738ch)		;721b   ; donde va la letra siguiente
	ld bc,00000h		;721e   ; la cuenta, a 0
cuenta_el_verbo:
	ld a,(hl)			;7221
	cp 020h		;7222
	jr z,copia_el_verbo		;7224   ; hasta el primer espacio
	and a			;7226
	jr z,copia_el_verbo		;7227
	inc c			;7229
	inc hl			;722a
	jr cuenta_el_verbo		;722b
copia_el_verbo:
	ld (07388h),hl		;722d   ; guarda por donde va el reparto de la frase
	ld a,c			;7230
	and a			;7231
	jr z,separa_la_ultima		;7232   ; no hay nada
	cp 010h		;7234   ; 16 letras o mas no caben
	jr nc,separa_la_ultima		;7236   ; demasiado larga
	ld hl,(0738ch)		;7238   ; donde va la letra siguiente
	ld de,073b3h		;723b   ; la primera palabra de la frase
	ldir		;723e   ; a la primera palabra
separa_la_ultima:
	ld bc,(0738ah)		;7240   ; cuantas letras tiene la frase
	ld hl,(0738ch)		;7244   ; donde va la letra siguiente
	add hl,bc			;7247   ; el final de la frase
	dec hl			;7248
	ld bc,00000h		;7249   ; la cuenta, a 0
cuenta_la_ultima:
	ld a,(hl)			;724c
	cp 020h		;724d
	jr z,copia_la_ultima		;724f   ; hacia atras hasta un espacio
	ld a,(0738ah)		;7251   ; cuantas letras tiene la frase
	and a			;7254
	jr z,copia_la_ultima		;7255
	inc c			;7257
	dec hl			;7258
	ld de,(0738eh)		;7259   ; donde empieza la frase
	rst 20h			;725d   ; compara HL con el principio
	jr c,copia_la_ultima		;725e   ; ya se ha pasado del principio
	jr cuenta_la_ultima		;7260
copia_la_ultima:
	ld a,c			;7262
	and a			;7263
	jr z,separa_la_segunda		;7264   ; no hay nada
	cp 010h		;7266
	jr nc,separa_la_segunda		;7268   ; demasiado larga
	inc hl			;726a   ; HL, su primera letra
	ld de,073c3h		;726b   ; detras de la primera
	ldir		;726e   ; la ultima palabra
separa_la_segunda:
	ld hl,(07388h)		;7270   ; por donde va el reparto de la frase
desde_aqui:
	ld bc,00000h		;7273   ; la cuenta, a 0
cuenta_la_segunda:
	ld a,(hl)			;7276
	cp 020h		;7277
	jr z,mira_si_es_corta		;7279
	and a			;727b
	jr z,mira_si_es_corta		;727c   ; hasta el final
	inc c			;727e
	inc hl			;727f
	ld de,(0738eh)		;7280   ; donde empieza la frase
	push hl			;7284
	ld hl,(0738ah)		;7285   ; cuantas letras tiene la frase
	add hl,de			;7288   ; donde acaba la frase
	ex de,hl			;7289
	pop hl			;728a
	rst 20h			;728b   ; compara HL con el final
	jr nc,copia_la_segunda		;728c   ; no queda mas frase: vale la que haya, aunque sea corta
	jr cuenta_la_segunda		;728e
mira_si_es_corta:
	inc hl			;7290
	ld a,c			;7291
	cp 004h		;7292   ; menos de cuatro letras
	jr c,desde_aqui		;7294   ; EL, LA, DEL o CON: se salta y mira la siguiente
	dec hl			;7296   ; el final de la palabra
copia_la_segunda:
	sbc hl,bc		;7297   ; su primera letra
	ld de,073d3h		;7299   ; la segunda palabra que cuenta
	ldir		;729c
	ld hl,07391h		;729e   ; la primera letra de la frase
	ld (0738ch),hl		;72a1   ; guarda donde va la letra siguiente
	ret			;72a4
borra_palabra:
	push hl			;72a5
	ld (hl),000h		;72a6   ; el primer byte
	pop de			;72a8
	inc de			;72a9
	ld bc,0000fh		;72aa   ; 15 bytes mas
	ldir		;72ad
	ret			;72af

; ----------------------------------------------------------------------
; Prueba los numeros de palabra de 100 a 1 hasta que uno case con lo escrito. A devuelve el numero, o 0.
; ----------------------------------------------------------------------
que_verbo:
	ld b,064h		;72b0   ; del 100 al 1
prueba_verbo:
	push bc			;72b2
	ld hl,06b76h		;72b3   ; la lista de los verbos
	ld de,073b3h		;72b6   ; la primera palabra de la frase
	call busca_palabra		;72b9   ; busca la palabra con el numero B
	pop bc			;72bc   ; el numero que se probaba
	and a			;72bd
	jr nz,esta_es		;72be   ; esa es
	djnz prueba_verbo		;72c0   ; el siguiente
ninguna:
	xor a			;72c2
	ld (07383h),a		;72c3   ; guarda el numero de la palabra reconocida; 0, ninguna
	ret			;72c6
esta_es:
	ld a,b			;72c7   ; el numero
	ld (07383h),a		;72c8   ; guarda el numero de la palabra reconocida; 0, ninguna
	ret			;72cb
esta_es_1:
	ret			;72cc
que_ultima:
	ld b,064h		;72cd   ; del 100 al 1
prueba_ultima:
	push bc			;72cf
	ld hl,068ddh		;72d0   ; la lista de las demas palabras
	ld de,073c3h		;72d3   ; la ultima palabra
	call busca_palabra		;72d6   ; busca la palabra con el numero B
	pop bc			;72d9
	and a			;72da
	jr nz,esta_es		;72db   ; esa es
	djnz prueba_ultima		;72dd   ; el siguiente
	jr ninguna		;72df   ; ninguna vale
prueba_ultima_1:
	ret			;72e1
que_segunda:
	ld b,064h		;72e2   ; del 100 al 1
prueba_segunda:
	push bc			;72e4
	ld hl,068ddh		;72e5   ; la lista de las demas palabras
	ld de,073d3h		;72e8   ; la segunda palabra, sin contar las cortas
	call busca_palabra		;72eb   ; busca la palabra con el numero B
	pop bc			;72ee
	and a			;72ef
	jr nz,esta_es		;72f0   ; esa es
	djnz prueba_segunda		;72f2   ; el siguiente
	jr ninguna		;72f4   ; ninguna vale
prueba_segunda_1:
	ret			;72f6

; ----------------------------------------------------------------------
; Compara lo escrito (DE) con todas las palabras del numero B. Vale si coinciden enteras; en las de cinco letras o mas sobra con que falle la ultima.
; EXAMINA vale por EXAMINAR, y MIRA por MIRAR.
; ----------------------------------------------------------------------
busca_palabra:
	ld a,b			;72f7
	ld (0734bh),de		;72f8   ; se guarda dentro de la instruccion de 0x734A
mira_numero:
	ld bc,00000h		;72fc
	ld c,(hl)			;72ff   ; el numero
	cp c			;7300   ; es este
	jr z,numero_encontrado		;7301
	inc c			;7303   ; si era 0xFF, ahora es 0
	jr z,no_es_ninguna		;7304   ; 0xFF: no queda ninguna
	inc hl			;7306
	inc hl			;7307
	ld c,(hl)			;7308   ; el largo
	inc hl			;7309
	add hl,bc			;730a
	inc hl			;730b   ; se salta el 0
	jr mira_numero		;730c   ; a la siguiente
numero_encontrado:
	push hl			;730e
	push de			;730f
	call cuenta_escrito		;7310   ; cuantas letras se han escrito
	pop de			;7313
	pop hl			;7314
	inc hl			;7315
	ld b,(hl)			;7316   ; cuantas palabras tiene
	inc hl			;7317
	inc hl			;7318
compara_palabra:
	ex af,af'			;7319
	xor a			;731a   ; A' cuenta las letras de la lista
	ex af,af'			;731b
	ld c,000h		;731c   ; C, las que coinciden
compara_letra:
	ld a,(hl)			;731e
	cp 02ch		;731f
	jr z,fin_de_palabra		;7321   ; la coma: fin de la palabra
	ld a,(de)			;7323
	cp (hl)			;7324
	jr z,cuenta_letra		;7325   ; una mas
	xor a			;7327   ; distintas: cambia el inc c de debajo por un nop y ya no se cuenta ninguna mas
	ld (cuenta_letra),a		;7328   ; lo escribe dentro de la instruccion de 0x732B
cuenta_letra:
	inc c			;732b   ; esta instruccion la cambia el propio programa
	inc hl			;732c
	inc de			;732d
	ex af,af'			;732e
	inc a			;732f   ; una letra mas en la palabra de la lista
	ex af,af'			;7330
	jr compara_letra		;7331   ; la siguiente
fin_de_palabra:
	ld a,00ch		;7333   ; repone el inc c
	ld (cuenta_letra),a		;7335   ; lo escribe dentro de la instruccion de 0x732B
	ex af,af'			;7338   ; las letras de la palabra de la lista
	push af			;7339
	ex af,af'			;733a
	pop af			;733b
	cp 005h		;733c   ; cinco
	jr c,palabra_corta		;733e   ; menos de cinco letras: tienen que coincidir todas
	sub c			;7340   ; las que han fallado
	jr nc,cuantas_fallan		;7341   ; no puede salir negativo
	neg		;7343
cuantas_fallan:
	cp 002h		;7345
	jr c,mira_el_largo		;7347   ; como mucho una
palabra_siguiente:
	inc hl			;7349
	ld de,00000h		;734a   ; lo escrito, otra vez desde el principio
	djnz compara_palabra		;734d   ; la siguiente palabra del mismo numero
no_es_ninguna:
	xor a			;734f
	ld (07383h),a		;7350   ; guarda el numero de la palabra reconocida; 0, ninguna
	ret			;7353
mira_el_largo:
	ld a,(07382h)		;7354   ; las letras de la palabra escrita
	sub c			;7357   ; tampoco puede sobrar mas de una letra
	jr nc,largo_bueno		;7358
	neg		;735a
largo_bueno:
	cp 002h		;735c
	jr nc,palabra_siguiente		;735e   ; se ha escrito de mas o de menos
	ld a,001h		;7360   ; si es
	ld (07383h),a		;7362   ; guarda el numero de la palabra reconocida; 0, ninguna
	ret			;7365
palabra_corta:
	cp c			;7366
	jr z,corta_igual		;7367   ; enteras
	jr palabra_siguiente		;7369
cuenta_escrito:
	ld c,000h		;736b   ; la cuenta, a 0
otra_escrita:
	ld a,(de)			;736d
	and a			;736e
	jr z,escrito_contado		;736f
	inc c			;7371
	inc de			;7372
	jr otra_escrita		;7373
escrito_contado:
	ld a,c			;7375
	ld (07382h),a		;7376   ; guarda las letras de la palabra escrita
	ret			;7379
corta_igual:
	ld a,(07382h)		;737a   ; y lo escrito tiene que medir lo mismo
	cp c			;737d
	jr z,mira_el_largo		;737e   ; si, vale
	jr palabra_siguiente		;7380

; ----------------------------------------------------------------------
; DATOS reconocida: las letras de la palabra escrita y el numero encontrado
;   0x7382..0x7384  (2 bytes)
DATA_reconocida:
	defb 000h,000h	; 7382

; ----------------------------------------------------------------------
; DATOS texto_cursor: el cursor
;   0x7384..0x7386  (2 bytes)
DATA_texto_cursor:
	defb 03eh,000h	; 7384

; ----------------------------------------------------------------------
; DATOS texto_atras: un paso atras
;   0x7386..0x7388  (2 bytes)
DATA_texto_atras:
	defb 008h,000h	; 7386

; ----------------------------------------------------------------------
; DATOS punteros: por donde va el reparto, cuantas letras hay, donde va la
;   siguiente y donde empieza la frase
;   0x7388..0x7390  (8 bytes)
DATA_punteros:
	defw 00000h	; 7388
	defw 00000h	; 738a
	defw 07391h	; 738c
	defw 07391h	; 738e

; ----------------------------------------------------------------------
; DATOS frase: la frase escrita, desde 0x7391
;   0x7390..0x73b3  (35 bytes)
DATA_frase:
	defb 020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7390   ...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73a0  ................
	defb 000h,000h,000h	; 73b0

; ----------------------------------------------------------------------
; DATOS palabras: la primera palabra, la ultima y la segunda, 16 bytes cada
;   una
;   0x73b3..0x73e3  (48 bytes)
DATA_palabras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73d3  ................

; ----------------------------------------------------------------------
; DATOS relleno: trece bytes sin uso
;   0x73e3..0x73f0  (13 bytes)
DATA_relleno:
	defb 005h,07dh,0e1h,0cbh,047h,028h,004h,0fdh,0cbh,002h,0ceh,0e6h,03eh	; 73e3  .}..G(......>

; ======================================================================
; CODIGO 0x73f0..0x769e  (686 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Pone cada objeto en su sitio. En la memoria cada sitio tiene una ficha: su numero y parejas de objeto y peso.
; ----------------------------------------------------------------------
empieza_la_partida:
	ld hl,0da10h		;73f0   ; las fichas de los sitios
	ld de,0da11h		;73f3
	ld (hl),000h		;73f6
	ld bc,0052dh		;73f8   ; 1325 bytes
	ldir		;73fb   ; las borra
	ld hl,0df3fh		;73fd   ; lo que llevas
	ld de,0df40h		;7400
	ld (hl),000h		;7403
	ld bc,00012h		;7405   ; y dieciocho mas
	ldir		;7408   ; lo borra
	ld hl,076a6h		;740a   ; la lista de los sitios
	ld de,0da10h		;740d   ; las fichas de los sitios
	ld b,022h		;7410   ; cuantas fichas hay, con la del sitio 0, que es <<ninguna parte>>
ficha_de_sitio:
	ld a,(hl)			;7412
	ld (de),a			;7413   ; el numero, al principio de su ficha
	push hl			;7414
	ld hl,00027h		;7415   ; a la ficha siguiente
	add hl,de			;7418
	ex de,hl			;7419
	pop hl			;741a
	inc hl			;741b
	djnz ficha_de_sitio		;741c
	ld de,076c8h		;741e   ; donde empieza cada objeto
un_objeto:
	ld a,(de)			;7421
	cp 0ffh		;7422
	jr z,acaba_de_poner		;7424   ; 0xFF: ya estan todos
	call busca_sitio		;7426   ; busca la ficha del sitio A
hueco_en_el_sitio:
	ld a,(hl)			;7429
	and a			;742a
	jr nz,hueco_ocupado		;742b   ; hay algo: al hueco siguiente
	inc de			;742d
	ld a,(de)			;742e   ; el objeto
	ld (hl),a			;742f   ; al primer hueco libre
	inc de			;7430
	inc hl			;7431
	ld a,(de)			;7432   ; y su peso
	ld (hl),a			;7433   ; al lado
	inc de			;7434
	jr un_objeto		;7435
hueco_ocupado:
	inc hl			;7437
	inc hl			;7438
	jr hueco_en_el_sitio		;7439
acaba_de_poner:
	ld a,001h		;743b   ; el sitio 1
	ld (076a4h),a		;743d   ; guarda aqui solo se escribe: no lo lee nadie
	ld (0df54h),a		;7440   ; guarda el sitio donde estas
	dec a			;7443
	ld (0df53h),a		;7444   ; no llevas nada
	ret			;7447
busca_sitio:
	ld hl,0da10h		;7448   ; las fichas de los sitios
mira_sitio:
	ld c,(hl)			;744b
	cp c			;744c
	jr z,sitio_encontrado		;744d   ; es este
	ld bc,00027h		;744f   ; lo que ocupa una ficha
	add hl,bc			;7452
	jr mira_sitio		;7453   ; la siguiente
sitio_encontrado:
	inc hl			;7455   ; donde empiezan sus objetos
	ret			;7456
describe:
	push af			;7457
	call escribe_ficha		;7458   ; escribe la ficha numero A
	xor a			;745b   ; todavia no se ha escrito ningun objeto
	ld (076a3h),a		;745c   ; guarda si ya se ha escrito algo de la lista
	pop af			;745f
	call busca_sitio		;7460   ; busca la ficha del sitio A
	ld b,013h		;7463   ; los huecos de la ficha
un_hueco:
	push bc			;7465
	push hl			;7466
	ld a,(hl)			;7467
	and a			;7468
	jr z,hueco_siguiente		;7469   ; vacio
	call escribe_objeto		;746b   ; escribe el nombre de un objeto de la lista
hueco_siguiente:
	pop hl			;746e
	pop bc			;746f
	inc hl			;7470
	inc hl			;7471
	djnz un_hueco		;7472
	ld hl,0769eh		;7474   ; un paso atras, encima de la ultima coma
	call escribe		;7477   ; escribe el texto de HL, hasta el 0
	ld hl,0711dh		;747a   ; y salta de linea
	call escribe		;747d   ; escribe el texto de HL, hasta el 0
	ret			;7480

; ----------------------------------------------------------------------
; Escribe el nombre del objeto A. Antes del primero dice el mensaje 253 (<<Tambien puedes observar que hay>>); la lista de lo que llevas cambia ese numero.
; ----------------------------------------------------------------------
escribe_objeto:
	push af			;7481
	ld a,(076a3h)		;7482   ; si ya se ha escrito algo de la lista
	and a			;7485
	jr nz,busca_el_nombre		;7486   ; no es el primero
	ld a,0fdh		;7488   ; el mensaje 253; 0x75B9 lo cambia por el 239 dentro de esta instruccion
	ld (0f7f8h),a		;748a   ; guarda el numero que manda el BASIC con USR
	call escribe_mensaje		;748d   ; escribe el mensaje
	ld hl,0711bh		;7490   ; un espacio y un 0
	call escribe		;7493   ; escribe el texto de HL, hasta el 0
busca_el_nombre:
	pop af			;7496
	ld hl,07702h		;7497   ; los nombres de los objetos
mira_nombre:
	ld c,(hl)			;749a
	cp c			;749b
	jr z,nombre_encontrado		;749c   ; es este
	push af			;749e
salta_nombre:
	ld a,(hl)			;749f
	and a			;74a0
	jr z,fin_del_nombre		;74a1
	inc hl			;74a3
	jr salta_nombre		;74a4
fin_del_nombre:
	pop af			;74a6
	inc hl			;74a7
	jr mira_nombre		;74a8
nombre_encontrado:
	inc hl			;74aa
	call escribe_sin_partir		;74ab   ; escribe el texto de HL sin partir palabras
	ld hl,076a1h		;74ae   ; una coma
	call escribe		;74b1   ; escribe el texto de HL, hasta el 0
	ld a,001h		;74b4
	ld (076a3h),a		;74b6   ; guarda si ya se ha escrito algo de la lista
	ret			;74b9

; ----------------------------------------------------------------------
; Escribe una cadena del BASIC: USR deja en 0xF7F8 la direccion de su ficha, que es el largo y donde esta.
; ----------------------------------------------------------------------
escribe_cadena:
	ld hl,(0f7f8h)		;74ba   ; el numero que manda el BASIC con USR
	ld c,(hl)			;74bd   ; el largo
	ld b,000h		;74be
	inc hl			;74c0
	ld a,(hl)			;74c1
	inc hl			;74c2   ; donde estan las letras
	ld h,(hl)			;74c3
	ld l,a			;74c4   ; HL, las letras
	push hl			;74c5
	add hl,bc			;74c6   ; el byte de detras de la cadena
	ld c,(hl)			;74c7
	xor a			;74c8   ; se cambia por un 0
	ld (hl),a			;74c9
	ex de,hl			;74ca
	pop hl			;74cb
	ld a,c			;74cc
	push af			;74cd   ; se guardan la letra y las direcciones
	push bc			;74ce
	push de			;74cf
	call escribe		;74d0   ; escribe el texto de HL, hasta el 0
	pop de			;74d3
	pop bc			;74d4
	pop af			;74d5
	ld a,c			;74d6
	ld (de),a			;74d7   ; y se repone
	ret			;74d8
esta_aqui:
	ld a,(0f7f8h)		;74d9   ; el objeto
	push af			;74dc
	ld a,(0df54h)		;74dd   ; el sitio donde estas
	call busca_sitio		;74e0   ; busca la ficha del sitio A
	pop af			;74e3
	call busca_en_la_ficha		;74e4   ; busca el objeto A en la ficha del sitio
	and a			;74e7
	jr z,respuesta_aqui		;74e8   ; no esta: 0
	ld a,001h		;74ea   ; esta: 1
respuesta_aqui:
	ld (0df55h),a		;74ec   ; guarda la respuesta para el BASIC
	ret			;74ef
busca_en_la_ficha:
	ld b,013h		;74f0   ; los huecos de la ficha
mira_hueco:
	ld c,(hl)			;74f2
	cp c			;74f3
	jr z,hueco_encontrado		;74f4   ; es ese
	inc hl			;74f6
	inc hl			;74f7
	djnz mira_hueco		;74f8
	xor a			;74fa   ; no esta
hueco_encontrado:
	ret			;74fb
aqui_o_contigo:
	xor a			;74fc
	ld (0df56h),a		;74fd   ; guarda la otra respuesta para el BASIC
	call esta_aqui		;7500   ; mira si el objeto esta en este sitio
	and a			;7503   ; esta aqui
	jr nz,ya_esta		;7504   ; ya no hace falta mirar lo que llevas
lo_llevas:
	ld a,(0f7f8h)		;7506   ; el numero que manda el BASIC con USR
	call busca_en_lo_que_llevas		;7509   ; busca el objeto A en lo que llevas
	and a			;750c
	jr nz,si_lo_llevas		;750d   ; lo llevas
	ld (0df55h),a		;750f   ; guarda la respuesta para el BASIC
ya_esta:
	ret			;7512
si_lo_llevas:
	ld a,001h		;7513
	ld (0df56h),a		;7515   ; guarda la otra respuesta para el BASIC
	ret			;7518
busca_en_lo_que_llevas:
	ld hl,0df3fh		;7519   ; lo que llevas
	ld b,013h		;751c   ; los huecos
mira_lo_que_llevas:
	ld c,(hl)			;751e
	cp c			;751f
	jr z,lo_lleva		;7520   ; lo llevas
	inc hl			;7522
	djnz mira_lo_que_llevas		;7523
	xor a			;7525   ; no lo llevas
	ret			;7526
lo_lleva:
	ld a,001h		;7527   ; 1: si
	ret			;7529
orden_verbo:
	call que_verbo		;752a   ; que verbo es
	ld (0df55h),a		;752d   ; guarda la respuesta para el BASIC
	ret			;7530
orden_segunda:
	call que_segunda		;7531   ; que nombre es la segunda palabra
	ld (0df55h),a		;7534   ; guarda la respuesta para el BASIC
	ret			;7537
orden_ultima:
	call que_ultima		;7538   ; que nombre es la ultima palabra
	ld (0df55h),a		;753b   ; guarda la respuesta para el BASIC
	ret			;753e
orden_describe:
	ld a,(0df54h)		;753f   ; el sitio donde estas
	call describe		;7542   ; describe el sitio y lo que hay
	ret			;7545

; ----------------------------------------------------------------------
; Pasa el objeto 0xDF57 al sitio 0xDF58, este donde este: lo quita del sitio donde lo encuentre, o de lo que llevas.
; ----------------------------------------------------------------------
traslada:
	ld a,(0df57h)		;7546   ; que objeto
	ld b,022h		;7549   ; los sitios, uno a uno
	ld hl,076a6h		;754b   ; Los numeros de los sitios (34, con el 0, que es <<ninguna parte>>), en el orden en que t
mira_en_este_sitio:
	push hl			;754e   ; se guardan la lista, la cuenta y el objeto
	push bc			;754f
	push af			;7550
	ld a,(hl)			;7551
	call busca_sitio		;7552   ; su ficha
	pop af			;7555
	call busca_en_la_ficha		;7556   ; busca el objeto A en la ficha del sitio
	pop bc			;7559
	and a			;755a
	jr nz,quita_del_sitio		;755b   ; aqui esta
	ld a,(0df57h)		;755d   ; que objeto
	pop hl			;7560
	inc hl			;7561
	djnz mira_en_este_sitio		;7562
	call busca_en_lo_que_llevas		;7564   ; no esta en ningun sitio: a ver si lo llevas
	and a			;7567
	jr nz,quita_de_encima		;7568   ; lo llevas
	ret			;756a   ; ni eso: no hace nada, y el objeto no aparece
quita_del_sitio:
	xor a			;756b   ; el hueco, libre
	ld (hl),a			;756c   ; se quita
	inc hl			;756d
	ld a,(hl)			;756e
	ld (076a5h),a		;756f   ; se guarda el peso
	xor a			;7572
	ld (hl),a			;7573   ; y su peso
	pop hl			;7574
	jr pon_en_el_sitio		;7575
quita_de_encima:
	xor a			;7577   ; HL apunta al hueco, y queda libre
	ld (hl),a			;7578
	ld a,(0df57h)		;7579   ; que objeto
	call busca_peso		;757c   ; su peso, de la lista de los objetos
	ld a,(076a5h)		;757f   ; el peso del objeto
	ld c,a			;7582   ; lo que pesa
	ld a,(0df53h)		;7583   ; lo que pesa lo que llevas
	sub c			;7586
	ld (0df53h),a		;7587   ; se descuenta
pon_en_el_sitio:
	ld a,(0df58h)		;758a   ; a que sitio
	call busca_sitio		;758d   ; la ficha de ese sitio; la primera es la del 0, que es <<ninguna parte>>
	ld b,013h		;7590   ; los huecos
busca_hueco:
	ld a,(hl)			;7592
	and a			;7593
	jr z,hueco_libre		;7594   ; libre
	inc hl			;7596
	inc hl			;7597
	jr busca_hueco		;7598
hueco_libre:
	ld a,(0df57h)		;759a   ; que objeto
	ld (hl),a			;759d   ; el objeto
	inc hl			;759e
	ld a,(076a5h)		;759f   ; el peso del objeto
	ld (hl),a			;75a2   ; y su peso
	ret			;75a3
busca_peso:
	ld hl,076c8h		;75a4   ; la lista de los objetos
	ld b,013h		;75a7   ; cuantos hay
mira_peso:
	inc hl			;75a9   ; se salta el sitio
	ld c,(hl)			;75aa
	cp c			;75ab
	jr z,peso_encontrado		;75ac   ; es este
	inc hl			;75ae
	inc hl			;75af
	djnz mira_peso		;75b0
	ret			;75b2
peso_encontrado:
	inc hl			;75b3
	ld a,(hl)			;75b4   ; su peso
	ld (076a5h),a		;75b5   ; guarda el peso del objeto
	ret			;75b8

; ----------------------------------------------------------------------
; La orden INVENTARIO: la misma lista que la de un sitio, pero con el mensaje 239 (<<Llevas>>).
; ----------------------------------------------------------------------
orden_inventario:
	xor a			;75b9
	ld (076a3h),a		;75ba   ; guarda si ya se ha escrito algo de la lista
	ld a,0efh		;75bd   ; el mensaje 239
	ld (07489h),a		;75bf   ; lo mete en la instruccion de 0x7488
	ld hl,0df3fh		;75c2   ; lo que llevas
	ld b,013h		;75c5   ; los huecos
una_cosa:
	push bc			;75c7
	push hl			;75c8
	ld a,(hl)			;75c9
	and a			;75ca
	jr z,cosa_siguiente		;75cb   ; un hueco vacio
	call escribe_objeto		;75cd   ; escribe el nombre de un objeto de la lista
cosa_siguiente:
	pop hl			;75d0
	pop bc			;75d1
	inc hl			;75d2
	djnz una_cosa		;75d3
	ld hl,0769eh		;75d5   ; un paso atras, encima de la ultima coma
	call escribe		;75d8   ; escribe el texto de HL, hasta el 0
	ld hl,0711dh		;75db   ; un salto de linea y un 0
	call escribe		;75de   ; escribe el texto de HL, hasta el 0
	ld a,0fdh		;75e1   ; y vuelve a dejar el 253
	ld (07489h),a		;75e3   ; lo escribe dentro de la instruccion de 0x7488
	ret			;75e6

; ----------------------------------------------------------------------
; COGER: el objeto tiene que estar en el sitio y no puedes pasar de 110 de peso.
; ----------------------------------------------------------------------
coge:
	ld a,(0f7f8h)		;75e7   ; el numero que manda el BASIC con USR
	ld b,013h		;75ea   ; los huecos
	ld hl,0df3fh		;75ec   ; lo que llevas
ya_lo_llevas:
	ld c,(hl)			;75ef
	cp c			;75f0
	jr z,mensaje_ya_lo_tienes		;75f1   ; lo llevas ya
	inc hl			;75f3
	djnz ya_lo_llevas		;75f4
	push af			;75f6
	ld a,(0df54h)		;75f7   ; el sitio donde estas
	call busca_sitio		;75fa   ; busca la ficha del sitio A
	pop af			;75fd
	ld b,013h		;75fe
busca_aqui:
	ld c,(hl)			;7600
	cp c			;7601
	jr z,a_ver_si_cabe		;7602   ; aqui esta
	inc hl			;7604
	inc hl			;7605
	djnz busca_aqui		;7606
	jr mensaje_no_esta		;7608   ; no esta aqui
a_ver_si_cabe:
	push hl			;760a
	inc hl			;760b
	ld c,(hl)			;760c   ; su peso
	ld a,(0df53h)		;760d   ; lo que pesa lo que llevas
	add a,c			;7610   ; mas lo que llevas
	cp 064h		;7611   ; 100: en esta parte se puede llevar menos
	jr nc,mensaje_demasiado		;7613   ; es demasiado
	ld (0df53h),a		;7615   ; guarda lo que pesa lo que llevas
	pop hl			;7618
	ld a,(hl)			;7619
	ld (0df57h),a		;761a   ; guarda que objeto
	xor a			;761d   ; deja libre el hueco del sitio
	ld (hl),a			;761e
	inc hl			;761f
	xor a			;7620
	ld (hl),a			;7621
	ld hl,0df3fh		;7622   ; lo que llevas
	ld b,013h		;7625   ; los huecos de lo que llevas
hueco_encima:
	ld a,(hl)			;7627
	and a			;7628
	jr z,a_la_bolsa		;7629   ; un hueco
	inc hl			;762b
	djnz hueco_encima		;762c
	ret			;762e   ; estan todos ocupados: el objeto se pierde
a_la_bolsa:
	ld a,(0df57h)		;762f   ; que objeto
	ld (hl),a			;7632   ; ahi se queda
	ld a,0feh		;7633   ; el 254 (<<Muy bien>>): se carga y no se dice, porque donde iba la llamada hay tres nop
	nop			;7635
	nop			;7636
	nop			;7637
	ret			;7638
mensaje_ya_lo_tienes:
	ld a,0f5h		;7639   ; el 245
	call di_mensaje		;763b   ; escribe el mensaje numero A
	ret			;763e
mensaje_no_esta:
	ld a,0fch		;763f   ; el 252
	call di_mensaje		;7641   ; escribe el mensaje numero A
	ret			;7644
mensaje_demasiado:
	ld a,0f8h		;7645   ; el 248
	call di_mensaje		;7647   ; escribe el mensaje numero A
	ret			;764a

; ----------------------------------------------------------------------
; DEJAR: lo contrario que COGER.
; ----------------------------------------------------------------------
deja:
	ld a,(0f7f8h)		;764b   ; el numero que manda el BASIC con USR
	ld hl,0df3fh		;764e   ; lo que llevas
	ld b,013h		;7651   ; los huecos
busca_encima:
	ld c,(hl)			;7653
	cp c			;7654
	jr z,suelta		;7655   ; lo llevas
	inc hl			;7657
	djnz busca_encima		;7658
	ld a,0f6h		;765a   ; el 246: no lo tienes
	call di_mensaje		;765c   ; escribe el mensaje numero A
	ret			;765f
suelta:
	xor a			;7660   ; el hueco, libre
	ld (hl),a			;7661
	ld a,c			;7662
	call busca_peso		;7663   ; busca cuanto pesa el objeto A
	ld a,(076a5h)		;7666   ; el peso del objeto
	ld c,a			;7669   ; lo que pesa
	ld a,(0df53h)		;766a   ; lo que pesa lo que llevas
	sub c			;766d   ; se descuenta
	ld (0df53h),a		;766e   ; guarda lo que pesa lo que llevas
	ld a,(0df54h)		;7671   ; el sitio donde estas
	call busca_sitio		;7674   ; la ficha de este sitio
	ld b,013h		;7677   ; los huecos
hueco_para_dejar:
	ld a,(hl)			;7679
	and a			;767a
	jr z,deja_aqui		;767b   ; un hueco
	inc hl			;767d
	inc hl			;767e
	djnz hueco_para_dejar		;767f
	ret			;7681   ; no cabe nada mas en este sitio: el objeto se pierde
deja_aqui:
	ld a,(0f7f8h)		;7682   ; el numero que manda el BASIC con USR
	ld (hl),a			;7685   ; ahi se queda
	inc hl			;7686
	ld a,(076a5h)		;7687   ; el peso del objeto
	ld (hl),a			;768a
	ld a,0feh		;768b   ; el 254, que tampoco se dice
	nop			;768d
	nop			;768e
	nop			;768f
	ret			;7690
di_mensaje:
	ld (0f7f8h),a		;7691   ; guarda el numero que manda el BASIC con USR
mensaje_y_salto:
	call escribe_mensaje		;7694   ; escribe el mensaje
	ld hl,0711dh		;7697   ; un salto de linea y un 0
	call escribe		;769a   ; escribe el texto de HL, hasta el 0
	ret			;769d

; ----------------------------------------------------------------------
; DATOS texto_punto: un paso atras y un punto: tapa la ultima coma
;   0x769e..0x76a1  (3 bytes)
DATA_texto_punto:
	defb 008h,02eh,000h	; 769e

; ----------------------------------------------------------------------
; DATOS texto_coma: una coma
;   0x76a1..0x76a3  (2 bytes)
DATA_texto_coma:
	defb 02ch,000h	; 76a1

; ----------------------------------------------------------------------
; DATOS sueltas: si ya se ha escrito algo de la lista, un 1 que no lee nadie y
;   el peso del ultimo objeto
;   0x76a3..0x76a6  (3 bytes)
DATA_sueltas:
	defb 000h,000h,000h	; 76a3

; ----------------------------------------------------------------------
; DATOS sitios: Los numeros de los sitios (34, con el 0, que es <<ninguna
;   parte>>), en el orden en que tienen su ficha en la memoria
;   0x76a6..0x76c8  (34 bytes)
DATA_sitios:
	defb 000h,001h,002h,015h,016h,017h,018h,019h,01ah,01bh,01ch,01dh,01fh,020h,021h,022h	; 76a6  ............. !"
	defb 003h,004h,005h,00ch,00dh,00bh,00eh,00fh,029h,02ah,02ch,02bh,02dh,02eh,02fh,010h	; 76b6  ........)*,+-./.
	defb 011h,03ch	; 76c6

; ----------------------------------------------------------------------
; DATOS objeto_1: UNA BACIA: todavia no esta en ninguna parte, pesa 20
;   0x76c8..0x76cb  (3 bytes)

; ----------------------------------------------------------------------
; Donde empieza cada objeto: sitio, objeto y peso.
; ----------------------------------------------------------------------
DATA_objeto_1:
	defb 000h,001h,014h	; 76c8

; ----------------------------------------------------------------------
; DATOS objeto_2: UNA LLAVE: todavia no esta en ninguna parte, pesa 5
;   0x76cb..0x76ce  (3 bytes)
DATA_objeto_2:
	defb 000h,002h,005h	; 76cb

; ----------------------------------------------------------------------
; DATOS objeto_3: UN POCO DE SAL: todavia no esta en ninguna parte, pesa 20
;   0x76ce..0x76d1  (3 bytes)
DATA_objeto_3:
	defb 000h,003h,014h	; 76ce

; ----------------------------------------------------------------------
; DATOS objeto_4: UN POCO DE ROMERO: todavia no esta en ninguna parte, pesa 10
;   0x76d1..0x76d4  (3 bytes)
DATA_objeto_4:
	defb 000h,004h,00ah	; 76d1

; ----------------------------------------------------------------------
; DATOS objeto_5: UN PAPIRO: todavia no esta en ninguna parte, pesa 10
;   0x76d4..0x76d7  (3 bytes)
DATA_objeto_5:
	defb 000h,005h,00ah	; 76d4

; ----------------------------------------------------------------------
; DATOS objeto_6: UNA BOTELLA DE VINO: todavia no esta en ninguna parte, pesa
;   10
;   0x76d7..0x76da  (3 bytes)
DATA_objeto_6:
	defb 000h,006h,00ah	; 76d7

; ----------------------------------------------------------------------
; DATOS objeto_7: UNA ESPADA: todavia no esta en ninguna parte, pesa 50
;   0x76da..0x76dd  (3 bytes)
DATA_objeto_7:
	defb 000h,007h,032h	; 76da

; ----------------------------------------------------------------------
; DATOS objeto_45: UNA CAMISA: todavia no esta en ninguna parte, pesa 1
;   0x76dd..0x76e0  (3 bytes)
DATA_objeto_45:
	defb 000h,02dh,001h	; 76dd

; ----------------------------------------------------------------------
; DATOS objeto_8: UNA PALA: empieza en 3 (Tierras aridas), pesa 20
;   0x76e0..0x76e3  (3 bytes)
DATA_objeto_8:
	defb 003h,008h,014h	; 76e0

; ----------------------------------------------------------------------
; DATOS objeto_9: UNA BOTELLA DE ACEITE: empieza en 12 (La casa), pesa 20
;   0x76e3..0x76e6  (3 bytes)
DATA_objeto_9:
	defb 00ch,009h,014h	; 76e3

; ----------------------------------------------------------------------
; DATOS objeto_10: UNA BOTELLA TRANSPARENTE: todavia no esta en ninguna parte,
;   pesa 10
;   0x76e6..0x76e9  (3 bytes)
DATA_objeto_10:
	defb 000h,00ah,00ah	; 76e6

; ----------------------------------------------------------------------
; DATOS objeto_11: UNA BOTELLA VACIA: todavia no esta en ninguna parte, pesa
;   10
;   0x76e9..0x76ec  (3 bytes)
DATA_objeto_11:
	defb 000h,00bh,00ah	; 76e9

; ----------------------------------------------------------------------
; DATOS objeto_12: UNA RAMITA: empieza en 60 (La copa del naranjo), pesa 10
;   0x76ec..0x76ef  (3 bytes)
DATA_objeto_12:
	defb 03ch,00ch,00ah	; 76ec

; ----------------------------------------------------------------------
; DATOS objeto_13: UN CALDERO: todavia no esta en ninguna parte, pesa 200
;   0x76ef..0x76f2  (3 bytes)
DATA_objeto_13:
	defb 000h,00dh,0c8h	; 76ef

; ----------------------------------------------------------------------
; DATOS objeto_14: UNA BARRA DE PAN: todavia no esta en ninguna parte, pesa 20
;   0x76f2..0x76f5  (3 bytes)
DATA_objeto_14:
	defb 000h,00eh,014h	; 76f2

; ----------------------------------------------------------------------
; DATOS objeto_15: UN TROZO DE BACALAO: todavia no esta en ninguna parte, pesa
;   15
;   0x76f5..0x76f8  (3 bytes)
DATA_objeto_15:
	defb 000h,00fh,00fh	; 76f5

; ----------------------------------------------------------------------
; DATOS objeto_16: UNAS CUANTAS MORAS: todavia no esta en ninguna parte, pesa
;   10
;   0x76f8..0x76fb  (3 bytes)
DATA_objeto_16:
	defb 000h,010h,00ah	; 76f8

; ----------------------------------------------------------------------
; DATOS objeto_17: DOS DOCENAS DE BELLOTAS: todavia no esta en ninguna parte,
;   pesa 10
;   0x76fb..0x76fe  (3 bytes)
DATA_objeto_17:
	defb 000h,011h,00ah	; 76fb

; ----------------------------------------------------------------------
; DATOS objeto_18: UN CLAVO: empieza en 43 (La cima), pesa 20
;   0x76fe..0x7701  (3 bytes)
DATA_objeto_18:
	defb 02bh,012h,014h	; 76fe

; ----------------------------------------------------------------------
; DATOS fin_objetos: el final de la lista
;   0x7701..0x7702  (1 bytes)
DATA_fin_objetos:
	defb 0ffh	; 7701

; ----------------------------------------------------------------------
; DATOS letrero_1: Objeto 1: UNA BACIA
;   0x7702..0x770d  (11 bytes)

; ----------------------------------------------------------------------
; El nombre de cada objeto: su numero, el texto y un 0.
; ----------------------------------------------------------------------
DATA_letrero_1:
	defb 001h	; 7702
	defb 055h,04eh,041h,020h,042h,041h,043h,049h,041h	; 7703  UNA BACIA
	defb 000h	; 770c

; ----------------------------------------------------------------------
; DATOS letrero_2: Objeto 2: UNA LLAVE
;   0x770d..0x7718  (11 bytes)
DATA_letrero_2:
	defb 002h	; 770d
	defb 055h,04eh,041h,020h,04ch,04ch,041h,056h,045h	; 770e  UNA LLAVE
	defb 000h	; 7717

; ----------------------------------------------------------------------
; DATOS letrero_3: Objeto 3: UN POCO DE SAL
;   0x7718..0x7728  (16 bytes)
DATA_letrero_3:
	defb 003h	; 7718
	defb 055h,04eh,020h,050h,04fh,043h,04fh,020h,044h,045h,020h,053h,041h,04ch	; 7719  UN POCO DE SAL
	defb 000h	; 7727

; ----------------------------------------------------------------------
; DATOS letrero_4: Objeto 4: UN POCO DE ROMERO
;   0x7728..0x773b  (19 bytes)
DATA_letrero_4:
	defb 004h	; 7728
	defb 055h,04eh,020h,050h,04fh,043h,04fh,020h,044h,045h,020h,052h,04fh,04dh,045h,052h,04fh	; 7729  UN POCO DE ROMERO
	defb 000h	; 773a

; ----------------------------------------------------------------------
; DATOS letrero_5: Objeto 5: UN PAPIRO
;   0x773b..0x7746  (11 bytes)
DATA_letrero_5:
	defb 005h	; 773b
	defb 055h,04eh,020h,050h,041h,050h,049h,052h,04fh	; 773c  UN PAPIRO
	defb 000h	; 7745

; ----------------------------------------------------------------------
; DATOS letrero_6: Objeto 6: UNA BOTELLA DE VINO
;   0x7746..0x775b  (21 bytes)
DATA_letrero_6:
	defb 006h	; 7746
	defb 055h,04eh,041h,020h,042h,04fh,054h,045h,04ch,04ch,041h,020h,044h,045h,020h,056h,049h,04eh,04fh	; 7747  UNA BOTELLA DE VINO
	defb 000h	; 775a

; ----------------------------------------------------------------------
; DATOS letrero_7: Objeto 7: UNA ESPADA
;   0x775b..0x7767  (12 bytes)
DATA_letrero_7:
	defb 007h	; 775b
	defb 055h,04eh,041h,020h,045h,053h,050h,041h,044h,041h	; 775c  UNA ESPADA
	defb 000h	; 7766

; ----------------------------------------------------------------------
; DATOS letrero_8: Objeto 8: UNA PALA
;   0x7767..0x7771  (10 bytes)
DATA_letrero_8:
	defb 008h	; 7767
	defb 055h,04eh,041h,020h,050h,041h,04ch,041h	; 7768  UNA PALA
	defb 000h	; 7770

; ----------------------------------------------------------------------
; DATOS letrero_9: Objeto 9: UNA BOTELLA DE ACEITE
;   0x7771..0x7788  (23 bytes)
DATA_letrero_9:
	defb 009h	; 7771
	defb 055h,04eh,041h,020h,042h,04fh,054h,045h,04ch,04ch,041h,020h,044h,045h,020h,041h,043h,045h,049h,054h,045h	; 7772  UNA BOTELLA DE ACEITE
	defb 000h	; 7787

; ----------------------------------------------------------------------
; DATOS letrero_10: Objeto 10: UNA BOTELLA TRANSPARENTE
;   0x7788..0x77a2  (26 bytes)
DATA_letrero_10:
	defb 00ah	; 7788
	defb 055h,04eh,041h,020h,042h,04fh,054h,045h,04ch,04ch,041h,020h,054h,052h,041h,04eh,053h,050h,041h,052h,045h,04eh,054h,045h	; 7789  UNA BOTELLA TRANSPARENTE
	defb 000h	; 77a1

; ----------------------------------------------------------------------
; DATOS letrero_11: Objeto 11: UNA BOTELLA VACIA
;   0x77a2..0x77b5  (19 bytes)
DATA_letrero_11:
	defb 00bh	; 77a2
	defb 055h,04eh,041h,020h,042h,04fh,054h,045h,04ch,04ch,041h,020h,056h,041h,043h,049h,041h	; 77a3  UNA BOTELLA VACIA
	defb 000h	; 77b4

; ----------------------------------------------------------------------
; DATOS letrero_12: Objeto 12: UNA RAMITA
;   0x77b5..0x77c1  (12 bytes)
DATA_letrero_12:
	defb 00ch	; 77b5
	defb 055h,04eh,041h,020h,052h,041h,04dh,049h,054h,041h	; 77b6  UNA RAMITA
	defb 000h	; 77c0

; ----------------------------------------------------------------------
; DATOS letrero_13: Objeto 13: UN CALDERO
;   0x77c1..0x77cd  (12 bytes)
DATA_letrero_13:
	defb 00dh	; 77c1
	defb 055h,04eh,020h,043h,041h,04ch,044h,045h,052h,04fh	; 77c2  UN CALDERO
	defb 000h	; 77cc

; ----------------------------------------------------------------------
; DATOS letrero_14: Objeto 14: UNA BARRA DE PAN
;   0x77cd..0x77df  (18 bytes)
DATA_letrero_14:
	defb 00eh	; 77cd
	defb 055h,04eh,041h,020h,042h,041h,052h,052h,041h,020h,044h,045h,020h,050h,041h,04eh	; 77ce  UNA BARRA DE PAN
	defb 000h	; 77de

; ----------------------------------------------------------------------
; DATOS letrero_15: Objeto 15: UN TROZO DE BACALAO
;   0x77df..0x77f4  (21 bytes)
DATA_letrero_15:
	defb 00fh	; 77df
	defb 055h,04eh,020h,054h,052h,04fh,05ah,04fh,020h,044h,045h,020h,042h,041h,043h,041h,04ch,041h,04fh	; 77e0  UN TROZO DE BACALAO
	defb 000h	; 77f3

; ----------------------------------------------------------------------
; DATOS letrero_16: Objeto 16: UNAS CUANTAS MORAS
;   0x77f4..0x7808  (20 bytes)
DATA_letrero_16:
	defb 010h	; 77f4
	defb 055h,04eh,041h,053h,020h,043h,055h,041h,04eh,054h,041h,053h,020h,04dh,04fh,052h,041h,053h	; 77f5  UNAS CUANTAS MORAS
	defb 000h	; 7807

; ----------------------------------------------------------------------
; DATOS letrero_17: Objeto 17: DOS DOCENAS DE BELLOTAS
;   0x7808..0x7821  (25 bytes)
DATA_letrero_17:
	defb 011h	; 7808
	defb 044h,04fh,053h,020h,044h,04fh,043h,045h,04eh,041h,053h,020h,044h,045h,020h,042h,045h,04ch,04ch,04fh,054h,041h,053h	; 7809  DOS DOCENAS DE BELLOTAS
	defb 000h	; 7820

; ----------------------------------------------------------------------
; DATOS letrero_18: Objeto 18: UN CLAVO
;   0x7821..0x782b  (10 bytes)
DATA_letrero_18:
	defb 012h	; 7821
	defb 055h,04eh,020h,043h,04ch,041h,056h,04fh	; 7822  UN CLAVO
	defb 000h	; 782a

; ----------------------------------------------------------------------
; DATOS letrero_45: Objeto 45: UNA CAMISA
;   0x782b..0x7837  (12 bytes)
DATA_letrero_45:
	defb 02dh	; 782b
	defb 055h,04eh,041h,020h,043h,041h,04dh,049h,053h,041h	; 782c  UNA CAMISA
	defb 000h	; 7836

; ----------------------------------------------------------------------
; DATOS fin_letreros: el final de la lista
;   0x7837..0x7838  (1 bytes)
DATA_fin_letreros:
	defb 0ffh	; 7837

; ----------------------------------------------------------------------
; DATOS detras: un byte de mas
;   0x7838..0x7839  (1 bytes)
DATA_detras:
	defb 000h	; 7838
