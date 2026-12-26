; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - busca la RAM (SLOT, las dos caras)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x9088  (136 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Busca que ranuras tienen RAM en las paginas 0 y 1 probando a cambiar un byte, y las deja en 0xDFCC. Empieza por la ranura 0; si en la ranura no
; aparece, prueba sus cuatro ranuras secundarias.
; ----------------------------------------------------------------------
busca_la_ram:
	di			;9000   ; sin interrupciones: se quita la BIOS de en medio
	in a,(0a8h)		;9001   ; las ranuras primarias
	ld b,a			;9003
	ex af,af'			;9004   ; se guardan para el final
	ld a,b			;9005   ; las ranuras de ahora
	and 030h		;9006
	ld b,a			;9008   ; la ranura de la pagina 2 sigue igual
	in a,(0a8h)		;9009   ; las ranuras primarias
	and 0f0h		;900b   ; las paginas 2 y 3
	dec a			;900d   ; el primer inc la deja en 0
	ld hl,00000h		;900e   ; un byte de la pagina 0
otra_ranura:
	inc a			;9011   ; la ranura siguiente en la pagina 0
	out (0a8h),a		;9012   ; cambia de ranura
	ld c,a			;9014   ; se guarda en C
	ld a,(hl)			;9015
	cpl			;9016   ; se le da la vuelta a todos los bits
	ld (hl),a			;9017
	cp (hl)			;9018   ; ha quedado cambiado: es RAM
	ld a,c			;9019
	jr z,hay_ram_en_la_0		;901a   ; hay RAM
	ld e,000h		;901c   ; la primera secundaria
otra_secundaria:
	ld a,c			;901e
	rrca			;901f   ; esa misma ranura, a la pagina 3, que es donde se ve 0xFFFF
	rrca			;9020
	and 0c0h		;9021
	or b			;9023   ; con la de la pagina 2
	out (0a8h),a		;9024   ; las ranuras primarias
	ld a,(0ffffh)		;9026   ; las secundarias se leen del reves
	cpl			;9029
	and 0f0h		;902a
	or e			;902c   ; la de la pagina 0
	ld (0ffffh),a		;902d   ; guarda las ranuras secundarias
	ld a,c			;9030   ; la ranura que se prueba
	out (0a8h),a		;9031   ; vuelve la pagina 3 de antes
	ld a,(hl)			;9033
	cpl			;9034
	ld (hl),a			;9035
	cp (hl)			;9036
	ld a,c			;9037
	jr z,hay_ram_en_la_0		;9038   ; ahora si es RAM
	inc e			;903a
	ld a,e			;903b
	cp 004h		;903c
	jr nz,otra_secundaria		;903e   ; quedan secundarias
	ld a,c			;9040   ; la misma ranura
	jr otra_ranura		;9041   ; ninguna: la siguiente
hay_ram_en_la_0:
	sub 004h		;9043   ; a la ranura siguiente
	ld hl,04000h		;9045   ; lo mismo con la pagina 1, de 4 en 4
otra_ranura_1:
	add a,004h		;9048   ; la ranura siguiente en la pagina 1
	out (0a8h),a		;904a   ; cambia de ranura
	ld c,a			;904c   ; se guarda en C
	ld a,(hl)			;904d
	cpl			;904e
	ld (hl),a			;904f
	cp (hl)			;9050
	ld a,c			;9051
	jr z,hay_ram		;9052   ; hay RAM
	ld e,000h		;9054
otra_secundaria_1:
	ld a,c			;9056
	rrca			;9057
	rrca			;9058
	rrca			;9059
	rrca			;905a
	and 0c0h		;905b   ; esa ranura, a la pagina 3
	or b			;905d
	out (0a8h),a		;905e   ; las ranuras primarias
	ld a,(0ffffh)		;9060   ; las ranuras secundarias
	cpl			;9063
	and 0f3h		;9064
	or e			;9066   ; la secundaria de la pagina 1
	ld (0ffffh),a		;9067   ; guarda las ranuras secundarias
	ld a,c			;906a
	out (0a8h),a		;906b   ; las ranuras primarias
	ld a,(hl)			;906d
	cpl			;906e
	ld (hl),a			;906f
	cp (hl)			;9070
	ld a,c			;9071
	jr z,hay_ram		;9072   ; ahora si es RAM
	ld a,e			;9074
	add a,004h		;9075   ; de 4 en 4
	ld e,a			;9077
	cp 010h		;9078   ; cuatro secundarias
	jr nz,otra_secundaria_1		;907a   ; quedan secundarias
	ld a,c			;907c   ; la misma ranura
	jr otra_ranura_1		;907d   ; ninguna: la siguiente
hay_ram:
	ex af,af'			;907f
	out (0a8h),a		;9080   ; las ranuras como estaban
	ex af,af'			;9082
	ld (0dfcch),a		;9083   ; la que ha servido
	ei			;9086
	ret			;9087
