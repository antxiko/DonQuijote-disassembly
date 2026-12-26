; ==========================================================================
; DON QUIJOTE - MSX (Dinamic) - la descripcion del molino, que se queda sin copiar (QUIJ1, cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08da9


; ----------------------------------------------------------------------
; DATOS sitio_11: Sitio 11 (dentro del molino): HAS ENTRADO EN EL MOLINO. EN
;   EL CENTRO DE LA SALA HAY UNOS CUANTOS SACOS. LA PUERTA DE SALIDA QUEDA
;   HACIA EL OESTE.
;   0x8da9..0x8e20  (119 bytes)

; ----------------------------------------------------------------------
; La descripcion del interior del molino. Esta en la cinta, delante de las demas, pero muda1_b empieza a copiar en 0x8E20, justo detras:
; no llega nunca a la memoria del juego, y al entrar en el molino no se describe nada.
; ----------------------------------------------------------------------
DATA_sitio_11:
	defb 00bh,073h,000h	; 8da9
	defb 048h,041h,053h,020h,045h,04eh,054h,052h,041h,044h,04fh,020h,045h,04eh,020h,045h,04ch,020h,04dh,04fh,04ch,049h,04eh,04fh,02eh,020h,045h,04eh,020h,045h,04ch,020h,043h,045h,04eh,054h,052h,04fh,020h,044h,045h,020h,04ch,041h,020h,053h,041h,04ch,041h,020h,048h,041h,059h,020h,055h,04eh,04fh,053h,020h,043h,055h,041h,04eh,054h,04fh,053h,020h,053h,041h,043h,04fh,053h,02eh,020h,04ch,041h,020h,050h,055h,045h,052h,054h,041h,020h,044h,045h,020h,053h,041h,04ch,049h,044h,041h,020h,051h,055h,045h,044h,041h,020h,048h,041h,043h,049h,041h,020h,045h,04ch,020h,04fh,045h,053h,054h,045h,02eh	; 8dac  HAS ENTRADO EN EL MOLINO. EN EL CENTRO DE LA SALA HAY UNOS CUANTOS SACOS. LA PUERTA DE SALIDA QUEDA HACIA EL OESTE.
	defb 000h	; 8e1f
