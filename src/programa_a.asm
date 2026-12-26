; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - la aventura, en BASIC (QUIJ2, cara A)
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
; DATOS linea_1: 1 GOTO9  ==> Empieza por la 9
;   0x8001..0x800a  (9 bytes)
DATA_linea_1:
	defb 00ah,080h,001h,000h,089h,00eh,009h,000h,000h	; 8001  .........

; ----------------------------------------------------------------------
; DATOS linea_2: 2 GOTO100  ==> No la usa nadie
;   0x800a..0x8013  (9 bytes)
DATA_linea_2:
	defb 013h,080h,002h,000h,089h,00eh,064h,000h,000h	; 800a  ......d..

; ----------------------------------------------------------------------
; DATOS linea_3: 3 GOTO1400  ==> El salto a la tabla del sitio: la 90 escribe
;   aqui el numero de linea, sitio x 100
;   0x8013..0x801c  (9 bytes)
DATA_linea_3:
	defb 01ch,080h,003h,000h,089h,00eh,078h,005h,000h	; 8013  ......x..

; ----------------------------------------------------------------------
; DATOS linea_4: 4 RESTORE7101:RETURN  ==> Pone el DATA en el dibujo del
;   sitio: la 7000 escribe aqui el numero, 7100 + sitio
;   0x801c..0x8027  (11 bytes)
DATA_linea_4:
	defb 027h,080h,004h,000h,08ch,00eh,0bdh,01bh,03ah,08eh,000h	; 801c  '.......:..

; ----------------------------------------------------------------------
; DATOS linea_9: 9 POKE&HFBB1,1:CLEAR200,&HD900:ON ERROR GOTO7300  ==> 0xFBB1
;   a 1 deja sin efecto CTRL+STOP; si algo falla, a la linea de los errores
;   0x8027..0x8043  (28 bytes)
DATA_linea_9:
	defb 043h,080h,009h,000h,098h,00ch,0b1h,0fbh,02ch,012h,03ah,092h,00fh,0c8h,02ch,00ch	; 8027  C.......,.:...,.
	defb 000h,0d9h,03ah,095h,020h,0a6h,020h,089h,00eh,084h,01ch,000h	; 8037  ..:. . .....

; ----------------------------------------------------------------------
; DATOS linea_10: 10
;   COLOR15,1,1:SCREEN2:DEFUSR0=&HDF59:DEFUSR1=&HDFBF:DEFUSR2=&HDFB5:DEFUSR3=&HDFA1:DEFUSR4=&HDF97:DEFUSR5=&HDFAB:DEFUSR6=&HDF79:DEFUSR7=&HDF8D:DEFUSR8=&HDF83:DEFUSR9=&HD956
;   ==> La pantalla y las diez USR, que son los puentes del listado dibuja
;   0x8043..0x80a2  (95 bytes)
DATA_linea_10:
	defb 0a2h,080h,00ah,000h,0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah,0c5h,013h,03ah,097h	; 8043  .......,.,.:..:.
	defb 0ddh,011h,0efh,00ch,059h,0dfh,03ah,097h,0ddh,012h,0efh,00ch,0bfh,0dfh,03ah,097h	; 8053  ....Y.:.......:.
	defb 0ddh,013h,0efh,00ch,0b5h,0dfh,03ah,097h,0ddh,014h,0efh,00ch,0a1h,0dfh,03ah,097h	; 8063  ......:.......:.
	defb 0ddh,015h,0efh,00ch,097h,0dfh,03ah,097h,0ddh,016h,0efh,00ch,0abh,0dfh,03ah,097h	; 8073  ......:.......:.
	defb 0ddh,017h,0efh,00ch,079h,0dfh,03ah,097h,0ddh,018h,0efh,00ch,08dh,0dfh,03ah,097h	; 8083  ....y.:.......:.
	defb 0ddh,019h,0efh,00ch,083h,0dfh,03ah,097h,0ddh,01ah,0efh,00ch,056h,0d9h,000h	; 8093  ......:.....V..

; ----------------------------------------------------------------------
; DATOS linea_25: 25 PV%=0:A=USR0(&H700B):A=USR0(&H73F0):A=USR0(&HDFCD)  ==>
;   Prepara la letra y los sitios, y borra el hueco del dibujo
;   0x80a2..0x80ca  (40 bytes)
DATA_linea_25:
	defb 0cah,080h,019h,000h,050h,056h,025h,0efh,011h,03ah,041h,0efh,0ddh,011h,028h,00ch	; 80a2  ....PV%..:A...(.
	defb 00bh,070h,029h,03ah,041h,0efh,0ddh,011h,028h,00ch,0f0h,073h,029h,03ah,041h,0efh	; 80b2  .p):A...(..s):A.
	defb 0ddh,011h,028h,00ch,0cdh,0dfh,029h,000h	; 80c2  ..(...).

; ----------------------------------------------------------------------
; DATOS linea_30: 30 A$="      DON QUIJOTE PARTE I"+CHR$(13):A$=USR1(A$):A$="
;   PROGRAMA:EGROJ"+CHR$(13):A$=USR1(A$):A$="   VERSION MSX:MARCOS
;   JOURON"+CHR$(13):A$=USR1(A$):A$="    GRAFICOS:PABLO Y
;   EGROJ"+CHR$(13):A$=USR1(A$):A$="COPYRIGHT DINAMIC SOFTWARE 1987"  ==> El
;   titulo, linea a linea
;   0x80ca..0x81b4  (234 bytes)
DATA_linea_30:
	defb 0b4h,081h,01eh,000h,041h,024h,0efh,022h,020h,020h,020h,020h,020h,020h,044h,04fh	; 80ca  ....A$."      DO
	defb 04eh,020h,051h,055h,049h,04ah,04fh,054h,045h,020h,050h,041h,052h,054h,045h,020h	; 80da  N QUIJOTE PARTE 
	defb 049h,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h,028h	; 80ea  I"...(..):A$...(
	defb 041h,024h,029h,03ah,041h,024h,0efh,022h,020h,020h,020h,020h,020h,020h,020h,020h	; 80fa  A$):A$."        
	defb 050h,052h,04fh,047h,052h,041h,04dh,041h,03ah,045h,047h,052h,04fh,04ah,022h,0f1h	; 810a  PROGRAMA:EGROJ".
	defb 0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h,028h,041h,024h,029h	; 811a  ..(..):A$...(A$)
	defb 03ah,041h,024h,0efh,022h,020h,020h,020h,056h,045h,052h,053h,049h,04fh,04eh,020h	; 812a  :A$."   VERSION 
	defb 04dh,053h,058h,03ah,04dh,041h,052h,043h,04fh,053h,020h,04ah,04fh,055h,052h,04fh	; 813a  MSX:MARCOS JOURO
	defb 04eh,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h,028h	; 814a  N"...(..):A$...(
	defb 041h,024h,029h,03ah,041h,024h,0efh,022h,020h,020h,020h,020h,047h,052h,041h,046h	; 815a  A$):A$."    GRAF
	defb 049h,043h,04fh,053h,03ah,050h,041h,042h,04ch,04fh,020h,059h,020h,045h,047h,052h	; 816a  ICOS:PABLO Y EGR
	defb 04fh,04ah,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h	; 817a  OJ"...(..):A$...
	defb 028h,041h,024h,029h,03ah,041h,024h,0efh,022h,043h,04fh,050h,059h,052h,049h,047h	; 818a  (A$):A$."COPYRIG
	defb 048h,054h,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,053h,04fh,046h,054h,057h	; 819a  HT DINAMIC SOFTW
	defb 041h,052h,045h,020h,031h,039h,038h,037h,022h,000h	; 81aa  ARE 1987".

; ----------------------------------------------------------------------
; DATOS linea_31: 31 A$=A$+CHR$(13):A$=USR1(A$):FORN=1TO2000:IF
;   INKEY$<>""THENN=2000:NEXTN:ELSE NEXTN  ==> Espera un rato o una tecla
;   0x81b4..0x81ef  (59 bytes)
DATA_linea_31:
	defb 0efh,081h,01fh,000h,041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,00fh,00dh,029h	; 81b4  ....A$.A$...(..)
	defb 03ah,041h,024h,0efh,0ddh,012h,028h,041h,024h,029h,03ah,082h,04eh,0efh,012h,0d9h	; 81c4  :A$...(A$):.N...
	defb 01ch,0d0h,007h,03ah,08bh,020h,0ech,0f0h,0eeh,022h,022h,0dah,04eh,0efh,01ch,0d0h	; 81d4  ...:. ..."".N...
	defb 007h,03ah,083h,04eh,03ah,03ah,0a1h,020h,083h,04eh,000h	; 81e4  .:.N::. .N.

; ----------------------------------------------------------------------
; DATOS linea_32: 32 POKE&HDADE,0:FORN=&HDADFTO&HDAFF:POKEN,0:NEXTN  ==> Borra
;   las marcas y el hambre
;   0x81ef..0x820d  (30 bytes)
DATA_linea_32:
	defb 00dh,082h,020h,000h,098h,00ch,0deh,0dah,02ch,011h,03ah,082h,04eh,0efh,00ch,0dfh	; 81ef  .. .....,.:.N...
	defb 0dah,0d9h,00ch,0ffh,0dah,03ah,098h,04eh,02ch,011h,03ah,083h,04eh,000h	; 81ff  .....:.N,.:.N.

; ----------------------------------------------------------------------
; DATOS linea_33: 33 A=USR0(&H753F):GOSUB7000  ==> Describe el sitio y lo
;   dibuja
;   0x820d..0x8220  (19 bytes)
DATA_linea_33:
	defb 020h,082h,021h,000h,041h,0efh,0ddh,011h,028h,00ch,03fh,075h,029h,03ah,08dh,00eh	; 820d   .!.A...(.?u):..
	defb 058h,01bh,000h	; 821d

; ----------------------------------------------------------------------
; DATOS linea_35: 35 GOSUB 90  ==> Apunta la linea 3 a la tabla del sitio
;   0x8220..0x822a  (10 bytes)
DATA_linea_35:
	defb 02ah,082h,023h,000h,08dh,020h,00eh,05ah,000h,000h	; 8220  *.#.. .Z..

; ----------------------------------------------------------------------
; DATOS linea_36: 36 GOTO 5000  ==> Vuelta: primero lo que pasa solo
;   0x822a..0x8234  (10 bytes)
DATA_linea_36:
	defb 034h,082h,024h,000h,089h,020h,00eh,088h,013h,000h	; 822a  4.$.. ....

; ----------------------------------------------------------------------
; DATOS linea_37: 37
;   A=USR0(&H712F):A=USR0(&H752A):FL%=&HDF55:VE%=PEEK(FL%):A=USR0(&H7531):N1%=PEEK(FL%):A=USR0(&H7538):AD%=PEEK(FL%)
;   ==> Lee una frase y saca el verbo (VE), la segunda palabra (N1) y la
;   ultima (AD)
;   0x8234..0x828c  (88 bytes)
DATA_linea_37:
	defb 08ch,082h,025h,000h,041h,0efh,0ddh,011h,028h,00ch,02fh,071h,029h,03ah,041h,0efh	; 8234  ..%.A...(./q):A.
	defb 0ddh,011h,028h,00ch,02ah,075h,029h,03ah,046h,04ch,025h,0efh,00ch,055h,0dfh,03ah	; 8244  ..(.*u):FL%..U.:
	defb 056h,045h,025h,0efh,0ffh,097h,028h,046h,04ch,025h,029h,03ah,041h,0efh,0ddh,011h	; 8254  VE%...(FL%):A...
	defb 028h,00ch,031h,075h,029h,03ah,04eh,031h,025h,0efh,0ffh,097h,028h,046h,04ch,025h	; 8264  (.1u):N1%...(FL%
	defb 029h,03ah,041h,0efh,0ddh,011h,028h,00ch,038h,075h,029h,03ah,041h,044h,025h,0efh	; 8274  ):A...(.8u):AD%.
	defb 0ffh,097h,028h,046h,04ch,025h,029h,000h	; 8284  ..(FL%).

; ----------------------------------------------------------------------
; DATOS linea_38: 38 GOTO 3  ==> A la tabla del sitio
;   0x828c..0x8296  (10 bytes)
DATA_linea_38:
	defb 096h,082h,026h,000h,089h,020h,00eh,003h,000h,000h	; 828c  ..&.. ....

; ----------------------------------------------------------------------
; DATOS linea_39: 39 GOTO 6000  ==> Nada del sitio vale: a las ordenes que
;   valen en todas partes
;   0x8296..0x82a0  (10 bytes)
DATA_linea_39:
	defb 0a0h,082h,027h,000h,089h,020h,00eh,070h,017h,000h	; 8296  ..'.. .p..

; ----------------------------------------------------------------------
; DATOS linea_40: 40 GOTO36  ==> Otra orden
;   0x82a0..0x82a9  (9 bytes)
DATA_linea_40:
	defb 0a9h,082h,028h,000h,089h,00eh,024h,000h,000h	; 82a0  ..(...$..

; ----------------------------------------------------------------------
; DATOS linea_70: 70 A$="NOMBRE? ":A$=USR1(A$):B$=""  ==> Pide el nombre para
;   grabar o cargar
;   0x82a9..0x82cb  (34 bytes)
DATA_linea_70:
	defb 0cbh,082h,046h,000h,041h,024h,0efh,022h,04eh,04fh,04dh,042h,052h,045h,03fh,020h	; 82a9  ..F.A$."NOMBRE? 
	defb 022h,03ah,041h,024h,0efh,0ddh,012h,028h,041h,024h,029h,03ah,042h,024h,0efh,022h	; 82b9  ":A$...(A$):B$."
	defb 022h,000h	; 82c9

; ----------------------------------------------------------------------
; DATOS linea_71: 71 A$=INKEY$:IF A$<>""THENIF ASC(A$)>13GOTO73:ELSEELSEGOTO71
;   ==> Espera una tecla
;   0x82cb..0x82f6  (43 bytes)
DATA_linea_71:
	defb 0f6h,082h,047h,000h,041h,024h,0efh,0ech,03ah,08bh,020h,041h,024h,0f0h,0eeh,022h	; 82cb  ..G.A$..:. A$.."
	defb 022h,0dah,08bh,020h,0ffh,095h,028h,041h,024h,029h,0eeh,00fh,00dh,089h,00eh,049h	; 82db  ".. ..(A$).....I
	defb 000h,03ah,03ah,0a1h,03ah,0a1h,089h,00eh,047h,000h,000h	; 82eb  .::.:...G..

; ----------------------------------------------------------------------
; DATOS linea_72: 72 IFASC(A$)=8ANDLEN(B$)>0THEN
;   B$=LEFT$(B$,LEN(B$)-1):A$=CHR$(8)+" "+CHR$(8):A$=USR1(A$):GOTO71:ELSEIF
;   ASC(A$)=13THENA$=USR1(A$):RETURN:ELSEGOTO71  ==> Borrar y RETURN
;   0x82f6..0x8364  (110 bytes)
DATA_linea_72:
	defb 064h,083h,048h,000h,08bh,0ffh,095h,028h,041h,024h,029h,0efh,019h,0f6h,0ffh,092h	; 82f6  d.H....(A$).....
	defb 028h,042h,024h,029h,0eeh,011h,0dah,020h,042h,024h,0efh,0ffh,081h,028h,042h,024h	; 8306  (B$)... B$...(B$
	defb 02ch,0ffh,092h,028h,042h,024h,029h,0f2h,012h,029h,03ah,041h,024h,0efh,0ffh,096h	; 8316  ,..(B$)..):A$...
	defb 028h,019h,029h,0f1h,022h,020h,022h,0f1h,0ffh,096h,028h,019h,029h,03ah,041h,024h	; 8326  (.)." "...(.):A$
	defb 0efh,0ddh,012h,028h,041h,024h,029h,03ah,089h,00eh,047h,000h,03ah,03ah,0a1h,08bh	; 8336  ...(A$):..G.::..
	defb 020h,0ffh,095h,028h,041h,024h,029h,0efh,00fh,00dh,0dah,041h,024h,0efh,0ddh,012h	; 8346   ..(A$)....A$...
	defb 028h,041h,024h,029h,03ah,08eh,03ah,03ah,0a1h,089h,00eh,047h,000h,000h	; 8356  (A$):.::...G..

; ----------------------------------------------------------------------
; DATOS linea_73: 73 IFLEN(B$)<6THENIFASC(A$)>31 AND
;   ASC(A$)<123THENB$=B$+A$:A$=USR1(A$):GOTO71  ==> Hasta seis letras
;   0x8364..0x83a1  (61 bytes)
DATA_linea_73:
	defb 0a1h,083h,049h,000h,08bh,0ffh,092h,028h,042h,024h,029h,0f0h,017h,0dah,08bh,0ffh	; 8364  ..I....(B$).....
	defb 095h,028h,041h,024h,029h,0eeh,00fh,01fh,020h,0f6h,020h,0ffh,095h,028h,041h,024h	; 8374  .(A$)... . ..(A$
	defb 029h,0f0h,00fh,07bh,0dah,042h,024h,0efh,042h,024h,0f1h,041h,024h,03ah,041h,024h	; 8384  )..{.B$.B$.A$:A$
	defb 0efh,0ddh,012h,028h,041h,024h,029h,03ah,089h,00eh,047h,000h,000h	; 8394  ...(A$):..G..

; ----------------------------------------------------------------------
; DATOS linea_74: 74 GOTO71  ==> Otra tecla
;   0x83a1..0x83aa  (9 bytes)
DATA_linea_74:
	defb 0aah,083h,04ah,000h,089h,00eh,047h,000h,000h	; 83a1  ..J...G..

; ----------------------------------------------------------------------
; DATOS linea_75: 75 BSAVE"CAS:"+B$,&HDADF,&HDF54:RETURN  ==> Graba en la
;   cinta las marcas, los sitios, lo que llevas y donde estas
;   0x83aa..0x83c3  (25 bytes)
DATA_linea_75:
	defb 0c3h,083h,04bh,000h,0d0h,022h,043h,041h,053h,03ah,022h,0f1h,042h,024h,02ch,00ch	; 83aa  ..K.."CAS:".B$,.
	defb 0dfh,0dah,02ch,00ch,054h,0dfh,03ah,08eh,000h	; 83ba  ..,.T.:..

; ----------------------------------------------------------------------
; DATOS linea_76: 76 BLOAD"CAS:"+B$:RETURN  ==> Carga una partida
;   0x83c3..0x83d4  (17 bytes)
DATA_linea_76:
	defb 0d4h,083h,04ch,000h,0cfh,022h,043h,041h,053h,03ah,022h,0f1h,042h,024h,03ah,08eh	; 83c3  ..L.."CAS:".B$:.
	defb 000h	; 83d3

; ----------------------------------------------------------------------
; DATOS linea_77: 77 POKE&HDF57,OB%:POKE&HDF58,RD%:A=USR0(&H7546):RETURN  ==>
;   El objeto OB pasa al sitio RD
;   0x83d4..0x83f6  (34 bytes)
DATA_linea_77:
	defb 0f6h,083h,04dh,000h,098h,00ch,057h,0dfh,02ch,04fh,042h,025h,03ah,098h,00ch,058h	; 83d4  ..M...W.,OB%:..X
	defb 0dfh,02ch,052h,044h,025h,03ah,041h,0efh,0ddh,011h,028h,00ch,046h,075h,029h,03ah	; 83e4  .,RD%:A...(.Fu):
	defb 08eh,000h	; 83f4

; ----------------------------------------------------------------------
; DATOS linea_80: 80 POKE&HDF54,HA%:GOTO33  ==> Cambia de sitio
;   0x83f6..0x8408  (18 bytes)
DATA_linea_80:
	defb 008h,084h,050h,000h,098h,00ch,054h,0dfh,02ch,048h,041h,025h,03ah,089h,00eh,021h	; 83f6  ..P...T.,HA%:..!
	defb 000h,000h	; 8406

; ----------------------------------------------------------------------
; DATOS linea_90: 90
;   A%=PEEK(&HDF54):LI%=A%*100:GOSUB91:POKE&H8019,L%:POKE&H801A,H%:POKE&H8018,&HE:RETURN
;   ==> Escribe en la linea 3 el numero de linea del sitio (0x8018-0x801A)
;   0x8408..0x8441  (57 bytes)
DATA_linea_90:
	defb 041h,084h,05ah,000h,041h,025h,0efh,0ffh,097h,028h,00ch,054h,0dfh,029h,03ah,04ch	; 8408  A.Z.A%...(.T.):L
	defb 049h,025h,0efh,041h,025h,0f3h,00fh,064h,03ah,08dh,00eh,05bh,000h,03ah,098h,00ch	; 8418  I%.A%..d:..[.:..
	defb 019h,080h,02ch,04ch,025h,03ah,098h,00ch,01ah,080h,02ch,048h,025h,03ah,098h,00ch	; 8428  ..,L%:....,H%:..
	defb 018h,080h,02ch,00ch,00eh,000h,03ah,08eh,000h	; 8438  ..,...:..

; ----------------------------------------------------------------------
; DATOS linea_91: 91 H%=INT(LI%/256):L%=LI%-H%*256:RETURN  ==> Parte un numero
;   en dos bytes
;   0x8441..0x8464  (35 bytes)
DATA_linea_91:
	defb 064h,084h,05bh,000h,048h,025h,0efh,0ffh,085h,028h,04ch,049h,025h,0f4h,01ch,000h	; 8441  d.[.H%...(LI%...
	defb 001h,029h,03ah,04ch,025h,0efh,04ch,049h,025h,0f2h,048h,025h,0f3h,01ch,000h,001h	; 8451  .):L%.LI%.H%....
	defb 03ah,08eh,000h	; 8461

; ----------------------------------------------------------------------
; DATOS linea_92: 92
;   A=USR2(243):FORN=1TO900:IFINKEY$<>""THENN=900:NEXTN:GOTO25:ELSENEXTN:GOTO25
;   ==> Se acaba: <<pulsa una tecla>> y vuelta al titulo
;   0x8464..0x8499  (53 bytes)
DATA_linea_92:
	defb 099h,084h,05ch,000h,041h,0efh,0ddh,013h,028h,00fh,0f3h,029h,03ah,082h,04eh,0efh	; 8464  ..\.A...(..):.N.
	defb 012h,0d9h,01ch,084h,003h,03ah,08bh,0ech,0f0h,0eeh,022h,022h,0dah,04eh,0efh,01ch	; 8474  .....:...."".N..
	defb 084h,003h,03ah,083h,04eh,03ah,089h,00eh,019h,000h,03ah,03ah,0a1h,083h,04eh,03ah	; 8484  ..:.N:....::..N:
	defb 089h,00eh,019h,000h,000h	; 8494

; ----------------------------------------------------------------------
; DATOS linea_93: 93 MR%=&HDADF:OF%=INT(M%/8):A%=M% AND
;   &HF8:A%=M%-A%:M%=PEEK(MR%+OF%):M%=M%AND2^A%:RETURN  ==> M = la marca M
;   0x8499..0x84e3  (74 bytes)
DATA_linea_93:
	defb 0e3h,084h,05dh,000h,04dh,052h,025h,0efh,00ch,0dfh,0dah,03ah,04fh,046h,025h,0efh	; 8499  ..].MR%....:OF%.
	defb 0ffh,085h,028h,04dh,025h,0f4h,019h,029h,03ah,041h,025h,0efh,04dh,025h,020h,0f6h	; 84a9  ..(M%..):A%.M% .
	defb 020h,00ch,0f8h,000h,03ah,041h,025h,0efh,04dh,025h,0f2h,041h,025h,03ah,04dh,025h	; 84b9   ...:A%.M%.A%:M%
	defb 0efh,0ffh,097h,028h,04dh,052h,025h,0f1h,04fh,046h,025h,029h,03ah,04dh,025h,0efh	; 84c9  ...(MR%.OF%):M%.
	defb 04dh,025h,0f6h,013h,0f5h,041h,025h,03ah,08eh,000h	; 84d9  M%...A%:..

; ----------------------------------------------------------------------
; DATOS linea_94: 94 MR%=&HDADF:OF%=INT(M%/8):A%=M% AND
;   &HF8:A%=M%-A%:M%=PEEK(MR%+OF%):M%=M%OR2^A%:POKEMR%+OF%,M%:RETURN  ==> Pone
;   la marca M
;   0x84e3..0x8539  (86 bytes)
DATA_linea_94:
	defb 039h,085h,05eh,000h,04dh,052h,025h,0efh,00ch,0dfh,0dah,03ah,04fh,046h,025h,0efh	; 84e3  9.^.MR%....:OF%.
	defb 0ffh,085h,028h,04dh,025h,0f4h,019h,029h,03ah,041h,025h,0efh,04dh,025h,020h,0f6h	; 84f3  ..(M%..):A%.M% .
	defb 020h,00ch,0f8h,000h,03ah,041h,025h,0efh,04dh,025h,0f2h,041h,025h,03ah,04dh,025h	; 8503   ...:A%.M%.A%:M%
	defb 0efh,0ffh,097h,028h,04dh,052h,025h,0f1h,04fh,046h,025h,029h,03ah,04dh,025h,0efh	; 8513  ...(MR%.OF%):M%.
	defb 04dh,025h,0f7h,013h,0f5h,041h,025h,03ah,098h,04dh,052h,025h,0f1h,04fh,046h,025h	; 8523  M%...A%:.MR%.OF%
	defb 02ch,04dh,025h,03ah,08eh,000h	; 8533

; ----------------------------------------------------------------------
; DATOS linea_95: 95 MR%=&HDADF:OF%=INT(M%/8):A%=M% AND
;   &HF8:A%=M%-A%:M%=PEEK(MR%+OF%):M%=M%AND(255XOR2^A%):POKEMR%+OF%,M%:RETURN
;   ==> Quita la marca M
;   0x8539..0x8594  (91 bytes)
DATA_linea_95:
	defb 094h,085h,05fh,000h,04dh,052h,025h,0efh,00ch,0dfh,0dah,03ah,04fh,046h,025h,0efh	; 8539  .._.MR%....:OF%.
	defb 0ffh,085h,028h,04dh,025h,0f4h,019h,029h,03ah,041h,025h,0efh,04dh,025h,020h,0f6h	; 8549  ..(M%..):A%.M% .
	defb 020h,00ch,0f8h,000h,03ah,041h,025h,0efh,04dh,025h,0f2h,041h,025h,03ah,04dh,025h	; 8559   ...:A%.M%.A%:M%
	defb 0efh,0ffh,097h,028h,04dh,052h,025h,0f1h,04fh,046h,025h,029h,03ah,04dh,025h,0efh	; 8569  ...(MR%.OF%):M%.
	defb 04dh,025h,0f6h,028h,00fh,0ffh,0f8h,013h,0f5h,041h,025h,029h,03ah,098h,04dh,052h	; 8579  M%.(.....A%):.MR
	defb 025h,0f1h,04fh,046h,025h,02ch,04dh,025h,03ah,08eh,000h	; 8589  %.OF%,M%:..

; ----------------------------------------------------------------------
; DATOS linea_96: 96 FORN=1TO300:A%=A%:NEXTN:RETURN  ==> Una pausa
;   0x8594..0x85ac  (24 bytes)
DATA_linea_96:
	defb 0ach,085h,060h,000h,082h,04eh,0efh,012h,0d9h,01ch,02ch,001h,03ah,041h,025h,0efh	; 8594  ..`..N....,.:A%.
	defb 041h,025h,03ah,083h,04eh,03ah,08eh,000h	; 85a4  A%:.N:..

; ----------------------------------------------------------------------
; DATOS linea_97: 97 A=USR5(OB%):H%=PEEK(&HDF55):RETURN  ==> H = si el objeto
;   esta aqui
;   0x85ac..0x85c7  (27 bytes)
DATA_linea_97:
	defb 0c7h,085h,061h,000h,041h,0efh,0ddh,016h,028h,04fh,042h,025h,029h,03ah,048h,025h	; 85ac  ..a.A...(OB%):H%
	defb 0efh,0ffh,097h,028h,00ch,055h,0dfh,029h,03ah,08eh,000h	; 85bc  ...(.U.):..

; ----------------------------------------------------------------------
; DATOS linea_98: 98
;   A=USR6(OB%):A%=0:IFPEEK(&HDF55)ORPEEK(&HDF56)THENA%=1:RETURN:ELSERETURN
;   ==> A = si el objeto esta aqui o lo llevas
;   0x85c7..0x85f6  (47 bytes)
DATA_linea_98:
	defb 0f6h,085h,062h,000h,041h,0efh,0ddh,017h,028h,04fh,042h,025h,029h,03ah,041h,025h	; 85c7  ..b.A...(OB%):A%
	defb 0efh,011h,03ah,08bh,0ffh,097h,028h,00ch,055h,0dfh,029h,0f7h,0ffh,097h,028h,00ch	; 85d7  ..:...(.U.)...(.
	defb 056h,0dfh,029h,0dah,041h,025h,0efh,012h,03ah,08eh,03ah,03ah,0a1h,08eh,000h	; 85e7  V.).A%..:.::...

; ----------------------------------------------------------------------
; DATOS linea_99: 99 POKE&HDF56,0:A=USR8(OB%):C%=PEEK(&HDF56):RETURN  ==> C =
;   si llevas el objeto
;   0x85f6..0x8618  (34 bytes)
DATA_linea_99:
	defb 018h,086h,063h,000h,098h,00ch,056h,0dfh,02ch,011h,03ah,041h,0efh,0ddh,019h,028h	; 85f6  ..c...V.,.:A...(
	defb 04fh,042h,025h,029h,03ah,043h,025h,0efh,0ffh,097h,028h,00ch,056h,0dfh,029h,03ah	; 8606  OB%):C%...(.V.):
	defb 08eh,000h	; 8616

; ----------------------------------------------------------------------
; DATOS linea_100: 100 IFVE%=16 AND N1%=6 AND AD%=21THENA=USR2(5):GOTO36  ==>
;   [La biblioteca] Si EXAMINAR y LIBROS y la ultima palabra es POLVORIENTOS:
;   dice el mensaje 5 <<Son particulas de suciedad.>>
;   0x8618..0x8642  (42 bytes)
DATA_linea_100:
	defb 042h,086h,064h,000h,08bh,056h,045h,025h,0efh,00fh,010h,020h,0f6h,020h,04eh,031h	; 8618  B.d..VE%... . N1
	defb 025h,0efh,017h,020h,0f6h,020h,041h,044h,025h,0efh,00fh,015h,0dah,041h,0efh,0ddh	; 8628  %.. . AD%....A..
	defb 013h,028h,016h,029h,03ah,089h,00eh,024h,000h,000h	; 8638  .(.):..$..

; ----------------------------------------------------------------------
; DATOS linea_101: 101 IFVE%=16ANDN1%=6THENA=USR2(6):GOTO36  ==> [La
;   biblioteca] Si EXAMINAR y LIBROS: dice el mensaje 6 <<Se trata de un libro
;   de caballerias.>>
;   0x8642..0x8661  (31 bytes)
DATA_linea_101:
	defb 061h,086h,065h,000h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8642  a.e..VE%....N1%.
	defb 017h,0dah,041h,0efh,0ddh,013h,028h,017h,029h,03ah,089h,00eh,024h,000h,000h	; 8652  ..A...(.):..$..

; ----------------------------------------------------------------------
; DATOS linea_102: 102 IFVE%=16ANDN1%=22ORN1%=60THENA=USR2(7):GOTO36  ==> [La
;   biblioteca] Si EXAMINAR y BIBLIOTECA o ESTANTERIA: dice el mensaje 7
;   <<Esta llena de libros.>>
;   0x8661..0x8688  (39 bytes)
DATA_linea_102:
	defb 088h,086h,066h,000h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8661  ..f..VE%....N1%.
	defb 00fh,016h,0f7h,04eh,031h,025h,0efh,00fh,03ch,0dah,041h,0efh,0ddh,013h,028h,018h	; 8671  ...N1%..<.A...(.
	defb 029h,03ah,089h,00eh,024h,000h,000h	; 8681

; ----------------------------------------------------------------------
; DATOS linea_103: 103
;   M%=8:GOSUB93:IFVE%=16ANDN1%=23ANDM%=0THENA=USR2(8):GOTO36  ==> [La
;   biblioteca] Si EXAMINAR y PORTALON y no la marca 8 (la aventura ha
;   empezado): dice el mensaje 8 <<Esta cerrada de una manera muy curiosa.>>
;   0x8688..0x86b7  (47 bytes)
DATA_linea_103:
	defb 0b7h,086h,067h,000h,04dh,025h,0efh,019h,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; 8688  ..g.M%..:..].:.V
	defb 045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,017h,0f6h,04dh,025h,0efh	; 8698  E%....N1%....M%.
	defb 011h,0dah,041h,0efh,0ddh,013h,028h,019h,029h,03ah,089h,00eh,024h,000h,000h	; 86a8  ..A...(.):..$..

; ----------------------------------------------------------------------
; DATOS linea_104: 104 IF(VE%=18 OR VE%=42)ANDN1%=38THENA=USR2(12):GOTO92  ==>
;   [La biblioteca] Si (ENTRAR o SALTAR) y VENTANA: dice el mensaje 12 <<Iluso
;   a quien se le ocurre salir por la ventana!>>; se acaba la partida
;   0x86b7..0x86e3  (44 bytes)
DATA_linea_104:
	defb 0e3h,086h,068h,000h,08bh,028h,056h,045h,025h,0efh,00fh,012h,020h,0f7h,020h,056h	; 86b7  ..h..(VE%... . V
	defb 045h,025h,0efh,00fh,02ah,029h,0f6h,04eh,031h,025h,0efh,00fh,026h,0dah,041h,0efh	; 86c7  E%..*).N1%..&.A.
	defb 0ddh,013h,028h,00fh,00ch,029h,03ah,089h,00eh,05ch,000h,000h	; 86d7  ..(..):..\..

; ----------------------------------------------------------------------
; DATOS linea_105: 105 IFVE%=16 AND N1%=38THENA=USR2(11):GOTO36  ==> [La
;   biblioteca] Si EXAMINAR y VENTANA: dice el mensaje 11 <<Puedes ver que te
;   encuentras en el piso superior.>>
;   0x86e3..0x8706  (35 bytes)
DATA_linea_105:
	defb 006h,087h,069h,000h,08bh,056h,045h,025h,0efh,00fh,010h,020h,0f6h,020h,04eh,031h	; 86e3  ..i..VE%... . N1
	defb 025h,0efh,00fh,026h,0dah,041h,0efh,0ddh,013h,028h,00fh,00bh,029h,03ah,089h,00eh	; 86f3  %..&.A...(..):..
	defb 024h,000h,000h	; 8703

; ----------------------------------------------------------------------
; DATOS linea_106: 106 M%=8:GOSUB93:IF VE%=19 AND N1%=6 AND
;   M%=0THENA=USR2(16):M%=8:GOSUB94:M%=4:GOSUB94:GOSUB96:GOTO36  ==> [La
;   biblioteca] Si LEER y LIBROS y no la marca 8 (la aventura ha empezado):
;   dice el mensaje 16 <<Empieza la aventura.>>; pone la marca 8 (la aventura
;   ha empezado); pone la marca 4 (el libro leido (pista de Sancho)); espera
;   0x8706..0x8753  (77 bytes)
DATA_linea_106:
	defb 053h,087h,06ah,000h,04dh,025h,0efh,019h,03ah,08dh,00eh,05dh,000h,03ah,08bh,020h	; 8706  S.j.M%..:..].:. 
	defb 056h,045h,025h,0efh,00fh,013h,020h,0f6h,020h,04eh,031h,025h,0efh,017h,020h,0f6h	; 8716  VE%... . N1%.. .
	defb 020h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,010h,029h,03ah,04dh	; 8726   M%...A...(..):M
	defb 025h,0efh,019h,03ah,08dh,00eh,05eh,000h,03ah,04dh,025h,0efh,015h,03ah,08dh,00eh	; 8736  %..:..^.:M%..:..
	defb 05eh,000h,03ah,08dh,00eh,060h,000h,03ah,089h,00eh,024h,000h,000h	; 8746  ^.:..`.:..$..

; ----------------------------------------------------------------------
; DATOS linea_107: 107 M%=8:GOSUB93:IFVE%=2 ANDM%THENHA%=2:GOTO80  ==> [La
;   biblioteca] Si SUR y la marca 8 (la aventura ha empezado): va al sitio 2
;   0x8753..0x8777  (36 bytes)
DATA_linea_107:
	defb 077h,087h,06bh,000h,04dh,025h,0efh,019h,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; 8753  w.k.M%..:..].:.V
	defb 045h,025h,0efh,013h,020h,0f6h,04dh,025h,0dah,048h,041h,025h,0efh,013h,03ah,089h	; 8763  E%.. .M%.HA%..:.
	defb 00eh,050h,000h,000h	; 8773

; ----------------------------------------------------------------------
; DATOS linea_108: 108 IF VE%=2 AND M%=0 THENA=USR2(9):GOTO36  ==> [La
;   biblioteca] Si SUR y no la marca 8 (la aventura ha empezado): dice el
;   mensaje 9 <<No puedo ir hasta que empieze la aventura.>>
;   0x8777..0x8798  (33 bytes)
DATA_linea_108:
	defb 098h,087h,06ch,000h,08bh,020h,056h,045h,025h,0efh,013h,020h,0f6h,020h,04dh,025h	; 8777  ..l.. VE%.. . M%
	defb 0efh,011h,020h,0dah,041h,0efh,0ddh,013h,028h,01ah,029h,03ah,089h,00eh,024h,000h	; 8787  .. .A...(.):..$.
	defb 000h	; 8797

; ----------------------------------------------------------------------
; DATOS linea_109: 109 IFVE%=20 AND N1%=23ANDM%=0THENA=USR2(10):GOTO36  ==>
;   [La biblioteca] Si ABRIR y PORTALON y no la marca 8 (la aventura ha
;   empezado): dice el mensaje 10 <<No se puede hacer sin hacer una accion
;   previa.>>
;   0x8798..0x87c0  (40 bytes)
DATA_linea_109:
	defb 0c0h,087h,06dh,000h,08bh,056h,045h,025h,0efh,00fh,014h,020h,0f6h,020h,04eh,031h	; 8798  ..m..VE%... . N1
	defb 025h,0efh,00fh,017h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh	; 87a8  %....M%...A...(.
	defb 00ah,029h,03ah,089h,00eh,024h,000h,000h	; 87b8  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_110: 110 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x87c0..0x87c9  (9 bytes)
DATA_linea_110:
	defb 0c9h,087h,06eh,000h,089h,00eh,027h,000h,000h	; 87c0  ..n...'..

; ----------------------------------------------------------------------
; DATOS linea_200: 200 IFVE%=16ANDN1%=26THENA=USR2(19):GOTO36  ==> [Tu
;   habitacion] Si EXAMINAR y CAMA: dice el mensaje 19 <<Parece muy comoda.>>
;   0x87c9..0x87ea  (33 bytes)
DATA_linea_200:
	defb 0eah,087h,0c8h,000h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 87c9  .....VE%....N1%.
	defb 00fh,01ah,0dah,041h,0efh,0ddh,013h,028h,00fh,013h,029h,03ah,089h,00eh,024h,000h	; 87d9  ...A...(..):..$.
	defb 000h	; 87e9

; ----------------------------------------------------------------------
; DATOS linea_201: 201 IFVE%=18ANDN1%=26THENA=USR2(20):GOTO36  ==> [Tu
;   habitacion] Si ENTRAR y CAMA: dice el mensaje 20 <<No son horas de hacer
;   tonterias.>>
;   0x87ea..0x880b  (33 bytes)
DATA_linea_201:
	defb 00bh,088h,0c9h,000h,08bh,056h,045h,025h,0efh,00fh,012h,0f6h,04eh,031h,025h,0efh	; 87ea  .....VE%....N1%.
	defb 00fh,01ah,0dah,041h,0efh,0ddh,013h,028h,00fh,014h,029h,03ah,089h,00eh,024h,000h	; 87fa  ...A...(..):..$.
	defb 000h	; 880a

; ----------------------------------------------------------------------
; DATOS linea_202: 202 IFVE%=24ANDN1%=26THENA=USR2(21):GOTO36  ==> [Tu
;   habitacion] Si HACER y CAMA: dice el mensaje 21 <<Ya esta hecha.>>
;   0x880b..0x882c  (33 bytes)
DATA_linea_202:
	defb 02ch,088h,0cah,000h,08bh,056h,045h,025h,0efh,00fh,018h,0f6h,04eh,031h,025h,0efh	; 880b  ,....VE%....N1%.
	defb 00fh,01ah,0dah,041h,0efh,0ddh,013h,028h,00fh,015h,029h,03ah,089h,00eh,024h,000h	; 881b  ...A...(..):..$.
	defb 000h	; 882b

; ----------------------------------------------------------------------
; DATOS linea_203: 203 IFVE%=16ANDN1%=39THENA=USR2(23):GOTO36  ==> [Tu
;   habitacion] Si EXAMINAR y SABANAS: dice el mensaje 23 <<Seria una pena
;   deshacer la cama.>>
;   0x882c..0x884d  (33 bytes)
DATA_linea_203:
	defb 04dh,088h,0cbh,000h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 882c  M....VE%....N1%.
	defb 00fh,027h,0dah,041h,0efh,0ddh,013h,028h,00fh,017h,029h,03ah,089h,00eh,024h,000h	; 883c  .'.A...(..):..$.
	defb 000h	; 884c

; ----------------------------------------------------------------------
; DATOS linea_204: 204 IFVE%=16ANDN1%=32THENA=USR2(35):GOTO36  ==> [Tu
;   habitacion] Si EXAMINAR y ALACENA: dice el mensaje 35 <<La puerta esta
;   cerrada.>>
;   0x884d..0x886e  (33 bytes)
DATA_linea_204:
	defb 06eh,088h,0cch,000h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 884d  n....VE%....N1%.
	defb 00fh,020h,0dah,041h,0efh,0ddh,013h,028h,00fh,023h,029h,03ah,089h,00eh,024h,000h	; 885d  . .A...(.#):..$.
	defb 000h	; 886d

; ----------------------------------------------------------------------
; DATOS linea_205: 205 IFVE%=7ANDN1%=39THENA=USR2(23):GOTO36  ==> [Tu
;   habitacion] Si COGER y SABANAS: dice el mensaje 23 <<Seria una pena
;   deshacer la cama.>>
;   0x886e..0x888e  (32 bytes)
DATA_linea_205:
	defb 08eh,088h,0cdh,000h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 886e  .....VE%...N1%..
	defb 027h,0dah,041h,0efh,0ddh,013h,028h,00fh,017h,029h,03ah,089h,00eh,024h,000h,000h	; 887e  '.A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_206: 206 IFVE%=16ANDN1%=61THENA=USR2(22):GOTO36  ==> [Tu
;   habitacion] Si EXAMINAR y CORTINAS: dice el mensaje 22 <<Son de seda.>>
;   0x888e..0x88af  (33 bytes)
DATA_linea_206:
	defb 0afh,088h,0ceh,000h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 888e  .....VE%....N1%.
	defb 00fh,03dh,0dah,041h,0efh,0ddh,013h,028h,00fh,016h,029h,03ah,089h,00eh,024h,000h	; 889e  .=.A...(..):..$.
	defb 000h	; 88ae

; ----------------------------------------------------------------------
; DATOS linea_207: 207 IFVE%=7ANDN1%=61THENA=USR2(37):GOTO36  ==> [Tu
;   habitacion] Si COGER y CORTINAS: dice el mensaje 37 <<Es parte de la
;   decoracion.>>
;   0x88af..0x88cf  (32 bytes)
DATA_linea_207:
	defb 0cfh,088h,0cfh,000h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 88af  .....VE%...N1%..
	defb 03dh,0dah,041h,0efh,0ddh,013h,028h,00fh,025h,029h,03ah,089h,00eh,024h,000h,000h	; 88bf  =.A...(.%):..$..

; ----------------------------------------------------------------------
; DATOS linea_208: 208 IFVE%=1THENHA%=1:GOTO80  ==> [Tu habitacion] Si NORTE:
;   va al sitio 1
;   0x88cf..0x88e5  (22 bytes)
DATA_linea_208:
	defb 0e5h,088h,0d0h,000h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,012h	; 88cf  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 88df

; ----------------------------------------------------------------------
; DATOS linea_209: 209 IFVE%=6THENHA%=5:GOTO80  ==> [Tu habitacion] Si BAJAR:
;   va al sitio 5
;   0x88e5..0x88fb  (22 bytes)
DATA_linea_209:
	defb 0fbh,088h,0d1h,000h,08bh,056h,045h,025h,0efh,017h,0dah,048h,041h,025h,0efh,016h	; 88e5  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 88f5

; ----------------------------------------------------------------------
; DATOS linea_210: 210 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x88fb..0x8904  (9 bytes)
DATA_linea_210:
	defb 004h,089h,0d2h,000h,089h,00eh,027h,000h,000h	; 88fb  ......'..

; ----------------------------------------------------------------------
; DATOS linea_300: 300
;   M%=10:GOSUB93:IFVE%=16ANDN1%=34ANDM%=0THENOB%=7:RD%=3:GOSUB77:A=USR2(24):M%=10:GOSUB94:GOTO36
;   ==> [El baul] Si EXAMINAR y BAUL y no la marca 10 (el baul visto): UNA
;   ARMADURA pasa a el sitio 3; dice el mensaje 24 <<Entra las muchas
;   anticuallas destaca una armadura.>>; pone la marca 10 (el baul visto)
;   0x8904..0x8951  (77 bytes)
DATA_linea_300:
	defb 051h,089h,02ch,001h,04dh,025h,0efh,00fh,00ah,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8904  Q.,.M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,022h,0f6h,04dh,025h	; 8914  VE%....N1%..".M%
	defb 0efh,011h,0dah,04fh,042h,025h,0efh,018h,03ah,052h,044h,025h,0efh,014h,03ah,08dh	; 8924  ...OB%..:RD%..:.
	defb 00eh,04dh,000h,03ah,041h,0efh,0ddh,013h,028h,00fh,018h,029h,03ah,04dh,025h,0efh	; 8934  .M.:A...(..):M%.
	defb 00fh,00ah,03ah,08dh,00eh,05eh,000h,03ah,089h,00eh,024h,000h,000h	; 8944  ..:..^.:..$..

; ----------------------------------------------------------------------
; DATOS linea_301: 301
;   M%=10:GOSUB93:IFVE%=16ANDN1%=34ANDM%THENA=USR2(25):GOTO36  ==> [El baul]
;   Si EXAMINAR y BAUL y la marca 10 (el baul visto): dice el mensaje 25 <<No
;   hay nada mas de interes.>>
;   0x8951..0x8980  (47 bytes)
DATA_linea_301:
	defb 080h,089h,02dh,001h,04dh,025h,0efh,00fh,00ah,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8951  ..-.M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,022h,0f6h,04dh,025h	; 8961  VE%....N1%..".M%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,019h,029h,03ah,089h,00eh,024h,000h,000h	; 8971  .A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_302: 302 IFVE%=7ANDN1%=34THENA=USR2(26):GOTO36  ==> [El baul] Si
;   COGER y BAUL: dice el mensaje 26 <<Lo levantas del suelo pero pesa
;   demasiado y lo vuelves a dejar.>>
;   0x8980..0x89a0  (32 bytes)
DATA_linea_302:
	defb 0a0h,089h,02eh,001h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 8980  .....VE%...N1%..
	defb 022h,0dah,041h,0efh,0ddh,013h,028h,00fh,01ah,029h,03ah,089h,00eh,024h,000h,000h	; 8990  ".A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_303: 303 IFVE%=16ANDN1%=25THENA=USR2(27):GOTO36  ==> [El baul]
;   Si EXAMINAR y BOSQUE: dice el mensaje 27 <<Esta demasiado oscuro para ver
;   .>>
;   0x89a0..0x89c1  (33 bytes)
DATA_linea_303:
	defb 0c1h,089h,02fh,001h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 89a0  ../..VE%....N1%.
	defb 00fh,019h,0dah,041h,0efh,0ddh,013h,028h,00fh,01bh,029h,03ah,089h,00eh,024h,000h	; 89b0  ...A...(..):..$.
	defb 000h	; 89c0

; ----------------------------------------------------------------------
; DATOS linea_304: 304 IFVE%=2THENHA%=4:GOTO80  ==> [El baul] Si SUR: va al
;   sitio 4
;   0x89c1..0x89d7  (22 bytes)
DATA_linea_304:
	defb 0d7h,089h,030h,001h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,015h	; 89c1  ..0..VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 89d1

; ----------------------------------------------------------------------
; DATOS linea_305: 305 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x89d7..0x89e0  (9 bytes)
DATA_linea_305:
	defb 0e0h,089h,031h,001h,089h,00eh,027h,000h,000h	; 89d7  ..1...'..

; ----------------------------------------------------------------------
; DATOS linea_400: 400
;   M%=11:GOSUB93:IFVE%=16ANDN1%=32ANDM%=0THENA=USR2(28):GOTO36  ==> [La
;   cocina] Si EXAMINAR y ALACENA y no la marca 11 (la alacena abierta): dice
;   el mensaje 28 <<Oyes unos ruidos en su interior.>>
;   0x89e0..0x8a11  (49 bytes)
DATA_linea_400:
	defb 011h,08ah,090h,001h,04dh,025h,0efh,00fh,00bh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 89e0  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,020h,0f6h,04dh,025h	; 89f0  VE%....N1%.. .M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,01ch,029h,03ah,089h,00eh,024h,000h	; 8a00  ...A...(..):..$.
	defb 000h	; 8a10

; ----------------------------------------------------------------------
; DATOS linea_401: 401
;   M%=12:GOSUB93:M1%=M%:M%=11:GOSUB93:IFVE%=16ANDN1%=32ANDM%ANDM1%=0THENM%=12:GOSUB94:M%=5:GOSUB94:OB%=8:RD%=4:GOSUB77:A=USR2(29):GOTO36
;   ==> [La cocina] Si EXAMINAR y ALACENA y la marca 11 (la alacena abierta) y
;   no la marca 12 (la llave ha salido): pone la marca 12 (la llave ha
;   salido); pone la marca 5 (la llave vista (pista)); UNA LLAVE pasa a el
;   sitio 4; dice el mensaje 29 <<Hay una llave.>>
;   0x8a11..0x8a7e  (109 bytes)
DATA_linea_401:
	defb 07eh,08ah,091h,001h,04dh,025h,0efh,00fh,00ch,03ah,08dh,00eh,05dh,000h,03ah,04dh	; 8a11  ~...M%...:..].:M
	defb 031h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,00bh,03ah,08dh,00eh,05dh,000h	; 8a21  1%.M%:M%...:..].
	defb 03ah,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,020h,0f6h	; 8a31  :.VE%....N1%.. .
	defb 04dh,025h,0f6h,04dh,031h,025h,0efh,011h,0dah,04dh,025h,0efh,00fh,00ch,03ah,08dh	; 8a41  M%.M1%...M%...:.
	defb 00eh,05eh,000h,03ah,04dh,025h,0efh,016h,03ah,08dh,00eh,05eh,000h,03ah,04fh,042h	; 8a51  .^.:M%..:..^.:OB
	defb 025h,0efh,019h,03ah,052h,044h,025h,0efh,015h,03ah,08dh,00eh,04dh,000h,03ah,041h	; 8a61  %..:RD%..:..M.:A
	defb 0efh,0ddh,013h,028h,00fh,01dh,029h,03ah,089h,00eh,024h,000h,000h	; 8a71  ...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_402: 402
;   M%=11:GOSUB93:IFVE%=20ANDN1%=32ANDM%THENA=USR2(30):GOTO36  ==> [La cocina]
;   Si ABRIR y ALACENA y la marca 11 (la alacena abierta): dice el mensaje 30
;   <<Ya lo has abierto antes.>>
;   0x8a7e..0x8aad  (47 bytes)
DATA_linea_402:
	defb 0adh,08ah,092h,001h,04dh,025h,0efh,00fh,00bh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8a7e  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh,00fh,020h,0f6h,04dh,025h	; 8a8e  VE%....N1%.. .M%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,01eh,029h,03ah,089h,00eh,024h,000h,000h	; 8a9e  .A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_403: 403
;   M%=9:GOSUB93:M1%=M%:M%=11:GOSUB93:IFVE%=20ANDN1%=32ANDM%=0ANDM1%=0THENA=USR2(31):GOTO92
;   ==> [La cocina] Si ABRIR y ALACENA y no la marca 11 (la alacena abierta) y
;   no la marca 9 (con la armadura puesta): dice el mensaje 31 <<Una rata
;   salta y te muerde. Estas muerto.>>; se acaba la partida
;   0x8aad..0x8af5  (72 bytes)
DATA_linea_403:
	defb 0f5h,08ah,093h,001h,04dh,025h,0efh,01ah,03ah,08dh,00eh,05dh,000h,03ah,04dh,031h	; 8aad  ....M%..:..].:M1
	defb 025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,00bh,03ah,08dh,00eh,05dh,000h,03ah	; 8abd  %.M%:M%...:..].:
	defb 08bh,056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh,00fh,020h,0f6h,04dh	; 8acd  .VE%....N1%.. .M
	defb 025h,0efh,011h,0f6h,04dh,031h,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh	; 8add  %...M1%...A...(.
	defb 01fh,029h,03ah,089h,00eh,05ch,000h,000h	; 8aed  .):..\..

; ----------------------------------------------------------------------
; DATOS linea_404: 404
;   M%=10:GOSUB93:M1%=M%:M%=11:GOSUB93:IFVE%=20ANDN1%=32ANDM%=0ANDM1%THENM%=11:GOSUB94:A=USR2(32):GOTO36
;   ==> [La cocina] Si ABRIR y ALACENA y no la marca 11 (la alacena abierta) y
;   la marca 10 (el baul visto): pone la marca 11 (la alacena abierta); dice
;   el mensaje 32 <<Una rata salta y te intenta morder pero gracias a la
;   armadura lo unico que consigue es romperse los dientes.>>
;   0x8af5..0x8b47  (82 bytes)
DATA_linea_404:
	defb 047h,08bh,094h,001h,04dh,025h,0efh,00fh,00ah,03ah,08dh,00eh,05dh,000h,03ah,04dh	; 8af5  G...M%...:..].:M
	defb 031h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,00bh,03ah,08dh,00eh,05dh,000h	; 8b05  1%.M%:M%...:..].
	defb 03ah,08bh,056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh,00fh,020h,0f6h	; 8b15  :.VE%....N1%.. .
	defb 04dh,025h,0efh,011h,0f6h,04dh,031h,025h,0dah,04dh,025h,0efh,00fh,00bh,03ah,08dh	; 8b25  M%...M1%.M%...:.
	defb 00eh,05eh,000h,03ah,041h,0efh,0ddh,013h,028h,00fh,020h,029h,03ah,089h,00eh,024h	; 8b35  .^.:A...(. ):..$
	defb 000h,000h	; 8b45

; ----------------------------------------------------------------------
; DATOS linea_405: 405
;   OB%=8:GOSUB97:IFVE%=16ANDN1%=32ANDH%THENA=USR2(29):GOTO36  ==> [La cocina]
;   Si EXAMINAR y ALACENA y aqui hay UNA LLAVE: dice el mensaje 29 <<Hay una
;   llave.>>
;   0x8b47..0x8b76  (47 bytes)
DATA_linea_405:
	defb 076h,08bh,095h,001h,04fh,042h,025h,0efh,019h,03ah,08dh,00eh,061h,000h,03ah,08bh	; 8b47  v...OB%..:..a.:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,020h,0f6h,048h,025h	; 8b57  VE%....N1%.. .H%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,01dh,029h,03ah,089h,00eh,024h,000h,000h	; 8b67  .A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_406: 406 IFVE%=16ANDN1%=33THENA=USR2(33):GOTO36  ==> [La cocina]
;   Si EXAMINAR y CHIMENEA: dice el mensaje 33 <<Metes la cabeza en la
;   chimenea y lo unico que ves es el ollin que te cae en la cara.>>
;   0x8b76..0x8b97  (33 bytes)
DATA_linea_406:
	defb 097h,08bh,096h,001h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8b76  .....VE%....N1%.
	defb 00fh,021h,0dah,041h,0efh,0ddh,013h,028h,00fh,021h,029h,03ah,089h,00eh,024h,000h	; 8b86  .!.A...(.!):..$.
	defb 000h	; 8b96

; ----------------------------------------------------------------------
; DATOS linea_407: 407 IFVE%=16ANDN1%=30THENA=USR2(34):GOTO36  ==> [La cocina]
;   Si EXAMINAR y PARED: dice el mensaje 34 <<Hay un agujero para una rata.>>
;   0x8b97..0x8bb8  (33 bytes)
DATA_linea_407:
	defb 0b8h,08bh,097h,001h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8b97  .....VE%....N1%.
	defb 00fh,01eh,0dah,041h,0efh,0ddh,013h,028h,00fh,022h,029h,03ah,089h,00eh,024h,000h	; 8ba7  ...A...(."):..$.
	defb 000h	; 8bb7

; ----------------------------------------------------------------------
; DATOS linea_408: 408 IFVE%=1THENHA%=3:GOTO80  ==> [La cocina] Si NORTE: va
;   al sitio 3
;   0x8bb8..0x8bce  (22 bytes)
DATA_linea_408:
	defb 0ceh,08bh,098h,001h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,014h	; 8bb8  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8bc8

; ----------------------------------------------------------------------
; DATOS linea_409: 409 IFVE%=2THENHA%=5:GOTO80  ==> [La cocina] Si SUR: va al
;   sitio 5
;   0x8bce..0x8be4  (22 bytes)
DATA_linea_409:
	defb 0e4h,08bh,099h,001h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,016h	; 8bce  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8bde

; ----------------------------------------------------------------------
; DATOS linea_410: 410 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x8be4..0x8bed  (9 bytes)
DATA_linea_410:
	defb 0edh,08bh,09ah,001h,089h,00eh,027h,000h,000h	; 8be4  ......'..

; ----------------------------------------------------------------------
; DATOS linea_500: 500 IFVE%=16ANDN1%=24THENA=USR2(44):GOTO36  ==> [El zaguan]
;   Si EXAMINAR y ESCALERA: dice el mensaje 44 <<Esta formada por escalones de
;   2'5 m.>>
;   0x8bed..0x8c0e  (33 bytes)
DATA_linea_500:
	defb 00eh,08ch,0f4h,001h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8bed  .....VE%....N1%.
	defb 00fh,018h,0dah,041h,0efh,0ddh,013h,028h,00fh,02ch,029h,03ah,089h,00eh,024h,000h	; 8bfd  ...A...(.,):..$.
	defb 000h	; 8c0d

; ----------------------------------------------------------------------
; DATOS linea_501: 501
;   M%=15:GOSUB93:IFVE%=16ANDN1%=9ANDM%=0THENA=USR2(45):OB%=9:RD%=5:GOSUB77:M%=255:GOSUB94:GOTO36
;   ==> [El zaguan] Si EXAMINAR y ESCALONES y no la marca 15 (el tablon
;   cogido): dice el mensaje 45 <<El cuarto esta suelto.>>; UN TABLON pasa a
;   el sitio 5; pone la marca 255 (el escalon visto)
;   0x8c0e..0x8c5a  (76 bytes)
DATA_linea_501:
	defb 05ah,08ch,0f5h,001h,04dh,025h,0efh,00fh,00fh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8c0e  Z...M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,01ah,0f6h,04dh,025h,0efh	; 8c1e  VE%....N1%...M%.
	defb 011h,0dah,041h,0efh,0ddh,013h,028h,00fh,02dh,029h,03ah,04fh,042h,025h,0efh,01ah	; 8c2e  ..A...(.-):OB%..
	defb 03ah,052h,044h,025h,0efh,016h,03ah,08dh,00eh,04dh,000h,03ah,04dh,025h,0efh,00fh	; 8c3e  :RD%..:..M.:M%..
	defb 0ffh,03ah,08dh,00eh,05eh,000h,03ah,089h,00eh,024h,000h,000h	; 8c4e  .:..^.:..$..

; ----------------------------------------------------------------------
; DATOS linea_502: 502 M%=255:GOSUB93:M1%=M%:M%=15:GOSUB93:IF(VE%=7
;   ANDN1%=9)AND M%=0 AND M1%THENA=USR3(9):A=USR2(46):M%=15:GOSUB94:GOTO36
;   ==> [El zaguan] Si (COGER y ESCALONES) y no la marca 15 (el tablon cogido)
;   y la marca 255 (el escalon visto): coge UN TABLON; dice el mensaje 46
;   <<Ahora la escalera tiene un escalon menos.>>; pone la marca 15 (el tablon
;   cogido)
;   0x8c5a..0x8cb8  (94 bytes)
DATA_linea_502:
	defb 0b8h,08ch,0f6h,001h,04dh,025h,0efh,00fh,0ffh,03ah,08dh,00eh,05dh,000h,03ah,04dh	; 8c5a  ....M%...:..].:M
	defb 031h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,00fh,03ah,08dh,00eh,05dh,000h	; 8c6a  1%.M%:M%...:..].
	defb 03ah,08bh,028h,056h,045h,025h,0efh,018h,020h,0f6h,04eh,031h,025h,0efh,01ah,029h	; 8c7a  :.(VE%.. .N1%..)
	defb 0f6h,020h,04dh,025h,0efh,011h,020h,0f6h,020h,04dh,031h,025h,0dah,041h,0efh,0ddh	; 8c8a  . M%.. . M1%.A..
	defb 014h,028h,01ah,029h,03ah,041h,0efh,0ddh,013h,028h,00fh,02eh,029h,03ah,04dh,025h	; 8c9a  .(.):A...(..):M%
	defb 0efh,00fh,00fh,03ah,08dh,00eh,05eh,000h,03ah,089h,00eh,024h,000h,000h	; 8caa  ...:..^.:..$..

; ----------------------------------------------------------------------
; DATOS linea_503: 503 IFVE%=16ANDN1%=9THENA=USR2(46):GOTO36  ==> [El zaguan]
;   Si EXAMINAR y ESCALONES: dice el mensaje 46 <<Ahora la escalera tiene un
;   escalon menos.>>
;   0x8cb8..0x8cd8  (32 bytes)
DATA_linea_503:
	defb 0d8h,08ch,0f7h,001h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8cb8  .....VE%....N1%.
	defb 01ah,0dah,041h,0efh,0ddh,013h,028h,00fh,02eh,029h,03ah,089h,00eh,024h,000h,000h	; 8cc8  ..A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_504: 504 IFVE%=16ANDN1%=62THENA=USR2(43):GOTO36  ==> [El zaguan]
;   Si EXAMINAR y BARANDILLA: dice el mensaje 43 <<Es de madera de pino.>>
;   0x8cd8..0x8cf9  (33 bytes)
DATA_linea_504:
	defb 0f9h,08ch,0f8h,001h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8cd8  .....VE%....N1%.
	defb 00fh,03eh,0dah,041h,0efh,0ddh,013h,028h,00fh,02bh,029h,03ah,089h,00eh,024h,000h	; 8ce8  .>.A...(.+):..$.
	defb 000h	; 8cf8

; ----------------------------------------------------------------------
; DATOS linea_505: 505 IFVE%=1THENHA%=4:GOTO80  ==> [El zaguan] Si NORTE: va
;   al sitio 4
;   0x8cf9..0x8d0f  (22 bytes)
DATA_linea_505:
	defb 00fh,08dh,0f9h,001h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,015h	; 8cf9  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8d09

; ----------------------------------------------------------------------
; DATOS linea_506: 506 IFVE%=3THENHA%=6:GOTO80  ==> [El zaguan] Si ESTE: va al
;   sitio 6
;   0x8d0f..0x8d25  (22 bytes)
DATA_linea_506:
	defb 025h,08dh,0fah,001h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,017h	; 8d0f  %....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8d1f

; ----------------------------------------------------------------------
; DATOS linea_507: 507 IFVE%=5THENHA%=2:GOTO80  ==> [El zaguan] Si ARRIBA: va
;   al sitio 2
;   0x8d25..0x8d3b  (22 bytes)
DATA_linea_507:
	defb 03bh,08dh,0fbh,001h,08bh,056h,045h,025h,0efh,016h,0dah,048h,041h,025h,0efh,013h	; 8d25  ;....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8d35

; ----------------------------------------------------------------------
; DATOS linea_508: 508 IFVE%=2THENHA%=7:GOTO80  ==> [El zaguan] Si SUR: va al
;   sitio 7
;   0x8d3b..0x8d51  (22 bytes)
DATA_linea_508:
	defb 051h,08dh,0fch,001h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,018h	; 8d3b  Q....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8d4b

; ----------------------------------------------------------------------
; DATOS linea_509: 509 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x8d51..0x8d5a  (9 bytes)
DATA_linea_509:
	defb 05ah,08dh,0fdh,001h,089h,00eh,027h,000h,000h	; 8d51  Z.....'..

; ----------------------------------------------------------------------
; DATOS linea_600: 600 M%=14:GOSUB93:IFVE%=3ANDM%=0THENA=USR2(35):GOTO36  ==>
;   [El portalon] Si ESTE y no la marca 14 (el porton abierto): dice el
;   mensaje 35 <<La puerta esta cerrada.>>
;   0x8d5a..0x8d83  (41 bytes)
DATA_linea_600:
	defb 083h,08dh,058h,002h,04dh,025h,0efh,00fh,00eh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8d5a  ..X.M%...:..].:.
	defb 056h,045h,025h,0efh,014h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h	; 8d6a  VE%...M%...A...(
	defb 00fh,023h,029h,03ah,089h,00eh,024h,000h,000h	; 8d7a  .#):..$..

; ----------------------------------------------------------------------
; DATOS linea_601: 601 M%=14:GOSUB93:IFVE%=3ANDM%THENHA%=32:GOTO80  ==> [El
;   portalon] Si ESTE y la marca 14 (el porton abierto): va al sitio 32
;   0x8d83..0x8da8  (37 bytes)
DATA_linea_601:
	defb 0a8h,08dh,059h,002h,04dh,025h,0efh,00fh,00eh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8d83  ..Y.M%...:..].:.
	defb 056h,045h,025h,0efh,014h,0f6h,04dh,025h,0dah,048h,041h,025h,0efh,00fh,020h,03ah	; 8d93  VE%...M%.HA%.. :
	defb 089h,00eh,050h,000h,000h	; 8da3

; ----------------------------------------------------------------------
; DATOS linea_602: 602 IFVE%=16ANDN1%=49THENA=USR2(36):GOTO36  ==> [El
;   portalon] Si EXAMINAR y CANDELABRO: dice el mensaje 36 <<Da mucha luz.>>
;   0x8da8..0x8dc9  (33 bytes)
DATA_linea_602:
	defb 0c9h,08dh,05ah,002h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8da8  ..Z..VE%....N1%.
	defb 00fh,031h,0dah,041h,0efh,0ddh,013h,028h,00fh,024h,029h,03ah,089h,00eh,024h,000h	; 8db8  .1.A...(.$):..$.
	defb 000h	; 8dc8

; ----------------------------------------------------------------------
; DATOS linea_603: 603 IFVE%=7ANDN1%=49THENA=USR2(37):GOTO36  ==> [El
;   portalon] Si COGER y CANDELABRO: dice el mensaje 37 <<Es parte de la
;   decoracion.>>
;   0x8dc9..0x8de9  (32 bytes)
DATA_linea_603:
	defb 0e9h,08dh,05bh,002h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 8dc9  ..[..VE%...N1%..
	defb 031h,0dah,041h,0efh,0ddh,013h,028h,00fh,025h,029h,03ah,089h,00eh,024h,000h,000h	; 8dd9  1.A...(.%):..$..

; ----------------------------------------------------------------------
; DATOS linea_604: 604
;   M%=14:GOSUB93:OB%=8:GOSUB98:IFVE%=20ANDN1%=23ANDM%=0ANDA%THENA=USR2(38):M%=14:GOSUB94:GOTO36
;   ==> [El portalon] Si ABRIR y PORTALON y no la marca 14 (el porton abierto)
;   y tienes o ves UNA LLAVE: dice el mensaje 38 <<Abres la puerta.>>; pone la
;   marca 14 (el porton abierto)
;   0x8de9..0x8e33  (74 bytes)
DATA_linea_604:
	defb 033h,08eh,05ch,002h,04dh,025h,0efh,00fh,00eh,03ah,08dh,00eh,05dh,000h,03ah,04fh	; 8de9  3.\.M%...:..].:O
	defb 042h,025h,0efh,019h,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h,0efh,00fh	; 8df9  B%..:..b.:.VE%..
	defb 014h,0f6h,04eh,031h,025h,0efh,00fh,017h,0f6h,04dh,025h,0efh,011h,0f6h,041h,025h	; 8e09  ..N1%....M%...A%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,026h,029h,03ah,04dh,025h,0efh,00fh,00eh,03ah	; 8e19  .A...(.&):M%...:
	defb 08dh,00eh,05eh,000h,03ah,089h,00eh,024h,000h,000h	; 8e29  ..^.:..$..

; ----------------------------------------------------------------------
; DATOS linea_605: 605
;   M%=14:GOSUB93:IFVE%=20ANDN1%=23ANDM%THENA=USR2(30):GOTO36  ==> [El
;   portalon] Si ABRIR y PORTALON y la marca 14 (el porton abierto): dice el
;   mensaje 30 <<Ya lo has abierto antes.>>
;   0x8e33..0x8e62  (47 bytes)
DATA_linea_605:
	defb 062h,08eh,05dh,002h,04dh,025h,0efh,00fh,00eh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8e33  b.].M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh,00fh,017h,0f6h,04dh,025h	; 8e43  VE%....N1%....M%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,01eh,029h,03ah,089h,00eh,024h,000h,000h	; 8e53  .A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_606: 606
;   OB%=8:GOSUB98:IFVE%=20ANDN1%=23ANDM%=0ANDA%=0THENA=USR2(39):GOTO36  ==>
;   [El portalon] Si ABRIR y PORTALON y no la marca 14 (el porton abierto) y
;   no tienes o ves UNA LLAVE: dice el mensaje 39 <<Necesitas algun
;   instrumento.>>
;   0x8e62..0x8e98  (54 bytes)
DATA_linea_606:
	defb 098h,08eh,05eh,002h,04fh,042h,025h,0efh,019h,03ah,08dh,00eh,062h,000h,03ah,08bh	; 8e62  ..^.OB%..:..b.:.
	defb 056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh,00fh,017h,0f6h,04dh,025h	; 8e72  VE%....N1%....M%
	defb 0efh,011h,0f6h,041h,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,027h,029h	; 8e82  ...A%...A...(.')
	defb 03ah,089h,00eh,024h,000h,000h	; 8e92

; ----------------------------------------------------------------------
; DATOS linea_607: 607 IFVE%=4THENHA%=5:GOTO80  ==> [El portalon] Si OESTE: va
;   al sitio 5
;   0x8e98..0x8eae  (22 bytes)
DATA_linea_607:
	defb 0aeh,08eh,05fh,002h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,016h	; 8e98  .._..VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8ea8

; ----------------------------------------------------------------------
; DATOS linea_608: 608 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x8eae..0x8eb7  (9 bytes)
DATA_linea_608:
	defb 0b7h,08eh,060h,002h,089h,00eh,027h,000h,000h	; 8eae  ..`...'..

; ----------------------------------------------------------------------
; DATOS linea_700: 700
;   M%=13:GOSUB93:IFVE%=16ANDN1%=30ANDM%=0THENM%=13:GOSUB94:A=USR2(40):OB%=10:RD%=7:GOSUB77:GOTO36
;   ==> [El comedor] Si EXAMINAR y PARED y no la marca 13 (la espada ha
;   salido): pone la marca 13 (la espada ha salido); dice el mensaje 40 <<Una
;   espada y un escudo cuelgan de la pared.>>; UNA ESPADA pasa a el sitio 7
;   0x8eb7..0x8f05  (78 bytes)
DATA_linea_700:
	defb 005h,08fh,0bch,002h,04dh,025h,0efh,00fh,00dh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8eb7  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,01eh,0f6h,04dh,025h	; 8ec7  VE%....N1%....M%
	defb 0efh,011h,0dah,04dh,025h,0efh,00fh,00dh,03ah,08dh,00eh,05eh,000h,03ah,041h,0efh	; 8ed7  ...M%...:..^.:A.
	defb 0ddh,013h,028h,00fh,028h,029h,03ah,04fh,042h,025h,0efh,00fh,00ah,03ah,052h,044h	; 8ee7  ..(.():OB%...:RD
	defb 025h,0efh,018h,03ah,08dh,00eh,04dh,000h,03ah,089h,00eh,024h,000h,000h	; 8ef7  %..:..M.:..$..

; ----------------------------------------------------------------------
; DATOS linea_701: 701
;   M%=13:GOSUB93:IFVE%=16ANDN1%=30ANDM%THENA=USR2(41):GOTO36  ==> [El
;   comedor] Si EXAMINAR y PARED y la marca 13 (la espada ha salido): dice el
;   mensaje 41 <<Un escudo cuelga de la pared.>>
;   0x8f05..0x8f34  (47 bytes)
DATA_linea_701:
	defb 034h,08fh,0bdh,002h,04dh,025h,0efh,00fh,00dh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8f05  4...M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,01eh,0f6h,04dh,025h	; 8f15  VE%....N1%....M%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,029h,029h,03ah,089h,00eh,024h,000h,000h	; 8f25  .A...(.)):..$..

; ----------------------------------------------------------------------
; DATOS linea_702: 702 IFVE%=16ANDN1%=40THENA=USR2(42):GOTO36  ==> [El
;   comedor] Si EXAMINAR y ESCUDO: dice el mensaje 42 <<Es un escudo del siglo
;   XII.>>
;   0x8f34..0x8f55  (33 bytes)
DATA_linea_702:
	defb 055h,08fh,0beh,002h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8f34  U....VE%....N1%.
	defb 00fh,028h,0dah,041h,0efh,0ddh,013h,028h,00fh,02ah,029h,03ah,089h,00eh,024h,000h	; 8f44  .(.A...(.*):..$.
	defb 000h	; 8f54

; ----------------------------------------------------------------------
; DATOS linea_703: 703 IFVE%=16ANDN1%=29THENA=USR2(43):GOTO36  ==> [El
;   comedor] Si EXAMINAR y MESA: dice el mensaje 43 <<Es de madera de pino.>>
;   0x8f55..0x8f76  (33 bytes)
DATA_linea_703:
	defb 076h,08fh,0bfh,002h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8f55  v....VE%....N1%.
	defb 00fh,01dh,0dah,041h,0efh,0ddh,013h,028h,00fh,02bh,029h,03ah,089h,00eh,024h,000h	; 8f65  ...A...(.+):..$.
	defb 000h	; 8f75

; ----------------------------------------------------------------------
; DATOS linea_704: 704 IFVE%=7ANDN1%=40THENA=USR2(37):GOTO36  ==> [El comedor]
;   Si COGER y ESCUDO: dice el mensaje 37 <<Es parte de la decoracion.>>
;   0x8f76..0x8f96  (32 bytes)
DATA_linea_704:
	defb 096h,08fh,0c0h,002h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 8f76  .....VE%...N1%..
	defb 028h,0dah,041h,0efh,0ddh,013h,028h,00fh,025h,029h,03ah,089h,00eh,024h,000h,000h	; 8f86  (.A...(.%):..$..

; ----------------------------------------------------------------------
; DATOS linea_705: 705 IFVE%=1THENHA%=5:GOTO80  ==> [El comedor] Si NORTE: va
;   al sitio 5
;   0x8f96..0x8fac  (22 bytes)
DATA_linea_705:
	defb 0ach,08fh,0c1h,002h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,016h	; 8f96  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8fa6

; ----------------------------------------------------------------------
; DATOS linea_706: 706 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x8fac..0x8fb5  (9 bytes)
DATA_linea_706:
	defb 0b5h,08fh,0c2h,002h,089h,00eh,027h,000h,000h	; 8fac  ......'..

; ----------------------------------------------------------------------
; DATOS linea_800: 800 IFVE%=16ANDN1%=26THENA=USR2(19):GOTO36  ==> [Dormitorio
;   de la venta] Si EXAMINAR y CAMA: dice el mensaje 19 <<Parece muy comoda.>>
;   0x8fb5..0x8fd6  (33 bytes)
DATA_linea_800:
	defb 0d6h,08fh,020h,003h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8fb5  .. ..VE%....N1%.
	defb 00fh,01ah,0dah,041h,0efh,0ddh,013h,028h,00fh,013h,029h,03ah,089h,00eh,024h,000h	; 8fc5  ...A...(..):..$.
	defb 000h	; 8fd5

; ----------------------------------------------------------------------
; DATOS linea_801: 801 IFVE%=16ANDN1%=61THENA=USR2(22):GOTO36  ==> [Dormitorio
;   de la venta] Si EXAMINAR y CORTINAS: dice el mensaje 22 <<Son de seda.>>
;   0x8fd6..0x8ff7  (33 bytes)
DATA_linea_801:
	defb 0f7h,08fh,021h,003h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8fd6  ..!..VE%....N1%.
	defb 00fh,03dh,0dah,041h,0efh,0ddh,013h,028h,00fh,016h,029h,03ah,089h,00eh,024h,000h	; 8fe6  .=.A...(..):..$.
	defb 000h	; 8ff6

; ----------------------------------------------------------------------
; DATOS linea_802: 802 IFVE%=2THENHA%=9:GOTO80  ==> [Dormitorio de la venta]
;   Si SUR: va al sitio 9
;   0x8ff7..0x900d  (22 bytes)
DATA_linea_802:
	defb 00dh,090h,022h,003h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,01ah	; 8ff7  .."..VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 9007

; ----------------------------------------------------------------------
; DATOS linea_803: 803 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x900d..0x9016  (9 bytes)
DATA_linea_803:
	defb 016h,090h,023h,003h,089h,00eh,027h,000h,000h	; 900d  ..#...'..

; ----------------------------------------------------------------------
; DATOS linea_900: 900
;   M%=26:GOSUB93:IFVE%=2ANDM%THENA=USR2(121):GOSUB96:HA%=10:GOTO80  ==>
;   [Pasillo de la antorcha] Si SUR y la marca 26 (la cerradura arreglada):
;   dice el mensaje 121 <<Anochece.>>; espera; va al sitio 10
;   0x9016..0x9049  (51 bytes)
DATA_linea_900:
	defb 049h,090h,084h,003h,04dh,025h,0efh,00fh,01ah,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9016  I...M%...:..].:.
	defb 056h,045h,025h,0efh,013h,0f6h,04dh,025h,0dah,041h,0efh,0ddh,013h,028h,00fh,079h	; 9026  VE%...M%.A...(.y
	defb 029h,03ah,08dh,00eh,060h,000h,03ah,048h,041h,025h,0efh,00fh,00ah,03ah,089h,00eh	; 9036  ):..`.:HA%...:..
	defb 050h,000h,000h	; 9046

; ----------------------------------------------------------------------
; DATOS linea_901: 901 IFVE%=2ANDM%=0THENA=USR2(35):GOTO36  ==> [Pasillo de la
;   antorcha] Si SUR y no la marca 26 (la cerradura arreglada): dice el
;   mensaje 35 <<La puerta esta cerrada.>>
;   0x9049..0x9067  (30 bytes)
DATA_linea_901:
	defb 067h,090h,085h,003h,08bh,056h,045h,025h,0efh,013h,0f6h,04dh,025h,0efh,011h,0dah	; 9049  g....VE%...M%...
	defb 041h,0efh,0ddh,013h,028h,00fh,023h,029h,03ah,089h,00eh,024h,000h,000h	; 9059  A...(.#):..$..

; ----------------------------------------------------------------------
; DATOS linea_902: 902
;   M%=26:GOSUB93:IFVE%=20ANDN1%=23ANDM%=0THENA=USR2(89):GOTO36  ==> [Pasillo
;   de la antorcha] Si ABRIR y PORTALON y no la marca 26 (la cerradura
;   arreglada): dice el mensaje 89 <<Tiene la cerradura estropeada.>>
;   0x9067..0x9098  (49 bytes)
DATA_linea_902:
	defb 098h,090h,086h,003h,04dh,025h,0efh,00fh,01ah,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9067  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh,00fh,017h,0f6h,04dh,025h	; 9077  VE%....N1%....M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,059h,029h,03ah,089h,00eh,024h,000h	; 9087  ...A...(.Y):..$.
	defb 000h	; 9097

; ----------------------------------------------------------------------
; DATOS linea_903: 903 IFVE%=16ANDN1%=53ANDM%=0THENA=USR2(90):GOTO36  ==>
;   [Pasillo de la antorcha] Si EXAMINAR y CERRADURA y no la marca 26 (la
;   cerradura arreglada): dice el mensaje 90 <<Quizas se arregle de un buen
;   golpe.>>
;   0x9098..0x90be  (38 bytes)
DATA_linea_903:
	defb 0beh,090h,087h,003h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9098  .....VE%....N1%.
	defb 00fh,035h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,05ah,029h	; 90a8  .5.M%...A...(.Z)
	defb 03ah,089h,00eh,024h,000h,000h	; 90b8

; ----------------------------------------------------------------------
; DATOS linea_904: 904
;   M%=26:GOSUB93:OB%=13:GOSUB98:IFVE%=36AND(N1%=23ORN1%=53)ANDM%=0ANDA%=0THENA=USR2(39):GOTO36
;   ==> [Pasillo de la antorcha] Si ARREGLAR y (PORTALON o CERRADURA) y no la
;   marca 26 (la cerradura arreglada) y no tienes o ves UN MARTILLO: dice el
;   mensaje 39 <<Necesitas algun instrumento.>>
;   0x90be..0x9109  (75 bytes)
DATA_linea_904:
	defb 009h,091h,088h,003h,04dh,025h,0efh,00fh,01ah,03ah,08dh,00eh,05dh,000h,03ah,04fh	; 90be  ....M%...:..].:O
	defb 042h,025h,0efh,00fh,00dh,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h,0efh	; 90ce  B%...:..b.:.VE%.
	defb 00fh,024h,0f6h,028h,04eh,031h,025h,0efh,00fh,017h,0f7h,04eh,031h,025h,0efh,00fh	; 90de  .$.(N1%....N1%..
	defb 035h,029h,0f6h,04dh,025h,0efh,011h,0f6h,041h,025h,0efh,011h,0dah,041h,0efh,0ddh	; 90ee  5).M%...A%...A..
	defb 013h,028h,00fh,027h,029h,03ah,089h,00eh,024h,000h,000h	; 90fe  .(.'):..$..

; ----------------------------------------------------------------------
; DATOS linea_905: 905
;   IFVE%=36AND(N1%=23ORN1%=53)ANDM%=0ANDA%THENM%=26:GOSUB94:A=USR2(38):GOTO36
;   ==> [Pasillo de la antorcha] Si ARREGLAR y (PORTALON o CERRADURA) y no la
;   marca 26 (la cerradura arreglada) y tienes o ves UN MARTILLO: pone la
;   marca 26 (la cerradura arreglada); dice el mensaje 38 <<Abres la puerta.>>
;   0x9109..0x9146  (61 bytes)
DATA_linea_905:
	defb 046h,091h,089h,003h,08bh,056h,045h,025h,0efh,00fh,024h,0f6h,028h,04eh,031h,025h	; 9109  F....VE%..$.(N1%
	defb 0efh,00fh,017h,0f7h,04eh,031h,025h,0efh,00fh,035h,029h,0f6h,04dh,025h,0efh,011h	; 9119  ....N1%..5).M%..
	defb 0f6h,041h,025h,0dah,04dh,025h,0efh,00fh,01ah,03ah,08dh,00eh,05eh,000h,03ah,041h	; 9129  .A%.M%...:..^.:A
	defb 0efh,0ddh,013h,028h,00fh,026h,029h,03ah,089h,00eh,024h,000h,000h	; 9139  ...(.&):..$..

; ----------------------------------------------------------------------
; DATOS linea_906: 906
;   M%=26:GOSUB93:IFVE%=36AND(N1%=23ORN1%=53)ANDM%THENA=USR2(38):GOTO36  ==>
;   [Pasillo de la antorcha] Si ARREGLAR y (PORTALON o CERRADURA) y la marca
;   26 (la cerradura arreglada): dice el mensaje 38 <<Abres la puerta.>>
;   0x9146..0x917e  (56 bytes)
DATA_linea_906:
	defb 07eh,091h,08ah,003h,04dh,025h,0efh,00fh,01ah,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9146  ~...M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,024h,0f6h,028h,04eh,031h,025h,0efh,00fh,017h,0f7h,04eh	; 9156  VE%..$.(N1%....N
	defb 031h,025h,0efh,00fh,035h,029h,0f6h,04dh,025h,0dah,041h,0efh,0ddh,013h,028h,00fh	; 9166  1%..5).M%.A...(.
	defb 026h,029h,03ah,089h,00eh,024h,000h,000h	; 9176  &):..$..

; ----------------------------------------------------------------------
; DATOS linea_907: 907 IFVE%=16ANDN1%=73THENA=USR2(36):GOTO36  ==> [Pasillo de
;   la antorcha] Si EXAMINAR y ANTORCHA: dice el mensaje 36 <<Da mucha luz.>>
;   0x917e..0x919f  (33 bytes)
DATA_linea_907:
	defb 09fh,091h,08bh,003h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 917e  .....VE%....N1%.
	defb 00fh,049h,0dah,041h,0efh,0ddh,013h,028h,00fh,024h,029h,03ah,089h,00eh,024h,000h	; 918e  .I.A...(.$):..$.
	defb 000h	; 919e

; ----------------------------------------------------------------------
; DATOS linea_908: 908 IFVE%=7ANDN1%=73THENA=USR2(37):GOTO36  ==> [Pasillo de
;   la antorcha] Si COGER y ANTORCHA: dice el mensaje 37 <<Es parte de la
;   decoracion.>>
;   0x919f..0x91bf  (32 bytes)
DATA_linea_908:
	defb 0bfh,091h,08ch,003h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 919f  .....VE%...N1%..
	defb 049h,0dah,041h,0efh,0ddh,013h,028h,00fh,025h,029h,03ah,089h,00eh,024h,000h,000h	; 91af  I.A...(.%):..$..

; ----------------------------------------------------------------------
; DATOS linea_909: 909 IFVE%=1THENHA%=8:GOTO80  ==> [Pasillo de la antorcha]
;   Si NORTE: va al sitio 8
;   0x91bf..0x91d5  (22 bytes)
DATA_linea_909:
	defb 0d5h,091h,08dh,003h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,019h	; 91bf  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 91cf

; ----------------------------------------------------------------------
; DATOS linea_910: 910 IFVE%=3THENHA%=12:GOTO80  ==> [Pasillo de la antorcha]
;   Si ESTE: va al sitio 12
;   0x91d5..0x91ec  (23 bytes)
DATA_linea_910:
	defb 0ech,091h,08eh,003h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 91d5  .....VE%...HA%..
	defb 00ch,03ah,089h,00eh,050h,000h,000h	; 91e5

; ----------------------------------------------------------------------
; DATOS linea_911: 911 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x91ec..0x91f5  (9 bytes)
DATA_linea_911:
	defb 0f5h,091h,08fh,003h,089h,00eh,027h,000h,000h	; 91ec  ......'..

; ----------------------------------------------------------------------
; DATOS linea_1000: 1000 IFVE%=16THENA=USR2(251):GOTO36  ==> [El patio] Si
;   EXAMINAR: dice el mensaje 251 <<Esta muy oscuro. No puedo ver.>>
;   0x91f5..0x920f  (26 bytes)
DATA_linea_1000:
	defb 00fh,092h,0e8h,003h,08bh,056h,045h,025h,0efh,00fh,010h,0dah,041h,0efh,0ddh,013h	; 91f5  .....VE%....A...
	defb 028h,00fh,0fbh,029h,03ah,089h,00eh,024h,000h,000h	; 9205  (..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1001: 1001
;   M%=23:GOSUB93:OB%=10:GOSUB98:A1%=A%:OB%=12:GOSUB98:IFVE%=28ANDN1%=10ANDM%=0ANDA%ANDA1%THENM%=6:GOSUB94:M%=23:GOSUB94:A=USR2(91):GOTO36
;   ==> [El patio] Si VELAR y ARMAS y no la marca 23 (armado caballero) y
;   tienes o ves UNA VELA y tienes o ves UNA ESPADA: pone la marca 6 (armado
;   caballero (pista)); pone la marca 23 (armado caballero); dice el mensaje
;   91 <<Ya eres todo un caballero.>>
;   0x920f..0x927b  (108 bytes)
DATA_linea_1001:
	defb 07bh,092h,0e9h,003h,04dh,025h,0efh,00fh,017h,03ah,08dh,00eh,05dh,000h,03ah,04fh	; 920f  {...M%...:..].:O
	defb 042h,025h,0efh,00fh,00ah,03ah,08dh,00eh,062h,000h,03ah,041h,031h,025h,0efh,041h	; 921f  B%...:..b.:A1%.A
	defb 025h,03ah,04fh,042h,025h,0efh,00fh,00ch,03ah,08dh,00eh,062h,000h,03ah,08bh,056h	; 922f  %:OB%...:..b.:.V
	defb 045h,025h,0efh,00fh,01ch,0f6h,04eh,031h,025h,0efh,00fh,00ah,0f6h,04dh,025h,0efh	; 923f  E%....N1%....M%.
	defb 011h,0f6h,041h,025h,0f6h,041h,031h,025h,0dah,04dh,025h,0efh,017h,03ah,08dh,00eh	; 924f  ..A%.A1%.M%..:..
	defb 05eh,000h,03ah,04dh,025h,0efh,00fh,017h,03ah,08dh,00eh,05eh,000h,03ah,041h,0efh	; 925f  ^.:M%...:..^.:A.
	defb 0ddh,013h,028h,00fh,05bh,029h,03ah,089h,00eh,024h,000h,000h	; 926f  ..(.[):..$..

; ----------------------------------------------------------------------
; DATOS linea_1002: 1002 M%=23:GOSUB93:IFVE%=28ANDM%THENA=USR2(92):GOTO36  ==>
;   [El patio] Si VELAR y la marca 23 (armado caballero): dice el mensaje 92
;   <<Ya lo has hecho antes.>>
;   0x927b..0x92a3  (40 bytes)
DATA_linea_1002:
	defb 0a3h,092h,0eah,003h,04dh,025h,0efh,00fh,017h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 927b  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,01ch,0f6h,04dh,025h,0dah,041h,0efh,0ddh,013h,028h,00fh	; 928b  VE%....M%.A...(.
	defb 05ch,029h,03ah,089h,00eh,024h,000h,000h	; 929b  \):..$..

; ----------------------------------------------------------------------
; DATOS linea_1003: 1003
;   IFVE%=28ANDN1%=10ANDM%=0ANDA1%ANDA%=0THENA=USR2(93):A=USR2(94):GOTO92  ==>
;   [El patio] Si VELAR y ARMAS y no la marca 23 (armado caballero) y tienes o
;   ves UNA ESPADA y no A% (la linea 93 lo acaba de dejar en 7): dice el
;   mensaje 93 <<Intentas velar las armas pero te entra un gran cansancio y te
;   quedas dormido.>>; dice el mensaje 94 <<Un buen caballero no se puede
;   quedar dormido.>>; se acaba la partida
;   0x92a3..0x92db  (56 bytes)
DATA_linea_1003:
	defb 0dbh,092h,0ebh,003h,08bh,056h,045h,025h,0efh,00fh,01ch,0f6h,04eh,031h,025h,0efh	; 92a3  .....VE%....N1%.
	defb 00fh,00ah,0f6h,04dh,025h,0efh,011h,0f6h,041h,031h,025h,0f6h,041h,025h,0efh,011h	; 92b3  ...M%...A1%.A%..
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,05dh,029h,03ah,041h,0efh,0ddh,013h,028h,00fh	; 92c3  .A...(.]):A...(.
	defb 05eh,029h,03ah,089h,00eh,05ch,000h,000h	; 92d3  ^):..\..

; ----------------------------------------------------------------------
; DATOS linea_1004: 1004 IFVE%=27THENA=USR2(94):GOTO92  ==> [El patio] Si
;   DORMIR: dice el mensaje 94 <<Un buen caballero no se puede quedar
;   dormido.>>; se acaba la partida
;   0x92db..0x92f5  (26 bytes)
DATA_linea_1004:
	defb 0f5h,092h,0ech,003h,08bh,056h,045h,025h,0efh,00fh,01bh,0dah,041h,0efh,0ddh,013h	; 92db  .....VE%....A...
	defb 028h,00fh,05eh,029h,03ah,089h,00eh,05ch,000h,000h	; 92eb  (.^):..\..

; ----------------------------------------------------------------------
; DATOS linea_1005: 1005
;   IFVE%=28ANDN1%=10ANDM%=0ANDA1%=0ANDA%THENA=USR2(95):GOTO36  ==> [El patio]
;   Si VELAR y ARMAS y no la marca 23 (armado caballero) y no tienes o ves UNA
;   ESPADA y A% (la linea 93 lo acaba de dejar en 7): dice el mensaje 95 <<No
;   tengo armas para velar.>>
;   0x92f5..0x9324  (47 bytes)
DATA_linea_1005:
	defb 024h,093h,0edh,003h,08bh,056h,045h,025h,0efh,00fh,01ch,0f6h,04eh,031h,025h,0efh	; 92f5  $....VE%....N1%.
	defb 00fh,00ah,0f6h,04dh,025h,0efh,011h,0f6h,041h,031h,025h,0efh,011h,0f6h,041h,025h	; 9305  ...M%...A1%...A%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,05fh,029h,03ah,089h,00eh,024h,000h,000h	; 9315  .A...(._):..$..

; ----------------------------------------------------------------------
; DATOS linea_1006: 1006 IFVE%=1THENA=USR2(122):GOSUB96:HA%=9:GOTO80  ==> [El
;   patio] Si NORTE: dice el mensaje 122 <<Amanece.>>; espera; va al sitio 9
;   0x9324..0x9348  (36 bytes)
DATA_linea_1006:
	defb 048h,093h,0eeh,003h,08bh,056h,045h,025h,0efh,012h,0dah,041h,0efh,0ddh,013h,028h	; 9324  H....VE%...A...(
	defb 00fh,07ah,029h,03ah,08dh,00eh,060h,000h,03ah,048h,041h,025h,0efh,01ah,03ah,089h	; 9334  .z):..`.:HA%..:.
	defb 00eh,050h,000h,000h	; 9344

; ----------------------------------------------------------------------
; DATOS linea_1007: 1007 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9348..0x9351  (9 bytes)
DATA_linea_1007:
	defb 051h,093h,0efh,003h,089h,00eh,027h,000h,000h	; 9348  Q.....'..

; ----------------------------------------------------------------------
; DATOS linea_1200: 1200 IFVE%=16ANDN1%=49THENA=USR2(36):GOTO36  ==>
;   [Recibidor de la venta] Si EXAMINAR y CANDELABRO: dice el mensaje 36 <<Da
;   mucha luz.>>
;   0x9351..0x9372  (33 bytes)
DATA_linea_1200:
	defb 072h,093h,0b0h,004h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9351  r....VE%....N1%.
	defb 00fh,031h,0dah,041h,0efh,0ddh,013h,028h,00fh,024h,029h,03ah,089h,00eh,024h,000h	; 9361  .1.A...(.$):..$.
	defb 000h	; 9371

; ----------------------------------------------------------------------
; DATOS linea_1201: 1201 IFVE%=7ANDN1%=49THENA=USR2(37):GOTO36  ==> [Recibidor
;   de la venta] Si COGER y CANDELABRO: dice el mensaje 37 <<Es parte de la
;   decoracion.>>
;   0x9372..0x9392  (32 bytes)
DATA_linea_1201:
	defb 092h,093h,0b1h,004h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 9372  .....VE%...N1%..
	defb 031h,0dah,041h,0efh,0ddh,013h,028h,00fh,025h,029h,03ah,089h,00eh,024h,000h,000h	; 9382  1.A...(.%):..$..

; ----------------------------------------------------------------------
; DATOS linea_1202: 1202 IFVE%=2THENHA%=13:GOTO80  ==> [Recibidor de la venta]
;   Si SUR: va al sitio 13
;   0x9392..0x93a9  (23 bytes)
DATA_linea_1202:
	defb 0a9h,093h,0b2h,004h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9392  .....VE%...HA%..
	defb 00dh,03ah,089h,00eh,050h,000h,000h	; 93a2

; ----------------------------------------------------------------------
; DATOS linea_1203: 1203 IFVE%=3THENHA%=26:GOTO80  ==> [Recibidor de la venta]
;   Si ESTE: va al sitio 26
;   0x93a9..0x93c0  (23 bytes)
DATA_linea_1203:
	defb 0c0h,093h,0b3h,004h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 93a9  .....VE%...HA%..
	defb 01ah,03ah,089h,00eh,050h,000h,000h	; 93b9

; ----------------------------------------------------------------------
; DATOS linea_1204: 1204 IFVE%=4THENHA%=9:GOTO80  ==> [Recibidor de la venta]
;   Si OESTE: va al sitio 9
;   0x93c0..0x93d6  (22 bytes)
DATA_linea_1204:
	defb 0d6h,093h,0b4h,004h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,01ah	; 93c0  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 93d0

; ----------------------------------------------------------------------
; DATOS linea_1205: 1205 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x93d6..0x93df  (9 bytes)
DATA_linea_1205:
	defb 0dfh,093h,0b5h,004h,089h,00eh,027h,000h,000h	; 93d6  ......'..

; ----------------------------------------------------------------------
; DATOS linea_1300: 1300 IFVE%=16ANDN1%=29THENA=USR2(43):GOTO36  ==> [Comedor
;   de la venta] Si EXAMINAR y MESA: dice el mensaje 43 <<Es de madera de
;   pino.>>
;   0x93df..0x9400  (33 bytes)
DATA_linea_1300:
	defb 000h,094h,014h,005h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 93df  .....VE%....N1%.
	defb 00fh,01dh,0dah,041h,0efh,0ddh,013h,028h,00fh,02bh,029h,03ah,089h,00eh,024h,000h	; 93ef  ...A...(.+):..$.
	defb 000h	; 93ff

; ----------------------------------------------------------------------
; DATOS linea_1301: 1301 IFVE%=1THENHA%=12:GOTO80  ==> [Comedor de la venta]
;   Si NORTE: va al sitio 12
;   0x9400..0x9417  (23 bytes)
DATA_linea_1301:
	defb 017h,094h,015h,005h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9400  .....VE%...HA%..
	defb 00ch,03ah,089h,00eh,050h,000h,000h	; 9410

; ----------------------------------------------------------------------
; DATOS linea_1302: 1302 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9417..0x9420  (9 bytes)
DATA_linea_1302:
	defb 020h,094h,016h,005h,089h,00eh,027h,000h,000h	; 9417   .....'..

; ----------------------------------------------------------------------
; DATOS linea_1400: 1400 IFVE%=16ANDN1%=26THENA=USR2(19):GOTO36  ==>
;   [Dormitorio de la posada] Si EXAMINAR y CAMA: dice el mensaje 19 <<Parece
;   muy comoda.>>
;   0x9420..0x9441  (33 bytes)
DATA_linea_1400:
	defb 041h,094h,078h,005h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9420  A.x..VE%....N1%.
	defb 00fh,01ah,0dah,041h,0efh,0ddh,013h,028h,00fh,013h,029h,03ah,089h,00eh,024h,000h	; 9430  ...A...(..):..$.
	defb 000h	; 9440

; ----------------------------------------------------------------------
; DATOS linea_1401: 1401 IFVE%=16ANDN1%=61THENA=USR2(22):GOTO36  ==>
;   [Dormitorio de la posada] Si EXAMINAR y CORTINAS: dice el mensaje 22 <<Son
;   de seda.>>
;   0x9441..0x9462  (33 bytes)
DATA_linea_1401:
	defb 062h,094h,079h,005h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9441  b.y..VE%....N1%.
	defb 00fh,03dh,0dah,041h,0efh,0ddh,013h,028h,00fh,016h,029h,03ah,089h,00eh,024h,000h	; 9451  .=.A...(..):..$.
	defb 000h	; 9461

; ----------------------------------------------------------------------
; DATOS linea_1402: 1402 IFVE%=16ANDN1%=40THENA=USR2(42):GOTO36  ==>
;   [Dormitorio de la posada] Si EXAMINAR y ESCUDO: dice el mensaje 42 <<Es un
;   escudo del siglo XII.>>
;   0x9462..0x9483  (33 bytes)
DATA_linea_1402:
	defb 083h,094h,07ah,005h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9462  ..z..VE%....N1%.
	defb 00fh,028h,0dah,041h,0efh,0ddh,013h,028h,00fh,02ah,029h,03ah,089h,00eh,024h,000h	; 9472  .(.A...(.*):..$.
	defb 000h	; 9482

; ----------------------------------------------------------------------
; DATOS linea_1403: 1403 IFVE%=7AND(N1%=40ORN1%=74)THENA=USR2(37):GOTO36  ==>
;   [Dormitorio de la posada] Si COGER y (ESCUDO o HACHA): dice el mensaje 37
;   <<Es parte de la decoracion.>>
;   0x9483..0x94ac  (41 bytes)
DATA_linea_1403:
	defb 0ach,094h,07bh,005h,08bh,056h,045h,025h,0efh,018h,0f6h,028h,04eh,031h,025h,0efh	; 9483  ..{..VE%...(N1%.
	defb 00fh,028h,0f7h,04eh,031h,025h,0efh,00fh,04ah,029h,0dah,041h,0efh,0ddh,013h,028h	; 9493  .(.N1%..J).A...(
	defb 00fh,025h,029h,03ah,089h,00eh,024h,000h,000h	; 94a3  .%):..$..

; ----------------------------------------------------------------------
; DATOS linea_1404: 1404 IFVE%=3THENHA%=15:GOTO80  ==> [Dormitorio de la
;   posada] Si ESTE: va al sitio 15
;   0x94ac..0x94c3  (23 bytes)
DATA_linea_1404:
	defb 0c3h,094h,07ch,005h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 94ac  ..|..VE%...HA%..
	defb 00fh,03ah,089h,00eh,050h,000h,000h	; 94bc

; ----------------------------------------------------------------------
; DATOS linea_1405: 1405 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x94c3..0x94cc  (9 bytes)
DATA_linea_1405:
	defb 0cch,094h,07dh,005h,089h,00eh,027h,000h,000h	; 94c3  ..}...'..

; ----------------------------------------------------------------------
; DATOS linea_1500: 1500 IFVE%=16ANDN1%=73THENA=USR2(36):GOTO36  ==> [El
;   rellano] Si EXAMINAR y ANTORCHA: dice el mensaje 36 <<Da mucha luz.>>
;   0x94cc..0x94ed  (33 bytes)
DATA_linea_1500:
	defb 0edh,094h,0dch,005h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 94cc  .....VE%....N1%.
	defb 00fh,049h,0dah,041h,0efh,0ddh,013h,028h,00fh,024h,029h,03ah,089h,00eh,024h,000h	; 94dc  .I.A...(.$):..$.
	defb 000h	; 94ec

; ----------------------------------------------------------------------
; DATOS linea_1501: 1501 IFVE%=7ANDN1%=73THENA=USR2(37):GOTO36  ==> [El
;   rellano] Si COGER y ANTORCHA: dice el mensaje 37 <<Es parte de la
;   decoracion.>>
;   0x94ed..0x950d  (32 bytes)
DATA_linea_1501:
	defb 00dh,095h,0ddh,005h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 94ed  .....VE%...N1%..
	defb 049h,0dah,041h,0efh,0ddh,013h,028h,00fh,025h,029h,03ah,089h,00eh,024h,000h,000h	; 94fd  I.A...(.%):..$..

; ----------------------------------------------------------------------
; DATOS linea_1502: 1502 IFVE%=6THENHA%=17:GOTO80  ==> [El rellano] Si BAJAR:
;   va al sitio 17
;   0x950d..0x9524  (23 bytes)
DATA_linea_1502:
	defb 024h,095h,0deh,005h,08bh,056h,045h,025h,0efh,017h,0dah,048h,041h,025h,0efh,00fh	; 950d  $....VE%...HA%..
	defb 011h,03ah,089h,00eh,050h,000h,000h	; 951d

; ----------------------------------------------------------------------
; DATOS linea_1503: 1503 IFVE%=3THENHA%=16:GOTO80  ==> [El rellano] Si ESTE:
;   va al sitio 16
;   0x9524..0x953b  (23 bytes)
DATA_linea_1503:
	defb 03bh,095h,0dfh,005h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 9524  ;....VE%...HA%..
	defb 010h,03ah,089h,00eh,050h,000h,000h	; 9534

; ----------------------------------------------------------------------
; DATOS linea_1504: 1504 IFVE%=4THENHA%=14:GOTO80  ==> [El rellano] Si OESTE:
;   va al sitio 14
;   0x953b..0x9552  (23 bytes)
DATA_linea_1504:
	defb 052h,095h,0e0h,005h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 953b  R....VE%...HA%..
	defb 00eh,03ah,089h,00eh,050h,000h,000h	; 954b

; ----------------------------------------------------------------------
; DATOS linea_1505: 1505 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9552..0x955b  (9 bytes)
DATA_linea_1505:
	defb 05bh,095h,0e1h,005h,089h,00eh,027h,000h,000h	; 9552  [.....'..

; ----------------------------------------------------------------------
; DATOS linea_1600: 1600
;   M%=22:GOSUB93:M1%=M%:M%=23:GOSUB93:OB%=11:GOSUB98:IFVE%=23ANDN1%=50ANDA%ANDM1%=0THENM%=22:GOSUB94:A=USR2(70):GOTO36
;   ==> [La bodega] Si LUCHAR y ODRES y tienes o ves UNA BOTELLA y no la marca
;   22 (la botella llena): pone la marca 22 (la botella llena); dice el
;   mensaje 70 <<Has llenado la botella.>>
;   0x955b..0x95b9  (94 bytes)
DATA_linea_1600:
	defb 0b9h,095h,040h,006h,04dh,025h,0efh,00fh,016h,03ah,08dh,00eh,05dh,000h,03ah,04dh	; 955b  ..@.M%...:..].:M
	defb 031h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,017h,03ah,08dh,00eh,05dh,000h	; 956b  1%.M%:M%...:..].
	defb 03ah,04fh,042h,025h,0efh,00fh,00bh,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h	; 957b  :OB%...:..b.:.VE
	defb 025h,0efh,00fh,017h,0f6h,04eh,031h,025h,0efh,00fh,032h,0f6h,041h,025h,0f6h,04dh	; 958b  %....N1%..2.A%.M
	defb 031h,025h,0efh,011h,0dah,04dh,025h,0efh,00fh,016h,03ah,08dh,00eh,05eh,000h,03ah	; 959b  1%...M%...:..^.:
	defb 041h,0efh,0ddh,013h,028h,00fh,046h,029h,03ah,089h,00eh,024h,000h,000h	; 95ab  A...(.F):..$..

; ----------------------------------------------------------------------
; DATOS linea_1601: 1601 IFVE%=16ANDN1%=50THENA=USR2(71):GOTO36  ==> [La
;   bodega] Si EXAMINAR y ODRES: dice el mensaje 71 <<Son de vino.>>
;   0x95b9..0x95da  (33 bytes)
DATA_linea_1601:
	defb 0dah,095h,041h,006h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 95b9  ..A..VE%....N1%.
	defb 00fh,032h,0dah,041h,0efh,0ddh,013h,028h,00fh,047h,029h,03ah,089h,00eh,024h,000h	; 95c9  .2.A...(.G):..$.
	defb 000h	; 95d9

; ----------------------------------------------------------------------
; DATOS linea_1602: 1602 IFVE%=16ANDN1%=51THENA=USR2(72):GOTO36  ==> [La
;   bodega] Si EXAMINAR y VINO: dice el mensaje 72 <<Rioja de antigua
;   cosecha.>>
;   0x95da..0x95fb  (33 bytes)
DATA_linea_1602:
	defb 0fbh,095h,042h,006h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 95da  ..B..VE%....N1%.
	defb 00fh,033h,0dah,041h,0efh,0ddh,013h,028h,00fh,048h,029h,03ah,089h,00eh,024h,000h	; 95ea  .3.A...(.H):..$.
	defb 000h	; 95fa

; ----------------------------------------------------------------------
; DATOS linea_1603: 1603 IFVE%=26ANDN1%=51THENA=USR2(73):GOTO36  ==> [La
;   bodega] Si BEBER y VINO: dice el mensaje 73 <<Te podrias emborrachar>>
;   0x95fb..0x961c  (33 bytes)
DATA_linea_1603:
	defb 01ch,096h,043h,006h,08bh,056h,045h,025h,0efh,00fh,01ah,0f6h,04eh,031h,025h,0efh	; 95fb  ..C..VE%....N1%.
	defb 00fh,033h,0dah,041h,0efh,0ddh,013h,028h,00fh,049h,029h,03ah,089h,00eh,024h,000h	; 960b  .3.A...(.I):..$.
	defb 000h	; 961b

; ----------------------------------------------------------------------
; DATOS linea_1604: 1604
;   M%=23:GOSUB93:OB%=11:GOSUB98:IFVE%=23ANDN1%=50ANDM%ANDA%=0THENA=USR2(74):GOTO36
;   ==> [La bodega] Si LUCHAR y ODRES y la marca 23 (armado caballero) y no
;   tienes o ves UNA BOTELLA: dice el mensaje 74 <<El vino se esparce por la
;   habitacion ya que no tienes ningun recipiente.>>
;   0x961c..0x965c  (64 bytes)
DATA_linea_1604:
	defb 05ch,096h,044h,006h,04dh,025h,0efh,00fh,017h,03ah,08dh,00eh,05dh,000h,03ah,04fh	; 961c  \.D.M%...:..].:O
	defb 042h,025h,0efh,00fh,00bh,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h,0efh	; 962c  B%...:..b.:.VE%.
	defb 00fh,017h,0f6h,04eh,031h,025h,0efh,00fh,032h,0f6h,04dh,025h,0f6h,041h,025h,0efh	; 963c  ...N1%..2.M%.A%.
	defb 011h,0dah,041h,0efh,0ddh,013h,028h,00fh,04ah,029h,03ah,089h,00eh,024h,000h,000h	; 964c  ..A...(.J):..$..

; ----------------------------------------------------------------------
; DATOS linea_1605: 1605 IFVE%=22ANDN1%=50THENA=USR2(75):GOTO36  ==> [La
;   bodega] Si ROMPER y ODRES: dice el mensaje 75 <<Piensa que tu crees que
;   son bandidos.>>
;   0x965c..0x967d  (33 bytes)
DATA_linea_1605:
	defb 07dh,096h,045h,006h,08bh,056h,045h,025h,0efh,00fh,016h,0f6h,04eh,031h,025h,0efh	; 965c  }.E..VE%....N1%.
	defb 00fh,032h,0dah,041h,0efh,0ddh,013h,028h,00fh,04bh,029h,03ah,089h,00eh,024h,000h	; 966c  .2.A...(.K):..$.
	defb 000h	; 967c

; ----------------------------------------------------------------------
; DATOS linea_1606: 1606 IFVE%=4THENHA%=15:GOTO80  ==> [La bodega] Si OESTE:
;   va al sitio 15
;   0x967d..0x9694  (23 bytes)
DATA_linea_1606:
	defb 094h,096h,046h,006h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 967d  ..F..VE%...HA%..
	defb 00fh,03ah,089h,00eh,050h,000h,000h	; 968d

; ----------------------------------------------------------------------
; DATOS linea_1607: 1607 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9694..0x969d  (9 bytes)
DATA_linea_1607:
	defb 09dh,096h,047h,006h,089h,00eh,027h,000h,000h	; 9694  ..G...'..

; ----------------------------------------------------------------------
; DATOS linea_1700: 1700
;   M%=21:GOSUB93:IFVE%=16ANDN1%=49ANDM%=0THENA=USR2(67):GOTO36  ==> [La
;   escalera] Si EXAMINAR y CANDELABRO y no la marca 21 (la vela cogida): dice
;   el mensaje 67 <<Una de sus velas esta suelta.>>
;   0x969d..0x96ce  (49 bytes)
DATA_linea_1700:
	defb 0ceh,096h,0a4h,006h,04dh,025h,0efh,00fh,015h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 969d  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,031h,0f6h,04dh,025h	; 96ad  VE%....N1%..1.M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,043h,029h,03ah,089h,00eh,024h,000h	; 96bd  ...A...(.C):..$.
	defb 000h	; 96cd

; ----------------------------------------------------------------------
; DATOS linea_1701: 1701
;   IFVE%=7ANDN1%=12ANDM%=0THENOB%=12:RD%=17:GOSUB77:M%=21:GOSUB94:A=USR3(12):A=USR2(254):GOTO36
;   ==> [La escalera] Si COGER y VELA y no la marca 21 (la vela cogida): UNA
;   VELA pasa a el sitio 17; pone la marca 21 (la vela cogida); coge UNA VELA;
;   dice el mensaje 254 <<Muy bien.>>
;   0x96ce..0x971a  (76 bytes)
DATA_linea_1701:
	defb 01ah,097h,0a5h,006h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 96ce  .....VE%...N1%..
	defb 00ch,0f6h,04dh,025h,0efh,011h,0dah,04fh,042h,025h,0efh,00fh,00ch,03ah,052h,044h	; 96de  ..M%...OB%...:RD
	defb 025h,0efh,00fh,011h,03ah,08dh,00eh,04dh,000h,03ah,04dh,025h,0efh,00fh,015h,03ah	; 96ee  %...:..M.:M%...:
	defb 08dh,00eh,05eh,000h,03ah,041h,0efh,0ddh,014h,028h,00fh,00ch,029h,03ah,041h,0efh	; 96fe  ..^.:A...(..):A.
	defb 0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; 970e  ..(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1702: 1702 IFVE%=7ANDN1%=49THENA=USR2(37):GOTO36  ==> [La
;   escalera] Si COGER y CANDELABRO: dice el mensaje 37 <<Es parte de la
;   decoracion.>>
;   0x971a..0x973a  (32 bytes)
DATA_linea_1702:
	defb 03ah,097h,0a6h,006h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 971a  :....VE%...N1%..
	defb 031h,0dah,041h,0efh,0ddh,013h,028h,00fh,025h,029h,03ah,089h,00eh,024h,000h,000h	; 972a  1.A...(.%):..$..

; ----------------------------------------------------------------------
; DATOS linea_1704: 1704 IFVE%=16ANDN1%=12THENA=USR2(36):GOTO36  ==> [La
;   escalera] Si EXAMINAR y VELA: dice el mensaje 36 <<Da mucha luz.>>
;   0x973a..0x975b  (33 bytes)
DATA_linea_1704:
	defb 05bh,097h,0a8h,006h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 973a  [....VE%....N1%.
	defb 00fh,00ch,0dah,041h,0efh,0ddh,013h,028h,00fh,024h,029h,03ah,089h,00eh,024h,000h	; 974a  ...A...(.$):..$.
	defb 000h	; 975a

; ----------------------------------------------------------------------
; DATOS linea_1705: 1705 IFVE%=16ANDN1%=24THENA=USR2(106):GOTO36  ==> [La
;   escalera] Si EXAMINAR y ESCALERA: dice el mensaje 106 <<Conduce al piso
;   superior.>>
;   0x975b..0x977c  (33 bytes)
DATA_linea_1705:
	defb 07ch,097h,0a9h,006h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 975b  |....VE%....N1%.
	defb 00fh,018h,0dah,041h,0efh,0ddh,013h,028h,00fh,06ah,029h,03ah,089h,00eh,024h,000h	; 976b  ...A...(.j):..$.
	defb 000h	; 977b

; ----------------------------------------------------------------------
; DATOS linea_1706: 1706 IFVE%=2THENHA%=18:GOTO80  ==> [La escalera] Si SUR:
;   va al sitio 18
;   0x977c..0x9793  (23 bytes)
DATA_linea_1706:
	defb 093h,097h,0aah,006h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 977c  .....VE%...HA%..
	defb 012h,03ah,089h,00eh,050h,000h,000h	; 978c

; ----------------------------------------------------------------------
; DATOS linea_1707: 1707 IFVE%=5THENHA%=15:GOTO80  ==> [La escalera] Si
;   ARRIBA: va al sitio 15
;   0x9793..0x97aa  (23 bytes)
DATA_linea_1707:
	defb 0aah,097h,0abh,006h,08bh,056h,045h,025h,0efh,016h,0dah,048h,041h,025h,0efh,00fh	; 9793  .....VE%...HA%..
	defb 00fh,03ah,089h,00eh,050h,000h,000h	; 97a3

; ----------------------------------------------------------------------
; DATOS linea_1708: 1708 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x97aa..0x97b3  (9 bytes)
DATA_linea_1708:
	defb 0b3h,097h,0ach,006h,089h,00eh,027h,000h,000h	; 97aa  ......'..

; ----------------------------------------------------------------------
; DATOS linea_1800: 1800 IFVE%=16ANDN1%=49THENA=USR2(36):GOTO36  ==>
;   [Recibidor de la posada] Si EXAMINAR y CANDELABRO: dice el mensaje 36 <<Da
;   mucha luz.>>
;   0x97b3..0x97d4  (33 bytes)
DATA_linea_1800:
	defb 0d4h,097h,008h,007h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 97b3  .....VE%....N1%.
	defb 00fh,031h,0dah,041h,0efh,0ddh,013h,028h,00fh,024h,029h,03ah,089h,00eh,024h,000h	; 97c3  .1.A...(.$):..$.
	defb 000h	; 97d3

; ----------------------------------------------------------------------
; DATOS linea_1801: 1801 IFVE%=7ANDN1%=49THENA=USR2(37):GOTO36  ==> [Recibidor
;   de la posada] Si COGER y CANDELABRO: dice el mensaje 37 <<Es parte de la
;   decoracion.>>
;   0x97d4..0x97f4  (32 bytes)
DATA_linea_1801:
	defb 0f4h,097h,009h,007h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 97d4  .....VE%...N1%..
	defb 031h,0dah,041h,0efh,0ddh,013h,028h,00fh,025h,029h,03ah,089h,00eh,024h,000h,000h	; 97e4  1.A...(.%):..$..

; ----------------------------------------------------------------------
; DATOS linea_1802: 1802 IFVE%=4THENHA%=41:GOTO80  ==> [Recibidor de la
;   posada] Si OESTE: va al sitio 41
;   0x97f4..0x980b  (23 bytes)
DATA_linea_1802:
	defb 00bh,098h,00ah,007h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 97f4  .....VE%...HA%..
	defb 029h,03ah,089h,00eh,050h,000h,000h	; 9804

; ----------------------------------------------------------------------
; DATOS linea_1803: 1803 IFVE%=1THENHA%=17:GOTO80  ==> [Recibidor de la
;   posada] Si NORTE: va al sitio 17
;   0x980b..0x9822  (23 bytes)
DATA_linea_1803:
	defb 022h,098h,00bh,007h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 980b  "....VE%...HA%..
	defb 011h,03ah,089h,00eh,050h,000h,000h	; 981b

; ----------------------------------------------------------------------
; DATOS linea_1804: 1804 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9822..0x982b  (9 bytes)
DATA_linea_1804:
	defb 02bh,098h,00ch,007h,089h,00eh,027h,000h,000h	; 9822  +.....'..

; ----------------------------------------------------------------------
; DATOS linea_2100: 2100 IFVE%=3THENHA%=22:GOTO80  ==> [Detras del muro] Si
;   ESTE: va al sitio 22
;   0x982b..0x9842  (23 bytes)
DATA_linea_2100:
	defb 042h,098h,034h,008h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 982b  B.4..VE%...HA%..
	defb 016h,03ah,089h,00eh,050h,000h,000h	; 983b

; ----------------------------------------------------------------------
; DATOS linea_2101: 2101 IFVE%=2THENHA=USR7(80):GOTO92  ==> [Detras del muro]
;   Si SUR: dice la descripcion del sitio 80; se acaba la partida
;   0x9842..0x985c  (26 bytes)
DATA_linea_2101:
	defb 05ch,098h,035h,008h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,0efh,0ddh,018h	; 9842  \.5..VE%...HA...
	defb 028h,00fh,050h,029h,03ah,089h,00eh,05ch,000h,000h	; 9852  (.P):..\..

; ----------------------------------------------------------------------
; DATOS linea_2102: 2102 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x985c..0x9865  (9 bytes)
DATA_linea_2102:
	defb 065h,098h,036h,008h,089h,00eh,027h,000h,000h	; 985c  e.6...'..

; ----------------------------------------------------------------------
; DATOS linea_2200: 2200 IFVE%=16ANDN1%=43THENA=USR2(13):GOTO36  ==> [El muro]
;   Si EXAMINAR y MURO: dice el mensaje 13 <<La pared es de piedra.>>
;   0x9865..0x9886  (33 bytes)
DATA_linea_2200:
	defb 086h,098h,098h,008h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9865  .....VE%....N1%.
	defb 00fh,02bh,0dah,041h,0efh,0ddh,013h,028h,00fh,00dh,029h,03ah,089h,00eh,024h,000h	; 9875  .+.A...(..):..$.
	defb 000h	; 9885

; ----------------------------------------------------------------------
; DATOS linea_2201: 2201 IFVE%=30ANDN1%=43THENA=USR2(13):GOTO36  ==> [El muro]
;   Si ATRAVESAR y MURO: dice el mensaje 13 <<La pared es de piedra.>>
;   0x9886..0x98a7  (33 bytes)
DATA_linea_2201:
	defb 0a7h,098h,099h,008h,08bh,056h,045h,025h,0efh,00fh,01eh,0f6h,04eh,031h,025h,0efh	; 9886  .....VE%....N1%.
	defb 00fh,02bh,0dah,041h,0efh,0ddh,013h,028h,00fh,00dh,029h,03ah,089h,00eh,024h,000h	; 9896  .+.A...(..):..$.
	defb 000h	; 98a6

; ----------------------------------------------------------------------
; DATOS linea_2202: 2202
;   M%=150:GOSUB93:OB%=15:GOSUB98:GOSUB99:IFVE%=5ANDN1%=15ANDA%ANDC%=0ANDM%=0THENA=USR2(53):M%=150:GOSUB94:GOTO36
;   ==> [El muro] Si ARRIBA y PEDRUSCO y tienes o ves UN PEDRUSCO y no llevas
;   UN PEDRUSCO y no la marca 150 (subido al pedrusco): dice el mensaje 53
;   <<Subes a la piedra.>>; pone la marca 150 (subido al pedrusco)
;   0x98a7..0x98fb  (84 bytes)
DATA_linea_2202:
	defb 0fbh,098h,09ah,008h,04dh,025h,0efh,00fh,096h,03ah,08dh,00eh,05dh,000h,03ah,04fh	; 98a7  ....M%...:..].:O
	defb 042h,025h,0efh,00fh,00fh,03ah,08dh,00eh,062h,000h,03ah,08dh,00eh,063h,000h,03ah	; 98b7  B%...:..b.:..c.:
	defb 08bh,056h,045h,025h,0efh,016h,0f6h,04eh,031h,025h,0efh,00fh,00fh,0f6h,041h,025h	; 98c7  .VE%...N1%....A%
	defb 0f6h,043h,025h,0efh,011h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h	; 98d7  .C%...M%...A...(
	defb 00fh,035h,029h,03ah,04dh,025h,0efh,00fh,096h,03ah,08dh,00eh,05eh,000h,03ah,089h	; 98e7  .5):M%...:..^.:.
	defb 00eh,024h,000h,000h	; 98f7

; ----------------------------------------------------------------------
; DATOS linea_2203: 2203
;   M%=150:GOSUB93:IFVE%=5ANDN1%=15ANDM%THENA=USR2(54):GOTO36  ==> [El muro]
;   Si ARRIBA y PEDRUSCO y la marca 150 (subido al pedrusco): dice el mensaje
;   54 <<Ya estas subido.>>
;   0x98fb..0x9929  (46 bytes)
DATA_linea_2203:
	defb 029h,099h,09bh,008h,04dh,025h,0efh,00fh,096h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 98fb  )...M%...:..].:.
	defb 056h,045h,025h,0efh,016h,0f6h,04eh,031h,025h,0efh,00fh,00fh,0f6h,04dh,025h,0dah	; 990b  VE%...N1%....M%.
	defb 041h,0efh,0ddh,013h,028h,00fh,036h,029h,03ah,089h,00eh,024h,000h,000h	; 991b  A...(.6):..$..

; ----------------------------------------------------------------------
; DATOS linea_2204: 2204
;   IFVE%=35ANDN1%=43ANDM%THENM%=150:GOSUB95:HA%=21:GOTO80  ==> [El muro] Si
;   ESCALAR y MURO y la marca 150 (subido al pedrusco): quita la marca 150
;   (subido al pedrusco); va al sitio 21
;   0x9929..0x9956  (45 bytes)
DATA_linea_2204:
	defb 056h,099h,09ch,008h,08bh,056h,045h,025h,0efh,00fh,023h,0f6h,04eh,031h,025h,0efh	; 9929  V....VE%..#.N1%.
	defb 00fh,02bh,0f6h,04dh,025h,0dah,04dh,025h,0efh,00fh,096h,03ah,08dh,00eh,05fh,000h	; 9939  .+.M%.M%...:.._.
	defb 03ah,048h,041h,025h,0efh,00fh,015h,03ah,089h,00eh,050h,000h,000h	; 9949  :HA%...:..P..

; ----------------------------------------------------------------------
; DATOS linea_2205: 2205
;   M%=150:GOSUB93:IFVE%=35ANDN1%=43ANDM%=0THENA=USR2(56):GOTO36  ==> [El
;   muro] Si ESCALAR y MURO y no la marca 150 (subido al pedrusco): dice el
;   mensaje 56 <<Es demasiado alto.>>
;   0x9956..0x9987  (49 bytes)
DATA_linea_2205:
	defb 087h,099h,09dh,008h,04dh,025h,0efh,00fh,096h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9956  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,023h,0f6h,04eh,031h,025h,0efh,00fh,02bh,0f6h,04dh,025h	; 9966  VE%..#.N1%..+.M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,038h,029h,03ah,089h,00eh,024h,000h	; 9976  ...A...(.8):..$.
	defb 000h	; 9986

; ----------------------------------------------------------------------
; DATOS linea_2206: 2206 IFVE%=3ANDM%THENM%=150:GOSUB95:HA%=41:GOTO80  ==> [El
;   muro] Si ESTE y la marca 150 (subido al pedrusco): quita la marca 150
;   (subido al pedrusco); va al sitio 41
;   0x9987..0x99ac  (37 bytes)
DATA_linea_2206:
	defb 0ach,099h,09eh,008h,08bh,056h,045h,025h,0efh,014h,0f6h,04dh,025h,0dah,04dh,025h	; 9987  .....VE%...M%.M%
	defb 0efh,00fh,096h,03ah,08dh,00eh,05fh,000h,03ah,048h,041h,025h,0efh,00fh,029h,03ah	; 9997  ...:.._.:HA%..):
	defb 089h,00eh,050h,000h,000h	; 99a7

; ----------------------------------------------------------------------
; DATOS linea_2207: 2207 IFVE%=3THENHA%=41:GOTO80  ==> [El muro] Si ESTE: va
;   al sitio 41
;   0x99ac..0x99c3  (23 bytes)
DATA_linea_2207:
	defb 0c3h,099h,09fh,008h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 99ac  .....VE%...HA%..
	defb 029h,03ah,089h,00eh,050h,000h,000h	; 99bc

; ----------------------------------------------------------------------
; DATOS linea_2208: 2208
;   M%=150:GOSUB93:OB%=15:GOSUB98:IFVE%=5ANDN1%=42ANDA%=0ANDM%=0THENA=USR2(55):GOTO36
;   ==> [El muro] Si ARRIBA y PIEDRAS y no tienes o ves UN PEDRUSCO y no la
;   marca 150 (subido al pedrusco): dice el mensaje 55 <<No esta aqui.>>
;   0x99c3..0x9a04  (65 bytes)
DATA_linea_2208:
	defb 004h,09ah,0a0h,008h,04dh,025h,0efh,00fh,096h,03ah,08dh,00eh,05dh,000h,03ah,04fh	; 99c3  ....M%...:..].:O
	defb 042h,025h,0efh,00fh,00fh,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h,0efh	; 99d3  B%...:..b.:.VE%.
	defb 016h,0f6h,04eh,031h,025h,0efh,00fh,02ah,0f6h,041h,025h,0efh,011h,0f6h,04dh,025h	; 99e3  ..N1%..*.A%...M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,037h,029h,03ah,089h,00eh,024h,000h	; 99f3  ...A...(.7):..$.
	defb 000h	; 9a03

; ----------------------------------------------------------------------
; DATOS linea_2209: 2209 IFVE%=2THENA=USR7(80):GOTO92  ==> [El muro] Si SUR:
;   dice la descripcion del sitio 80; se acaba la partida
;   0x9a04..0x9a1d  (25 bytes)
DATA_linea_2209:
	defb 01dh,09ah,0a1h,008h,08bh,056h,045h,025h,0efh,013h,0dah,041h,0efh,0ddh,018h,028h	; 9a04  .....VE%...A...(
	defb 00fh,050h,029h,03ah,089h,00eh,05ch,000h,000h	; 9a14  .P):..\..

; ----------------------------------------------------------------------
; DATOS linea_2210: 2210 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9a1d..0x9a26  (9 bytes)
DATA_linea_2210:
	defb 026h,09ah,0a2h,008h,089h,00eh,027h,000h,000h	; 9a1d  &.....'..

; ----------------------------------------------------------------------
; DATOS linea_2500: 2500 IFVE%=4THENHA%=26:GOTO80  ==> [La Mancha] Si OESTE:
;   va al sitio 26
;   0x9a26..0x9a3d  (23 bytes)
DATA_linea_2500:
	defb 03dh,09ah,0c4h,009h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9a26  =....VE%...HA%..
	defb 01ah,03ah,089h,00eh,050h,000h,000h	; 9a36

; ----------------------------------------------------------------------
; DATOS linea_2501: 2501 IFVE%=1THENHA%=34:GOTO80  ==> [La Mancha] Si NORTE:
;   va al sitio 34
;   0x9a3d..0x9a54  (23 bytes)
DATA_linea_2501:
	defb 054h,09ah,0c5h,009h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9a3d  T....VE%...HA%..
	defb 022h,03ah,089h,00eh,050h,000h,000h	; 9a4d

; ----------------------------------------------------------------------
; DATOS linea_2502: 2502 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9a54..0x9a5d  (9 bytes)
DATA_linea_2502:
	defb 05dh,09ah,0c6h,009h,089h,00eh,027h,000h,000h	; 9a54  ].....'..

; ----------------------------------------------------------------------
; DATOS linea_2600: 2600 IFVE%=4THENHA%=12:GOTO80  ==> [La venta] Si OESTE: va
;   al sitio 12
;   0x9a5d..0x9a74  (23 bytes)
DATA_linea_2600:
	defb 074h,09ah,028h,00ah,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9a5d  t.(..VE%...HA%..
	defb 00ch,03ah,089h,00eh,050h,000h,000h	; 9a6d

; ----------------------------------------------------------------------
; DATOS linea_2601: 2601 IFVE%=3THENHA%=25:GOTO80  ==> [La venta] Si ESTE: va
;   al sitio 25
;   0x9a74..0x9a8b  (23 bytes)
DATA_linea_2601:
	defb 08bh,09ah,029h,00ah,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 9a74  ..)..VE%...HA%..
	defb 019h,03ah,089h,00eh,050h,000h,000h	; 9a84

; ----------------------------------------------------------------------
; DATOS linea_2602: 2602 IFVE%=2THENHA%=27:GOTO80  ==> [La venta] Si SUR: va
;   al sitio 27
;   0x9a8b..0x9aa2  (23 bytes)
DATA_linea_2602:
	defb 0a2h,09ah,02ah,00ah,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9a8b  ..*..VE%...HA%..
	defb 01bh,03ah,089h,00eh,050h,000h,000h	; 9a9b

; ----------------------------------------------------------------------
; DATOS linea_2603: 2603 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9aa2..0x9aab  (9 bytes)
DATA_linea_2603:
	defb 0abh,09ah,02bh,00ah,089h,00eh,027h,000h,000h	; 9aa2  ..+...'..

; ----------------------------------------------------------------------
; DATOS linea_2700: 2700
;   M%=24:GOSUB93:IFVE%=23ANDN1%=52ANDM%THENA=USR2(85):GOTO92  ==> [Las
;   ovejas] Si LUCHAR y OVEJAS y la marca 24 (las ovejas se han apartado):
;   dice el mensaje 85 <<El pastor se enfada y te apalea.>>; se acaba la
;   partida
;   0x9aab..0x9ada  (47 bytes)
DATA_linea_2700:
	defb 0dah,09ah,08ch,00ah,04dh,025h,0efh,00fh,018h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9aab  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,017h,0f6h,04eh,031h,025h,0efh,00fh,034h,0f6h,04dh,025h	; 9abb  VE%....N1%..4.M%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,055h,029h,03ah,089h,00eh,05ch,000h,000h	; 9acb  .A...(.U):..\..

; ----------------------------------------------------------------------
; DATOS linea_2701: 2701
;   IFVE%=23ANDN1%=52ANDM%=0THENA=USR2(84):M%=24:GOSUB94:GOTO36  ==> [Las
;   ovejas] Si LUCHAR y OVEJAS y no la marca 24 (las ovejas se han apartado):
;   dice el mensaje 84 <<Las ovejas se apartan.>>; pone la marca 24 (las
;   ovejas se han apartado)
;   0x9ada..0x9b0b  (49 bytes)
DATA_linea_2701:
	defb 00bh,09bh,08dh,00ah,08bh,056h,045h,025h,0efh,00fh,017h,0f6h,04eh,031h,025h,0efh	; 9ada  .....VE%....N1%.
	defb 00fh,034h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,054h,029h	; 9aea  .4.M%...A...(.T)
	defb 03ah,04dh,025h,0efh,00fh,018h,03ah,08dh,00eh,05eh,000h,03ah,089h,00eh,024h,000h	; 9afa  :M%...:..^.:..$.
	defb 000h	; 9b0a

; ----------------------------------------------------------------------
; DATOS linea_2702: 2702 IFVE%=50ANDN1%=52THENA=USR2(86):GOTO36  ==> [Las
;   ovejas] Si APARTAR y OVEJAS: dice el mensaje 86 <<Tu piensas que es un
;   ejercito.>>
;   0x9b0b..0x9b2c  (33 bytes)
DATA_linea_2702:
	defb 02ch,09bh,08eh,00ah,08bh,056h,045h,025h,0efh,00fh,032h,0f6h,04eh,031h,025h,0efh	; 9b0b  ,....VE%..2.N1%.
	defb 00fh,034h,0dah,041h,0efh,0ddh,013h,028h,00fh,056h,029h,03ah,089h,00eh,024h,000h	; 9b1b  .4.A...(.V):..$.
	defb 000h	; 9b2b

; ----------------------------------------------------------------------
; DATOS linea_2703: 2703
;   M%=24:GOSUB93:OB%=11:GOSUB98:IFVE%=3ANDM%ANDA%=0THENA=USR2(87):GOTO36  ==>
;   [Las ovejas] Si ESTE y la marca 24 (las ovejas se han apartado) y no
;   tienes o ves UNA BOTELLA: dice el mensaje 87 <<Ahora solo te queda venir
;   con un objeto que puedas necesitar mas adelante.>>
;   0x9b2c..0x9b64  (56 bytes)
DATA_linea_2703:
	defb 064h,09bh,08fh,00ah,04dh,025h,0efh,00fh,018h,03ah,08dh,00eh,05dh,000h,03ah,04fh	; 9b2c  d...M%...:..].:O
	defb 042h,025h,0efh,00fh,00bh,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h,0efh	; 9b3c  B%...:..b.:.VE%.
	defb 014h,0f6h,04dh,025h,0f6h,041h,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh	; 9b4c  ..M%.A%...A...(.
	defb 057h,029h,03ah,089h,00eh,024h,000h,000h	; 9b5c  W):..$..

; ----------------------------------------------------------------------
; DATOS linea_2704: 2704 IFVE%=3ANDM%ANDA%THENA=USR2(83):GOTO92  ==> [Las
;   ovejas] Si ESTE y la marca 24 (las ovejas se han apartado) y tienes o ves
;   UNA BOTELLA: dice el mensaje 83 <<Has acabado la primera parte. La frase
;   clave es:"EL BALSAMO DE FIERABRAS".>>; se acaba la partida
;   0x9b64..0x9b83  (31 bytes)
DATA_linea_2704:
	defb 083h,09bh,090h,00ah,08bh,056h,045h,025h,0efh,014h,0f6h,04dh,025h,0f6h,041h,025h	; 9b64  .....VE%...M%.A%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,053h,029h,03ah,089h,00eh,05ch,000h,000h	; 9b74  .A...(.S):..\..

; ----------------------------------------------------------------------
; DATOS linea_2705: 2705 IFVE%=16ANDN1%=52THENA=USR2(88):GOTO36  ==> [Las
;   ovejas] Si EXAMINAR y OVEJAS: dice el mensaje 88 <<Pura lana virgen.>>
;   0x9b83..0x9ba4  (33 bytes)
DATA_linea_2705:
	defb 0a4h,09bh,091h,00ah,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9b83  .....VE%....N1%.
	defb 00fh,034h,0dah,041h,0efh,0ddh,013h,028h,00fh,058h,029h,03ah,089h,00eh,024h,000h	; 9b93  .4.A...(.X):..$.
	defb 000h	; 9ba3

; ----------------------------------------------------------------------
; DATOS linea_2706: 2706 IFVE%=1THENHA%=26:GOTO80  ==> [Las ovejas] Si NORTE:
;   va al sitio 26
;   0x9ba4..0x9bbb  (23 bytes)
DATA_linea_2706:
	defb 0bbh,09bh,092h,00ah,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9ba4  .....VE%...HA%..
	defb 01ah,03ah,089h,00eh,050h,000h,000h	; 9bb4

; ----------------------------------------------------------------------
; DATOS linea_2707: 2707 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9bbb..0x9bc4  (9 bytes)
DATA_linea_2707:
	defb 0c4h,09bh,093h,00ah,089h,00eh,027h,000h,000h	; 9bbb  ......'..

; ----------------------------------------------------------------------
; DATOS linea_3100: 3100 IFVE%=16ANDN1%=63THENA=USR2(98):GOTO36  ==> [El arco]
;   Si EXAMINAR y ARCO: dice el mensaje 98 <<Es el limite del pueblo.>>
;   0x9bc4..0x9be5  (33 bytes)
DATA_linea_3100:
	defb 0e5h,09bh,01ch,00ch,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9bc4  .....VE%....N1%.
	defb 00fh,03fh,0dah,041h,0efh,0ddh,013h,028h,00fh,062h,029h,03ah,089h,00eh,024h,000h	; 9bd4  .?.A...(.b):..$.
	defb 000h	; 9be4

; ----------------------------------------------------------------------
; DATOS linea_3101: 3101 IFVE%=3THENHA%=44:GOTO80  ==> [El arco] Si ESTE: va
;   al sitio 44
;   0x9be5..0x9bfc  (23 bytes)
DATA_linea_3101:
	defb 0fch,09bh,01dh,00ch,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 9be5  .....VE%...HA%..
	defb 02ch,03ah,089h,00eh,050h,000h,000h	; 9bf5

; ----------------------------------------------------------------------
; DATOS linea_3102: 3102 IFVE%=4THENHA%=32:GOTO80  ==> [El arco] Si OESTE: va
;   al sitio 32
;   0x9bfc..0x9c13  (23 bytes)
DATA_linea_3102:
	defb 013h,09ch,01eh,00ch,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9bfc  .....VE%...HA%..
	defb 020h,03ah,089h,00eh,050h,000h,000h	; 9c0c

; ----------------------------------------------------------------------
; DATOS linea_3103: 3103 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9c13..0x9c1c  (9 bytes)
DATA_linea_3103:
	defb 01ch,09ch,01fh,00ch,089h,00eh,027h,000h,000h	; 9c13  ......'..

; ----------------------------------------------------------------------
; DATOS linea_3200: 3200 IF(VE%=16ORVE%=19)ANDN1%=41THENA=USR2(47):GOTO36  ==>
;   [Argamasilla: el bando] Si (EXAMINAR o LEER) y BANDO: dice el mensaje 47
;   <<si cabllero te quieres armar las armas tendras que velar en una posada
;   de este lugar desde la cual la Luna veras>>
;   0x9c1c..0x9c46  (42 bytes)
DATA_linea_3200:
	defb 046h,09ch,080h,00ch,08bh,028h,056h,045h,025h,0efh,00fh,010h,0f7h,056h,045h,025h	; 9c1c  F....(VE%....VE%
	defb 0efh,00fh,013h,029h,0f6h,04eh,031h,025h,0efh,00fh,029h,0dah,041h,0efh,0ddh,013h	; 9c2c  ...).N1%..).A...
	defb 028h,00fh,02fh,029h,03ah,089h,00eh,024h,000h,000h	; 9c3c  (./):..$..

; ----------------------------------------------------------------------
; DATOS linea_3201: 3201 IFVE%=16ANDN1%=42THENA=USR2(48):GOTO36  ==>
;   [Argamasilla: el bando] Si EXAMINAR y PIEDRAS: dice el mensaje 48 <<Son de
;   diferentes medidas.>>
;   0x9c46..0x9c67  (33 bytes)
DATA_linea_3201:
	defb 067h,09ch,081h,00ch,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9c46  g....VE%....N1%.
	defb 00fh,02ah,0dah,041h,0efh,0ddh,013h,028h,00fh,030h,029h,03ah,089h,00eh,024h,000h	; 9c56  .*.A...(.0):..$.
	defb 000h	; 9c66

; ----------------------------------------------------------------------
; DATOS linea_3202: 3202 IFVE%=16ANDN1%=23THENA=USR2(97):GOTO36  ==>
;   [Argamasilla: el bando] Si EXAMINAR y PORTALON: dice el mensaje 97 <<Es la
;   puerta de tu casa.>>
;   0x9c67..0x9c88  (33 bytes)
DATA_linea_3202:
	defb 088h,09ch,082h,00ch,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9c67  .....VE%....N1%.
	defb 00fh,017h,0dah,041h,0efh,0ddh,013h,028h,00fh,061h,029h,03ah,089h,00eh,024h,000h	; 9c77  ...A...(.a):..$.
	defb 000h	; 9c87

; ----------------------------------------------------------------------
; DATOS linea_3203: 3203 IFVE%=4THENHA%=6:GOTO80  ==> [Argamasilla: el bando]
;   Si OESTE: va al sitio 6
;   0x9c88..0x9c9e  (22 bytes)
DATA_linea_3203:
	defb 09eh,09ch,083h,00ch,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,017h	; 9c88  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 9c98

; ----------------------------------------------------------------------
; DATOS linea_3204: 3204 IFVE%=2THENHA%=33:GOTO80  ==> [Argamasilla: el bando]
;   Si SUR: va al sitio 33
;   0x9c9e..0x9cb5  (23 bytes)
DATA_linea_3204:
	defb 0b5h,09ch,084h,00ch,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9c9e  .....VE%...HA%..
	defb 021h,03ah,089h,00eh,050h,000h,000h	; 9cae

; ----------------------------------------------------------------------
; DATOS linea_3205: 3205 IFVE%=3THENHA%=31:GOTO80  ==> [Argamasilla: el bando]
;   Si ESTE: va al sitio 31
;   0x9cb5..0x9ccc  (23 bytes)
DATA_linea_3205:
	defb 0cch,09ch,085h,00ch,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 9cb5  .....VE%...HA%..
	defb 01fh,03ah,089h,00eh,050h,000h,000h	; 9cc5

; ----------------------------------------------------------------------
; DATOS linea_3206: 3206 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9ccc..0x9cd5  (9 bytes)
DATA_linea_3206:
	defb 0d5h,09ch,086h,00ch,089h,00eh,027h,000h,000h	; 9ccc  ......'..

; ----------------------------------------------------------------------
; DATOS linea_3300: 3300 IFVE%=1THENHA%=32:GOTO80  ==> [Calles] Si NORTE: va
;   al sitio 32
;   0x9cd5..0x9cec  (23 bytes)
DATA_linea_3300:
	defb 0ech,09ch,0e4h,00ch,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9cd5  .....VE%...HA%..
	defb 020h,03ah,089h,00eh,050h,000h,000h	; 9ce5

; ----------------------------------------------------------------------
; DATOS linea_3301: 3301 IFVE%=2THENHA%=34:GOTO80  ==> [Calles] Si SUR: va al
;   sitio 34
;   0x9cec..0x9d03  (23 bytes)
DATA_linea_3301:
	defb 003h,09dh,0e5h,00ch,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9cec  .....VE%...HA%..
	defb 022h,03ah,089h,00eh,050h,000h,000h	; 9cfc

; ----------------------------------------------------------------------
; DATOS linea_3302: 3302 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9d03..0x9d0c  (9 bytes)
DATA_linea_3302:
	defb 00ch,09dh,0e6h,00ch,089h,00eh,027h,000h,000h	; 9d03  ......'..

; ----------------------------------------------------------------------
; DATOS linea_3400: 3400 IFVE%=16ANDN1%=64THENA=USR2(100):GOTO36  ==> [Fin del
;   pueblo] Si EXAMINAR y COLINAS: dice el mensaje 100 <<Las colinas estan muy
;   lejos.>>
;   0x9d0c..0x9d2d  (33 bytes)
DATA_linea_3400:
	defb 02dh,09dh,048h,00dh,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9d0c  -.H..VE%....N1%.
	defb 00fh,040h,0dah,041h,0efh,0ddh,013h,028h,00fh,064h,029h,03ah,089h,00eh,024h,000h	; 9d1c  .@.A...(.d):..$.
	defb 000h	; 9d2c

; ----------------------------------------------------------------------
; DATOS linea_3401: 3401 IFVE%=16ANDN1%=65THENA=USR2(101):GOTO36  ==> [Fin del
;   pueblo] Si EXAMINAR y CAMINO: dice el mensaje 101 <<Es un camino de
;   carros.>>
;   0x9d2d..0x9d4e  (33 bytes)
DATA_linea_3401:
	defb 04eh,09dh,049h,00dh,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9d2d  N.I..VE%....N1%.
	defb 00fh,041h,0dah,041h,0efh,0ddh,013h,028h,00fh,065h,029h,03ah,089h,00eh,024h,000h	; 9d3d  .A.A...(.e):..$.
	defb 000h	; 9d4d

; ----------------------------------------------------------------------
; DATOS linea_3402: 3402 IFVE%=1THENHA%=33:GOTO80  ==> [Fin del pueblo] Si
;   NORTE: va al sitio 33
;   0x9d4e..0x9d65  (23 bytes)
DATA_linea_3402:
	defb 065h,09dh,04ah,00dh,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9d4e  e.J..VE%...HA%..
	defb 021h,03ah,089h,00eh,050h,000h,000h	; 9d5e

; ----------------------------------------------------------------------
; DATOS linea_3403: 3403 IFVE%=2THENHA%=25:GOTO80  ==> [Fin del pueblo] Si
;   SUR: va al sitio 25
;   0x9d65..0x9d7c  (23 bytes)
DATA_linea_3403:
	defb 07ch,09dh,04bh,00dh,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9d65  |.K..VE%...HA%..
	defb 019h,03ah,089h,00eh,050h,000h,000h	; 9d75

; ----------------------------------------------------------------------
; DATOS linea_3404: 3404 IFVE%=4THENHA%=45:GOTO80  ==> [Fin del pueblo] Si
;   OESTE: va al sitio 45
;   0x9d7c..0x9d93  (23 bytes)
DATA_linea_3404:
	defb 093h,09dh,04ch,00dh,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9d7c  ..L..VE%...HA%..
	defb 02dh,03ah,089h,00eh,050h,000h,000h	; 9d8c

; ----------------------------------------------------------------------
; DATOS linea_3405: 3405 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9d93..0x9d9c  (9 bytes)
DATA_linea_3405:
	defb 09ch,09dh,04dh,00dh,089h,00eh,027h,000h,000h	; 9d93  ..M...'..

; ----------------------------------------------------------------------
; DATOS linea_4100: 4100 IFVE%=43ANDN1%=23THENA=USR2(68):GOSUB96:HA%=18:GOTO80
;   ==> [La posada] Si LLAMAR y PORTALON: dice el mensaje 68 <<El posadero
;   abre la puerta y entras.>>; espera; va al sitio 18
;   0x9d9c..0x9dc9  (45 bytes)
DATA_linea_4100:
	defb 0c9h,09dh,004h,010h,08bh,056h,045h,025h,0efh,00fh,02bh,0f6h,04eh,031h,025h,0efh	; 9d9c  .....VE%..+.N1%.
	defb 00fh,017h,0dah,041h,0efh,0ddh,013h,028h,00fh,044h,029h,03ah,08dh,00eh,060h,000h	; 9dac  ...A...(.D):..`.
	defb 03ah,048h,041h,025h,0efh,00fh,012h,03ah,089h,00eh,050h,000h,000h	; 9dbc  :HA%...:..P..

; ----------------------------------------------------------------------
; DATOS linea_4101: 4101 IFVE%=20ANDN1%=23THENA=USR2(69):GOTO36  ==> [La
;   posada] Si ABRIR y PORTALON: dice el mensaje 69 <<Esta cerrada con
;   llave.>>
;   0x9dc9..0x9dea  (33 bytes)
DATA_linea_4101:
	defb 0eah,09dh,005h,010h,08bh,056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh	; 9dc9  .....VE%....N1%.
	defb 00fh,017h,0dah,041h,0efh,0ddh,013h,028h,00fh,045h,029h,03ah,089h,00eh,024h,000h	; 9dd9  ...A...(.E):..$.
	defb 000h	; 9de9

; ----------------------------------------------------------------------
; DATOS linea_4102: 4102 IFVE%=3THENA=USR2(35):GOTO36  ==> [La posada] Si
;   ESTE: dice el mensaje 35 <<La puerta esta cerrada.>>
;   0x9dea..0x9e03  (25 bytes)
DATA_linea_4102:
	defb 003h,09eh,006h,010h,08bh,056h,045h,025h,0efh,014h,0dah,041h,0efh,0ddh,013h,028h	; 9dea  .....VE%...A...(
	defb 00fh,023h,029h,03ah,089h,00eh,024h,000h,000h	; 9dfa  .#):..$..

; ----------------------------------------------------------------------
; DATOS linea_4103: 4103 IFVE%=16ANDN1%=23THENA=USR2(43):GOTO36  ==> [La
;   posada] Si EXAMINAR y PORTALON: dice el mensaje 43 <<Es de madera de
;   pino.>>
;   0x9e03..0x9e24  (33 bytes)
DATA_linea_4103:
	defb 024h,09eh,007h,010h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9e03  $....VE%....N1%.
	defb 00fh,017h,0dah,041h,0efh,0ddh,013h,028h,00fh,02bh,029h,03ah,089h,00eh,024h,000h	; 9e13  ...A...(.+):..$.
	defb 000h	; 9e23

; ----------------------------------------------------------------------
; DATOS linea_4104: 4104 IFVE%=4THENHA%=22:GOTO80  ==> [La posada] Si OESTE:
;   va al sitio 22
;   0x9e24..0x9e3b  (23 bytes)
DATA_linea_4104:
	defb 03bh,09eh,008h,010h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9e24  ;....VE%...HA%..
	defb 016h,03ah,089h,00eh,050h,000h,000h	; 9e34

; ----------------------------------------------------------------------
; DATOS linea_4105: 4105 IFVE%=2THENHA%=42:GOTO80  ==> [La posada] Si SUR: va
;   al sitio 42
;   0x9e3b..0x9e52  (23 bytes)
DATA_linea_4105:
	defb 052h,09eh,009h,010h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9e3b  R....VE%...HA%..
	defb 02ah,03ah,089h,00eh,050h,000h,000h	; 9e4b

; ----------------------------------------------------------------------
; DATOS linea_4106: 4106 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9e52..0x9e5b  (9 bytes)
DATA_linea_4106:
	defb 05bh,09eh,00ah,010h,089h,00eh,027h,000h,000h	; 9e52  [.....'..

; ----------------------------------------------------------------------
; DATOS linea_4200: 4200
;   M%=17:GOSUB93:IFVE%=16ANDN1%=36ANDM%=0THENA=USR2(77):GOTO36  ==> [El
;   pinar] Si EXAMINAR y SUELO y no la marca 17 (la amanita cortada): dice el
;   mensaje 77 <<Puedes ver una amanita phalloides.>>
;   0x9e5b..0x9e8c  (49 bytes)
DATA_linea_4200:
	defb 08ch,09eh,068h,010h,04dh,025h,0efh,00fh,011h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9e5b  ..h.M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,024h,0f6h,04dh,025h	; 9e6b  VE%....N1%..$.M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,04dh,029h,03ah,089h,00eh,024h,000h	; 9e7b  ...A...(.M):..$.
	defb 000h	; 9e8b

; ----------------------------------------------------------------------
; DATOS linea_4201: 4201
;   IFVE%=32ANDN1%=5ANDM%=0THENM%=123:GOSUB94:M%=17:GOSUB94:OB%=5:RD%=42:GOSUB77:A=USR2(254):GOTO36
;   ==> [El pinar] Si ARRANCAR y AMANITA y no la marca 17 (la amanita
;   cortada): pone la marca 123 (la amanita ha salido); pone la marca 17 (la
;   amanita cortada); UNA AMANITA PHALLOIDES pasa a el sitio 42; dice el
;   mensaje 254 <<Muy bien.>>
;   0x9e8c..0x9ed9  (77 bytes)
DATA_linea_4201:
	defb 0d9h,09eh,069h,010h,08bh,056h,045h,025h,0efh,00fh,020h,0f6h,04eh,031h,025h,0efh	; 9e8c  ..i..VE%.. .N1%.
	defb 016h,0f6h,04dh,025h,0efh,011h,0dah,04dh,025h,0efh,00fh,07bh,03ah,08dh,00eh,05eh	; 9e9c  ..M%...M%..{:..^
	defb 000h,03ah,04dh,025h,0efh,00fh,011h,03ah,08dh,00eh,05eh,000h,03ah,04fh,042h,025h	; 9eac  .:M%...:..^.:OB%
	defb 0efh,016h,03ah,052h,044h,025h,0efh,00fh,02ah,03ah,08dh,00eh,04dh,000h,03ah,041h	; 9ebc  ..:RD%..*:..M.:A
	defb 0efh,0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; 9ecc  ...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_4202: 4202
;   M%=17:GOSUB93:IFVE%=32ANDN1%=5ANDM%THENA=USR2(78):GOTO36  ==> [El pinar]
;   Si ARRANCAR y AMANITA y la marca 17 (la amanita cortada): dice el mensaje
;   78 <<Ya esta arrancada.>>
;   0x9ed9..0x9f07  (46 bytes)
DATA_linea_4202:
	defb 007h,09fh,06ah,010h,04dh,025h,0efh,00fh,011h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9ed9  ..j.M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,020h,0f6h,04eh,031h,025h,0efh,016h,0f6h,04dh,025h,0dah	; 9ee9  VE%.. .N1%...M%.
	defb 041h,0efh,0ddh,013h,028h,00fh,04eh,029h,03ah,089h,00eh,024h,000h,000h	; 9ef9  A...(.N):..$..

; ----------------------------------------------------------------------
; DATOS linea_4203: 4203 IFVE%=16ANDN1%=70THENA=USR2(104):GOTO36  ==> [El
;   pinar] Si EXAMINAR y FLORECITAS: dice el mensaje 104 <<Son de colores.>>
;   0x9f07..0x9f28  (33 bytes)
DATA_linea_4203:
	defb 028h,09fh,06bh,010h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9f07  (.k..VE%....N1%.
	defb 00fh,046h,0dah,041h,0efh,0ddh,013h,028h,00fh,068h,029h,03ah,089h,00eh,024h,000h	; 9f17  .F.A...(.h):..$.
	defb 000h	; 9f27

; ----------------------------------------------------------------------
; DATOS linea_4204: 4204
;   M%=123:GOSUB93:IFVE%=7ANDN1%=5ANDM%=0THENA=USR2(117):GOTO36  ==> [El
;   pinar] Si COGER y AMANITA y no la marca 123 (la amanita ha salido): dice
;   el mensaje 117 <<Esta plantada.>>
;   0x9f28..0x9f57  (47 bytes)
DATA_linea_4204:
	defb 057h,09fh,06ch,010h,04dh,025h,0efh,00fh,07bh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9f28  W.l.M%..{:..].:.
	defb 056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,016h,0f6h,04dh,025h,0efh,011h	; 9f38  VE%...N1%...M%..
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,075h,029h,03ah,089h,00eh,024h,000h,000h	; 9f48  .A...(.u):..$..

; ----------------------------------------------------------------------
; DATOS linea_4205: 4205 IFVE%=1THENHA%=41:GOTO80  ==> [El pinar] Si NORTE: va
;   al sitio 41
;   0x9f57..0x9f6e  (23 bytes)
DATA_linea_4205:
	defb 06eh,09fh,06dh,010h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9f57  n.m..VE%...HA%..
	defb 029h,03ah,089h,00eh,050h,000h,000h	; 9f67

; ----------------------------------------------------------------------
; DATOS linea_4206: 4206 IFVE%=2THENHA%=43:GOTO80  ==> [El pinar] Si SUR: va
;   al sitio 43
;   0x9f6e..0x9f85  (23 bytes)
DATA_linea_4206:
	defb 085h,09fh,06eh,010h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9f6e  ..n..VE%...HA%..
	defb 02bh,03ah,089h,00eh,050h,000h,000h	; 9f7e

; ----------------------------------------------------------------------
; DATOS linea_4207: 4207 IFVE%=4THENA=USR7(80):GOTO92  ==> [El pinar] Si
;   OESTE: dice la descripcion del sitio 80; se acaba la partida
;   0x9f85..0x9f9e  (25 bytes)
DATA_linea_4207:
	defb 09eh,09fh,06fh,010h,08bh,056h,045h,025h,0efh,015h,0dah,041h,0efh,0ddh,018h,028h	; 9f85  ..o..VE%...A...(
	defb 00fh,050h,029h,03ah,089h,00eh,05ch,000h,000h	; 9f95  .P):..\..

; ----------------------------------------------------------------------
; DATOS linea_4208: 4208 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9f9e..0x9fa7  (9 bytes)
DATA_linea_4208:
	defb 0a7h,09fh,070h,010h,089h,00eh,027h,000h,000h	; 9f9e  ..p...'..

; ----------------------------------------------------------------------
; DATOS linea_4300: 4300 IFVE%=16ANDN1%=47THENA=USR2(61):GOTO36  ==> [El
;   manzano] Si EXAMINAR y CARDOS: dice el mensaje 61 <<Lo intentas coger pero
;   te pichas.>>
;   0x9fa7..0x9fc8  (33 bytes)
DATA_linea_4300:
	defb 0c8h,09fh,0cch,010h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9fa7  .....VE%....N1%.
	defb 00fh,02fh,0dah,041h,0efh,0ddh,013h,028h,00fh,03dh,029h,03ah,089h,00eh,024h,000h	; 9fb7  ./.A...(.=):..$.
	defb 000h	; 9fc7

; ----------------------------------------------------------------------
; DATOS linea_4301: 4301
;   M%=18:GOSUB93:IFVE%=41ANDN1%=45ANDM%=0THENM%=18:GOSUB94:A=USR2(80):OB%=2:RD%=43:GOSUB77:GOTO36
;   ==> [El manzano] Si GOLPEAR y ARBOLES y no la marca 18 (la manzana caida):
;   pone la marca 18 (la manzana caida); dice el mensaje 80 <<Cae una
;   manzana.>>; UNA MANZANA pasa a el sitio 43
;   0x9fc8..0xa016  (78 bytes)
DATA_linea_4301:
	defb 016h,0a0h,0cdh,010h,04dh,025h,0efh,00fh,012h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9fc8  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,029h,0f6h,04eh,031h,025h,0efh,00fh,02dh,0f6h,04dh,025h	; 9fd8  VE%..).N1%..-.M%
	defb 0efh,011h,0dah,04dh,025h,0efh,00fh,012h,03ah,08dh,00eh,05eh,000h,03ah,041h,0efh	; 9fe8  ...M%...:..^.:A.
	defb 0ddh,013h,028h,00fh,050h,029h,03ah,04fh,042h,025h,0efh,013h,03ah,052h,044h,025h	; 9ff8  ..(.P):OB%..:RD%
	defb 0efh,00fh,02bh,03ah,08dh,00eh,04dh,000h,03ah,089h,00eh,024h,000h,000h	; a008  ..+:..M.:..$..

; ----------------------------------------------------------------------
; DATOS linea_4302: 4302
;   M%=18:GOSUB93:IFVE%=41ANDN1%=45ANDM%THENA=USR2(119):GOTO92  ==> [El
;   manzano] Si GOLPEAR y ARBOLES y la marca 18 (la manzana caida): dice el
;   mensaje 119 <<Caen muchas manzanas y una te da en la cabeza. No querias
;   caldo pues toma dos tazas.>>; se acaba la partida
;   0xa016..0xa045  (47 bytes)
DATA_linea_4302:
	defb 045h,0a0h,0ceh,010h,04dh,025h,0efh,00fh,012h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a016  E...M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,029h,0f6h,04eh,031h,025h,0efh,00fh,02dh,0f6h,04dh,025h	; a026  VE%..).N1%..-.M%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,077h,029h,03ah,089h,00eh,05ch,000h,000h	; a036  .A...(.w):..\..

; ----------------------------------------------------------------------
; DATOS linea_4303: 4303 IFVE%=7ANDN1%=2ANDM%=0THENA=USR2(118):GOTO36  ==> [El
;   manzano] Si COGER y MANZANA y no la marca 18 (la manzana caida): dice el
;   mensaje 118 <<Cuelga de un arbol.>>
;   0xa045..0xa069  (36 bytes)
DATA_linea_4303:
	defb 069h,0a0h,0cfh,010h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,013h	; a045  i....VE%...N1%..
	defb 0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,076h,029h,03ah,089h	; a055  .M%...A...(.v):.
	defb 00eh,024h,000h,000h	; a065

; ----------------------------------------------------------------------
; DATOS linea_4304: 4304 IFVE%=1THENHA%=42:GOTO80  ==> [El manzano] Si NORTE:
;   va al sitio 42
;   0xa069..0xa080  (23 bytes)
DATA_linea_4304:
	defb 080h,0a0h,0d0h,010h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; a069  .....VE%...HA%..
	defb 02ah,03ah,089h,00eh,050h,000h,000h	; a079

; ----------------------------------------------------------------------
; DATOS linea_4305: 4305 IFVE%=2THENHA%=44:GOTO80  ==> [El manzano] Si SUR: va
;   al sitio 44
;   0xa080..0xa097  (23 bytes)
DATA_linea_4305:
	defb 097h,0a0h,0d1h,010h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; a080  .....VE%...HA%..
	defb 02ch,03ah,089h,00eh,050h,000h,000h	; a090

; ----------------------------------------------------------------------
; DATOS linea_4306: 4306 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0xa097..0xa0a0  (9 bytes)
DATA_linea_4306:
	defb 0a0h,0a0h,0d2h,010h,089h,00eh,027h,000h,000h	; a097  ......'..

; ----------------------------------------------------------------------
; DATOS linea_4400: 4400
;   M%=19:GOSUB93:IFVE%=16ANDN1%=36ANDM%=0THENA=USR2(79):GOTO36  ==> [El
;   bosque] Si EXAMINAR y SUELO y no la marca 19 (el niscalo ha salido): dice
;   el mensaje 79 <<Puedes ver un niscalo.>>
;   0xa0a0..0xa0d1  (49 bytes)
DATA_linea_4400:
	defb 0d1h,0a0h,030h,011h,04dh,025h,0efh,00fh,013h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a0a0  ..0.M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,024h,0f6h,04dh,025h	; a0b0  VE%....N1%..$.M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,04fh,029h,03ah,089h,00eh,024h,000h	; a0c0  ...A...(.O):..$.
	defb 000h	; a0d0

; ----------------------------------------------------------------------
; DATOS linea_4401: 4401
;   IFVE%=32ANDN1%=4ANDM%=0THENM%=19:GOSUB94:M%=16:GOSUB94:OB%=4:RD%=44:GOSUB77:A=USR2(254):GOTO36
;   ==> [El bosque] Si ARRANCAR y NISCALO y no la marca 19 (el niscalo ha
;   salido): pone la marca 19 (el niscalo ha salido); pone la marca 16 (el
;   niscalo cortado); UN NISCALO pasa a el sitio 44; dice el mensaje 254 <<Muy
;   bien.>>
;   0xa0d1..0xa11e  (77 bytes)
DATA_linea_4401:
	defb 01eh,0a1h,031h,011h,08bh,056h,045h,025h,0efh,00fh,020h,0f6h,04eh,031h,025h,0efh	; a0d1  ..1..VE%.. .N1%.
	defb 015h,0f6h,04dh,025h,0efh,011h,0dah,04dh,025h,0efh,00fh,013h,03ah,08dh,00eh,05eh	; a0e1  ..M%...M%...:..^
	defb 000h,03ah,04dh,025h,0efh,00fh,010h,03ah,08dh,00eh,05eh,000h,03ah,04fh,042h,025h	; a0f1  .:M%...:..^.:OB%
	defb 0efh,015h,03ah,052h,044h,025h,0efh,00fh,02ch,03ah,08dh,00eh,04dh,000h,03ah,041h	; a101  ..:RD%..,:..M.:A
	defb 0efh,0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; a111  ...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_4402: 4402
;   M%=19:GOSUB93:IFVE%=32ANDN1%=4ANDM%THENA=USR2(78):GOTO36  ==> [El bosque]
;   Si ARRANCAR y NISCALO y la marca 19 (el niscalo ha salido): dice el
;   mensaje 78 <<Ya esta arrancada.>>
;   0xa11e..0xa14c  (46 bytes)
DATA_linea_4402:
	defb 04ch,0a1h,032h,011h,04dh,025h,0efh,00fh,013h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a11e  L.2.M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,020h,0f6h,04eh,031h,025h,0efh,015h,0f6h,04dh,025h,0dah	; a12e  VE%.. .N1%...M%.
	defb 041h,0efh,0ddh,013h,028h,00fh,04eh,029h,03ah,089h,00eh,024h,000h,000h	; a13e  A...(.N):..$..

; ----------------------------------------------------------------------
; DATOS linea_4403: 4403
;   M%=16:GOSUB93:IFVE%=7ANDN1%=4ANDM%=0THENA=USR2(117):GOTO36  ==> [El
;   bosque] Si COGER y NISCALO y no la marca 16 (el niscalo cortado): dice el
;   mensaje 117 <<Esta plantada.>>
;   0xa14c..0xa17b  (47 bytes)
DATA_linea_4403:
	defb 07bh,0a1h,033h,011h,04dh,025h,0efh,00fh,010h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a14c  {.3.M%...:..].:.
	defb 056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,015h,0f6h,04dh,025h,0efh,011h	; a15c  VE%...N1%...M%..
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,075h,029h,03ah,089h,00eh,024h,000h,000h	; a16c  .A...(.u):..$..

; ----------------------------------------------------------------------
; DATOS linea_4404: 4404 IFVE%=1THENHA%=43:GOTO80  ==> [El bosque] Si NORTE:
;   va al sitio 43
;   0xa17b..0xa192  (23 bytes)
DATA_linea_4404:
	defb 092h,0a1h,034h,011h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; a17b  ..4..VE%...HA%..
	defb 02bh,03ah,089h,00eh,050h,000h,000h	; a18b

; ----------------------------------------------------------------------
; DATOS linea_4405: 4405 IFVE%=4THENHA%=31:GOTO80  ==> [El bosque] Si OESTE:
;   va al sitio 31
;   0xa192..0xa1a9  (23 bytes)
DATA_linea_4405:
	defb 0a9h,0a1h,035h,011h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; a192  ..5..VE%...HA%..
	defb 01fh,03ah,089h,00eh,050h,000h,000h	; a1a2

; ----------------------------------------------------------------------
; DATOS linea_4406: 4406 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0xa1a9..0xa1b2  (9 bytes)
DATA_linea_4406:
	defb 0b2h,0a1h,036h,011h,089h,00eh,027h,000h,000h	; a1a9  ..6...'..

; ----------------------------------------------------------------------
; DATOS linea_4500: 4500 M%=20:GOSUB93:IFVE%=4ANDM%=0THENA=USR2(62):GOTO92
;   ==> [El acantilado] Si OESTE y no la marca 20 (el tablon hace de puente):
;   dice el mensaje 62 <<Te caes al acantilado.>>; se acaba la partida
;   0xa1b2..0xa1db  (41 bytes)
DATA_linea_4500:
	defb 0dbh,0a1h,094h,011h,04dh,025h,0efh,00fh,014h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a1b2  ....M%...:..].:.
	defb 056h,045h,025h,0efh,015h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h	; a1c2  VE%...M%...A...(
	defb 00fh,03eh,029h,03ah,089h,00eh,05ch,000h,000h	; a1d2  .>):..\..

; ----------------------------------------------------------------------
; DATOS linea_4501: 4501 IFVE%=4ANDM%THENHA%=46:GOTO80  ==> [El acantilado] Si
;   OESTE y la marca 20 (el tablon hace de puente): va al sitio 46
;   0xa1db..0xa1f5  (26 bytes)
DATA_linea_4501:
	defb 0f5h,0a1h,095h,011h,08bh,056h,045h,025h,0efh,015h,0f6h,04dh,025h,0dah,048h,041h	; a1db  .....VE%...M%.HA
	defb 025h,0efh,00fh,02eh,03ah,089h,00eh,050h,000h,000h	; a1eb  %...:..P..

; ----------------------------------------------------------------------
; DATOS linea_4502: 4502
;   OB%=9:GOSUB98:GOSUB99:IFVE%=7ANDN1%=9ANDA%ANDC%=0THENA=USR3(9):M%=20:GOSUB95:A=USR2(254):GOTO36
;   ==> [El acantilado] Si COGER y ESCALONES y tienes o ves UN TABLON y no
;   llevas UN TABLON: coge UN TABLON; quita la marca 20 (el tablon hace de
;   puente); dice el mensaje 254 <<Muy bien.>>
;   0xa1f5..0xa23f  (74 bytes)
DATA_linea_4502:
	defb 03fh,0a2h,096h,011h,04fh,042h,025h,0efh,01ah,03ah,08dh,00eh,062h,000h,03ah,08dh	; a1f5  ?...OB%..:..b.:.
	defb 00eh,063h,000h,03ah,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,01ah	; a205  .c.:.VE%...N1%..
	defb 0f6h,041h,025h,0f6h,043h,025h,0efh,011h,0dah,041h,0efh,0ddh,014h,028h,01ah,029h	; a215  .A%.C%...A...(.)
	defb 03ah,04dh,025h,0efh,00fh,014h,03ah,08dh,00eh,05fh,000h,03ah,041h,0efh,0ddh,013h	; a225  :M%...:.._.:A...
	defb 028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; a235  (..):..$..

; ----------------------------------------------------------------------
; DATOS linea_4503: 4503
;   IFVE%=8ANDN1%=9ANDC%THENA=USR4(9):A=USR2(64):M%=20:GOSUB94:GOTO36  ==> [El
;   acantilado] Si DEJAR y ESCALONES y llevas UN TABLON: deja UN TABLON; dice
;   el mensaje 64 <<Dejas el tablon y este cae justo entre un lado y otro del
;   acantilado haciendote de puente.>>; pone la marca 20 (el tablon hace de
;   puente)
;   0xa23f..0xa274  (53 bytes)
DATA_linea_4503:
	defb 074h,0a2h,097h,011h,08bh,056h,045h,025h,0efh,019h,0f6h,04eh,031h,025h,0efh,01ah	; a23f  t....VE%...N1%..
	defb 0f6h,043h,025h,0dah,041h,0efh,0ddh,015h,028h,01ah,029h,03ah,041h,0efh,0ddh,013h	; a24f  .C%.A...(.):A...
	defb 028h,00fh,040h,029h,03ah,04dh,025h,0efh,00fh,014h,03ah,08dh,00eh,05eh,000h,03ah	; a25f  (.@):M%...:..^.:
	defb 089h,00eh,024h,000h,000h	; a26f

; ----------------------------------------------------------------------
; DATOS linea_4504: 4504 IFVE%=42ANDN1%=48THENA=USR2(65):GOTO36  ==> [El
;   acantilado] Si SALTAR y ACANTILADO: dice el mensaje 65 <<Es demasiado
;   ancho.>>
;   0xa274..0xa295  (33 bytes)
DATA_linea_4504:
	defb 095h,0a2h,098h,011h,08bh,056h,045h,025h,0efh,00fh,02ah,0f6h,04eh,031h,025h,0efh	; a274  .....VE%..*.N1%.
	defb 00fh,030h,0dah,041h,0efh,0ddh,013h,028h,00fh,041h,029h,03ah,089h,00eh,024h,000h	; a284  .0.A...(.A):..$.
	defb 000h	; a294

; ----------------------------------------------------------------------
; DATOS linea_4505: 4505 IFVE%=16ANDN1%=48THENA=USR2(66):GOTO36  ==> [El
;   acantilado] Si EXAMINAR y ACANTILADO: dice el mensaje 66 <<Mide unos 2'5
;   metros de ancho.>>
;   0xa295..0xa2b6  (33 bytes)
DATA_linea_4505:
	defb 0b6h,0a2h,099h,011h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a295  .....VE%....N1%.
	defb 00fh,030h,0dah,041h,0efh,0ddh,013h,028h,00fh,042h,029h,03ah,089h,00eh,024h,000h	; a2a5  .0.A...(.B):..$.
	defb 000h	; a2b5

; ----------------------------------------------------------------------
; DATOS linea_4506: 4506 IFVE%=3THENHA%=34:GOTO80  ==> [El acantilado] Si
;   ESTE: va al sitio 34
;   0xa2b6..0xa2cd  (23 bytes)
DATA_linea_4506:
	defb 0cdh,0a2h,09ah,011h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; a2b6  .....VE%...HA%..
	defb 022h,03ah,089h,00eh,050h,000h,000h	; a2c6

; ----------------------------------------------------------------------
; DATOS linea_4507: 4507 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0xa2cd..0xa2d6  (9 bytes)
DATA_linea_4507:
	defb 0d6h,0a2h,09bh,011h,089h,00eh,027h,000h,000h	; a2cd  ......'..

; ----------------------------------------------------------------------
; DATOS linea_4600: 4600 IFVE%=3THENHA%=45:GOTO80  ==> [Al otro lado] Si ESTE:
;   va al sitio 45
;   0xa2d6..0xa2ed  (23 bytes)
DATA_linea_4600:
	defb 0edh,0a2h,0f8h,011h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; a2d6  .....VE%...HA%..
	defb 02dh,03ah,089h,00eh,050h,000h,000h	; a2e6

; ----------------------------------------------------------------------
; DATOS linea_4601: 4601 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0xa2ed..0xa2f6  (9 bytes)
DATA_linea_4601:
	defb 0f6h,0a2h,0f9h,011h,089h,00eh,027h,000h,000h	; a2ed  ......'..

; ----------------------------------------------------------------------
; DATOS linea_5000: 5000 RO%=PEEK(&HDF54):IF RO%=80 THENGOTO92  ==> Si sitio =
;   80: RO%=PEEK(&HDF54); se acaba la partida
;   0xa2f6..0xa315  (31 bytes)
DATA_linea_5000:
	defb 015h,0a3h,088h,013h,052h,04fh,025h,0efh,0ffh,097h,028h,00ch,054h,0dfh,029h,03ah	; a2f6  ....RO%...(.T.):
	defb 08bh,020h,052h,04fh,025h,0efh,00fh,050h,020h,0dah,089h,00eh,05ch,000h,000h	; a306  . RO%..P ...\..

; ----------------------------------------------------------------------
; DATOS linea_5001: 5001 IF RO%=1 AND
;   PV%=0THENPOKE&HDF57,100:POKE&HDF58,1:A=USR0(&H7546):PV%=1:A=USR3(100)  ==>
;   Si sitio = 1 y PV%=0: POKE&HDF57,100; POKE&HDF58,1; A=USR0(&H7546); PV%=1;
;   coge UNA CAMISA
;   0xa315..0xa351  (60 bytes)
DATA_linea_5001:
	defb 051h,0a3h,089h,013h,08bh,020h,052h,04fh,025h,0efh,012h,020h,0f6h,020h,050h,056h	; a315  Q.... RO%.. . PV
	defb 025h,0efh,011h,0dah,098h,00ch,057h,0dfh,02ch,00fh,064h,03ah,098h,00ch,058h,0dfh	; a325  %.....W.,.d:..X.
	defb 02ch,012h,03ah,041h,0efh,0ddh,011h,028h,00ch,046h,075h,029h,03ah,050h,056h,025h	; a335  ,.:A...(.Fu):PV%
	defb 0efh,012h,03ah,041h,0efh,0ddh,014h,028h,00fh,064h,029h,000h	; a345  ..:A...(.d).

; ----------------------------------------------------------------------
; DATOS linea_5002: 5002 FU%=&HDADE:POKEFU%,PEEK(FU%)+1
;   0xa351..0xa36c  (27 bytes)
DATA_linea_5002:
	defb 06ch,0a3h,08ah,013h,046h,055h,025h,0efh,00ch,0deh,0dah,03ah,098h,046h,055h,025h	; a351  l...FU%....:.FU%
	defb 02ch,0ffh,097h,028h,046h,055h,025h,029h,0f1h,012h,000h	; a361  ,..(FU%)...

; ----------------------------------------------------------------------
; DATOS linea_5003: 5003 IFPEEK(FU%)=40 THENA=USR2(123):GOTO36  ==> Si
;   contador FU% = 40: dice el mensaje 123 <<Empiezas a estar hambriento.>>
;   0xa36c..0xa38b  (31 bytes)
DATA_linea_5003:
	defb 08bh,0a3h,08bh,013h,08bh,0ffh,097h,028h,046h,055h,025h,029h,0efh,00fh,028h,020h	; a36c  .......(FU%)..( 
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,07bh,029h,03ah,089h,00eh,024h,000h,000h	; a37c  .A...(.{):..$..

; ----------------------------------------------------------------------
; DATOS linea_5004: 5004 IFPEEK(FU%)=50 THENA=USR2(124):GOTO92  ==> Si
;   contador FU% = 50: dice el mensaje 124 <<No aguantas mas sin comer.>>; se
;   acaba la partida
;   0xa38b..0xa3aa  (31 bytes)
DATA_linea_5004:
	defb 0aah,0a3h,08ch,013h,08bh,0ffh,097h,028h,046h,055h,025h,029h,0efh,00fh,032h,020h	; a38b  .......(FU%)..2 
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,07ch,029h,03ah,089h,00eh,05ch,000h,000h	; a39b  .A...(.|):..\..

; ----------------------------------------------------------------------
; DATOS linea_5005: 5005 GOTO 37
;   0xa3aa..0xa3b4  (10 bytes)
DATA_linea_5005:
	defb 0b4h,0a3h,08dh,013h,089h,020h,00eh,025h,000h,000h	; a3aa  ..... .%..

; ----------------------------------------------------------------------
; DATOS linea_6000: 6000 IFVE%=9 THENA=USR0(&H753F):GOTO36  ==> Si MIRAR:
;   A=USR0(&H753F)
;   0xa3b4..0xa3cf  (27 bytes)
DATA_linea_6000:
	defb 0cfh,0a3h,070h,017h,08bh,056h,045h,025h,0efh,01ah,020h,0dah,041h,0efh,0ddh,011h	; a3b4  ..p..VE%.. .A...
	defb 028h,00ch,03fh,075h,029h,03ah,089h,00eh,024h,000h,000h	; a3c4  (.?u):..$..

; ----------------------------------------------------------------------
; DATOS linea_6001: 6001 IFVE%=10THENA=USR0(&H75B9):GOTO36  ==> Si INVENTARIO:
;   A=USR0(&H75B9)
;   0xa3cf..0xa3ea  (27 bytes)
DATA_linea_6001:
	defb 0eah,0a3h,071h,017h,08bh,056h,045h,025h,0efh,00fh,00ah,0dah,041h,0efh,0ddh,011h	; a3cf  ..q..VE%....A...
	defb 028h,00ch,0b9h,075h,029h,03ah,089h,00eh,024h,000h,000h	; a3df  (..u):..$..

; ----------------------------------------------------------------------
; DATOS linea_6002: 6002 IFVE%=11THENGOTO92  ==> Si ACABAR: se acaba la
;   partida
;   0xa3ea..0xa3fb  (17 bytes)
DATA_linea_6002:
	defb 0fbh,0a3h,072h,017h,08bh,056h,045h,025h,0efh,00fh,00bh,0dah,089h,00eh,05ch,000h	; a3ea  ..r..VE%......\.
	defb 000h	; a3fa

; ----------------------------------------------------------------------
; DATOS linea_6003: 6003 M%=100:GOSUB93:IFVE%=12 AND
;   M%THENM%=100:GOSUB95:A=USR2(254):GOSUB7000:GOTO36  ==> Si MODO y la marca
;   100 (sin dibujos (MODO)): quita la marca 100 (sin dibujos (MODO)); dice el
;   mensaje 254 <<Muy bien.>>; GOSUB7000
;   0xa3fb..0xa435  (58 bytes)
DATA_linea_6003:
	defb 035h,0a4h,073h,017h,04dh,025h,0efh,00fh,064h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a3fb  5.s.M%..d:..].:.
	defb 056h,045h,025h,0efh,00fh,00ch,020h,0f6h,020h,04dh,025h,0dah,04dh,025h,0efh,00fh	; a40b  VE%... . M%.M%..
	defb 064h,03ah,08dh,00eh,05fh,000h,03ah,041h,0efh,0ddh,013h,028h,00fh,0feh,029h,03ah	; a41b  d:.._.:A...(..):
	defb 08dh,00eh,058h,01bh,03ah,089h,00eh,024h,000h,000h	; a42b  ..X.:..$..

; ----------------------------------------------------------------------
; DATOS linea_6004: 6004 M%=100:GOSUB93:IFVE%=12 AND
;   M%=0THENM%=100:GOSUB94:A=USR0(&HDFCD):A=USR2(254):GOTO36  ==> Si MODO y no
;   la marca 100 (sin dibujos (MODO)): pone la marca 100 (sin dibujos (MODO));
;   A=USR0(&HDFCD); dice el mensaje 254 <<Muy bien.>>
;   0xa435..0xa476  (65 bytes)
DATA_linea_6004:
	defb 076h,0a4h,074h,017h,04dh,025h,0efh,00fh,064h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a435  v.t.M%..d:..].:.
	defb 056h,045h,025h,0efh,00fh,00ch,020h,0f6h,020h,04dh,025h,0efh,011h,0dah,04dh,025h	; a445  VE%... . M%...M%
	defb 0efh,00fh,064h,03ah,08dh,00eh,05eh,000h,03ah,041h,0efh,0ddh,011h,028h,00ch,0cdh	; a455  ..d:..^.:A...(..
	defb 0dfh,029h,03ah,041h,0efh,0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h	; a465  .):A...(..):..$.
	defb 000h	; a475

; ----------------------------------------------------------------------
; DATOS linea_6005: 6005 IF VE%=14THENGOSUB70:GOSUB75:A=USR0(&H753F):GOTO36
;   ==> Si GRABAR: GOSUB70; GOSUB75; A=USR0(&H753F)
;   0xa476..0xa49c  (38 bytes)
DATA_linea_6005:
	defb 09ch,0a4h,075h,017h,08bh,020h,056h,045h,025h,0efh,00fh,00eh,0dah,08dh,00eh,046h	; a476  ..u.. VE%......F
	defb 000h,03ah,08dh,00eh,04bh,000h,03ah,041h,0efh,0ddh,011h,028h,00ch,03fh,075h,029h	; a486  .:..K.:A...(.?u)
	defb 03ah,089h,00eh,024h,000h,000h	; a496

; ----------------------------------------------------------------------
; DATOS linea_6006: 6006 IF VE%=15THENGOSUB70:GOSUB76:GOTO33  ==> Si CARGAR:
;   GOSUB70; GOSUB76; GOTO33
;   0xa49c..0xa4b8  (28 bytes)
DATA_linea_6006:
	defb 0b8h,0a4h,076h,017h,08bh,020h,056h,045h,025h,0efh,00fh,00fh,0dah,08dh,00eh,046h	; a49c  ..v.. VE%......F
	defb 000h,03ah,08dh,00eh,04ch,000h,03ah,089h,00eh,021h,000h,000h	; a4ac  .:..L.:..!..

; ----------------------------------------------------------------------
; DATOS linea_6007: 6007 IF N1%<20ANDN1%>0ANDVE%=7THENA=USR3(N1%):GOTO36  ==>
;   Si nombre < 20 y nombre > 0 y COGER: A=USR3(N1%)
;   0xa4b8..0xa4e0  (40 bytes)
DATA_linea_6007:
	defb 0e0h,0a4h,077h,017h,08bh,020h,04eh,031h,025h,0f0h,00fh,014h,0f6h,04eh,031h,025h	; a4b8  ..w.. N1%....N1%
	defb 0eeh,011h,0f6h,056h,045h,025h,0efh,018h,0dah,041h,0efh,0ddh,014h,028h,04eh,031h	; a4c8  ...VE%...A...(N1
	defb 025h,029h,03ah,089h,00eh,024h,000h,000h	; a4d8  %):..$..

; ----------------------------------------------------------------------
; DATOS linea_6008: 6008 IF N1%<20ANDN1%>0ANDVE%=8THENA=USR4(N1%):GOTO36  ==>
;   Si nombre < 20 y nombre > 0 y DEJAR: A=USR4(N1%)
;   0xa4e0..0xa508  (40 bytes)
DATA_linea_6008:
	defb 008h,0a5h,078h,017h,08bh,020h,04eh,031h,025h,0f0h,00fh,014h,0f6h,04eh,031h,025h	; a4e0  ..x.. N1%....N1%
	defb 0eeh,011h,0f6h,056h,045h,025h,0efh,019h,0dah,041h,0efh,0ddh,015h,028h,04eh,031h	; a4f0  ...VE%...A...(N1
	defb 025h,029h,03ah,089h,00eh,024h,000h,000h	; a500  %):..$..

; ----------------------------------------------------------------------
; DATOS linea_6009: 6009 M%=4:GOSUB93:IFVE%=17ANDM%=0THENA=USR2(1):GOTO36  ==>
;   Si AYUDAR y no la marca 4 (el libro leido (pista de Sancho)): dice el
;   mensaje 1 <<SANCHO:"deberia facer una accion concreta">>
;   0xa508..0xa530  (40 bytes)
DATA_linea_6009:
	defb 030h,0a5h,079h,017h,04dh,025h,0efh,015h,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; a508  0.y.M%..:..].:.V
	defb 045h,025h,0efh,00fh,011h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h	; a518  E%....M%...A...(
	defb 012h,029h,03ah,089h,00eh,024h,000h,000h	; a528  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_6010: 6010 M%=5:GOSUB93:IFVE%=17ANDM%=0THENA$="SANCHO:UNA LLAVE
;   DEBERIA BUSCAR"+CHR$(13):A$=USR1(A$):GOTO36  ==> Si AYUDAR y no la marca 5
;   (la llave vista (pista)): A$="SANCHO:UNA LLAVE DEBERIA BUSCAR"+CHR$(13);
;   A$=USR1(A$)
;   0xa530..0xa586  (86 bytes)
DATA_linea_6010:
	defb 086h,0a5h,07ah,017h,04dh,025h,0efh,016h,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; a530  ..z.M%..:..].:.V
	defb 045h,025h,0efh,00fh,011h,0f6h,04dh,025h,0efh,011h,0dah,041h,024h,0efh,022h,053h	; a540  E%....M%...A$."S
	defb 041h,04eh,043h,048h,04fh,03ah,055h,04eh,041h,020h,04ch,04ch,041h,056h,045h,020h	; a550  ANCHO:UNA LLAVE 
	defb 044h,045h,042h,045h,052h,049h,041h,020h,042h,055h,053h,043h,041h,052h,022h,0f1h	; a560  DEBERIA BUSCAR".
	defb 0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h,028h,041h,024h,029h	; a570  ..(..):A$...(A$)
	defb 03ah,089h,00eh,024h,000h,000h	; a580

; ----------------------------------------------------------------------
; DATOS linea_6011: 6011 M%=6:GOSUB93:IFVE%=17ANDM%=0THENA=USR2(3):GOTO36  ==>
;   Si AYUDAR y no la marca 6 (armado caballero (pista)): dice el mensaje 3
;   <<SANCHO:"deberia armarse caballero">>
;   0xa586..0xa5ae  (40 bytes)
DATA_linea_6011:
	defb 0aeh,0a5h,07bh,017h,04dh,025h,0efh,017h,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; a586  ..{.M%..:..].:.V
	defb 045h,025h,0efh,00fh,011h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h	; a596  E%....M%...A...(
	defb 014h,029h,03ah,089h,00eh,024h,000h,000h	; a5a6  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_6012: 6012
;   M%=9:GOSUB93:OB%=7:GOSUB98:IFVE%=21ANDN1%=7ANDA%ANDM%=0THENOB%=7:RD%=0:GOSUB77:A=USR2(17):M%=9:GOSUB94:GOTO36
;   ==> Si PONER y ARMADURA y tienes o ves UNA ARMADURA y no la marca 9 (con
;   la armadura puesta): UNA ARMADURA pasa a ninguna parte; dice el mensaje 17
;   <<Te pones la armadura.>>; pone la marca 9 (con la armadura puesta)
;   0xa5ae..0xa606  (88 bytes)
DATA_linea_6012:
	defb 006h,0a6h,07ch,017h,04dh,025h,0efh,01ah,03ah,08dh,00eh,05dh,000h,03ah,04fh,042h	; a5ae  ..|.M%..:..].:OB
	defb 025h,0efh,018h,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h,0efh,00fh,015h	; a5be  %..:..b.:.VE%...
	defb 0f6h,04eh,031h,025h,0efh,018h,0f6h,041h,025h,0f6h,04dh,025h,0efh,011h,0dah,04fh	; a5ce  .N1%...A%.M%...O
	defb 042h,025h,0efh,018h,03ah,052h,044h,025h,0efh,011h,03ah,08dh,00eh,04dh,000h,03ah	; a5de  B%..:RD%..:..M.:
	defb 041h,0efh,0ddh,013h,028h,00fh,011h,029h,03ah,04dh,025h,0efh,01ah,03ah,08dh,00eh	; a5ee  A...(..):M%..:..
	defb 05eh,000h,03ah,089h,00eh,024h,000h,000h	; a5fe  ^.:..$..

; ----------------------------------------------------------------------
; DATOS linea_6013: 6013
;   M%=9:GOSUB93:IFVE%=21ANDN1%=7ANDM%THEN:A=USR2(18):GOTO36  ==> Si PONER y
;   ARMADURA y la marca 9 (con la armadura puesta): dice el mensaje 18 <<Ya la
;   llevas puesta.>>
;   0xa606..0xa634  (46 bytes)
DATA_linea_6013:
	defb 034h,0a6h,07dh,017h,04dh,025h,0efh,01ah,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; a606  4.}.M%..:..].:.V
	defb 045h,025h,0efh,00fh,015h,0f6h,04eh,031h,025h,0efh,018h,0f6h,04dh,025h,0dah,03ah	; a616  E%....N1%...M%.:
	defb 041h,0efh,0ddh,013h,028h,00fh,012h,029h,03ah,089h,00eh,024h,000h,000h	; a626  A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6014: 6014 M%=7:GOSUB93:IFVE%=17ANDM%=0THENA=USR2(4):GOTO36  ==>
;   Si AYUDAR y no la marca 7 (nadie la pone): dice el mensaje 4
;   <<SANCHO:"busca algun objeto para el balsamo de fierabras">>
;   0xa634..0xa65c  (40 bytes)
DATA_linea_6014:
	defb 05ch,0a6h,07eh,017h,04dh,025h,0efh,018h,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; a634  \.~.M%..:..].:.V
	defb 045h,025h,0efh,00fh,011h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h	; a644  E%....M%...A...(
	defb 015h,029h,03ah,089h,00eh,024h,000h,000h	; a654  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_6015: 6015
;   RESTORE6101:FORN%=1TO11:READOB%,MS%:GOSUB98:IFVE%=16ANDN1%=OB%ANDA%THENA=USR2(MS%):N%=11:NEXTN%:GOTO36:ELSENEXTN%
;   ==> Si EXAMINAR y la palabra es esa y tienes o ves UNA ARMADURA:
;   RESTORE6101; FORN%=1TO11; READOB%,MS%; A=USR2(MS%); N%=11; NEXTN%
;   0xa65c..0xa6ae  (82 bytes)
DATA_linea_6015:
	defb 0aeh,0a6h,07fh,017h,08ch,00eh,0d5h,017h,03ah,082h,04eh,025h,0efh,012h,0d9h,00fh	; a65c  ........:.N%....
	defb 00bh,03ah,087h,04fh,042h,025h,02ch,04dh,053h,025h,03ah,08dh,00eh,062h,000h,03ah	; a66c  .:.OB%,MS%:..b.:
	defb 08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,04fh,042h,025h,0f6h	; a67c  .VE%....N1%.OB%.
	defb 041h,025h,0dah,041h,0efh,0ddh,013h,028h,04dh,053h,025h,029h,03ah,04eh,025h,0efh	; a68c  A%.A...(MS%):N%.
	defb 00fh,00bh,03ah,083h,04eh,025h,03ah,089h,00eh,024h,000h,03ah,03ah,0a1h,083h,04eh	; a69c  ..:.N%:..$.::..N
	defb 025h,000h	; a6ac

; ----------------------------------------------------------------------
; DATOS linea_6016: 6016
;   M%=22:GOSUB93:OB%=11:GOSUB98:IFVE%=16ANDN1%=11ANDM%=0ANDA%THENA=USR2(113):GOTO36
;   ==> Si EXAMINAR y BOTELLA y no la marca 22 (la botella llena) y tienes o
;   ves UNA BOTELLA: dice el mensaje 113 <<Esta vacia.>>
;   0xa6ae..0xa6ee  (64 bytes)
DATA_linea_6016:
	defb 0eeh,0a6h,080h,017h,04dh,025h,0efh,00fh,016h,03ah,08dh,00eh,05dh,000h,03ah,04fh	; a6ae  ....M%...:..].:O
	defb 042h,025h,0efh,00fh,00bh,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h,0efh	; a6be  B%...:..b.:.VE%.
	defb 00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,00bh,0f6h,04dh,025h,0efh,011h,0f6h,041h	; a6ce  ...N1%....M%...A
	defb 025h,0dah,041h,0efh,0ddh,013h,028h,00fh,071h,029h,03ah,089h,00eh,024h,000h,000h	; a6de  %.A...(.q):..$..

; ----------------------------------------------------------------------
; DATOS linea_6017: 6017 IFVE%=16ANDN1%=11ANDM%ANDA%THENA=USR2(114:GOTO36  ==>
;   Si EXAMINAR y BOTELLA y la marca 22 (la botella llena) y tienes o ves UNA
;   BOTELLA: dice el mensaje 114 <<Esta llena de vino.>>
;   0xa6ee..0xa714  (38 bytes)
DATA_linea_6017:
	defb 014h,0a7h,081h,017h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a6ee  .....VE%....N1%.
	defb 00fh,00bh,0f6h,04dh,025h,0f6h,041h,025h,0dah,041h,0efh,0ddh,013h,028h,00fh,072h	; a6fe  ...M%.A%.A...(.r
	defb 03ah,089h,00eh,024h,000h,000h	; a70e

; ----------------------------------------------------------------------
; DATOS linea_6018: 6018 IFVE%=31THENA=USR2(120):GOTO36  ==> Si un insulto:
;   dice el mensaje 120 <<Esto lo seras tu.>>
;   0xa714..0xa72e  (26 bytes)
DATA_linea_6018:
	defb 02eh,0a7h,082h,017h,08bh,056h,045h,025h,0efh,00fh,01fh,0dah,041h,0efh,0ddh,013h	; a714  .....VE%....A...
	defb 028h,00fh,078h,029h,03ah,089h,00eh,024h,000h,000h	; a724  (.x):..$..

; ----------------------------------------------------------------------
; DATOS linea_6020: 6020 OB%=10:GOSUB98:IFVE%=23ANDA%=0THENA=USR2(126):GOTO36
;   ==> Si LUCHAR y no tienes o ves UNA ESPADA: dice el mensaje 126 <<No puedo
;   luchar sin armas.>>
;   0xa72e..0xa759  (43 bytes)
DATA_linea_6020:
	defb 059h,0a7h,084h,017h,04fh,042h,025h,0efh,00fh,00ah,03ah,08dh,00eh,062h,000h,03ah	; a72e  Y...OB%...:..b.:
	defb 08bh,056h,045h,025h,0efh,00fh,017h,0f6h,041h,025h,0efh,011h,0dah,041h,0efh,0ddh	; a73e  .VE%....A%...A..
	defb 013h,028h,00fh,07eh,029h,03ah,089h,00eh,024h,000h,000h	; a74e  .(.~):..$..

; ----------------------------------------------------------------------
; DATOS linea_6021: 6021 M%=23:GOSUB93:IFVE%=23ANDM%=0THENA=USR2(127):GOTO36
;   ==> Si LUCHAR y no la marca 23 (armado caballero): dice el mensaje 127
;   <<No eres todavia un caballero.>>
;   0xa759..0xa783  (42 bytes)
DATA_linea_6021:
	defb 083h,0a7h,085h,017h,04dh,025h,0efh,00fh,017h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a759  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,017h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h	; a769  VE%....M%...A...
	defb 028h,00fh,07fh,029h,03ah,089h,00eh,024h,000h,000h	; a779  (..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6023: 6023 IFVE%=27THENA=USR2(207):GOSUB96:GOSUB96:GOTO36  ==>
;   Si DORMIR: dice el mensaje 207 <<El tiempo pasa...>>; espera; espera
;   0xa783..0xa7a7  (36 bytes)
DATA_linea_6023:
	defb 0a7h,0a7h,087h,017h,08bh,056h,045h,025h,0efh,00fh,01bh,0dah,041h,0efh,0ddh,013h	; a783  .....VE%....A...
	defb 028h,00fh,0cfh,029h,03ah,08dh,00eh,060h,000h,03ah,08dh,00eh,060h,000h,03ah,089h	; a793  (..):..`.:..`.:.
	defb 00eh,024h,000h,000h	; a7a3

; ----------------------------------------------------------------------
; DATOS linea_6024: 6024 IFVE%=8ANDN1%=100THENA=USR2(156):GOTO36  ==> Si DEJAR
;   y CAMISA: dice el mensaje 156 <<No seas impudico.>>
;   0xa7a7..0xa7c7  (32 bytes)
DATA_linea_6024:
	defb 0c7h,0a7h,088h,017h,08bh,056h,045h,025h,0efh,019h,0f6h,04eh,031h,025h,0efh,00fh	; a7a7  .....VE%...N1%..
	defb 064h,0dah,041h,0efh,0ddh,013h,028h,00fh,09ch,029h,03ah,089h,00eh,024h,000h,000h	; a7b7  d.A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6025: 6025 IFVE%=22THENA=USR2(157):GOTO36  ==> Si ROMPER: dice
;   el mensaje 157 <<No seas bruto!>>
;   0xa7c7..0xa7e1  (26 bytes)
DATA_linea_6025:
	defb 0e1h,0a7h,089h,017h,08bh,056h,045h,025h,0efh,00fh,016h,0dah,041h,0efh,0ddh,013h	; a7c7  .....VE%....A...
	defb 028h,00fh,09dh,029h,03ah,089h,00eh,024h,000h,000h	; a7d7  (..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6026: 6026
;   RESTORE6102:FORN=1TO4:READOB%:GOSUB98:IFVE%=25ANDN1%=OB%ANDA%THENRD%=0:GOSUB77:A=USR2(129):POKE&HDADE,0:N=4:NEXTN:GOTO36:ELSENEXTN
;   ==> Si COMER y la palabra es esa y tienes o ves UNA ESPADA: RESTORE6102;
;   FORN=1TO4; READOB%; UNA ESPADA pasa a ninguna parte; dice el mensaje 129
;   <<Esquisito.>>; pone a cero &HDADE; N=4; NEXTN
;   0xa7e1..0xa83a  (89 bytes)
DATA_linea_6026:
	defb 03ah,0a8h,08ah,017h,08ch,00eh,0d6h,017h,03ah,082h,04eh,0efh,012h,0d9h,015h,03ah	; a7e1  :.......:.N....:
	defb 087h,04fh,042h,025h,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h,0efh,00fh	; a7f1  .OB%:..b.:.VE%..
	defb 019h,0f6h,04eh,031h,025h,0efh,04fh,042h,025h,0f6h,041h,025h,0dah,052h,044h,025h	; a801  ..N1%.OB%.A%.RD%
	defb 0efh,011h,03ah,08dh,00eh,04dh,000h,03ah,041h,0efh,0ddh,013h,028h,00fh,081h,029h	; a811  ..:..M.:A...(..)
	defb 03ah,098h,00ch,0deh,0dah,02ch,011h,03ah,04eh,0efh,015h,03ah,083h,04eh,03ah,089h	; a821  :....,.:N..:.N:.
	defb 00eh,024h,000h,03ah,03ah,0a1h,083h,04eh,000h	; a831  .$.::..N.

; ----------------------------------------------------------------------
; DATOS linea_6027: 6027 OB%=5:GOSUB98:IFVE%=25ANDN1%=5ANDA%THEN:GOTO92  ==>
;   Si COMER y AMANITA y tienes o ves UNA AMANITA PHALLOIDES: se acaba la
;   partida
;   0xa83a..0xa860  (38 bytes)
DATA_linea_6027:
	defb 060h,0a8h,08bh,017h,04fh,042h,025h,0efh,016h,03ah,08dh,00eh,062h,000h,03ah,08bh	; a83a  `...OB%..:..b.:.
	defb 056h,045h,025h,0efh,00fh,019h,0f6h,04eh,031h,025h,0efh,016h,0f6h,041h,025h,0dah	; a84a  VE%....N1%...A%.
	defb 03ah,089h,00eh,05ch,000h,000h	; a85a

; ----------------------------------------------------------------------
; DATOS linea_6028: 6028
;   RESTORE6103:RO%=PEEK(&HDF54):FORN=1TO5:READO%,MS%:IF(VE%=16ANDN1%=O%ANDRO%>30ANDRO%<40)THENA=USR2(MS%):N=5:NEXTN:GOTO36:ELSENEXTN
;   ==> Si (EXAMINAR y la palabra es esa y sitio > 30 y sitio < 40):
;   RESTORE6103; RO%=PEEK(&HDF54); FORN=1TO5; READO%,MS%; A=USR2(MS%); N=5;
;   NEXTN
;   0xa860..0xa8be  (94 bytes)
DATA_linea_6028:
	defb 0beh,0a8h,08ch,017h,08ch,00eh,0d7h,017h,03ah,052h,04fh,025h,0efh,0ffh,097h,028h	; a860  ........:RO%...(
	defb 00ch,054h,0dfh,029h,03ah,082h,04eh,0efh,012h,0d9h,016h,03ah,087h,04fh,025h,02ch	; a870  .T.):.N....:.O%,
	defb 04dh,053h,025h,03ah,08bh,028h,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h	; a880  MS%:.(VE%....N1%
	defb 0efh,04fh,025h,0f6h,052h,04fh,025h,0eeh,00fh,01eh,0f6h,052h,04fh,025h,0f0h,00fh	; a890  .O%.RO%....RO%..
	defb 028h,029h,0dah,041h,0efh,0ddh,013h,028h,04dh,053h,025h,029h,03ah,04eh,0efh,016h	; a8a0  ().A...(MS%):N..
	defb 03ah,083h,04eh,03ah,089h,00eh,024h,000h,03ah,03ah,0a1h,083h,04eh,000h	; a8b0  :.N:..$.::..N.

; ----------------------------------------------------------------------
; DATOS linea_6029: 6029
;   RESTORE6104:RO%=PEEK(&HDF54):FORN=1TO6:READO%,MS%:IF(VE%=16ANDN1%=O%ANDRO%<20)THENA=USR2(MS%):N=6:NEXTN:GOTO36:ELSENEXTN
;   ==> Si (EXAMINAR y la palabra es esa y sitio < 20): RESTORE6104;
;   RO%=PEEK(&HDF54); FORN=1TO6; READO%,MS%; A=USR2(MS%); N=6; NEXTN
;   0xa8be..0xa915  (87 bytes)
DATA_linea_6029:
	defb 015h,0a9h,08dh,017h,08ch,00eh,0d8h,017h,03ah,052h,04fh,025h,0efh,0ffh,097h,028h	; a8be  ........:RO%...(
	defb 00ch,054h,0dfh,029h,03ah,082h,04eh,0efh,012h,0d9h,017h,03ah,087h,04fh,025h,02ch	; a8ce  .T.):.N....:.O%,
	defb 04dh,053h,025h,03ah,08bh,028h,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h	; a8de  MS%:.(VE%....N1%
	defb 0efh,04fh,025h,0f6h,052h,04fh,025h,0f0h,00fh,014h,029h,0dah,041h,0efh,0ddh,013h	; a8ee  .O%.RO%...).A...
	defb 028h,04dh,053h,025h,029h,03ah,04eh,0efh,017h,03ah,083h,04eh,03ah,089h,00eh,024h	; a8fe  (MS%):N..:.N:..$
	defb 000h,03ah,03ah,0a1h,083h,04eh,000h	; a90e

; ----------------------------------------------------------------------
; DATOS linea_6030: 6030
;   IF(VE%=5ORVE%=35)ANDN1%=45ANDRO%>40ANDRO%<50THENA=USR2(58):GOTO92  ==> Si
;   (ARRIBA o ESCALAR) y ARBOLES y sitio > 40 y sitio < 50: dice el mensaje 58
;   <<Empiezas a escalarlo pero cuando estas llegando a la cima das un paso en
;   falso y te caes.>>; se acaba la partida
;   0xa915..0xa94c  (55 bytes)
DATA_linea_6030:
	defb 04ch,0a9h,08eh,017h,08bh,028h,056h,045h,025h,0efh,016h,0f7h,056h,045h,025h,0efh	; a915  L....(VE%...VE%.
	defb 00fh,023h,029h,0f6h,04eh,031h,025h,0efh,00fh,02dh,0f6h,052h,04fh,025h,0eeh,00fh	; a925  .#).N1%..-.RO%..
	defb 028h,0f6h,052h,04fh,025h,0f0h,00fh,032h,0dah,041h,0efh,0ddh,013h,028h,00fh,03ah	; a935  (.RO%..2.A...(.:
	defb 029h,03ah,089h,00eh,05ch,000h,000h	; a945

; ----------------------------------------------------------------------
; DATOS linea_6031: 6031
;   RESTORE6105:RO%=PEEK(&HDF54):FORN=1TO4:READO%,MS%:IF(VE%=16ANDN1%=O%ANDRO%>40ANDRO%<50)THENA=USR2(MS%):N=4:NEXTN:GOTO36:ELSENEXTN
;   ==> Si (EXAMINAR y la palabra es esa y sitio > 40 y sitio < 50):
;   RESTORE6105; RO%=PEEK(&HDF54); FORN=1TO4; READO%,MS%; A=USR2(MS%); N=4;
;   NEXTN
;   0xa94c..0xa9aa  (94 bytes)
DATA_linea_6031:
	defb 0aah,0a9h,08fh,017h,08ch,00eh,0d9h,017h,03ah,052h,04fh,025h,0efh,0ffh,097h,028h	; a94c  ........:RO%...(
	defb 00ch,054h,0dfh,029h,03ah,082h,04eh,0efh,012h,0d9h,015h,03ah,087h,04fh,025h,02ch	; a95c  .T.):.N....:.O%,
	defb 04dh,053h,025h,03ah,08bh,028h,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h	; a96c  MS%:.(VE%....N1%
	defb 0efh,04fh,025h,0f6h,052h,04fh,025h,0eeh,00fh,028h,0f6h,052h,04fh,025h,0f0h,00fh	; a97c  .O%.RO%..(.RO%..
	defb 032h,029h,0dah,041h,0efh,0ddh,013h,028h,04dh,053h,025h,029h,03ah,04eh,0efh,015h	; a98c  2).A...(MS%):N..
	defb 03ah,083h,04eh,03ah,089h,00eh,024h,000h,03ah,03ah,0a1h,083h,04eh,000h	; a99c  :.N:..$.::..N.

; ----------------------------------------------------------------------
; DATOS linea_6032: 6032
;   RESTORE6106:RO%=PEEK(&HDF54):FORN=1TO3:READO%,MS%:IF(VE%=16ANDN1%=O%ANDRO%>20ANDRO%<30)THENA=USR2(MS%):N=3:NEXTN:GOTO36:ELSENEXTN
;   ==> Si (EXAMINAR y la palabra es esa y sitio > 20 y sitio < 30):
;   RESTORE6106; RO%=PEEK(&HDF54); FORN=1TO3; READO%,MS%; A=USR2(MS%); N=3;
;   NEXTN
;   0xa9aa..0xaa08  (94 bytes)
DATA_linea_6032:
	defb 008h,0aah,090h,017h,08ch,00eh,0dah,017h,03ah,052h,04fh,025h,0efh,0ffh,097h,028h	; a9aa  ........:RO%...(
	defb 00ch,054h,0dfh,029h,03ah,082h,04eh,0efh,012h,0d9h,014h,03ah,087h,04fh,025h,02ch	; a9ba  .T.):.N....:.O%,
	defb 04dh,053h,025h,03ah,08bh,028h,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h	; a9ca  MS%:.(VE%....N1%
	defb 0efh,04fh,025h,0f6h,052h,04fh,025h,0eeh,00fh,014h,0f6h,052h,04fh,025h,0f0h,00fh	; a9da  .O%.RO%....RO%..
	defb 01eh,029h,0dah,041h,0efh,0ddh,013h,028h,04dh,053h,025h,029h,03ah,04eh,0efh,014h	; a9ea  .).A...(MS%):N..
	defb 03ah,083h,04eh,03ah,089h,00eh,024h,000h,03ah,03ah,0a1h,083h,04eh,000h	; a9fa  :.N:..$.::..N.

; ----------------------------------------------------------------------
; DATOS linea_6097: 6097
;   IFVE%=1ORVE%=2ORVE%=3ORVE%=4ORVE%=5ORVE%=6THENA=USR2(128):GOTO36  ==> Si
;   NORTE o SUR o ESTE o OESTE o ARRIBA o BAJAR: dice el mensaje 128 <<No
;   puedo ir en esa direccion.>>
;   0xaa08..0xaa3f  (55 bytes)
DATA_linea_6097:
	defb 03fh,0aah,0d1h,017h,08bh,056h,045h,025h,0efh,012h,0f7h,056h,045h,025h,0efh,013h	; aa08  ?....VE%...VE%..
	defb 0f7h,056h,045h,025h,0efh,014h,0f7h,056h,045h,025h,0efh,015h,0f7h,056h,045h,025h	; aa18  .VE%...VE%...VE%
	defb 0efh,016h,0f7h,056h,045h,025h,0efh,017h,0dah,041h,0efh,0ddh,013h,028h,00fh,080h	; aa28  ...VE%...A...(..
	defb 029h,03ah,089h,00eh,024h,000h,000h	; aa38

; ----------------------------------------------------------------------
; DATOS linea_6098: 6098 IFVE%=16THENA=USR2(125):GOTO36  ==> Si EXAMINAR: dice
;   el mensaje 125 <<No veo nada en especial.>>
;   0xaa3f..0xaa59  (26 bytes)
DATA_linea_6098:
	defb 059h,0aah,0d2h,017h,08bh,056h,045h,025h,0efh,00fh,010h,0dah,041h,0efh,0ddh,013h	; aa3f  Y....VE%....A...
	defb 028h,00fh,07dh,029h,03ah,089h,00eh,024h,000h,000h	; aa4f  (.}):..$..

; ----------------------------------------------------------------------
; DATOS linea_6099: 6099 A=USR2(242)
;   0xaa59..0xaa66  (13 bytes)
DATA_linea_6099:
	defb 066h,0aah,0d3h,017h,041h,0efh,0ddh,013h,028h,00fh,0f2h,029h,000h	; aa59  f...A...(..).

; ----------------------------------------------------------------------
; DATOS linea_6100: 6100 GOTO40  ==> Otra orden
;   0xaa66..0xaa6f  (9 bytes)
DATA_linea_6100:
	defb 06fh,0aah,0d4h,017h,089h,00eh,028h,000h,000h	; aa66  o.....(..

; ----------------------------------------------------------------------
; DATOS linea_6101: 6101
;   DATA1,109,2,108,4,107,5,107,13,110,14,110,8,110,3,111,15,112,12,36,10,115
;   ==> Objeto y mensaje de EXAMINAR
;   0xaa6f..0xaaba  (75 bytes)
DATA_linea_6101:
	defb 0bah,0aah,0d5h,017h,084h,031h,02ch,031h,030h,039h,02ch,032h,02ch,031h,030h,038h	; aa6f  .....1,109,2,108
	defb 02ch,034h,02ch,031h,030h,037h,02ch,035h,02ch,031h,030h,037h,02ch,031h,033h,02ch	; aa7f  ,4,107,5,107,13,
	defb 031h,031h,030h,02ch,031h,034h,02ch,031h,031h,030h,02ch,038h,02ch,031h,031h,030h	; aa8f  110,14,110,8,110
	defb 02ch,033h,02ch,031h,031h,031h,02ch,031h,035h,02ch,031h,031h,032h,02ch,031h,032h	; aa9f  ,3,111,15,112,12
	defb 02ch,033h,036h,02ch,031h,030h,02ch,031h,031h,035h,000h	; aaaf  ,36,10,115.

; ----------------------------------------------------------------------
; DATOS linea_6102: 6102 DATA1,3,2,4  ==> Lo que se come sin morir
;   0xaaba..0xaac7  (13 bytes)
DATA_linea_6102:
	defb 0c7h,0aah,0d6h,017h,084h,031h,02ch,033h,02ch,032h,02ch,034h,000h	; aaba  .....1,3,2,4.

; ----------------------------------------------------------------------
; DATOS linea_6103: 6103 DATA44,49,30,50,36,51,23,35,38,99  ==> Nombre y
;   mensaje de EXAMINAR en las calles (sitios 31 a 39)
;   0xaac7..0xaaea  (35 bytes)
DATA_linea_6103:
	defb 0eah,0aah,0d7h,017h,084h,034h,034h,02ch,034h,039h,02ch,033h,030h,02ch,035h,030h	; aac7  .....44,49,30,50
	defb 02ch,033h,036h,02ch,035h,031h,02ch,032h,033h,02ch,033h,035h,02ch,033h,038h,02ch	; aad7  ,36,51,23,35,38,
	defb 039h,039h,000h	; aae7

; ----------------------------------------------------------------------
; DATOS linea_6104: 6104 DATA36,14,37,15,30,13,23,43,42,48,38,96  ==> Nombre y
;   mensaje de EXAMINAR bajo techo (menos de 20)
;   0xaaea..0xab13  (41 bytes)
DATA_linea_6104:
	defb 013h,0abh,0d8h,017h,084h,033h,036h,02ch,031h,034h,02ch,033h,037h,02ch,031h,035h	; aaea  .....36,14,37,15
	defb 02ch,033h,030h,02ch,031h,033h,02ch,032h,033h,02ch,034h,033h,02ch,034h,032h,02ch	; aafa  ,30,13,23,43,42,
	defb 034h,038h,02ch,033h,038h,02ch,039h,036h,000h	; ab0a  48,38,96.

; ----------------------------------------------------------------------
; DATOS linea_6105: 6105 DATA45,57,36,51,65,101,45,102  ==> Nombre y mensaje
;   de EXAMINAR en el bosque (41 a 49)
;   0xab13..0xab32  (31 bytes)
DATA_linea_6105:
	defb 032h,0abh,0d9h,017h,084h,034h,035h,02ch,035h,037h,02ch,033h,036h,02ch,035h,031h	; ab13  2....45,57,36,51
	defb 02ch,036h,035h,02ch,031h,030h,031h,02ch,034h,035h,02ch,031h,030h,032h,000h	; ab23  ,65,101,45,102.

; ----------------------------------------------------------------------
; DATOS linea_6106: 6106 DATA36,59,46,60,65,101  ==> Nombre y mensaje de
;   EXAMINAR en los caminos (21 a 29)
;   0xab32..0xab4a  (24 bytes)
DATA_linea_6106:
	defb 04ah,0abh,0dah,017h,084h,033h,036h,02ch,035h,039h,02ch,034h,036h,02ch,036h,030h	; ab32  J....36,59,46,60
	defb 02ch,036h,035h,02ch,031h,030h,031h,000h	; ab42  ,65,101.

; ----------------------------------------------------------------------
; DATOS linea_7000: 7000
;   M%=100:GOSUB93:IFM%THENRETURN:ELSEA=USR0(&HDFCD):LI%=PEEK(&HDF54)+7100:GOSUB91:POKE&H8021,&HE:POKE&H8022,L%:POKE&H8023,H%:GOSUB4
;   ==> Si hay dibujos, borra el hueco y busca el DATA del sitio
;   0xab4a..0xab9e  (84 bytes)
DATA_linea_7000:
	defb 09eh,0abh,058h,01bh,04dh,025h,0efh,00fh,064h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; ab4a  ..X.M%..d:..].:.
	defb 04dh,025h,0dah,08eh,03ah,03ah,0a1h,041h,0efh,0ddh,011h,028h,00ch,0cdh,0dfh,029h	; ab5a  M%..::.A...(...)
	defb 03ah,04ch,049h,025h,0efh,0ffh,097h,028h,00ch,054h,0dfh,029h,0f1h,01ch,0bch,01bh	; ab6a  :LI%...(.T.)....
	defb 03ah,08dh,00eh,05bh,000h,03ah,098h,00ch,021h,080h,02ch,00ch,00eh,000h,03ah,098h	; ab7a  :..[.:..!.,...:.
	defb 00ch,022h,080h,02ch,04ch,025h,03ah,098h,00ch,023h,080h,02ch,048h,025h,03ah,08dh	; ab8a  .".,L%:..#.,H%:.
	defb 00eh,004h,000h,000h	; ab9a

; ----------------------------------------------------------------------
; DATOS linea_7001: 7001 READ D%:IFD%=255THENRETURN  ==> Lee la direccion de
;   un trozo; 255, ya no hay mas
;   0xab9e..0xabb0  (18 bytes)
DATA_linea_7001:
	defb 0b0h,0abh,059h,01bh,087h,020h,044h,025h,03ah,08bh,044h,025h,0efh,00fh,0ffh,0dah	; ab9e  ..Y.. D%:.D%....
	defb 08eh,000h	; abae

; ----------------------------------------------------------------------
; DATOS linea_7002: 7002 A=USR9(D%):GOTO7001  ==> Lo dibuja
;   0xabb0..0xabc2  (18 bytes)
DATA_linea_7002:
	defb 0c2h,0abh,05ah,01bh,041h,0efh,0ddh,01ah,028h,044h,025h,029h,03ah,089h,00eh,059h	; abb0  ..Z.A...(D%):..Y
	defb 01bh,000h	; abc0

; ----------------------------------------------------------------------
; DATOS linea_7101: 7101 DATA &h0,&H935,&HFF  ==> Los dibujos de: La
;   biblioteca
;   0xabc2..0xabd7  (21 bytes)
DATA_linea_7101:
	defb 0d7h,0abh,0bdh,01bh,084h,020h,026h,068h,030h,02ch,026h,048h,039h,033h,035h,02ch	; abc2  ..... &h0,&H935,
	defb 026h,048h,046h,046h,000h	; abd2

; ----------------------------------------------------------------------
; DATOS linea_7102: 7102 DATA&H1966,&H217E,&HFF  ==> Los dibujos de: Tu
;   habitacion
;   0xabd7..0xabef  (24 bytes)
DATA_linea_7102:
	defb 0efh,0abh,0beh,01bh,084h,026h,048h,031h,039h,036h,036h,02ch,026h,048h,032h,031h	; abd7  .....&H1966,&H21
	defb 037h,045h,02ch,026h,048h,046h,046h,000h	; abe7  7E,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7103: 7103 DATA&HFF  ==> Los dibujos de: El baul
;   0xabef..0xabf9  (10 bytes)
DATA_linea_7103:
	defb 0f9h,0abh,0bfh,01bh,084h,026h,048h,046h,046h,000h	; abef  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7104: 7104 DATA&H77D0,&HFF  ==> Los dibujos de: La cocina
;   0xabf9..0xac0a  (17 bytes)
DATA_linea_7104:
	defb 00ah,0ach,0c0h,01bh,084h,026h,048h,037h,037h,044h,030h,02ch,026h,048h,046h,046h	; abf9  .....&H77D0,&HFF
	defb 000h	; ac09

; ----------------------------------------------------------------------
; DATOS linea_7105: 7105 DATA&HFF  ==> Los dibujos de: El zaguan
;   0xac0a..0xac14  (10 bytes)
DATA_linea_7105:
	defb 014h,0ach,0c1h,01bh,084h,026h,048h,046h,046h,000h	; ac0a  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7106: 7106 DATA&HFF  ==> Los dibujos de: El portalon
;   0xac14..0xac1e  (10 bytes)
DATA_linea_7106:
	defb 01eh,0ach,0c2h,01bh,084h,026h,048h,046h,046h,000h	; ac14  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7107: 7107 DATA&H0,&H5D1,&HFF  ==> Los dibujos de: El comedor
;   0xac1e..0xac32  (20 bytes)
DATA_linea_7107:
	defb 032h,0ach,0c3h,01bh,084h,026h,048h,030h,02ch,026h,048h,035h,044h,031h,02ch,026h	; ac1e  2....&H0,&H5D1,&
	defb 048h,046h,046h,000h	; ac2e

; ----------------------------------------------------------------------
; DATOS linea_7108: 7108 DATA&H1966,&H232A,&HFF  ==> Los dibujos de:
;   Dormitorio de la venta
;   0xac32..0xac4a  (24 bytes)
DATA_linea_7108:
	defb 04ah,0ach,0c4h,01bh,084h,026h,048h,031h,039h,036h,036h,02ch,026h,048h,032h,033h	; ac32  J....&H1966,&H23
	defb 032h,041h,02ch,026h,048h,046h,046h,000h	; ac42  2A,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7109: 7109 DATA&HFF  ==> Los dibujos de: Pasillo de la antorcha
;   0xac4a..0xac54  (10 bytes)
DATA_linea_7109:
	defb 054h,0ach,0c5h,01bh,084h,026h,048h,046h,046h,000h	; ac4a  T....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7110: 7110 DATA&HFF  ==> Los dibujos de: El patio
;   0xac54..0xac5e  (10 bytes)
DATA_linea_7110:
	defb 05eh,0ach,0c6h,01bh,084h,026h,048h,046h,046h,000h	; ac54  ^....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7112: 7112 DATA&HFF  ==> Los dibujos de: Recibidor de la venta
;   0xac5e..0xac68  (10 bytes)
DATA_linea_7112:
	defb 068h,0ach,0c8h,01bh,084h,026h,048h,046h,046h,000h	; ac5e  h....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7113: 7113 DATA&H0,&H5D1,&HFF  ==> Los dibujos de: Comedor de la
;   venta
;   0xac68..0xac7c  (20 bytes)
DATA_linea_7113:
	defb 07ch,0ach,0c9h,01bh,084h,026h,048h,030h,02ch,026h,048h,035h,044h,031h,02ch,026h	; ac68  |....&H0,&H5D1,&
	defb 048h,046h,046h,000h	; ac78

; ----------------------------------------------------------------------
; DATOS linea_7114: 7114 DATA&H1966,&H24CA,&HFF  ==> Los dibujos de:
;   Dormitorio de la posada
;   0xac7c..0xac94  (24 bytes)
DATA_linea_7114:
	defb 094h,0ach,0cah,01bh,084h,026h,048h,031h,039h,036h,036h,02ch,026h,048h,032h,034h	; ac7c  .....&H1966,&H24
	defb 043h,041h,02ch,026h,048h,046h,046h,000h	; ac8c  CA,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7115: 7115 DATA&HFF  ==> Los dibujos de: El rellano
;   0xac94..0xac9e  (10 bytes)
DATA_linea_7115:
	defb 09eh,0ach,0cbh,01bh,084h,026h,048h,046h,046h,000h	; ac94  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7116: 7116 DATA&HFF  ==> Los dibujos de: La bodega
;   0xac9e..0xaca8  (10 bytes)
DATA_linea_7116:
	defb 0a8h,0ach,0cch,01bh,084h,026h,048h,046h,046h,000h	; ac9e  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7117: 7117 DATA&HFF  ==> Los dibujos de: La escalera
;   0xaca8..0xacb2  (10 bytes)
DATA_linea_7117:
	defb 0b2h,0ach,0cdh,01bh,084h,026h,048h,046h,046h,000h	; aca8  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7118: 7118 DATA&HFF  ==> Los dibujos de: Recibidor de la posada
;   0xacb2..0xacbc  (10 bytes)
DATA_linea_7118:
	defb 0bch,0ach,0ceh,01bh,084h,026h,048h,046h,046h,000h	; acb2  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7121: 7121 DATA&HFF  ==> Los dibujos de: Detras del muro
;   0xacbc..0xacc6  (10 bytes)
DATA_linea_7121:
	defb 0c6h,0ach,0d1h,01bh,084h,026h,048h,046h,046h,000h	; acbc  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7122: 7122 DATA&HFF  ==> Los dibujos de: El muro
;   0xacc6..0xacd0  (10 bytes)
DATA_linea_7122:
	defb 0d0h,0ach,0d2h,01bh,084h,026h,048h,046h,046h,000h	; acc6  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7125: 7125 DATA&HFF  ==> Los dibujos de: La Mancha
;   0xacd0..0xacda  (10 bytes)
DATA_linea_7125:
	defb 0dah,0ach,0d5h,01bh,084h,026h,048h,046h,046h,000h	; acd0  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7126: 7126 DATA&H6A4A,&H3A3A,&HFF  ==> Los dibujos de: La venta
;   0xacda..0xacf2  (24 bytes)
DATA_linea_7126:
	defb 0f2h,0ach,0d6h,01bh,084h,026h,048h,036h,041h,034h,041h,02ch,026h,048h,033h,041h	; acda  .....&H6A4A,&H3A
	defb 033h,041h,02ch,026h,048h,046h,046h,000h	; acea  3A,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7127: 7127 DATA&HFF  ==> Los dibujos de: Las ovejas
;   0xacf2..0xacfc  (10 bytes)
DATA_linea_7127:
	defb 0fch,0ach,0d7h,01bh,084h,026h,048h,046h,046h,000h	; acf2  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7131: 7131 DATA&H26D7,&H31F2,&HFF  ==> Los dibujos de: El arco
;   0xacfc..0xad14  (24 bytes)
DATA_linea_7131:
	defb 014h,0adh,0dbh,01bh,084h,026h,048h,032h,036h,044h,037h,02ch,026h,048h,033h,031h	; acfc  .....&H26D7,&H31
	defb 046h,032h,02ch,026h,048h,046h,046h,000h	; ad0c  F2,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7132: 7132 DATA&H26D7,&H2F09,&HFF  ==> Los dibujos de:
;   Argamasilla: el bando
;   0xad14..0xad2c  (24 bytes)
DATA_linea_7132:
	defb 02ch,0adh,0dch,01bh,084h,026h,048h,032h,036h,044h,037h,02ch,026h,048h,032h,046h	; ad14  ,....&H26D7,&H2F
	defb 030h,039h,02ch,026h,048h,046h,046h,000h	; ad24  09,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7133: 7133 DATA&H26D7,&H34E6,&H3871,&HFF  ==> Los dibujos de:
;   Calles
;   0xad2c..0xad4b  (31 bytes)
DATA_linea_7133:
	defb 04bh,0adh,0ddh,01bh,084h,026h,048h,032h,036h,044h,037h,02ch,026h,048h,033h,034h	; ad2c  K....&H26D7,&H34
	defb 045h,036h,02ch,026h,048h,033h,038h,037h,031h,02ch,026h,048h,046h,046h,000h	; ad3c  E6,&H3871,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7134: 7134 DATA&H26D7,&H34E6,&H393C,&HFF  ==> Los dibujos de:
;   Fin del pueblo
;   0xad4b..0xad6a  (31 bytes)
DATA_linea_7134:
	defb 06ah,0adh,0deh,01bh,084h,026h,048h,032h,036h,044h,037h,02ch,026h,048h,033h,034h	; ad4b  j....&H26D7,&H34
	defb 045h,036h,02ch,026h,048h,033h,039h,033h,043h,02ch,026h,048h,046h,046h,000h	; ad5b  E6,&H393C,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7141: 7141 DATA&H3D9D,&H3A3A,&HFF  ==> Los dibujos de: La posada
;   0xad6a..0xad82  (24 bytes)
DATA_linea_7141:
	defb 082h,0adh,0e5h,01bh,084h,026h,048h,033h,044h,039h,044h,02ch,026h,048h,033h,041h	; ad6a  .....&H3D9D,&H3A
	defb 033h,041h,02ch,026h,048h,046h,046h,000h	; ad7a  3A,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7142: 7142 DATA&H3D9D,&H3A3A,&HFF  ==> Los dibujos de: El pinar
;   0xad82..0xad9a  (24 bytes)
DATA_linea_7142:
	defb 09ah,0adh,0e6h,01bh,084h,026h,048h,033h,044h,039h,044h,02ch,026h,048h,033h,041h	; ad82  .....&H3D9D,&H3A
	defb 033h,041h,02ch,026h,048h,046h,046h,000h	; ad92  3A,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7143: 7143 DATA&H3D9D,&H3A3A,&HFF  ==> Los dibujos de: El
;   manzano
;   0xad9a..0xadb2  (24 bytes)
DATA_linea_7143:
	defb 0b2h,0adh,0e7h,01bh,084h,026h,048h,033h,044h,039h,044h,02ch,026h,048h,033h,041h	; ad9a  .....&H3D9D,&H3A
	defb 033h,041h,02ch,026h,048h,046h,046h,000h	; adaa  3A,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7144: 7144 DATA &H6A4A,&HFF  ==> Los dibujos de: El bosque
;   0xadb2..0xadc4  (18 bytes)
DATA_linea_7144:
	defb 0c4h,0adh,0e8h,01bh,084h,020h,026h,048h,036h,041h,034h,041h,02ch,026h,048h,046h	; adb2  ..... &H6A4A,&HF
	defb 046h,000h	; adc2

; ----------------------------------------------------------------------
; DATOS linea_7145: 7145 DATA&H3D9D,&H3A3A,&HFF  ==> Los dibujos de: El
;   acantilado
;   0xadc4..0xaddc  (24 bytes)
DATA_linea_7145:
	defb 0dch,0adh,0e9h,01bh,084h,026h,048h,033h,044h,039h,044h,02ch,026h,048h,033h,041h	; adc4  .....&H3D9D,&H3A
	defb 033h,041h,02ch,026h,048h,046h,046h,000h	; add4  3A,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7146: 7146 DATA&H3D9D,&HFF  ==> Los dibujos de: Al otro lado
;   0xaddc..0xaded  (17 bytes)
DATA_linea_7146:
	defb 0edh,0adh,0eah,01bh,084h,026h,048h,033h,044h,039h,044h,02ch,026h,048h,046h,046h	; addc  .....&H3D9D,&HFF
	defb 000h	; adec

; ----------------------------------------------------------------------
; DATOS linea_7300: 7300 A$="ERROR DE CARGA O
;   GRABACION"+CHR$(13):A$=USR1(A$):A$=INPUT$(1):RESUME7301  ==> Cualquier
;   error del BASIC acaba aqui, sea de la cinta o no
;   0xaded..0xae30  (67 bytes)
DATA_linea_7300:
	defb 030h,0aeh,084h,01ch,041h,024h,0efh,022h,045h,052h,052h,04fh,052h,020h,044h,045h	; aded  0...A$."ERROR DE
	defb 020h,043h,041h,052h,047h,041h,020h,04fh,020h,047h,052h,041h,042h,041h,043h,049h	; adfd   CARGA O GRABACI
	defb 04fh,04eh,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h	; ae0d  ON"...(..):A$...
	defb 028h,041h,024h,029h,03ah,041h,024h,0efh,085h,024h,028h,012h,029h,03ah,0a7h,00eh	; ae1d  (A$):A$..$(.):..
	defb 085h,01ch,000h	; ae2d

; ----------------------------------------------------------------------
; DATOS linea_7301: 7301 RETURN  ==> Un RETURN que puede no tener de donde
;   volver
;   0xae30..0xae36  (6 bytes)
DATA_linea_7301:
	defb 036h,0aeh,085h,01ch,08eh,000h	; ae30

; ----------------------------------------------------------------------
; DATOS fin_del_programa: el enlace a 0 que acaba el programa
;   0xae36..0xae38  (2 bytes)
DATA_fin_del_programa:
	defb 000h,000h	; ae36
