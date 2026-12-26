; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - los textos, las palabras y la letra (QUIJ1, cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS sitio_1: Sitio 1: Los libros polvorientos destacan en una estanteria
;   situada hacia la izquierda. Una puerta abre el camino hacia el sur.
;   0x4000..0x407a  (122 bytes)

; ----------------------------------------------------------------------
; Las descripciones de los sitios. Cada ficha: el numero, el largo (dos bytes), el texto y un 0.
; ----------------------------------------------------------------------
DATA_sitio_1:
	defb 001h,076h,000h	; 4000
	defb 04ch,06fh,073h,020h,06ch,069h,062h,072h,06fh,073h,020h,070h,06fh,06ch,076h,06fh,072h,069h,065h,06eh,074h,06fh,073h,020h,064h,065h,073h,074h,061h,063h,061h,06eh,020h,065h,06eh,020h,075h,06eh,061h,020h,065h,073h,074h,061h,06eh,074h,065h,072h,069h,061h,020h,073h,069h,074h,075h,061h,064h,061h,020h,068h,061h,063h,069h,061h,020h,06ch,061h,020h,069h,07ah,071h,075h,069h,065h,072h,064h,061h,02eh,020h,055h,06eh,061h,020h,070h,075h,065h,072h,074h,061h,020h,061h,062h,072h,065h,020h,065h,06ch,020h,063h,061h,06dh,069h,06eh,06fh,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,073h,075h,072h,02eh	; 4003  Los libros polvorientos destacan en una estanteria situada hacia la izquierda. Una puerta abre el camino hacia el sur.
	defb 000h	; 4079

; ----------------------------------------------------------------------
; DATOS sitio_2: Sitio 2: Tu habitacion es austera como corresponde a un
;   hidalgo manchego del siglo XVI. Una escalera conecta tu habitacion con el
;   piso inferior. Tambien puedes ir al norte.
;   0x407a..0x4121  (167 bytes)
DATA_sitio_2:
	defb 002h,0a3h,000h	; 407a
	defb 054h,075h,020h,068h,061h,062h,069h,074h,061h,063h,069h,06fh,06eh,020h,065h,073h,020h,061h,075h,073h,074h,065h,072h,061h,020h,063h,06fh,06dh,06fh,020h,063h,06fh,072h,072h,065h,073h,070h,06fh,06eh,064h,065h,020h,061h,020h,075h,06eh,020h,068h,069h,064h,061h,06ch,067h,06fh,020h,06dh,061h,06eh,063h,068h,065h,067h,06fh,020h,064h,065h,06ch,020h,073h,069h,067h,06ch,06fh,020h,058h,056h,049h,02eh,020h,055h,06eh,061h,020h,065h,073h,063h,061h,06ch,065h,072h,061h,020h,063h,06fh,06eh,065h,063h,074h,061h,020h,074h,075h,020h,068h,061h,062h,069h,074h,061h,063h,069h,06fh,06eh,020h,063h,06fh,06eh,020h,065h,06ch,020h,070h,069h,073h,06fh,020h,069h,06eh,066h,065h,072h,069h,06fh,072h,02eh,020h,054h,061h,06dh,062h,069h,065h,06eh,020h,070h,075h,065h,064h,065h,073h,020h,069h,072h,020h,061h,06ch,020h,06eh,06fh,072h,074h,065h,02eh	; 407d  Tu habitacion es austera como corresponde a un hidalgo manchego del siglo XVI. Una escalera conecta tu habitacion con el piso inferior. Tambien puedes ir al norte.
	defb 000h	; 4120

; ----------------------------------------------------------------------
; DATOS sitio_3: Sitio 3: La tenue luz que penetra por la puerta permite
;   vislumbrar un baul cuya superficie cubierta por el polvo de los siglos
;   encubre recuerdos de tus antepasados. Puedes ir al sur.
;   0x4121..0x41d2  (177 bytes)
DATA_sitio_3:
	defb 003h,0adh,000h	; 4121
	defb 04ch,061h,020h,074h,065h,06eh,075h,065h,020h,06ch,075h,07ah,020h,071h,075h,065h,020h,070h,065h,06eh,065h,074h,072h,061h,020h,070h,06fh,072h,020h,06ch,061h,020h,070h,075h,065h,072h,074h,061h,020h,070h,065h,072h,06dh,069h,074h,065h,020h,076h,069h,073h,06ch,075h,06dh,062h,072h,061h,072h,020h,075h,06eh,020h,062h,061h,075h,06ch,020h,063h,075h,079h,061h,020h,073h,075h,070h,065h,072h,066h,069h,063h,069h,065h,020h,063h,075h,062h,069h,065h,072h,074h,061h,020h,070h,06fh,072h,020h,065h,06ch,020h,070h,06fh,06ch,076h,06fh,020h,064h,065h,020h,06ch,06fh,073h,020h,073h,069h,067h,06ch,06fh,073h,020h,065h,06eh,063h,075h,062h,072h,065h,020h,072h,065h,063h,075h,065h,072h,064h,06fh,073h,020h,064h,065h,020h,074h,075h,073h,020h,061h,06eh,074h,065h,070h,061h,073h,061h,064h,06fh,073h,02eh,020h,050h,075h,065h,064h,065h,073h,020h,069h,072h,020h,061h,06ch,020h,073h,075h,072h,02eh	; 4124  La tenue luz que penetra por la puerta permite vislumbrar un baul cuya superficie cubierta por el polvo de los siglos encubre recuerdos de tus antepasados. Puedes ir al sur.
	defb 000h	; 41d1

; ----------------------------------------------------------------------
; DATOS sitio_4: Sitio 4: En la antigua y acogedora cocina desnuda de todo lo
;   que pueda recordar olorosas comidas queda una triste alacena. Hay una
;   puerta hacia el sur y otra hacia el norte.
;   0x41d2..0x427a  (168 bytes)
DATA_sitio_4:
	defb 004h,0a4h,000h	; 41d2
	defb 045h,06eh,020h,06ch,061h,020h,061h,06eh,074h,069h,067h,075h,061h,020h,079h,020h,061h,063h,06fh,067h,065h,064h,06fh,072h,061h,020h,063h,06fh,063h,069h,06eh,061h,020h,064h,065h,073h,06eh,075h,064h,061h,020h,064h,065h,020h,074h,06fh,064h,06fh,020h,06ch,06fh,020h,071h,075h,065h,020h,070h,075h,065h,064h,061h,020h,072h,065h,063h,06fh,072h,064h,061h,072h,020h,06fh,06ch,06fh,072h,06fh,073h,061h,073h,020h,063h,06fh,06dh,069h,064h,061h,073h,020h,071h,075h,065h,064h,061h,020h,075h,06eh,061h,020h,074h,072h,069h,073h,074h,065h,020h,061h,06ch,061h,063h,065h,06eh,061h,02eh,020h,048h,061h,079h,020h,075h,06eh,061h,020h,070h,075h,065h,072h,074h,061h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,073h,075h,072h,020h,079h,020h,06fh,074h,072h,061h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,06eh,06fh,072h,074h,065h,02eh	; 41d5  En la antigua y acogedora cocina desnuda de todo lo que pueda recordar olorosas comidas queda una triste alacena. Hay una puerta hacia el sur y otra hacia el norte.
	defb 000h	; 4279

; ----------------------------------------------------------------------
; DATOS sitio_5: Sitio 5: Estas en el zaguan una amplia escalera te facilita
;   el acceso al piso superior. Puedes subir ir al norte sur y este.
;   0x427a..0x42f1  (119 bytes)
DATA_sitio_5:
	defb 005h,073h,000h	; 427a
	defb 045h,073h,074h,061h,073h,020h,065h,06eh,020h,065h,06ch,020h,07ah,061h,067h,075h,061h,06eh,020h,075h,06eh,061h,020h,061h,06dh,070h,06ch,069h,061h,020h,065h,073h,063h,061h,06ch,065h,072h,061h,020h,074h,065h,020h,066h,061h,063h,069h,06ch,069h,074h,061h,020h,065h,06ch,020h,061h,063h,063h,065h,073h,06fh,020h,061h,06ch,020h,070h,069h,073h,06fh,020h,073h,075h,070h,065h,072h,069h,06fh,072h,02eh,020h,050h,075h,065h,064h,065h,073h,020h,073h,075h,062h,069h,072h,020h,069h,072h,020h,061h,06ch,020h,06eh,06fh,072h,074h,065h,020h,073h,075h,072h,020h,079h,020h,065h,073h,074h,065h,02eh	; 427d  Estas en el zaguan una amplia escalera te facilita el acceso al piso superior. Puedes subir ir al norte sur y este.
	defb 000h	; 42f0

; ----------------------------------------------------------------------
; DATOS sitio_6: Sitio 6: El portalon de tu casa iluminado por la luz de un
;   candelabro te abrira las puertas de tu nueva vida. El portalon esta hacia
;   el este pero hay otro al oeste.
;   0x42f1..0x4390  (159 bytes)
DATA_sitio_6:
	defb 006h,09bh,000h	; 42f1
	defb 045h,06ch,020h,070h,06fh,072h,074h,061h,06ch,06fh,06eh,020h,064h,065h,020h,074h,075h,020h,063h,061h,073h,061h,020h,069h,06ch,075h,06dh,069h,06eh,061h,064h,06fh,020h,070h,06fh,072h,020h,06ch,061h,020h,06ch,075h,07ah,020h,064h,065h,020h,075h,06eh,020h,063h,061h,06eh,064h,065h,06ch,061h,062h,072h,06fh,020h,074h,065h,020h,061h,062h,072h,069h,072h,061h,020h,06ch,061h,073h,020h,070h,075h,065h,072h,074h,061h,073h,020h,064h,065h,020h,074h,075h,020h,06eh,075h,065h,076h,061h,020h,076h,069h,064h,061h,02eh,020h,045h,06ch,020h,070h,06fh,072h,074h,061h,06ch,06fh,06eh,020h,065h,073h,074h,061h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,065h,073h,074h,065h,020h,070h,065h,072h,06fh,020h,068h,061h,079h,020h,06fh,074h,072h,06fh,020h,061h,06ch,020h,06fh,065h,073h,074h,065h,02eh	; 42f4  El portalon de tu casa iluminado por la luz de un candelabro te abrira las puertas de tu nueva vida. El portalon esta hacia el este pero hay otro al oeste.
	defb 000h	; 438f

; ----------------------------------------------------------------------
; DATOS sitio_7: Sitio 7: Te encuentras en el comedor de tu casa. Rustico y
;   sencillo gobernado por una mesa de madera. Algo cuelga de la pared. Una
;   puerta conduce hacia el norte.
;   0x4390..0x442c  (156 bytes)
DATA_sitio_7:
	defb 007h,098h,000h	; 4390
	defb 054h,065h,020h,065h,06eh,063h,075h,065h,06eh,074h,072h,061h,073h,020h,065h,06eh,020h,065h,06ch,020h,063h,06fh,06dh,065h,064h,06fh,072h,020h,064h,065h,020h,074h,075h,020h,063h,061h,073h,061h,02eh,020h,052h,075h,073h,074h,069h,063h,06fh,020h,079h,020h,073h,065h,06eh,063h,069h,06ch,06ch,06fh,020h,067h,06fh,062h,065h,072h,06eh,061h,064h,06fh,020h,070h,06fh,072h,020h,075h,06eh,061h,020h,06dh,065h,073h,061h,020h,064h,065h,020h,06dh,061h,064h,065h,072h,061h,02eh,020h,041h,06ch,067h,06fh,020h,063h,075h,065h,06ch,067h,061h,020h,064h,065h,020h,06ch,061h,020h,070h,061h,072h,065h,064h,02eh,020h,055h,06eh,061h,020h,070h,075h,065h,072h,074h,061h,020h,063h,06fh,06eh,064h,075h,063h,065h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,06eh,06fh,072h,074h,065h,02eh	; 4393  Te encuentras en el comedor de tu casa. Rustico y sencillo gobernado por una mesa de madera. Algo cuelga de la pared. Una puerta conduce hacia el norte.
	defb 000h	; 442b

; ----------------------------------------------------------------------
; DATOS sitio_32: Sitio 32: Argamansilla del Alba tu pueblo. Sus solitarias
;   calles y piedras estan mudas ante ti. Que dira ese bando que hay en el
;   muro? Hay una calle hacia el este y otra hacia el sur.
;   0x442c..0x44dd  (177 bytes)
DATA_sitio_32:
	defb 020h,0adh,000h	; 442c
	defb 041h,072h,067h,061h,06dh,061h,06eh,073h,069h,06ch,06ch,061h,020h,064h,065h,06ch,020h,041h,06ch,062h,061h,020h,074h,075h,020h,070h,075h,065h,062h,06ch,06fh,02eh,020h,053h,075h,073h,020h,073h,06fh,06ch,069h,074h,061h,072h,069h,061h,073h,020h,063h,061h,06ch,06ch,065h,073h,020h,079h,020h,070h,069h,065h,064h,072h,061h,073h,020h,065h,073h,074h,061h,06eh,020h,06dh,075h,064h,061h,073h,020h,061h,06eh,074h,065h,020h,074h,069h,02eh,020h,051h,075h,065h,020h,064h,069h,072h,061h,020h,065h,073h,065h,020h,062h,061h,06eh,064h,06fh,020h,071h,075h,065h,020h,068h,061h,079h,020h,065h,06eh,020h,065h,06ch,020h,06dh,075h,072h,06fh,03fh,020h,048h,061h,079h,020h,075h,06eh,061h,020h,063h,061h,06ch,06ch,065h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,065h,073h,074h,065h,020h,079h,020h,06fh,074h,072h,061h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,073h,075h,072h,02eh	; 442f  Argamansilla del Alba tu pueblo. Sus solitarias calles y piedras estan mudas ante ti. Que dira ese bando que hay en el muro? Hay una calle hacia el este y otra hacia el sur.
	defb 000h	; 44dc

; ----------------------------------------------------------------------
; DATOS sitio_34: Sitio 34: En la lejania hacia el sur se ven los campos de la
;   Mancha. Sera esta la ultima calle del pueblo?
;   0x44dd..0x4541  (100 bytes)
DATA_sitio_34:
	defb 022h,060h,000h	; 44dd
	defb 045h,06eh,020h,06ch,061h,020h,06ch,065h,06ah,061h,06eh,069h,061h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,073h,075h,072h,020h,073h,065h,020h,076h,065h,06eh,020h,06ch,06fh,073h,020h,063h,061h,06dh,070h,06fh,073h,020h,064h,065h,020h,06ch,061h,020h,04dh,061h,06eh,063h,068h,061h,02eh,020h,053h,065h,072h,061h,020h,065h,073h,074h,061h,020h,06ch,061h,020h,075h,06ch,074h,069h,06dh,061h,020h,063h,061h,06ch,06ch,065h,020h,064h,065h,06ch,020h,070h,075h,065h,062h,06ch,06fh,03fh	; 44e0  En la lejania hacia el sur se ven los campos de la Mancha. Sera esta la ultima calle del pueblo?
	defb 000h	; 4540

; ----------------------------------------------------------------------
; DATOS sitio_31: Sitio 31: Ya llegas al arco; el bosque esta ahi hacia el
;   este esperandote siempre con su sombra acogedora y secreta. Puedes ir al
;   oeste.
;   0x4541..0x45c3  (130 bytes)
DATA_sitio_31:
	defb 01fh,07eh,000h	; 4541
	defb 059h,061h,020h,06ch,06ch,065h,067h,061h,073h,020h,061h,06ch,020h,061h,072h,063h,06fh,03bh,020h,065h,06ch,020h,062h,06fh,073h,071h,075h,065h,020h,065h,073h,074h,061h,020h,061h,068h,069h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,065h,073h,074h,065h,020h,065h,073h,070h,065h,072h,061h,06eh,064h,06fh,074h,065h,020h,073h,069h,065h,06dh,070h,072h,065h,020h,063h,06fh,06eh,020h,073h,075h,020h,073h,06fh,06dh,062h,072h,061h,020h,061h,063h,06fh,067h,065h,064h,06fh,072h,061h,020h,079h,020h,073h,065h,063h,072h,065h,074h,061h,02eh,020h,050h,075h,065h,064h,065h,073h,020h,069h,072h,020h,061h,06ch,020h,06fh,065h,073h,074h,065h,02eh	; 4544  Ya llegas al arco; el bosque esta ahi hacia el este esperandote siempre con su sombra acogedora y secreta. Puedes ir al oeste.
	defb 000h	; 45c2

; ----------------------------------------------------------------------
; DATOS sitio_44: Sitio 44: Bosque? selva? las mayores sorpresas pueden
;   esperarte en estos lugares. Un camino te lleva al norte y otro al oeste.
;   0x45c3..0x463b  (120 bytes)
DATA_sitio_44:
	defb 02ch,074h,000h	; 45c3
	defb 042h,06fh,073h,071h,075h,065h,03fh,020h,073h,065h,06ch,076h,061h,03fh,020h,06ch,061h,073h,020h,06dh,061h,079h,06fh,072h,065h,073h,020h,073h,06fh,072h,070h,072h,065h,073h,061h,073h,020h,070h,075h,065h,064h,065h,06eh,020h,065h,073h,070h,065h,072h,061h,072h,074h,065h,020h,065h,06eh,020h,065h,073h,074h,06fh,073h,020h,06ch,075h,067h,061h,072h,065h,073h,02eh,020h,055h,06eh,020h,063h,061h,06dh,069h,06eh,06fh,020h,074h,065h,020h,06ch,06ch,065h,076h,061h,020h,061h,06ch,020h,06eh,06fh,072h,074h,065h,020h,079h,020h,06fh,074h,072h,06fh,020h,061h,06ch,020h,06fh,065h,073h,074h,065h,02eh	; 45c6  Bosque? selva? las mayores sorpresas pueden esperarte en estos lugares. Un camino te lleva al norte y otro al oeste.
	defb 000h	; 463a

; ----------------------------------------------------------------------
; DATOS sitio_43: Sitio 43: Algo insolito en estos parajes: !un manzano! Que
;   clase de bosque es este en el que salen a nuestro encuentro frutos tan
;   sabrosos? El camino sigue de norte a sur.
;   0x463b..0x46e0  (165 bytes)
DATA_sitio_43:
	defb 02bh,0a1h,000h	; 463b
	defb 041h,06ch,067h,06fh,020h,069h,06eh,073h,06fh,06ch,069h,074h,06fh,020h,065h,06eh,020h,065h,073h,074h,06fh,073h,020h,070h,061h,072h,061h,06ah,065h,073h,03ah,020h,021h,075h,06eh,020h,06dh,061h,06eh,07ah,061h,06eh,06fh,021h,020h,051h,075h,065h,020h,063h,06ch,061h,073h,065h,020h,064h,065h,020h,062h,06fh,073h,071h,075h,065h,020h,065h,073h,020h,065h,073h,074h,065h,020h,065h,06eh,020h,065h,06ch,020h,071h,075h,065h,020h,073h,061h,06ch,065h,06eh,020h,061h,020h,06eh,075h,065h,073h,074h,072h,06fh,020h,065h,06eh,063h,075h,065h,06eh,074h,072h,06fh,020h,066h,072h,075h,074h,06fh,073h,020h,074h,061h,06eh,020h,073h,061h,062h,072h,06fh,073h,06fh,073h,03fh,020h,045h,06ch,020h,063h,061h,06dh,069h,06eh,06fh,020h,073h,069h,067h,075h,065h,020h,064h,065h,020h,06eh,06fh,072h,074h,065h,020h,061h,020h,073h,075h,072h,02eh	; 463e  Algo insolito en estos parajes: !un manzano! Que clase de bosque es este en el que salen a nuestro encuentro frutos tan sabrosos? El camino sigue de norte a sur.
	defb 000h	; 46df

; ----------------------------------------------------------------------
; DATOS sitio_42: Sitio 42: Continuas caminando por el bosque. En este caso un
;   pinar. El suelo esta lleno de florecitas. Puedes ir al norte sur y oeste.
;   0x46e0..0x4760  (128 bytes)
DATA_sitio_42:
	defb 02ah,07ch,000h	; 46e0
	defb 043h,06fh,06eh,074h,069h,06eh,075h,061h,073h,020h,063h,061h,06dh,069h,06eh,061h,06eh,064h,06fh,020h,070h,06fh,072h,020h,065h,06ch,020h,062h,06fh,073h,071h,075h,065h,02eh,020h,045h,06eh,020h,065h,073h,074h,065h,020h,063h,061h,073h,06fh,020h,075h,06eh,020h,070h,069h,06eh,061h,072h,02eh,020h,045h,06ch,020h,073h,075h,065h,06ch,06fh,020h,065h,073h,074h,061h,020h,06ch,06ch,065h,06eh,06fh,020h,064h,065h,020h,066h,06ch,06fh,072h,065h,063h,069h,074h,061h,073h,02eh,020h,050h,075h,065h,064h,065h,073h,020h,069h,072h,020h,061h,06ch,020h,06eh,06fh,072h,074h,065h,020h,073h,075h,072h,020h,079h,020h,06fh,065h,073h,074h,065h,02eh	; 46e3  Continuas caminando por el bosque. En este caso un pinar. El suelo esta lleno de florecitas. Puedes ir al norte sur y oeste.
	defb 000h	; 475f

; ----------------------------------------------------------------------
; DATOS sitio_41: Sitio 41: Estas en un frondoso bosque. Una puerta lleva al
;   este. Para penetrar en el bosque ves al sur. Tambien puedes ir al oeste.
;   0x4760..0x47dd  (125 bytes)
DATA_sitio_41:
	defb 029h,079h,000h	; 4760
	defb 045h,073h,074h,061h,073h,020h,065h,06eh,020h,075h,06eh,020h,066h,072h,06fh,06eh,064h,06fh,073h,06fh,020h,062h,06fh,073h,071h,075h,065h,02eh,020h,055h,06eh,061h,020h,070h,075h,065h,072h,074h,061h,020h,06ch,06ch,065h,076h,061h,020h,061h,06ch,020h,065h,073h,074h,065h,02eh,020h,050h,061h,072h,061h,020h,070h,065h,06eh,065h,074h,072h,061h,072h,020h,065h,06eh,020h,065h,06ch,020h,062h,06fh,073h,071h,075h,065h,020h,076h,065h,073h,020h,061h,06ch,020h,073h,075h,072h,02eh,020h,054h,061h,06dh,062h,069h,065h,06eh,020h,070h,075h,065h,064h,065h,073h,020h,069h,072h,020h,061h,06ch,020h,06fh,065h,073h,074h,065h,02eh	; 4763  Estas en un frondoso bosque. Una puerta lleva al este. Para penetrar en el bosque ves al sur. Tambien puedes ir al oeste.
	defb 000h	; 47dc

; ----------------------------------------------------------------------
; DATOS sitio_22: Sitio 22: Estas en un camino bloqueado por un enorme muro de
;   piedra. Puedes ir al este y al sur.
;   0x47dd..0x4837  (90 bytes)
DATA_sitio_22:
	defb 016h,056h,000h	; 47dd
	defb 045h,073h,074h,061h,073h,020h,065h,06eh,020h,075h,06eh,020h,063h,061h,06dh,069h,06eh,06fh,020h,062h,06ch,06fh,071h,075h,065h,061h,064h,06fh,020h,070h,06fh,072h,020h,075h,06eh,020h,065h,06eh,06fh,072h,06dh,065h,020h,06dh,075h,072h,06fh,020h,064h,065h,020h,070h,069h,065h,064h,072h,061h,02eh,020h,050h,075h,065h,064h,065h,073h,020h,069h,072h,020h,061h,06ch,020h,065h,073h,074h,065h,020h,079h,020h,061h,06ch,020h,073h,075h,072h,02eh	; 47e0  Estas en un camino bloqueado por un enorme muro de piedra. Puedes ir al este y al sur.
	defb 000h	; 4836

; ----------------------------------------------------------------------
; DATOS sitio_21: Sitio 21: Has pasado al otro lado del muro. El camino se
;   acaba hacia el sur. Si quieres volver tendras que ir al este.
;   0x4837..0x48a7  (112 bytes)
DATA_sitio_21:
	defb 015h,06ch,000h	; 4837
	defb 048h,061h,073h,020h,070h,061h,073h,061h,064h,06fh,020h,061h,06ch,020h,06fh,074h,072h,06fh,020h,06ch,061h,064h,06fh,020h,064h,065h,06ch,020h,06dh,075h,072h,06fh,02eh,020h,045h,06ch,020h,063h,061h,06dh,069h,06eh,06fh,020h,073h,065h,020h,061h,063h,061h,062h,061h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,073h,075h,072h,02eh,020h,053h,069h,020h,071h,075h,069h,065h,072h,065h,073h,020h,076h,06fh,06ch,076h,065h,072h,020h,074h,065h,06eh,064h,072h,061h,073h,020h,071h,075h,065h,020h,069h,072h,020h,061h,06ch,020h,065h,073h,074h,065h,02eh	; 483a  Has pasado al otro lado del muro. El camino se acaba hacia el sur. Si quieres volver tendras que ir al este.
	defb 000h	; 48a6

; ----------------------------------------------------------------------
; DATOS sitio_25: Sitio 25: Has penetrado en la Mancha. Esta zona esta vacia
;   de todo tipo de vegetacion. Para entrar en el pueblo ves al norte otra
;   salida es hacia el oeste.
;   0x48a7..0x493c  (149 bytes)
DATA_sitio_25:
	defb 019h,091h,000h	; 48a7
	defb 048h,061h,073h,020h,070h,065h,06eh,065h,074h,072h,061h,064h,06fh,020h,065h,06eh,020h,06ch,061h,020h,04dh,061h,06eh,063h,068h,061h,02eh,020h,045h,073h,074h,061h,020h,07ah,06fh,06eh,061h,020h,065h,073h,074h,061h,020h,076h,061h,063h,069h,061h,020h,064h,065h,020h,074h,06fh,064h,06fh,020h,074h,069h,070h,06fh,020h,064h,065h,020h,076h,065h,067h,065h,074h,061h,063h,069h,06fh,06eh,02eh,020h,050h,061h,072h,061h,020h,065h,06eh,074h,072h,061h,072h,020h,065h,06eh,020h,065h,06ch,020h,070h,075h,065h,062h,06ch,06fh,020h,076h,065h,073h,020h,061h,06ch,020h,06eh,06fh,072h,074h,065h,020h,06fh,074h,072h,061h,020h,073h,061h,06ch,069h,064h,061h,020h,065h,073h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,06fh,065h,073h,074h,065h,02eh	; 48aa  Has penetrado en la Mancha. Esta zona esta vacia de todo tipo de vegetacion. Para entrar en el pueblo ves al norte otra salida es hacia el oeste.
	defb 000h	; 493b

; ----------------------------------------------------------------------
; DATOS sitio_26: Sitio 26: Sigues en la Mancha. La puerta de una venta se
;   encentra hacia el oeste. Hay un camino que va de este a sur.
;   0x493c..0x49ab  (111 bytes)
DATA_sitio_26:
	defb 01ah,06bh,000h	; 493c
	defb 053h,069h,067h,075h,065h,073h,020h,065h,06eh,020h,06ch,061h,020h,04dh,061h,06eh,063h,068h,061h,02eh,020h,04ch,061h,020h,070h,075h,065h,072h,074h,061h,020h,064h,065h,020h,075h,06eh,061h,020h,076h,065h,06eh,074h,061h,020h,073h,065h,020h,065h,06eh,063h,065h,06eh,074h,072h,061h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,06fh,065h,073h,074h,065h,02eh,020h,048h,061h,079h,020h,075h,06eh,020h,063h,061h,06dh,069h,06eh,06fh,020h,071h,075h,065h,020h,076h,061h,020h,064h,065h,020h,065h,073h,074h,065h,020h,061h,020h,073h,075h,072h,02eh	; 493f  Sigues en la Mancha. La puerta de una venta se encentra hacia el oeste. Hay un camino que va de este a sur.
	defb 000h	; 49aa

; ----------------------------------------------------------------------
; DATOS sitio_27: Sitio 27: Sigues en la Mancha. Unas ovejas estan situadas
;   hacia el este. Si quieres volver por donde has venido ves al norte.
;   0x49ab..0x4a22  (119 bytes)
DATA_sitio_27:
	defb 01bh,073h,000h	; 49ab
	defb 053h,069h,067h,075h,065h,073h,020h,065h,06eh,020h,06ch,061h,020h,04dh,061h,06eh,063h,068h,061h,02eh,020h,055h,06eh,061h,073h,020h,06fh,076h,065h,06ah,061h,073h,020h,065h,073h,074h,061h,06eh,020h,073h,069h,074h,075h,061h,064h,061h,073h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,065h,073h,074h,065h,02eh,020h,053h,069h,020h,071h,075h,069h,065h,072h,065h,073h,020h,076h,06fh,06ch,076h,065h,072h,020h,070h,06fh,072h,020h,064h,06fh,06eh,064h,065h,020h,068h,061h,073h,020h,076h,065h,06eh,069h,064h,06fh,020h,076h,065h,073h,020h,061h,06ch,020h,06eh,06fh,072h,074h,065h,02eh	; 49ae  Sigues en la Mancha. Unas ovejas estan situadas hacia el este. Si quieres volver por donde has venido ves al norte.
	defb 000h	; 4a21

; ----------------------------------------------------------------------
; DATOS sitio_45: Sitio 45: Un diminuto acantilado se encuentra ante ti. Creo
;   que lo mejor es ir al este. El acantilado hacia el oeste.
;   0x4a22..0x4a91  (111 bytes)
DATA_sitio_45:
	defb 02dh,06bh,000h	; 4a22
	defb 055h,06eh,020h,064h,069h,06dh,069h,06eh,075h,074h,06fh,020h,061h,063h,061h,06eh,074h,069h,06ch,061h,064h,06fh,020h,073h,065h,020h,065h,06eh,063h,075h,065h,06eh,074h,072h,061h,020h,061h,06eh,074h,065h,020h,074h,069h,02eh,020h,043h,072h,065h,06fh,020h,071h,075h,065h,020h,06ch,06fh,020h,06dh,065h,06ah,06fh,072h,020h,065h,073h,020h,069h,072h,020h,061h,06ch,020h,065h,073h,074h,065h,02eh,020h,045h,06ch,020h,061h,063h,061h,06eh,074h,069h,06ch,061h,064h,06fh,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,06fh,065h,073h,074h,065h,02eh	; 4a25  Un diminuto acantilado se encuentra ante ti. Creo que lo mejor es ir al este. El acantilado hacia el oeste.
	defb 000h	; 4a90

; ----------------------------------------------------------------------
; DATOS sitio_46: Sitio 46: Genial has pasado el acantilado. Este lugar no
;   tiene muy buena pinta. Lo mejor que puedes hacer es ir al este.
;   0x4a91..0x4b03  (114 bytes)
DATA_sitio_46:
	defb 02eh,06eh,000h	; 4a91
	defb 047h,065h,06eh,069h,061h,06ch,020h,068h,061h,073h,020h,070h,061h,073h,061h,064h,06fh,020h,065h,06ch,020h,061h,063h,061h,06eh,074h,069h,06ch,061h,064h,06fh,02eh,020h,045h,073h,074h,065h,020h,06ch,075h,067h,061h,072h,020h,06eh,06fh,020h,074h,069h,065h,06eh,065h,020h,06dh,075h,079h,020h,062h,075h,065h,06eh,061h,020h,070h,069h,06eh,074h,061h,02eh,020h,04ch,06fh,020h,06dh,065h,06ah,06fh,072h,020h,071h,075h,065h,020h,070h,075h,065h,064h,065h,073h,020h,068h,061h,063h,065h,072h,020h,065h,073h,020h,069h,072h,020h,061h,06ch,020h,065h,073h,074h,065h,02eh	; 4a94  Genial has pasado el acantilado. Este lugar no tiene muy buena pinta. Lo mejor que puedes hacer es ir al este.
	defb 000h	; 4b02

; ----------------------------------------------------------------------
; DATOS sitio_14: Sitio 14: Bonito dormitorio este. Una cama domina la
;   habitacion. Puedes volver al este.
;   0x4b03..0x4b54  (81 bytes)
DATA_sitio_14:
	defb 00eh,04dh,000h	; 4b03
	defb 042h,06fh,06eh,069h,074h,06fh,020h,064h,06fh,072h,06dh,069h,074h,06fh,072h,069h,06fh,020h,065h,073h,074h,065h,02eh,020h,055h,06eh,061h,020h,063h,061h,06dh,061h,020h,064h,06fh,06dh,069h,06eh,061h,020h,06ch,061h,020h,068h,061h,062h,069h,074h,061h,063h,069h,06fh,06eh,02eh,020h,050h,075h,065h,064h,065h,073h,020h,076h,06fh,06ch,076h,065h,072h,020h,061h,06ch,020h,065h,073h,074h,065h,02eh	; 4b06  Bonito dormitorio este. Una cama domina la habitacion. Puedes volver al este.
	defb 000h	; 4b53

; ----------------------------------------------------------------------
; DATOS sitio_15: Sitio 15: Estas en el primer rellano. Dos puertas visibles
;   gracias a la luz de la antorcha te abren el paso hacia el este y el oeste.
;   0x4b54..0x4bd3  (127 bytes)
DATA_sitio_15:
	defb 00fh,07bh,000h	; 4b54
	defb 045h,073h,074h,061h,073h,020h,065h,06eh,020h,065h,06ch,020h,070h,072h,069h,06dh,065h,072h,020h,072h,065h,06ch,06ch,061h,06eh,06fh,02eh,020h,044h,06fh,073h,020h,070h,075h,065h,072h,074h,061h,073h,020h,076h,069h,073h,069h,062h,06ch,065h,073h,020h,067h,072h,061h,063h,069h,061h,073h,020h,061h,020h,06ch,061h,020h,06ch,075h,07ah,020h,064h,065h,020h,06ch,061h,020h,061h,06eh,074h,06fh,072h,063h,068h,061h,020h,074h,065h,020h,061h,062h,072h,065h,06eh,020h,065h,06ch,020h,070h,061h,073h,06fh,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,065h,073h,074h,065h,020h,079h,020h,065h,06ch,020h,06fh,065h,073h,074h,065h,02eh	; 4b57  Estas en el primer rellano. Dos puertas visibles gracias a la luz de la antorcha te abren el paso hacia el este y el oeste.
	defb 000h	; 4bd2

; ----------------------------------------------------------------------
; DATOS sitio_16: Sitio 16: Estas en la bodega de la posada. En un rincon
;   puedes ver unas gigantescas odres. La salida esta al oeste.
;   0x4bd3..0x4c40  (109 bytes)
DATA_sitio_16:
	defb 010h,069h,000h	; 4bd3
	defb 045h,073h,074h,061h,073h,020h,065h,06eh,020h,06ch,061h,020h,062h,06fh,064h,065h,067h,061h,020h,064h,065h,020h,06ch,061h,020h,070h,06fh,073h,061h,064h,061h,02eh,020h,045h,06eh,020h,075h,06eh,020h,072h,069h,06eh,063h,06fh,06eh,020h,070h,075h,065h,064h,065h,073h,020h,076h,065h,072h,020h,075h,06eh,061h,073h,020h,067h,069h,067h,061h,06eh,074h,065h,073h,063h,061h,073h,020h,06fh,064h,072h,065h,073h,02eh,020h,04ch,061h,020h,073h,061h,06ch,069h,064h,061h,020h,065h,073h,074h,061h,020h,061h,06ch,020h,06fh,065h,073h,074h,065h,02eh	; 4bd6  Estas en la bodega de la posada. En un rincon puedes ver unas gigantescas odres. La salida esta al oeste.
	defb 000h	; 4c3f

; ----------------------------------------------------------------------
; DATOS sitio_17: Sitio 17: Una escalera gobierna la habitacion y un
;   candelabro en la pared la ilumina. Puedes ir al sur.
;   0x4c40..0x4ca1  (97 bytes)
DATA_sitio_17:
	defb 011h,05dh,000h	; 4c40
	defb 055h,06eh,061h,020h,065h,073h,063h,061h,06ch,065h,072h,061h,020h,067h,06fh,062h,069h,065h,072h,06eh,061h,020h,06ch,061h,020h,068h,061h,062h,069h,074h,061h,063h,069h,06fh,06eh,020h,079h,020h,075h,06eh,020h,063h,061h,06eh,064h,065h,06ch,061h,062h,072h,06fh,020h,065h,06eh,020h,06ch,061h,020h,070h,061h,072h,065h,064h,020h,06ch,061h,020h,069h,06ch,075h,06dh,069h,06eh,061h,02eh,020h,050h,075h,065h,064h,065h,073h,020h,069h,072h,020h,061h,06ch,020h,073h,075h,072h,02eh	; 4c43  Una escalera gobierna la habitacion y un candelabro en la pared la ilumina. Puedes ir al sur.
	defb 000h	; 4ca0

; ----------------------------------------------------------------------
; DATOS sitio_18: Sitio 18: Estas en el recibidor de la posada. Cuanta gente
;   habra pasado aqui la noche?. La puerta principal esta hacia el oeste. Otra
;   salida es el norte.
;   0x4ca1..0x4d34  (147 bytes)
DATA_sitio_18:
	defb 012h,08fh,000h	; 4ca1
	defb 045h,073h,074h,061h,073h,020h,065h,06eh,020h,065h,06ch,020h,072h,065h,063h,069h,062h,069h,064h,06fh,072h,020h,064h,065h,020h,06ch,061h,020h,070h,06fh,073h,061h,064h,061h,02eh,020h,043h,075h,061h,06eh,074h,061h,020h,067h,065h,06eh,074h,065h,020h,068h,061h,062h,072h,061h,020h,070h,061h,073h,061h,064h,06fh,020h,061h,071h,075h,069h,020h,06ch,061h,020h,06eh,06fh,063h,068h,065h,03fh,02eh,020h,04ch,061h,020h,070h,075h,065h,072h,074h,061h,020h,070h,072h,069h,06eh,063h,069h,070h,061h,06ch,020h,065h,073h,074h,061h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,06fh,065h,073h,074h,065h,02eh,020h,04fh,074h,072h,061h,020h,073h,061h,06ch,069h,064h,061h,020h,065h,073h,020h,065h,06ch,020h,06eh,06fh,072h,074h,065h,02eh	; 4ca4  Estas en el recibidor de la posada. Cuanta gente habra pasado aqui la noche?. La puerta principal esta hacia el oeste. Otra salida es el norte.
	defb 000h	; 4d33

; ----------------------------------------------------------------------
; DATOS sitio_12: Sitio 12: Un acogedor recibidor iluminado por un candelabro
;   te conducira a las distintas estancias de la venta. El este oeste y sur
;   son salidas posibles.
;   0x4d34..0x4dc7  (147 bytes)
DATA_sitio_12:
	defb 00ch,08fh,000h	; 4d34
	defb 055h,06eh,020h,061h,063h,06fh,067h,065h,064h,06fh,072h,020h,072h,065h,063h,069h,062h,069h,064h,06fh,072h,020h,069h,06ch,075h,06dh,069h,06eh,061h,064h,06fh,020h,070h,06fh,072h,020h,075h,06eh,020h,063h,061h,06eh,064h,065h,06ch,061h,062h,072h,06fh,020h,074h,065h,020h,063h,06fh,06eh,064h,075h,063h,069h,072h,061h,020h,061h,020h,06ch,061h,073h,020h,064h,069h,073h,074h,069h,06eh,074h,061h,073h,020h,065h,073h,074h,061h,06eh,063h,069h,061h,073h,020h,064h,065h,020h,06ch,061h,020h,076h,065h,06eh,074h,061h,02eh,020h,045h,06ch,020h,065h,073h,074h,065h,020h,06fh,065h,073h,074h,065h,020h,079h,020h,073h,075h,072h,020h,073h,06fh,06eh,020h,073h,061h,06ch,069h,064h,061h,073h,020h,070h,06fh,073h,069h,062h,06ch,065h,073h,02eh	; 4d37  Un acogedor recibidor iluminado por un candelabro te conducira a las distintas estancias de la venta. El este oeste y sur son salidas posibles.
	defb 000h	; 4dc6

; ----------------------------------------------------------------------
; DATOS sitio_13: Sitio 13: Un comedor bastante solitario se encuentra ante
;   ti. Ves tambien una mesa vacia. Puedes ir al norte.
;   0x4dc7..0x4e2e  (103 bytes)
DATA_sitio_13:
	defb 00dh,063h,000h	; 4dc7
	defb 055h,06eh,020h,063h,06fh,06dh,065h,064h,06fh,072h,020h,062h,061h,073h,074h,061h,06eh,074h,065h,020h,073h,06fh,06ch,069h,074h,061h,072h,069h,06fh,020h,073h,065h,020h,065h,06eh,063h,075h,065h,06eh,074h,072h,061h,020h,061h,06eh,074h,065h,020h,074h,069h,02eh,020h,056h,065h,073h,020h,074h,061h,06dh,062h,069h,065h,06eh,020h,075h,06eh,061h,020h,06dh,065h,073h,061h,020h,076h,061h,063h,069h,061h,02eh,020h,050h,075h,065h,064h,065h,073h,020h,069h,072h,020h,061h,06ch,020h,06eh,06fh,072h,074h,065h,02eh	; 4dca  Un comedor bastante solitario se encuentra ante ti. Ves tambien una mesa vacia. Puedes ir al norte.
	defb 000h	; 4e2d

; ----------------------------------------------------------------------
; DATOS sitio_9: Sitio 9: La luz de la antorcha te permite divisar dos puertas
;   una al norte y otra al sur.
;   0x4e2e..0x4e82  (84 bytes)
DATA_sitio_9:
	defb 009h,050h,000h	; 4e2e
	defb 04ch,061h,020h,06ch,075h,07ah,020h,064h,065h,020h,06ch,061h,020h,061h,06eh,074h,06fh,072h,063h,068h,061h,020h,074h,065h,020h,070h,065h,072h,06dh,069h,074h,065h,020h,064h,069h,076h,069h,073h,061h,072h,020h,064h,06fh,073h,020h,070h,075h,065h,072h,074h,061h,073h,020h,075h,06eh,061h,020h,061h,06ch,020h,06eh,06fh,072h,074h,065h,020h,079h,020h,06fh,074h,072h,061h,020h,061h,06ch,020h,073h,075h,072h,02eh	; 4e31  La luz de la antorcha te permite divisar dos puertas una al norte y otra al sur.
	defb 000h	; 4e81

; ----------------------------------------------------------------------
; DATOS sitio_8: Sitio 8: Un dormitorio de la venta. Como es logico en este
;   tipo de habitaciones puedes ver una cama. Para volver ves al sur.
;   0x4e82..0x4ef9  (119 bytes)
DATA_sitio_8:
	defb 008h,073h,000h	; 4e82
	defb 055h,06eh,020h,064h,06fh,072h,06dh,069h,074h,06fh,072h,069h,06fh,020h,064h,065h,020h,06ch,061h,020h,076h,065h,06eh,074h,061h,02eh,020h,043h,06fh,06dh,06fh,020h,065h,073h,020h,06ch,06fh,067h,069h,063h,06fh,020h,065h,06eh,020h,065h,073h,074h,065h,020h,074h,069h,070h,06fh,020h,064h,065h,020h,068h,061h,062h,069h,074h,061h,063h,069h,06fh,06eh,065h,073h,020h,070h,075h,065h,064h,065h,073h,020h,076h,065h,072h,020h,075h,06eh,061h,020h,063h,061h,06dh,061h,02eh,020h,050h,061h,072h,061h,020h,076h,06fh,06ch,076h,065h,072h,020h,076h,065h,073h,020h,061h,06ch,020h,073h,075h,072h,02eh	; 4e85  Un dormitorio de la venta. Como es logico en este tipo de habitaciones puedes ver una cama. Para volver ves al sur.
	defb 000h	; 4ef8

; ----------------------------------------------------------------------
; DATOS sitio_10: Sitio 10: Has salido al patio. Desde aqui ademas de la Luna
;   no puedes ver mucha cosa mas. Hay una puerta hacia el norte.
;   0x4ef9..0x4f6b  (114 bytes)
DATA_sitio_10:
	defb 00ah,06eh,000h	; 4ef9
	defb 048h,061h,073h,020h,073h,061h,06ch,069h,064h,06fh,020h,061h,06ch,020h,070h,061h,074h,069h,06fh,02eh,020h,044h,065h,073h,064h,065h,020h,061h,071h,075h,069h,020h,061h,064h,065h,06dh,061h,073h,020h,064h,065h,020h,06ch,061h,020h,04ch,075h,06eh,061h,020h,06eh,06fh,020h,070h,075h,065h,064h,065h,073h,020h,076h,065h,072h,020h,06dh,075h,063h,068h,061h,020h,063h,06fh,073h,061h,020h,06dh,061h,073h,02eh,020h,048h,061h,079h,020h,075h,06eh,061h,020h,070h,075h,065h,072h,074h,061h,020h,068h,061h,063h,069h,061h,020h,065h,06ch,020h,06eh,06fh,072h,074h,065h,02eh	; 4efc  Has salido al patio. Desde aqui ademas de la Luna no puedes ver mucha cosa mas. Hay una puerta hacia el norte.
	defb 000h	; 4f6a

; ----------------------------------------------------------------------
; DATOS sitio_80: Sitio 80: Has caido en la laguna de Ruidera y como no sabes
;   nadar te ahogas.
;   0x4f6b..0x4fb1  (70 bytes)
DATA_sitio_80:
	defb 050h,042h,000h	; 4f6b
	defb 048h,061h,073h,020h,063h,061h,069h,064h,06fh,020h,065h,06eh,020h,06ch,061h,020h,06ch,061h,067h,075h,06eh,061h,020h,064h,065h,020h,052h,075h,069h,064h,065h,072h,061h,020h,079h,020h,063h,06fh,06dh,06fh,020h,06eh,06fh,020h,073h,061h,062h,065h,073h,020h,06eh,061h,064h,061h,072h,020h,074h,065h,020h,061h,068h,06fh,067h,061h,073h,02eh	; 4f6e  Has caido en la laguna de Ruidera y como no sabes nadar te ahogas.
	defb 000h	; 4fb0

; ----------------------------------------------------------------------
; DATOS sitio_33: Sitio 33: Otra calle; calles y mas calles. Hacia donde te
;   dirigiras talvez al norte o al sur?
;   0x4fb1..0x5008  (87 bytes)
DATA_sitio_33:
	defb 021h,053h,000h	; 4fb1
	defb 04fh,074h,072h,061h,020h,063h,061h,06ch,06ch,065h,03bh,020h,063h,061h,06ch,06ch,065h,073h,020h,079h,020h,06dh,061h,073h,020h,063h,061h,06ch,06ch,065h,073h,02eh,020h,048h,061h,063h,069h,061h,020h,064h,06fh,06eh,064h,065h,020h,074h,065h,020h,064h,069h,072h,069h,067h,069h,072h,061h,073h,020h,074h,061h,06ch,076h,065h,07ah,020h,061h,06ch,020h,06eh,06fh,072h,074h,065h,020h,06fh,020h,061h,06ch,020h,073h,075h,072h,03fh	; 4fb4  Otra calle; calles y mas calles. Hacia donde te dirigiras talvez al norte o al sur?
	defb 000h	; 5007

; ----------------------------------------------------------------------
; DATOS fin_sitios: el final de la lista
;   0x5008..0x5009  (1 bytes)
DATA_fin_sitios:
	defb 0ffh	; 5008

; ----------------------------------------------------------------------
; DATOS mensaje_239: Mensaje 239: Llevas
;   0x5009..0x5013  (10 bytes)

; ----------------------------------------------------------------------
; Los mensajes, con el mismo formato.
; ----------------------------------------------------------------------
DATA_mensaje_239:
	defb 0efh,006h,000h	; 5009
	defb 04ch,06ch,065h,076h,061h,073h	; 500c
	defb 000h	; 5012

; ----------------------------------------------------------------------
; DATOS mensaje_240: Mensaje 240: >
;   0x5013..0x5018  (5 bytes)
DATA_mensaje_240:
	defb 0f0h,001h,000h	; 5013
	defb 03eh	; 5016
	defb 000h	; 5017

; ----------------------------------------------------------------------
; DATOS mensaje_241: Mensaje 241: No puedes.
;   0x5018..0x5026  (14 bytes)
DATA_mensaje_241:
	defb 0f1h,00ah,000h	; 5018
	defb 04eh,06fh,020h,070h,075h,065h,064h,065h,073h,02eh	; 501b  No puedes.
	defb 000h	; 5025

; ----------------------------------------------------------------------
; DATOS mensaje_242: Mensaje 242: Como dices?
;   0x5026..0x5035  (15 bytes)
DATA_mensaje_242:
	defb 0f2h,00bh,000h	; 5026
	defb 043h,06fh,06dh,06fh,020h,064h,069h,063h,065h,073h,03fh	; 5029  Como dices?
	defb 000h	; 5034

; ----------------------------------------------------------------------
; DATOS mensaje_243: Mensaje 243: Pulsa una tecla...
;   0x5035..0x504b  (22 bytes)
DATA_mensaje_243:
	defb 0f3h,012h,000h	; 5035
	defb 050h,075h,06ch,073h,061h,020h,075h,06eh,061h,020h,074h,065h,063h,06ch,061h,02eh,02eh,02eh	; 5038  Pulsa una tecla...
	defb 000h	; 504a

; ----------------------------------------------------------------------
; DATOS mensaje_244: Mensaje 244: Estas seguro?
;   0x504b..0x505c  (17 bytes)
DATA_mensaje_244:
	defb 0f4h,00dh,000h	; 504b
	defb 045h,073h,074h,061h,073h,020h,073h,065h,067h,075h,072h,06fh,03fh	; 504e  Estas seguro?
	defb 000h	; 505b

; ----------------------------------------------------------------------
; DATOS mensaje_245: Mensaje 245: Esto ya lo tienes.
;   0x505c..0x5072  (22 bytes)
DATA_mensaje_245:
	defb 0f5h,012h,000h	; 505c
	defb 045h,073h,074h,06fh,020h,079h,061h,020h,06ch,06fh,020h,074h,069h,065h,06eh,065h,073h,02eh	; 505f  Esto ya lo tienes.
	defb 000h	; 5071

; ----------------------------------------------------------------------
; DATOS mensaje_246: Mensaje 246: Esto no lo tienes.
;   0x5072..0x5088  (22 bytes)
DATA_mensaje_246:
	defb 0f6h,012h,000h	; 5072
	defb 045h,073h,074h,06fh,020h,06eh,06fh,020h,06ch,06fh,020h,074h,069h,065h,06eh,065h,073h,02eh	; 5075  Esto no lo tienes.
	defb 000h	; 5087

; ----------------------------------------------------------------------
; DATOS mensaje_247: Mensaje 247: No puedo ver esto.
;   0x5088..0x509e  (22 bytes)
DATA_mensaje_247:
	defb 0f7h,012h,000h	; 5088
	defb 04eh,06fh,020h,070h,075h,065h,064h,06fh,020h,076h,065h,072h,020h,065h,073h,074h,06fh,02eh	; 508b  No puedo ver esto.
	defb 000h	; 509d

; ----------------------------------------------------------------------
; DATOS mensaje_248: Mensaje 248: llevas demasiadas cosas para coger esto.
;   0x509e..0x50ca  (44 bytes)
DATA_mensaje_248:
	defb 0f8h,028h,000h	; 509e
	defb 06ch,06ch,065h,076h,061h,073h,020h,064h,065h,06dh,061h,073h,069h,061h,064h,061h,073h,020h,063h,06fh,073h,061h,073h,020h,070h,061h,072h,061h,020h,063h,06fh,067h,065h,072h,020h,065h,073h,074h,06fh,02eh	; 50a1  llevas demasiadas cosas para coger esto.
	defb 000h	; 50c9

; ----------------------------------------------------------------------
; DATOS mensaje_251: Mensaje 251: Esta muy oscuro. No puedo ver.
;   0x50ca..0x50ec  (34 bytes)
DATA_mensaje_251:
	defb 0fbh,01eh,000h	; 50ca
	defb 045h,073h,074h,061h,020h,06dh,075h,079h,020h,06fh,073h,063h,075h,072h,06fh,02eh,020h,04eh,06fh,020h,070h,075h,065h,064h,06fh,020h,076h,065h,072h,02eh	; 50cd  Esta muy oscuro. No puedo ver.
	defb 000h	; 50eb

; ----------------------------------------------------------------------
; DATOS mensaje_252: Mensaje 252: No puedo encontrar esto por ningun lado.
;   0x50ec..0x5118  (44 bytes)
DATA_mensaje_252:
	defb 0fch,028h,000h	; 50ec
	defb 04eh,06fh,020h,070h,075h,065h,064h,06fh,020h,065h,06eh,063h,06fh,06eh,074h,072h,061h,072h,020h,065h,073h,074h,06fh,020h,070h,06fh,072h,020h,06eh,069h,06eh,067h,075h,06eh,020h,06ch,061h,064h,06fh,02eh	; 50ef  No puedo encontrar esto por ningun lado.
	defb 000h	; 5117

; ----------------------------------------------------------------------
; DATOS mensaje_253: Mensaje 253: Tambien puedes observar que hay
;   0x5118..0x513b  (35 bytes)
DATA_mensaje_253:
	defb 0fdh,01fh,000h	; 5118
	defb 054h,061h,06dh,062h,069h,065h,06eh,020h,070h,075h,065h,064h,065h,073h,020h,06fh,062h,073h,065h,072h,076h,061h,072h,020h,071h,075h,065h,020h,068h,061h,079h	; 511b  Tambien puedes observar que hay
	defb 000h	; 513a

; ----------------------------------------------------------------------
; DATOS mensaje_254: Mensaje 254: Muy bien.
;   0x513b..0x5148  (13 bytes)
DATA_mensaje_254:
	defb 0feh,009h,000h	; 513b
	defb 04dh,075h,079h,020h,062h,069h,065h,06eh,02eh	; 513e  Muy bien.
	defb 000h	; 5147

; ----------------------------------------------------------------------
; DATOS mensaje_1: Mensaje 1: SANCHO:"deberia facer una accion concreta"
;   0x5148..0x5176  (46 bytes)
DATA_mensaje_1:
	defb 001h,02ah,000h	; 5148
	defb 053h,041h,04eh,043h,048h,04fh,03ah,022h,064h,065h,062h,065h,072h,069h,061h,020h,066h,061h,063h,065h,072h,020h,075h,06eh,061h,020h,061h,063h,063h,069h,06fh,06eh,020h,063h,06fh,06eh,063h,072h,065h,074h,061h,022h	; 514b  SANCHO:"deberia facer una accion concreta"
	defb 000h	; 5175

; ----------------------------------------------------------------------
; DATOS mensaje_5: Mensaje 5: Son particulas de suciedad.
;   0x5176..0x5195  (31 bytes)
DATA_mensaje_5:
	defb 005h,01bh,000h	; 5176
	defb 053h,06fh,06eh,020h,070h,061h,072h,074h,069h,063h,075h,06ch,061h,073h,020h,064h,065h,020h,073h,075h,063h,069h,065h,064h,061h,064h,02eh	; 5179  Son particulas de suciedad.
	defb 000h	; 5194

; ----------------------------------------------------------------------
; DATOS mensaje_6: Mensaje 6: Se trata de un libro de caballerias.
;   0x5195..0x51bd  (40 bytes)
DATA_mensaje_6:
	defb 006h,024h,000h	; 5195
	defb 053h,065h,020h,074h,072h,061h,074h,061h,020h,064h,065h,020h,075h,06eh,020h,06ch,069h,062h,072h,06fh,020h,064h,065h,020h,063h,061h,062h,061h,06ch,06ch,065h,072h,069h,061h,073h,02eh	; 5198  Se trata de un libro de caballerias.
	defb 000h	; 51bc

; ----------------------------------------------------------------------
; DATOS mensaje_7: Mensaje 7: Esta llena de libros.
;   0x51bd..0x51d6  (25 bytes)
DATA_mensaje_7:
	defb 007h,015h,000h	; 51bd
	defb 045h,073h,074h,061h,020h,06ch,06ch,065h,06eh,061h,020h,064h,065h,020h,06ch,069h,062h,072h,06fh,073h,02eh	; 51c0  Esta llena de libros.
	defb 000h	; 51d5

; ----------------------------------------------------------------------
; DATOS mensaje_8: Mensaje 8: Esta cerrada de una manera muy curiosa.
;   0x51d6..0x5201  (43 bytes)
DATA_mensaje_8:
	defb 008h,027h,000h	; 51d6
	defb 045h,073h,074h,061h,020h,063h,065h,072h,072h,061h,064h,061h,020h,064h,065h,020h,075h,06eh,061h,020h,06dh,061h,06eh,065h,072h,061h,020h,06dh,075h,079h,020h,063h,075h,072h,069h,06fh,073h,061h,02eh	; 51d9  Esta cerrada de una manera muy curiosa.
	defb 000h	; 5200

; ----------------------------------------------------------------------
; DATOS mensaje_9: Mensaje 9: No puedo ir hasta que empieze la aventura.
;   0x5201..0x522f  (46 bytes)
DATA_mensaje_9:
	defb 009h,02ah,000h	; 5201
	defb 04eh,06fh,020h,070h,075h,065h,064h,06fh,020h,069h,072h,020h,068h,061h,073h,074h,061h,020h,071h,075h,065h,020h,065h,06dh,070h,069h,065h,07ah,065h,020h,06ch,061h,020h,061h,076h,065h,06eh,074h,075h,072h,061h,02eh	; 5204  No puedo ir hasta que empieze la aventura.
	defb 000h	; 522e

; ----------------------------------------------------------------------
; DATOS mensaje_10: Mensaje 10: No se puede hacer sin hacer una accion previa.
;   0x522f..0x5261  (50 bytes)
DATA_mensaje_10:
	defb 00ah,02eh,000h	; 522f
	defb 04eh,06fh,020h,073h,065h,020h,070h,075h,065h,064h,065h,020h,068h,061h,063h,065h,072h,020h,073h,069h,06eh,020h,068h,061h,063h,065h,072h,020h,075h,06eh,061h,020h,061h,063h,063h,069h,06fh,06eh,020h,070h,072h,065h,076h,069h,061h,02eh	; 5232  No se puede hacer sin hacer una accion previa.
	defb 000h	; 5260

; ----------------------------------------------------------------------
; DATOS mensaje_11: Mensaje 11: Puedes ver que te encuentras en el piso
;   superior.
;   0x5261..0x5296  (53 bytes)
DATA_mensaje_11:
	defb 00bh,031h,000h	; 5261
	defb 050h,075h,065h,064h,065h,073h,020h,076h,065h,072h,020h,071h,075h,065h,020h,074h,065h,020h,065h,06eh,063h,075h,065h,06eh,074h,072h,061h,073h,020h,065h,06eh,020h,065h,06ch,020h,070h,069h,073h,06fh,020h,073h,075h,070h,065h,072h,069h,06fh,072h,02eh	; 5264  Puedes ver que te encuentras en el piso superior.
	defb 000h	; 5295

; ----------------------------------------------------------------------
; DATOS mensaje_12: Mensaje 12: Iluso a quien se le ocurre salir por la
;   ventana!
;   0x5296..0x52ca  (52 bytes)
DATA_mensaje_12:
	defb 00ch,030h,000h	; 5296
	defb 049h,06ch,075h,073h,06fh,020h,061h,020h,071h,075h,069h,065h,06eh,020h,073h,065h,020h,06ch,065h,020h,06fh,063h,075h,072h,072h,065h,020h,073h,061h,06ch,069h,072h,020h,070h,06fh,072h,020h,06ch,061h,020h,076h,065h,06eh,074h,061h,06eh,061h,021h	; 5299  Iluso a quien se le ocurre salir por la ventana!
	defb 000h	; 52c9

; ----------------------------------------------------------------------
; DATOS mensaje_13: Mensaje 13: La pared es de piedra.
;   0x52ca..0x52e4  (26 bytes)
DATA_mensaje_13:
	defb 00dh,016h,000h	; 52ca
	defb 04ch,061h,020h,070h,061h,072h,065h,064h,020h,065h,073h,020h,064h,065h,020h,070h,069h,065h,064h,072h,061h,02eh	; 52cd  La pared es de piedra.
	defb 000h	; 52e3

; ----------------------------------------------------------------------
; DATOS mensaje_14: Mensaje 14: El suelo es de mosaico.
;   0x52e4..0x52ff  (27 bytes)
DATA_mensaje_14:
	defb 00eh,017h,000h	; 52e4
	defb 045h,06ch,020h,073h,075h,065h,06ch,06fh,020h,065h,073h,020h,064h,065h,020h,06dh,06fh,073h,061h,069h,063h,06fh,02eh	; 52e7  El suelo es de mosaico.
	defb 000h	; 52fe

; ----------------------------------------------------------------------
; DATOS mensaje_15: Mensaje 15: Si llueve seguro que te mojas.
;   0x52ff..0x5321  (34 bytes)
DATA_mensaje_15:
	defb 00fh,01eh,000h	; 52ff
	defb 053h,069h,020h,06ch,06ch,075h,065h,076h,065h,020h,073h,065h,067h,075h,072h,06fh,020h,071h,075h,065h,020h,074h,065h,020h,06dh,06fh,06ah,061h,073h,02eh	; 5302  Si llueve seguro que te mojas.
	defb 000h	; 5320

; ----------------------------------------------------------------------
; DATOS mensaje_16: Mensaje 16: Empieza la aventura.
;   0x5321..0x5339  (24 bytes)
DATA_mensaje_16:
	defb 010h,014h,000h	; 5321
	defb 045h,06dh,070h,069h,065h,07ah,061h,020h,06ch,061h,020h,061h,076h,065h,06eh,074h,075h,072h,061h,02eh	; 5324  Empieza la aventura.
	defb 000h	; 5338

; ----------------------------------------------------------------------
; DATOS mensaje_17: Mensaje 17: Te pones la armadura.
;   0x5339..0x5352  (25 bytes)
DATA_mensaje_17:
	defb 011h,015h,000h	; 5339
	defb 054h,065h,020h,070h,06fh,06eh,065h,073h,020h,06ch,061h,020h,061h,072h,06dh,061h,064h,075h,072h,061h,02eh	; 533c  Te pones la armadura.
	defb 000h	; 5351

; ----------------------------------------------------------------------
; DATOS mensaje_18: Mensaje 18: Ya la llevas puesta.
;   0x5352..0x536a  (24 bytes)
DATA_mensaje_18:
	defb 012h,014h,000h	; 5352
	defb 059h,061h,020h,06ch,061h,020h,06ch,06ch,065h,076h,061h,073h,020h,070h,075h,065h,073h,074h,061h,02eh	; 5355  Ya la llevas puesta.
	defb 000h	; 5369

; ----------------------------------------------------------------------
; DATOS mensaje_19: Mensaje 19: Parece muy comoda.
;   0x536a..0x5380  (22 bytes)
DATA_mensaje_19:
	defb 013h,012h,000h	; 536a
	defb 050h,061h,072h,065h,063h,065h,020h,06dh,075h,079h,020h,063h,06fh,06dh,06fh,064h,061h,02eh	; 536d  Parece muy comoda.
	defb 000h	; 537f

; ----------------------------------------------------------------------
; DATOS mensaje_20: Mensaje 20: No son horas de hacer tonterias.
;   0x5380..0x53a4  (36 bytes)
DATA_mensaje_20:
	defb 014h,020h,000h	; 5380
	defb 04eh,06fh,020h,073h,06fh,06eh,020h,068h,06fh,072h,061h,073h,020h,064h,065h,020h,068h,061h,063h,065h,072h,020h,074h,06fh,06eh,074h,065h,072h,069h,061h,073h,02eh	; 5383  No son horas de hacer tonterias.
	defb 000h	; 53a3

; ----------------------------------------------------------------------
; DATOS mensaje_21: Mensaje 21: Ya esta hecha.
;   0x53a4..0x53b6  (18 bytes)
DATA_mensaje_21:
	defb 015h,00eh,000h	; 53a4
	defb 059h,061h,020h,065h,073h,074h,061h,020h,068h,065h,063h,068h,061h,02eh	; 53a7  Ya esta hecha.
	defb 000h	; 53b5

; ----------------------------------------------------------------------
; DATOS mensaje_22: Mensaje 22: Son de seda.
;   0x53b6..0x53c6  (16 bytes)
DATA_mensaje_22:
	defb 016h,00ch,000h	; 53b6
	defb 053h,06fh,06eh,020h,064h,065h,020h,073h,065h,064h,061h,02eh	; 53b9  Son de seda.
	defb 000h	; 53c5

; ----------------------------------------------------------------------
; DATOS mensaje_23: Mensaje 23: Seria una pena deshacer la cama.
;   0x53c6..0x53ea  (36 bytes)
DATA_mensaje_23:
	defb 017h,020h,000h	; 53c6
	defb 053h,065h,072h,069h,061h,020h,075h,06eh,061h,020h,070h,065h,06eh,061h,020h,064h,065h,073h,068h,061h,063h,065h,072h,020h,06ch,061h,020h,063h,061h,06dh,061h,02eh	; 53c9  Seria una pena deshacer la cama.
	defb 000h	; 53e9

; ----------------------------------------------------------------------
; DATOS mensaje_24: Mensaje 24: Entra las muchas anticuallas destaca una
;   armadura.
;   0x53ea..0x5420  (54 bytes)
DATA_mensaje_24:
	defb 018h,032h,000h	; 53ea
	defb 045h,06eh,074h,072h,061h,020h,06ch,061h,073h,020h,06dh,075h,063h,068h,061h,073h,020h,061h,06eh,074h,069h,063h,075h,061h,06ch,06ch,061h,073h,020h,064h,065h,073h,074h,061h,063h,061h,020h,075h,06eh,061h,020h,061h,072h,06dh,061h,064h,075h,072h,061h,02eh	; 53ed  Entra las muchas anticuallas destaca una armadura.
	defb 000h	; 541f

; ----------------------------------------------------------------------
; DATOS mensaje_25: Mensaje 25: No hay nada mas de interes.
;   0x5420..0x543f  (31 bytes)
DATA_mensaje_25:
	defb 019h,01bh,000h	; 5420
	defb 04eh,06fh,020h,068h,061h,079h,020h,06eh,061h,064h,061h,020h,06dh,061h,073h,020h,064h,065h,020h,069h,06eh,074h,065h,072h,065h,073h,02eh	; 5423  No hay nada mas de interes.
	defb 000h	; 543e

; ----------------------------------------------------------------------
; DATOS mensaje_26: Mensaje 26: Lo levantas del suelo pero pesa demasiado y lo
;   vuelves a dejar.
;   0x543f..0x5482  (67 bytes)
DATA_mensaje_26:
	defb 01ah,03fh,000h	; 543f
	defb 04ch,06fh,020h,06ch,065h,076h,061h,06eh,074h,061h,073h,020h,064h,065h,06ch,020h,073h,075h,065h,06ch,06fh,020h,070h,065h,072h,06fh,020h,070h,065h,073h,061h,020h,064h,065h,06dh,061h,073h,069h,061h,064h,06fh,020h,079h,020h,06ch,06fh,020h,076h,075h,065h,06ch,076h,065h,073h,020h,061h,020h,064h,065h,06ah,061h,072h,02eh	; 5442  Lo levantas del suelo pero pesa demasiado y lo vuelves a dejar.
	defb 000h	; 5481

; ----------------------------------------------------------------------
; DATOS mensaje_27: Mensaje 27: Esta demasiado oscuro para ver .
;   0x5482..0x54a6  (36 bytes)
DATA_mensaje_27:
	defb 01bh,020h,000h	; 5482
	defb 045h,073h,074h,061h,020h,064h,065h,06dh,061h,073h,069h,061h,064h,06fh,020h,06fh,073h,063h,075h,072h,06fh,020h,070h,061h,072h,061h,020h,076h,065h,072h,020h,02eh	; 5485  Esta demasiado oscuro para ver .
	defb 000h	; 54a5

; ----------------------------------------------------------------------
; DATOS mensaje_28: Mensaje 28: Oyes unos ruidos en su interior.
;   0x54a6..0x54ca  (36 bytes)
DATA_mensaje_28:
	defb 01ch,020h,000h	; 54a6
	defb 04fh,079h,065h,073h,020h,075h,06eh,06fh,073h,020h,072h,075h,069h,064h,06fh,073h,020h,065h,06eh,020h,073h,075h,020h,069h,06eh,074h,065h,072h,069h,06fh,072h,02eh	; 54a9  Oyes unos ruidos en su interior.
	defb 000h	; 54c9

; ----------------------------------------------------------------------
; DATOS mensaje_29: Mensaje 29: Hay una llave.
;   0x54ca..0x54dc  (18 bytes)
DATA_mensaje_29:
	defb 01dh,00eh,000h	; 54ca
	defb 048h,061h,079h,020h,075h,06eh,061h,020h,06ch,06ch,061h,076h,065h,02eh	; 54cd  Hay una llave.
	defb 000h	; 54db

; ----------------------------------------------------------------------
; DATOS mensaje_30: Mensaje 30: Ya lo has abierto antes.
;   0x54dc..0x54f8  (28 bytes)
DATA_mensaje_30:
	defb 01eh,018h,000h	; 54dc
	defb 059h,061h,020h,06ch,06fh,020h,068h,061h,073h,020h,061h,062h,069h,065h,072h,074h,06fh,020h,061h,06eh,074h,065h,073h,02eh	; 54df  Ya lo has abierto antes.
	defb 000h	; 54f7

; ----------------------------------------------------------------------
; DATOS mensaje_31: Mensaje 31: Una rata salta y te muerde. Estas muerto.
;   0x54f8..0x5525  (45 bytes)
DATA_mensaje_31:
	defb 01fh,029h,000h	; 54f8
	defb 055h,06eh,061h,020h,072h,061h,074h,061h,020h,073h,061h,06ch,074h,061h,020h,079h,020h,074h,065h,020h,06dh,075h,065h,072h,064h,065h,02eh,020h,045h,073h,074h,061h,073h,020h,06dh,075h,065h,072h,074h,06fh,02eh	; 54fb  Una rata salta y te muerde. Estas muerto.
	defb 000h	; 5524

; ----------------------------------------------------------------------
; DATOS mensaje_32: Mensaje 32: Una rata salta y te intenta morder pero
;   gracias a la armadura lo unico que consigue es romperse los dientes.
;   0x5525..0x5595  (112 bytes)
DATA_mensaje_32:
	defb 020h,06ch,000h	; 5525
	defb 055h,06eh,061h,020h,072h,061h,074h,061h,020h,073h,061h,06ch,074h,061h,020h,079h,020h,074h,065h,020h,069h,06eh,074h,065h,06eh,074h,061h,020h,06dh,06fh,072h,064h,065h,072h,020h,070h,065h,072h,06fh,020h,067h,072h,061h,063h,069h,061h,073h,020h,061h,020h,06ch,061h,020h,061h,072h,06dh,061h,064h,075h,072h,061h,020h,06ch,06fh,020h,075h,06eh,069h,063h,06fh,020h,071h,075h,065h,020h,063h,06fh,06eh,073h,069h,067h,075h,065h,020h,065h,073h,020h,072h,06fh,06dh,070h,065h,072h,073h,065h,020h,06ch,06fh,073h,020h,064h,069h,065h,06eh,074h,065h,073h,02eh	; 5528  Una rata salta y te intenta morder pero gracias a la armadura lo unico que consigue es romperse los dientes.
	defb 000h	; 5594

; ----------------------------------------------------------------------
; DATOS mensaje_33: Mensaje 33: Metes la cabeza en la chimenea y lo unico que
;   ves es el ollin que te cae en la cara.
;   0x5595..0x55ed  (88 bytes)
DATA_mensaje_33:
	defb 021h,054h,000h	; 5595
	defb 04dh,065h,074h,065h,073h,020h,06ch,061h,020h,063h,061h,062h,065h,07ah,061h,020h,065h,06eh,020h,06ch,061h,020h,063h,068h,069h,06dh,065h,06eh,065h,061h,020h,079h,020h,06ch,06fh,020h,075h,06eh,069h,063h,06fh,020h,071h,075h,065h,020h,076h,065h,073h,020h,065h,073h,020h,065h,06ch,020h,06fh,06ch,06ch,069h,06eh,020h,071h,075h,065h,020h,074h,065h,020h,063h,061h,065h,020h,065h,06eh,020h,06ch,061h,020h,063h,061h,072h,061h,02eh	; 5598  Metes la cabeza en la chimenea y lo unico que ves es el ollin que te cae en la cara.
	defb 000h	; 55ec

; ----------------------------------------------------------------------
; DATOS mensaje_34: Mensaje 34: Hay un agujero para una rata.
;   0x55ed..0x560e  (33 bytes)
DATA_mensaje_34:
	defb 022h,01dh,000h	; 55ed
	defb 048h,061h,079h,020h,075h,06eh,020h,061h,067h,075h,06ah,065h,072h,06fh,020h,070h,061h,072h,061h,020h,075h,06eh,061h,020h,072h,061h,074h,061h,02eh	; 55f0  Hay un agujero para una rata.
	defb 000h	; 560d

; ----------------------------------------------------------------------
; DATOS mensaje_35: Mensaje 35: La puerta esta cerrada.
;   0x560e..0x5629  (27 bytes)
DATA_mensaje_35:
	defb 023h,017h,000h	; 560e
	defb 04ch,061h,020h,070h,075h,065h,072h,074h,061h,020h,065h,073h,074h,061h,020h,063h,065h,072h,072h,061h,064h,061h,02eh	; 5611  La puerta esta cerrada.
	defb 000h	; 5628

; ----------------------------------------------------------------------
; DATOS mensaje_36: Mensaje 36: Da mucha luz.
;   0x5629..0x563a  (17 bytes)
DATA_mensaje_36:
	defb 024h,00dh,000h	; 5629
	defb 044h,061h,020h,06dh,075h,063h,068h,061h,020h,06ch,075h,07ah,02eh	; 562c  Da mucha luz.
	defb 000h	; 5639

; ----------------------------------------------------------------------
; DATOS mensaje_37: Mensaje 37: Es parte de la decoracion.
;   0x563a..0x5658  (30 bytes)
DATA_mensaje_37:
	defb 025h,01ah,000h	; 563a
	defb 045h,073h,020h,070h,061h,072h,074h,065h,020h,064h,065h,020h,06ch,061h,020h,064h,065h,063h,06fh,072h,061h,063h,069h,06fh,06eh,02eh	; 563d  Es parte de la decoracion.
	defb 000h	; 5657

; ----------------------------------------------------------------------
; DATOS mensaje_38: Mensaje 38: Abres la puerta.
;   0x5658..0x566c  (20 bytes)
DATA_mensaje_38:
	defb 026h,010h,000h	; 5658
	defb 041h,062h,072h,065h,073h,020h,06ch,061h,020h,070h,075h,065h,072h,074h,061h,02eh	; 565b  Abres la puerta.
	defb 000h	; 566b

; ----------------------------------------------------------------------
; DATOS mensaje_39: Mensaje 39: Necesitas algun instrumento.
;   0x566c..0x568c  (32 bytes)
DATA_mensaje_39:
	defb 027h,01ch,000h	; 566c
	defb 04eh,065h,063h,065h,073h,069h,074h,061h,073h,020h,061h,06ch,067h,075h,06eh,020h,069h,06eh,073h,074h,072h,075h,06dh,065h,06eh,074h,06fh,02eh	; 566f  Necesitas algun instrumento.
	defb 000h	; 568b

; ----------------------------------------------------------------------
; DATOS mensaje_40: Mensaje 40: Una espada y un escudo cuelgan de la pared.
;   0x568c..0x56bb  (47 bytes)
DATA_mensaje_40:
	defb 028h,02bh,000h	; 568c
	defb 055h,06eh,061h,020h,065h,073h,070h,061h,064h,061h,020h,079h,020h,075h,06eh,020h,065h,073h,063h,075h,064h,06fh,020h,063h,075h,065h,06ch,067h,061h,06eh,020h,064h,065h,020h,06ch,061h,020h,070h,061h,072h,065h,064h,02eh	; 568f  Una espada y un escudo cuelgan de la pared.
	defb 000h	; 56ba

; ----------------------------------------------------------------------
; DATOS mensaje_3: Mensaje 3: SANCHO:"deberia armarse caballero"
;   0x56bb..0x56e1  (38 bytes)
DATA_mensaje_3:
	defb 003h,022h,000h	; 56bb
	defb 053h,041h,04eh,043h,048h,04fh,03ah,022h,064h,065h,062h,065h,072h,069h,061h,020h,061h,072h,06dh,061h,072h,073h,065h,020h,063h,061h,062h,061h,06ch,06ch,065h,072h,06fh,022h	; 56be  SANCHO:"deberia armarse caballero"
	defb 000h	; 56e0

; ----------------------------------------------------------------------
; DATOS mensaje_41: Mensaje 41: Un escudo cuelga de la pared.
;   0x56e1..0x5702  (33 bytes)
DATA_mensaje_41:
	defb 029h,01dh,000h	; 56e1
	defb 055h,06eh,020h,065h,073h,063h,075h,064h,06fh,020h,063h,075h,065h,06ch,067h,061h,020h,064h,065h,020h,06ch,061h,020h,070h,061h,072h,065h,064h,02eh	; 56e4  Un escudo cuelga de la pared.
	defb 000h	; 5701

; ----------------------------------------------------------------------
; DATOS mensaje_42: Mensaje 42: Es un escudo del siglo XII.
;   0x5702..0x5721  (31 bytes)
DATA_mensaje_42:
	defb 02ah,01bh,000h	; 5702
	defb 045h,073h,020h,075h,06eh,020h,065h,073h,063h,075h,064h,06fh,020h,064h,065h,06ch,020h,073h,069h,067h,06ch,06fh,020h,058h,049h,049h,02eh	; 5705  Es un escudo del siglo XII.
	defb 000h	; 5720

; ----------------------------------------------------------------------
; DATOS mensaje_43: Mensaje 43: Es de madera de pino.
;   0x5721..0x573a  (25 bytes)
DATA_mensaje_43:
	defb 02bh,015h,000h	; 5721
	defb 045h,073h,020h,064h,065h,020h,06dh,061h,064h,065h,072h,061h,020h,064h,065h,020h,070h,069h,06eh,06fh,02eh	; 5724  Es de madera de pino.
	defb 000h	; 5739

; ----------------------------------------------------------------------
; DATOS mensaje_44: Mensaje 44: Esta formada por escalones de 2'5 m.
;   0x573a..0x5762  (40 bytes)
DATA_mensaje_44:
	defb 02ch,024h,000h	; 573a
	defb 045h,073h,074h,061h,020h,066h,06fh,072h,06dh,061h,064h,061h,020h,070h,06fh,072h,020h,065h,073h,063h,061h,06ch,06fh,06eh,065h,073h,020h,064h,065h,020h,032h,027h,035h,020h,06dh,02eh	; 573d  Esta formada por escalones de 2'5 m.
	defb 000h	; 5761

; ----------------------------------------------------------------------
; DATOS mensaje_45: Mensaje 45: El cuarto esta suelto.
;   0x5762..0x577c  (26 bytes)
DATA_mensaje_45:
	defb 02dh,016h,000h	; 5762
	defb 045h,06ch,020h,063h,075h,061h,072h,074h,06fh,020h,065h,073h,074h,061h,020h,073h,075h,065h,06ch,074h,06fh,02eh	; 5765  El cuarto esta suelto.
	defb 000h	; 577b

; ----------------------------------------------------------------------
; DATOS mensaje_46: Mensaje 46: Ahora la escalera tiene un escalon menos.
;   0x577c..0x57a9  (45 bytes)
DATA_mensaje_46:
	defb 02eh,029h,000h	; 577c
	defb 041h,068h,06fh,072h,061h,020h,06ch,061h,020h,065h,073h,063h,061h,06ch,065h,072h,061h,020h,074h,069h,065h,06eh,065h,020h,075h,06eh,020h,065h,073h,063h,061h,06ch,06fh,06eh,020h,06dh,065h,06eh,06fh,073h,02eh	; 577f  Ahora la escalera tiene un escalon menos.
	defb 000h	; 57a8

; ----------------------------------------------------------------------
; DATOS mensaje_47: Mensaje 47: si cabllero te quieres armar las armas tendras
;   que velar en una posada de este lugar desde la cual la Luna veras
;   0x57a9..0x581d  (116 bytes)
DATA_mensaje_47:
	defb 02fh,070h,000h	; 57a9
	defb 073h,069h,020h,063h,061h,062h,06ch,06ch,065h,072h,06fh,020h,074h,065h,020h,071h,075h,069h,065h,072h,065h,073h,020h,061h,072h,06dh,061h,072h,020h,06ch,061h,073h,020h,061h,072h,06dh,061h,073h,020h,074h,065h,06eh,064h,072h,061h,073h,020h,071h,075h,065h,020h,076h,065h,06ch,061h,072h,020h,065h,06eh,020h,075h,06eh,061h,020h,070h,06fh,073h,061h,064h,061h,020h,064h,065h,020h,065h,073h,074h,065h,020h,06ch,075h,067h,061h,072h,020h,064h,065h,073h,064h,065h,020h,06ch,061h,020h,063h,075h,061h,06ch,020h,06ch,061h,020h,04ch,075h,06eh,061h,020h,076h,065h,072h,061h,073h	; 57ac  si cabllero te quieres armar las armas tendras que velar en una posada de este lugar desde la cual la Luna veras
	defb 000h	; 581c

; ----------------------------------------------------------------------
; DATOS mensaje_48: Mensaje 48: Son de diferentes medidas.
;   0x581d..0x583b  (30 bytes)
DATA_mensaje_48:
	defb 030h,01ah,000h	; 581d
	defb 053h,06fh,06eh,020h,064h,065h,020h,064h,069h,066h,065h,072h,065h,06eh,074h,065h,073h,020h,06dh,065h,064h,069h,064h,061h,073h,02eh	; 5820  Son de diferentes medidas.
	defb 000h	; 583a

; ----------------------------------------------------------------------
; DATOS mensaje_49: Mensaje 49: Oscuras y solitarias.
;   0x583b..0x5854  (25 bytes)
DATA_mensaje_49:
	defb 031h,015h,000h	; 583b
	defb 04fh,073h,063h,075h,072h,061h,073h,020h,079h,020h,073h,06fh,06ch,069h,074h,061h,072h,069h,061h,073h,02eh	; 583e  Oscuras y solitarias.
	defb 000h	; 5853

; ----------------------------------------------------------------------
; DATOS mensaje_50: Mensaje 50: Son las paredes de las casas.
;   0x5854..0x5875  (33 bytes)
DATA_mensaje_50:
	defb 032h,01dh,000h	; 5854
	defb 053h,06fh,06eh,020h,06ch,061h,073h,020h,070h,061h,072h,065h,064h,065h,073h,020h,064h,065h,020h,06ch,061h,073h,020h,063h,061h,073h,061h,073h,02eh	; 5857  Son las paredes de las casas.
	defb 000h	; 5874

; ----------------------------------------------------------------------
; DATOS mensaje_51: Mensaje 51: Es de tierra.
;   0x5875..0x5886  (17 bytes)
DATA_mensaje_51:
	defb 033h,00dh,000h	; 5875
	defb 045h,073h,020h,064h,065h,020h,074h,069h,065h,072h,072h,061h,02eh	; 5878  Es de tierra.
	defb 000h	; 5885

; ----------------------------------------------------------------------
; DATOS mensaje_52: Mensaje 52: No eres un fantasma.
;   0x5886..0x589e  (24 bytes)
DATA_mensaje_52:
	defb 034h,014h,000h	; 5886
	defb 04eh,06fh,020h,065h,072h,065h,073h,020h,075h,06eh,020h,066h,061h,06eh,074h,061h,073h,06dh,061h,02eh	; 5889  No eres un fantasma.
	defb 000h	; 589d

; ----------------------------------------------------------------------
; DATOS mensaje_53: Mensaje 53: Subes a la piedra.
;   0x589e..0x58b4  (22 bytes)
DATA_mensaje_53:
	defb 035h,012h,000h	; 589e
	defb 053h,075h,062h,065h,073h,020h,061h,020h,06ch,061h,020h,070h,069h,065h,064h,072h,061h,02eh	; 58a1  Subes a la piedra.
	defb 000h	; 58b3

; ----------------------------------------------------------------------
; DATOS mensaje_54: Mensaje 54: Ya estas subido.
;   0x58b4..0x58c8  (20 bytes)
DATA_mensaje_54:
	defb 036h,010h,000h	; 58b4
	defb 059h,061h,020h,065h,073h,074h,061h,073h,020h,073h,075h,062h,069h,064h,06fh,02eh	; 58b7  Ya estas subido.
	defb 000h	; 58c7

; ----------------------------------------------------------------------
; DATOS mensaje_55: Mensaje 55: No esta aqui.
;   0x58c8..0x58d9  (17 bytes)
DATA_mensaje_55:
	defb 037h,00dh,000h	; 58c8
	defb 04eh,06fh,020h,065h,073h,074h,061h,020h,061h,071h,075h,069h,02eh	; 58cb  No esta aqui.
	defb 000h	; 58d8

; ----------------------------------------------------------------------
; DATOS mensaje_56: Mensaje 56: Es demasiado alto.
;   0x58d9..0x58ef  (22 bytes)
DATA_mensaje_56:
	defb 038h,012h,000h	; 58d9
	defb 045h,073h,020h,064h,065h,06dh,061h,073h,069h,061h,064h,06fh,020h,061h,06ch,074h,06fh,02eh	; 58dc  Es demasiado alto.
	defb 000h	; 58ee

; ----------------------------------------------------------------------
; DATOS mensaje_57: Mensaje 57: Son muy altos.
;   0x58ef..0x5901  (18 bytes)
DATA_mensaje_57:
	defb 039h,00eh,000h	; 58ef
	defb 053h,06fh,06eh,020h,06dh,075h,079h,020h,061h,06ch,074h,06fh,073h,02eh	; 58f2  Son muy altos.
	defb 000h	; 5900

; ----------------------------------------------------------------------
; DATOS mensaje_58: Mensaje 58: Empiezas a escalarlo pero cuando estas
;   llegando a la cima das un paso en falso y te caes.
;   0x5901..0x595e  (93 bytes)
DATA_mensaje_58:
	defb 03ah,059h,000h	; 5901
	defb 045h,06dh,070h,069h,065h,07ah,061h,073h,020h,061h,020h,065h,073h,063h,061h,06ch,061h,072h,06ch,06fh,020h,070h,065h,072h,06fh,020h,063h,075h,061h,06eh,064h,06fh,020h,065h,073h,074h,061h,073h,020h,06ch,06ch,065h,067h,061h,06eh,064h,06fh,020h,061h,020h,06ch,061h,020h,063h,069h,06dh,061h,020h,064h,061h,073h,020h,075h,06eh,020h,070h,061h,073h,06fh,020h,065h,06eh,020h,066h,061h,06ch,073h,06fh,020h,079h,020h,074h,065h,020h,063h,061h,065h,073h,02eh	; 5904  Empiezas a escalarlo pero cuando estas llegando a la cima das un paso en falso y te caes.
	defb 000h	; 595d

; ----------------------------------------------------------------------
; DATOS mensaje_59: Mensaje 59: Minima vegetacion.
;   0x595e..0x5974  (22 bytes)
DATA_mensaje_59:
	defb 03bh,012h,000h	; 595e
	defb 04dh,069h,06eh,069h,06dh,061h,020h,076h,065h,067h,065h,074h,061h,063h,069h,06fh,06eh,02eh	; 5961  Minima vegetacion.
	defb 000h	; 5973

; ----------------------------------------------------------------------
; DATOS mensaje_60: Mensaje 60: Cuatro cardos y para de contar.
;   0x5974..0x5997  (35 bytes)
DATA_mensaje_60:
	defb 03ch,01fh,000h	; 5974
	defb 043h,075h,061h,074h,072h,06fh,020h,063h,061h,072h,064h,06fh,073h,020h,079h,020h,070h,061h,072h,061h,020h,064h,065h,020h,063h,06fh,06eh,074h,061h,072h,02eh	; 5977  Cuatro cardos y para de contar.
	defb 000h	; 5996

; ----------------------------------------------------------------------
; DATOS mensaje_61: Mensaje 61: Lo intentas coger pero te pichas.
;   0x5997..0x59bc  (37 bytes)
DATA_mensaje_61:
	defb 03dh,021h,000h	; 5997
	defb 04ch,06fh,020h,069h,06eh,074h,065h,06eh,074h,061h,073h,020h,063h,06fh,067h,065h,072h,020h,070h,065h,072h,06fh,020h,074h,065h,020h,070h,069h,063h,068h,061h,073h,02eh	; 599a  Lo intentas coger pero te pichas.
	defb 000h	; 59bb

; ----------------------------------------------------------------------
; DATOS mensaje_62: Mensaje 62: Te caes al acantilado.
;   0x59bc..0x59d6  (26 bytes)
DATA_mensaje_62:
	defb 03eh,016h,000h	; 59bc
	defb 054h,065h,020h,063h,061h,065h,073h,020h,061h,06ch,020h,061h,063h,061h,06eh,074h,069h,06ch,061h,064h,06fh,02eh	; 59bf  Te caes al acantilado.
	defb 000h	; 59d5

; ----------------------------------------------------------------------
; DATOS mensaje_63: Mensaje 63: .
;   0x59d6..0x59db  (5 bytes)
DATA_mensaje_63:
	defb 03fh,001h,000h	; 59d6
	defb 02eh	; 59d9
	defb 000h	; 59da

; ----------------------------------------------------------------------
; DATOS mensaje_64: Mensaje 64: Dejas el tablon y este cae justo entre un lado
;   y otro del acantilado haciendote de puente.
;   0x59db..0x5a39  (94 bytes)
DATA_mensaje_64:
	defb 040h,05ah,000h	; 59db
	defb 044h,065h,06ah,061h,073h,020h,065h,06ch,020h,074h,061h,062h,06ch,06fh,06eh,020h,079h,020h,065h,073h,074h,065h,020h,063h,061h,065h,020h,06ah,075h,073h,074h,06fh,020h,065h,06eh,074h,072h,065h,020h,075h,06eh,020h,06ch,061h,064h,06fh,020h,079h,020h,06fh,074h,072h,06fh,020h,064h,065h,06ch,020h,061h,063h,061h,06eh,074h,069h,06ch,061h,064h,06fh,020h,068h,061h,063h,069h,065h,06eh,064h,06fh,074h,065h,020h,064h,065h,020h,070h,075h,065h,06eh,074h,065h,02eh	; 59de  Dejas el tablon y este cae justo entre un lado y otro del acantilado haciendote de puente.
	defb 000h	; 5a38

; ----------------------------------------------------------------------
; DATOS mensaje_65: Mensaje 65: Es demasiado ancho.
;   0x5a39..0x5a50  (23 bytes)
DATA_mensaje_65:
	defb 041h,013h,000h	; 5a39
	defb 045h,073h,020h,064h,065h,06dh,061h,073h,069h,061h,064h,06fh,020h,061h,06eh,063h,068h,06fh,02eh	; 5a3c  Es demasiado ancho.
	defb 000h	; 5a4f

; ----------------------------------------------------------------------
; DATOS mensaje_66: Mensaje 66: Mide unos 2'5 metros de ancho.
;   0x5a50..0x5a72  (34 bytes)
DATA_mensaje_66:
	defb 042h,01eh,000h	; 5a50
	defb 04dh,069h,064h,065h,020h,075h,06eh,06fh,073h,020h,032h,027h,035h,020h,06dh,065h,074h,072h,06fh,073h,020h,064h,065h,020h,061h,06eh,063h,068h,06fh,02eh	; 5a53  Mide unos 2'5 metros de ancho.
	defb 000h	; 5a71

; ----------------------------------------------------------------------
; DATOS mensaje_67: Mensaje 67: Una de sus velas esta suelta.
;   0x5a72..0x5a93  (33 bytes)
DATA_mensaje_67:
	defb 043h,01dh,000h	; 5a72
	defb 055h,06eh,061h,020h,064h,065h,020h,073h,075h,073h,020h,076h,065h,06ch,061h,073h,020h,065h,073h,074h,061h,020h,073h,075h,065h,06ch,074h,061h,02eh	; 5a75  Una de sus velas esta suelta.
	defb 000h	; 5a92

; ----------------------------------------------------------------------
; DATOS mensaje_68: Mensaje 68: El posadero abre la puerta y entras.
;   0x5a93..0x5abb  (40 bytes)
DATA_mensaje_68:
	defb 044h,024h,000h	; 5a93
	defb 045h,06ch,020h,070h,06fh,073h,061h,064h,065h,072h,06fh,020h,061h,062h,072h,065h,020h,06ch,061h,020h,070h,075h,065h,072h,074h,061h,020h,079h,020h,065h,06eh,074h,072h,061h,073h,02eh	; 5a96  El posadero abre la puerta y entras.
	defb 000h	; 5aba

; ----------------------------------------------------------------------
; DATOS mensaje_69: Mensaje 69: Esta cerrada con llave.
;   0x5abb..0x5ad6  (27 bytes)
DATA_mensaje_69:
	defb 045h,017h,000h	; 5abb
	defb 045h,073h,074h,061h,020h,063h,065h,072h,072h,061h,064h,061h,020h,063h,06fh,06eh,020h,06ch,06ch,061h,076h,065h,02eh	; 5abe  Esta cerrada con llave.
	defb 000h	; 5ad5

; ----------------------------------------------------------------------
; DATOS mensaje_70: Mensaje 70: Has llenado la botella.
;   0x5ad6..0x5af1  (27 bytes)
DATA_mensaje_70:
	defb 046h,017h,000h	; 5ad6
	defb 048h,061h,073h,020h,06ch,06ch,065h,06eh,061h,064h,06fh,020h,06ch,061h,020h,062h,06fh,074h,065h,06ch,06ch,061h,02eh	; 5ad9  Has llenado la botella.
	defb 000h	; 5af0

; ----------------------------------------------------------------------
; DATOS mensaje_71: Mensaje 71: Son de vino.
;   0x5af1..0x5b01  (16 bytes)
DATA_mensaje_71:
	defb 047h,00ch,000h	; 5af1
	defb 053h,06fh,06eh,020h,064h,065h,020h,076h,069h,06eh,06fh,02eh	; 5af4  Son de vino.
	defb 000h	; 5b00

; ----------------------------------------------------------------------
; DATOS mensaje_72: Mensaje 72: Rioja de antigua cosecha.
;   0x5b01..0x5b1e  (29 bytes)
DATA_mensaje_72:
	defb 048h,019h,000h	; 5b01
	defb 052h,069h,06fh,06ah,061h,020h,064h,065h,020h,061h,06eh,074h,069h,067h,075h,061h,020h,063h,06fh,073h,065h,063h,068h,061h,02eh	; 5b04  Rioja de antigua cosecha.
	defb 000h	; 5b1d

; ----------------------------------------------------------------------
; DATOS mensaje_73: Mensaje 73: Te podrias emborrachar
;   0x5b1e..0x5b38  (26 bytes)
DATA_mensaje_73:
	defb 049h,016h,000h	; 5b1e
	defb 054h,065h,020h,070h,06fh,064h,072h,069h,061h,073h,020h,065h,06dh,062h,06fh,072h,072h,061h,063h,068h,061h,072h	; 5b21  Te podrias emborrachar
	defb 000h	; 5b37

; ----------------------------------------------------------------------
; DATOS mensaje_74: Mensaje 74: El vino se esparce por la habitacion ya que no
;   tienes ningun recipiente.
;   0x5b38..0x5b84  (76 bytes)
DATA_mensaje_74:
	defb 04ah,048h,000h	; 5b38
	defb 045h,06ch,020h,076h,069h,06eh,06fh,020h,073h,065h,020h,065h,073h,070h,061h,072h,063h,065h,020h,070h,06fh,072h,020h,06ch,061h,020h,068h,061h,062h,069h,074h,061h,063h,069h,06fh,06eh,020h,079h,061h,020h,071h,075h,065h,020h,06eh,06fh,020h,074h,069h,065h,06eh,065h,073h,020h,06eh,069h,06eh,067h,075h,06eh,020h,072h,065h,063h,069h,070h,069h,065h,06eh,074h,065h,02eh	; 5b3b  El vino se esparce por la habitacion ya que no tienes ningun recipiente.
	defb 000h	; 5b83

; ----------------------------------------------------------------------
; DATOS mensaje_75: Mensaje 75: Piensa que tu crees que son bandidos.
;   0x5b84..0x5bad  (41 bytes)
DATA_mensaje_75:
	defb 04bh,025h,000h	; 5b84
	defb 050h,069h,065h,06eh,073h,061h,020h,071h,075h,065h,020h,074h,075h,020h,063h,072h,065h,065h,073h,020h,071h,075h,065h,020h,073h,06fh,06eh,020h,062h,061h,06eh,064h,069h,064h,06fh,073h,02eh	; 5b87  Piensa que tu crees que son bandidos.
	defb 000h	; 5bac

; ----------------------------------------------------------------------
; DATOS mensaje_76: Mensaje 76: Es demasiado alto.
;   0x5bad..0x5bc3  (22 bytes)
DATA_mensaje_76:
	defb 04ch,012h,000h	; 5bad
	defb 045h,073h,020h,064h,065h,06dh,061h,073h,069h,061h,064h,06fh,020h,061h,06ch,074h,06fh,02eh	; 5bb0  Es demasiado alto.
	defb 000h	; 5bc2

; ----------------------------------------------------------------------
; DATOS mensaje_77: Mensaje 77: Puedes ver una amanita phalloides.
;   0x5bc3..0x5be9  (38 bytes)
DATA_mensaje_77:
	defb 04dh,022h,000h	; 5bc3
	defb 050h,075h,065h,064h,065h,073h,020h,076h,065h,072h,020h,075h,06eh,061h,020h,061h,06dh,061h,06eh,069h,074h,061h,020h,070h,068h,061h,06ch,06ch,06fh,069h,064h,065h,073h,02eh	; 5bc6  Puedes ver una amanita phalloides.
	defb 000h	; 5be8

; ----------------------------------------------------------------------
; DATOS mensaje_78: Mensaje 78: Ya esta arrancada.
;   0x5be9..0x5bff  (22 bytes)
DATA_mensaje_78:
	defb 04eh,012h,000h	; 5be9
	defb 059h,061h,020h,065h,073h,074h,061h,020h,061h,072h,072h,061h,06eh,063h,061h,064h,061h,02eh	; 5bec  Ya esta arrancada.
	defb 000h	; 5bfe

; ----------------------------------------------------------------------
; DATOS mensaje_79: Mensaje 79: Puedes ver un niscalo.
;   0x5bff..0x5c19  (26 bytes)
DATA_mensaje_79:
	defb 04fh,016h,000h	; 5bff
	defb 050h,075h,065h,064h,065h,073h,020h,076h,065h,072h,020h,075h,06eh,020h,06eh,069h,073h,063h,061h,06ch,06fh,02eh	; 5c02  Puedes ver un niscalo.
	defb 000h	; 5c18

; ----------------------------------------------------------------------
; DATOS mensaje_80: Mensaje 80: Cae una manzana.
;   0x5c19..0x5c2d  (20 bytes)
DATA_mensaje_80:
	defb 050h,010h,000h	; 5c19
	defb 043h,061h,065h,020h,075h,06eh,061h,020h,06dh,061h,06eh,07ah,061h,06eh,061h,02eh	; 5c1c  Cae una manzana.
	defb 000h	; 5c2c

; ----------------------------------------------------------------------
; DATOS mensaje_81: Mensaje 81: Tiene manzanas.
;   0x5c2d..0x5c40  (19 bytes)
DATA_mensaje_81:
	defb 051h,00fh,000h	; 5c2d
	defb 054h,069h,065h,06eh,065h,020h,06dh,061h,06eh,07ah,061h,06eh,061h,073h,02eh	; 5c30  Tiene manzanas.
	defb 000h	; 5c3f

; ----------------------------------------------------------------------
; DATOS mensaje_82: Mensaje 82: Ya no cae nada mas.
;   0x5c40..0x5c57  (23 bytes)
DATA_mensaje_82:
	defb 052h,013h,000h	; 5c40
	defb 059h,061h,020h,06eh,06fh,020h,063h,061h,065h,020h,06eh,061h,064h,061h,020h,06dh,061h,073h,02eh	; 5c43  Ya no cae nada mas.
	defb 000h	; 5c56

; ----------------------------------------------------------------------
; DATOS mensaje_83: Mensaje 83: Has acabado la primera parte. La frase clave
;   es:"EL BALSAMO DE FIERABRAS".
;   0x5c57..0x5ca5  (78 bytes)
DATA_mensaje_83:
	defb 053h,04ah,000h	; 5c57
	defb 048h,061h,073h,020h,061h,063h,061h,062h,061h,064h,06fh,020h,06ch,061h,020h,070h,072h,069h,06dh,065h,072h,061h,020h,070h,061h,072h,074h,065h,02eh,020h,04ch,061h,020h,066h,072h,061h,073h,065h,020h,063h,06ch,061h,076h,065h,020h,065h,073h,03ah,022h,045h,04ch,020h,042h,041h,04ch,053h,041h,04dh,04fh,020h,044h,045h,020h,046h,049h,045h,052h,041h,042h,052h,041h,053h,022h,02eh	; 5c5a  Has acabado la primera parte. La frase clave es:"EL BALSAMO DE FIERABRAS".
	defb 000h	; 5ca4

; ----------------------------------------------------------------------
; DATOS mensaje_84: Mensaje 84: Las ovejas se apartan.
;   0x5ca5..0x5cbf  (26 bytes)
DATA_mensaje_84:
	defb 054h,016h,000h	; 5ca5
	defb 04ch,061h,073h,020h,06fh,076h,065h,06ah,061h,073h,020h,073h,065h,020h,061h,070h,061h,072h,074h,061h,06eh,02eh	; 5ca8  Las ovejas se apartan.
	defb 000h	; 5cbe

; ----------------------------------------------------------------------
; DATOS mensaje_85: Mensaje 85: El pastor se enfada y te apalea.
;   0x5cbf..0x5ce3  (36 bytes)
DATA_mensaje_85:
	defb 055h,020h,000h	; 5cbf
	defb 045h,06ch,020h,070h,061h,073h,074h,06fh,072h,020h,073h,065h,020h,065h,06eh,066h,061h,064h,061h,020h,079h,020h,074h,065h,020h,061h,070h,061h,06ch,065h,061h,02eh	; 5cc2  El pastor se enfada y te apalea.
	defb 000h	; 5ce2

; ----------------------------------------------------------------------
; DATOS mensaje_86: Mensaje 86: Tu piensas que es un ejercito.
;   0x5ce3..0x5d05  (34 bytes)
DATA_mensaje_86:
	defb 056h,01eh,000h	; 5ce3
	defb 054h,075h,020h,070h,069h,065h,06eh,073h,061h,073h,020h,071h,075h,065h,020h,065h,073h,020h,075h,06eh,020h,065h,06ah,065h,072h,063h,069h,074h,06fh,02eh	; 5ce6  Tu piensas que es un ejercito.
	defb 000h	; 5d04

; ----------------------------------------------------------------------
; DATOS mensaje_87: Mensaje 87: Ahora solo te queda venir con un objeto que
;   puedas necesitar mas adelante.
;   0x5d05..0x5d53  (78 bytes)
DATA_mensaje_87:
	defb 057h,04ah,000h	; 5d05
	defb 041h,068h,06fh,072h,061h,020h,073h,06fh,06ch,06fh,020h,074h,065h,020h,071h,075h,065h,064h,061h,020h,076h,065h,06eh,069h,072h,020h,063h,06fh,06eh,020h,075h,06eh,020h,06fh,062h,06ah,065h,074h,06fh,020h,071h,075h,065h,020h,070h,075h,065h,064h,061h,073h,020h,06eh,065h,063h,065h,073h,069h,074h,061h,072h,020h,06dh,061h,073h,020h,061h,064h,065h,06ch,061h,06eh,074h,065h,02eh	; 5d08  Ahora solo te queda venir con un objeto que puedas necesitar mas adelante.
	defb 000h	; 5d52

; ----------------------------------------------------------------------
; DATOS mensaje_88: Mensaje 88: Pura lana virgen.
;   0x5d53..0x5d68  (21 bytes)
DATA_mensaje_88:
	defb 058h,011h,000h	; 5d53
	defb 050h,075h,072h,061h,020h,06ch,061h,06eh,061h,020h,076h,069h,072h,067h,065h,06eh,02eh	; 5d56  Pura lana virgen.
	defb 000h	; 5d67

; ----------------------------------------------------------------------
; DATOS mensaje_89: Mensaje 89: Tiene la cerradura estropeada.
;   0x5d68..0x5d8a  (34 bytes)
DATA_mensaje_89:
	defb 059h,01eh,000h	; 5d68
	defb 054h,069h,065h,06eh,065h,020h,06ch,061h,020h,063h,065h,072h,072h,061h,064h,075h,072h,061h,020h,065h,073h,074h,072h,06fh,070h,065h,061h,064h,061h,02eh	; 5d6b  Tiene la cerradura estropeada.
	defb 000h	; 5d89

; ----------------------------------------------------------------------
; DATOS mensaje_90: Mensaje 90: Quizas se arregle de un buen golpe.
;   0x5d8a..0x5db1  (39 bytes)
DATA_mensaje_90:
	defb 05ah,023h,000h	; 5d8a
	defb 051h,075h,069h,07ah,061h,073h,020h,073h,065h,020h,061h,072h,072h,065h,067h,06ch,065h,020h,064h,065h,020h,075h,06eh,020h,062h,075h,065h,06eh,020h,067h,06fh,06ch,070h,065h,02eh	; 5d8d  Quizas se arregle de un buen golpe.
	defb 000h	; 5db0

; ----------------------------------------------------------------------
; DATOS mensaje_91: Mensaje 91: Ya eres todo un caballero.
;   0x5db1..0x5dcf  (30 bytes)
DATA_mensaje_91:
	defb 05bh,01ah,000h	; 5db1
	defb 059h,061h,020h,065h,072h,065h,073h,020h,074h,06fh,064h,06fh,020h,075h,06eh,020h,063h,061h,062h,061h,06ch,06ch,065h,072h,06fh,02eh	; 5db4  Ya eres todo un caballero.
	defb 000h	; 5dce

; ----------------------------------------------------------------------
; DATOS mensaje_92: Mensaje 92: Ya lo has hecho antes.
;   0x5dcf..0x5de9  (26 bytes)
DATA_mensaje_92:
	defb 05ch,016h,000h	; 5dcf
	defb 059h,061h,020h,06ch,06fh,020h,068h,061h,073h,020h,068h,065h,063h,068h,06fh,020h,061h,06eh,074h,065h,073h,02eh	; 5dd2  Ya lo has hecho antes.
	defb 000h	; 5de8

; ----------------------------------------------------------------------
; DATOS mensaje_93: Mensaje 93: Intentas velar las armas pero te entra un gran
;   cansancio y te quedas dormido.
;   0x5de9..0x5e3a  (81 bytes)
DATA_mensaje_93:
	defb 05dh,04dh,000h	; 5de9
	defb 049h,06eh,074h,065h,06eh,074h,061h,073h,020h,076h,065h,06ch,061h,072h,020h,06ch,061h,073h,020h,061h,072h,06dh,061h,073h,020h,070h,065h,072h,06fh,020h,074h,065h,020h,065h,06eh,074h,072h,061h,020h,075h,06eh,020h,067h,072h,061h,06eh,020h,063h,061h,06eh,073h,061h,06eh,063h,069h,06fh,020h,079h,020h,074h,065h,020h,071h,075h,065h,064h,061h,073h,020h,064h,06fh,072h,06dh,069h,064h,06fh,02eh	; 5dec  Intentas velar las armas pero te entra un gran cansancio y te quedas dormido.
	defb 000h	; 5e39

; ----------------------------------------------------------------------
; DATOS mensaje_94: Mensaje 94: Un buen caballero no se puede quedar dormido.
;   0x5e3a..0x5e6b  (49 bytes)
DATA_mensaje_94:
	defb 05eh,02dh,000h	; 5e3a
	defb 055h,06eh,020h,062h,075h,065h,06eh,020h,063h,061h,062h,061h,06ch,06ch,065h,072h,06fh,020h,06eh,06fh,020h,073h,065h,020h,070h,075h,065h,064h,065h,020h,071h,075h,065h,064h,061h,072h,020h,064h,06fh,072h,06dh,069h,064h,06fh,02eh	; 5e3d  Un buen caballero no se puede quedar dormido.
	defb 000h	; 5e6a

; ----------------------------------------------------------------------
; DATOS mensaje_95: Mensaje 95: No tengo armas para velar.
;   0x5e6b..0x5e89  (30 bytes)
DATA_mensaje_95:
	defb 05fh,01ah,000h	; 5e6b
	defb 04eh,06fh,020h,074h,065h,06eh,067h,06fh,020h,061h,072h,06dh,061h,073h,020h,070h,061h,072h,061h,020h,076h,065h,06ch,061h,072h,02eh	; 5e6e  No tengo armas para velar.
	defb 000h	; 5e88

; ----------------------------------------------------------------------
; DATOS mensaje_96: Mensaje 96: Ves un bonito paisaje.
;   0x5e89..0x5ea3  (26 bytes)
DATA_mensaje_96:
	defb 060h,016h,000h	; 5e89
	defb 056h,065h,073h,020h,075h,06eh,020h,062h,06fh,06eh,069h,074h,06fh,020h,070h,061h,069h,073h,061h,06ah,065h,02eh	; 5e8c  Ves un bonito paisaje.
	defb 000h	; 5ea2

; ----------------------------------------------------------------------
; DATOS mensaje_97: Mensaje 97: Es la puerta de tu casa.
;   0x5ea3..0x5ebf  (28 bytes)
DATA_mensaje_97:
	defb 061h,018h,000h	; 5ea3
	defb 045h,073h,020h,06ch,061h,020h,070h,075h,065h,072h,074h,061h,020h,064h,065h,020h,074h,075h,020h,063h,061h,073h,061h,02eh	; 5ea6  Es la puerta de tu casa.
	defb 000h	; 5ebe

; ----------------------------------------------------------------------
; DATOS mensaje_98: Mensaje 98: Es el limite del pueblo.
;   0x5ebf..0x5edb  (28 bytes)
DATA_mensaje_98:
	defb 062h,018h,000h	; 5ebf
	defb 045h,073h,020h,065h,06ch,020h,06ch,069h,06dh,069h,074h,065h,020h,064h,065h,06ch,020h,070h,075h,065h,062h,06ch,06fh,02eh	; 5ec2  Es el limite del pueblo.
	defb 000h	; 5eda

; ----------------------------------------------------------------------
; DATOS mensaje_99: Mensaje 99: Ves las casas por dentro.
;   0x5edb..0x5ef8  (29 bytes)
DATA_mensaje_99:
	defb 063h,019h,000h	; 5edb
	defb 056h,065h,073h,020h,06ch,061h,073h,020h,063h,061h,073h,061h,073h,020h,070h,06fh,072h,020h,064h,065h,06eh,074h,072h,06fh,02eh	; 5ede  Ves las casas por dentro.
	defb 000h	; 5ef7

; ----------------------------------------------------------------------
; DATOS mensaje_100: Mensaje 100: Las colinas estan muy lejos.
;   0x5ef8..0x5f18  (32 bytes)
DATA_mensaje_100:
	defb 064h,01ch,000h	; 5ef8
	defb 04ch,061h,073h,020h,063h,06fh,06ch,069h,06eh,061h,073h,020h,065h,073h,074h,061h,06eh,020h,06dh,075h,079h,020h,06ch,065h,06ah,06fh,073h,02eh	; 5efb  Las colinas estan muy lejos.
	defb 000h	; 5f17

; ----------------------------------------------------------------------
; DATOS mensaje_101: Mensaje 101: Es un camino de carros.
;   0x5f18..0x5f33  (27 bytes)
DATA_mensaje_101:
	defb 065h,017h,000h	; 5f18
	defb 045h,073h,020h,075h,06eh,020h,063h,061h,06dh,069h,06eh,06fh,020h,064h,065h,020h,063h,061h,072h,072h,06fh,073h,02eh	; 5f1b  Es un camino de carros.
	defb 000h	; 5f32

; ----------------------------------------------------------------------
; DATOS mensaje_102: Mensaje 102: Se trata de pinos.
;   0x5f33..0x5f49  (22 bytes)
DATA_mensaje_102:
	defb 066h,012h,000h	; 5f33
	defb 053h,065h,020h,074h,072h,061h,074h,061h,020h,064h,065h,020h,070h,069h,06eh,06fh,073h,02eh	; 5f36  Se trata de pinos.
	defb 000h	; 5f48

; ----------------------------------------------------------------------
; DATOS mensaje_103: Mensaje 103: Empiezas a subir pero con tan mala suerte
;   que te caes.
;   0x5f49..0x5f83  (58 bytes)
DATA_mensaje_103:
	defb 067h,036h,000h	; 5f49
	defb 045h,06dh,070h,069h,065h,07ah,061h,073h,020h,061h,020h,073h,075h,062h,069h,072h,020h,070h,065h,072h,06fh,020h,063h,06fh,06eh,020h,074h,061h,06eh,020h,06dh,061h,06ch,061h,020h,073h,075h,065h,072h,074h,065h,020h,071h,075h,065h,020h,074h,065h,020h,063h,061h,065h,073h,02eh	; 5f4c  Empiezas a subir pero con tan mala suerte que te caes.
	defb 000h	; 5f82

; ----------------------------------------------------------------------
; DATOS mensaje_104: Mensaje 104: Son de colores.
;   0x5f83..0x5f96  (19 bytes)
DATA_mensaje_104:
	defb 068h,00fh,000h	; 5f83
	defb 053h,06fh,06eh,020h,064h,065h,020h,063h,06fh,06ch,06fh,072h,065h,073h,02eh	; 5f86  Son de colores.
	defb 000h	; 5f95

; ----------------------------------------------------------------------
; DATOS mensaje_105: Mensaje 105: Es una posada.
;   0x5f96..0x5fa8  (18 bytes)
DATA_mensaje_105:
	defb 069h,00eh,000h	; 5f96
	defb 045h,073h,020h,075h,06eh,061h,020h,070h,06fh,073h,061h,064h,061h,02eh	; 5f99  Es una posada.
	defb 000h	; 5fa7

; ----------------------------------------------------------------------
; DATOS mensaje_106: Mensaje 106: Conduce al piso superior.
;   0x5fa8..0x5fc5  (29 bytes)
DATA_mensaje_106:
	defb 06ah,019h,000h	; 5fa8
	defb 043h,06fh,06eh,064h,075h,063h,065h,020h,061h,06ch,020h,070h,069h,073h,06fh,020h,073h,075h,070h,065h,072h,069h,06fh,072h,02eh	; 5fab  Conduce al piso superior.
	defb 000h	; 5fc4

; ----------------------------------------------------------------------
; DATOS mensaje_107: Mensaje 107: Es una seta.
;   0x5fc5..0x5fd5  (16 bytes)
DATA_mensaje_107:
	defb 06bh,00ch,000h	; 5fc5
	defb 045h,073h,020h,075h,06eh,061h,020h,073h,065h,074h,061h,02eh	; 5fc8  Es una seta.
	defb 000h	; 5fd4

; ----------------------------------------------------------------------
; DATOS mensaje_4: Mensaje 4: SANCHO:"busca algun objeto para el balsamo de
;   fierabras"
;   0x5fd5..0x6011  (60 bytes)
DATA_mensaje_4:
	defb 004h,038h,000h	; 5fd5
	defb 053h,041h,04eh,043h,048h,04fh,03ah,022h,062h,075h,073h,063h,061h,020h,061h,06ch,067h,075h,06eh,020h,06fh,062h,06ah,065h,074h,06fh,020h,070h,061h,072h,061h,020h,065h,06ch,020h,062h,061h,06ch,073h,061h,06dh,06fh,020h,064h,065h,020h,066h,069h,065h,072h,061h,062h,072h,061h,073h,022h	; 5fd8  SANCHO:"busca algun objeto para el balsamo de fierabras"
	defb 000h	; 6010

; ----------------------------------------------------------------------
; DATOS mensaje_108: Mensaje 108: Es roja.
;   0x6011..0x601d  (12 bytes)
DATA_mensaje_108:
	defb 06ch,008h,000h	; 6011
	defb 045h,073h,020h,072h,06fh,06ah,061h,02eh	; 6014  Es roja.
	defb 000h	; 601c

; ----------------------------------------------------------------------
; DATOS mensaje_109: Mensaje 109: Esta seco.
;   0x601d..0x602b  (14 bytes)
DATA_mensaje_109:
	defb 06dh,00ah,000h	; 601d
	defb 045h,073h,074h,061h,020h,073h,065h,063h,06fh,02eh	; 6020  Esta seco.
	defb 000h	; 602a

; ----------------------------------------------------------------------
; DATOS mensaje_110: Mensaje 110: Es de hierro.
;   0x602b..0x603c  (17 bytes)
DATA_mensaje_110:
	defb 06eh,00dh,000h	; 602b
	defb 045h,073h,020h,064h,065h,020h,068h,069h,065h,072h,072h,06fh,02eh	; 602e  Es de hierro.
	defb 000h	; 603b

; ----------------------------------------------------------------------
; DATOS mensaje_111: Mensaje 111: Quiquiriqui.
;   0x603c..0x604c  (16 bytes)
DATA_mensaje_111:
	defb 06fh,00ch,000h	; 603c
	defb 051h,075h,069h,071h,075h,069h,072h,069h,071h,075h,069h,02eh	; 603f  Quiquiriqui.
	defb 000h	; 604b

; ----------------------------------------------------------------------
; DATOS mensaje_112: Mensaje 112: Es calcita.
;   0x604c..0x605b  (15 bytes)
DATA_mensaje_112:
	defb 070h,00bh,000h	; 604c
	defb 045h,073h,020h,063h,061h,06ch,063h,069h,074h,061h,02eh	; 604f  Es calcita.
	defb 000h	; 605a

; ----------------------------------------------------------------------
; DATOS mensaje_113: Mensaje 113: Esta vacia.
;   0x605b..0x606a  (15 bytes)
DATA_mensaje_113:
	defb 071h,00bh,000h	; 605b
	defb 045h,073h,074h,061h,020h,076h,061h,063h,069h,061h,02eh	; 605e  Esta vacia.
	defb 000h	; 6069

; ----------------------------------------------------------------------
; DATOS mensaje_114: Mensaje 114: Esta llena de vino.
;   0x606a..0x6081  (23 bytes)
DATA_mensaje_114:
	defb 072h,013h,000h	; 606a
	defb 045h,073h,074h,061h,020h,06ch,06ch,065h,06eh,061h,020h,064h,065h,020h,076h,069h,06eh,06fh,02eh	; 606d  Esta llena de vino.
	defb 000h	; 6080

; ----------------------------------------------------------------------
; DATOS mensaje_115: Mensaje 115: La hoja esta afilada.
;   0x6081..0x609a  (25 bytes)
DATA_mensaje_115:
	defb 073h,015h,000h	; 6081
	defb 04ch,061h,020h,068h,06fh,06ah,061h,020h,065h,073h,074h,061h,020h,061h,066h,069h,06ch,061h,064h,061h,02eh	; 6084  La hoja esta afilada.
	defb 000h	; 6099

; ----------------------------------------------------------------------
; DATOS mensaje_116: Mensaje 116: Esto pruebalo en otra aventura.
;   0x609a..0x60bd  (35 bytes)
DATA_mensaje_116:
	defb 074h,01fh,000h	; 609a
	defb 045h,073h,074h,06fh,020h,070h,072h,075h,065h,062h,061h,06ch,06fh,020h,065h,06eh,020h,06fh,074h,072h,061h,020h,061h,076h,065h,06eh,074h,075h,072h,061h,02eh	; 609d  Esto pruebalo en otra aventura.
	defb 000h	; 60bc

; ----------------------------------------------------------------------
; DATOS mensaje_117: Mensaje 117: Esta plantada.
;   0x60bd..0x60cf  (18 bytes)
DATA_mensaje_117:
	defb 075h,00eh,000h	; 60bd
	defb 045h,073h,074h,061h,020h,070h,06ch,061h,06eh,074h,061h,064h,061h,02eh	; 60c0  Esta plantada.
	defb 000h	; 60ce

; ----------------------------------------------------------------------
; DATOS mensaje_118: Mensaje 118: Cuelga de un arbol.
;   0x60cf..0x60e6  (23 bytes)
DATA_mensaje_118:
	defb 076h,013h,000h	; 60cf
	defb 043h,075h,065h,06ch,067h,061h,020h,064h,065h,020h,075h,06eh,020h,061h,072h,062h,06fh,06ch,02eh	; 60d2  Cuelga de un arbol.
	defb 000h	; 60e5

; ----------------------------------------------------------------------
; DATOS mensaje_119: Mensaje 119: Caen muchas manzanas y una te da en la
;   cabeza. No querias caldo pues toma dos tazas.
;   0x60e6..0x613e  (88 bytes)
DATA_mensaje_119:
	defb 077h,054h,000h	; 60e6
	defb 043h,061h,065h,06eh,020h,06dh,075h,063h,068h,061h,073h,020h,06dh,061h,06eh,07ah,061h,06eh,061h,073h,020h,079h,020h,075h,06eh,061h,020h,074h,065h,020h,064h,061h,020h,065h,06eh,020h,06ch,061h,020h,063h,061h,062h,065h,07ah,061h,02eh,020h,04eh,06fh,020h,071h,075h,065h,072h,069h,061h,073h,020h,063h,061h,06ch,064h,06fh,020h,070h,075h,065h,073h,020h,074h,06fh,06dh,061h,020h,064h,06fh,073h,020h,074h,061h,07ah,061h,073h,02eh	; 60e9  Caen muchas manzanas y una te da en la cabeza. No querias caldo pues toma dos tazas.
	defb 000h	; 613d

; ----------------------------------------------------------------------
; DATOS mensaje_120: Mensaje 120: Esto lo seras tu.
;   0x613e..0x6153  (21 bytes)
DATA_mensaje_120:
	defb 078h,011h,000h	; 613e
	defb 045h,073h,074h,06fh,020h,06ch,06fh,020h,073h,065h,072h,061h,073h,020h,074h,075h,02eh	; 6141  Esto lo seras tu.
	defb 000h	; 6152

; ----------------------------------------------------------------------
; DATOS mensaje_121: Mensaje 121: Anochece.
;   0x6153..0x6160  (13 bytes)
DATA_mensaje_121:
	defb 079h,009h,000h	; 6153
	defb 041h,06eh,06fh,063h,068h,065h,063h,065h,02eh	; 6156  Anochece.
	defb 000h	; 615f

; ----------------------------------------------------------------------
; DATOS mensaje_122: Mensaje 122: Amanece.
;   0x6160..0x616c  (12 bytes)
DATA_mensaje_122:
	defb 07ah,008h,000h	; 6160
	defb 041h,06dh,061h,06eh,065h,063h,065h,02eh	; 6163  Amanece.
	defb 000h	; 616b

; ----------------------------------------------------------------------
; DATOS mensaje_123: Mensaje 123: Empiezas a estar hambriento.
;   0x616c..0x618c  (32 bytes)
DATA_mensaje_123:
	defb 07bh,01ch,000h	; 616c
	defb 045h,06dh,070h,069h,065h,07ah,061h,073h,020h,061h,020h,065h,073h,074h,061h,072h,020h,068h,061h,06dh,062h,072h,069h,065h,06eh,074h,06fh,02eh	; 616f  Empiezas a estar hambriento.
	defb 000h	; 618b

; ----------------------------------------------------------------------
; DATOS mensaje_124: Mensaje 124: No aguantas mas sin comer.
;   0x618c..0x61aa  (30 bytes)
DATA_mensaje_124:
	defb 07ch,01ah,000h	; 618c
	defb 04eh,06fh,020h,061h,067h,075h,061h,06eh,074h,061h,073h,020h,06dh,061h,073h,020h,073h,069h,06eh,020h,063h,06fh,06dh,065h,072h,02eh	; 618f  No aguantas mas sin comer.
	defb 000h	; 61a9

; ----------------------------------------------------------------------
; DATOS mensaje_125: Mensaje 125: No veo nada en especial.
;   0x61aa..0x61c6  (28 bytes)
DATA_mensaje_125:
	defb 07dh,018h,000h	; 61aa
	defb 04eh,06fh,020h,076h,065h,06fh,020h,06eh,061h,064h,061h,020h,065h,06eh,020h,065h,073h,070h,065h,063h,069h,061h,06ch,02eh	; 61ad  No veo nada en especial.
	defb 000h	; 61c5

; ----------------------------------------------------------------------
; DATOS mensaje_126: Mensaje 126: No puedo luchar sin armas.
;   0x61c6..0x61e4  (30 bytes)
DATA_mensaje_126:
	defb 07eh,01ah,000h	; 61c6
	defb 04eh,06fh,020h,070h,075h,065h,064h,06fh,020h,06ch,075h,063h,068h,061h,072h,020h,073h,069h,06eh,020h,061h,072h,06dh,061h,073h,02eh	; 61c9  No puedo luchar sin armas.
	defb 000h	; 61e3

; ----------------------------------------------------------------------
; DATOS mensaje_127: Mensaje 127: No eres todavia un caballero.
;   0x61e4..0x6205  (33 bytes)
DATA_mensaje_127:
	defb 07fh,01dh,000h	; 61e4
	defb 04eh,06fh,020h,065h,072h,065h,073h,020h,074h,06fh,064h,061h,076h,069h,061h,020h,075h,06eh,020h,063h,061h,062h,061h,06ch,06ch,065h,072h,06fh,02eh	; 61e7  No eres todavia un caballero.
	defb 000h	; 6204

; ----------------------------------------------------------------------
; DATOS mensaje_128: Mensaje 128: No puedo ir en esa direccion.
;   0x6205..0x6226  (33 bytes)
DATA_mensaje_128:
	defb 080h,01dh,000h	; 6205
	defb 04eh,06fh,020h,070h,075h,065h,064h,06fh,020h,069h,072h,020h,065h,06eh,020h,065h,073h,061h,020h,064h,069h,072h,065h,063h,063h,069h,06fh,06eh,02eh	; 6208  No puedo ir en esa direccion.
	defb 000h	; 6225

; ----------------------------------------------------------------------
; DATOS mensaje_129: Mensaje 129: Esquisito.
;   0x6226..0x6234  (14 bytes)
DATA_mensaje_129:
	defb 081h,00ah,000h	; 6226
	defb 045h,073h,071h,075h,069h,073h,069h,074h,06fh,02eh	; 6229  Esquisito.
	defb 000h	; 6233

; ----------------------------------------------------------------------
; DATOS mensaje_207: Mensaje 207: El tiempo pasa...
;   0x6234..0x6249  (21 bytes)
DATA_mensaje_207:
	defb 0cfh,011h,000h	; 6234
	defb 045h,06ch,020h,074h,069h,065h,06dh,070h,06fh,020h,070h,061h,073h,061h,02eh,02eh,02eh	; 6237  El tiempo pasa...
	defb 000h	; 6248

; ----------------------------------------------------------------------
; DATOS mensaje_156: Mensaje 156: No seas impudico.
;   0x6249..0x625e  (21 bytes)
DATA_mensaje_156:
	defb 09ch,011h,000h	; 6249
	defb 04eh,06fh,020h,073h,065h,061h,073h,020h,069h,06dh,070h,075h,064h,069h,063h,06fh,02eh	; 624c  No seas impudico.
	defb 000h	; 625d

; ----------------------------------------------------------------------
; DATOS mensaje_157: Mensaje 157: No seas bruto!
;   0x625e..0x6270  (18 bytes)
DATA_mensaje_157:
	defb 09dh,00eh,000h	; 625e
	defb 04eh,06fh,020h,073h,065h,061h,073h,020h,062h,072h,075h,074h,06fh,021h	; 6261  No seas bruto!
	defb 000h	; 626f

; ----------------------------------------------------------------------
; DATOS fin_mensajes: el final de la lista
;   0x6270..0x6271  (1 bytes)
DATA_fin_mensajes:
	defb 0ffh	; 6270

; ----------------------------------------------------------------------
; DATOS letra: La letra: 60 dibujos de 8 x 8, del espacio (0x20) en adelante,
;   que se copian a la VRAM en 0x1000
;   0x6271..0x644b  (474 bytes)
DATA_letra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 6271  ........
	defb 000h,012h,036h,036h,024h,048h,000h,048h	; 6279  ..66$H.H
	defb 000h,06ch,06ch,024h,048h,000h,000h,000h	; 6281  .ll$H...
	defb 000h,024h,0feh,024h,044h,048h,0feh,048h	; 6289  .$.$DH.H
	defb 000h,008h,03eh,028h,03eh,00ah,03eh,008h	; 6291  ..>(>.>.
	defb 000h,046h,0ach,058h,010h,034h,06ah,0c4h	; 6299  .F.X.4j.
	defb 000h,070h,0d8h,070h,070h,0dah,0ceh,07ch	; 62a1  .p.pp..|
	defb 000h,018h,018h,008h,010h,000h,000h,000h	; 62a9  ........
	defb 000h,00ch,018h,030h,030h,030h,018h,00ch	; 62b1  ...000..
	defb 000h,030h,018h,00ch,00ch,00ch,018h,030h	; 62b9  .0.....0
	defb 000h,000h,06ch,038h,0feh,038h,06ch,000h	; 62c1  ..l8.8l.
	defb 000h,000h,018h,018h,07eh,018h,018h,000h	; 62c9  ....~...
	defb 000h,000h,000h,000h,030h,030h,010h,020h	; 62d1  ....00. 
	defb 000h,000h,000h,000h,07eh,000h,000h,000h	; 62d9  ....~...
	defb 000h,000h,000h,000h,000h,000h,060h,060h	; 62e1  ......``
	defb 000h,002h,006h,00ch,018h,030h,060h,0c0h	; 62e9  .....0`.
	defb 000h,078h,0cch,0d6h,0d6h,0d6h,066h,03ch	; 62f1  .x....f<
	defb 000h,018h,038h,018h,018h,018h,018h,07eh	; 62f9  ..8....~
	defb 000h,07ch,0c6h,00ch,038h,060h,0c6h,0feh	; 6301  .|..8`..
	defb 000h,0feh,00ch,01ch,006h,006h,0cch,078h	; 6309  .......x
	defb 000h,030h,030h,06ch,06ch,0feh,00ch,00ch	; 6311  .00ll...
	defb 000h,0fch,0c0h,0fch,006h,006h,0cch,078h	; 6319  .......x
	defb 000h,03ch,060h,0f0h,0cch,0c6h,0c6h,07ch	; 6321  .<`....|
	defb 000h,0feh,0c6h,00ch,018h,018h,018h,018h	; 6329  ........
	defb 000h,078h,0cch,07ch,0c6h,0c6h,066h,03ch	; 6331  .x.|..f<
	defb 000h,078h,0cch,0c6h,066h,03eh,006h,07ch	; 6339  .x..f>.|
	defb 000h,000h,000h,060h,060h,000h,060h,060h	; 6341  ...``.``
	defb 000h,000h,060h,060h,000h,060h,020h,040h	; 6349  ..``.` @
	defb 000h,00ch,008h,030h,0e0h,030h,008h,00ch	; 6351  ...0.0..
	defb 000h,000h,000h,07eh,000h,07eh,000h,000h	; 6359  ...~.~..
	defb 000h,060h,020h,018h,00eh,018h,020h,060h	; 6361  .` ... `
	defb 000h,07ch,0c6h,00ch,018h,000h,030h,030h	; 6369  .|....00
	defb 000h,07ch,082h,0bah,0a2h,0bah,082h,07ch	; 6371  .|.....|
	defb 000h,01eh,036h,066h,066h,0feh,066h,0e6h	; 6379  ..6ff.f.
	defb 000h,0f8h,06ch,06ch,0feh,066h,066h,0fch	; 6381  ..ll.ff.
	defb 000h,074h,0cch,0c0h,0c0h,0c0h,066h,03ch	; 6389  .t....f<
	defb 000h,0f8h,06ch,066h,066h,066h,066h,0fch	; 6391  ..lffff.
	defb 000h,0fch,06ch,060h,0feh,060h,066h,0feh	; 6399  ..l`.`f.
	defb 000h,0fch,06ch,060h,0feh,060h,060h,0e0h	; 63a1  ..l`.``.
	defb 000h,074h,0cch,0c0h,0deh,0c6h,06eh,03ah	; 63a9  .t....n:
	defb 000h,0e6h,066h,066h,0feh,066h,066h,0e6h	; 63b1  ..ff.ff.
	defb 000h,03ch,018h,018h,018h,018h,018h,03ch	; 63b9  .<.....<
	defb 000h,05eh,066h,006h,006h,006h,0cch,078h	; 63c1  .^f....x
	defb 000h,0e4h,06ch,0f8h,078h,06ch,066h,0e6h	; 63c9  ..l.xlf.
	defb 000h,0e0h,060h,060h,060h,060h,066h,0feh	; 63d1  ..````f.
	defb 000h,0c6h,06eh,07eh,076h,056h,046h,0c6h	; 63d9  ..n~vVF.
	defb 000h,0e6h,076h,076h,06eh,06eh,066h,0e6h	; 63e1  ..vvnnf.
	defb 000h,078h,0cch,0c6h,0c6h,0c6h,066h,03ch	; 63e9  .x....f<
	defb 000h,0f8h,06ch,066h,066h,0fch,060h,0e0h	; 63f1  ..lff.`.
	defb 000h,078h,0cch,0c6h,0d6h,0deh,06eh,03eh	; 63f9  .x....n>
	defb 000h,0f8h,06ch,066h,066h,0fch,06eh,0e6h	; 6401  ..lff.n.
	defb 000h,07ch,0c0h,078h,00ch,006h,0c6h,07ch	; 6409  .|.x...|
	defb 000h,0feh,0d8h,018h,018h,018h,018h,038h	; 6411  .......8
	defb 000h,0e6h,066h,066h,066h,066h,036h,01ch	; 6419  ..ffff6.
	defb 000h,0e6h,066h,066h,066h,066h,06ch,078h	; 6421  ..fffflx
	defb 000h,0c6h,046h,056h,076h,07eh,06eh,0c6h	; 6429  ..FVv~n.
	defb 000h,0e6h,03eh,018h,03ch,066h,066h,0e6h	; 6431  ..>.<ff.
	defb 000h,0e6h,062h,036h,03ch,018h,018h,038h	; 6439  ..b6<..8
	defb 000h,07eh,0c6h,00ch,018h,030h,066h,07eh	; 6441  .~...0f~
	defb 01eh,030h	; 6449

; ----------------------------------------------------------------------
; DATOS nombre_1: Nombre 1: CURRUSCO, PAN
;   0x644b..0x645c  (17 bytes)

; ----------------------------------------------------------------------
; Las palabras que no son verbos: el numero, cuantas hay, el largo, las palabras con una coma detras de cada una y un 0.
; ----------------------------------------------------------------------
DATA_nombre_1:
	defb 001h,002h,00dh	; 644b
	defb 043h,055h,052h,052h,055h,053h,043h,04fh,02ch,050h,041h,04eh,02ch	; 644e  CURRUSCO,PAN,
	defb 000h	; 645b

; ----------------------------------------------------------------------
; DATOS nombre_2: Nombre 2: MANZANA
;   0x645c..0x6468  (12 bytes)
DATA_nombre_2:
	defb 002h,001h,008h	; 645c
	defb 04dh,041h,04eh,05ah,041h,04eh,041h,02ch	; 645f  MANZANA,
	defb 000h	; 6467

; ----------------------------------------------------------------------
; DATOS nombre_3: Nombre 3: GALLINA, POLLO
;   0x6468..0x647a  (18 bytes)
DATA_nombre_3:
	defb 003h,002h,00eh	; 6468
	defb 047h,041h,04ch,04ch,049h,04eh,041h,02ch,050h,04fh,04ch,04ch,04fh,02ch	; 646b  GALLINA,POLLO,
	defb 000h	; 6479

; ----------------------------------------------------------------------
; DATOS nombre_4: Nombre 4: NISCALO
;   0x647a..0x6486  (12 bytes)
DATA_nombre_4:
	defb 004h,001h,008h	; 647a
	defb 04eh,049h,053h,043h,041h,04ch,04fh,02ch	; 647d  NISCALO,
	defb 000h	; 6485

; ----------------------------------------------------------------------
; DATOS nombre_5: Nombre 5: AMANITA, PHALLOIDES, SETAS
;   0x6486..0x64a3  (29 bytes)
DATA_nombre_5:
	defb 005h,003h,019h	; 6486
	defb 041h,04dh,041h,04eh,049h,054h,041h,02ch,050h,048h,041h,04ch,04ch,04fh,049h,044h,045h,053h,02ch,053h,045h,054h,041h,053h,02ch	; 6489  AMANITA,PHALLOIDES,SETAS,
	defb 000h	; 64a2

; ----------------------------------------------------------------------
; DATOS nombre_6: Nombre 6: LIBROS, TOMOS
;   0x64a3..0x64b4  (17 bytes)
DATA_nombre_6:
	defb 006h,002h,00dh	; 64a3
	defb 04ch,049h,042h,052h,04fh,053h,02ch,054h,04fh,04dh,04fh,053h,02ch	; 64a6  LIBROS,TOMOS,
	defb 000h	; 64b3

; ----------------------------------------------------------------------
; DATOS nombre_7: Nombre 7: ARMADURA, TRAJE
;   0x64b4..0x64c7  (19 bytes)
DATA_nombre_7:
	defb 007h,002h,00fh	; 64b4
	defb 041h,052h,04dh,041h,044h,055h,052h,041h,02ch,054h,052h,041h,04ah,045h,02ch	; 64b7  ARMADURA,TRAJE,
	defb 000h	; 64c6

; ----------------------------------------------------------------------
; DATOS nombre_8: Nombre 8: LLAVE
;   0x64c7..0x64d1  (10 bytes)
DATA_nombre_8:
	defb 008h,001h,006h	; 64c7
	defb 04ch,04ch,041h,056h,045h,02ch	; 64ca
	defb 000h	; 64d0

; ----------------------------------------------------------------------
; DATOS nombre_9: Nombre 9: ESCALONES, ESCALO, TABLON
;   0x64d1..0x64ed  (28 bytes)
DATA_nombre_9:
	defb 009h,003h,018h	; 64d1
	defb 045h,053h,043h,041h,04ch,04fh,04eh,045h,053h,02ch,045h,053h,043h,041h,04ch,04fh,02ch,054h,041h,042h,04ch,04fh,04eh,02ch	; 64d4  ESCALONES,ESCALO,TABLON,
	defb 000h	; 64ec

; ----------------------------------------------------------------------
; DATOS nombre_10: Nombre 10: ARMAS, ESPADA
;   0x64ed..0x64fe  (17 bytes)
DATA_nombre_10:
	defb 00ah,002h,00dh	; 64ed
	defb 041h,052h,04dh,041h,053h,02ch,045h,053h,050h,041h,044h,041h,02ch	; 64f0  ARMAS,ESPADA,
	defb 000h	; 64fd

; ----------------------------------------------------------------------
; DATOS nombre_11: Nombre 11: BOTELLA
;   0x64fe..0x650a  (12 bytes)
DATA_nombre_11:
	defb 00bh,001h,008h	; 64fe
	defb 042h,04fh,054h,045h,04ch,04ch,041h,02ch	; 6501  BOTELLA,
	defb 000h	; 6509

; ----------------------------------------------------------------------
; DATOS nombre_12: Nombre 12: VELA
;   0x650a..0x6513  (9 bytes)
DATA_nombre_12:
	defb 00ch,001h,005h	; 650a
	defb 056h,045h,04ch,041h,02ch	; 650d
	defb 000h	; 6512

; ----------------------------------------------------------------------
; DATOS nombre_13: Nombre 13: HERRAMIENTA, MARTILLO, MAZO
;   0x6513..0x6531  (30 bytes)
DATA_nombre_13:
	defb 00dh,003h,01ah	; 6513
	defb 048h,045h,052h,052h,041h,04dh,049h,045h,04eh,054h,041h,02ch,04dh,041h,052h,054h,049h,04ch,04ch,04fh,02ch,04dh,041h,05ah,04fh,02ch	; 6516  HERRAMIENTA,MARTILLO,MAZO,
	defb 000h	; 6530

; ----------------------------------------------------------------------
; DATOS nombre_14: Nombre 14: RASTRILLO
;   0x6531..0x653f  (14 bytes)
DATA_nombre_14:
	defb 00eh,001h,00ah	; 6531
	defb 052h,041h,053h,054h,052h,049h,04ch,04ch,04fh,02ch	; 6534  RASTRILLO,
	defb 000h	; 653e

; ----------------------------------------------------------------------
; DATOS nombre_15: Nombre 15: PEDRUSCO, PIEDRA
;   0x653f..0x6553  (20 bytes)
DATA_nombre_15:
	defb 00fh,002h,010h	; 653f
	defb 050h,045h,044h,052h,055h,053h,043h,04fh,02ch,050h,049h,045h,044h,052h,041h,02ch	; 6542  PEDRUSCO,PIEDRA,
	defb 000h	; 6552

; ----------------------------------------------------------------------
; DATOS nombre_21: Nombre 21: POLVORIENTOS
;   0x6553..0x6564  (17 bytes)
DATA_nombre_21:
	defb 015h,001h,00dh	; 6553
	defb 050h,04fh,04ch,056h,04fh,052h,049h,045h,04eh,054h,04fh,053h,02ch	; 6556  POLVORIENTOS,
	defb 000h	; 6563

; ----------------------------------------------------------------------
; DATOS nombre_22: Nombre 22: BIBLIOTECA
;   0x6564..0x6573  (15 bytes)
DATA_nombre_22:
	defb 016h,001h,00bh	; 6564
	defb 042h,049h,042h,04ch,049h,04fh,054h,045h,043h,041h,02ch	; 6567  BIBLIOTECA,
	defb 000h	; 6572

; ----------------------------------------------------------------------
; DATOS nombre_23: Nombre 23: PORTALON, PUERTA, TIMBRE
;   0x6573..0x658e  (27 bytes)
DATA_nombre_23:
	defb 017h,003h,017h	; 6573
	defb 050h,04fh,052h,054h,041h,04ch,04fh,04eh,02ch,050h,055h,045h,052h,054h,041h,02ch,054h,049h,04dh,042h,052h,045h,02ch	; 6576  PORTALON,PUERTA,TIMBRE,
	defb 000h	; 658d

; ----------------------------------------------------------------------
; DATOS nombre_24: Nombre 24: ESCALERA
;   0x658e..0x659b  (13 bytes)
DATA_nombre_24:
	defb 018h,001h,009h	; 658e
	defb 045h,053h,043h,041h,04ch,045h,052h,041h,02ch	; 6591  ESCALERA,
	defb 000h	; 659a

; ----------------------------------------------------------------------
; DATOS nombre_25: Nombre 25: BOSQUE, CALLES, COCINA, COMEDOR, DORMITORIO,
;   HABITACION, MANCHA, PINAR, RECIBIDOR, ZAGUAN
;   0x659b..0x65f0  (85 bytes)
DATA_nombre_25:
	defb 019h,00ah,051h	; 659b
	defb 042h,04fh,053h,051h,055h,045h,02ch,043h,041h,04ch,04ch,045h,053h,02ch,043h,04fh,043h,049h,04eh,041h,02ch,043h,04fh,04dh,045h,044h,04fh,052h,02ch,044h,04fh,052h,04dh,049h,054h,04fh,052h,049h,04fh,02ch,048h,041h,042h,049h,054h,041h,043h,049h,04fh,04eh,02ch,04dh,041h,04eh,043h,048h,041h,02ch,050h,049h,04eh,041h,052h,02ch,052h,045h,043h,049h,042h,049h,044h,04fh,052h,02ch,05ah,041h,047h,055h,041h,04eh,02ch	; 659e  BOSQUE,CALLES,COCINA,COMEDOR,DORMITORIO,HABITACION,MANCHA,PINAR,RECIBIDOR,ZAGUAN,
	defb 000h	; 65ef

; ----------------------------------------------------------------------
; DATOS nombre_26: Nombre 26: CAMA
;   0x65f0..0x65f9  (9 bytes)
DATA_nombre_26:
	defb 01ah,001h,005h	; 65f0
	defb 043h,041h,04dh,041h,02ch	; 65f3
	defb 000h	; 65f8

; ----------------------------------------------------------------------
; DATOS nombre_28: Nombre 28: CARCOMA
;   0x65f9..0x6605  (12 bytes)
DATA_nombre_28:
	defb 01ch,001h,008h	; 65f9
	defb 043h,041h,052h,043h,04fh,04dh,041h,02ch	; 65fc  CARCOMA,
	defb 000h	; 6604

; ----------------------------------------------------------------------
; DATOS nombre_29: Nombre 29: MESA
;   0x6605..0x660e  (9 bytes)
DATA_nombre_29:
	defb 01dh,001h,005h	; 6605
	defb 04dh,045h,053h,041h,02ch	; 6608
	defb 000h	; 660d

; ----------------------------------------------------------------------
; DATOS nombre_30: Nombre 30: PARED
;   0x660e..0x6618  (10 bytes)
DATA_nombre_30:
	defb 01eh,001h,006h	; 660e
	defb 050h,041h,052h,045h,044h,02ch	; 6611
	defb 000h	; 6617

; ----------------------------------------------------------------------
; DATOS nombre_31: Nombre 31: COMIDAS
;   0x6618..0x6624  (12 bytes)
DATA_nombre_31:
	defb 01fh,001h,008h	; 6618
	defb 043h,04fh,04dh,049h,044h,041h,053h,02ch	; 661b  COMIDAS,
	defb 000h	; 6623

; ----------------------------------------------------------------------
; DATOS nombre_32: Nombre 32: ALACENA, ARMARIO
;   0x6624..0x6638  (20 bytes)
DATA_nombre_32:
	defb 020h,002h,010h	; 6624
	defb 041h,04ch,041h,043h,045h,04eh,041h,02ch,041h,052h,04dh,041h,052h,049h,04fh,02ch	; 6627  ALACENA,ARMARIO,
	defb 000h	; 6637

; ----------------------------------------------------------------------
; DATOS nombre_33: Nombre 33: CHIMENEA, ESTRACTOR
;   0x6638..0x664f  (23 bytes)
DATA_nombre_33:
	defb 021h,002h,013h	; 6638
	defb 043h,048h,049h,04dh,045h,04eh,045h,041h,02ch,045h,053h,054h,052h,041h,043h,054h,04fh,052h,02ch	; 663b  CHIMENEA,ESTRACTOR,
	defb 000h	; 664e

; ----------------------------------------------------------------------
; DATOS nombre_34: Nombre 34: BAUL, CAJA, COFRE
;   0x664f..0x6663  (20 bytes)
DATA_nombre_34:
	defb 022h,003h,010h	; 664f
	defb 042h,041h,055h,04ch,02ch,043h,041h,04ah,041h,02ch,043h,04fh,046h,052h,045h,02ch	; 6652  BAUL,CAJA,COFRE,
	defb 000h	; 6662

; ----------------------------------------------------------------------
; DATOS nombre_35: Nombre 35: LUZ
;   0x6663..0x666b  (8 bytes)
DATA_nombre_35:
	defb 023h,001h,004h	; 6663
	defb 04ch,055h,05ah,02ch	; 6666
	defb 000h	; 666a

; ----------------------------------------------------------------------
; DATOS nombre_36: Nombre 36: SUELO
;   0x666b..0x6675  (10 bytes)
DATA_nombre_36:
	defb 024h,001h,006h	; 666b
	defb 053h,055h,045h,04ch,04fh,02ch	; 666e
	defb 000h	; 6674

; ----------------------------------------------------------------------
; DATOS nombre_37: Nombre 37: TECHO
;   0x6675..0x667f  (10 bytes)
DATA_nombre_37:
	defb 025h,001h,006h	; 6675
	defb 054h,045h,043h,048h,04fh,02ch	; 6678
	defb 000h	; 667e

; ----------------------------------------------------------------------
; DATOS nombre_38: Nombre 38: VENTANA
;   0x667f..0x668b  (12 bytes)
DATA_nombre_38:
	defb 026h,001h,008h	; 667f
	defb 056h,045h,04eh,054h,041h,04eh,041h,02ch	; 6682  VENTANA,
	defb 000h	; 668a

; ----------------------------------------------------------------------
; DATOS nombre_39: Nombre 39: SABANAS
;   0x668b..0x6697  (12 bytes)
DATA_nombre_39:
	defb 027h,001h,008h	; 668b
	defb 053h,041h,042h,041h,04eh,041h,053h,02ch	; 668e  SABANAS,
	defb 000h	; 6696

; ----------------------------------------------------------------------
; DATOS nombre_40: Nombre 40: ESCUDO
;   0x6697..0x66a2  (11 bytes)
DATA_nombre_40:
	defb 028h,001h,007h	; 6697
	defb 045h,053h,043h,055h,044h,04fh,02ch	; 669a
	defb 000h	; 66a1

; ----------------------------------------------------------------------
; DATOS nombre_41: Nombre 41: BANDO, CARTEL, MENSAJE
;   0x66a2..0x66bb  (25 bytes)
DATA_nombre_41:
	defb 029h,003h,015h	; 66a2
	defb 042h,041h,04eh,044h,04fh,02ch,043h,041h,052h,054h,045h,04ch,02ch,04dh,045h,04eh,053h,041h,04ah,045h,02ch	; 66a5  BANDO,CARTEL,MENSAJE,
	defb 000h	; 66ba

; ----------------------------------------------------------------------
; DATOS nombre_42: Nombre 42: PIEDRAS
;   0x66bb..0x66c7  (12 bytes)
DATA_nombre_42:
	defb 02ah,001h,008h	; 66bb
	defb 050h,049h,045h,044h,052h,041h,053h,02ch	; 66be  PIEDRAS,
	defb 000h	; 66c6

; ----------------------------------------------------------------------
; DATOS nombre_43: Nombre 43: MURO
;   0x66c7..0x66d0  (9 bytes)
DATA_nombre_43:
	defb 02bh,001h,005h	; 66c7
	defb 04dh,055h,052h,04fh,02ch	; 66ca
	defb 000h	; 66cf

; ----------------------------------------------------------------------
; DATOS nombre_44: Nombre 44: CALES
;   0x66d0..0x66da  (10 bytes)
DATA_nombre_44:
	defb 02ch,001h,006h	; 66d0
	defb 043h,041h,04ch,045h,053h,02ch	; 66d3
	defb 000h	; 66d9

; ----------------------------------------------------------------------
; DATOS nombre_45: Nombre 45: ARBOLES, ARBOL
;   0x66da..0x66ee  (20 bytes)
DATA_nombre_45:
	defb 02dh,002h,010h	; 66da
	defb 041h,052h,042h,04fh,04ch,045h,053h,02ch,041h,052h,042h,04fh,04ch,02ch,000h,000h	; 66dd  ARBOLES,ARBOL,..
	defb 000h	; 66ed

; ----------------------------------------------------------------------
; DATOS nombre_46: Nombre 46: VEGETACION
;   0x66ee..0x66fd  (15 bytes)
DATA_nombre_46:
	defb 02eh,001h,00bh	; 66ee
	defb 056h,045h,047h,045h,054h,041h,043h,049h,04fh,04eh,02ch	; 66f1  VEGETACION,
	defb 000h	; 66fc

; ----------------------------------------------------------------------
; DATOS nombre_47: Nombre 47: CARDOS, PLANTAS
;   0x66fd..0x6710  (19 bytes)
DATA_nombre_47:
	defb 02fh,002h,00fh	; 66fd
	defb 043h,041h,052h,044h,04fh,053h,02ch,050h,04ch,041h,04eh,054h,041h,053h,02ch	; 6700  CARDOS,PLANTAS,
	defb 000h	; 670f

; ----------------------------------------------------------------------
; DATOS nombre_48: Nombre 48: ACANTILADO, AGUJERO
;   0x6710..0x6727  (23 bytes)
DATA_nombre_48:
	defb 030h,002h,013h	; 6710
	defb 041h,043h,041h,04eh,054h,049h,04ch,041h,044h,04fh,02ch,041h,047h,055h,04ah,045h,052h,04fh,02ch	; 6713  ACANTILADO,AGUJERO,
	defb 000h	; 6726

; ----------------------------------------------------------------------
; DATOS nombre_49: Nombre 49: CANDELABRO
;   0x6727..0x6736  (15 bytes)
DATA_nombre_49:
	defb 031h,001h,00bh	; 6727
	defb 043h,041h,04eh,044h,045h,04ch,041h,042h,052h,04fh,02ch	; 672a  CANDELABRO,
	defb 000h	; 6735

; ----------------------------------------------------------------------
; DATOS nombre_50: Nombre 50: ODRES
;   0x6736..0x6740  (10 bytes)
DATA_nombre_50:
	defb 032h,001h,006h	; 6736
	defb 04fh,044h,052h,045h,053h,02ch	; 6739
	defb 000h	; 673f

; ----------------------------------------------------------------------
; DATOS nombre_51: Nombre 51: VINO
;   0x6740..0x6749  (9 bytes)
DATA_nombre_51:
	defb 033h,001h,005h	; 6740
	defb 056h,049h,04eh,04fh,02ch	; 6743
	defb 000h	; 6748

; ----------------------------------------------------------------------
; DATOS nombre_52: Nombre 52: OVEJAS
;   0x6749..0x6754  (11 bytes)
DATA_nombre_52:
	defb 034h,001h,007h	; 6749
	defb 04fh,056h,045h,04ah,041h,053h,02ch	; 674c
	defb 000h	; 6753

; ----------------------------------------------------------------------
; DATOS nombre_53: Nombre 53: CERRADURA
;   0x6754..0x6762  (14 bytes)
DATA_nombre_53:
	defb 035h,001h,00ah	; 6754
	defb 043h,045h,052h,052h,041h,044h,055h,052h,041h,02ch	; 6757  CERRADURA,
	defb 000h	; 6761

; ----------------------------------------------------------------------
; DATOS nombre_60: Nombre 60: ESTANTERIA
;   0x6762..0x6771  (15 bytes)
DATA_nombre_60:
	defb 03ch,001h,00bh	; 6762
	defb 045h,053h,054h,041h,04eh,054h,045h,052h,049h,041h,02ch	; 6765  ESTANTERIA,
	defb 000h	; 6770

; ----------------------------------------------------------------------
; DATOS nombre_61: Nombre 61: CORTINAS
;   0x6771..0x677e  (13 bytes)
DATA_nombre_61:
	defb 03dh,001h,009h	; 6771
	defb 043h,04fh,052h,054h,049h,04eh,041h,053h,02ch	; 6774  CORTINAS,
	defb 000h	; 677d

; ----------------------------------------------------------------------
; DATOS nombre_62: Nombre 62: BARANDILLA
;   0x677e..0x678d  (15 bytes)
DATA_nombre_62:
	defb 03eh,001h,00bh	; 677e
	defb 042h,041h,052h,041h,04eh,044h,049h,04ch,04ch,041h,02ch	; 6781  BARANDILLA,
	defb 000h	; 678c

; ----------------------------------------------------------------------
; DATOS nombre_63: Nombre 63: ARCO
;   0x678d..0x6796  (9 bytes)
DATA_nombre_63:
	defb 03fh,001h,005h	; 678d
	defb 041h,052h,043h,04fh,02ch	; 6790
	defb 000h	; 6795

; ----------------------------------------------------------------------
; DATOS nombre_64: Nombre 64: COLINAS
;   0x6796..0x67a2  (12 bytes)
DATA_nombre_64:
	defb 040h,001h,008h	; 6796
	defb 043h,04fh,04ch,049h,04eh,041h,053h,02ch	; 6799  COLINAS,
	defb 000h	; 67a1

; ----------------------------------------------------------------------
; DATOS nombre_65: Nombre 65: CAMINO
;   0x67a2..0x67ad  (11 bytes)
DATA_nombre_65:
	defb 041h,001h,007h	; 67a2
	defb 043h,041h,04dh,049h,04eh,04fh,02ch	; 67a5
	defb 000h	; 67ac

; ----------------------------------------------------------------------
; DATOS nombre_70: Nombre 70: FLORECITAS, FLORES
;   0x67ad..0x67c3  (22 bytes)
DATA_nombre_70:
	defb 046h,002h,012h	; 67ad
	defb 046h,04ch,04fh,052h,045h,043h,049h,054h,041h,053h,02ch,046h,04ch,04fh,052h,045h,053h,02ch	; 67b0  FLORECITAS,FLORES,
	defb 000h	; 67c2

; ----------------------------------------------------------------------
; DATOS nombre_71: Nombre 71: CASA, POSADA, VENTA
;   0x67c3..0x67d9  (22 bytes)
DATA_nombre_71:
	defb 047h,003h,012h	; 67c3
	defb 043h,041h,053h,041h,02ch,050h,04fh,053h,041h,044h,041h,02ch,056h,045h,04eh,054h,041h,02ch	; 67c6  CASA,POSADA,VENTA,
	defb 000h	; 67d8

; ----------------------------------------------------------------------
; DATOS nombre_73: Nombre 73: ANTORCHA
;   0x67d9..0x67e6  (13 bytes)
DATA_nombre_73:
	defb 049h,001h,009h	; 67d9
	defb 041h,04eh,054h,04fh,052h,043h,048h,041h,02ch	; 67dc  ANTORCHA,
	defb 000h	; 67e5

; ----------------------------------------------------------------------
; DATOS nombre_74: Nombre 74: HACHA
;   0x67e6..0x67f0  (10 bytes)
DATA_nombre_74:
	defb 04ah,001h,006h	; 67e6
	defb 048h,041h,043h,048h,041h,02ch	; 67e9
	defb 000h	; 67ef

; ----------------------------------------------------------------------
; DATOS nombre_80: Nombre 80: LUNA
;   0x67f0..0x67f9  (9 bytes)
DATA_nombre_80:
	defb 050h,001h,005h	; 67f0
	defb 04ch,055h,04eh,041h,02ch	; 67f3
	defb 000h	; 67f8

; ----------------------------------------------------------------------
; DATOS nombre_81: Nombre 81: POZO
;   0x67f9..0x6802  (9 bytes)
DATA_nombre_81:
	defb 051h,001h,005h	; 67f9
	defb 050h,04fh,05ah,04fh,02ch	; 67fc
	defb 000h	; 6801

; ----------------------------------------------------------------------
; DATOS nombre_100: Nombre 100: CAMISA
;   0x6802..0x680d  (11 bytes)
DATA_nombre_100:
	defb 064h,001h,007h	; 6802
	defb 043h,041h,04dh,049h,053h,041h,02ch	; 6805
	defb 000h	; 680c

; ----------------------------------------------------------------------
; DATOS fin_nombres: el final de la lista
;   0x680d..0x680e  (1 bytes)
DATA_fin_nombres:
	defb 0ffh	; 680d

; ----------------------------------------------------------------------
; DATOS verbo_1: Verbo 1: N, NORTE
;   0x680e..0x681a  (12 bytes)

; ----------------------------------------------------------------------
; Los verbos, con el mismo formato.
; ----------------------------------------------------------------------
DATA_verbo_1:
	defb 001h,002h,008h	; 680e
	defb 04eh,02ch,04eh,04fh,052h,054h,045h,02ch	; 6811  N,NORTE,
	defb 000h	; 6819

; ----------------------------------------------------------------------
; DATOS verbo_2: Verbo 2: S, SUR
;   0x681a..0x6824  (10 bytes)
DATA_verbo_2:
	defb 002h,002h,006h	; 681a
	defb 053h,02ch,053h,055h,052h,02ch	; 681d
	defb 000h	; 6823

; ----------------------------------------------------------------------
; DATOS verbo_3: Verbo 3: DERECHA, E, ESTE
;   0x6824..0x6837  (19 bytes)
DATA_verbo_3:
	defb 003h,003h,00fh	; 6824
	defb 044h,045h,052h,045h,043h,048h,041h,02ch,045h,02ch,045h,053h,054h,045h,02ch	; 6827  DERECHA,E,ESTE,
	defb 000h	; 6836

; ----------------------------------------------------------------------
; DATOS verbo_4: Verbo 4: O, OESTE
;   0x6837..0x6843  (12 bytes)
DATA_verbo_4:
	defb 004h,002h,008h	; 6837
	defb 04fh,02ch,04fh,045h,053h,054h,045h,02ch	; 683a  O,OESTE,
	defb 000h	; 6842

; ----------------------------------------------------------------------
; DATOS verbo_5: Verbo 5: ARRIBA, SUBIR
;   0x6843..0x6854  (17 bytes)
DATA_verbo_5:
	defb 005h,002h,00dh	; 6843
	defb 041h,052h,052h,049h,042h,041h,02ch,053h,055h,042h,049h,052h,02ch	; 6846  ARRIBA,SUBIR,
	defb 000h	; 6853

; ----------------------------------------------------------------------
; DATOS verbo_6: Verbo 6: ABAJO, B, BAJAR
;   0x6854..0x6866  (18 bytes)
DATA_verbo_6:
	defb 006h,003h,00eh	; 6854
	defb 041h,042h,041h,04ah,04fh,02ch,042h,02ch,042h,041h,04ah,041h,052h,02ch	; 6857  ABAJO,B,BAJAR,
	defb 000h	; 6865

; ----------------------------------------------------------------------
; DATOS verbo_7: Verbo 7: COGER
;   0x6866..0x6870  (10 bytes)
DATA_verbo_7:
	defb 007h,001h,006h	; 6866
	defb 043h,04fh,047h,045h,052h,02ch	; 6869
	defb 000h	; 686f

; ----------------------------------------------------------------------
; DATOS verbo_8: Verbo 8: DEJAR, TIRAR
;   0x6870..0x6880  (16 bytes)
DATA_verbo_8:
	defb 008h,002h,00ch	; 6870
	defb 044h,045h,04ah,041h,052h,02ch,054h,049h,052h,041h,052h,02ch	; 6873  DEJAR,TIRAR,
	defb 000h	; 687f

; ----------------------------------------------------------------------
; DATOS verbo_9: Verbo 9: M, MIRAR
;   0x6880..0x688c  (12 bytes)
DATA_verbo_9:
	defb 009h,002h,008h	; 6880
	defb 04dh,02ch,04dh,049h,052h,041h,052h,02ch	; 6883  M,MIRAR,
	defb 000h	; 688b

; ----------------------------------------------------------------------
; DATOS verbo_10: Verbo 10: I, INVENTARIO, LISTAR
;   0x688c..0x68a4  (24 bytes)
DATA_verbo_10:
	defb 00ah,003h,014h	; 688c
	defb 049h,02ch,049h,04eh,056h,045h,04eh,054h,041h,052h,049h,04fh,02ch,04ch,049h,053h,054h,041h,052h,02ch	; 688f  I,INVENTARIO,LISTAR,
	defb 000h	; 68a3

; ----------------------------------------------------------------------
; DATOS verbo_11: Verbo 11: ACABAR
;   0x68a4..0x68af  (11 bytes)
DATA_verbo_11:
	defb 00bh,001h,007h	; 68a4
	defb 041h,043h,041h,042h,041h,052h,02ch	; 68a7
	defb 000h	; 68ae

; ----------------------------------------------------------------------
; DATOS verbo_12: Verbo 12: MODO
;   0x68af..0x68b8  (9 bytes)
DATA_verbo_12:
	defb 00ch,001h,005h	; 68af
	defb 04dh,04fh,044h,04fh,02ch	; 68b2
	defb 000h	; 68b7

; ----------------------------------------------------------------------
; DATOS verbo_14: Verbo 14: GRABAR, SAVE
;   0x68b8..0x68c8  (16 bytes)
DATA_verbo_14:
	defb 00eh,002h,00ch	; 68b8
	defb 047h,052h,041h,042h,041h,052h,02ch,053h,041h,056h,045h,02ch	; 68bb  GRABAR,SAVE,
	defb 000h	; 68c7

; ----------------------------------------------------------------------
; DATOS verbo_15: Verbo 15: CARGAR, LOAD
;   0x68c8..0x68d8  (16 bytes)
DATA_verbo_15:
	defb 00fh,002h,00ch	; 68c8
	defb 043h,041h,052h,047h,041h,052h,02ch,04ch,04fh,041h,044h,02ch	; 68cb  CARGAR,LOAD,
	defb 000h	; 68d7

; ----------------------------------------------------------------------
; DATOS verbo_16: Verbo 16: CONTEMPLAR, EXAMINAR, OBSERVAR
;   0x68d8..0x68f9  (33 bytes)
DATA_verbo_16:
	defb 010h,003h,01dh	; 68d8
	defb 043h,04fh,04eh,054h,045h,04dh,050h,04ch,041h,052h,02ch,045h,058h,041h,04dh,049h,04eh,041h,052h,02ch,04fh,042h,053h,045h,052h,056h,041h,052h,02ch	; 68db  CONTEMPLAR,EXAMINAR,OBSERVAR,
	defb 000h	; 68f8

; ----------------------------------------------------------------------
; DATOS verbo_17: Verbo 17: AYUDAR
;   0x68f9..0x6904  (11 bytes)
DATA_verbo_17:
	defb 011h,001h,007h	; 68f9
	defb 041h,059h,055h,044h,041h,052h,02ch	; 68fc
	defb 000h	; 6903

; ----------------------------------------------------------------------
; DATOS verbo_18: Verbo 18: ENTRAR
;   0x6904..0x690f  (11 bytes)
DATA_verbo_18:
	defb 012h,001h,007h	; 6904
	defb 045h,04eh,054h,052h,041h,052h,02ch	; 6907
	defb 000h	; 690e

; ----------------------------------------------------------------------
; DATOS verbo_19: Verbo 19: LEER
;   0x690f..0x6918  (9 bytes)
DATA_verbo_19:
	defb 013h,001h,005h	; 690f
	defb 04ch,045h,045h,052h,02ch	; 6912
	defb 000h	; 6917

; ----------------------------------------------------------------------
; DATOS verbo_20: Verbo 20: ABRIR
;   0x6918..0x6922  (10 bytes)
DATA_verbo_20:
	defb 014h,001h,006h	; 6918
	defb 041h,042h,052h,049h,052h,02ch	; 691b
	defb 000h	; 6921

; ----------------------------------------------------------------------
; DATOS verbo_21: Verbo 21: PONER
;   0x6922..0x692c  (10 bytes)
DATA_verbo_21:
	defb 015h,001h,006h	; 6922
	defb 050h,04fh,04eh,045h,052h,02ch	; 6925
	defb 000h	; 692b

; ----------------------------------------------------------------------
; DATOS verbo_22: Verbo 22: ROMPER
;   0x692c..0x6937  (11 bytes)
DATA_verbo_22:
	defb 016h,001h,007h	; 692c
	defb 052h,04fh,04dh,050h,045h,052h,02ch	; 692f
	defb 000h	; 6936

; ----------------------------------------------------------------------
; DATOS verbo_23: Verbo 23: LUCHAR
;   0x6937..0x6942  (11 bytes)
DATA_verbo_23:
	defb 017h,001h,007h	; 6937
	defb 04ch,055h,043h,048h,041h,052h,02ch	; 693a
	defb 000h	; 6941

; ----------------------------------------------------------------------
; DATOS verbo_24: Verbo 24: FACER, HACER
;   0x6942..0x6952  (16 bytes)
DATA_verbo_24:
	defb 018h,002h,00ch	; 6942
	defb 046h,041h,043h,045h,052h,02ch,048h,041h,043h,045h,052h,02ch	; 6945  FACER,HACER,
	defb 000h	; 6951

; ----------------------------------------------------------------------
; DATOS verbo_25: Verbo 25: COMER
;   0x6952..0x695c  (10 bytes)
DATA_verbo_25:
	defb 019h,001h,006h	; 6952
	defb 043h,04fh,04dh,045h,052h,02ch	; 6955
	defb 000h	; 695b

; ----------------------------------------------------------------------
; DATOS verbo_26: Verbo 26: BEBER
;   0x695c..0x6966  (10 bytes)
DATA_verbo_26:
	defb 01ah,001h,006h	; 695c
	defb 042h,045h,042h,045h,052h,02ch	; 695f
	defb 000h	; 6965

; ----------------------------------------------------------------------
; DATOS verbo_27: Verbo 27: DESCANSAR, DORMIR, ESPERAR
;   0x6966..0x6983  (29 bytes)
DATA_verbo_27:
	defb 01bh,003h,019h	; 6966
	defb 044h,045h,053h,043h,041h,04eh,053h,041h,052h,02ch,044h,04fh,052h,04dh,049h,052h,02ch,045h,053h,050h,045h,052h,041h,052h,02ch	; 6969  DESCANSAR,DORMIR,ESPERAR,
	defb 000h	; 6982

; ----------------------------------------------------------------------
; DATOS verbo_28: Verbo 28: VELAR
;   0x6983..0x698d  (10 bytes)
DATA_verbo_28:
	defb 01ch,001h,006h	; 6983
	defb 056h,045h,04ch,041h,052h,02ch	; 6986
	defb 000h	; 698c

; ----------------------------------------------------------------------
; DATOS verbo_29: Verbo 29: ENCENDER
;   0x698d..0x699a  (13 bytes)
DATA_verbo_29:
	defb 01dh,001h,009h	; 698d
	defb 045h,04eh,043h,045h,04eh,044h,045h,052h,02ch	; 6990  ENCENDER,
	defb 000h	; 6999

; ----------------------------------------------------------------------
; DATOS verbo_30: Verbo 30: ATRAVESAR
;   0x699a..0x69a8  (14 bytes)
DATA_verbo_30:
	defb 01eh,001h,00ah	; 699a
	defb 041h,054h,052h,041h,056h,045h,053h,041h,052h,02ch	; 699d  ATRAVESAR,
	defb 000h	; 69a7

; ----------------------------------------------------------------------
; DATOS verbo_31: Verbo 31: CERDO, IDIOTA, MIERDA, PUTA
;   0x69a8..0x69c5  (29 bytes)
DATA_verbo_31:
	defb 01fh,004h,019h	; 69a8
	defb 043h,045h,052h,044h,04fh,02ch,049h,044h,049h,04fh,054h,041h,02ch,04dh,049h,045h,052h,044h,041h,02ch,050h,055h,054h,041h,02ch	; 69ab  CERDO,IDIOTA,MIERDA,PUTA,
	defb 000h	; 69c4

; ----------------------------------------------------------------------
; DATOS verbo_32: Verbo 32: ARRANCAR, CORTAR
;   0x69c5..0x69d9  (20 bytes)
DATA_verbo_32:
	defb 020h,002h,010h	; 69c5
	defb 041h,052h,052h,041h,04eh,043h,041h,052h,02ch,043h,04fh,052h,054h,041h,052h,02ch	; 69c8  ARRANCAR,CORTAR,
	defb 000h	; 69d8

; ----------------------------------------------------------------------
; DATOS verbo_33: Verbo 33: APAGAR
;   0x69d9..0x69e4  (11 bytes)
DATA_verbo_33:
	defb 021h,001h,007h	; 69d9
	defb 041h,050h,041h,047h,041h,052h,02ch	; 69dc
	defb 000h	; 69e3

; ----------------------------------------------------------------------
; DATOS verbo_35: Verbo 35: ESCALAR
;   0x69e4..0x69f0  (12 bytes)
DATA_verbo_35:
	defb 023h,001h,008h	; 69e4
	defb 045h,053h,043h,041h,04ch,041h,052h,02ch	; 69e7  ESCALAR,
	defb 000h	; 69ef

; ----------------------------------------------------------------------
; DATOS verbo_36: Verbo 36: ARREGLAR
;   0x69f0..0x69fd  (13 bytes)
DATA_verbo_36:
	defb 024h,001h,009h	; 69f0
	defb 041h,052h,052h,045h,047h,04ch,041h,052h,02ch	; 69f3  ARREGLAR,
	defb 000h	; 69fc

; ----------------------------------------------------------------------
; DATOS verbo_37: Verbo 37: DAR
;   0x69fd..0x6a05  (8 bytes)
DATA_verbo_37:
	defb 025h,001h,004h	; 69fd
	defb 044h,041h,052h,02ch	; 6a00
	defb 000h	; 6a04

; ----------------------------------------------------------------------
; DATOS verbo_41: Verbo 41: APEDREAR, GOLPEAR, MOVER
;   0x6a05..0x6a20  (27 bytes)
DATA_verbo_41:
	defb 029h,003h,017h	; 6a05
	defb 041h,050h,045h,044h,052h,045h,041h,052h,02ch,047h,04fh,04ch,050h,045h,041h,052h,02ch,04dh,04fh,056h,045h,052h,02ch	; 6a08  APEDREAR,GOLPEAR,MOVER,
	defb 000h	; 6a1f

; ----------------------------------------------------------------------
; DATOS verbo_42: Verbo 42: SALTAR
;   0x6a20..0x6a2b  (11 bytes)
DATA_verbo_42:
	defb 02ah,001h,007h	; 6a20
	defb 053h,041h,04ch,054h,041h,052h,02ch	; 6a23
	defb 000h	; 6a2a

; ----------------------------------------------------------------------
; DATOS verbo_43: Verbo 43: LLAMAR, PICAR
;   0x6a2b..0x6a3c  (17 bytes)
DATA_verbo_43:
	defb 02bh,002h,00dh	; 6a2b
	defb 04ch,04ch,041h,04dh,041h,052h,02ch,050h,049h,043h,041h,052h,02ch	; 6a2e  LLAMAR,PICAR,
	defb 000h	; 6a3b

; ----------------------------------------------------------------------
; DATOS verbo_50: Verbo 50: APARTAR
;   0x6a3c..0x6a48  (12 bytes)
DATA_verbo_50:
	defb 032h,001h,008h	; 6a3c
	defb 041h,050h,041h,052h,054h,041h,052h,02ch	; 6a3f  APARTAR,
	defb 000h	; 6a47

; ----------------------------------------------------------------------
; DATOS fin_verbos: el final de la lista
;   0x6a48..0x6a49  (1 bytes)
DATA_fin_verbos:
	defb 0ffh	; 6a48
