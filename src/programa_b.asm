; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - la aventura, en BASIC (QUIJ2, cara B)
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
; DATOS linea_3: 3 GOTO100  ==> El salto a la tabla del sitio: la 90 escribe
;   aqui el numero de linea, sitio x 100
;   0x8013..0x801c  (9 bytes)
DATA_linea_3:
	defb 01ch,080h,003h,000h,089h,00eh,064h,000h,000h	; 8013  ......d..

; ----------------------------------------------------------------------
; DATOS linea_4: 4 RESTORE7101:RETURN  ==> Pone el DATA en el dibujo del
;   sitio: la 7000 escribe aqui el numero, 7100 + sitio
;   0x801c..0x8027  (11 bytes)
DATA_linea_4:
	defb 027h,080h,004h,000h,08ch,00eh,0bdh,01bh,03ah,08eh,000h	; 801c  '.......:..

; ----------------------------------------------------------------------
; DATOS linea_9: 9 POKE&HFBB1,1:CLEAR200,&HD750:ONERRORGOTO8002  ==> 0xFBB1 a
;   1 deja sin efecto CTRL+STOP; si algo falla, a la linea de los errores
;   0x8027..0x8041  (26 bytes)
DATA_linea_9:
	defb 041h,080h,009h,000h,098h,00ch,0b1h,0fbh,02ch,012h,03ah,092h,00fh,0c8h,02ch,00ch	; 8027  A.......,.:...,.
	defb 050h,0d7h,03ah,095h,0a6h,089h,00eh,042h,01fh,000h	; 8037  P.:....B..

; ----------------------------------------------------------------------
; DATOS linea_10: 10
;   COLOR15,1,1:SCREEN2:DEFUSR0=&HDF59:DEFUSR1=&HDFBF:DEFUSR2=&HDFB5:DEFUSR3=&HDFA1:DEFUSR4=&HDF97:DEFUSR5=&HDFAB:DEFUSR6=&HDF79:DEFUSR7=&HDF8D:DEFUSR8=&HDF83:DEFUSR9=&HD800
;   ==> La pantalla y las diez USR, que son los puentes del listado dibuja
;   0x8041..0x80a0  (95 bytes)
DATA_linea_10:
	defb 0a0h,080h,00ah,000h,0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah,0c5h,013h,03ah,097h	; 8041  .......,.,.:..:.
	defb 0ddh,011h,0efh,00ch,059h,0dfh,03ah,097h,0ddh,012h,0efh,00ch,0bfh,0dfh,03ah,097h	; 8051  ....Y.:.......:.
	defb 0ddh,013h,0efh,00ch,0b5h,0dfh,03ah,097h,0ddh,014h,0efh,00ch,0a1h,0dfh,03ah,097h	; 8061  ......:.......:.
	defb 0ddh,015h,0efh,00ch,097h,0dfh,03ah,097h,0ddh,016h,0efh,00ch,0abh,0dfh,03ah,097h	; 8071  ......:.......:.
	defb 0ddh,017h,0efh,00ch,079h,0dfh,03ah,097h,0ddh,018h,0efh,00ch,08dh,0dfh,03ah,097h	; 8081  ....y.:.......:.
	defb 0ddh,019h,0efh,00ch,083h,0dfh,03ah,097h,0ddh,01ah,0efh,00ch,000h,0d8h,000h	; 8091  ......:........

; ----------------------------------------------------------------------
; DATOS linea_25: 25 PV%=0:A=USR0(&H700B):A=USR0(&H73F0):A=USR0(&HDFCD)  ==>
;   Prepara la letra y los sitios, y borra el hueco del dibujo
;   0x80a0..0x80c8  (40 bytes)
DATA_linea_25:
	defb 0c8h,080h,019h,000h,050h,056h,025h,0efh,011h,03ah,041h,0efh,0ddh,011h,028h,00ch	; 80a0  ....PV%..:A...(.
	defb 00bh,070h,029h,03ah,041h,0efh,0ddh,011h,028h,00ch,0f0h,073h,029h,03ah,041h,0efh	; 80b0  .p):A...(..s):A.
	defb 0ddh,011h,028h,00ch,0cdh,0dfh,029h,000h	; 80c0  ..(...).

; ----------------------------------------------------------------------
; DATOS linea_30: 30 A$="     DON QUIJOTE PARTE II"+CHR$(13):A$=USR1(A$):A$="
;   PROGRAMA:EGROJ"+CHR$(13):A$=USR1(A$):A$="   VERSION MSX:MARCOS
;   JOURON"+CHR$(13):A$=USR1(A$):A$="    GRAFICOS:PABLO Y
;   EGROJ"+CHR$(13):A$=USR1(A$):A$="COPYRIGHT DINAMIC SOFTWARE 1987"  ==> El
;   titulo, linea a linea
;   0x80c8..0x81b2  (234 bytes)
DATA_linea_30:
	defb 0b2h,081h,01eh,000h,041h,024h,0efh,022h,020h,020h,020h,020h,020h,044h,04fh,04eh	; 80c8  ....A$."     DON
	defb 020h,051h,055h,049h,04ah,04fh,054h,045h,020h,050h,041h,052h,054h,045h,020h,049h	; 80d8   QUIJOTE PARTE I
	defb 049h,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h,028h	; 80e8  I"...(..):A$...(
	defb 041h,024h,029h,03ah,041h,024h,0efh,022h,020h,020h,020h,020h,020h,020h,020h,020h	; 80f8  A$):A$."        
	defb 050h,052h,04fh,047h,052h,041h,04dh,041h,03ah,045h,047h,052h,04fh,04ah,022h,0f1h	; 8108  PROGRAMA:EGROJ".
	defb 0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h,028h,041h,024h,029h	; 8118  ..(..):A$...(A$)
	defb 03ah,041h,024h,0efh,022h,020h,020h,020h,056h,045h,052h,053h,049h,04fh,04eh,020h	; 8128  :A$."   VERSION 
	defb 04dh,053h,058h,03ah,04dh,041h,052h,043h,04fh,053h,020h,04ah,04fh,055h,052h,04fh	; 8138  MSX:MARCOS JOURO
	defb 04eh,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h,028h	; 8148  N"...(..):A$...(
	defb 041h,024h,029h,03ah,041h,024h,0efh,022h,020h,020h,020h,020h,047h,052h,041h,046h	; 8158  A$):A$."    GRAF
	defb 049h,043h,04fh,053h,03ah,050h,041h,042h,04ch,04fh,020h,059h,020h,045h,047h,052h	; 8168  ICOS:PABLO Y EGR
	defb 04fh,04ah,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h	; 8178  OJ"...(..):A$...
	defb 028h,041h,024h,029h,03ah,041h,024h,0efh,022h,043h,04fh,050h,059h,052h,049h,047h	; 8188  (A$):A$."COPYRIG
	defb 048h,054h,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,053h,04fh,046h,054h,057h	; 8198  HT DINAMIC SOFTW
	defb 041h,052h,045h,020h,031h,039h,038h,037h,022h,000h	; 81a8  ARE 1987".

; ----------------------------------------------------------------------
; DATOS linea_31: 31 A$=A$+CHR$(13):A$=USR1(A$):FORN=1TO2000:IF
;   INKEY$<>""THENN=2000:NEXTN:GOTO8000:ELSE NEXTN:GOTO8000  ==> Espera un
;   rato o una tecla
;   0x81b2..0x81f7  (69 bytes)
DATA_linea_31:
	defb 0f7h,081h,01fh,000h,041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,00fh,00dh,029h	; 81b2  ....A$.A$...(..)
	defb 03ah,041h,024h,0efh,0ddh,012h,028h,041h,024h,029h,03ah,082h,04eh,0efh,012h,0d9h	; 81c2  :A$...(A$):.N...
	defb 01ch,0d0h,007h,03ah,08bh,020h,0ech,0f0h,0eeh,022h,022h,0dah,04eh,0efh,01ch,0d0h	; 81d2  ...:. ..."".N...
	defb 007h,03ah,083h,04eh,03ah,089h,00eh,040h,01fh,03ah,03ah,0a1h,020h,083h,04eh,03ah	; 81e2  .:.N:..@.::. .N:
	defb 089h,00eh,040h,01fh,000h	; 81f2

; ----------------------------------------------------------------------
; DATOS linea_32: 32
;   FORN=&HD9EATO&HDA0F:POKEN,0:NEXTN:M%=61:GOSUB93:IFM%=0THENOB%=6:RD%=1:GOSUB77:OB%=7:GOSUB77:OB%=45:GOSUB77:A=USR3(6):A=USR3(7):A=USR3(45):M%=3:GOSUB94:M%=27:GOSUB94:M%=61:GOSUB94
;   ==> Borra las marcas y los contadores y da el vino, la espada y la camisa
;   0x81f7..0x8280  (137 bytes)
DATA_linea_32:
	defb 080h,082h,020h,000h,082h,04eh,0efh,00ch,0eah,0d9h,0d9h,00ch,00fh,0dah,03ah,098h	; 81f7  .. ..N........:.
	defb 04eh,02ch,011h,03ah,083h,04eh,03ah,04dh,025h,0efh,00fh,03dh,03ah,08dh,00eh,05dh	; 8207  N,.:.N:M%..=:..]
	defb 000h,03ah,08bh,04dh,025h,0efh,011h,0dah,04fh,042h,025h,0efh,017h,03ah,052h,044h	; 8217  .:.M%...OB%..:RD
	defb 025h,0efh,012h,03ah,08dh,00eh,04dh,000h,03ah,04fh,042h,025h,0efh,018h,03ah,08dh	; 8227  %..:..M.:OB%..:.
	defb 00eh,04dh,000h,03ah,04fh,042h,025h,0efh,00fh,02dh,03ah,08dh,00eh,04dh,000h,03ah	; 8237  .M.:OB%..-:..M.:
	defb 041h,0efh,0ddh,014h,028h,017h,029h,03ah,041h,0efh,0ddh,014h,028h,018h,029h,03ah	; 8247  A...(.):A...(.):
	defb 041h,0efh,0ddh,014h,028h,00fh,02dh,029h,03ah,04dh,025h,0efh,014h,03ah,08dh,00eh	; 8257  A...(.-):M%..:..
	defb 05eh,000h,03ah,04dh,025h,0efh,00fh,01bh,03ah,08dh,00eh,05eh,000h,03ah,04dh,025h	; 8267  ^.:M%...:..^.:M%
	defb 0efh,00fh,03dh,03ah,08dh,00eh,05eh,000h,000h	; 8277  ..=:..^..

; ----------------------------------------------------------------------
; DATOS linea_33: 33 A=USR0(&H753F):GOSUB7000  ==> Describe el sitio y lo
;   dibuja
;   0x8280..0x8293  (19 bytes)
DATA_linea_33:
	defb 093h,082h,021h,000h,041h,0efh,0ddh,011h,028h,00ch,03fh,075h,029h,03ah,08dh,00eh	; 8280  ..!.A...(.?u):..
	defb 058h,01bh,000h	; 8290

; ----------------------------------------------------------------------
; DATOS linea_35: 35 GOSUB 90  ==> Apunta la linea 3 a la tabla del sitio
;   0x8293..0x829d  (10 bytes)
DATA_linea_35:
	defb 09dh,082h,023h,000h,08dh,020h,00eh,05ah,000h,000h	; 8293  ..#.. .Z..

; ----------------------------------------------------------------------
; DATOS linea_36: 36 GOTO 5000  ==> Vuelta: primero lo que pasa solo
;   0x829d..0x82a7  (10 bytes)
DATA_linea_36:
	defb 0a7h,082h,024h,000h,089h,020h,00eh,088h,013h,000h	; 829d  ..$.. ....

; ----------------------------------------------------------------------
; DATOS linea_37: 37
;   A=USR0(&H712F):A=USR0(&H752A):FL%=&HDF55:VE%=PEEK(FL%):A=USR0(&H7531):N1%=PEEK(FL%):A=USR0(&H7538):AD%=PEEK(FL%)
;   ==> Lee una frase y saca el verbo (VE), la segunda palabra (N1) y la
;   ultima (AD)
;   0x82a7..0x82ff  (88 bytes)
DATA_linea_37:
	defb 0ffh,082h,025h,000h,041h,0efh,0ddh,011h,028h,00ch,02fh,071h,029h,03ah,041h,0efh	; 82a7  ..%.A...(./q):A.
	defb 0ddh,011h,028h,00ch,02ah,075h,029h,03ah,046h,04ch,025h,0efh,00ch,055h,0dfh,03ah	; 82b7  ..(.*u):FL%..U.:
	defb 056h,045h,025h,0efh,0ffh,097h,028h,046h,04ch,025h,029h,03ah,041h,0efh,0ddh,011h	; 82c7  VE%...(FL%):A...
	defb 028h,00ch,031h,075h,029h,03ah,04eh,031h,025h,0efh,0ffh,097h,028h,046h,04ch,025h	; 82d7  (.1u):N1%...(FL%
	defb 029h,03ah,041h,0efh,0ddh,011h,028h,00ch,038h,075h,029h,03ah,041h,044h,025h,0efh	; 82e7  ):A...(.8u):AD%.
	defb 0ffh,097h,028h,046h,04ch,025h,029h,000h	; 82f7  ..(FL%).

; ----------------------------------------------------------------------
; DATOS linea_38: 38 GOTO 3  ==> A la tabla del sitio
;   0x82ff..0x8309  (10 bytes)
DATA_linea_38:
	defb 009h,083h,026h,000h,089h,020h,00eh,003h,000h,000h	; 82ff  ..&.. ....

; ----------------------------------------------------------------------
; DATOS linea_39: 39 GOTO 6500  ==> Nada del sitio vale: a las ordenes que
;   valen en todas partes
;   0x8309..0x8313  (10 bytes)
DATA_linea_39:
	defb 013h,083h,027h,000h,089h,020h,00eh,064h,019h,000h	; 8309  ..'.. .d..

; ----------------------------------------------------------------------
; DATOS linea_40: 40 GOTO36  ==> Otra orden
;   0x8313..0x831c  (9 bytes)
DATA_linea_40:
	defb 01ch,083h,028h,000h,089h,00eh,024h,000h,000h	; 8313  ..(...$..

; ----------------------------------------------------------------------
; DATOS linea_70: 70 A$="NOMBRE? ":A$=USR1(A$):B$=""  ==> Pide el nombre para
;   grabar o cargar
;   0x831c..0x833e  (34 bytes)
DATA_linea_70:
	defb 03eh,083h,046h,000h,041h,024h,0efh,022h,04eh,04fh,04dh,042h,052h,045h,03fh,020h	; 831c  >.F.A$."NOMBRE? 
	defb 022h,03ah,041h,024h,0efh,0ddh,012h,028h,041h,024h,029h,03ah,042h,024h,0efh,022h	; 832c  ":A$...(A$):B$."
	defb 022h,000h	; 833c

; ----------------------------------------------------------------------
; DATOS linea_71: 71 A$=INKEY$:IF A$<>""THENIF ASC(A$)>13GOTO73:ELSEELSEGOTO71
;   ==> Espera una tecla
;   0x833e..0x8369  (43 bytes)
DATA_linea_71:
	defb 069h,083h,047h,000h,041h,024h,0efh,0ech,03ah,08bh,020h,041h,024h,0f0h,0eeh,022h	; 833e  i.G.A$..:. A$.."
	defb 022h,0dah,08bh,020h,0ffh,095h,028h,041h,024h,029h,0eeh,00fh,00dh,089h,00eh,049h	; 834e  ".. ..(A$).....I
	defb 000h,03ah,03ah,0a1h,03ah,0a1h,089h,00eh,047h,000h,000h	; 835e  .::.:...G..

; ----------------------------------------------------------------------
; DATOS linea_72: 72 IFASC(A$)=8ANDLEN(B$)>0THEN
;   B$=LEFT$(B$,LEN(B$)-1):A$=CHR$(8)+" "+CHR$(8):A$=USR1(A$):GOTO71:ELSEIF
;   ASC(A$)=13THENA$=USR1(A$):RETURN:ELSEGOTO71  ==> Borrar y RETURN
;   0x8369..0x83d7  (110 bytes)
DATA_linea_72:
	defb 0d7h,083h,048h,000h,08bh,0ffh,095h,028h,041h,024h,029h,0efh,019h,0f6h,0ffh,092h	; 8369  ..H....(A$).....
	defb 028h,042h,024h,029h,0eeh,011h,0dah,020h,042h,024h,0efh,0ffh,081h,028h,042h,024h	; 8379  (B$)... B$...(B$
	defb 02ch,0ffh,092h,028h,042h,024h,029h,0f2h,012h,029h,03ah,041h,024h,0efh,0ffh,096h	; 8389  ,..(B$)..):A$...
	defb 028h,019h,029h,0f1h,022h,020h,022h,0f1h,0ffh,096h,028h,019h,029h,03ah,041h,024h	; 8399  (.)." "...(.):A$
	defb 0efh,0ddh,012h,028h,041h,024h,029h,03ah,089h,00eh,047h,000h,03ah,03ah,0a1h,08bh	; 83a9  ...(A$):..G.::..
	defb 020h,0ffh,095h,028h,041h,024h,029h,0efh,00fh,00dh,0dah,041h,024h,0efh,0ddh,012h	; 83b9   ..(A$)....A$...
	defb 028h,041h,024h,029h,03ah,08eh,03ah,03ah,0a1h,089h,00eh,047h,000h,000h	; 83c9  (A$):.::...G..

; ----------------------------------------------------------------------
; DATOS linea_73: 73 IFLEN(B$)<6THENIFASC(A$)>31 AND
;   ASC(A$)<123THENB$=B$+A$:A$=USR1(A$):GOTO71  ==> Hasta seis letras
;   0x83d7..0x8414  (61 bytes)
DATA_linea_73:
	defb 014h,084h,049h,000h,08bh,0ffh,092h,028h,042h,024h,029h,0f0h,017h,0dah,08bh,0ffh	; 83d7  ..I....(B$).....
	defb 095h,028h,041h,024h,029h,0eeh,00fh,01fh,020h,0f6h,020h,0ffh,095h,028h,041h,024h	; 83e7  .(A$)... . ..(A$
	defb 029h,0f0h,00fh,07bh,0dah,042h,024h,0efh,042h,024h,0f1h,041h,024h,03ah,041h,024h	; 83f7  )..{.B$.B$.A$:A$
	defb 0efh,0ddh,012h,028h,041h,024h,029h,03ah,089h,00eh,047h,000h,000h	; 8407  ...(A$):..G..

; ----------------------------------------------------------------------
; DATOS linea_74: 74 GOTO71  ==> Otra tecla
;   0x8414..0x841d  (9 bytes)
DATA_linea_74:
	defb 01dh,084h,04ah,000h,089h,00eh,047h,000h,000h	; 8414  ..J...G..

; ----------------------------------------------------------------------
; DATOS linea_75: 75 BSAVE"CAS:"+B$,&HD9EE,&HDF54:RETURN  ==> Graba en la
;   cinta las marcas, los sitios, lo que llevas y donde estas
;   0x841d..0x8436  (25 bytes)
DATA_linea_75:
	defb 036h,084h,04bh,000h,0d0h,022h,043h,041h,053h,03ah,022h,0f1h,042h,024h,02ch,00ch	; 841d  6.K.."CAS:".B$,.
	defb 0eeh,0d9h,02ch,00ch,054h,0dfh,03ah,08eh,000h	; 842d  ..,.T.:..

; ----------------------------------------------------------------------
; DATOS linea_76: 76 BLOAD"CAS:"+B$:RETURN  ==> Carga una partida
;   0x8436..0x8447  (17 bytes)
DATA_linea_76:
	defb 047h,084h,04ch,000h,0cfh,022h,043h,041h,053h,03ah,022h,0f1h,042h,024h,03ah,08eh	; 8436  G.L.."CAS:".B$:.
	defb 000h	; 8446

; ----------------------------------------------------------------------
; DATOS linea_77: 77 POKE&HDF57,OB%:POKE&HDF58,RD%:A=USR0(&H7546):RETURN  ==>
;   El objeto OB pasa al sitio RD
;   0x8447..0x8469  (34 bytes)
DATA_linea_77:
	defb 069h,084h,04dh,000h,098h,00ch,057h,0dfh,02ch,04fh,042h,025h,03ah,098h,00ch,058h	; 8447  i.M...W.,OB%:..X
	defb 0dfh,02ch,052h,044h,025h,03ah,041h,0efh,0ddh,011h,028h,00ch,046h,075h,029h,03ah	; 8457  .,RD%:A...(.Fu):
	defb 08eh,000h	; 8467

; ----------------------------------------------------------------------
; DATOS linea_80: 80 POKE&HDF54,HA%:GOTO33  ==> Cambia de sitio
;   0x8469..0x847b  (18 bytes)
DATA_linea_80:
	defb 07bh,084h,050h,000h,098h,00ch,054h,0dfh,02ch,048h,041h,025h,03ah,089h,00eh,021h	; 8469  {.P...T.,HA%:..!
	defb 000h,000h	; 8479

; ----------------------------------------------------------------------
; DATOS linea_90: 90
;   A%=PEEK(&HDF54):LI%=A%*100:GOSUB91:POKE&H8019,L%:POKE&H801A,H%:POKE&H8018,&HE:RETURN
;   ==> Escribe en la linea 3 el numero de linea del sitio (0x8018-0x801A)
;   0x847b..0x84b4  (57 bytes)
DATA_linea_90:
	defb 0b4h,084h,05ah,000h,041h,025h,0efh,0ffh,097h,028h,00ch,054h,0dfh,029h,03ah,04ch	; 847b  ..Z.A%...(.T.):L
	defb 049h,025h,0efh,041h,025h,0f3h,00fh,064h,03ah,08dh,00eh,05bh,000h,03ah,098h,00ch	; 848b  I%.A%..d:..[.:..
	defb 019h,080h,02ch,04ch,025h,03ah,098h,00ch,01ah,080h,02ch,048h,025h,03ah,098h,00ch	; 849b  ..,L%:....,H%:..
	defb 018h,080h,02ch,00ch,00eh,000h,03ah,08eh,000h	; 84ab  ..,...:..

; ----------------------------------------------------------------------
; DATOS linea_91: 91 H%=INT(LI%/256):L%=LI%-H%*256:RETURN  ==> Parte un numero
;   en dos bytes
;   0x84b4..0x84d7  (35 bytes)
DATA_linea_91:
	defb 0d7h,084h,05bh,000h,048h,025h,0efh,0ffh,085h,028h,04ch,049h,025h,0f4h,01ch,000h	; 84b4  ..[.H%...(LI%...
	defb 001h,029h,03ah,04ch,025h,0efh,04ch,049h,025h,0f2h,048h,025h,0f3h,01ch,000h,001h	; 84c4  .):L%.LI%.H%....
	defb 03ah,08eh,000h	; 84d4

; ----------------------------------------------------------------------
; DATOS linea_92: 92
;   A=USR2(243):FORN=1TO900:IFINKEY$<>""THENN=900:NEXTN:GOTO25:ELSENEXTN:GOTO25
;   ==> Se acaba: <<pulsa una tecla>> y vuelta al titulo
;   0x84d7..0x850c  (53 bytes)
DATA_linea_92:
	defb 00ch,085h,05ch,000h,041h,0efh,0ddh,013h,028h,00fh,0f3h,029h,03ah,082h,04eh,0efh	; 84d7  ..\.A...(..):.N.
	defb 012h,0d9h,01ch,084h,003h,03ah,08bh,0ech,0f0h,0eeh,022h,022h,0dah,04eh,0efh,01ch	; 84e7  .....:...."".N..
	defb 084h,003h,03ah,083h,04eh,03ah,089h,00eh,019h,000h,03ah,03ah,0a1h,083h,04eh,03ah	; 84f7  ..:.N:....::..N:
	defb 089h,00eh,019h,000h,000h	; 8507

; ----------------------------------------------------------------------
; DATOS linea_93: 93 MR%=&HD9EF:OF%=INT(M%/8):A%=M% AND
;   &HF8:A%=M%-A%:M%=PEEK(MR%+OF%):M%=M%AND2^A%:RETURN  ==> M = la marca M
;   0x850c..0x8556  (74 bytes)
DATA_linea_93:
	defb 056h,085h,05dh,000h,04dh,052h,025h,0efh,00ch,0efh,0d9h,03ah,04fh,046h,025h,0efh	; 850c  V.].MR%....:OF%.
	defb 0ffh,085h,028h,04dh,025h,0f4h,019h,029h,03ah,041h,025h,0efh,04dh,025h,020h,0f6h	; 851c  ..(M%..):A%.M% .
	defb 020h,00ch,0f8h,000h,03ah,041h,025h,0efh,04dh,025h,0f2h,041h,025h,03ah,04dh,025h	; 852c   ...:A%.M%.A%:M%
	defb 0efh,0ffh,097h,028h,04dh,052h,025h,0f1h,04fh,046h,025h,029h,03ah,04dh,025h,0efh	; 853c  ...(MR%.OF%):M%.
	defb 04dh,025h,0f6h,013h,0f5h,041h,025h,03ah,08eh,000h	; 854c  M%...A%:..

; ----------------------------------------------------------------------
; DATOS linea_94: 94 MR%=&HD9EF:OF%=INT(M%/8):A%=M% AND
;   &HF8:A%=M%-A%:M%=PEEK(MR%+OF%):M%=M%OR2^A%:POKEMR%+OF%,M%:RETURN  ==> Pone
;   la marca M
;   0x8556..0x85ac  (86 bytes)
DATA_linea_94:
	defb 0ach,085h,05eh,000h,04dh,052h,025h,0efh,00ch,0efh,0d9h,03ah,04fh,046h,025h,0efh	; 8556  ..^.MR%....:OF%.
	defb 0ffh,085h,028h,04dh,025h,0f4h,019h,029h,03ah,041h,025h,0efh,04dh,025h,020h,0f6h	; 8566  ..(M%..):A%.M% .
	defb 020h,00ch,0f8h,000h,03ah,041h,025h,0efh,04dh,025h,0f2h,041h,025h,03ah,04dh,025h	; 8576   ...:A%.M%.A%:M%
	defb 0efh,0ffh,097h,028h,04dh,052h,025h,0f1h,04fh,046h,025h,029h,03ah,04dh,025h,0efh	; 8586  ...(MR%.OF%):M%.
	defb 04dh,025h,0f7h,013h,0f5h,041h,025h,03ah,098h,04dh,052h,025h,0f1h,04fh,046h,025h	; 8596  M%...A%:.MR%.OF%
	defb 02ch,04dh,025h,03ah,08eh,000h	; 85a6

; ----------------------------------------------------------------------
; DATOS linea_95: 95 MR%=&HD9EF:OF%=INT(M%/8):A%=M% AND
;   &HF8:A%=M%-A%:M%=PEEK(MR%+OF%):M%=M%AND(255XOR2^A%):POKEMR%+OF%,M%:RETURN
;   ==> Quita la marca M
;   0x85ac..0x8607  (91 bytes)
DATA_linea_95:
	defb 007h,086h,05fh,000h,04dh,052h,025h,0efh,00ch,0efh,0d9h,03ah,04fh,046h,025h,0efh	; 85ac  .._.MR%....:OF%.
	defb 0ffh,085h,028h,04dh,025h,0f4h,019h,029h,03ah,041h,025h,0efh,04dh,025h,020h,0f6h	; 85bc  ..(M%..):A%.M% .
	defb 020h,00ch,0f8h,000h,03ah,041h,025h,0efh,04dh,025h,0f2h,041h,025h,03ah,04dh,025h	; 85cc   ...:A%.M%.A%:M%
	defb 0efh,0ffh,097h,028h,04dh,052h,025h,0f1h,04fh,046h,025h,029h,03ah,04dh,025h,0efh	; 85dc  ...(MR%.OF%):M%.
	defb 04dh,025h,0f6h,028h,00fh,0ffh,0f8h,013h,0f5h,041h,025h,029h,03ah,098h,04dh,052h	; 85ec  M%.(.....A%):.MR
	defb 025h,0f1h,04fh,046h,025h,02ch,04dh,025h,03ah,08eh,000h	; 85fc  %.OF%,M%:..

; ----------------------------------------------------------------------
; DATOS linea_96: 96 FORN=1TO300:A%=A%:NEXTN:RETURN  ==> Una pausa
;   0x8607..0x861f  (24 bytes)
DATA_linea_96:
	defb 01fh,086h,060h,000h,082h,04eh,0efh,012h,0d9h,01ch,02ch,001h,03ah,041h,025h,0efh	; 8607  ..`..N....,.:A%.
	defb 041h,025h,03ah,083h,04eh,03ah,08eh,000h	; 8617  A%:.N:..

; ----------------------------------------------------------------------
; DATOS linea_97: 97 A=USR5(OB%):H%=PEEK(&HDF55):RETURN  ==> H = si el objeto
;   esta aqui
;   0x861f..0x863a  (27 bytes)
DATA_linea_97:
	defb 03ah,086h,061h,000h,041h,0efh,0ddh,016h,028h,04fh,042h,025h,029h,03ah,048h,025h	; 861f  :.a.A...(OB%):H%
	defb 0efh,0ffh,097h,028h,00ch,055h,0dfh,029h,03ah,08eh,000h	; 862f  ...(.U.):..

; ----------------------------------------------------------------------
; DATOS linea_98: 98
;   A=USR6(OB%):A%=0:IFPEEK(&HDF55)ORPEEK(&HDF56)THENA%=1:RETURN:ELSERETURN
;   ==> A = si el objeto esta aqui o lo llevas
;   0x863a..0x8669  (47 bytes)
DATA_linea_98:
	defb 069h,086h,062h,000h,041h,0efh,0ddh,017h,028h,04fh,042h,025h,029h,03ah,041h,025h	; 863a  i.b.A...(OB%):A%
	defb 0efh,011h,03ah,08bh,0ffh,097h,028h,00ch,055h,0dfh,029h,0f7h,0ffh,097h,028h,00ch	; 864a  ..:...(.U.)...(.
	defb 056h,0dfh,029h,0dah,041h,025h,0efh,012h,03ah,08eh,03ah,03ah,0a1h,08eh,000h	; 865a  V.).A%..:.::...

; ----------------------------------------------------------------------
; DATOS linea_99: 99 POKE&HDF56,0:A=USR8(OB%):C%=PEEK(&HDF56):RETURN  ==> C =
;   si llevas el objeto
;   0x8669..0x868b  (34 bytes)
DATA_linea_99:
	defb 08bh,086h,063h,000h,098h,00ch,056h,0dfh,02ch,011h,03ah,041h,0efh,0ddh,019h,028h	; 8669  ..c...V.,.:A...(
	defb 04fh,042h,025h,029h,03ah,043h,025h,0efh,0ffh,097h,028h,00ch,056h,0dfh,029h,03ah	; 8679  OB%):C%...(.V.):
	defb 08eh,000h	; 8689

; ----------------------------------------------------------------------
; DATOS linea_100: 100 IFVE%=4THENA=USR2(1):GOTO36  ==> [Las ovejas] Si OESTE:
;   dice el mensaje 1 <<LAS OVEJAS TE IMPIDEN PASAR.>>
;   0x868b..0x86a3  (24 bytes)
DATA_linea_100:
	defb 0a3h,086h,064h,000h,08bh,056h,045h,025h,0efh,015h,0dah,041h,0efh,0ddh,013h,028h	; 868b  ..d..VE%...A...(
	defb 012h,029h,03ah,089h,00eh,024h,000h,000h	; 869b  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_101: 101 IFVE%=23ANDN1%=30THENA=USR2(2):GOSUB96:GOTO92  ==> [Las
;   ovejas] Si LUCHAR y OVEJAS: dice el mensaje 2 <<EL PASTOR TE DA UN PAR DE
;   GOLPES Y TE DEJA SECO.>>; espera; se acaba la partida
;   0x86a3..0x86c8  (37 bytes)
DATA_linea_101:
	defb 0c8h,086h,065h,000h,08bh,056h,045h,025h,0efh,00fh,017h,0f6h,04eh,031h,025h,0efh	; 86a3  ..e..VE%....N1%.
	defb 00fh,01eh,0dah,041h,0efh,0ddh,013h,028h,013h,029h,03ah,08dh,00eh,060h,000h,03ah	; 86b3  ...A...(.):..`.:
	defb 089h,00eh,05ch,000h,000h	; 86c3

; ----------------------------------------------------------------------
; DATOS linea_102: 102 IFVE%=3THENHA%=2:GOTO80  ==> [Las ovejas] Si ESTE: va
;   al sitio 2
;   0x86c8..0x86de  (22 bytes)
DATA_linea_102:
	defb 0deh,086h,066h,000h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,013h	; 86c8  ..f..VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 86d8

; ----------------------------------------------------------------------
; DATOS linea_103: 103 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x86de..0x86e7  (9 bytes)
DATA_linea_103:
	defb 0e7h,086h,067h,000h,089h,00eh,027h,000h,000h	; 86de  ..g...'..

; ----------------------------------------------------------------------
; DATOS linea_200: 200 M%=5:GOSUB93:IFVE%=2ANDM%=0THENA=USR2(3):GOTO36  ==>
;   [El carro] Si SUR y no la marca 5 (el carro se ha apartado): dice el
;   mensaje 3 <<EL CARRO TE IMPIDE EL PASO.>>
;   0x86e7..0x870e  (39 bytes)
DATA_linea_200:
	defb 00eh,087h,0c8h,000h,04dh,025h,0efh,016h,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; 86e7  ....M%..:..].:.V
	defb 045h,025h,0efh,013h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,014h	; 86f7  E%...M%...A...(.
	defb 029h,03ah,089h,00eh,024h,000h,000h	; 8707

; ----------------------------------------------------------------------
; DATOS linea_201: 201 IFVE%=2ANDM%THENHA%=21:GOTO80  ==> [El carro] Si SUR y
;   la marca 5 (el carro se ha apartado): va al sitio 21
;   0x870e..0x8728  (26 bytes)
DATA_linea_201:
	defb 028h,087h,0c9h,000h,08bh,056h,045h,025h,0efh,013h,0f6h,04dh,025h,0dah,048h,041h	; 870e  (....VE%...M%.HA
	defb 025h,0efh,00fh,015h,03ah,089h,00eh,050h,000h,000h	; 871e  %...:..P..

; ----------------------------------------------------------------------
; DATOS linea_202: 202
;   OB%=7:GOSUB98:IFVE%=23ANDN1%=31ANDA%THENA=USR2(4):GOSUB96:GOTO92  ==> [El
;   carro] Si LUCHAR y MONJES y tienes o ves UNA ESPADA: dice el mensaje 4
;   <<AL SER MAS QUE TU TE VENCEN.>>; espera; se acaba la partida
;   0x8728..0x875b  (51 bytes)
DATA_linea_202:
	defb 05bh,087h,0cah,000h,04fh,042h,025h,0efh,018h,03ah,08dh,00eh,062h,000h,03ah,08bh	; 8728  [...OB%..:..b.:.
	defb 056h,045h,025h,0efh,00fh,017h,0f6h,04eh,031h,025h,0efh,00fh,01fh,0f6h,041h,025h	; 8738  VE%....N1%....A%
	defb 0dah,041h,0efh,0ddh,013h,028h,015h,029h,03ah,08dh,00eh,060h,000h,03ah,089h,00eh	; 8748  .A...(.):..`.:..
	defb 05ch,000h,000h	; 8758

; ----------------------------------------------------------------------
; DATOS linea_203: 203 IFVE%=60ANDN1%=31ANDM%=0THENA=USR2(5):GOTO36  ==> [El
;   carro] Si HABLAR y MONJES y no la marca 5 (el carro se ha apartado): dice
;   el mensaje 5 <<MONJE:"NO POR MUCHO MADRUGAR AMANECE MAS TEMPRANO">>
;   0x875b..0x8780  (37 bytes)
DATA_linea_203:
	defb 080h,087h,0cbh,000h,08bh,056h,045h,025h,0efh,00fh,03ch,0f6h,04eh,031h,025h,0efh	; 875b  .....VE%..<.N1%.
	defb 00fh,01fh,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,016h,029h,03ah	; 876b  ...M%...A...(.):
	defb 089h,00eh,024h,000h,000h	; 877b

; ----------------------------------------------------------------------
; DATOS linea_204: 204
;   IFVE%=27ANDM%=0THENOB%=5:RD%=2:GOSUB77:M%=5:GOSUB94:GOSUB96:A=USR2(6):A=USR2(10):GOTO36
;   ==> [El carro] Si DORMIR y no la marca 5 (el carro se ha apartado): UN
;   PAPIRO pasa a el sitio 2; pone la marca 5 (el carro se ha apartado);
;   espera; dice el mensaje 6 <<EL CARRO SE APARTA.>>; dice el mensaje 10 <<A
;   UN MONJE SE LE CAE ALGO.>>
;   0x8780..0x87c7  (71 bytes)
DATA_linea_204:
	defb 0c7h,087h,0cch,000h,08bh,056h,045h,025h,0efh,00fh,01bh,0f6h,04dh,025h,0efh,011h	; 8780  .....VE%....M%..
	defb 0dah,04fh,042h,025h,0efh,016h,03ah,052h,044h,025h,0efh,013h,03ah,08dh,00eh,04dh	; 8790  .OB%..:RD%..:..M
	defb 000h,03ah,04dh,025h,0efh,016h,03ah,08dh,00eh,05eh,000h,03ah,08dh,00eh,060h,000h	; 87a0  .:M%..:..^.:..`.
	defb 03ah,041h,0efh,0ddh,013h,028h,017h,029h,03ah,041h,0efh,0ddh,013h,028h,00fh,00ah	; 87b0  :A...(.):A...(..
	defb 029h,03ah,089h,00eh,024h,000h,000h	; 87c0

; ----------------------------------------------------------------------
; DATOS linea_205: 205 IFVE%=16ANDN1%=32THENA=USR2(7):GOTO36  ==> [El carro]
;   Si EXAMINAR y CARRO: dice el mensaje 7 <<HAY UNA DONCELLA EN SU
;   INTERIOR.>>
;   0x87c7..0x87e7  (32 bytes)
DATA_linea_205:
	defb 0e7h,087h,0cdh,000h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 87c7  .....VE%....N1%.
	defb 00fh,020h,0dah,041h,0efh,0ddh,013h,028h,018h,029h,03ah,089h,00eh,024h,000h,000h	; 87d7  . .A...(.):..$..

; ----------------------------------------------------------------------
; DATOS linea_206: 206 IFVE%=18ANDN1%=32THENA=USR2(8):GOTO36  ==> [El carro]
;   Si ENTRAR y CARRO: dice el mensaje 8 <<NO PUEDES.>>
;   0x87e7..0x8807  (32 bytes)
DATA_linea_206:
	defb 007h,088h,0ceh,000h,08bh,056h,045h,025h,0efh,00fh,012h,0f6h,04eh,031h,025h,0efh	; 87e7  .....VE%....N1%.
	defb 00fh,020h,0dah,041h,0efh,0ddh,013h,028h,019h,029h,03ah,089h,00eh,024h,000h,000h	; 87f7  . .A...(.):..$..

; ----------------------------------------------------------------------
; DATOS linea_207: 207 IFVE%=7ANDN1%=33THENA=USR2(9):GOTO36  ==> [El carro] Si
;   COGER y DONCELLA: dice el mensaje 9 <<LOS MONJES TE LO IMPIDEN.>>
;   0x8807..0x8826  (31 bytes)
DATA_linea_207:
	defb 026h,088h,0cfh,000h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 8807  &....VE%...N1%..
	defb 021h,0dah,041h,0efh,0ddh,013h,028h,01ah,029h,03ah,089h,00eh,024h,000h,000h	; 8817  !.A...(.):..$..

; ----------------------------------------------------------------------
; DATOS linea_208: 208 IFVE%=4THENHA%=1:GOTO80  ==> [El carro] Si OESTE: va al
;   sitio 1
;   0x8826..0x883c  (22 bytes)
DATA_linea_208:
	defb 03ch,088h,0d0h,000h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,012h	; 8826  <....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8836

; ----------------------------------------------------------------------
; DATOS linea_209: 209 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x883c..0x8845  (9 bytes)
DATA_linea_209:
	defb 045h,088h,0d1h,000h,089h,00eh,027h,000h,000h	; 883c  E.....'..

; ----------------------------------------------------------------------
; DATOS linea_300: 300 IFVE%=2THENHA%=4:GOTO80  ==> [Tierras aridas] Si SUR:
;   va al sitio 4
;   0x8845..0x885b  (22 bytes)
DATA_linea_300:
	defb 05bh,088h,02ch,001h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,015h	; 8845  [.,..VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8855

; ----------------------------------------------------------------------
; DATOS linea_301: 301 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x885b..0x8864  (9 bytes)
DATA_linea_301:
	defb 064h,088h,02dh,001h,089h,00eh,027h,000h,000h	; 885b  d.-...'..

; ----------------------------------------------------------------------
; DATOS linea_400: 400 IFVE%=16ANDN1%=34THENA=USR2(11):GOTO36  ==> [El molino
;   de fuera] Si EXAMINAR y MOLINO: dice el mensaje 11 <<EL VIENTO MUEVE SUS
;   ASPAS.>>
;   0x8864..0x8885  (33 bytes)
DATA_linea_400:
	defb 085h,088h,090h,001h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8864  .....VE%....N1%.
	defb 00fh,022h,0dah,041h,0efh,0ddh,013h,028h,00fh,00bh,029h,03ah,089h,00eh,024h,000h	; 8874  .".A...(..):..$.
	defb 000h	; 8884

; ----------------------------------------------------------------------
; DATOS linea_401: 401 IFVE%=18ANDN1%=34ANDAD%=88THENHA%=11:GOTO80  ==> [El
;   molino de fuera] Si ENTRAR y MOLINO y la ultima palabra es CUIDADO: va al
;   sitio 11
;   0x8885..0x88ab  (38 bytes)
DATA_linea_401:
	defb 0abh,088h,091h,001h,08bh,056h,045h,025h,0efh,00fh,012h,0f6h,04eh,031h,025h,0efh	; 8885  .....VE%....N1%.
	defb 00fh,022h,0f6h,041h,044h,025h,0efh,00fh,058h,0dah,048h,041h,025h,0efh,00fh,00bh	; 8895  .".AD%..X.HA%...
	defb 03ah,089h,00eh,050h,000h,000h	; 88a5

; ----------------------------------------------------------------------
; DATOS linea_402: 402 IFVE%=18ANDN1%=88ANDAD%=34THENHA%=11:GOTO80  ==> [El
;   molino de fuera] Si ENTRAR y CUIDADO y la ultima palabra es MOLINO: va al
;   sitio 11
;   0x88ab..0x88d1  (38 bytes)
DATA_linea_402:
	defb 0d1h,088h,092h,001h,08bh,056h,045h,025h,0efh,00fh,012h,0f6h,04eh,031h,025h,0efh	; 88ab  .....VE%....N1%.
	defb 00fh,058h,0f6h,041h,044h,025h,0efh,00fh,022h,0dah,048h,041h,025h,0efh,00fh,00bh	; 88bb  .X.AD%..".HA%...
	defb 03ah,089h,00eh,050h,000h,000h	; 88cb

; ----------------------------------------------------------------------
; DATOS linea_403: 403 IFVE%=23ANDN1%=34THENA=USR2(13):GOSUB96:GOTO92  ==> [El
;   molino de fuera] Si LUCHAR y MOLINO: dice el mensaje 13 <<PENSANDO QUE SON
;   GIGANTES LUCHAS CONTRA ELLOS. TU LANZA SE ENGANCHA CON UNA DE LAS ASPAS Y
;   CAES DESDE LAS ALTURAS AL SUELO.>>; espera; se acaba la partida
;   0x88d1..0x88f7  (38 bytes)
DATA_linea_403:
	defb 0f7h,088h,093h,001h,08bh,056h,045h,025h,0efh,00fh,017h,0f6h,04eh,031h,025h,0efh	; 88d1  .....VE%....N1%.
	defb 00fh,022h,0dah,041h,0efh,0ddh,013h,028h,00fh,00dh,029h,03ah,08dh,00eh,060h,000h	; 88e1  .".A...(..):..`.
	defb 03ah,089h,00eh,05ch,000h,000h	; 88f1

; ----------------------------------------------------------------------
; DATOS linea_404: 404 IFVE%=16ANDN1%=35THENA=USR2(14):GOTO36  ==> [El molino
;   de fuera] Si EXAMINAR y ASPAS: dice el mensaje 14 <<SON DE MADERA.>>
;   0x88f7..0x8918  (33 bytes)
DATA_linea_404:
	defb 018h,089h,094h,001h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 88f7  .....VE%....N1%.
	defb 00fh,023h,0dah,041h,0efh,0ddh,013h,028h,00fh,00eh,029h,03ah,089h,00eh,024h,000h	; 8907  .#.A...(..):..$.
	defb 000h	; 8917

; ----------------------------------------------------------------------
; DATOS linea_405: 405 IFVE%=18ANDN1%=34THENA=USR2(12):GOSUB96:GOTO92  ==> [El
;   molino de fuera] Si ENTRAR y MOLINO: dice el mensaje 12 <<UNA DE LAS ASPAS
;   TE DA UN GOLPE EN LA CABEZA.>>; espera; se acaba la partida
;   0x8918..0x893e  (38 bytes)
DATA_linea_405:
	defb 03eh,089h,095h,001h,08bh,056h,045h,025h,0efh,00fh,012h,0f6h,04eh,031h,025h,0efh	; 8918  >....VE%....N1%.
	defb 00fh,022h,0dah,041h,0efh,0ddh,013h,028h,00fh,00ch,029h,03ah,08dh,00eh,060h,000h	; 8928  .".A...(..):..`.
	defb 03ah,089h,00eh,05ch,000h,000h	; 8938

; ----------------------------------------------------------------------
; DATOS linea_406: 406 IFVE%=2THENHA%=5:GOTO80  ==> [El molino de fuera] Si
;   SUR: va al sitio 5
;   0x893e..0x8954  (22 bytes)
DATA_linea_406:
	defb 054h,089h,096h,001h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,016h	; 893e  T....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 894e

; ----------------------------------------------------------------------
; DATOS linea_407: 407 IFVE%=1THENHA%=3:GOTO80  ==> [El molino de fuera] Si
;   NORTE: va al sitio 3
;   0x8954..0x896a  (22 bytes)
DATA_linea_407:
	defb 06ah,089h,097h,001h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,014h	; 8954  j....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8964

; ----------------------------------------------------------------------
; DATOS linea_408: 408 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x896a..0x8973  (9 bytes)
DATA_linea_408:
	defb 073h,089h,098h,001h,089h,00eh,027h,000h,000h	; 896a  s.....'..

; ----------------------------------------------------------------------
; DATOS linea_500: 500 IFVE%=2THENHA%=32:GOTO80  ==> [Camino de carros] Si
;   SUR: va al sitio 32
;   0x8973..0x898a  (23 bytes)
DATA_linea_500:
	defb 08ah,089h,0f4h,001h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 8973  .....VE%...HA%..
	defb 020h,03ah,089h,00eh,050h,000h,000h	; 8983

; ----------------------------------------------------------------------
; DATOS linea_501: 501 IFVE%=1THENHA%=4:GOTO80  ==> [Camino de carros] Si
;   NORTE: va al sitio 4
;   0x898a..0x89a0  (22 bytes)
DATA_linea_501:
	defb 0a0h,089h,0f5h,001h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,015h	; 898a  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 899a

; ----------------------------------------------------------------------
; DATOS linea_502: 502 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x89a0..0x89a9  (9 bytes)
DATA_linea_502:
	defb 0a9h,089h,0f6h,001h,089h,00eh,027h,000h,000h	; 89a0  ......'..

; ----------------------------------------------------------------------
; DATOS linea_1100: 1100 IFVE%=16ANDN1%=36THENA=USR2(14):GOTO36  ==> [Dentro
;   del molino] Si EXAMINAR y PUERTA: dice el mensaje 14 <<SON DE MADERA.>>
;   0x89a9..0x89ca  (33 bytes)
DATA_linea_1100:
	defb 0cah,089h,04ch,004h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 89a9  ..L..VE%....N1%.
	defb 00fh,024h,0dah,041h,0efh,0ddh,013h,028h,00fh,00eh,029h,03ah,089h,00eh,024h,000h	; 89b9  .$.A...(..):..$.
	defb 000h	; 89c9

; ----------------------------------------------------------------------
; DATOS linea_1101: 1101 IFVE%=16ANDN1%=37THENA=USR2(15):GOTO36  ==> [Dentro
;   del molino] Si EXAMINAR y VENTANA: dice el mensaje 15 <<ES DE MADERA DE
;   ENCINA.>>
;   0x89ca..0x89eb  (33 bytes)
DATA_linea_1101:
	defb 0ebh,089h,04dh,004h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 89ca  ..M..VE%....N1%.
	defb 00fh,025h,0dah,041h,0efh,0ddh,013h,028h,00fh,00fh,029h,03ah,089h,00eh,024h,000h	; 89da  .%.A...(..):..$.
	defb 000h	; 89ea

; ----------------------------------------------------------------------
; DATOS linea_1102: 1102
;   M%=13:GOSUB93:IFVE%=16ANDN1%=42ANDM%=0THENA=USR2(41):OB%=3:RD%=11:GOSUB77:GOTO36
;   ==> [Dentro del molino] Si EXAMINAR y SACOS y no la marca 13 (la sal
;   cogida): dice el mensaje 41 <<ENTRE LOS SACOS DE TRIGO HAY RESTOS DE
;   SAL.>>; UN POCO DE SAL pasa a el sitio 11
;   0x89eb..0x8a2e  (67 bytes)
DATA_linea_1102:
	defb 02eh,08ah,04eh,004h,04dh,025h,0efh,00fh,00dh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 89eb  ..N.M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,02ah,0f6h,04dh,025h	; 89fb  VE%....N1%..*.M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,029h,029h,03ah,04fh,042h,025h,0efh	; 8a0b  ...A...(.)):OB%.
	defb 014h,03ah,052h,044h,025h,0efh,00fh,00bh,03ah,08dh,00eh,04dh,000h,03ah,089h,00eh	; 8a1b  .:RD%...:..M.:..
	defb 024h,000h,000h	; 8a2b

; ----------------------------------------------------------------------
; DATOS linea_1103: 1103
;   IFVE%=7ANDN1%=3ANDM%=0THENOB%=3:RD%=11:GOSUB77:M%=13:GOSUB94:A=USR3(3):A=USR2(254):GOTO36
;   ==> [Dentro del molino] Si COGER y SAL y no la marca 13 (la sal cogida):
;   UN POCO DE SAL pasa a el sitio 11; pone la marca 13 (la sal cogida); coge
;   UN POCO DE SAL; dice el mensaje 254 <<PERFECTO.>>
;   0x8a2e..0x8a77  (73 bytes)
DATA_linea_1103:
	defb 077h,08ah,04fh,004h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,014h	; 8a2e  w.O..VE%...N1%..
	defb 0f6h,04dh,025h,0efh,011h,0dah,04fh,042h,025h,0efh,014h,03ah,052h,044h,025h,0efh	; 8a3e  .M%...OB%..:RD%.
	defb 00fh,00bh,03ah,08dh,00eh,04dh,000h,03ah,04dh,025h,0efh,00fh,00dh,03ah,08dh,00eh	; 8a4e  ..:..M.:M%...:..
	defb 05eh,000h,03ah,041h,0efh,0ddh,014h,028h,014h,029h,03ah,041h,0efh,0ddh,013h,028h	; 8a5e  ^.:A...(.):A...(
	defb 00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; 8a6e  ..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1104: 1104 IFVE%=7ANDN1%=42THENA=USR2(40):GOTO36  ==> [Dentro
;   del molino] Si COGER y SACOS: dice el mensaje 40 <<PESA MUCHO.>>
;   0x8a77..0x8a97  (32 bytes)
DATA_linea_1104:
	defb 097h,08ah,050h,004h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 8a77  ..P..VE%...N1%..
	defb 02ah,0dah,041h,0efh,0ddh,013h,028h,00fh,028h,029h,03ah,089h,00eh,024h,000h,000h	; 8a87  *.A...(.():..$..

; ----------------------------------------------------------------------
; DATOS linea_1105: 1105
;   M%=13:GOSUB93:IFVE%=16ANDN1%=42ANDM%THENA=USR2(42):GOTO36  ==> [Dentro del
;   molino] Si EXAMINAR y SACOS y la marca 13 (la sal cogida): dice el mensaje
;   42 <<SON SACOS DE TRIGO.>>
;   0x8a97..0x8ac6  (47 bytes)
DATA_linea_1105:
	defb 0c6h,08ah,051h,004h,04dh,025h,0efh,00fh,00dh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8a97  ..Q.M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,02ah,0f6h,04dh,025h	; 8aa7  VE%....N1%..*.M%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,02ah,029h,03ah,089h,00eh,024h,000h,000h	; 8ab7  .A...(.*):..$..

; ----------------------------------------------------------------------
; DATOS linea_1106: 1106 IFVE%=16ANDN1%=84THENA=USR2(200):GOTO36  ==> [Dentro
;   del molino] Si EXAMINAR y PARED: dice el mensaje 200 <<HAY UN ESTANTE.>>
;   0x8ac6..0x8ae7  (33 bytes)
DATA_linea_1106:
	defb 0e7h,08ah,052h,004h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8ac6  ..R..VE%....N1%.
	defb 00fh,054h,0dah,041h,0efh,0ddh,013h,028h,00fh,0c8h,029h,03ah,089h,00eh,024h,000h	; 8ad6  .T.A...(..):..$.
	defb 000h	; 8ae6

; ----------------------------------------------------------------------
; DATOS linea_1107: 1107
;   M%=91:GOSUB93:IFVE%=16ANDN1%=85ANDM%=0THENA=USR2(201):GOTO36  ==> [Dentro
;   del molino] Si EXAMINAR y ESTANTE y no la marca 91 (el pan cogido): dice
;   el mensaje 201 <<PUEDES VER UN BARRA DE PAN.>>
;   0x8ae7..0x8b18  (49 bytes)
DATA_linea_1107:
	defb 018h,08bh,053h,004h,04dh,025h,0efh,00fh,05bh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8ae7  ..S.M%..[:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,055h,0f6h,04dh,025h	; 8af7  VE%....N1%..U.M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,0c9h,029h,03ah,089h,00eh,024h,000h	; 8b07  ...A...(..):..$.
	defb 000h	; 8b17

; ----------------------------------------------------------------------
; DATOS linea_1108: 1108 IFVE%=16ANDN1%=85ANDM%THENA=USR2(202):GOTO36  ==>
;   [Dentro del molino] Si EXAMINAR y ESTANTE y la marca 91 (el pan cogido):
;   dice el mensaje 202 <<ES DE MADERA DE ENCINA.>>
;   0x8b18..0x8b3c  (36 bytes)
DATA_linea_1108:
	defb 03ch,08bh,054h,004h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8b18  <.T..VE%....N1%.
	defb 00fh,055h,0f6h,04dh,025h,0dah,041h,0efh,0ddh,013h,028h,00fh,0cah,029h,03ah,089h	; 8b28  .U.M%.A...(..):.
	defb 00eh,024h,000h,000h	; 8b38

; ----------------------------------------------------------------------
; DATOS linea_1109: 1109
;   IFVE%=7ANDN1%=14ANDM%=0THENM%=91:GOSUB94:OB%=14:RD%=11:GOSUB77:A=USR3(14):A=USR2(254):GOTO36
;   ==> [Dentro del molino] Si COGER y BARRA y no la marca 91 (el pan cogido):
;   pone la marca 91 (el pan cogido); UNA BARRA DE PAN pasa a el sitio 11;
;   coge UNA BARRA DE PAN; dice el mensaje 254 <<PERFECTO.>>
;   0x8b3c..0x8b88  (76 bytes)
DATA_linea_1109:
	defb 088h,08bh,055h,004h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 8b3c  ..U..VE%...N1%..
	defb 00eh,0f6h,04dh,025h,0efh,011h,0dah,04dh,025h,0efh,00fh,05bh,03ah,08dh,00eh,05eh	; 8b4c  ..M%...M%..[:..^
	defb 000h,03ah,04fh,042h,025h,0efh,00fh,00eh,03ah,052h,044h,025h,0efh,00fh,00bh,03ah	; 8b5c  .:OB%...:RD%...:
	defb 08dh,00eh,04dh,000h,03ah,041h,0efh,0ddh,014h,028h,00fh,00eh,029h,03ah,041h,0efh	; 8b6c  ..M.:A...(..):A.
	defb 0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; 8b7c  ..(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1110: 1110 IFVE%=4THENHA%=4:GOTO80  ==> [Dentro del molino] Si
;   OESTE: va al sitio 4
;   0x8b88..0x8b9e  (22 bytes)
DATA_linea_1110:
	defb 09eh,08bh,056h,004h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,015h	; 8b88  ..V..VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 8b98

; ----------------------------------------------------------------------
; DATOS linea_1111: 1111 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x8b9e..0x8ba7  (9 bytes)
DATA_linea_1111:
	defb 0a7h,08bh,057h,004h,089h,00eh,027h,000h,000h	; 8b9e  ..W...'..

; ----------------------------------------------------------------------
; DATOS linea_1200: 1200 M%=6:GOSUB93:IFM%THENA=USR2(17):GOSUB96:GOTO92  ==>
;   [La casa] Si la marca 6 (balsamo bebido: Dulcinea espera): dice el mensaje
;   17 <<ENTRA UNA DONCELLA DULCINEA ES ELLA. FELICIDADES AMIGO LO HAS
;   CONSEGUIDO.>>; espera; se acaba la partida
;   0x8ba7..0x8bcc  (37 bytes)
DATA_linea_1200:
	defb 0cch,08bh,0b0h,004h,04dh,025h,0efh,017h,03ah,08dh,00eh,05dh,000h,03ah,08bh,04dh	; 8ba7  ....M%..:..].:.M
	defb 025h,0dah,041h,0efh,0ddh,013h,028h,00fh,011h,029h,03ah,08dh,00eh,060h,000h,03ah	; 8bb7  %.A...(..):..`.:
	defb 089h,00eh,05ch,000h,000h	; 8bc7

; ----------------------------------------------------------------------
; DATOS linea_1201: 1201 IFVE%=16AND(N1%=84ORN1%=86)THENA=USR2(208):GOTO36
;   ==> [La casa] Si EXAMINAR y (PARED o MUEBLES): dice el mensaje 208 <<HAY
;   UN ARMARIO.>>
;   0x8bcc..0x8bf6  (42 bytes)
DATA_linea_1201:
	defb 0f6h,08bh,0b1h,004h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,028h,04eh,031h,025h	; 8bcc  .....VE%....(N1%
	defb 0efh,00fh,054h,0f7h,04eh,031h,025h,0efh,00fh,056h,029h,0dah,041h,0efh,0ddh,013h	; 8bdc  ..T.N1%..V).A...
	defb 028h,00fh,0d0h,029h,03ah,089h,00eh,024h,000h,000h	; 8bec  (..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1202: 1202
;   M%=94:GOSUB93:IFVE%=16ANDN1%=87ANDM%=0THENA=USR2(202):GOTO36  ==> [La
;   casa] Si EXAMINAR y ARMARIO y no la marca 94 (el armario abierto): dice el
;   mensaje 202 <<ES DE MADERA DE ENCINA.>>
;   0x8bf6..0x8c27  (49 bytes)
DATA_linea_1202:
	defb 027h,08ch,0b2h,004h,04dh,025h,0efh,00fh,05eh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8bf6  '...M%..^:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,057h,0f6h,04dh,025h	; 8c06  VE%....N1%..W.M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,0cah,029h,03ah,089h,00eh,024h,000h	; 8c16  ...A...(..):..$.
	defb 000h	; 8c26

; ----------------------------------------------------------------------
; DATOS linea_1203: 1203
;   OB%=18:GOSUB98:IFVE%=20ANDN1%=87ANDA%ANDM%=0THENM%=94:GOSUB94:A=USR2(205):GOTO36
;   ==> [La casa] Si ABRIR y ARMARIO y tienes o ves UN CLAVO y no la marca 94
;   (el armario abierto): pone la marca 94 (el armario abierto); dice el
;   mensaje 205 <<ABRES EL ARMARIO.>>
;   0x8c27..0x8c67  (64 bytes)
DATA_linea_1203:
	defb 067h,08ch,0b3h,004h,04fh,042h,025h,0efh,00fh,012h,03ah,08dh,00eh,062h,000h,03ah	; 8c27  g...OB%...:..b.:
	defb 08bh,056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh,00fh,057h,0f6h,041h	; 8c37  .VE%....N1%..W.A
	defb 025h,0f6h,04dh,025h,0efh,011h,0dah,04dh,025h,0efh,00fh,05eh,03ah,08dh,00eh,05eh	; 8c47  %.M%...M%..^:..^
	defb 000h,03ah,041h,0efh,0ddh,013h,028h,00fh,0cdh,029h,03ah,089h,00eh,024h,000h,000h	; 8c57  .:A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1204: 1204
;   M%=94:GOSUB93:IFVE%=20ANDN1%=87ANDM%THENA=USR2(209):GOTO36  ==> [La casa]
;   Si ABRIR y ARMARIO y la marca 94 (el armario abierto): dice el mensaje 209
;   <<YA ESTA ABIERTO.>>
;   0x8c67..0x8c96  (47 bytes)
DATA_linea_1204:
	defb 096h,08ch,0b4h,004h,04dh,025h,0efh,00fh,05eh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8c67  ....M%..^:..].:.
	defb 056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh,00fh,057h,0f6h,04dh,025h	; 8c77  VE%....N1%..W.M%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,0d1h,029h,03ah,089h,00eh,024h,000h,000h	; 8c87  .A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1205: 1205
;   M1%=M%:M%=95:GOSUB93:IFVE%=16ANDN1%=87ANDM1%ANDM%=0THENA=USR2(207):GOTO36
;   ==> [La casa] Si EXAMINAR y ARMARIO y la marca 94 (el armario abierto) y
;   no la marca 95 (el bacalao cogido): dice el mensaje 207 <<HAY UN TROZO DE
;   BACALAO.>>
;   0x8c96..0x8cd2  (60 bytes)
DATA_linea_1205:
	defb 0d2h,08ch,0b5h,004h,04dh,031h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,05fh	; 8c96  ....M1%.M%:M%.._
	defb 03ah,08dh,00eh,05dh,000h,03ah,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h	; 8ca6  :..].:.VE%....N1
	defb 025h,0efh,00fh,057h,0f6h,04dh,031h,025h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh	; 8cb6  %..W.M1%.M%...A.
	defb 0ddh,013h,028h,00fh,0cfh,029h,03ah,089h,00eh,024h,000h,000h	; 8cc6  ..(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1206: 1206 IFVE%=16ANDN1%=87ANDM%THENA=USR2(206):GOTO36  ==> [La
;   casa] Si EXAMINAR y ARMARIO y la marca 95 (el bacalao cogido): dice el
;   mensaje 206 <<ESTA VACIO.>>
;   0x8cd2..0x8cf6  (36 bytes)
DATA_linea_1206:
	defb 0f6h,08ch,0b6h,004h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8cd2  .....VE%....N1%.
	defb 00fh,057h,0f6h,04dh,025h,0dah,041h,0efh,0ddh,013h,028h,00fh,0ceh,029h,03ah,089h	; 8ce2  .W.M%.A...(..):.
	defb 00eh,024h,000h,000h	; 8cf2

; ----------------------------------------------------------------------
; DATOS linea_1207: 1207
;   IFVE%=7ANDN1%=15ANDM1%ANDM%=0THENM%=95:GOSUB94:OB%=15:RD%=12:GOSUB77:A=USR3(15):A=USR2(254):GOTO36
;   ==> [La casa] Si COGER y BACALAO y la marca 94 (el armario abierto) y no
;   la marca 95 (el bacalao cogido): pone la marca 95 (el bacalao cogido); UN
;   TROZO DE BACALAO pasa a el sitio 12; coge UN TROZO DE BACALAO; dice el
;   mensaje 254 <<PERFECTO.>>
;   0x8cf6..0x8d46  (80 bytes)
DATA_linea_1207:
	defb 046h,08dh,0b7h,004h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 8cf6  F....VE%...N1%..
	defb 00fh,0f6h,04dh,031h,025h,0f6h,04dh,025h,0efh,011h,0dah,04dh,025h,0efh,00fh,05fh	; 8d06  ..M1%.M%...M%.._
	defb 03ah,08dh,00eh,05eh,000h,03ah,04fh,042h,025h,0efh,00fh,00fh,03ah,052h,044h,025h	; 8d16  :..^.:OB%...:RD%
	defb 0efh,00fh,00ch,03ah,08dh,00eh,04dh,000h,03ah,041h,0efh,0ddh,014h,028h,00fh,00fh	; 8d26  ...:..M.:A...(..
	defb 029h,03ah,041h,0efh,0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; 8d36  ):A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1208: 1208 IFVE%=3THENHA%=34:GOTO80  ==> [La casa] Si ESTE: va
;   al sitio 34
;   0x8d46..0x8d5d  (23 bytes)
DATA_linea_1208:
	defb 05dh,08dh,0b8h,004h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 8d46  ]....VE%...HA%..
	defb 022h,03ah,089h,00eh,050h,000h,000h	; 8d56

; ----------------------------------------------------------------------
; DATOS linea_1209: 1209 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x8d5d..0x8d66  (9 bytes)
DATA_linea_1209:
	defb 066h,08dh,0b9h,004h,089h,00eh,027h,000h,000h	; 8d5d  f.....'..

; ----------------------------------------------------------------------
; DATOS linea_1300: 1300
;   M%=7:GOSUB93:IF(VE%=61ORVE%=63)ANDM%=0THENM%=7:GOSUB94:OB%=1:RD%=13:GOSUB77:A=USR2(18):GOTO36
;   ==> [La barberia] Si (ESTORNUDAR o CANTAR) y no la marca 7 (el barbero ya
;   ha venido): pone la marca 7 (el barbero ya ha venido); UNA BACIA pasa a el
;   sitio 13; dice el mensaje 18 <<APARECE EL BARBERO Y TE AFEITA EL BARBERO
;   SE VA Y SE OLVIDA LA BACIA.>>
;   0x8d66..0x8db4  (78 bytes)
DATA_linea_1300:
	defb 0b4h,08dh,014h,005h,04dh,025h,0efh,018h,03ah,08dh,00eh,05dh,000h,03ah,08bh,028h	; 8d66  ....M%..:..].:.(
	defb 056h,045h,025h,0efh,00fh,03dh,0f7h,056h,045h,025h,0efh,00fh,03fh,029h,0f6h,04dh	; 8d76  VE%..=.VE%..?).M
	defb 025h,0efh,011h,0dah,04dh,025h,0efh,018h,03ah,08dh,00eh,05eh,000h,03ah,04fh,042h	; 8d86  %...M%..:..^.:OB
	defb 025h,0efh,012h,03ah,052h,044h,025h,0efh,00fh,00dh,03ah,08dh,00eh,04dh,000h,03ah	; 8d96  %..:RD%...:..M.:
	defb 041h,0efh,0ddh,013h,028h,00fh,012h,029h,03ah,089h,00eh,024h,000h,000h	; 8da6  A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1301: 1301
;   M%=7:GOSUB93:IFVE%=61ORVE%=63ANDM%THENA=USR2(19):GOTO36  ==> [La barberia]
;   Si ESTORNUDAR o CANTAR y la marca 7 (el barbero ya ha venido): dice el
;   mensaje 19 <<APARECE EL BARBERO Y TE CORTA EL PELO. LUEGO SE VA.>>
;   0x8db4..0x8de2  (46 bytes)
DATA_linea_1301:
	defb 0e2h,08dh,015h,005h,04dh,025h,0efh,018h,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; 8db4  ....M%..:..].:.V
	defb 045h,025h,0efh,00fh,03dh,0f7h,056h,045h,025h,0efh,00fh,03fh,0f6h,04dh,025h,0dah	; 8dc4  E%..=.VE%..?.M%.
	defb 041h,0efh,0ddh,013h,028h,00fh,013h,029h,03ah,089h,00eh,024h,000h,000h	; 8dd4  A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1302: 1302 IFVE%=16ANDN1%=38THENA=USR2(20):GOTO36  ==> [La
;   barberia] Si EXAMINAR y ESPEJO: dice el mensaje 20 <<ESTA CARA ME RECUERDA
;   A ALGO.>>
;   0x8de2..0x8e03  (33 bytes)
DATA_linea_1302:
	defb 003h,08eh,016h,005h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8de2  .....VE%....N1%.
	defb 00fh,026h,0dah,041h,0efh,0ddh,013h,028h,00fh,014h,029h,03ah,089h,00eh,024h,000h	; 8df2  .&.A...(..):..$.
	defb 000h	; 8e02

; ----------------------------------------------------------------------
; DATOS linea_1303: 1303 IFVE%=1THENHA%=34:GOTO80  ==> [La barberia] Si NORTE:
;   va al sitio 34
;   0x8e03..0x8e1a  (23 bytes)
DATA_linea_1303:
	defb 01ah,08eh,017h,005h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 8e03  .....VE%...HA%..
	defb 022h,03ah,089h,00eh,050h,000h,000h	; 8e13

; ----------------------------------------------------------------------
; DATOS linea_1304: 1304 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x8e1a..0x8e23  (9 bytes)
DATA_linea_1304:
	defb 023h,08eh,018h,005h,089h,00eh,027h,000h,000h	; 8e1a  #.....'..

; ----------------------------------------------------------------------
; DATOS linea_1400: 1400 M%=12:GOSUB93:IFVE%=3ANDM%=0THENA=USR2(21):GOTO36
;   ==> [La posada] Si ESTE y no la marca 12 (la bacia puesta): dice el
;   mensaje 21 <<VIGILANTE:"NO PUEDE PASAR">>
;   0x8e23..0x8e4c  (41 bytes)
DATA_linea_1400:
	defb 04ch,08eh,078h,005h,04dh,025h,0efh,00fh,00ch,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 8e23  L.x.M%...:..].:.
	defb 056h,045h,025h,0efh,014h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h	; 8e33  VE%...M%...A...(
	defb 00fh,015h,029h,03ah,089h,00eh,024h,000h,000h	; 8e43  ..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1401: 1401 IFVE%=3ANDM%THENA=USR2(24):GOSUB96:HA%=15:GOTO80  ==>
;   [La posada] Si ESTE y la marca 12 (la bacia puesta): dice el mensaje 24
;   <<EL VIGILANTE ABRE LA PUERTA.>>; espera; va al sitio 15
;   0x8e4c..0x8e74  (40 bytes)
DATA_linea_1401:
	defb 074h,08eh,079h,005h,08bh,056h,045h,025h,0efh,014h,0f6h,04dh,025h,0dah,041h,0efh	; 8e4c  t.y..VE%...M%.A.
	defb 0ddh,013h,028h,00fh,018h,029h,03ah,08dh,00eh,060h,000h,03ah,048h,041h,025h,0efh	; 8e5c  ..(..):..`.:HA%.
	defb 00fh,00fh,03ah,089h,00eh,050h,000h,000h	; 8e6c  ..:..P..

; ----------------------------------------------------------------------
; DATOS linea_1402: 1402 IFVE%=60ANDN1%=39ANDM%=0THENA=USR2(22):GOTO36  ==>
;   [La posada] Si HABLAR y VIGILANTE y no la marca 12 (la bacia puesta): dice
;   el mensaje 22 <<VIGILANTE:"LE FALTA ALGUN DETALLE PARA SER UN BUEN
;   CABALLERO">>
;   0x8e74..0x8e9a  (38 bytes)
DATA_linea_1402:
	defb 09ah,08eh,07ah,005h,08bh,056h,045h,025h,0efh,00fh,03ch,0f6h,04eh,031h,025h,0efh	; 8e74  ..z..VE%..<.N1%.
	defb 00fh,027h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,016h,029h	; 8e84  .'.M%...A...(..)
	defb 03ah,089h,00eh,024h,000h,000h	; 8e94

; ----------------------------------------------------------------------
; DATOS linea_1403: 1403 IFVE%=16ANDN1%=40THENA=USR2(23):GOTO36  ==> [La
;   posada] Si EXAMINAR y CARTEL: dice el mensaje 23 <<SOLO PARA CABALLEROS DE
;   ALTO PLUMERO.>>
;   0x8e9a..0x8ebb  (33 bytes)
DATA_linea_1403:
	defb 0bbh,08eh,07bh,005h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8e9a  ..{..VE%....N1%.
	defb 00fh,028h,0dah,041h,0efh,0ddh,013h,028h,00fh,017h,029h,03ah,089h,00eh,024h,000h	; 8eaa  .(.A...(..):..$.
	defb 000h	; 8eba

; ----------------------------------------------------------------------
; DATOS linea_1404: 1404 IFVE%=1THENHA%=28:GOTO80  ==> [La posada] Si NORTE:
;   va al sitio 28
;   0x8ebb..0x8ed2  (23 bytes)
DATA_linea_1404:
	defb 0d2h,08eh,07ch,005h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 8ebb  ..|..VE%...HA%..
	defb 01ch,03ah,089h,00eh,050h,000h,000h	; 8ecb

; ----------------------------------------------------------------------
; DATOS linea_1405: 1405 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x8ed2..0x8edb  (9 bytes)
DATA_linea_1405:
	defb 0dbh,08eh,07dh,005h,089h,00eh,027h,000h,000h	; 8ed2  ..}...'..

; ----------------------------------------------------------------------
; DATOS linea_1500: 1500 IFVE%=4THENHA%=14:GOTO80  ==> [Las tres puertas] Si
;   OESTE: va al sitio 14
;   0x8edb..0x8ef2  (23 bytes)
DATA_linea_1500:
	defb 0f2h,08eh,0dch,005h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 8edb  .....VE%...HA%..
	defb 00eh,03ah,089h,00eh,050h,000h,000h	; 8eeb

; ----------------------------------------------------------------------
; DATOS linea_1501: 1501 IFVE%=3THENHA%=16:GOTO80  ==> [Las tres puertas] Si
;   ESTE: va al sitio 16
;   0x8ef2..0x8f09  (23 bytes)
DATA_linea_1501:
	defb 009h,08fh,0ddh,005h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 8ef2  .....VE%...HA%..
	defb 010h,03ah,089h,00eh,050h,000h,000h	; 8f02

; ----------------------------------------------------------------------
; DATOS linea_1502: 1502 IFVE%=2THENHA%=17:GOTO80  ==> [Las tres puertas] Si
;   SUR: va al sitio 17
;   0x8f09..0x8f20  (23 bytes)
DATA_linea_1502:
	defb 020h,08fh,0deh,005h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 8f09   ....VE%...HA%..
	defb 011h,03ah,089h,00eh,050h,000h,000h	; 8f19

; ----------------------------------------------------------------------
; DATOS linea_1503: 1503 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x8f20..0x8f29  (9 bytes)
DATA_linea_1503:
	defb 029h,08fh,0dfh,005h,089h,00eh,027h,000h,000h	; 8f20  ).....'..

; ----------------------------------------------------------------------
; DATOS linea_1600: 1600
;   M%=8:GOSUB93:IFVE%=24ANDN1%=41ANDM%=0THENA=USR2(25):OB%=2:RD%=16:GOSUB77:M%=8:GOSUB94:GOTO36
;   ==> [Dormitorio] Si HACER y CAMA y no la marca 8 (la cama hecha): dice el
;   mensaje 25 <<MIENTRAS LA HACES ALGO CAE AL SUELO.>>; UNA LLAVE pasa a el
;   sitio 16; pone la marca 8 (la cama hecha)
;   0x8f29..0x8f75  (76 bytes)
DATA_linea_1600:
	defb 075h,08fh,040h,006h,04dh,025h,0efh,019h,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; 8f29  u.@.M%..:..].:.V
	defb 045h,025h,0efh,00fh,018h,0f6h,04eh,031h,025h,0efh,00fh,029h,0f6h,04dh,025h,0efh	; 8f39  E%....N1%..).M%.
	defb 011h,0dah,041h,0efh,0ddh,013h,028h,00fh,019h,029h,03ah,04fh,042h,025h,0efh,013h	; 8f49  ..A...(..):OB%..
	defb 03ah,052h,044h,025h,0efh,00fh,010h,03ah,08dh,00eh,04dh,000h,03ah,04dh,025h,0efh	; 8f59  :RD%...:..M.:M%.
	defb 019h,03ah,08dh,00eh,05eh,000h,03ah,089h,00eh,024h,000h,000h	; 8f69  .:..^.:..$..

; ----------------------------------------------------------------------
; DATOS linea_1601: 1601
;   M%=8:GOSUB93:IFVE%=24ANDN1%=41ANDM%THENA=USR2(26):GOTO36  ==> [Dormitorio]
;   Si HACER y CAMA y la marca 8 (la cama hecha): dice el mensaje 26 <<YA ESTA
;   HECHA.>>
;   0x8f75..0x8fa3  (46 bytes)
DATA_linea_1601:
	defb 0a3h,08fh,041h,006h,04dh,025h,0efh,019h,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; 8f75  ..A.M%..:..].:.V
	defb 045h,025h,0efh,00fh,018h,0f6h,04eh,031h,025h,0efh,00fh,029h,0f6h,04dh,025h,0dah	; 8f85  E%....N1%..).M%.
	defb 041h,0efh,0ddh,013h,028h,00fh,01ah,029h,03ah,089h,00eh,024h,000h,000h	; 8f95  A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_1602: 1602 IFVE%=16ANDN1%=41ANDM%=0THENA=USR2(27):GOTO36  ==>
;   [Dormitorio] Si EXAMINAR y CAMA y no la marca 8 (la cama hecha): dice el
;   mensaje 27 <<LA CAMA ESTA SIN HACER.>>
;   0x8fa3..0x8fc9  (38 bytes)
DATA_linea_1602:
	defb 0c9h,08fh,042h,006h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8fa3  ..B..VE%....N1%.
	defb 00fh,029h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,01bh,029h	; 8fb3  .).M%...A...(..)
	defb 03ah,089h,00eh,024h,000h,000h	; 8fc3

; ----------------------------------------------------------------------
; DATOS linea_1603: 1603 IFVE%=16ANDN1%=41ANDM%THENA=USR2(28):GOTO36  ==>
;   [Dormitorio] Si EXAMINAR y CAMA y la marca 8 (la cama hecha): dice el
;   mensaje 28 <<UNA COLCHA CUBRE LA CAMA.>>
;   0x8fc9..0x8fed  (36 bytes)
DATA_linea_1603:
	defb 0edh,08fh,043h,006h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 8fc9  ..C..VE%....N1%.
	defb 00fh,029h,0f6h,04dh,025h,0dah,041h,0efh,0ddh,013h,028h,00fh,01ch,029h,03ah,089h	; 8fd9  .).M%.A...(..):.
	defb 00eh,024h,000h,000h	; 8fe9

; ----------------------------------------------------------------------
; DATOS linea_1604: 1604 IFVE%=4THENHA%=15:GOTO80  ==> [Dormitorio] Si OESTE:
;   va al sitio 15
;   0x8fed..0x9004  (23 bytes)
DATA_linea_1604:
	defb 004h,090h,044h,006h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 8fed  ..D..VE%...HA%..
	defb 00fh,03ah,089h,00eh,050h,000h,000h	; 8ffd

; ----------------------------------------------------------------------
; DATOS linea_1605: 1605 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9004..0x900d  (9 bytes)
DATA_linea_1605:
	defb 00dh,090h,045h,006h,089h,00eh,027h,000h,000h	; 9004  ..E...'..

; ----------------------------------------------------------------------
; DATOS linea_1700: 1700 IFVE%=16ANDN1%=41THENA=USR2(218):GOTO36  ==> [El otro
;   dormitorio] Si EXAMINAR y CAMA: dice el mensaje 218 <<TIENE CUATRO
;   PATAS.>>
;   0x900d..0x902e  (33 bytes)
DATA_linea_1700:
	defb 02eh,090h,0a4h,006h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 900d  .....VE%....N1%.
	defb 00fh,029h,0dah,041h,0efh,0ddh,013h,028h,00fh,0dah,029h,03ah,089h,00eh,024h,000h	; 901d  .).A...(..):..$.
	defb 000h	; 902d

; ----------------------------------------------------------------------
; DATOS linea_1701: 1701 IFVE%=1THENHA%=15:GOTO80  ==> [El otro dormitorio] Si
;   NORTE: va al sitio 15
;   0x902e..0x9045  (23 bytes)
DATA_linea_1701:
	defb 045h,090h,0a5h,006h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 902e  E....VE%...HA%..
	defb 00fh,03ah,089h,00eh,050h,000h,000h	; 903e

; ----------------------------------------------------------------------
; DATOS linea_1702: 1702 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9045..0x904e  (9 bytes)
DATA_linea_1702:
	defb 04eh,090h,0a6h,006h,089h,00eh,027h,000h,000h	; 9045  N.....'..

; ----------------------------------------------------------------------
; DATOS linea_2100: 2100
;   M%=117:GOSUB93:IFVE%=41ANDN1%=81ANDM%=0THENM%=117:GOSUB94:A=USR2(224):OB%=17:RD%=21:GOSUB77:GOTO36
;   ==> [Bosque de encinas] Si GOLPEAR y ARBOLES y no la marca 117 (las
;   bellotas caidas): pone la marca 117 (las bellotas caidas); dice el mensaje
;   224 <<CAEN UNAS BELLOTAS.>>; DOS DOCENAS DE BELLOTAS pasa a el sitio 21
;   0x904e..0x909d  (79 bytes)
DATA_linea_2100:
	defb 09dh,090h,034h,008h,04dh,025h,0efh,00fh,075h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 904e  ..4.M%..u:..].:.
	defb 056h,045h,025h,0efh,00fh,029h,0f6h,04eh,031h,025h,0efh,00fh,051h,0f6h,04dh,025h	; 905e  VE%..).N1%..Q.M%
	defb 0efh,011h,0dah,04dh,025h,0efh,00fh,075h,03ah,08dh,00eh,05eh,000h,03ah,041h,0efh	; 906e  ...M%..u:..^.:A.
	defb 0ddh,013h,028h,00fh,0e0h,029h,03ah,04fh,042h,025h,0efh,00fh,011h,03ah,052h,044h	; 907e  ..(..):OB%...:RD
	defb 025h,0efh,00fh,015h,03ah,08dh,00eh,04dh,000h,03ah,089h,00eh,024h,000h,000h	; 908e  %...:..M.:..$..

; ----------------------------------------------------------------------
; DATOS linea_2101: 2101 IFVE%=3THENHA%=22:GOTO80  ==> [Bosque de encinas] Si
;   ESTE: va al sitio 22
;   0x909d..0x90b4  (23 bytes)
DATA_linea_2101:
	defb 0b4h,090h,035h,008h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 909d  ..5..VE%...HA%..
	defb 016h,03ah,089h,00eh,050h,000h,000h	; 90ad

; ----------------------------------------------------------------------
; DATOS linea_2102: 2102 IFVE%=1THENHA%=2:GOTO80  ==> [Bosque de encinas] Si
;   NORTE: va al sitio 2
;   0x90b4..0x90ca  (22 bytes)
DATA_linea_2102:
	defb 0cah,090h,036h,008h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,013h	; 90b4  ..6..VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 90c4

; ----------------------------------------------------------------------
; DATOS linea_2103: 2103 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x90ca..0x90d3  (9 bytes)
DATA_linea_2103:
	defb 0d3h,090h,037h,008h,089h,00eh,027h,000h,000h	; 90ca  ..7...'..

; ----------------------------------------------------------------------
; DATOS linea_2200: 2200 IFVE%=2THENHA%=25:GOTO80  ==> [Bosque esplendido] Si
;   SUR: va al sitio 25
;   0x90d3..0x90ea  (23 bytes)
DATA_linea_2200:
	defb 0eah,090h,098h,008h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 90d3  .....VE%...HA%..
	defb 019h,03ah,089h,00eh,050h,000h,000h	; 90e3

; ----------------------------------------------------------------------
; DATOS linea_2201: 2201 IFVE%=3THENHA%=23:GOTO80  ==> [Bosque esplendido] Si
;   ESTE: va al sitio 23
;   0x90ea..0x9101  (23 bytes)
DATA_linea_2201:
	defb 001h,091h,099h,008h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 90ea  .....VE%...HA%..
	defb 017h,03ah,089h,00eh,050h,000h,000h	; 90fa

; ----------------------------------------------------------------------
; DATOS linea_2202: 2202 IFVE%=4THENHA%=21:GOTO80  ==> [Bosque esplendido] Si
;   OESTE: va al sitio 21
;   0x9101..0x9118  (23 bytes)
DATA_linea_2202:
	defb 018h,091h,09ah,008h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9101  .....VE%...HA%..
	defb 015h,03ah,089h,00eh,050h,000h,000h	; 9111

; ----------------------------------------------------------------------
; DATOS linea_2203: 2203 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9118..0x9121  (9 bytes)
DATA_linea_2203:
	defb 021h,091h,09bh,008h,089h,00eh,027h,000h,000h	; 9118  !.....'..

; ----------------------------------------------------------------------
; DATOS linea_2300: 2300 IFVE%=3THENHA%=46:GOTO80  ==> [Frontera del monte] Si
;   ESTE: va al sitio 46
;   0x9121..0x9138  (23 bytes)
DATA_linea_2300:
	defb 038h,091h,0fch,008h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 9121  8....VE%...HA%..
	defb 02eh,03ah,089h,00eh,050h,000h,000h	; 9131

; ----------------------------------------------------------------------
; DATOS linea_2301: 2301 IFVE%=4THENHA%=22:GOTO80  ==> [Frontera del monte] Si
;   OESTE: va al sitio 22
;   0x9138..0x914f  (23 bytes)
DATA_linea_2301:
	defb 04fh,091h,0fdh,008h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9138  O....VE%...HA%..
	defb 016h,03ah,089h,00eh,050h,000h,000h	; 9148

; ----------------------------------------------------------------------
; DATOS linea_2302: 2302 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x914f..0x9158  (9 bytes)
DATA_linea_2302:
	defb 058h,091h,0feh,008h,089h,00eh,027h,000h,000h	; 914f  X.....'..

; ----------------------------------------------------------------------
; DATOS linea_2400: 2400
;   M%=9:GOSUB93:IFVE%=16ANDN1%=43ANDM%=0THENA=USR2(29):GOTO36  ==> [El
;   romero] Si EXAMINAR y SUELO y no la marca 9 (nadie la pone): dice el
;   mensaje 29 <<PUEDES VER UN MATORRAL DE ROMERO.>>
;   0x9158..0x9188  (48 bytes)
DATA_linea_2400:
	defb 088h,091h,060h,009h,04dh,025h,0efh,01ah,03ah,08dh,00eh,05dh,000h,03ah,08bh,056h	; 9158  ..`.M%..:..].:.V
	defb 045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,02bh,0f6h,04dh,025h,0efh	; 9168  E%....N1%..+.M%.
	defb 011h,0dah,041h,0efh,0ddh,013h,028h,00fh,01dh,029h,03ah,089h,00eh,024h,000h,000h	; 9178  ..A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_2401: 2401 IFVE%=7ANDN1%=44THENA=USR2(43):GOTO36  ==> [El
;   romero] Si COGER y ARBUSTO: dice el mensaje 43 <<PARA QUE ESTROPEAR EL
;   PAISAJE.>>
;   0x9188..0x91a8  (32 bytes)
DATA_linea_2401:
	defb 0a8h,091h,061h,009h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 9188  ..a..VE%...N1%..
	defb 02ch,0dah,041h,0efh,0ddh,013h,028h,00fh,02bh,029h,03ah,089h,00eh,024h,000h,000h	; 9198  ,.A...(.+):..$..

; ----------------------------------------------------------------------
; DATOS linea_2402: 2402
;   IFVE%=7ANDN1%=4THENOB%=4:RD%=24:GOSUB77:A=USR3(4):A=USR2(32):GOTO36  ==>
;   [El romero] Si COGER y ROMERO: UN POCO DE ROMERO pasa a el sitio 24; coge
;   UN POCO DE ROMERO; dice el mensaje 32 <<EXCELENTE.>>
;   0x91a8..0x91e1  (57 bytes)
DATA_linea_2402:
	defb 0e1h,091h,062h,009h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,015h	; 91a8  ..b..VE%...N1%..
	defb 0dah,04fh,042h,025h,0efh,015h,03ah,052h,044h,025h,0efh,00fh,018h,03ah,08dh,00eh	; 91b8  .OB%..:RD%...:..
	defb 04dh,000h,03ah,041h,0efh,0ddh,014h,028h,015h,029h,03ah,041h,0efh,0ddh,013h,028h	; 91c8  M.:A...(.):A...(
	defb 00fh,020h,029h,03ah,089h,00eh,024h,000h,000h	; 91d8  . ):..$..

; ----------------------------------------------------------------------
; DATOS linea_2403: 2403 IFVE%=3THENHA%=25:GOTO80  ==> [El romero] Si ESTE: va
;   al sitio 25
;   0x91e1..0x91f8  (23 bytes)
DATA_linea_2403:
	defb 0f8h,091h,063h,009h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 91e1  ..c..VE%...HA%..
	defb 019h,03ah,089h,00eh,050h,000h,000h	; 91f1

; ----------------------------------------------------------------------
; DATOS linea_2404: 2404 IFVE%=2THENHA%=26:GOTO80  ==> [El romero] Si SUR: va
;   al sitio 26
;   0x91f8..0x920f  (23 bytes)
DATA_linea_2404:
	defb 00fh,092h,064h,009h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 91f8  ..d..VE%...HA%..
	defb 01ah,03ah,089h,00eh,050h,000h,000h	; 9208

; ----------------------------------------------------------------------
; DATOS linea_2405: 2405 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x920f..0x9218  (9 bytes)
DATA_linea_2405:
	defb 018h,092h,065h,009h,089h,00eh,027h,000h,000h	; 920f  ..e...'..

; ----------------------------------------------------------------------
; DATOS linea_2500: 2500
;   M%=92:GOSUB93:IFVE%=16ANDN1%=44ANDM%=0THENA=USR2(203):GOTO36  ==> [Las
;   moras] Si EXAMINAR y ARBUSTO y no la marca 92 (las moras cogidas): dice el
;   mensaje 203 <<ES UNA ZARZA CON MORAS.>>
;   0x9218..0x9249  (49 bytes)
DATA_linea_2500:
	defb 049h,092h,0c4h,009h,04dh,025h,0efh,00fh,05ch,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9218  I...M%..\:..].:.
	defb 056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,02ch,0f6h,04dh,025h	; 9228  VE%....N1%..,.M%
	defb 0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,0cbh,029h,03ah,089h,00eh,024h,000h	; 9238  ...A...(..):..$.
	defb 000h	; 9248

; ----------------------------------------------------------------------
; DATOS linea_2501: 2501 IFVE%=16ANDN1%=44ANDM%THENA=USR2(204):GOTO36  ==>
;   [Las moras] Si EXAMINAR y ARBUSTO y la marca 92 (las moras cogidas): dice
;   el mensaje 204 <<YA NO TIENE MORAS.>>
;   0x9249..0x926d  (36 bytes)
DATA_linea_2501:
	defb 06dh,092h,0c5h,009h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 9249  m....VE%....N1%.
	defb 00fh,02ch,0f6h,04dh,025h,0dah,041h,0efh,0ddh,013h,028h,00fh,0cch,029h,03ah,089h	; 9259  .,.M%.A...(..):.
	defb 00eh,024h,000h,000h	; 9269

; ----------------------------------------------------------------------
; DATOS linea_2502: 2502
;   IFVE%=7ANDN1%=16ANDM%=0THENM%=92:GOSUB94:OB%=16:RD%=25:GOSUB77:A=USR3(16):A=USR2(254):GOTO36
;   ==> [Las moras] Si COGER y MORAS y no la marca 92 (las moras cogidas):
;   pone la marca 92 (las moras cogidas); UNAS CUANTAS MORAS pasa a el sitio
;   25; coge UNAS CUANTAS MORAS; dice el mensaje 254 <<PERFECTO.>>
;   0x926d..0x92b9  (76 bytes)
DATA_linea_2502:
	defb 0b9h,092h,0c6h,009h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,00fh	; 926d  .....VE%...N1%..
	defb 010h,0f6h,04dh,025h,0efh,011h,0dah,04dh,025h,0efh,00fh,05ch,03ah,08dh,00eh,05eh	; 927d  ..M%...M%..\:..^
	defb 000h,03ah,04fh,042h,025h,0efh,00fh,010h,03ah,052h,044h,025h,0efh,00fh,019h,03ah	; 928d  .:OB%...:RD%...:
	defb 08dh,00eh,04dh,000h,03ah,041h,0efh,0ddh,014h,028h,00fh,010h,029h,03ah,041h,0efh	; 929d  ..M.:A...(..):A.
	defb 0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; 92ad  ..(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_2503: 2503 IFVE%=4THENHA%=24:GOTO80  ==> [Las moras] Si OESTE:
;   va al sitio 24
;   0x92b9..0x92d0  (23 bytes)
DATA_linea_2503:
	defb 0d0h,092h,0c7h,009h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 92b9  .....VE%...HA%..
	defb 018h,03ah,089h,00eh,050h,000h,000h	; 92c9

; ----------------------------------------------------------------------
; DATOS linea_2504: 2504 IFVE%=2THENHA%=27:GOTO80  ==> [Las moras] Si SUR: va
;   al sitio 27
;   0x92d0..0x92e7  (23 bytes)
DATA_linea_2504:
	defb 0e7h,092h,0c8h,009h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 92d0  .....VE%...HA%..
	defb 01bh,03ah,089h,00eh,050h,000h,000h	; 92e0

; ----------------------------------------------------------------------
; DATOS linea_2505: 2505 IFVE%=1THENHA%=22:GOTO80  ==> [Las moras] Si NORTE:
;   va al sitio 22
;   0x92e7..0x92fe  (23 bytes)
DATA_linea_2505:
	defb 0feh,092h,0c9h,009h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 92e7  .....VE%...HA%..
	defb 016h,03ah,089h,00eh,050h,000h,000h	; 92f7

; ----------------------------------------------------------------------
; DATOS linea_2506: 2506 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x92fe..0x9307  (9 bytes)
DATA_linea_2506:
	defb 007h,093h,0cah,009h,089h,00eh,027h,000h,000h	; 92fe  ......'..

; ----------------------------------------------------------------------
; DATOS linea_2600: 2600 IFVE%=1THENHA%=24:GOTO80  ==> [Vista del pueblo] Si
;   NORTE: va al sitio 24
;   0x9307..0x931e  (23 bytes)
DATA_linea_2600:
	defb 01eh,093h,028h,00ah,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9307  ..(..VE%...HA%..
	defb 018h,03ah,089h,00eh,050h,000h,000h	; 9317

; ----------------------------------------------------------------------
; DATOS linea_2601: 2601 IFVE%=3THENHA%=27:GOTO80  ==> [Vista del pueblo] Si
;   ESTE: va al sitio 27
;   0x931e..0x9335  (23 bytes)
DATA_linea_2601:
	defb 035h,093h,029h,00ah,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 931e  5.)..VE%...HA%..
	defb 01bh,03ah,089h,00eh,050h,000h,000h	; 932e

; ----------------------------------------------------------------------
; DATOS linea_2602: 2602 IFVE%=4THENHA%=31:GOTO80  ==> [Vista del pueblo] Si
;   OESTE: va al sitio 31
;   0x9335..0x934c  (23 bytes)
DATA_linea_2602:
	defb 04ch,093h,02ah,00ah,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9335  L.*..VE%...HA%..
	defb 01fh,03ah,089h,00eh,050h,000h,000h	; 9345

; ----------------------------------------------------------------------
; DATOS linea_2603: 2603 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x934c..0x9355  (9 bytes)
DATA_linea_2603:
	defb 055h,093h,02bh,00ah,089h,00eh,027h,000h,000h	; 934c  U.+...'..

; ----------------------------------------------------------------------
; DATOS linea_2700: 2700 IFVE%=1THENHA%=25:GOTO80  ==> [Bosque y mas bosque]
;   Si NORTE: va al sitio 25
;   0x9355..0x936c  (23 bytes)
DATA_linea_2700:
	defb 06ch,093h,08ch,00ah,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9355  l....VE%...HA%..
	defb 019h,03ah,089h,00eh,050h,000h,000h	; 9365

; ----------------------------------------------------------------------
; DATOS linea_2701: 2701 IFVE%=3THENHA%=28:GOTO80  ==> [Bosque y mas bosque]
;   Si ESTE: va al sitio 28
;   0x936c..0x9383  (23 bytes)
DATA_linea_2701:
	defb 083h,093h,08dh,00ah,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 936c  .....VE%...HA%..
	defb 01ch,03ah,089h,00eh,050h,000h,000h	; 937c

; ----------------------------------------------------------------------
; DATOS linea_2702: 2702 IFVE%=4THENHA%=26:GOTO80  ==> [Bosque y mas bosque]
;   Si OESTE: va al sitio 26
;   0x9383..0x939a  (23 bytes)
DATA_linea_2702:
	defb 09ah,093h,08eh,00ah,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9383  .....VE%...HA%..
	defb 01ah,03ah,089h,00eh,050h,000h,000h	; 9393

; ----------------------------------------------------------------------
; DATOS linea_2703: 2703 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x939a..0x93a3  (9 bytes)
DATA_linea_2703:
	defb 0a3h,093h,08fh,00ah,089h,00eh,027h,000h,000h	; 939a  ......'..

; ----------------------------------------------------------------------
; DATOS linea_2800: 2800 IFVE%=3THENHA%=29:GOTO80  ==> [Puerta de la posada]
;   Si ESTE: va al sitio 29
;   0x93a3..0x93ba  (23 bytes)
DATA_linea_2800:
	defb 0bah,093h,0f0h,00ah,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 93a3  .....VE%...HA%..
	defb 01dh,03ah,089h,00eh,050h,000h,000h	; 93b3

; ----------------------------------------------------------------------
; DATOS linea_2801: 2801 IFVE%=4THENHA%=27:GOTO80  ==> [Puerta de la posada]
;   Si OESTE: va al sitio 27
;   0x93ba..0x93d1  (23 bytes)
DATA_linea_2801:
	defb 0d1h,093h,0f1h,00ah,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 93ba  .....VE%...HA%..
	defb 01bh,03ah,089h,00eh,050h,000h,000h	; 93ca

; ----------------------------------------------------------------------
; DATOS linea_2802: 2802 IFVE%=2THENHA%=14:GOTO80  ==> [Puerta de la posada]
;   Si SUR: va al sitio 14
;   0x93d1..0x93e8  (23 bytes)
DATA_linea_2802:
	defb 0e8h,093h,0f2h,00ah,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 93d1  .....VE%...HA%..
	defb 00eh,03ah,089h,00eh,050h,000h,000h	; 93e1

; ----------------------------------------------------------------------
; DATOS linea_2803: 2803 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x93e8..0x93f1  (9 bytes)
DATA_linea_2803:
	defb 0f1h,093h,0f3h,00ah,089h,00eh,027h,000h,000h	; 93e8  ......'..

; ----------------------------------------------------------------------
; DATOS linea_2900: 2900 IFVE%=35ANDN1%=81THENHA%=60:GOTO80  ==> [El naranjo]
;   Si ESCALAR y ARBOLES: va al sitio 60
;   0x93f1..0x9410  (31 bytes)
DATA_linea_2900:
	defb 010h,094h,054h,00bh,08bh,056h,045h,025h,0efh,00fh,023h,0f6h,04eh,031h,025h,0efh	; 93f1  ..T..VE%..#.N1%.
	defb 00fh,051h,0dah,048h,041h,025h,0efh,00fh,03ch,03ah,089h,00eh,050h,000h,000h	; 9401  .Q.HA%..<:..P..

; ----------------------------------------------------------------------
; DATOS linea_2901: 2901 IFVE%=5THENHA%=60:GOTO80  ==> [El naranjo] Si ARRIBA:
;   va al sitio 60
;   0x9410..0x9427  (23 bytes)
DATA_linea_2901:
	defb 027h,094h,055h,00bh,08bh,056h,045h,025h,0efh,016h,0dah,048h,041h,025h,0efh,00fh	; 9410  '.U..VE%...HA%..
	defb 03ch,03ah,089h,00eh,050h,000h,000h	; 9420

; ----------------------------------------------------------------------
; DATOS linea_2902: 2902 IFVE%=1THENHA%=47:GOTO80  ==> [El naranjo] Si NORTE:
;   va al sitio 47
;   0x9427..0x943e  (23 bytes)
DATA_linea_2902:
	defb 03eh,094h,056h,00bh,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9427  >.V..VE%...HA%..
	defb 02fh,03ah,089h,00eh,050h,000h,000h	; 9437

; ----------------------------------------------------------------------
; DATOS linea_2903: 2903 IFVE%=4THENHA%=28:GOTO80  ==> [El naranjo] Si OESTE:
;   va al sitio 28
;   0x943e..0x9455  (23 bytes)
DATA_linea_2903:
	defb 055h,094h,057h,00bh,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 943e  U.W..VE%...HA%..
	defb 01ch,03ah,089h,00eh,050h,000h,000h	; 944e

; ----------------------------------------------------------------------
; DATOS linea_2904: 2904 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9455..0x945e  (9 bytes)
DATA_linea_2904:
	defb 05eh,094h,058h,00bh,089h,00eh,027h,000h,000h	; 9455  ^.X...'..

; ----------------------------------------------------------------------
; DATOS linea_3100: 3100 IFVE%=3THENHA%=26:GOTO80  ==> [Calle sombria] Si
;   ESTE: va al sitio 26
;   0x945e..0x9475  (23 bytes)
DATA_linea_3100:
	defb 075h,094h,01ch,00ch,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 945e  u....VE%...HA%..
	defb 01ah,03ah,089h,00eh,050h,000h,000h	; 946e

; ----------------------------------------------------------------------
; DATOS linea_3101: 3101 IFVE%=2THENHA%=33:GOTO80  ==> [Calle sombria] Si SUR:
;   va al sitio 33
;   0x9475..0x948c  (23 bytes)
DATA_linea_3101:
	defb 08ch,094h,01dh,00ch,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9475  .....VE%...HA%..
	defb 021h,03ah,089h,00eh,050h,000h,000h	; 9485

; ----------------------------------------------------------------------
; DATOS linea_3102: 3102 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x948c..0x9495  (9 bytes)
DATA_linea_3102:
	defb 095h,094h,01eh,00ch,089h,00eh,027h,000h,000h	; 948c  ......'..

; ----------------------------------------------------------------------
; DATOS linea_3200: 3200 IFVE%=1THENHA%=5:GOTO80  ==> [Almagro] Si NORTE: va
;   al sitio 5
;   0x9495..0x94ab  (22 bytes)
DATA_linea_3200:
	defb 0abh,094h,080h,00ch,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,016h	; 9495  .....VE%...HA%..
	defb 03ah,089h,00eh,050h,000h,000h	; 94a5

; ----------------------------------------------------------------------
; DATOS linea_3201: 3201 IFVE%=3THENHA%=33:GOTO80  ==> [Almagro] Si ESTE: va
;   al sitio 33
;   0x94ab..0x94c2  (23 bytes)
DATA_linea_3201:
	defb 0c2h,094h,081h,00ch,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 94ab  .....VE%...HA%..
	defb 021h,03ah,089h,00eh,050h,000h,000h	; 94bb

; ----------------------------------------------------------------------
; DATOS linea_3202: 3202 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x94c2..0x94cb  (9 bytes)
DATA_linea_3202:
	defb 0cbh,094h,082h,00ch,089h,00eh,027h,000h,000h	; 94c2  ......'..

; ----------------------------------------------------------------------
; DATOS linea_3300: 3300 IFVE%=4THENHA%=32:GOTO80  ==> [La plaza mayor] Si
;   OESTE: va al sitio 32
;   0x94cb..0x94e2  (23 bytes)
DATA_linea_3300:
	defb 0e2h,094h,0e4h,00ch,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 94cb  .....VE%...HA%..
	defb 020h,03ah,089h,00eh,050h,000h,000h	; 94db

; ----------------------------------------------------------------------
; DATOS linea_3301: 3301 IFVE%=2THENHA%=34:GOTO80  ==> [La plaza mayor] Si
;   SUR: va al sitio 34
;   0x94e2..0x94f9  (23 bytes)
DATA_linea_3301:
	defb 0f9h,094h,0e5h,00ch,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 94e2  .....VE%...HA%..
	defb 022h,03ah,089h,00eh,050h,000h,000h	; 94f2

; ----------------------------------------------------------------------
; DATOS linea_3302: 3302 IFVE%=1THENHA%=31:GOTO80  ==> [La plaza mayor] Si
;   NORTE: va al sitio 31
;   0x94f9..0x9510  (23 bytes)
DATA_linea_3302:
	defb 010h,095h,0e6h,00ch,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 94f9  .....VE%...HA%..
	defb 01fh,03ah,089h,00eh,050h,000h,000h	; 9509

; ----------------------------------------------------------------------
; DATOS linea_3303: 3303 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9510..0x9519  (9 bytes)
DATA_linea_3303:
	defb 019h,095h,0e7h,00ch,089h,00eh,027h,000h,000h	; 9510  ......'..

; ----------------------------------------------------------------------
; DATOS linea_3400: 3400 M%=120:GOSUB93:IFVE%=4ANDM%THENHA%=12:GOTO80  ==> [El
;   callejon] Si OESTE y la marca 120 (la casa abierta): va al sitio 12
;   0x9519..0x953e  (37 bytes)
DATA_linea_3400:
	defb 03eh,095h,048h,00dh,04dh,025h,0efh,00fh,078h,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9519  >.H.M%..x:..].:.
	defb 056h,045h,025h,0efh,015h,0f6h,04dh,025h,0dah,048h,041h,025h,0efh,00fh,00ch,03ah	; 9529  VE%...M%.HA%...:
	defb 089h,00eh,050h,000h,000h	; 9539

; ----------------------------------------------------------------------
; DATOS linea_3401: 3401 IFVE%=4ANDM%=0THENA=USR2(81):GOTO36  ==> [El
;   callejon] Si OESTE y no la marca 120 (la casa abierta): dice el mensaje 81
;   <<LA PUERTA ESTA CERRADA.>>
;   0x953e..0x955c  (30 bytes)
DATA_linea_3401:
	defb 05ch,095h,049h,00dh,08bh,056h,045h,025h,0efh,015h,0f6h,04dh,025h,0efh,011h,0dah	; 953e  \.I..VE%...M%...
	defb 041h,0efh,0ddh,013h,028h,00fh,051h,029h,03ah,089h,00eh,024h,000h,000h	; 954e  A...(.Q):..$..

; ----------------------------------------------------------------------
; DATOS linea_3402: 3402
;   OB%=2:GOSUB98:IFVE%=20ANDN1%=36ANDA%ANDM%=0THENM%=120:GOSUB94:A=USR2(82):GOTO36
;   ==> [El callejon] Si ABRIR y PUERTA y tienes o ves UNA LLAVE y no la marca
;   120 (la casa abierta): pone la marca 120 (la casa abierta); dice el
;   mensaje 82 <<HAS ABIERTO LA PUERTA.>>
;   0x955c..0x959b  (63 bytes)
DATA_linea_3402:
	defb 09bh,095h,04ah,00dh,04fh,042h,025h,0efh,013h,03ah,08dh,00eh,062h,000h,03ah,08bh	; 955c  ..J.OB%..:..b.:.
	defb 056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh,00fh,024h,0f6h,041h,025h	; 956c  VE%....N1%..$.A%
	defb 0f6h,04dh,025h,0efh,011h,0dah,04dh,025h,0efh,00fh,078h,03ah,08dh,00eh,05eh,000h	; 957c  .M%...M%..x:..^.
	defb 03ah,041h,0efh,0ddh,013h,028h,00fh,052h,029h,03ah,089h,00eh,024h,000h,000h	; 958c  :A...(.R):..$..

; ----------------------------------------------------------------------
; DATOS linea_3403: 3403 IFVE%=20ANDN1%=36ANDA%=0THENA=USR2(83):GOTO36  ==>
;   [El callejon] Si ABRIR y PUERTA y no tienes o ves UNA LLAVE: dice el
;   mensaje 83 <<NO TIENES LA LLAVE.>>
;   0x959b..0x95c1  (38 bytes)
DATA_linea_3403:
	defb 0c1h,095h,04bh,00dh,08bh,056h,045h,025h,0efh,00fh,014h,0f6h,04eh,031h,025h,0efh	; 959b  ..K..VE%....N1%.
	defb 00fh,024h,0f6h,041h,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,053h,029h	; 95ab  .$.A%...A...(.S)
	defb 03ah,089h,00eh,024h,000h,000h	; 95bb

; ----------------------------------------------------------------------
; DATOS linea_3404: 3404
;   M%=120:GOSUB93:OB%=2:GOSUB98:IFVE%=20ANDN1%=36ANDM%ANDA%THENA=USR2(84):GOTO36
;   ==> [El callejon] Si ABRIR y PUERTA y la marca 120 (la casa abierta) y
;   tienes o ves UNA LLAVE: dice el mensaje 84 <<YA LA HAS ABIERTO ANTES.>>
;   0x95c1..0x95fe  (61 bytes)
DATA_linea_3404:
	defb 0feh,095h,04ch,00dh,04dh,025h,0efh,00fh,078h,03ah,08dh,00eh,05dh,000h,03ah,04fh	; 95c1  ..L.M%..x:..].:O
	defb 042h,025h,0efh,013h,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h,0efh,00fh	; 95d1  B%..:..b.:.VE%..
	defb 014h,0f6h,04eh,031h,025h,0efh,00fh,024h,0f6h,04dh,025h,0f6h,041h,025h,0dah,041h	; 95e1  ..N1%..$.M%.A%.A
	defb 0efh,0ddh,013h,028h,00fh,054h,029h,03ah,089h,00eh,024h,000h,000h	; 95f1  ...(.T):..$..

; ----------------------------------------------------------------------
; DATOS linea_3405: 3405 IFVE%=1THENHA%=33:GOTO80  ==> [El callejon] Si NORTE:
;   va al sitio 33
;   0x95fe..0x9615  (23 bytes)
DATA_linea_3405:
	defb 015h,096h,04dh,00dh,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 95fe  ..M..VE%...HA%..
	defb 021h,03ah,089h,00eh,050h,000h,000h	; 960e

; ----------------------------------------------------------------------
; DATOS linea_3406: 3406 IFVE%=2THENHA%=13:GOTO80  ==> [El callejon] Si SUR:
;   va al sitio 13
;   0x9615..0x962c  (23 bytes)
DATA_linea_3406:
	defb 02ch,096h,04eh,00dh,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9615  ,.N..VE%...HA%..
	defb 00dh,03ah,089h,00eh,050h,000h,000h	; 9625

; ----------------------------------------------------------------------
; DATOS linea_3407: 3407 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x962c..0x9635  (9 bytes)
DATA_linea_3407:
	defb 035h,096h,04fh,00dh,089h,00eh,027h,000h,000h	; 962c  5.O...'..

; ----------------------------------------------------------------------
; DATOS linea_4100: 4100
;   M%=20:GOSUB93:OB%=8:GOSUB98:IFVE%=65ANDM%=0ANDA%THENM%=20:GOSUB94:A=USR2(70):OB%=13:RD%=41:GOSUB77:GOTO36
;   ==> [La cueva] Si CAVAR y no la marca 20 (el caldero desenterrado) y
;   tienes o ves UNA PALA: pone la marca 20 (el caldero desenterrado); dice el
;   mensaje 70 <<DESPUES DE HACER UN GRAN AGUJERO ENCUENTRAS UN GRAN
;   CACEROLO.>>; UN CALDERO pasa a el sitio 41
;   0x9635..0x968b  (86 bytes)
DATA_linea_4100:
	defb 08bh,096h,004h,010h,04dh,025h,0efh,00fh,014h,03ah,08dh,00eh,05dh,000h,03ah,04fh	; 9635  ....M%...:..].:O
	defb 042h,025h,0efh,019h,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h,0efh,00fh	; 9645  B%..:..b.:.VE%..
	defb 041h,0f6h,04dh,025h,0efh,011h,0f6h,041h,025h,0dah,04dh,025h,0efh,00fh,014h,03ah	; 9655  A.M%...A%.M%...:
	defb 08dh,00eh,05eh,000h,03ah,041h,0efh,0ddh,013h,028h,00fh,046h,029h,03ah,04fh,042h	; 9665  ..^.:A...(.F):OB
	defb 025h,0efh,00fh,00dh,03ah,052h,044h,025h,0efh,00fh,029h,03ah,08dh,00eh,04dh,000h	; 9675  %...:RD%..):..M.
	defb 03ah,089h,00eh,024h,000h,000h	; 9685

; ----------------------------------------------------------------------
; DATOS linea_4101: 4101
;   M%=20:GOSUB93:M1%=M%:M%=21:GOSUB93:OB%=6:GOSUB98:IFVE%=8ANDN1%=6ANDA%=1ANDM1%ANDM%=0THENOB%=6:RD%=0:GOSUB77:OB%=10:RD%=41:GOSUB77:A=USR3(10):M%=21:GOSUB94:POKE&HD9EE,PEEK(&HD9EE)+1:A=USR2(254):GOTO36
;   ==> [La cueva] Si DEJAR y VINO y tienes o ves UNA BOTELLA DE VINO y la
;   marca 20 (el caldero desenterrado) y no la marca 21 (el vino echado): UNA
;   BOTELLA DE VINO pasa a ninguna parte; UNA BOTELLA TRANSPARENTE pasa a el
;   sitio 41; coge UNA BOTELLA TRANSPARENTE; pone la marca 21 (el vino
;   echado); suma uno al contador &HD9EE; dice el mensaje 254 <<PERFECTO.>>
;   0x968b..0x9727  (156 bytes)
DATA_linea_4101:
	defb 027h,097h,005h,010h,04dh,025h,0efh,00fh,014h,03ah,08dh,00eh,05dh,000h,03ah,04dh	; 968b  '...M%...:..].:M
	defb 031h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,015h,03ah,08dh,00eh,05dh,000h	; 969b  1%.M%:M%...:..].
	defb 03ah,04fh,042h,025h,0efh,017h,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h	; 96ab  :OB%..:..b.:.VE%
	defb 0efh,019h,0f6h,04eh,031h,025h,0efh,017h,0f6h,041h,025h,0efh,012h,0f6h,04dh,031h	; 96bb  ...N1%...A%...M1
	defb 025h,0f6h,04dh,025h,0efh,011h,0dah,04fh,042h,025h,0efh,017h,03ah,052h,044h,025h	; 96cb  %.M%...OB%..:RD%
	defb 0efh,011h,03ah,08dh,00eh,04dh,000h,03ah,04fh,042h,025h,0efh,00fh,00ah,03ah,052h	; 96db  ..:..M.:OB%...:R
	defb 044h,025h,0efh,00fh,029h,03ah,08dh,00eh,04dh,000h,03ah,041h,0efh,0ddh,014h,028h	; 96eb  D%..):..M.:A...(
	defb 00fh,00ah,029h,03ah,04dh,025h,0efh,00fh,015h,03ah,08dh,00eh,05eh,000h,03ah,098h	; 96fb  ..):M%...:..^.:.
	defb 00ch,0eeh,0d9h,02ch,0ffh,097h,028h,00ch,0eeh,0d9h,029h,0f1h,012h,03ah,041h,0efh	; 970b  ...,..(...)..:A.
	defb 0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; 971b  ..(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_4102: 4102
;   M%=20:GOSUB93:M1%=M%:M%=22:GOSUB93:OB%=3:GOSUB98:IFVE%=8ANDN1%=3ANDA%=1ANDM1%ANDM%=0THENOB%=3:RD%=0:GOSUB77::M%=22:GOSUB94:POKE&HD9EE,PEEK(&HD9EE)+1:A=USR2(254):GOTO36
;   ==> [La cueva] Si DEJAR y SAL y tienes o ves UN POCO DE SAL y la marca 20
;   (el caldero desenterrado) y no la marca 22 (la sal echada): UN POCO DE SAL
;   pasa a ninguna parte; pone la marca 22 (la sal echada); suma uno al
;   contador &HD9EE; dice el mensaje 254 <<PERFECTO.>>
;   0x9727..0x97a8  (129 bytes)
DATA_linea_4102:
	defb 0a8h,097h,006h,010h,04dh,025h,0efh,00fh,014h,03ah,08dh,00eh,05dh,000h,03ah,04dh	; 9727  ....M%...:..].:M
	defb 031h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,016h,03ah,08dh,00eh,05dh,000h	; 9737  1%.M%:M%...:..].
	defb 03ah,04fh,042h,025h,0efh,014h,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h	; 9747  :OB%..:..b.:.VE%
	defb 0efh,019h,0f6h,04eh,031h,025h,0efh,014h,0f6h,041h,025h,0efh,012h,0f6h,04dh,031h	; 9757  ...N1%...A%...M1
	defb 025h,0f6h,04dh,025h,0efh,011h,0dah,04fh,042h,025h,0efh,014h,03ah,052h,044h,025h	; 9767  %.M%...OB%..:RD%
	defb 0efh,011h,03ah,08dh,00eh,04dh,000h,03ah,03ah,04dh,025h,0efh,00fh,016h,03ah,08dh	; 9777  ..:..M.::M%...:.
	defb 00eh,05eh,000h,03ah,098h,00ch,0eeh,0d9h,02ch,0ffh,097h,028h,00ch,0eeh,0d9h,029h	; 9787  .^.:....,..(...)
	defb 0f1h,012h,03ah,041h,0efh,0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h	; 9797  ..:A...(..):..$.
	defb 000h	; 97a7

; ----------------------------------------------------------------------
; DATOS linea_4103: 4103
;   M%=20:GOSUB93:M1%=M%:M%=23:GOSUB93:OB%=4:GOSUB98:IFVE%=8ANDN1%=4ANDA%=1ANDM1%ANDM%=0THENOB%=4:RD%=0:GOSUB77::M%=23:GOSUB94:POKE&HD9EE,PEEK(&HD9EE)+1:A=USR2(254):GOTO36
;   ==> [La cueva] Si DEJAR y ROMERO y tienes o ves UN POCO DE ROMERO y la
;   marca 20 (el caldero desenterrado) y no la marca 23 (el romero echado): UN
;   POCO DE ROMERO pasa a ninguna parte; pone la marca 23 (el romero echado);
;   suma uno al contador &HD9EE; dice el mensaje 254 <<PERFECTO.>>
;   0x97a8..0x9829  (129 bytes)
DATA_linea_4103:
	defb 029h,098h,007h,010h,04dh,025h,0efh,00fh,014h,03ah,08dh,00eh,05dh,000h,03ah,04dh	; 97a8  )...M%...:..].:M
	defb 031h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,017h,03ah,08dh,00eh,05dh,000h	; 97b8  1%.M%:M%...:..].
	defb 03ah,04fh,042h,025h,0efh,015h,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h	; 97c8  :OB%..:..b.:.VE%
	defb 0efh,019h,0f6h,04eh,031h,025h,0efh,015h,0f6h,041h,025h,0efh,012h,0f6h,04dh,031h	; 97d8  ...N1%...A%...M1
	defb 025h,0f6h,04dh,025h,0efh,011h,0dah,04fh,042h,025h,0efh,015h,03ah,052h,044h,025h	; 97e8  %.M%...OB%..:RD%
	defb 0efh,011h,03ah,08dh,00eh,04dh,000h,03ah,03ah,04dh,025h,0efh,00fh,017h,03ah,08dh	; 97f8  ..:..M.::M%...:.
	defb 00eh,05eh,000h,03ah,098h,00ch,0eeh,0d9h,02ch,0ffh,097h,028h,00ch,0eeh,0d9h,029h	; 9808  .^.:....,..(...)
	defb 0f1h,012h,03ah,041h,0efh,0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h	; 9818  ..:A...(..):..$.
	defb 000h	; 9828

; ----------------------------------------------------------------------
; DATOS linea_4104: 4104
;   M%=20:GOSUB93:M1%=M%:M%=24:GOSUB93:OB%=9:GOSUB98:IFVE%=8ANDN1%=9ANDA%=1ANDM1%ANDM%=0THENOB%=9:RD%=0:GOSUB77:OB%=11:RD%=41:GOSUB77:A=USR3(11):M%=24:GOSUB94:POKE&HD9EE,PEEK(&HD9EE)+1:A=USR2(254):GOTO36
;   ==> [La cueva] Si DEJAR y ACEITE y tienes o ves UNA BOTELLA DE ACEITE y la
;   marca 20 (el caldero desenterrado) y no la marca 24 (el aceite echado):
;   UNA BOTELLA DE ACEITE pasa a ninguna parte; UNA BOTELLA VACIA pasa a el
;   sitio 41; coge UNA BOTELLA VACIA; pone la marca 24 (el aceite echado);
;   suma uno al contador &HD9EE; dice el mensaje 254 <<PERFECTO.>>
;   0x9829..0x98c5  (156 bytes)
DATA_linea_4104:
	defb 0c5h,098h,008h,010h,04dh,025h,0efh,00fh,014h,03ah,08dh,00eh,05dh,000h,03ah,04dh	; 9829  ....M%...:..].:M
	defb 031h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,018h,03ah,08dh,00eh,05dh,000h	; 9839  1%.M%:M%...:..].
	defb 03ah,04fh,042h,025h,0efh,01ah,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h,025h	; 9849  :OB%..:..b.:.VE%
	defb 0efh,019h,0f6h,04eh,031h,025h,0efh,01ah,0f6h,041h,025h,0efh,012h,0f6h,04dh,031h	; 9859  ...N1%...A%...M1
	defb 025h,0f6h,04dh,025h,0efh,011h,0dah,04fh,042h,025h,0efh,01ah,03ah,052h,044h,025h	; 9869  %.M%...OB%..:RD%
	defb 0efh,011h,03ah,08dh,00eh,04dh,000h,03ah,04fh,042h,025h,0efh,00fh,00bh,03ah,052h	; 9879  ..:..M.:OB%...:R
	defb 044h,025h,0efh,00fh,029h,03ah,08dh,00eh,04dh,000h,03ah,041h,0efh,0ddh,014h,028h	; 9889  D%..):..M.:A...(
	defb 00fh,00bh,029h,03ah,04dh,025h,0efh,00fh,018h,03ah,08dh,00eh,05eh,000h,03ah,098h	; 9899  ..):M%...:..^.:.
	defb 00ch,0eeh,0d9h,02ch,0ffh,097h,028h,00ch,0eeh,0d9h,029h,0f1h,012h,03ah,041h,0efh	; 98a9  ...,..(...)..:A.
	defb 0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; 98b9  ..(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_4105: 4105
;   M%=20:GOSUB93:M1%=M%:M%=25:GOSUB93:OB%=12:GOSUB98:IFVE%=64ANDN1%=47ANDM1%ANDM%=0ANDA%=0THENA=USR2(71):GOTO36
;   ==> [La cueva] Si MEZCLAR y BALSAMO y la marca 20 (el caldero
;   desenterrado) y no la marca 25 (el balsamo hecho) y no tienes o ves UNA
;   RAMITA: dice el mensaje 71 <<NO PRETENDERAS HACERLO CON LOS DEDOS.>>
;   0x98c5..0x991d  (88 bytes)
DATA_linea_4105:
	defb 01dh,099h,009h,010h,04dh,025h,0efh,00fh,014h,03ah,08dh,00eh,05dh,000h,03ah,04dh	; 98c5  ....M%...:..].:M
	defb 031h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,019h,03ah,08dh,00eh,05dh,000h	; 98d5  1%.M%:M%...:..].
	defb 03ah,04fh,042h,025h,0efh,00fh,00ch,03ah,08dh,00eh,062h,000h,03ah,08bh,056h,045h	; 98e5  :OB%...:..b.:.VE
	defb 025h,0efh,00fh,040h,0f6h,04eh,031h,025h,0efh,00fh,02fh,0f6h,04dh,031h,025h,0f6h	; 98f5  %..@.N1%../.M1%.
	defb 04dh,025h,0efh,011h,0f6h,041h,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh	; 9905  M%...A%...A...(.
	defb 047h,029h,03ah,089h,00eh,024h,000h,000h	; 9915  G):..$..

; ----------------------------------------------------------------------
; DATOS linea_4106: 4106
;   M2%=M%:M%=28:GOSUB93:OB%=12:GOSUB98:IFVE%=64ANDN1%=47ANDM1%ANDM2%=0ANDM%ANDA%=1THENM%=25:GOSUB94:A=USR2(72):GOTO36
;   ==> [La cueva] Si MEZCLAR y BALSAMO y la marca 20 (el caldero
;   desenterrado) y no la marca 25 (el balsamo hecho) y la marca 28 (los
;   cuatro ingredientes) y tienes o ves UNA RAMITA: pone la marca 25 (el
;   balsamo hecho); dice el mensaje 72 <<CHUP CHUP CHUP....>>
;   0x991d..0x9979  (92 bytes)
DATA_linea_4106:
	defb 079h,099h,00ah,010h,04dh,032h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,01ch	; 991d  y...M2%.M%:M%...
	defb 03ah,08dh,00eh,05dh,000h,03ah,04fh,042h,025h,0efh,00fh,00ch,03ah,08dh,00eh,062h	; 992d  :..].:OB%...:..b
	defb 000h,03ah,08bh,056h,045h,025h,0efh,00fh,040h,0f6h,04eh,031h,025h,0efh,00fh,02fh	; 993d  .:.VE%..@.N1%../
	defb 0f6h,04dh,031h,025h,0f6h,04dh,032h,025h,0efh,011h,0f6h,04dh,025h,0f6h,041h,025h	; 994d  .M1%.M2%...M%.A%
	defb 0efh,012h,0dah,04dh,025h,0efh,00fh,019h,03ah,08dh,00eh,05eh,000h,03ah,041h,0efh	; 995d  ...M%...:..^.:A.
	defb 0ddh,013h,028h,00fh,048h,029h,03ah,089h,00eh,024h,000h,000h	; 996d  ..(.H):..$..

; ----------------------------------------------------------------------
; DATOS linea_4107: 4107
;   M%=25:GOSUB93:M2%=M%:M%=26:GOSUB93:IFVE%=16ANDN1%=13ANDM1%>0ANDM%=0ANDM2%THENA=USR2(78):GOTO36
;   ==> [La cueva] Si EXAMINAR y CALDERO y la marca 20 (el caldero
;   desenterrado) y no la marca 26 (el balsamo bebido) y la marca 25 (el
;   balsamo hecho): dice el mensaje 78 <<EL BALSAMO ESTA AQUI DENTRO.>>
;   0x9979..0x99c6  (77 bytes)
DATA_linea_4107:
	defb 0c6h,099h,00bh,010h,04dh,025h,0efh,00fh,019h,03ah,08dh,00eh,05dh,000h,03ah,04dh	; 9979  ....M%...:..].:M
	defb 032h,025h,0efh,04dh,025h,03ah,04dh,025h,0efh,00fh,01ah,03ah,08dh,00eh,05dh,000h	; 9989  2%.M%:M%...:..].
	defb 03ah,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,00fh,00dh,0f6h	; 9999  :.VE%....N1%....
	defb 04dh,031h,025h,0eeh,011h,0f6h,04dh,025h,0efh,011h,0f6h,04dh,032h,025h,0dah,041h	; 99a9  M1%...M%...M2%.A
	defb 0efh,0ddh,013h,028h,00fh,04eh,029h,03ah,089h,00eh,024h,000h,000h	; 99b9  ...(.N):..$..

; ----------------------------------------------------------------------
; DATOS linea_4108: 4108
;   IFVE%=16ANDN1%=13ANDM1%>0ANDM2%>0ANDM%THENA=USR2(79):GOTO36  ==> [La
;   cueva] Si EXAMINAR y CALDERO y la marca 20 (el caldero desenterrado) y la
;   marca 25 (el balsamo hecho) y la marca 26 (el balsamo bebido): dice el
;   mensaje 79 <<NO HAY NADA.>>
;   0x99c6..0x99f6  (48 bytes)
DATA_linea_4108:
	defb 0f6h,099h,00ch,010h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 99c6  .....VE%....N1%.
	defb 00fh,00dh,0f6h,04dh,031h,025h,0eeh,011h,0f6h,04dh,032h,025h,0eeh,011h,0f6h,04dh	; 99d6  ...M1%...M2%...M
	defb 025h,0dah,041h,0efh,0ddh,013h,028h,00fh,04fh,029h,03ah,089h,00eh,024h,000h,000h	; 99e6  %.A...(.O):..$..

; ----------------------------------------------------------------------
; DATOS linea_4109: 4109 IFVE%=16ANDN1%=13ANDM1%ANDM2%=0THENA=USR2(80):GOTO36
;   ==> [La cueva] Si EXAMINAR y CALDERO y la marca 20 (el caldero
;   desenterrado) y no la marca 25 (el balsamo hecho): dice el mensaje 80 <<ES
;   DE HIERRO Y ESTA OXIDADO.>>
;   0x99f6..0x9a21  (43 bytes)
DATA_linea_4109:
	defb 021h,09ah,00dh,010h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; 99f6  !....VE%....N1%.
	defb 00fh,00dh,0f6h,04dh,031h,025h,0f6h,04dh,032h,025h,0efh,011h,0dah,041h,0efh,0ddh	; 9a06  ...M1%.M2%...A..
	defb 013h,028h,00fh,050h,029h,03ah,089h,00eh,024h,000h,000h	; 9a16  .(.P):..$..

; ----------------------------------------------------------------------
; DATOS linea_4110: 4110
;   IFVE%=26ANDN1%=47ANDM1%ANDM2%>0ANDM%=0THENA=USR2(76):M%=6:GOSUB94:M%=26:GOSUB94:M%=27:GOSUB94:GOTO36
;   ==> [La cueva] Si BEBER y BALSAMO y la marca 20 (el caldero desenterrado)
;   y la marca 25 (el balsamo hecho) y no la marca 26 (el balsamo bebido):
;   dice el mensaje 76 <<ARGHH...MALISIMO PERO EFECTIVO.>>; pone la marca 6
;   (balsamo bebido: Dulcinea espera); pone la marca 26 (el balsamo bebido);
;   pone la marca 27 (sin heridas)
;   0x9a21..0x9a71  (80 bytes)
DATA_linea_4110:
	defb 071h,09ah,00eh,010h,08bh,056h,045h,025h,0efh,00fh,01ah,0f6h,04eh,031h,025h,0efh	; 9a21  q....VE%....N1%.
	defb 00fh,02fh,0f6h,04dh,031h,025h,0f6h,04dh,032h,025h,0eeh,011h,0f6h,04dh,025h,0efh	; 9a31  ./.M1%.M2%...M%.
	defb 011h,0dah,041h,0efh,0ddh,013h,028h,00fh,04ch,029h,03ah,04dh,025h,0efh,017h,03ah	; 9a41  ..A...(.L):M%..:
	defb 08dh,00eh,05eh,000h,03ah,04dh,025h,0efh,00fh,01ah,03ah,08dh,00eh,05eh,000h,03ah	; 9a51  ..^.:M%...:..^.:
	defb 04dh,025h,0efh,00fh,01bh,03ah,08dh,00eh,05eh,000h,03ah,089h,00eh,024h,000h,000h	; 9a61  M%...:..^.:..$..

; ----------------------------------------------------------------------
; DATOS linea_4111: 4111
;   M%=26:GOSUB93:IFVE%=26ANDN1%=47ANDM1%ANDM%>0THENA=USR2(77):GOTO36  ==> [La
;   cueva] Si BEBER y BALSAMO y la marca 20 (el caldero desenterrado) y la
;   marca 26 (el balsamo bebido): dice el mensaje 77 <<YA NO QUEDA BALSAMO TE
;   LO HAS BEBIDO ANTES.>>
;   0x9a71..0x9aa6  (53 bytes)
DATA_linea_4111:
	defb 0a6h,09ah,00fh,010h,04dh,025h,0efh,00fh,01ah,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9a71  ....M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,01ah,0f6h,04eh,031h,025h,0efh,00fh,02fh,0f6h,04dh,031h	; 9a81  VE%....N1%../.M1
	defb 025h,0f6h,04dh,025h,0eeh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,04dh,029h,03ah	; 9a91  %.M%...A...(.M):
	defb 089h,00eh,024h,000h,000h	; 9aa1

; ----------------------------------------------------------------------
; DATOS linea_4112: 4112 IFVE%=3THENHA%=42:GOTO80  ==> [La cueva] Si ESTE: va
;   al sitio 42
;   0x9aa6..0x9abd  (23 bytes)
DATA_linea_4112:
	defb 0bdh,09ah,010h,010h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 9aa6  .....VE%...HA%..
	defb 02ah,03ah,089h,00eh,050h,000h,000h	; 9ab6

; ----------------------------------------------------------------------
; DATOS linea_4113: 4113 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9abd..0x9ac6  (9 bytes)
DATA_linea_4113:
	defb 0c6h,09ah,011h,010h,089h,00eh,027h,000h,000h	; 9abd  ......'..

; ----------------------------------------------------------------------
; DATOS linea_4200: 4200
;   M%=10:GOSUB93:IFVE%=4ANDM%=0THENA=USR2(33):GOSUB96:GOTO92  ==> [El leon]
;   Si OESTE y no la marca 10 (el leon amansado): dice el mensaje 33 <<EL LEON
;   TE IMPIDE EL PASO; SE ENFADA Y TE MUERDE. ESTAS MUERTO.>>; espera; se
;   acaba la partida
;   0x9ac6..0x9af4  (46 bytes)
DATA_linea_4200:
	defb 0f4h,09ah,068h,010h,04dh,025h,0efh,00fh,00ah,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9ac6  ..h.M%...:..].:.
	defb 056h,045h,025h,0efh,015h,0f6h,04dh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h	; 9ad6  VE%...M%...A...(
	defb 00fh,021h,029h,03ah,08dh,00eh,060h,000h,03ah,089h,00eh,05ch,000h,000h	; 9ae6  .!):..`.:..\..

; ----------------------------------------------------------------------
; DATOS linea_4201: 4201 IFVE%=4ANDM%THENHA%=41:GOTO80  ==> [El leon] Si OESTE
;   y la marca 10 (el leon amansado): va al sitio 41
;   0x9af4..0x9b0e  (26 bytes)
DATA_linea_4201:
	defb 00eh,09bh,069h,010h,08bh,056h,045h,025h,0efh,015h,0f6h,04dh,025h,0dah,048h,041h	; 9af4  ..i..VE%...M%.HA
	defb 025h,0efh,00fh,029h,03ah,089h,00eh,050h,000h,000h	; 9b04  %..):..P..

; ----------------------------------------------------------------------
; DATOS linea_4202: 4202
;   OB%=7:GOSUB98:IFVE%=23ANDN1%=46ANDA%THENA=USR2(34):GOTO36  ==> [El leon]
;   Si LUCHAR y LEON y tienes o ves UNA ESPADA: dice el mensaje 34
;   <<SIMPLEMENTE LE ACARICIAS CON LA PUNTA DE LA ESPADA.>>
;   0x9b0e..0x9b3d  (47 bytes)
DATA_linea_4202:
	defb 03dh,09bh,06ah,010h,04fh,042h,025h,0efh,018h,03ah,08dh,00eh,062h,000h,03ah,08bh	; 9b0e  =.j.OB%..:..b.:.
	defb 056h,045h,025h,0efh,00fh,017h,0f6h,04eh,031h,025h,0efh,00fh,02eh,0f6h,041h,025h	; 9b1e  VE%....N1%....A%
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,022h,029h,03ah,089h,00eh,024h,000h,000h	; 9b2e  .A...(."):..$..

; ----------------------------------------------------------------------
; DATOS linea_4203: 4203 IFVE%=63ANDM%=0THENM%=10:GOSUB94:A=USR2(35):GOTO36
;   ==> [El leon] Si CANTAR y no la marca 10 (el leon amansado): pone la marca
;   10 (el leon amansado); dice el mensaje 35 <<NUNCA FALLA. LA MUSICA AMANSA
;   A LAS FIERAS.>>
;   0x9b3d..0x9b67  (42 bytes)
DATA_linea_4203:
	defb 067h,09bh,06bh,010h,08bh,056h,045h,025h,0efh,00fh,03fh,0f6h,04dh,025h,0efh,011h	; 9b3d  g.k..VE%..?.M%..
	defb 0dah,04dh,025h,0efh,00fh,00ah,03ah,08dh,00eh,05eh,000h,03ah,041h,0efh,0ddh,013h	; 9b4d  .M%...:..^.:A...
	defb 028h,00fh,023h,029h,03ah,089h,00eh,024h,000h,000h	; 9b5d  (.#):..$..

; ----------------------------------------------------------------------
; DATOS linea_4204: 4204
;   M%=10:GOSUB93:IFVE%=63ANDM%THENA=USR2(46):GOSUB96:GOTO92  ==> [El leon] Si
;   CANTAR y la marca 10 (el leon amansado): dice el mensaje 46 <<NO TE PARECE
;   UNA MANERA MUY GRACIOSA DE PROVOCAR A UN LEON.>>; espera; se acaba la
;   partida
;   0x9b67..0x9b94  (45 bytes)
DATA_linea_4204:
	defb 094h,09bh,06ch,010h,04dh,025h,0efh,00fh,00ah,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9b67  ..l.M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,03fh,0f6h,04dh,025h,0dah,041h,0efh,0ddh,013h,028h,00fh	; 9b77  VE%..?.M%.A...(.
	defb 02eh,029h,03ah,08dh,00eh,060h,000h,03ah,089h,00eh,05ch,000h,000h	; 9b87  .):..`.:..\..

; ----------------------------------------------------------------------
; DATOS linea_4205: 4205 IFVE%=2THENHA%=44:GOTO80  ==> [El leon] Si SUR: va al
;   sitio 44
;   0x9b94..0x9bab  (23 bytes)
DATA_linea_4205:
	defb 0abh,09bh,06dh,010h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9b94  ..m..VE%...HA%..
	defb 02ch,03ah,089h,00eh,050h,000h,000h	; 9ba4

; ----------------------------------------------------------------------
; DATOS linea_4206: 4206 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9bab..0x9bb4  (9 bytes)
DATA_linea_4206:
	defb 0b4h,09bh,06eh,010h,089h,00eh,027h,000h,000h	; 9bab  ..n...'..

; ----------------------------------------------------------------------
; DATOS linea_4300: 4300 IFVE%=2THENHA%=45:GOTO80  ==> [La cima] Si SUR: va al
;   sitio 45
;   0x9bb4..0x9bcb  (23 bytes)
DATA_linea_4300:
	defb 0cbh,09bh,0cch,010h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9bb4  .....VE%...HA%..
	defb 02dh,03ah,089h,00eh,050h,000h,000h	; 9bc4

; ----------------------------------------------------------------------
; DATOS linea_4301: 4301 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9bcb..0x9bd4  (9 bytes)
DATA_linea_4301:
	defb 0d4h,09bh,0cdh,010h,089h,00eh,027h,000h,000h	; 9bcb  ......'..

; ----------------------------------------------------------------------
; DATOS linea_4400: 4400 IFVE%=1THENHA%=42:GOTO80  ==> [Las piedras] Si NORTE:
;   va al sitio 42
;   0x9bd4..0x9beb  (23 bytes)
DATA_linea_4400:
	defb 0ebh,09bh,030h,011h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9bd4  ..0..VE%...HA%..
	defb 02ah,03ah,089h,00eh,050h,000h,000h	; 9be4

; ----------------------------------------------------------------------
; DATOS linea_4401: 4401 IFVE%=3THENHA%=45:GOTO80  ==> [Las piedras] Si ESTE:
;   va al sitio 45
;   0x9beb..0x9c02  (23 bytes)
DATA_linea_4401:
	defb 002h,09ch,031h,011h,08bh,056h,045h,025h,0efh,014h,0dah,048h,041h,025h,0efh,00fh	; 9beb  ..1..VE%...HA%..
	defb 02dh,03ah,089h,00eh,050h,000h,000h	; 9bfb

; ----------------------------------------------------------------------
; DATOS linea_4402: 4402 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9c02..0x9c0b  (9 bytes)
DATA_linea_4402:
	defb 00bh,09ch,032h,011h,089h,00eh,027h,000h,000h	; 9c02  ..2...'..

; ----------------------------------------------------------------------
; DATOS linea_4500: 4500 IFVE%=1THENHA%=43:GOTO80  ==> [El sendero] Si NORTE:
;   va al sitio 43
;   0x9c0b..0x9c22  (23 bytes)
DATA_linea_4500:
	defb 022h,09ch,094h,011h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9c0b  "....VE%...HA%..
	defb 02bh,03ah,089h,00eh,050h,000h,000h	; 9c1b

; ----------------------------------------------------------------------
; DATOS linea_4501: 4501 IFVE%=2THENHA%=46:GOTO80  ==> [El sendero] Si SUR: va
;   al sitio 46
;   0x9c22..0x9c39  (23 bytes)
DATA_linea_4501:
	defb 039h,09ch,095h,011h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9c22  9....VE%...HA%..
	defb 02eh,03ah,089h,00eh,050h,000h,000h	; 9c32

; ----------------------------------------------------------------------
; DATOS linea_4502: 4502 IFVE%=4THENHA%=44:GOTO80  ==> [El sendero] Si OESTE:
;   va al sitio 44
;   0x9c39..0x9c50  (23 bytes)
DATA_linea_4502:
	defb 050h,09ch,096h,011h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9c39  P....VE%...HA%..
	defb 02ch,03ah,089h,00eh,050h,000h,000h	; 9c49

; ----------------------------------------------------------------------
; DATOS linea_4503: 4503 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9c50..0x9c59  (9 bytes)
DATA_linea_4503:
	defb 059h,09ch,097h,011h,089h,00eh,027h,000h,000h	; 9c50  Y.....'..

; ----------------------------------------------------------------------
; DATOS linea_4600: 4600 IFVE%=1THENHA%=45:GOTO80  ==> [La colina] Si NORTE:
;   va al sitio 45
;   0x9c59..0x9c70  (23 bytes)
DATA_linea_4600:
	defb 070h,09ch,0f8h,011h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9c59  p....VE%...HA%..
	defb 02dh,03ah,089h,00eh,050h,000h,000h	; 9c69

; ----------------------------------------------------------------------
; DATOS linea_4601: 4601 IFVE%=2THENHA%=47:GOTO80  ==> [La colina] Si SUR: va
;   al sitio 47
;   0x9c70..0x9c87  (23 bytes)
DATA_linea_4601:
	defb 087h,09ch,0f9h,011h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9c70  .....VE%...HA%..
	defb 02fh,03ah,089h,00eh,050h,000h,000h	; 9c80

; ----------------------------------------------------------------------
; DATOS linea_4602: 4602 IFVE%=4THENHA%=23:GOTO80  ==> [La colina] Si OESTE:
;   va al sitio 23
;   0x9c87..0x9c9e  (23 bytes)
DATA_linea_4602:
	defb 09eh,09ch,0fah,011h,08bh,056h,045h,025h,0efh,015h,0dah,048h,041h,025h,0efh,00fh	; 9c87  .....VE%...HA%..
	defb 017h,03ah,089h,00eh,050h,000h,000h	; 9c97

; ----------------------------------------------------------------------
; DATOS linea_4603: 4603 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9c9e..0x9ca7  (9 bytes)
DATA_linea_4603:
	defb 0a7h,09ch,0fbh,011h,089h,00eh,027h,000h,000h	; 9c9e  ......'..

; ----------------------------------------------------------------------
; DATOS linea_4700: 4700 IFVE%=1THENHA%=46:GOTO80  ==> [Pie de las colinas] Si
;   NORTE: va al sitio 46
;   0x9ca7..0x9cbe  (23 bytes)
DATA_linea_4700:
	defb 0beh,09ch,05ch,012h,08bh,056h,045h,025h,0efh,012h,0dah,048h,041h,025h,0efh,00fh	; 9ca7  ..\..VE%...HA%..
	defb 02eh,03ah,089h,00eh,050h,000h,000h	; 9cb7

; ----------------------------------------------------------------------
; DATOS linea_4701: 4701 IFVE%=2THENHA%=29:GOTO80  ==> [Pie de las colinas] Si
;   SUR: va al sitio 29
;   0x9cbe..0x9cd5  (23 bytes)
DATA_linea_4701:
	defb 0d5h,09ch,05dh,012h,08bh,056h,045h,025h,0efh,013h,0dah,048h,041h,025h,0efh,00fh	; 9cbe  ..]..VE%...HA%..
	defb 01dh,03ah,089h,00eh,050h,000h,000h	; 9cce

; ----------------------------------------------------------------------
; DATOS linea_4702: 4702 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9cd5..0x9cde  (9 bytes)
DATA_linea_4702:
	defb 0deh,09ch,05eh,012h,089h,00eh,027h,000h,000h	; 9cd5  ..^...'..

; ----------------------------------------------------------------------
; DATOS linea_5000: 5000
;   RO%=PEEK(&HDF54):M%=62:GOSUB93:IFRO%=2ANDM%=0THENM%=62:GOSUB94:M%=27:GOSUB95:A$="TROPIEZAS
;   CON UNA PIEDRA QUE TE LASTIMA LA PIERNA.POCO A POCO TE
;   REINCORPORAS."+CHR$(13):A$=USR1(A$):GOTO36  ==> Si sitio = 2 y no la marca
;   62 (ya has tropezado): RO%=PEEK(&HDF54); pone la marca 62 (ya has
;   tropezado); quita la marca 27 (sin heridas); A$="TROPIEZAS CON UNA PIEDRA
;   QUE TE LASTIMA LA PIERNA.POCO A POCO TE REINCORPORAS."+CHR$(13);
;   A$=USR1(A$)
;   0x9cde..0x9d85  (167 bytes)
DATA_linea_5000:
	defb 085h,09dh,088h,013h,052h,04fh,025h,0efh,0ffh,097h,028h,00ch,054h,0dfh,029h,03ah	; 9cde  ....RO%...(.T.):
	defb 04dh,025h,0efh,00fh,03eh,03ah,08dh,00eh,05dh,000h,03ah,08bh,052h,04fh,025h,0efh	; 9cee  M%..>:..].:.RO%.
	defb 013h,0f6h,04dh,025h,0efh,011h,0dah,04dh,025h,0efh,00fh,03eh,03ah,08dh,00eh,05eh	; 9cfe  ..M%...M%..>:..^
	defb 000h,03ah,04dh,025h,0efh,00fh,01bh,03ah,08dh,00eh,05fh,000h,03ah,041h,024h,0efh	; 9d0e  .:M%...:.._.:A$.
	defb 022h,054h,052h,04fh,050h,049h,045h,05ah,041h,053h,020h,043h,04fh,04eh,020h,055h	; 9d1e  "TROPIEZAS CON U
	defb 04eh,041h,020h,050h,049h,045h,044h,052h,041h,020h,051h,055h,045h,020h,054h,045h	; 9d2e  NA PIEDRA QUE TE
	defb 020h,04ch,041h,053h,054h,049h,04dh,041h,020h,04ch,041h,020h,050h,049h,045h,052h	; 9d3e   LASTIMA LA PIER
	defb 04eh,041h,02eh,050h,04fh,043h,04fh,020h,041h,020h,050h,04fh,043h,04fh,020h,054h	; 9d4e  NA.POCO A POCO T
	defb 045h,020h,052h,045h,049h,04eh,043h,04fh,052h,050h,04fh,052h,041h,053h,02eh,022h	; 9d5e  E REINCORPORAS."
	defb 0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h,028h,041h,024h	; 9d6e  ...(..):A$...(A$
	defb 029h,03ah,089h,00eh,024h,000h,000h	; 9d7e

; ----------------------------------------------------------------------
; DATOS linea_5001: 5001
;   C5%=PEEK(&HD9EE):IFC5%=4THENM%=28:GOSUB94:C5%=C5%-1:POKE&HD9EE,C5%  ==> Si
;   ingredientes = 4: C5%=PEEK(&HD9EE); pone la marca 28 (los cuatro
;   ingredientes); C5%=C5%-1; POKE&HD9EE,C5%
;   0x9d85..0x9dba  (53 bytes)
DATA_linea_5001:
	defb 0bah,09dh,089h,013h,043h,035h,025h,0efh,0ffh,097h,028h,00ch,0eeh,0d9h,029h,03ah	; 9d85  ....C5%...(...):
	defb 08bh,043h,035h,025h,0efh,015h,0dah,04dh,025h,0efh,00fh,01ch,03ah,08dh,00eh,05eh	; 9d95  .C5%...M%...:..^
	defb 000h,03ah,043h,035h,025h,0efh,043h,035h,025h,0f2h,012h,03ah,098h,00ch,0eeh,0d9h	; 9da5  .:C5%.C5%..:....
	defb 02ch,043h,035h,025h,000h	; 9db5

; ----------------------------------------------------------------------
; DATOS linea_5002: 5002 M%=27:GOSUB93:IFM%=0THENPOKE&HD9ED,PEEK(&HD9ED)+1
;   ==> Si no la marca 27 (sin heridas): suma uno al contador &HD9ED
;   0x9dba..0x9dde  (36 bytes)
DATA_linea_5002:
	defb 0deh,09dh,08ah,013h,04dh,025h,0efh,00fh,01bh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9dba  ....M%...:..].:.
	defb 04dh,025h,0efh,011h,0dah,098h,00ch,0edh,0d9h,02ch,0ffh,097h,028h,00ch,0edh,0d9h	; 9dca  M%.......,..(...
	defb 029h,0f1h,012h,000h	; 9dda

; ----------------------------------------------------------------------
; DATOS linea_5003: 5003 IFPEEK(&HD9ED)=15THENA=USR2(160):GOTO36  ==> Si
;   contador &HD9ED = 15: dice el mensaje 160 <<TE RESIENTES DE LA CAIDA.>>
;   0x9dde..0x9dfc  (30 bytes)
DATA_linea_5003:
	defb 0fch,09dh,08bh,013h,08bh,0ffh,097h,028h,00ch,0edh,0d9h,029h,0efh,00fh,00fh,0dah	; 9dde  .......(...)....
	defb 041h,0efh,0ddh,013h,028h,00fh,0a0h,029h,03ah,089h,00eh,024h,000h,000h	; 9dee  A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_5004: 5004 IFPEEK(&HD9ED)=20THENA=USR2(161):GOTO92  ==> Si
;   contador &HD9ED = 20: dice el mensaje 161 <<EL DOLOR ES DEMASIADO INTENSO.
;   NO PUEDES MAS.>>; se acaba la partida
;   0x9dfc..0x9e1a  (30 bytes)
DATA_linea_5004:
	defb 01ah,09eh,08ch,013h,08bh,0ffh,097h,028h,00ch,0edh,0d9h,029h,0efh,00fh,014h,0dah	; 9dfc  .......(...)....
	defb 041h,0efh,0ddh,013h,028h,00fh,0a1h,029h,03ah,089h,00eh,05ch,000h,000h	; 9e0c  A...(..):..\..

; ----------------------------------------------------------------------
; DATOS linea_5005: 5005 IFPEEK(&HD9EC)=9THENA=USR2(161):GOTO92  ==> Si
;   contador &HD9EC = 9: dice el mensaje 161 <<EL DOLOR ES DEMASIADO INTENSO.
;   NO PUEDES MAS.>>; se acaba la partida
;   0x9e1a..0x9e37  (29 bytes)
DATA_linea_5005:
	defb 037h,09eh,08dh,013h,08bh,0ffh,097h,028h,00ch,0ech,0d9h,029h,0efh,01ah,0dah,041h	; 9e1a  7......(...)...A
	defb 0efh,0ddh,013h,028h,00fh,0a1h,029h,03ah,089h,00eh,05ch,000h,000h	; 9e2a  ...(..):..\..

; ----------------------------------------------------------------------
; DATOS linea_5006: 5006 POKE&HD9EB,PEEK(&HD9EB)+1
;   0x9e37..0x9e4a  (19 bytes)
DATA_linea_5006:
	defb 04ah,09eh,08eh,013h,098h,00ch,0ebh,0d9h,02ch,0ffh,097h,028h,00ch,0ebh,0d9h,029h	; 9e37  J.......,..(...)
	defb 0f1h,012h,000h	; 9e47

; ----------------------------------------------------------------------
; DATOS linea_5007: 5007 IFPEEK(&HD9EB)=50THENA=USR2(164):GOTO36  ==> Si
;   contador &HD9EB = 50: dice el mensaje 164 <<TUS TRIPAS HACEN RUIDO.>>
;   0x9e4a..0x9e68  (30 bytes)
DATA_linea_5007:
	defb 068h,09eh,08fh,013h,08bh,0ffh,097h,028h,00ch,0ebh,0d9h,029h,0efh,00fh,032h,0dah	; 9e4a  h......(...)..2.
	defb 041h,0efh,0ddh,013h,028h,00fh,0a4h,029h,03ah,089h,00eh,024h,000h,000h	; 9e5a  A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_5008: 5008 IFPEEK(&HD9EB)=60THENA=USR2(165):GOSUB96:GOTO92  ==>
;   Si contador &HD9EB = 60: dice el mensaje 165 <<NO AGUANTAS MAS SIN
;   COMER.>>; espera; se acaba la partida
;   0x9e68..0x9e8b  (35 bytes)
DATA_linea_5008:
	defb 08bh,09eh,090h,013h,08bh,0ffh,097h,028h,00ch,0ebh,0d9h,029h,0efh,00fh,03ch,0dah	; 9e68  .......(...)..<.
	defb 041h,0efh,0ddh,013h,028h,00fh,0a5h,029h,03ah,08dh,00eh,060h,000h,03ah,089h,00eh	; 9e78  A...(..):..`.:..
	defb 05ch,000h,000h	; 9e88

; ----------------------------------------------------------------------
; DATOS linea_5009: 5009 GOTO37
;   0x9e8b..0x9e94  (9 bytes)
DATA_linea_5009:
	defb 094h,09eh,091h,013h,089h,00eh,025h,000h,000h	; 9e8b  ......%..

; ----------------------------------------------------------------------
; DATOS linea_6000: 6000
;   IFVE%=1ORVE%=2ORVE%=3ORVE%=4ORVE%=5THENA=USR2(235):GOSUB96:GOTO92  ==> [La
;   copa del naranjo] Si NORTE o SUR o ESTE o OESTE o ARRIBA: dice el mensaje
;   235 <<DAS UN PASO EN FALSO Y TE CAES.>>; espera; se acaba la partida
;   0x9e94..0x9eca  (54 bytes)
DATA_linea_6000:
	defb 0cah,09eh,070h,017h,08bh,056h,045h,025h,0efh,012h,0f7h,056h,045h,025h,0efh,013h	; 9e94  ..p..VE%...VE%..
	defb 0f7h,056h,045h,025h,0efh,014h,0f7h,056h,045h,025h,0efh,015h,0f7h,056h,045h,025h	; 9ea4  .VE%...VE%...VE%
	defb 0efh,016h,0dah,041h,0efh,0ddh,013h,028h,00fh,0ebh,029h,03ah,08dh,00eh,060h,000h	; 9eb4  ...A...(..):..`.
	defb 03ah,089h,00eh,05ch,000h,000h	; 9ec4

; ----------------------------------------------------------------------
; DATOS linea_6001: 6001 IFVE%=6THENHA%=29:GOTO80  ==> [La copa del naranjo]
;   Si BAJAR: va al sitio 29
;   0x9eca..0x9ee1  (23 bytes)
DATA_linea_6001:
	defb 0e1h,09eh,071h,017h,08bh,056h,045h,025h,0efh,017h,0dah,048h,041h,025h,0efh,00fh	; 9eca  ..q..VE%...HA%..
	defb 01dh,03ah,089h,00eh,050h,000h,000h	; 9eda

; ----------------------------------------------------------------------
; DATOS linea_6002: 6002 GOTO39  ==> Nada de este sitio vale: a las ordenes de
;   todas partes
;   0x9ee1..0x9eea  (9 bytes)
DATA_linea_6002:
	defb 0eah,09eh,072h,017h,089h,00eh,027h,000h,000h	; 9ee1  ..r...'..

; ----------------------------------------------------------------------
; DATOS linea_6500: 6500 IFVE%=9THENA=USR0(&H753F):GOTO36  ==> Si MIRAR:
;   A=USR0(&H753F)
;   0x9eea..0x9f04  (26 bytes)
DATA_linea_6500:
	defb 004h,09fh,064h,019h,08bh,056h,045h,025h,0efh,01ah,0dah,041h,0efh,0ddh,011h,028h	; 9eea  ..d..VE%...A...(
	defb 00ch,03fh,075h,029h,03ah,089h,00eh,024h,000h,000h	; 9efa  .?u):..$..

; ----------------------------------------------------------------------
; DATOS linea_6501: 6501 IFVE%=10THENA=USR0(&H75B9):GOTO36  ==> Si INVENTARIO:
;   A=USR0(&H75B9)
;   0x9f04..0x9f1f  (27 bytes)
DATA_linea_6501:
	defb 01fh,09fh,065h,019h,08bh,056h,045h,025h,0efh,00fh,00ah,0dah,041h,0efh,0ddh,011h	; 9f04  ..e..VE%....A...
	defb 028h,00ch,0b9h,075h,029h,03ah,089h,00eh,024h,000h,000h	; 9f14  (..u):..$..

; ----------------------------------------------------------------------
; DATOS linea_6502: 6502 IFVE%=11THENGOTO92  ==> Si ACABAR: se acaba la
;   partida
;   0x9f1f..0x9f30  (17 bytes)
DATA_linea_6502:
	defb 030h,09fh,066h,019h,08bh,056h,045h,025h,0efh,00fh,00bh,0dah,089h,00eh,05ch,000h	; 9f1f  0.f..VE%......\.
	defb 000h	; 9f2f

; ----------------------------------------------------------------------
; DATOS linea_6503: 6503
;   M%=60:GOSUB93:IFVE%=12ANDM%THENM%=60:GOSUB95:A=USR2(254):GOSUB7000:GOTO36
;   ==> Si MODO y la marca 60 (sin dibujos (MODO)): quita la marca 60 (sin
;   dibujos (MODO)); dice el mensaje 254 <<PERFECTO.>>; GOSUB7000
;   0x9f30..0x9f68  (56 bytes)
DATA_linea_6503:
	defb 068h,09fh,067h,019h,04dh,025h,0efh,00fh,03ch,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9f30  h.g.M%..<:..].:.
	defb 056h,045h,025h,0efh,00fh,00ch,0f6h,04dh,025h,0dah,04dh,025h,0efh,00fh,03ch,03ah	; 9f40  VE%....M%.M%..<:
	defb 08dh,00eh,05fh,000h,03ah,041h,0efh,0ddh,013h,028h,00fh,0feh,029h,03ah,08dh,00eh	; 9f50  .._.:A...(..):..
	defb 058h,01bh,03ah,089h,00eh,024h,000h,000h	; 9f60  X.:..$..

; ----------------------------------------------------------------------
; DATOS linea_6504: 6504
;   M%=60:GOSUB93:IFVE%=12ANDM%=0THENM%=60:GOSUB94:A=USR0(&HDFCD):A=USR2(254):GOSUB7000:GOTO36
;   ==> Si MODO y no la marca 60 (sin dibujos (MODO)): pone la marca 60 (sin
;   dibujos (MODO)); A=USR0(&HDFCD); dice el mensaje 254 <<PERFECTO.>>;
;   GOSUB7000
;   0x9f68..0x9fac  (68 bytes)
DATA_linea_6504:
	defb 0ach,09fh,068h,019h,04dh,025h,0efh,00fh,03ch,03ah,08dh,00eh,05dh,000h,03ah,08bh	; 9f68  ..h.M%..<:..].:.
	defb 056h,045h,025h,0efh,00fh,00ch,0f6h,04dh,025h,0efh,011h,0dah,04dh,025h,0efh,00fh	; 9f78  VE%....M%...M%..
	defb 03ch,03ah,08dh,00eh,05eh,000h,03ah,041h,0efh,0ddh,011h,028h,00ch,0cdh,0dfh,029h	; 9f88  <:..^.:A...(...)
	defb 03ah,041h,0efh,0ddh,013h,028h,00fh,0feh,029h,03ah,08dh,00eh,058h,01bh,03ah,089h	; 9f98  :A...(..):..X.:.
	defb 00eh,024h,000h,000h	; 9fa8

; ----------------------------------------------------------------------
; DATOS linea_6505: 6505 IFVE%=14THENGOSUB70:GOSUB75:A=USR0(&H753F):GOTO36
;   ==> Si GRABAR: GOSUB70; GOSUB75; A=USR0(&H753F)
;   0x9fac..0x9fd1  (37 bytes)
DATA_linea_6505:
	defb 0d1h,09fh,069h,019h,08bh,056h,045h,025h,0efh,00fh,00eh,0dah,08dh,00eh,046h,000h	; 9fac  ..i..VE%......F.
	defb 03ah,08dh,00eh,04bh,000h,03ah,041h,0efh,0ddh,011h,028h,00ch,03fh,075h,029h,03ah	; 9fbc  :..K.:A...(.?u):
	defb 089h,00eh,024h,000h,000h	; 9fcc

; ----------------------------------------------------------------------
; DATOS linea_6506: 6506 IFVE%=15THENGOSUB70:GOSUB76:GOTO33  ==> Si CARGAR:
;   GOSUB70; GOSUB76; GOTO33
;   0x9fd1..0x9fec  (27 bytes)
DATA_linea_6506:
	defb 0ech,09fh,06ah,019h,08bh,056h,045h,025h,0efh,00fh,00fh,0dah,08dh,00eh,046h,000h	; 9fd1  ..j..VE%......F.
	defb 03ah,08dh,00eh,04ch,000h,03ah,089h,00eh,021h,000h,000h	; 9fe1  :..L.:..!..

; ----------------------------------------------------------------------
; DATOS linea_6507: 6507 IFVE%=7ANDN1%=9ANDAD%=6THENA=USR3(6):GOTO36  ==> Si
;   COGER y ACEITE y la ultima palabra es VINO: coge UNA BOTELLA DE VINO
;   0x9fec..0xa010  (36 bytes)
DATA_linea_6507:
	defb 010h,0a0h,06bh,019h,08bh,056h,045h,025h,0efh,018h,0f6h,04eh,031h,025h,0efh,01ah	; 9fec  ..k..VE%...N1%..
	defb 0f6h,041h,044h,025h,0efh,017h,0dah,041h,0efh,0ddh,014h,028h,017h,029h,03ah,089h	; 9ffc  .AD%...A...(.):.
	defb 00eh,024h,000h,000h	; a00c

; ----------------------------------------------------------------------
; DATOS linea_6508: 6508 IFN1%<20ANDN1%>0ANDVE%=7THENA=USR3(N1%):GOTO36  ==>
;   Si nombre < 20 y nombre > 0 y COGER: A=USR3(N1%)
;   0xa010..0xa037  (39 bytes)
DATA_linea_6508:
	defb 037h,0a0h,06ch,019h,08bh,04eh,031h,025h,0f0h,00fh,014h,0f6h,04eh,031h,025h,0eeh	; a010  7.l..N1%....N1%.
	defb 011h,0f6h,056h,045h,025h,0efh,018h,0dah,041h,0efh,0ddh,014h,028h,04eh,031h,025h	; a020  ..VE%...A...(N1%
	defb 029h,03ah,089h,00eh,024h,000h,000h	; a030

; ----------------------------------------------------------------------
; DATOS linea_6509: 6509 IFVE%=8ANDN1%=9ANDAD%=6THENA=USR4(6):GOTO36  ==> Si
;   DEJAR y ACEITE y la ultima palabra es VINO: deja UNA BOTELLA DE VINO
;   0xa037..0xa05b  (36 bytes)
DATA_linea_6509:
	defb 05bh,0a0h,06dh,019h,08bh,056h,045h,025h,0efh,019h,0f6h,04eh,031h,025h,0efh,01ah	; a037  [.m..VE%...N1%..
	defb 0f6h,041h,044h,025h,0efh,017h,0dah,041h,0efh,0ddh,015h,028h,017h,029h,03ah,089h	; a047  .AD%...A...(.):.
	defb 00eh,024h,000h,000h	; a057

; ----------------------------------------------------------------------
; DATOS linea_6510: 6510
;   M%=12:GOSUB93:IFVE%=8ANDN1%=1ANDM%THENM%=12:GOSUB95:A=USR4(1):A=USR2(254):GOTO36
;   ==> Si DEJAR y BACIA y la marca 12 (la bacia puesta): quita la marca 12
;   (la bacia puesta); deja UNA BACIA; dice el mensaje 254 <<PERFECTO.>>
;   0xa05b..0xa09b  (64 bytes)
DATA_linea_6510:
	defb 09bh,0a0h,06eh,019h,04dh,025h,0efh,00fh,00ch,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a05b  ..n.M%...:..].:.
	defb 056h,045h,025h,0efh,019h,0f6h,04eh,031h,025h,0efh,012h,0f6h,04dh,025h,0dah,04dh	; a06b  VE%...N1%...M%.M
	defb 025h,0efh,00fh,00ch,03ah,08dh,00eh,05fh,000h,03ah,041h,0efh,0ddh,015h,028h,012h	; a07b  %...:.._.:A...(.
	defb 029h,03ah,041h,0efh,0ddh,013h,028h,00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; a08b  ):A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6511: 6511 IFN1%<20ANDN1%>0ANDVE%=8THENA=USR4(N1%):GOTO36  ==>
;   Si nombre < 20 y nombre > 0 y DEJAR: A=USR4(N1%)
;   0xa09b..0xa0c2  (39 bytes)
DATA_linea_6511:
	defb 0c2h,0a0h,06fh,019h,08bh,04eh,031h,025h,0f0h,00fh,014h,0f6h,04eh,031h,025h,0eeh	; a09b  ..o..N1%....N1%.
	defb 011h,0f6h,056h,045h,025h,0efh,019h,0dah,041h,0efh,0ddh,015h,028h,04eh,031h,025h	; a0ab  ..VE%...A...(N1%
	defb 029h,03ah,089h,00eh,024h,000h,000h	; a0bb

; ----------------------------------------------------------------------
; DATOS linea_6512: 6512
;   OB%=5:GOSUB98:IFVE%=19ANDN1%=5ANDA%THENA=USR2(44):GOTO36  ==> Si LEER y
;   PAPIRO y tienes o ves UN PAPIRO: dice el mensaje 44 <<BALSAMO DE
;   FIERABRAS: PON EL VINO; EL ACEITE ;EL ROMERO Y LA SAL EN EL CALDERO.
;   MEZCLA LOS INGREDIENTES Y YA ESTA.>>
;   0xa0c2..0xa0f0  (46 bytes)
DATA_linea_6512:
	defb 0f0h,0a0h,070h,019h,04fh,042h,025h,0efh,016h,03ah,08dh,00eh,062h,000h,03ah,08bh	; a0c2  ..p.OB%..:..b.:.
	defb 056h,045h,025h,0efh,00fh,013h,0f6h,04eh,031h,025h,0efh,016h,0f6h,041h,025h,0dah	; a0d2  VE%....N1%...A%.
	defb 041h,0efh,0ddh,013h,028h,00fh,02ch,029h,03ah,089h,00eh,024h,000h,000h	; a0e2  A...(.,):..$..

; ----------------------------------------------------------------------
; DATOS linea_6513: 6513
;   M%=12:GOSUB93:OB%=1:GOSUB99:IFVE%=21ANDN1%=1ANDC%ANDM%=0THENM%=12:GOSUB94:A=USR2(254):GOTO36
;   ==> Si PONER y BACIA y llevas UNA BACIA y no la marca 12 (la bacia
;   puesta): pone la marca 12 (la bacia puesta); dice el mensaje 254
;   <<PERFECTO.>>
;   0xa0f0..0xa139  (73 bytes)
DATA_linea_6513:
	defb 039h,0a1h,071h,019h,04dh,025h,0efh,00fh,00ch,03ah,08dh,00eh,05dh,000h,03ah,04fh	; a0f0  9.q.M%...:..].:O
	defb 042h,025h,0efh,012h,03ah,08dh,00eh,063h,000h,03ah,08bh,056h,045h,025h,0efh,00fh	; a100  B%..:..c.:.VE%..
	defb 015h,0f6h,04eh,031h,025h,0efh,012h,0f6h,043h,025h,0f6h,04dh,025h,0efh,011h,0dah	; a110  ..N1%...C%.M%...
	defb 04dh,025h,0efh,00fh,00ch,03ah,08dh,00eh,05eh,000h,03ah,041h,0efh,0ddh,013h,028h	; a120  M%...:..^.:A...(
	defb 00fh,0feh,029h,03ah,089h,00eh,024h,000h,000h	; a130  ..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6514: 6514 IFVE%=63THENA=USR2(120):GOTO36  ==> Si CANTAR: dice
;   el mensaje 120 <<ARBOLES YERBAS Y PLANTAS QUE EN AQUESTE SITIO ESTAIS...>>
;   0xa139..0xa153  (26 bytes)
DATA_linea_6514:
	defb 053h,0a1h,072h,019h,08bh,056h,045h,025h,0efh,00fh,03fh,0dah,041h,0efh,0ddh,013h	; a139  S.r..VE%..?.A...
	defb 028h,00fh,078h,029h,03ah,089h,00eh,024h,000h,000h	; a149  (.x):..$..

; ----------------------------------------------------------------------
; DATOS linea_6515: 6515
;   RESTORE6601:FORN=1TO7:READOB%,MS%:GOSUB98:IFVE%=16ANDN1%=OB%ANDA%THENA=USR2(MS%):N=7:NEXTN:GOTO36:ELSENEXTN
;   ==> Si EXAMINAR y la palabra es esa y tienes o ves UNA BACIA: RESTORE6601;
;   FORN=1TO7; READOB%,MS%; A=USR2(MS%); N=7; NEXTN
;   0xa153..0xa19f  (76 bytes)
DATA_linea_6515:
	defb 09fh,0a1h,073h,019h,08ch,00eh,0c9h,019h,03ah,082h,04eh,0efh,012h,0d9h,018h,03ah	; a153  ..s.....:.N....:
	defb 087h,04fh,042h,025h,02ch,04dh,053h,025h,03ah,08dh,00eh,062h,000h,03ah,08bh,056h	; a163  .OB%,MS%:..b.:.V
	defb 045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh,04fh,042h,025h,0f6h,041h,025h	; a173  E%....N1%.OB%.A%
	defb 0dah,041h,0efh,0ddh,013h,028h,04dh,053h,025h,029h,03ah,04eh,0efh,018h,03ah,083h	; a183  .A...(MS%):N..:.
	defb 04eh,03ah,089h,00eh,024h,000h,03ah,03ah,0a1h,083h,04eh,000h	; a193  N:..$.::..N.

; ----------------------------------------------------------------------
; DATOS linea_6516: 6516
;   M%=27:GOSUB93:IFVE%=27ANDM%=0THENPOKE&HD9EC,PEEK(&HD9EC)+1:A=USR2(162):POKE&HD9ED,0:GOSUB96:GOTO36
;   ==> Si DORMIR y no la marca 27 (sin heridas): suma uno al contador &HD9EC;
;   dice el mensaje 162 <<UNRGRR....FIUUUUU..>>; pone a cero &HD9ED; espera
;   0xa19f..0xa1e4  (69 bytes)
DATA_linea_6516:
	defb 0e4h,0a1h,074h,019h,04dh,025h,0efh,00fh,01bh,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a19f  ..t.M%...:..].:.
	defb 056h,045h,025h,0efh,00fh,01bh,0f6h,04dh,025h,0efh,011h,0dah,098h,00ch,0ech,0d9h	; a1af  VE%....M%.......
	defb 02ch,0ffh,097h,028h,00ch,0ech,0d9h,029h,0f1h,012h,03ah,041h,0efh,0ddh,013h,028h	; a1bf  ,..(...)..:A...(
	defb 00fh,0a2h,029h,03ah,098h,00ch,0edh,0d9h,02ch,011h,03ah,08dh,00eh,060h,000h,03ah	; a1cf  ..):....,.:..`.:
	defb 089h,00eh,024h,000h,000h	; a1df

; ----------------------------------------------------------------------
; DATOS linea_6517: 6517 IFVE%=11THENGOTO92  ==> Si ACABAR: se acaba la
;   partida
;   0xa1e4..0xa1f5  (17 bytes)
DATA_linea_6517:
	defb 0f5h,0a1h,075h,019h,08bh,056h,045h,025h,0efh,00fh,00bh,0dah,089h,00eh,05ch,000h	; a1e4  ..u..VE%......\.
	defb 000h	; a1f4

; ----------------------------------------------------------------------
; DATOS linea_6518: 6518
;   RESTORE6602:FORN=1TO6:READOB%,MS%:GOSUB98:IFVE%=25ANDN1%=OB%ANDA%THENRD%=0:GOSUB77:A=USR2(MS%):POKE&HD9EB,0:N=6:NEXTN:GOTO36:ELSENEXTN
;   ==> Si COMER y la palabra es esa y tienes o ves UNA BACIA: RESTORE6602;
;   FORN=1TO6; READOB%,MS%; UNA BACIA pasa a ninguna parte; A=USR2(MS%); pone
;   a cero &HD9EB; N=6; NEXTN
;   0xa1f5..0xa253  (94 bytes)
DATA_linea_6518:
	defb 053h,0a2h,076h,019h,08ch,00eh,0cah,019h,03ah,082h,04eh,0efh,012h,0d9h,017h,03ah	; a1f5  S.v.....:.N....:
	defb 087h,04fh,042h,025h,02ch,04dh,053h,025h,03ah,08dh,00eh,062h,000h,03ah,08bh,056h	; a205  .OB%,MS%:..b.:.V
	defb 045h,025h,0efh,00fh,019h,0f6h,04eh,031h,025h,0efh,04fh,042h,025h,0f6h,041h,025h	; a215  E%....N1%.OB%.A%
	defb 0dah,052h,044h,025h,0efh,011h,03ah,08dh,00eh,04dh,000h,03ah,041h,0efh,0ddh,013h	; a225  .RD%..:..M.:A...
	defb 028h,04dh,053h,025h,029h,03ah,098h,00ch,0ebh,0d9h,02ch,011h,03ah,04eh,0efh,017h	; a235  (MS%):....,.:N..
	defb 03ah,083h,04eh,03ah,089h,00eh,024h,000h,03ah,03ah,0a1h,083h,04eh,000h	; a245  :.N:..$.::..N.

; ----------------------------------------------------------------------
; DATOS linea_6519: 6519 OB%=7:GOSUB98:IFVE%=23ANDA%=0THENA=USR2(159):GOTO36
;   ==> Si LUCHAR y no tienes o ves UNA ESPADA: dice el mensaje 159 <<NO PUEDO
;   LUCHAR SIN ARMAS.>>
;   0xa253..0xa27d  (42 bytes)
DATA_linea_6519:
	defb 07dh,0a2h,077h,019h,04fh,042h,025h,0efh,018h,03ah,08dh,00eh,062h,000h,03ah,08bh	; a253  }.w.OB%..:..b.:.
	defb 056h,045h,025h,0efh,00fh,017h,0f6h,041h,025h,0efh,011h,0dah,041h,0efh,0ddh,013h	; a263  VE%....A%...A...
	defb 028h,00fh,09fh,029h,03ah,089h,00eh,024h,000h,000h	; a273  (..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6520: 6520
;   OB%=6:GOSUB98:IFVE%=26ANDN1%=6ANDA%THENRD%=0:GOSUB77:POKE&HD9EB,0:A=USR2(157):GOTO36
;   ==> Si BEBER y VINO y tienes o ves UNA BOTELLA DE VINO: UNA BOTELLA DE
;   VINO pasa a ninguna parte; pone a cero &HD9EB; dice el mensaje 157
;   <<BOINA!!>>
;   0xa27d..0xa2bd  (64 bytes)
DATA_linea_6520:
	defb 0bdh,0a2h,078h,019h,04fh,042h,025h,0efh,017h,03ah,08dh,00eh,062h,000h,03ah,08bh	; a27d  ..x.OB%..:..b.:.
	defb 056h,045h,025h,0efh,00fh,01ah,0f6h,04eh,031h,025h,0efh,017h,0f6h,041h,025h,0dah	; a28d  VE%....N1%...A%.
	defb 052h,044h,025h,0efh,011h,03ah,08dh,00eh,04dh,000h,03ah,098h,00ch,0ebh,0d9h,02ch	; a29d  RD%..:..M.:....,
	defb 011h,03ah,041h,0efh,0ddh,013h,028h,00fh,09dh,029h,03ah,089h,00eh,024h,000h,000h	; a2ad  .:A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6521: 6521
;   RO%=PEEK(&HDF54):IFVE%=41ANDN1%=81ANDRO%>20THENA=USR2(223):GOSUB96:GOTO92
;   ==> Si GOLPEAR y ARBOLES y sitio > 20: RO%=PEEK(&HDF54); dice el mensaje
;   223 <<CAE UN RAMA Y TE DA EN LA CABEZA.>>; espera; se acaba la partida
;   0xa2bd..0xa2f6  (57 bytes)
DATA_linea_6521:
	defb 0f6h,0a2h,079h,019h,052h,04fh,025h,0efh,0ffh,097h,028h,00ch,054h,0dfh,029h,03ah	; a2bd  ..y.RO%...(.T.):
	defb 08bh,056h,045h,025h,0efh,00fh,029h,0f6h,04eh,031h,025h,0efh,00fh,051h,0f6h,052h	; a2cd  .VE%..).N1%..Q.R
	defb 04fh,025h,0eeh,00fh,014h,0dah,041h,0efh,0ddh,013h,028h,00fh,0dfh,029h,03ah,08dh	; a2dd  O%....A...(..):.
	defb 00eh,060h,000h,03ah,089h,00eh,05ch,000h,000h	; a2ed  .`.:..\..

; ----------------------------------------------------------------------
; DATOS linea_6522: 6522 IFVE%=16ANDN1%=43THENA=USR2(210):GOTO36  ==> Si
;   EXAMINAR y SUELO: dice el mensaje 210 <<ES DE TIERRA.>>
;   0xa2f6..0xa317  (33 bytes)
DATA_linea_6522:
	defb 017h,0a3h,07ah,019h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a2f6  ..z..VE%....N1%.
	defb 00fh,02bh,0dah,041h,0efh,0ddh,013h,028h,00fh,0d2h,029h,03ah,089h,00eh,024h,000h	; a306  .+.A...(..):..$.
	defb 000h	; a316

; ----------------------------------------------------------------------
; DATOS linea_6523: 6523
;   IFVE%=16ANDN1%=81ANDRO%>20ANDRO%<30THENA=USR2(216):GOTO36  ==> Si EXAMINAR
;   y ARBOLES y sitio > 20 y sitio < 30: dice el mensaje 216 <<SON DE
;   DIFERENTES CLASES.>>
;   0xa317..0xa346  (47 bytes)
DATA_linea_6523:
	defb 046h,0a3h,07bh,019h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a317  F.{..VE%....N1%.
	defb 00fh,051h,0f6h,052h,04fh,025h,0eeh,00fh,014h,0f6h,052h,04fh,025h,0f0h,00fh,01eh	; a327  .Q.RO%....RO%...
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,0d8h,029h,03ah,089h,00eh,024h,000h,000h	; a337  .A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6524: 6524 IFVE%=17THENA=USR2(199):GOTO36  ==> Si AYUDAR: dice
;   el mensaje 199 <<SANCHO:"ME ASOMBRA QUE UN INGENIOSO HIDALGO NECESITE
;   AYUDA">>
;   0xa346..0xa360  (26 bytes)
DATA_linea_6524:
	defb 060h,0a3h,07ch,019h,08bh,056h,045h,025h,0efh,00fh,011h,0dah,041h,0efh,0ddh,013h	; a346  `.|..VE%....A...
	defb 028h,00fh,0c7h,029h,03ah,089h,00eh,024h,000h,000h	; a356  (..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6525: 6525 IFVE%=31THENA=USR2(197):GOTO36  ==> Si un insulto:
;   dice el mensaje 197 <<GRACIAS POR EL PIROPO.>>
;   0xa360..0xa37a  (26 bytes)
DATA_linea_6525:
	defb 07ah,0a3h,07dh,019h,08bh,056h,045h,025h,0efh,00fh,01fh,0dah,041h,0efh,0ddh,013h	; a360  z.}..VE%....A...
	defb 028h,00fh,0c5h,029h,03ah,089h,00eh,024h,000h,000h	; a370  (..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6526: 6526 IFVE%=22THENA=USR2(198):GOTO36  ==> Si ROMPER: dice
;   el mensaje 198 <<VIOLENCIA NO. GRACIAS.>>
;   0xa37a..0xa394  (26 bytes)
DATA_linea_6526:
	defb 094h,0a3h,07eh,019h,08bh,056h,045h,025h,0efh,00fh,016h,0dah,041h,0efh,0ddh,013h	; a37a  ..~..VE%....A...
	defb 028h,00fh,0c6h,029h,03ah,089h,00eh,024h,000h,000h	; a38a  (..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6527: 6527
;   IFVE%=35ANDN1%=81ANDRO%>20ANDRO%<30THENA=USR2(236):GOSUB96:GOTO92  ==> Si
;   ESCALAR y ARBOLES y sitio > 20 y sitio < 30: dice el mensaje 236 <<ESTAS
;   RAMAS NO RESISTEN TU PESO. TE CAES.>>; espera; se acaba la partida
;   0xa394..0xa3c8  (52 bytes)
DATA_linea_6527:
	defb 0c8h,0a3h,07fh,019h,08bh,056h,045h,025h,0efh,00fh,023h,0f6h,04eh,031h,025h,0efh	; a394  .....VE%..#.N1%.
	defb 00fh,051h,0f6h,052h,04fh,025h,0eeh,00fh,014h,0f6h,052h,04fh,025h,0f0h,00fh,01eh	; a3a4  .Q.RO%....RO%...
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,0ech,029h,03ah,08dh,00eh,060h,000h,03ah,089h	; a3b4  .A...(..):..`.:.
	defb 00eh,05ch,000h,000h	; a3c4

; ----------------------------------------------------------------------
; DATOS linea_6528: 6528 IFVE%=16ANDN1%=37ANDRO%<20THENA=USR2(217):GOTO36  ==>
;   Si EXAMINAR y VENTANA y sitio < 20: dice el mensaje 217 <<VES EL
;   EXTERIOR.>>
;   0xa3c8..0xa3f0  (40 bytes)
DATA_linea_6528:
	defb 0f0h,0a3h,080h,019h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a3c8  .....VE%....N1%.
	defb 00fh,025h,0f6h,052h,04fh,025h,0f0h,00fh,014h,0dah,041h,0efh,0ddh,013h,028h,00fh	; a3d8  .%.RO%....A...(.
	defb 0d9h,029h,03ah,089h,00eh,024h,000h,000h	; a3e8  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_6529: 6529 IFVE%=16ANDN1%=36ANDRO%<20THENA=USR2(202):GOTO36  ==>
;   Si EXAMINAR y PUERTA y sitio < 20: dice el mensaje 202 <<ES DE MADERA DE
;   ENCINA.>>
;   0xa3f0..0xa418  (40 bytes)
DATA_linea_6529:
	defb 018h,0a4h,081h,019h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a3f0  .....VE%....N1%.
	defb 00fh,024h,0f6h,052h,04fh,025h,0f0h,00fh,014h,0dah,041h,0efh,0ddh,013h,028h,00fh	; a400  .$.RO%....A...(.
	defb 0cah,029h,03ah,089h,00eh,024h,000h,000h	; a410  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_6530: 6530 IFVE%=16ANDN1%=50ANDRO%>20THENA=USR2(214):GOTO36  ==>
;   Si EXAMINAR y VEGETACION y sitio > 20: dice el mensaje 214 <<DIFERENTE Y
;   VARIADA.>>
;   0xa418..0xa440  (40 bytes)
DATA_linea_6530:
	defb 040h,0a4h,082h,019h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a418  @....VE%....N1%.
	defb 00fh,032h,0f6h,052h,04fh,025h,0eeh,00fh,014h,0dah,041h,0efh,0ddh,013h,028h,00fh	; a428  .2.RO%....A...(.
	defb 0d6h,029h,03ah,089h,00eh,024h,000h,000h	; a438  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_6531: 6531 IFVE%=16ANDN1%=49ANDRO%>40THENA=USR2(213):GOTO36  ==>
;   Si EXAMINAR y COLINAS y sitio > 40: dice el mensaje 213 <<ESTOS MONJES SE
;   IMPONEN ANTE TI.>>
;   0xa440..0xa468  (40 bytes)
DATA_linea_6531:
	defb 068h,0a4h,083h,019h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a440  h....VE%....N1%.
	defb 00fh,031h,0f6h,052h,04fh,025h,0eeh,00fh,028h,0dah,041h,0efh,0ddh,013h,028h,00fh	; a450  .1.RO%..(.A...(.
	defb 0d5h,029h,03ah,089h,00eh,024h,000h,000h	; a460  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_6532: 6532
;   IFVE%=16ANDN1%=84ANDRO%<20ANDRO%>10THENA=USR2(212):GOTO36  ==> Si EXAMINAR
;   y PARED y sitio < 20 y sitio > 10: dice el mensaje 212 <<ES DE LADRILLO.>>
;   0xa468..0xa497  (47 bytes)
DATA_linea_6532:
	defb 097h,0a4h,084h,019h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a468  .....VE%....N1%.
	defb 00fh,054h,0f6h,052h,04fh,025h,0f0h,00fh,014h,0f6h,052h,04fh,025h,0eeh,00fh,00ah	; a478  .T.RO%....RO%...
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,0d4h,029h,03ah,089h,00eh,024h,000h,000h	; a488  .A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6533: 6533
;   IFVE%=16ANDN1%=48ANDRO%<20ANDRO%>10THENA=USR2(211):GOTO36  ==> Si EXAMINAR
;   y TECHO y sitio < 20 y sitio > 10: dice el mensaje 211 <<ESTA FORMADA POR
;   TEJAS.>>
;   0xa497..0xa4c6  (47 bytes)
DATA_linea_6533:
	defb 0c6h,0a4h,085h,019h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a497  .....VE%....N1%.
	defb 00fh,030h,0f6h,052h,04fh,025h,0f0h,00fh,014h,0f6h,052h,04fh,025h,0eeh,00fh,00ah	; a4a7  .0.RO%....RO%...
	defb 0dah,041h,0efh,0ddh,013h,028h,00fh,0d3h,029h,03ah,089h,00eh,024h,000h,000h	; a4b7  .A...(..):..$..

; ----------------------------------------------------------------------
; DATOS linea_6534: 6534 IFVE%=16ANDN1%=51ANDRO%>20THENA=USR2(215):GOTO36  ==>
;   Si EXAMINAR y CIELO y sitio > 20: dice el mensaje 215 <<NI UNA NUBE.>>
;   0xa4c6..0xa4ee  (40 bytes)
DATA_linea_6534:
	defb 0eeh,0a4h,086h,019h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a4c6  .....VE%....N1%.
	defb 00fh,033h,0f6h,052h,04fh,025h,0eeh,00fh,014h,0dah,041h,0efh,0ddh,013h,028h,00fh	; a4d6  .3.RO%....A...(.
	defb 0d7h,029h,03ah,089h,00eh,024h,000h,000h	; a4e6  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_6535: 6535 IFVE%=16ANDN1%=51ANDRO%<10THENA=USR2(215):GOTO36  ==>
;   Si EXAMINAR y CIELO y sitio < 10: dice el mensaje 215 <<NI UNA NUBE.>>
;   0xa4ee..0xa516  (40 bytes)
DATA_linea_6535:
	defb 016h,0a5h,087h,019h,08bh,056h,045h,025h,0efh,00fh,010h,0f6h,04eh,031h,025h,0efh	; a4ee  .....VE%....N1%.
	defb 00fh,033h,0f6h,052h,04fh,025h,0f0h,00fh,00ah,0dah,041h,0efh,0ddh,013h,028h,00fh	; a4fe  .3.RO%....A...(.
	defb 0d7h,029h,03ah,089h,00eh,024h,000h,000h	; a50e  .):..$..

; ----------------------------------------------------------------------
; DATOS linea_6536: 6536 IFVE%=8ANDN1%=45THENA$="HACE DEMASIADO
;   FRIO."+CHR$(13):A$=USR1(A$):GOTO36  ==> Si DEJAR y CAMISA: A$="HACE
;   DEMASIADO FRIO."+CHR$(13); A$=USR1(A$)
;   0xa516..0xa558  (66 bytes)
DATA_linea_6536:
	defb 058h,0a5h,088h,019h,08bh,056h,045h,025h,0efh,019h,0f6h,04eh,031h,025h,0efh,00fh	; a516  X....VE%...N1%..
	defb 02dh,0dah,041h,024h,0efh,022h,048h,041h,043h,045h,020h,044h,045h,04dh,041h,053h	; a526  -.A$."HACE DEMAS
	defb 049h,041h,044h,04fh,020h,046h,052h,049h,04fh,02eh,022h,0f1h,0ffh,096h,028h,00fh	; a536  IADO FRIO."...(.
	defb 00dh,029h,03ah,041h,024h,0efh,0ddh,012h,028h,041h,024h,029h,03ah,089h,00eh,024h	; a546  .):A$...(A$):..$
	defb 000h,000h	; a556

; ----------------------------------------------------------------------
; DATOS linea_6537: 6537
;   IFVE%=1ORVE%=2ORVE%=3ORVE%=4ORVE%=5ORVE%=6THENA=USR2(241):GOTO36  ==> Si
;   NORTE o SUR o ESTE o OESTE o ARRIBA o BAJAR: dice el mensaje 241 <<NO
;   PUEDES>>
;   0xa558..0xa58f  (55 bytes)
DATA_linea_6537:
	defb 08fh,0a5h,089h,019h,08bh,056h,045h,025h,0efh,012h,0f7h,056h,045h,025h,0efh,013h	; a558  .....VE%...VE%..
	defb 0f7h,056h,045h,025h,0efh,014h,0f7h,056h,045h,025h,0efh,015h,0f7h,056h,045h,025h	; a568  .VE%...VE%...VE%
	defb 0efh,016h,0f7h,056h,045h,025h,0efh,017h,0dah,041h,0efh,0ddh,013h,028h,00fh,0f1h	; a578  ...VE%...A...(..
	defb 029h,03ah,089h,00eh,024h,000h,000h	; a588

; ----------------------------------------------------------------------
; DATOS linea_6538: 6538 A=USR2(242)
;   0xa58f..0xa59c  (13 bytes)
DATA_linea_6538:
	defb 09ch,0a5h,08ah,019h,041h,0efh,0ddh,013h,028h,00fh,0f2h,029h,000h	; a58f  ....A...(..).

; ----------------------------------------------------------------------
; DATOS linea_6600: 6600 GOTO40  ==> Otra orden
;   0xa59c..0xa5a5  (9 bytes)
DATA_linea_6600:
	defb 0a5h,0a5h,0c8h,019h,089h,00eh,028h,000h,000h	; a59c  ......(..

; ----------------------------------------------------------------------
; DATOS linea_6601: 6601 DATA14,150,15,151,16,152,17,153,7,154,2,156,45,155
;   ==> Objeto y mensaje de EXAMINAR
;   0xa5a5..0xa5d9  (52 bytes)
DATA_linea_6601:
	defb 0d9h,0a5h,0c9h,019h,084h,031h,034h,02ch,031h,035h,030h,02ch,031h,035h,02ch,031h	; a5a5  .....14,150,15,1
	defb 035h,031h,02ch,031h,036h,02ch,031h,035h,032h,02ch,031h,037h,02ch,031h,035h,033h	; a5b5  51,16,152,17,153
	defb 02ch,037h,02ch,031h,035h,034h,02ch,032h,02ch,031h,035h,036h,02ch,034h,035h,02ch	; a5c5  ,7,154,2,156,45,
	defb 031h,035h,035h,000h	; a5d5

; ----------------------------------------------------------------------
; DATOS linea_6602: 6602 DATA14,157,3,158,9,158,15,157,16,157,17,157  ==> Lo
;   que se come y lo que se dice
;   0xa5d9..0xa606  (45 bytes)
DATA_linea_6602:
	defb 006h,0a6h,0cah,019h,084h,031h,034h,02ch,031h,035h,037h,02ch,033h,02ch,031h,035h	; a5d9  .....14,157,3,15
	defb 038h,02ch,039h,02ch,031h,035h,038h,02ch,031h,035h,02ch,031h,035h,037h,02ch,031h	; a5e9  8,9,158,15,157,1
	defb 036h,02ch,031h,035h,037h,02ch,031h,037h,02ch,031h,035h,037h,000h	; a5f9  6,157,17,157.

; ----------------------------------------------------------------------
; DATOS linea_7000: 7000
;   M%=60:GOSUB93:IFM%THENRETURN:ELSEA=USR0(&HDFCD):LI%=PEEK(&HDF54)+7100:GOSUB91:POKE&H8021,&HE:POKE&H8022,L%:POKE&H8023,H%:GOSUB4
;   ==> Si hay dibujos, borra el hueco y busca el DATA del sitio
;   0xa606..0xa65a  (84 bytes)
DATA_linea_7000:
	defb 05ah,0a6h,058h,01bh,04dh,025h,0efh,00fh,03ch,03ah,08dh,00eh,05dh,000h,03ah,08bh	; a606  Z.X.M%..<:..].:.
	defb 04dh,025h,0dah,08eh,03ah,03ah,0a1h,041h,0efh,0ddh,011h,028h,00ch,0cdh,0dfh,029h	; a616  M%..::.A...(...)
	defb 03ah,04ch,049h,025h,0efh,0ffh,097h,028h,00ch,054h,0dfh,029h,0f1h,01ch,0bch,01bh	; a626  :LI%...(.T.)....
	defb 03ah,08dh,00eh,05bh,000h,03ah,098h,00ch,021h,080h,02ch,00ch,00eh,000h,03ah,098h	; a636  :..[.:..!.,...:.
	defb 00ch,022h,080h,02ch,04ch,025h,03ah,098h,00ch,023h,080h,02ch,048h,025h,03ah,08dh	; a646  .".,L%:..#.,H%:.
	defb 00eh,004h,000h,000h	; a656

; ----------------------------------------------------------------------
; DATOS linea_7001: 7001 READ D%:IFD%=255THENRETURN  ==> Lee la direccion de
;   un trozo; 255, ya no hay mas
;   0xa65a..0xa66c  (18 bytes)
DATA_linea_7001:
	defb 06ch,0a6h,059h,01bh,087h,020h,044h,025h,03ah,08bh,044h,025h,0efh,00fh,0ffh,0dah	; a65a  l.Y.. D%:.D%....
	defb 08eh,000h	; a66a

; ----------------------------------------------------------------------
; DATOS linea_7002: 7002 A=USR9(D%):GOTO7001  ==> Lo dibuja
;   0xa66c..0xa67e  (18 bytes)
DATA_linea_7002:
	defb 07eh,0a6h,05ah,01bh,041h,0efh,0ddh,01ah,028h,044h,025h,029h,03ah,089h,00eh,059h	; a66c  ~.Z.A...(D%):..Y
	defb 01bh,000h	; a67c

; ----------------------------------------------------------------------
; DATOS linea_7101: 7101 DATA&H0,&HFF  ==> Los dibujos de: Las ovejas
;   0xa67e..0xa68c  (14 bytes)
DATA_linea_7101:
	defb 08ch,0a6h,0bdh,01bh,084h,026h,048h,030h,02ch,026h,048h,046h,046h,000h	; a67e  .....&H0,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7102: 7102 DATA&H19BD,&H2B16,&HFF  ==> Los dibujos de: El carro
;   0xa68c..0xa6a4  (24 bytes)
DATA_linea_7102:
	defb 0a4h,0a6h,0beh,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,032h,042h	; a68c  .....&H19BD,&H2B
	defb 031h,036h,02ch,026h,048h,046h,046h,000h	; a69c  16,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7103: 7103 DATA&H34C1,&HFF  ==> Los dibujos de: Tierras aridas
;   0xa6a4..0xa6b5  (17 bytes)
DATA_linea_7103:
	defb 0b5h,0a6h,0bfh,01bh,084h,026h,048h,033h,034h,043h,031h,02ch,026h,048h,046h,046h	; a6a4  .....&H34C1,&HFF
	defb 000h	; a6b4

; ----------------------------------------------------------------------
; DATOS linea_7104: 7104 DATA&HB18,&HFF  ==> Los dibujos de: El molino de
;   fuera
;   0xa6b5..0xa6c5  (16 bytes)
DATA_linea_7104:
	defb 0c5h,0a6h,0c0h,01bh,084h,026h,048h,042h,031h,038h,02ch,026h,048h,046h,046h,000h	; a6b5  .....&HB18,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7105: 7105 DATA&H19BD,&H2098,&HFF  ==> Los dibujos de: Camino de
;   carros
;   0xa6c5..0xa6dd  (24 bytes)
DATA_linea_7105:
	defb 0ddh,0a6h,0c1h,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,032h,030h	; a6c5  .....&H19BD,&H20
	defb 039h,038h,02ch,026h,048h,046h,046h,000h	; a6d5  98,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7111: 7111 DATA&HFF  ==> Los dibujos de: Dentro del molino
;   0xa6dd..0xa6e7  (10 bytes)
DATA_linea_7111:
	defb 0e7h,0a6h,0c7h,01bh,084h,026h,048h,046h,046h,000h	; a6dd  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7112: 7112 DATA&H3A40,&H405E,&HFF  ==> Los dibujos de: La casa
;   0xa6e7..0xa6ff  (24 bytes)
DATA_linea_7112:
	defb 0ffh,0a6h,0c8h,01bh,084h,026h,048h,033h,041h,034h,030h,02ch,026h,048h,034h,030h	; a6e7  .....&H3A40,&H40
	defb 035h,045h,02ch,026h,048h,046h,046h,000h	; a6f7  5E,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7113: 7113 DATA&HFF  ==> Los dibujos de: La barberia
;   0xa6ff..0xa709  (10 bytes)
DATA_linea_7113:
	defb 009h,0a7h,0c9h,01bh,084h,026h,048h,046h,046h,000h	; a6ff  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7114: 7114 DATA&HFF  ==> Los dibujos de: La posada
;   0xa709..0xa713  (10 bytes)
DATA_linea_7114:
	defb 013h,0a7h,0cah,01bh,084h,026h,048h,046h,046h,000h	; a709  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7115: 7115 DATA&HFF  ==> Los dibujos de: Las tres puertas
;   0xa713..0xa71d  (10 bytes)
DATA_linea_7115:
	defb 01dh,0a7h,0cbh,01bh,084h,026h,048h,046h,046h,000h	; a713  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7116: 7116 DATA&H3A40,&H4109,&HFF  ==> Los dibujos de:
;   Dormitorio
;   0xa71d..0xa735  (24 bytes)
DATA_linea_7116:
	defb 035h,0a7h,0cch,01bh,084h,026h,048h,033h,041h,034h,030h,02ch,026h,048h,034h,031h	; a71d  5....&H3A40,&H41
	defb 030h,039h,02ch,026h,048h,046h,046h,000h	; a72d  09,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7117: 7117 DATA&H3A40,&H421A,&HFF  ==> Los dibujos de: El otro
;   dormitorio
;   0xa735..0xa74d  (24 bytes)
DATA_linea_7117:
	defb 04dh,0a7h,0cdh,01bh,084h,026h,048h,033h,041h,034h,030h,02ch,026h,048h,034h,032h	; a735  M....&H3A40,&H42
	defb 031h,041h,02ch,026h,048h,046h,046h,000h	; a745  1A,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7121: 7121 DATA&H19BD,&H1526,&H2348,&HFF  ==> Los dibujos de:
;   Bosque de encinas
;   0xa74d..0xa76c  (31 bytes)
DATA_linea_7121:
	defb 06ch,0a7h,0d1h,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,031h,035h	; a74d  l....&H19BD,&H15
	defb 032h,036h,02ch,026h,048h,032h,033h,034h,038h,02ch,026h,048h,046h,046h,000h	; a75d  26,&H2348,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7122: 7122 DATA&H19BD,&H1526,&H282D,&HFF  ==> Los dibujos de:
;   Bosque esplendido
;   0xa76c..0xa78b  (31 bytes)
DATA_linea_7122:
	defb 08bh,0a7h,0d2h,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,031h,035h	; a76c  .....&H19BD,&H15
	defb 032h,036h,02ch,026h,048h,032h,038h,032h,044h,02ch,026h,048h,046h,046h,000h	; a77c  26,&H282D,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7123: 7123 DATA&H19BD,&H1526,&H1AF0,&HFF  ==> Los dibujos de:
;   Frontera del monte
;   0xa78b..0xa7aa  (31 bytes)
DATA_linea_7123:
	defb 0aah,0a7h,0d3h,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,031h,035h	; a78b  .....&H19BD,&H15
	defb 032h,036h,02ch,026h,048h,031h,041h,046h,030h,02ch,026h,048h,046h,046h,000h	; a79b  26,&H1AF0,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7124: 7124 DATA&H19BD,&H1526,&H282D,&H1AF0,&HFF  ==> Los dibujos
;   de: El romero
;   0xa7aa..0xa7d0  (38 bytes)
DATA_linea_7124:
	defb 0d0h,0a7h,0d4h,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,031h,035h	; a7aa  .....&H19BD,&H15
	defb 032h,036h,02ch,026h,048h,032h,038h,032h,044h,02ch,026h,048h,031h,041h,046h,030h	; a7ba  26,&H282D,&H1AF0
	defb 02ch,026h,048h,046h,046h,000h	; a7ca

; ----------------------------------------------------------------------
; DATOS linea_7125: 7125 DATA&H19BD,&H1526,&H2098,&HFF  ==> Los dibujos de:
;   Las moras
;   0xa7d0..0xa7ef  (31 bytes)
DATA_linea_7125:
	defb 0efh,0a7h,0d5h,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,031h,035h	; a7d0  .....&H19BD,&H15
	defb 032h,036h,02ch,026h,048h,032h,030h,039h,038h,02ch,026h,048h,046h,046h,000h	; a7e0  26,&H2098,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7126: 7126 DATA&H19BD,&H1526,&H2348,&HFF  ==> Los dibujos de:
;   Vista del pueblo
;   0xa7ef..0xa80e  (31 bytes)
DATA_linea_7126:
	defb 00eh,0a8h,0d6h,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,031h,035h	; a7ef  .....&H19BD,&H15
	defb 032h,036h,02ch,026h,048h,032h,033h,034h,038h,02ch,026h,048h,046h,046h,000h	; a7ff  26,&H2348,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7127: 7127 DATA&H19BD,&H1526,&H282D,&HFF  ==> Los dibujos de:
;   Bosque y mas bosque
;   0xa80e..0xa82d  (31 bytes)
DATA_linea_7127:
	defb 02dh,0a8h,0d7h,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,031h,035h	; a80e  -....&H19BD,&H15
	defb 032h,036h,02ch,026h,048h,032h,038h,032h,044h,02ch,026h,048h,046h,046h,000h	; a81e  26,&H282D,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7128: 7128 DATA&H19BD,&H2348,&HFF  ==> Los dibujos de: Puerta de
;   la posada
;   0xa82d..0xa845  (24 bytes)
DATA_linea_7128:
	defb 045h,0a8h,0d8h,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,032h,033h	; a82d  E....&H19BD,&H23
	defb 034h,038h,02ch,026h,048h,046h,046h,000h	; a83d  48,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7129: 7129 DATA&H19BD,&H1526,&H19FD,&H282D,&HFF  ==> Los dibujos
;   de: El naranjo
;   0xa845..0xa86b  (38 bytes)
DATA_linea_7129:
	defb 06bh,0a8h,0d9h,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,031h,035h	; a845  k....&H19BD,&H15
	defb 032h,036h,02ch,026h,048h,031h,039h,046h,044h,02ch,026h,048h,032h,038h,032h,044h	; a855  26,&H19FD,&H282D
	defb 02ch,026h,048h,046h,046h,000h	; a865

; ----------------------------------------------------------------------
; DATOS linea_7131: 7131 DATA&HFF  ==> Los dibujos de: Calle sombria
;   0xa86b..0xa875  (10 bytes)
DATA_linea_7131:
	defb 075h,0a8h,0dbh,01bh,084h,026h,048h,046h,046h,000h	; a86b  u....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7132: 7132 DATA&HFF  ==> Los dibujos de: Almagro
;   0xa875..0xa87f  (10 bytes)
DATA_linea_7132:
	defb 07fh,0a8h,0dch,01bh,084h,026h,048h,046h,046h,000h	; a875  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7133: 7133 DATA&HFF  ==> Los dibujos de: La plaza mayor
;   0xa87f..0xa889  (10 bytes)
DATA_linea_7133:
	defb 089h,0a8h,0ddh,01bh,084h,026h,048h,046h,046h,000h	; a87f  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7134: 7134 DATA&HFF  ==> Los dibujos de: El callejon
;   0xa889..0xa893  (10 bytes)
DATA_linea_7134:
	defb 093h,0a8h,0deh,01bh,084h,026h,048h,046h,046h,000h	; a889  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7141: 7141 DATA&H446C,&HFF  ==> Los dibujos de: La cueva
;   0xa893..0xa8a4  (17 bytes)
DATA_linea_7141:
	defb 0a4h,0a8h,0e5h,01bh,084h,026h,048h,034h,034h,036h,043h,02ch,026h,048h,046h,046h	; a893  .....&H446C,&HFF
	defb 000h	; a8a3

; ----------------------------------------------------------------------
; DATOS linea_7142: 7142 DATA&HFF  ==> Los dibujos de: El leon
;   0xa8a4..0xa8ae  (10 bytes)
DATA_linea_7142:
	defb 0aeh,0a8h,0e6h,01bh,084h,026h,048h,046h,046h,000h	; a8a4  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7143: 7143 DATA&HFF  ==> Los dibujos de: La cima
;   0xa8ae..0xa8b8  (10 bytes)
DATA_linea_7143:
	defb 0b8h,0a8h,0e7h,01bh,084h,026h,048h,046h,046h,000h	; a8ae  .....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7144: 7144 DATA&H34C1,&H38CB,&HFF  ==> Los dibujos de: Las
;   piedras
;   0xa8b8..0xa8d0  (24 bytes)
DATA_linea_7144:
	defb 0d0h,0a8h,0e8h,01bh,084h,026h,048h,033h,034h,043h,031h,02ch,026h,048h,033h,038h	; a8b8  .....&H34C1,&H38
	defb 043h,042h,02ch,026h,048h,046h,046h,000h	; a8c8  CB,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7145: 7145 DATA&H34C1,&HFF  ==> Los dibujos de: El sendero
;   0xa8d0..0xa8e1  (17 bytes)
DATA_linea_7145:
	defb 0e1h,0a8h,0e9h,01bh,084h,026h,048h,033h,034h,043h,031h,02ch,026h,048h,046h,046h	; a8d0  .....&H34C1,&HFF
	defb 000h	; a8e0

; ----------------------------------------------------------------------
; DATOS linea_7146: 7146 DATA&H19BD,&H2348,&HFF  ==> Los dibujos de: La colina
;   0xa8e1..0xa8f9  (24 bytes)
DATA_linea_7146:
	defb 0f9h,0a8h,0eah,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,032h,033h	; a8e1  .....&H19BD,&H23
	defb 034h,038h,02ch,026h,048h,046h,046h,000h	; a8f1  48,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7147: 7147 DATA&H19BD,&H2098,&H1AF0,&HFF  ==> Los dibujos de:
;   Pie de las colinas
;   0xa8f9..0xa918  (31 bytes)
DATA_linea_7147:
	defb 018h,0a9h,0ebh,01bh,084h,026h,048h,031h,039h,042h,044h,02ch,026h,048h,032h,030h	; a8f9  .....&H19BD,&H20
	defb 039h,038h,02ch,026h,048h,031h,041h,046h,030h,02ch,026h,048h,046h,046h,000h	; a909  98,&H1AF0,&HFF.

; ----------------------------------------------------------------------
; DATOS linea_7160: 7160 DATA&HFF  ==> Los dibujos de: La copa del naranjo
;   0xa918..0xa922  (10 bytes)
DATA_linea_7160:
	defb 022h,0a9h,0f8h,01bh,084h,026h,048h,046h,046h,000h	; a918  "....&HFF.

; ----------------------------------------------------------------------
; DATOS linea_8000: 8000
;   A=USR7(201):A$=CHR$(13):A$=USR1(A$):A=USR0(&H712F):A=USR0(&H752A):FL%=&HDF55:VE%=PEEK(FL%):A=USR0(&H7531):N1%=PEEK(FL%):A=USR0(&H7538):AD%=PEEK(FL%)
;   ==> La puerta de la segunda parte: ensena el texto 201 y lee una frase
;   0xa922..0xa997  (117 bytes)
DATA_linea_8000:
	defb 097h,0a9h,040h,01fh,041h,0efh,0ddh,018h,028h,00fh,0c9h,029h,03ah,041h,024h,0efh	; a922  ..@.A...(..):A$.
	defb 0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h,028h,041h,024h,029h	; a932  ..(..):A$...(A$)
	defb 03ah,041h,0efh,0ddh,011h,028h,00ch,02fh,071h,029h,03ah,041h,0efh,0ddh,011h,028h	; a942  :A...(./q):A...(
	defb 00ch,02ah,075h,029h,03ah,046h,04ch,025h,0efh,00ch,055h,0dfh,03ah,056h,045h,025h	; a952  .*u):FL%..U.:VE%
	defb 0efh,0ffh,097h,028h,046h,04ch,025h,029h,03ah,041h,0efh,0ddh,011h,028h,00ch,031h	; a962  ...(FL%):A...(.1
	defb 075h,029h,03ah,04eh,031h,025h,0efh,0ffh,097h,028h,046h,04ch,025h,029h,03ah,041h	; a972  u):N1%...(FL%):A
	defb 0efh,0ddh,011h,028h,00ch,038h,075h,029h,03ah,041h,044h,025h,0efh,0ffh,097h,028h	; a982  ...(.8u):AD%...(
	defb 046h,04ch,025h,029h,000h	; a992

; ----------------------------------------------------------------------
; DATOS linea_8001: 8001
;   IFVE%=0ANDN1%=47ANDAD%=47THENGOTO32ELSEA=USR2(100):GOTO92  ==> Solo vale
;   si no hay verbo y la segunda palabra y la ultima son las dos la numero 47
;   (BALSAMO, FIERABRAS, INGREDIENTES, POCIMA o SOPA)
;   0xa997..0xa9c4  (45 bytes)
DATA_linea_8001:
	defb 0c4h,0a9h,041h,01fh,08bh,056h,045h,025h,0efh,011h,0f6h,04eh,031h,025h,0efh,00fh	; a997  ..A..VE%...N1%..
	defb 02fh,0f6h,041h,044h,025h,0efh,00fh,02fh,0dah,089h,00eh,020h,000h,03ah,0a1h,041h	; a9a7  /.AD%../... .:.A
	defb 0efh,0ddh,013h,028h,00fh,064h,029h,03ah,089h,00eh,05ch,000h,000h	; a9b7  ...(.d):..\..

; ----------------------------------------------------------------------
; DATOS linea_8002: 8002 A$="ERROR DE CARGA O
;   GRABACION"+CHR$(13):A$=USR1(A$):A$=INPUT$(1):RESUME8003  ==> Cualquier
;   error del BASIC acaba aqui, sea de la cinta o no
;   0xa9c4..0xaa07  (67 bytes)
DATA_linea_8002:
	defb 007h,0aah,042h,01fh,041h,024h,0efh,022h,045h,052h,052h,04fh,052h,020h,044h,045h	; a9c4  ..B.A$."ERROR DE
	defb 020h,043h,041h,052h,047h,041h,020h,04fh,020h,047h,052h,041h,042h,041h,043h,049h	; a9d4   CARGA O GRABACI
	defb 04fh,04eh,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah,041h,024h,0efh,0ddh,012h	; a9e4  ON"...(..):A$...
	defb 028h,041h,024h,029h,03ah,041h,024h,0efh,085h,024h,028h,012h,029h,03ah,0a7h,00eh	; a9f4  (A$):A$..$(.):..
	defb 043h,01fh,000h	; aa04

; ----------------------------------------------------------------------
; DATOS linea_8003: 8003 RETURN  ==> Un RETURN que puede no tener de donde
;   volver
;   0xaa07..0xaa0d  (6 bytes)
DATA_linea_8003:
	defb 00dh,0aah,043h,01fh,08eh,000h	; aa07

; ----------------------------------------------------------------------
; DATOS fin_del_programa: el enlace a 0 que acaba el programa
;   0xaa0d..0xaa0f  (2 bytes)
DATA_fin_del_programa:
	defb 000h,000h	; aa0d
