; ==========================================================================
; GIRLY BLOCK - MSX2 (The Links) - banco 1: sonido, partituras y pantallas
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x8127  (295 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El motor de sonido. Solo toca el PSG. Los nombres salen de leer este listado; 1.562 bytes, en trozos de 12 o mas, son los mismos que en Golvellius, de Compile
; ----------------------------------------------------------------------
sonido_cuadro:		; Una vez por cuadro, desde la interrupcion
	ld hl,0ec02h		;8000   ; avisos: 0 empieza la pausa, 1 en pausa, 2 solo la sexta voz
	bit 0,(hl)		;8003   ; el bit 0: hay que empezar la pausa
	res 0,(hl)		;8005
	jr z,sonido_cuadro_2		;8007
	set 2,(hl)		;8009   ; el bit 2: solo suena la voz de la pausa
	push hl			;800b   ; se lo apunta, que HL hace falta
	ld c,000h		;800c
	ld hl,08849h		;800e   ; un sonido de una voz que se queda callada
	di			;8011
	call sonido_cabecera		;8012
	ei			;8015   ; ya esta puesta en la sexta voz
	pop hl			;8016
sonido_cuadro_2:
	bit 2,(hl)		;8017
	jr z,sonido_cuadro_3		;8019   ; la pausa ya ha terminado
	ld a,(0ecceh)		;801b   ; la sexta voz
	and a			;801e
	jr nz,sonido_cuadro_4		;801f   ; ...cuando esa voz se acaba
	res 2,(hl)		;8021
sonido_cuadro_3:
	bit 1,(hl)		;8023   ; el bit 1: en pausa
	ret nz			;8025
sonido_cuadro_4:
	call psg_en_blanco		;8026   ; el PSG, en blanco
	ld ix,0ecceh		;8029   ; la sexta voz
	ld b,001h		;802d
	ld a,(0ec02h)		;802f   ; avisos: 0 empieza la pausa, 1 en pausa, 2 solo la sexta voz
	bit 2,(hl)		;8032   ; en pausa solo se atiende esa
	jr nz,voz		;8034
	ld b,005h		;8036   ; las cinco de siempre
	ld ix,0ec10h		;8038   ; la primera voz
voz:
	ld a,(ix+000h)		;803c   ; que da: bit 0 tono, 1 ruido, 2 desliza, 3 muda, 4 ligada, 5 sola, 6 preferente
	ld d,a			;803f   ; D y E de los registros de reserva llevan los avisos de la voz
	ld e,(ix+009h)		;8040   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	and a			;8043
	jp z,voz_siguiente		;8044   ; no suena nada en ella
	bit 0,e		;8047
	exx			;8049
	jr z,voz_tiempo		;804a
	ld a,(ix+012h)		;804c   ; el tempo fino: suma una fraccion
	add a,(ix+013h)		;804f   ; la fraccion del tempo
	ld (ix+013h),a		;8052   ; y mientras se pase, no descuenta
	jr nc,voz_suena		;8055
voz_tiempo:
	dec (ix+00dh)		;8057   ; cuadros que faltan
	jr nz,voz_suena		;805a
	ld a,(ix+005h)		;805c   ; el tempo
	ld (ix+00dh),a		;805f   ; cuadros hasta el tiempo siguiente
	inc (ix+00ah)		;8062   ; un tiempo mas de la nota
	ld a,(ix+00ah)		;8065   ; tiempos que lleva la nota
	cp (ix+00bh)		;8068   ; tiempos de la nota
	call z,lee_partitura		;806b   ; la nota se ha acabado: lee mas
voz_suena:
	call envolvente		;806e   ; el volumen
	exx			;8071
	bit 2,d		;8072
	exx			;8074
	call nz,desliza		;8075   ; se desliza de una nota a otra
	call vibrato		;8078   ; el vibrato
	exx			;807b
	bit 1,d		;807c
	exx			;807e
	call nz,ruido_cambia		;807f   ; el ruido
	exx			;8082
	bit 7,e		;8083
	exx			;8085
	call nz,tono_resbala		;8086   ; baja o sube sola
	call voz_a_los_registros		;8089   ; y a los registros
voz_volumen:
	exx			;808c
	bit 5,e		;808d
	jp z,voz_siguiente		;808f   ; no esta bajando
	ld a,(ix+018h)		;8092   ; lo deprisa que cambia el volumen
	add a,(ix+019h)		;8095   ; una fraccion por cuadro
	ld (ix+019h),a		;8098   ; la cuenta de ese cambio
	jr nc,voz_siguiente		;809b
	ld a,(ix+001h)		;809d   ; el volumen
	cp (ix+01ah)		;80a0   ; ha llegado a su tope
	jp nz,voz_volumen_paso		;80a3
	set 1,e		;80a6
	jp voz_siguiente		;80a8
voz_volumen_paso:
	res 1,e		;80ab
	ld a,(ix+001h)		;80ad   ; el volumen
	dec a			;80b0   ; baja uno
	bit 4,e		;80b1
	jr nz,voz_volumen_paso_2		;80b3
	add a,002h		;80b5   ; o sube uno
voz_volumen_paso_2:
	ld (ix+001h),a		;80b7   ; el volumen
voz_siguiente:
	ld (ix+009h),e		;80ba   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	ld de,00026h		;80bd   ; 38 bytes por voz
	add ix,de		;80c0
	dec b			;80c2
	jp nz,voz		;80c3
	ld hl,0ec03h		;80c6   ; de 0xEC03 a 0xEC0D, los once registros
	sub a			;80c9
voz_al_psg:
	ld e,(hl)			;80ca
	call 00093h		;80cb   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;80ce
	inc a			;80cf
	cp 00bh		;80d0
	jp nz,voz_al_psg		;80d2
	ret			;80d5
tono_resbala:		; Le suma o le resta una parte de si mismo
	ld a,(ix+01bh)		;80d6   ; cuanto resbala
	ld c,(ix+016h)		;80d9   ; el periodo, byte bajo
	ld b,(ix+017h)		;80dc   ; el periodo, byte alto
	ld h,b			;80df
	ld l,c			;80e0
tono_resbala_parte:
	srl b		;80e1   ; entre dos, tantas veces
	rr c		;80e3
	dec a			;80e5
	jp nz,tono_resbala_parte		;80e6
	exx			;80e9
	bit 6,e		;80ea
	exx			;80ec
	jr nz,tono_resbala_sube		;80ed
	add hl,bc			;80ef   ; mas grave
	ld a,h			;80f0
	cp 010h		;80f1   ; de 4.096 no pasa
	jr c,tono_resbala_pon		;80f3
	jp tono_resbala_calla		;80f5
tono_resbala_sube:
	and a			;80f8
	sbc hl,bc		;80f9
	jr nc,tono_resbala_pon		;80fb
tono_resbala_calla:
	ld hl,00000h		;80fd
tono_resbala_pon:
	ld (ix+016h),l		;8100   ; el periodo, byte bajo
	ld (ix+017h),h		;8103   ; el periodo, byte alto
	ret			;8106
lee_partitura:
	ld e,(ix+007h)		;8107   ; por donde iba
	ld d,(ix+008h)		;810a   ; la partitura, byte alto
	dec de			;810d
lee_otro:
	inc de			;810e
	ld a,(de)			;810f
	bit 7,a		;8110   ; menos de 0x80 es una nota
	jp z,nota		;8112
	cp 0b0h		;8115   ; de 0xB0 en adelante, la misma nota con otra duracion
	jp nc,nota_misma		;8117
	inc de			;811a
	ld hl,lee_otro		;811b   ; a donde vuelven las ordenes
	push hl			;811e
	ld bc,08127h		;811f   ; 29 ordenes
	call palabra_de_tabla		;8122
	ld a,(de)			;8125   ; su primer dato
	jp (hl)			;8126

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_partitura: 29 rutinas, de la orden 0x80 a la 0x9C
;   0x8127..0x8161  (58 bytes)
DATA_ordenes_de_la_partitura:
	defw 08161h	; 8127  -> o_salta
	defw 08168h	; 8129  -> o_repite
	defw 08178h	; 812b  -> o_acaba
	defw 08181h	; 812d  -> o_vibrato
	defw 08189h	; 812f  -> o_desliza
	defw 0817ch	; 8131  -> o_sale
	defw 08172h	; 8133  -> o_acaba_y_avisa
	defw 081e6h	; 8135  -> o_volumen
	defw 08185h	; 8137  -> o_envolvente
	defw 081a1h	; 8139  -> o_transporta
	defw 081d2h	; 813b  -> o_volumen_mas
	defw 08540h	; 813d  -> sonido_toca
	defw 08166h	; 813f  -> o_nada
	defw 081ach	; 8141  -> o_escribe
	defw 081bbh	; 8143  -> o_ruido_paso
	defw 081c2h	; 8145  -> o_ruido
	defw 081ceh	; 8147  -> o_que_suena
	defw 081eah	; 8149  -> o_avisa
	defw 081f0h	; 814b  -> o_transporta_tabla
	defw 08203h	; 814d  -> o_baja_volumen
	defw 08229h	; 814f  -> o_resbala
	defw 08245h	; 8151  -> o_si_baja
	defw 0824eh	; 8153  -> o_tempo
	defw 08260h	; 8155  -> o_tambores
	defw 08276h	; 8157  -> o_ligada
	defw 08276h	; 8159  -> o_ligada
	defw 08280h	; 815b  -> o_copia_ruido
	defw 08280h	; 815d  -> o_copia_ruido
	defw 08280h	; 815f  -> o_copia_ruido

; ======================================================================
; CODIGO 0x8161..0x851a  (953 bytes)
; ======================================================================


o_salta:		; Orden 0x80: sigue en otra direccion
	ld l,a			;8161
	inc de			;8162
	ld a,(de)			;8163
	ld h,a			;8164
	ex de,hl			;8165
o_nada:		; Orden 0x8C
	dec de			;8166
	ret			;8167
o_repite:		; Orden 0x81: salta mientras quede cuenta
	call campo		;8168
	inc de			;816b
	dec (hl)			;816c   ; una vuelta menos
	ld a,(de)			;816d
	jr nz,o_salta		;816e
	inc de			;8170
	ret			;8171
o_acaba_y_avisa:		; Orden 0x86
	ld a,(ix+01ch)		;8172   ; de que sonido es
	ld (0ec00h),a		;8175   ; que sonido ha terminado
o_acaba:		; Orden 0x82
	ld (ix+000h),000h		;8178   ; la voz queda libre
o_sale:		; Orden 0x85
	pop hl			;817c
	pop hl			;817d
	jp voz_volumen		;817e
o_vibrato:		; Orden 0x83
	ld (ix+003h),a		;8181   ; el vibrato
	ret			;8184
o_envolvente:		; Orden 0x88
	ld (ix+002h),a		;8185   ; la envolvente
	ret			;8188
o_desliza:		; Orden 0x84
	and a			;8189
	jr z,o_desliza_no		;818a
	ld (ix+01fh),a		;818c   ; cuanto se desliza
	set 2,(ix+000h)		;818f   ; avisa de que hay que deslizar
	ld a,0ffh		;8193   ; todavia no hay nota de donde venir
	ld (ix+017h),a		;8195   ; el periodo, byte alto
	ld (ix+016h),a		;8198   ; el periodo, byte bajo
	ret			;819b
o_desliza_no:
	res 2,(ix+000h)		;819c   ; que da: bit 0 tono, 1 ruido, 2 desliza, 3 muda, 4 ligada, 5 sola, 6 preferente
	ret			;81a0
o_transporta:		; Orden 0x89: sube todas las notas
	and a			;81a1
	jp z,o_transporta_pon		;81a2   ; cero, como estaban escritas
	add a,(ix+004h)		;81a5   ; el transporte
o_transporta_pon:
	ld (ix+004h),a		;81a8   ; el transporte
	ret			;81ab
o_escribe:		; Orden 0x8D: un valor en un campo de la voz
	call campo		;81ac
	inc de			;81af
	ld a,(de)			;81b0
	ld (hl),a			;81b1
	ret			;81b2
campo:		; HL, el campo A de esta voz
	ld c,a			;81b3
	ld b,000h		;81b4   ; de 0 a 37
	push ix		;81b6
	pop hl			;81b8
	add hl,bc			;81b9   ; la direccion del campo
	ret			;81ba
o_ruido_paso:		; Orden 0x8E
	ld (ix+01dh),a		;81bb   ; cuanto cambia el ruido
	and a			;81be
	jr z,o_ruido_pon		;81bf
	ret			;81c1
o_ruido:		; Orden 0x8F
	and a			;81c2
	jr z,o_ruido_pon		;81c3
	add a,(ix+01eh)		;81c5   ; el ruido
	and 01fh		;81c8
o_ruido_pon:
	ld (ix+01eh),a		;81ca   ; el ruido
	ret			;81cd
o_que_suena:		; Orden 0x90: tono, ruido y como
	ld (ix+000h),a		;81ce   ; que da: bit 0 tono, 1 ruido, 2 desliza, 3 muda, 4 ligada, 5 sola, 6 preferente
	ret			;81d1
o_volumen_mas:		; Orden 0x8A
	ld b,(ix+001h)		;81d2   ; el volumen
	bit 7,a		;81d5
	jr z,o_volumen_sube		;81d7
	add a,b			;81d9   ; un numero negativo lo baja
	jr c,o_volumen		;81da
	sub a			;81dc   ; de cero no pasa
	jr o_volumen		;81dd
o_volumen_sube:
	add a,b			;81df
	cp 010h		;81e0
	jr c,o_volumen		;81e2
	ld a,00fh		;81e4   ; ni de 15
o_volumen:		; Orden 0x87
	ld (ix+001h),a		;81e6   ; el volumen
	ret			;81e9
o_avisa:		; Orden 0x91
	ld hl,0ec00h		;81ea   ; que sonidos han terminado
	or (hl)			;81ed
	ld (hl),a			;81ee
	ret			;81ef
o_transporta_tabla:		; Orden 0x92: segun la vuelta que sea
	ld c,a			;81f0
	inc de			;81f1
	ld a,(de)			;81f2
	ld b,a			;81f3
	ld l,(ix+010h)		;81f4   ; la cuenta de vueltas
	dec l			;81f7
	ld h,000h		;81f8
	add hl,bc			;81fa
	ld a,(hl)			;81fb
	add a,(ix+004h)		;81fc   ; el transporte
	ld (ix+004h),a		;81ff   ; el transporte
	ret			;8202
o_baja_volumen:		; Orden 0x93: a donde y como de deprisa
	ld b,(ix+009h)		;8203   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	res 1,b		;8206
	res 4,b		;8208
	bit 7,a		;820a
	jr z,o_baja_volumen_pon		;820c
	set 4,b		;820e
o_baja_volumen_pon:
	and 00fh		;8210
	ld (ix+01ah),a		;8212   ; hasta que volumen
	inc de			;8215
	ld a,(de)			;8216
	ld (ix+018h),a		;8217   ; lo deprisa que cambia el volumen
	ld (ix+019h),000h		;821a   ; la cuenta de ese cambio
	set 5,b		;821e   ; a partir de ahora, en cada cuadro
	and a			;8220
	jr nz,o_baja_volumen_no		;8221
	res 5,b		;8223
o_baja_volumen_no:
	ld (ix+009h),b		;8225   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	ret			;8228
o_resbala:		; Orden 0x94
	ld b,(ix+009h)		;8229   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	res 6,b		;822c
	bit 7,a		;822e
	jr z,o_resbala_pon		;8230
	set 6,b		;8232
o_resbala_pon:
	set 7,b		;8234
	and 07fh		;8236
	jr z,o_resbala_no		;8238
	ld (ix+01bh),a		;823a   ; cuanto resbala
	jr o_resbala_apunta		;823d
o_resbala_no:
	res 7,b		;823f
o_resbala_apunta:
	ld (ix+009h),b		;8241   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	ret			;8244
o_si_baja:		; Orden 0x95: salta si el volumen aun no ha llegado
	bit 1,(ix+009h)		;8245   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	jp z,o_salta		;8249
	inc de			;824c
	ret			;824d
o_tempo:		; Orden 0x96
	res 0,(ix+009h)		;824e   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	and a			;8252
	ret z			;8253
	set 0,(ix+009h)		;8254   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	ld (ix+012h),a		;8258   ; lo que se suma en cada cuadro
	ld (ix+013h),080h		;825b   ; la fraccion del tempo
	ret			;825f
o_tambores:		; Orden 0x97: la lista de los ruidos
	ld (ix+022h),a		;8260   ; la lista de tambores, byte bajo
	ld l,a			;8263
	inc de			;8264
	ld a,(de)			;8265
	ld (ix+023h),a		;8266   ; la lista de tambores, byte alto
	or l			;8269
	jr z,o_tambores_no		;826a   ; cero, ninguna
	set 3,(ix+009h)		;826c   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	ret			;8270
o_tambores_no:
	res 3,(ix+009h)		;8271   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	ret			;8275
o_ligada:		; Ordenes 0x98 y 0x99: enlaza las notas
	ld a,(ix+000h)		;8276   ; que da: bit 0 tono, 1 ruido, 2 desliza, 3 muda, 4 ligada, 5 sola, 6 preferente
	xor 010h		;8279
	ld (ix+000h),a		;827b   ; que da: bit 0 tono, 1 ruido, 2 desliza, 3 muda, 4 ligada, 5 sola, 6 preferente
	dec de			;827e
	ret			;827f
o_copia_ruido:		; Ordenes 0x9A a 0x9C: la segunda voz, como la primera
	ld a,(0ec19h)		;8280   ; los avisos de la voz 1
	and 030h		;8283
	ld c,a			;8285
	ld a,(0ec3fh)		;8286   ; los avisos de la voz 2
	and 0cfh		;8289
	or c			;828b
	ld (0ec3fh),a		;828c   ; los avisos de la voz 2
	ld a,(0ec2ah)		;828f   ; el tope de la voz 1
	ld (0ec50h),a		;8292   ; el tope de la voz 2
	ld a,(0ec28h)		;8295   ; la bajada de la voz 1
	ld (0ec4eh),a		;8298   ; la bajada de la voz 2
	ld a,(0ec29h)		;829b   ; la cuenta de la bajada de la voz 1
	ld (0ec4fh),a		;829e   ; la cuenta de la bajada de la voz 2
	dec de			;82a1
	ret			;82a2
nota_misma:
	ld a,(ix+00ch)		;82a3   ; la nota
	jr nota_empieza		;82a6   ; y sigue como con cualquier otra
nota:
	ld (ix+00ch),a		;82a8   ; la nota
	inc de			;82ab
nota_empieza:
	call periodo		;82ac   ; B y C, el periodo
	jr z,nota_directa		;82af   ; un silencio
	bit 2,(ix+000h)		;82b1   ; hay que llegar deslizando
	jr z,nota_directa		;82b5
	ld a,(ix+017h)		;82b7   ; el periodo, byte alto
	ld l,(ix+016h)		;82ba   ; el tono de antes
	cp l			;82bd
	jr nz,nota_desliza		;82be
	cp 0ffh		;82c0   ; si no habia nota antes, empieza en la suya
	jr nz,nota_desliza		;82c2
	ld a,b			;82c4
	ld l,c			;82c5
nota_desliza:
	ld (ix+015h),b		;82c6   ; a donde va
	ld (ix+014h),c		;82c9   ; el periodo al que va, byte bajo
	ld (ix+017h),a		;82cc   ; el periodo, byte alto
	ld (ix+016h),l		;82cf   ; el periodo, byte bajo
	jr nota_dura		;82d2
nota_directa:
	ld (ix+017h),b		;82d4   ; el periodo, byte alto
	ld (ix+016h),c		;82d7   ; el periodo, byte bajo
nota_dura:
	ld a,(de)			;82da
	cp 0e0h		;82db
	jp nc,nota_dura_nueva		;82dd   ; de 0xE0 en adelante es la duracion
	ld a,(ix+00eh)		;82e0   ; si no, la de la nota de antes
	jp nota_guarda		;82e3
nota_dura_nueva:
	sub 0e0h		;82e6
	jr nz,nota_dura_tabla		;82e8
	inc de			;82ea   ; 0xE0: el siguiente byte es la duracion
	ld a,(de)			;82eb
	jp nota_dura_pon		;82ec
nota_dura_tabla:
	dec a			;82ef
	ld hl,086afh		;82f0   ; 31 duraciones, de 0xE1 a 0xFF
	ld c,a			;82f3
	ld b,000h		;82f4
	add hl,bc			;82f6
	ld a,(hl)			;82f7
nota_dura_pon:
	inc de			;82f8
nota_guarda:
	ld (ix+00bh),a		;82f9   ; tiempos de la nota
	ld (ix+00eh),a		;82fc   ; la duracion de antes
	ld (ix+008h),d		;82ff   ; por donde seguir
	ld (ix+007h),e		;8302   ; la partitura, byte bajo
	ld a,(ix+005h)		;8305   ; y el tempo, desde el principio
	ld (ix+00dh),a		;8308   ; cuadros hasta el tiempo siguiente
	sub a			;830b
	ld (ix+00ah),a		;830c   ; tiempos que lleva la nota
	ld (ix+021h),a		;830f   ; el vibrato, desde el principio
	bit 4,(ix+000h)		;8312   ; ligada: no vuelve a atacar
	jr z,nota_ataca		;8316
	ld a,(ix+00fh)		;8318   ; el volumen que sale
	and a			;831b
	jr nz,nota_tambor		;831c
nota_ataca:
	ld (ix+020h),a		;831e   ; por donde va la envolvente
nota_tambor:
	bit 3,(ix+009h)		;8321   ; no lleva lista de ruidos
	jr z,nota_avisos		;8325
	ld h,(ix+023h)		;8327   ; la lista de tambores, byte alto
	ld l,(ix+022h)		;832a   ; la lista de tambores, byte bajo
nota_tambor_lee:
	ld a,(hl)			;832d
	and a			;832e
	jr nz,nota_tambor_pon		;832f   ; 0, detras viene otra direccion
	inc hl			;8331
	ld a,(hl)			;8332
	inc hl			;8333
	ld h,(hl)			;8334
	ld l,a			;8335
	jr nota_tambor_lee		;8336
nota_tambor_pon:
	inc hl			;8338
	ld (ix+023h),h		;8339   ; la lista de tambores, byte alto
	ld (ix+022h),l		;833c   ; la lista de tambores, byte bajo
	ld (ix+01eh),a		;833f   ; el ruido
	rlca			;8342
	rlca			;8343
	rlca			;8344
	and 003h		;8345   ; los dos bits de arriba dicen si suena tono, ruido o los dos
	ld b,a			;8347
	ld a,(ix+000h)		;8348   ; que da: bit 0 tono, 1 ruido, 2 desliza, 3 muda, 4 ligada, 5 sola, 6 preferente
	and 0fch		;834b
	or b			;834d
	ld (ix+000h),a		;834e   ; solo cambia esos dos bits
nota_avisos:
	exx			;8351
	ld d,(ix+000h)		;8352   ; deja los avisos en los registros de reserva
	ld e,(ix+009h)		;8355   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	exx			;8358
	ret			;8359
periodo:		; De la nota A, en BC; Z si es un silencio
	ld bc,00000h		;835a
	and a			;835d
	ret z			;835e
	ld c,a			;835f
	ld a,(ix+000h)		;8360   ; que da: bit 0 tono, 1 ruido, 2 desliza, 3 muda, 4 ligada, 5 sola, 6 preferente
	and 00bh		;8363
	cp 00ah		;8365   ; solo ruido
	ld a,c			;8367
	jr z,periodo_de_ruido		;8368
	add a,(ix+004h)		;836a   ; con el transporte
	dec a			;836d
	add a,a			;836e
	ld c,a			;836f
	ld hl,085b5h		;8370   ; dos bytes por semitono
	add hl,bc			;8373
	ld c,(hl)			;8374
	inc hl			;8375
	ld b,(hl)			;8376
	ret			;8377
periodo_de_ruido:
	add a,(ix+004h)		;8378   ; el transporte
	dec a			;837b
	ld (ix+01eh),a		;837c   ; el ruido
	ret			;837f
envolvente:		; El volumen que toca
	ld a,(ix+002h)		;8380   ; la envolvente
	add a,a			;8383
	jp z,envolvente_fija		;8384   ; sin envolvente
	ld hl,0870ah		;8387   ; doce curvas
	ld c,a			;838a
	ld b,000h		;838b
	add hl,bc			;838d   ; la direccion de la curva
	ld c,(hl)			;838e
	inc hl			;838f
	ld b,(hl)			;8390
	ld d,(ix+020h)		;8391   ; por donde va la envolvente
	call lee_curva		;8394   ; el paso que toca
	inc d			;8397   ; para el cuadro siguiente
	ld (ix+020h),d		;8398   ; por donde va la envolvente
	add a,(ix+001h)		;839b   ; el volumen
	sub 00fh		;839e   ; la curva va de 0 a 15 y resta
	jr nc,envolvente_pon		;83a0
	sub a			;83a2
envolvente_pon:
	ld (ix+00fh),a		;83a3   ; el volumen que sale
	ret			;83a6
envolvente_fija:
	ld a,(ix+001h)		;83a7   ; el volumen
	jr envolvente_pon		;83aa
lee_curva:		; Un paso de una curva; por encima de 0x7F son ordenes
	ld l,d			;83ac   ; el paso
	ld h,000h		;83ad
	add hl,bc			;83af   ; desde el principio de la curva
	ld a,(hl)			;83b0
	bit 7,a		;83b1   ; un valor normal
	ret z			;83b3
	cp 080h		;83b4   ; 0x80: se queda en el ultimo
	jp nz,curva_atras		;83b6
	dec d			;83b9   ; por eso se resta uno: el que llama lo suma
	dec hl			;83ba
	ld a,(hl)			;83bb
	ret			;83bc
curva_atras:
	cp 081h		;83bd   ; 0x81: vuelve atras tantos pasos
	jp nz,curva_principio		;83bf
	inc hl			;83c2   ; el byte de detras dice cuantos
	ld a,d			;83c3
	sub (hl)			;83c4
	ld d,a			;83c5
	ld l,d			;83c6
	ld h,000h		;83c7
	add hl,bc			;83c9   ; y lo lee ahi
	ld a,(hl)			;83ca
	ret			;83cb
curva_principio:
	cp 082h		;83cc   ; 0x82: desde el principio
	ret nz			;83ce
	ld d,000h		;83cf
	ld a,(bc)			;83d1
	ret			;83d2
vibrato:
	ld a,(ix+003h)		;83d3   ; el vibrato
	ld e,a			;83d6
	and 03fh		;83d7   ; cual
	add a,a			;83d9
	ret z			;83da   ; ninguno
	ld hl,086cch		;83db
	ld c,a			;83de
	ld b,000h		;83df
	add hl,bc			;83e1
	ld c,(hl)			;83e2
	inc hl			;83e3
	ld b,(hl)			;83e4
	ld d,(ix+021h)		;83e5   ; por donde va el vibrato
	call lee_curva		;83e8   ; el paso que toca
	inc d			;83eb
	ld (ix+021h),d		;83ec   ; por donde va el vibrato
	bit 7,e		;83ef
	jp z,vibrato_signo		;83f1   ; el bit 7: del reves
	cpl			;83f4   ; cambia el signo
	inc a			;83f5
vibrato_signo:
	cp 080h		;83f6
	ld b,000h		;83f8
	ld c,a			;83fa
	jr c,vibrato_suma		;83fb
	dec b			;83fd
vibrato_suma:
	ld l,(ix+016h)		;83fe   ; el periodo, byte bajo
	ld h,(ix+017h)		;8401   ; el periodo, byte alto
	ld a,h			;8404
	or l			;8405
	ret z			;8406   ; no suena
	ld a,h			;8407
	sbc hl,bc		;8408   ; se resta: menos periodo es mas agudo
	bit 6,e		;840a   ; el bit 6: no cambia de octava
	jr z,vibrato_pon		;840c
	cp h			;840e
	jr z,vibrato_pon		;840f
	bit 7,b		;8411
	jr z,vibrato_arriba		;8413
	dec h			;8415
	ld l,0ffh		;8416
	jr vibrato_pon		;8418
vibrato_arriba:
	inc h			;841a
	ld l,000h		;841b
vibrato_pon:
	ld (ix+016h),l		;841d   ; el periodo, byte bajo
	ld (ix+017h),h		;8420   ; el periodo, byte alto
	ret			;8423
desliza:
	ld b,(ix+015h)		;8424   ; el periodo al que va, byte alto
	ld c,(ix+014h)		;8427   ; el periodo al que va, byte bajo
	ld h,(ix+017h)		;842a   ; el periodo, byte alto
	ld l,(ix+016h)		;842d   ; el periodo, byte bajo
	ld a,l			;8430
	or h			;8431
	ret z			;8432
	push hl			;8433   ; guarda el tono de ahora
	sbc hl,bc		;8434
	pop hl			;8436
	ret z			;8437   ; ya ha llegado
	ld a,(ix+01fh)		;8438   ; cuanto se desliza
	bit 7,a		;843b   ; una parte del tono, o un numero fijo
	jr nz,desliza_parte		;843d
	jr c,desliza_arriba		;843f
	cpl			;8441
	inc a			;8442
	add a,l			;8443
	ld l,a			;8444
	jr c,desliza_abajo_mira		;8445
	dec h			;8447
	jr desliza_abajo_mira		;8448
desliza_arriba:
	add a,l			;844a
	ld l,a			;844b
	jr nc,desliza_arriba_mira		;844c
	inc h			;844e
desliza_arriba_mira:
	push hl			;844f
	and a			;8450
	sbc hl,bc		;8451   ; se ha pasado
	pop hl			;8453
	jr z,desliza_pon		;8454
	jr c,desliza_pon		;8456   ; todavia no
desliza_llega:
	ld (ix+017h),b		;8458   ; el periodo, byte alto
	ld (ix+016h),c		;845b   ; el periodo, byte bajo
	ret			;845e
desliza_abajo_mira:
	push hl			;845f
	and a			;8460
	sbc hl,bc		;8461   ; se ha pasado
	pop hl			;8463
	jr c,desliza_llega		;8464
desliza_pon:
	ld (ix+017h),h		;8466   ; el periodo, byte alto
	ld (ix+016h),l		;8469   ; el periodo, byte bajo
	ret			;846c
desliza_parte:
	push af			;846d
	and 07fh		;846e
	ld d,b			;8470
	ld e,c			;8471
desliza_parte_entre:
	srl d		;8472   ; entre dos
	rr e		;8474
	dec a			;8476   ; tantas veces
	jp nz,desliza_parte_entre		;8477
	pop af			;847a
	jr nc,desliza_parte_resta		;847b   ; hacia arriba o hacia abajo
	add hl,de			;847d
	jr desliza_arriba_mira		;847e
desliza_parte_resta:
	sbc hl,de		;8480
	jr desliza_abajo_mira		;8482
ruido_cambia:
	ld a,(ix+01dh)		;8484   ; cuanto cambia el ruido
	and a			;8487
	ret z			;8488
	bit 7,a		;8489   ; el bit 7: el ruido sigue al tono
	jr nz,ruido_del_tono		;848b
	add a,(ix+01eh)		;848d   ; el ruido
	ld (ix+01eh),a		;8490   ; el ruido
	ret			;8493
ruido_del_tono:
	ld a,(ix+016h)		;8494   ; el periodo, byte bajo
	rrca			;8497
	rrca			;8498
	and 01fh		;8499
	ld (ix+01eh),a		;849b   ; el ruido
	ret			;849e
psg_en_blanco:
	ld a,0b8h		;849f   ; todo cerrado menos los tres tonos
	ld (0ec0ah),a		;84a1   ; el registro 7, que se oye
	sub a			;84a4
	ld (0ec0bh),a		;84a5   ; y los tres volumenes a cero
	ld (0ec0ch),a		;84a8   ; el volumen del canal B
	ld (0ec0dh),a		;84ab   ; el volumen del canal C
	ret			;84ae
voz_a_los_registros:
	ld b,(ix+000h)		;84af   ; que da: bit 0 tono, 1 ruido, 2 desliza, 3 muda, 4 ligada, 5 sola, 6 preferente
	bit 5,b		;84b2   ; el bit 5: esta voz se queda sola
	call nz,psg_en_blanco		;84b4
	ld a,b			;84b7
	and 003h		;84b8
	ret z			;84ba   ; ni tono ni ruido
	ld e,(ix+016h)		;84bb   ; el periodo, byte bajo
	ld d,(ix+017h)		;84be   ; el periodo, byte alto
	ld a,e			;84c1
	or d			;84c2
	jr nz,voz_con_tono		;84c3
	bit 1,b		;84c5
	jr z,voz_callada		;84c7
	bit 3,(ix+009h)		;84c9   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	jr nz,voz_con_tono		;84cd
voz_callada:
	ld (ix+00fh),a		;84cf   ; el volumen que sale
voz_con_tono:
	bit 0,b		;84d2
	jr nz,voz_canal		;84d4
	ld de,00000h		;84d6
voz_canal:
	ld a,(ix+006h)		;84d9   ; en que canal del PSG
	ld c,a			;84dc
	bit 1,b		;84dd
	ld b,000h		;84df
	jr nz,voz_con_ruido		;84e1
	ld hl,0851dh		;84e3   ; cierra su ruido
	add hl,bc			;84e6
	ld a,(0ec0ah)		;84e7   ; el registro 7, que se oye
	or (hl)			;84ea   ; el ruido de este canal, cerrado
	ld (0ec0ah),a		;84eb   ; el registro 7, que se oye
	jp voz_volumen_al_registro		;84ee
voz_con_ruido:
	ld a,(ix+01eh)		;84f1   ; el ruido
	ld (0ec09h),a		;84f4   ; el registro 6, el ruido
	ld hl,0851ah		;84f7   ; y lo abre
	add hl,bc			;84fa
	ld a,(0ec0ah)		;84fb   ; el registro 7, que se oye
	and (hl)			;84fe   ; el ruido de este canal, abierto
	ld (0ec0ah),a		;84ff   ; el registro 7, que se oye
voz_volumen_al_registro:
	bit 3,(ix+000h)		;8502   ; que da: bit 0 tono, 1 ruido, 2 desliza, 3 muda, 4 ligada, 5 sola, 6 preferente
	jr nz,voz_nada		;8506   ; muda
	ld hl,0ec0bh		;8508   ; el volumen del canal A
	add hl,bc			;850b   ; donde va su volumen
	ld a,(ix+00fh)		;850c   ; el volumen que sale
	ld (hl),a			;850f
	sla c		;8510
	ld hl,0ec03h		;8512   ; los registros del PSG
	add hl,bc			;8515   ; el tono de su canal
	ld (hl),e			;8516
	inc hl			;8517   ; los doce bits
	ld (hl),d			;8518
voz_nada:
	ret			;8519

; ----------------------------------------------------------------------
; DATOS abre_ruido: Con que se deja abierto el ruido de cada canal
;   0x851a..0x851d  (3 bytes)
DATA_abre_ruido:
	defb 0f7h,0efh,0dfh	; 851a

; ----------------------------------------------------------------------
; DATOS cierra_ruido: Y con que se cierra
;   0x851d..0x8520  (3 bytes)
DATA_cierra_ruido:
	defb 008h,010h,020h	; 851d

; ======================================================================
; CODIGO 0x8520..0x85b5  (149 bytes)
; ======================================================================


sonido_apaga:		; Calla y quita la pausa
	sub a			;8520
	ld (0ec02h),a		;8521   ; avisos: 0 empieza la pausa, 1 en pausa, 2 solo la sexta voz
sonido_calla:
	push ix		;8524
	ld ix,0ec10h		;8526   ; la primera voz
	ld de,00026h		;852a
	ld b,006h		;852d   ; las seis voces
	sub a			;852f
sonido_calla_voz:
	ld (ix+000h),a		;8530   ; que da: bit 0 tono, 1 ruido, 2 desliza, 3 muda, 4 ligada, 5 sola, 6 preferente
	add ix,de		;8533
	djnz sonido_calla_voz		;8535
	pop ix		;8537
	ld a,007h		;8539   ; el registro 7 del PSG
	ld e,0bfh		;853b   ; todo cerrado, y los puertos como los quiere el mando
	jp 00093h		;853d   ; BIOS WRTPSG - Writes data to PSG-register
sonido_toca:		; A, el sonido
	push bc			;8540   ; no estropea ningun registro
	push de			;8541
	push hl			;8542
	push ix		;8543
	di			;8545   ; que la interrupcion no lo pille a medias
	call sonido_pide		;8546   ; lo prepara
	ei			;8549
	pop ix		;854a
	pop hl			;854c
	pop de			;854d
	pop bc			;854e
	ret			;854f
sonido_pide:
	ld c,a			;8550
	add a,a			;8551
	ld e,a			;8552
	ld d,000h		;8553
	ld hl,08859h		;8555   ; 31 sonidos
	add hl,de			;8558
	ld e,(hl)			;8559
	inc hl			;855a
	ld d,(hl)			;855b
	ex de,hl			;855c   ; HL, su cabecera
sonido_cabecera:
	ld a,(hl)			;855d   ; cuantas voces
	inc hl			;855e
	and a			;855f
	jr nz,sonido_voces		;8560
	jp (hl)			;8562   ; 0 voces: lo que sigue es programa
sonido_voces:
	ld b,a			;8563
sonido_una_voz:
	ld a,(hl)			;8564   ; en que voz
	inc hl			;8565
	push hl			;8566
	ld d,a			;8567   ; por 38
	add a,a			;8568
	add a,a			;8569
	add a,a			;856a
	add a,d			;856b
	add a,a			;856c
	add a,d			;856d
	add a,a			;856e
	ld e,a			;856f
	ld d,000h		;8570
	ld hl,0ec10h		;8572   ; la primera voz
	add hl,de			;8575   ; la ficha de esa voz
	push hl			;8576
	pop ix		;8577
	ex de,hl			;8579
	pop hl			;857a
	ld a,(hl)			;857b   ; que suena; 0, callarla
	and a			;857c
	jr z,sonido_calla_una		;857d
	ld a,(de)			;857f
	bit 6,a		;8580   ; lo que hay tiene preferencia
	ret nz			;8582
	ld (ix+01ch),c		;8583   ; de que sonido es
	ld a,b			;8586
	ld bc,00009h		;8587   ; nueve bytes de la cabecera
	ldir		;858a
	ld b,a			;858c
	ld c,(ix+01ch)		;858d   ; de que sonido es
	sub a			;8590
	ld (ix+009h),a		;8591   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	ld (ix+00ah),a		;8594   ; tiempos que lleva la nota
	ld (ix+01dh),a		;8597   ; cuanto cambia el ruido
	ld (ix+01eh),a		;859a   ; el ruido
	inc a			;859d
	ld (ix+00dh),a		;859e   ; para que lea en el cuadro siguiente
	ld (ix+00bh),a		;85a1   ; tiempos de la nota
	jr sonido_otra_voz		;85a4
sonido_calla_una:
	ld (de),a			;85a6
	inc hl			;85a7
sonido_otra_voz:
	djnz sonido_una_voz		;85a8   ; la siguiente de la cabecera
	ret			;85aa
palabra_de_tabla:		; HL = la palabra A de la tabla BC
	add a,a			;85ab   ; dos bytes por palabra
	ld h,000h		;85ac
	ld l,a			;85ae
	add hl,bc			;85af
	ld a,(hl)			;85b0   ; el byte bajo
	inc hl			;85b1
	ld h,(hl)			;85b2   ; el alto
	ld l,a			;85b3
	ret			;85b4

; ----------------------------------------------------------------------
; DATOS periodos: 120 semitonos
;   0x85b5..0x86a5  (240 bytes)
DATA_periodos:
	defw 00ffch,00f1ch,00e40h,00d74h,00cb4h,00bfch,00b50h,00aach,00a14h,00984h,008fch,00878h	; 85b5
	defw 007feh,0078eh,00720h,006bah,0065ah,005feh,005a8h,00556h,0050ah,004c2h,0047eh,0043ch	; 85cd
	defw 003ffh,003c7h,00390h,0035dh,0032dh,002ffh,002d4h,002abh,00285h,00261h,0023fh,0021eh	; 85e5
	defw 001ffh,001e3h,001c8h,001aeh,00196h,0017fh,0016ah,00155h,00142h,00130h,0011fh,0010fh	; 85fd
	defw 000ffh,000f1h,000e4h,000d7h,000cbh,000bfh,000b5h,000aah,000a1h,00098h,0008fh,00087h	; 8615
	defw 0007fh,00078h,00072h,0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h,00043h	; 862d
	defw 0003fh,0003ch,00039h,00035h,00032h,0002fh,0002dh,0002ah,00028h,00026h,00023h,00021h	; 8645
	defw 0001fh,0001eh,0001ch,0001ah,00019h,00017h,00016h,00015h,00014h,00013h,00011h,00010h	; 865d
	defw 0000fh,0000fh,0000eh,0000dh,0000ch,0000bh,0000bh,0000ah,0000ah,00009h,00008h,00008h	; 8675
	defw 00007h,00007h,00007h,00006h,00006h,00005h,00005h,00005h,00005h,00004h,00004h,00004h	; 868d

; ======================================================================
; CODIGO 0x86a5..0x86af  (10 bytes)
; ======================================================================


sonido_pausa:
	ld a,003h		;86a5
sonido_pausa_pon:
	ld (0ec02h),a		;86a7   ; avisos: 0 empieza la pausa, 1 en pausa, 2 solo la sexta voz
	ret			;86aa
sonido_sigue:
	ld a,001h		;86ab
	jr sonido_pausa_pon		;86ad

; ----------------------------------------------------------------------
; DATOS duraciones: 31 duraciones, de la 0xE1 a la 0xFF
;   0x86af..0x86ce  (31 bytes)
DATA_duraciones:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,040h,060h,080h,0c0h,000h	; 86af  ......... 0@`...
	defb 009h,012h,01eh,024h,02ah,048h,01bh,034h,00fh,036h,05ah,03ch,015h,042h,01ch	; 86bf  ...$*H.4.6Z<.B.

; ----------------------------------------------------------------------
; DATOS vibratos_donde: Tres direcciones; el vibrato 0 es ninguno
;   0x86ce..0x86d4  (6 bytes)
DATA_vibratos_donde:
	defw 086d4h	; 86ce  -> DATA_vibratos
	defw 086ddh	; 86d0
	defw 086ffh	; 86d2

; ----------------------------------------------------------------------
; DATOS vibratos: Pasos con signo; 0x80 a 0x82 son ordenes
;   0x86d4..0x870c  (56 bytes)
DATA_vibratos:
	defb 002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h,000h,000h,000h,000h,000h,000h,000h	; 86d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86e4  ................
	defb 000h,000h,001h,000h,000h,0feh,000h,000h,001h,081h,008h,008h,00ch,010h,00ch,008h	; 86f4  ................
	defb 000h,0f8h,0f4h,0f0h,0f4h,0f8h,000h,082h	; 8704  ........

; ----------------------------------------------------------------------
; DATOS envolventes_donde: Doce curvas; la 0 es ninguna
;   0x870c..0x8724  (24 bytes)
DATA_envolventes_donde:
	defw 08724h	; 870c  -> DATA_envolventes
	defw 08752h	; 870e
	defw 0875dh	; 8710
	defw 08766h	; 8712
	defw 0878eh	; 8714
	defw 0879dh	; 8716
	defw 087a0h	; 8718
	defw 087a5h	; 871a
	defw 087b2h	; 871c
	defw 087efh	; 871e
	defw 087fch	; 8720
	defw 087ffh	; 8722

; ----------------------------------------------------------------------
; DATOS envolventes: Volumenes de 15 a 0, y ordenes
;   0x8724..0x8849  (293 bytes)
DATA_envolventes:
	defb 000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 8724  ................
	defb 00fh,00fh,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah	; 8734  ................
	defb 00ah,009h,009h,009h,009h,008h,008h,008h,007h,007h,005h,005h,000h,080h,00fh,00eh	; 8744  ................
	defb 00dh,00ch,00bh,00ah,008h,006h,004h,000h,080h,00fh,00dh,00bh,00ah,00ah,00ah,008h	; 8754  ................
	defb 000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh	; 8764  ................
	defb 00bh,00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h	; 8774  ................
	defb 006h,006h,005h,005h,004h,004h,003h,003h,000h,080h,00dh,00eh,00fh,00fh,00eh,00eh	; 8784  ................
	defb 00dh,00dh,00ch,00ch,00bh,00ah,009h,008h,080h,000h,00fh,080h,008h,00ch,00eh,00fh	; 8794  ................
	defb 080h,008h,00bh,00dh,00eh,00fh,00fh,00fh,00eh,00dh,00ch,00bh,00ah,080h,00fh,00fh	; 87a4  ................
	defb 00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; 87b4  ................
	defb 00bh,00bh,00bh,00bh,00bh,00ah,00ah,00ah,00ah,009h,009h,009h,009h,008h,008h,008h	; 87c4  ................
	defb 008h,007h,007h,007h,007h,006h,006h,006h,006h,005h,005h,005h,005h,004h,004h,004h	; 87d4  ................
	defb 004h,003h,003h,003h,003h,002h,002h,002h,002h,001h,080h,00ah,00ch,00eh,00fh,00fh	; 87e4  ................
	defb 00fh,00eh,00eh,00eh,00dh,00dh,00ch,080h,00fh,000h,080h,000h,00fh,00fh,00eh,00eh	; 87f4  ................
	defb 00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah,00ah,00ah	; 8804  ................
	defb 000h,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,009h,008h,008h,008h,008h,008h,008h	; 8814  ................
	defb 008h,008h,007h,007h,007h,000h,009h,009h,009h,009h,009h,009h,009h,009h,008h,008h	; 8824  ................
	defb 008h,007h,007h,007h,006h,006h,006h,005h,005h,005h,004h,004h,004h,003h,003h,002h	; 8834  ................
	defb 002h,001h,001h,000h,080h	; 8844

; ----------------------------------------------------------------------
; DATOS sonido_de_la_pausa: Su cabecera
;   0x8849..0x8859  (16 bytes)
DATA_sonido_de_la_pausa:
	defb 001h,005h,001h,00fh,004h,000h,000h,001h,000h,054h,088h,041h,0e8h,03dh,0eah,082h	; 8849  .........T.A.=..

; ----------------------------------------------------------------------
; DATOS sonidos_donde: 31 direcciones
;   0x8859..0x8897  (62 bytes)
DATA_sonidos_donde:
	defw 08897h	; 8859  -> DATA_sonido_00
	defw 093dfh	; 885b  -> DATA_sonido_01
	defw 088bah	; 885d  -> DATA_sonido_02
	defw 08fbdh	; 885f  -> DATA_sonido_03
	defw 08f28h	; 8861  -> DATA_sonido_04
	defw 090b3h	; 8863  -> DATA_sonido_05
	defw 092d8h	; 8865  -> DATA_sonido_06
	defw 09252h	; 8867  -> DATA_sonido_07
	defw 08bbch	; 8869  -> DATA_sonido_08
	defw 091ebh	; 886b  -> DATA_sonido_09
	defw 08cf5h	; 886d  -> DATA_sonido_0A
	defw 08d03h	; 886f  -> DATA_sonido_0B
	defw 08d1bh	; 8871  -> DATA_sonido_0C
	defw 08d34h	; 8873  -> DATA_sonido_0D
	defw 08d4fh	; 8875  -> DATA_sonido_0E
	defw 08d66h	; 8877  -> DATA_sonido_0F
	defw 08d96h	; 8879  -> DATA_sonido_10
	defw 08da8h	; 887b  -> DATA_sonido_11
	defw 08dc4h	; 887d  -> DATA_sonido_12
	defw 08ddah	; 887f  -> DATA_sonido_13
	defw 08df4h	; 8881  -> DATA_sonido_14
	defw 08e0eh	; 8883  -> DATA_sonido_15
	defw 08e3bh	; 8885  -> DATA_sonido_16
	defw 08e50h	; 8887  -> DATA_sonido_17
	defw 08e65h	; 8889  -> DATA_sonido_18
	defw 08e83h	; 888b  -> DATA_sonido_19
	defw 08e9dh	; 888d  -> DATA_sonido_1A
	defw 08ed6h	; 888f  -> DATA_sonido_1B
	defw 08f0bh	; 8891  -> DATA_sonido_1C
	defw 0953dh	; 8893  -> DATA_sonido_1D
	defw 0977ah	; 8895  -> DATA_sonido_1E

; ----------------------------------------------------------------------
; DATOS sonido_00: 0 voces: detras viene programa
;   0x8897..0x8898  (1 bytes)
DATA_sonido_00:
	defb 000h	; 8897

; ======================================================================
; CODIGO 0x8898..0x88ba  (34 bytes)
; ======================================================================


sonido_baja:		; El sonido 0 es esta rutina: baja el volumen poco a poco. Nadie lo pide
	ld ix,0ec10h		;8898   ; la primera voz
	ld de,00026h		;889c
	ld b,005h		;889f   ; las cinco voces
sonido_baja_voz:
	set 5,(ix+009h)		;88a1   ; los avisos de bajar
	set 4,(ix+009h)		;88a5   ; avisos: 0 tempo fino, 1 ya ha bajado, 3 tambores, 4 baja, 5 cambia el volumen, 6 y 7 resbala
	ld (ix+01ah),004h		;88a9   ; hasta volumen 4
	ld (ix+018h),020h		;88ad   ; un paso cada ocho cuadros
	ld (ix+019h),000h		;88b1   ; la cuenta de ese cambio
	add ix,de		;88b5
	djnz sonido_baja_voz		;88b7
	ret			;88b9

; ----------------------------------------------------------------------
; DATOS sonido_02: La música del final. Voces, cabecera de diez bytes para
;   cada una y partituras
;   0x88ba..0x8bbc  (770 bytes)
DATA_sonido_02:
	defb 003h,000h,001h,00eh,006h,000h,000h,001h,000h,0d9h,088h,001h,001h,00ch,006h,001h	; 88ba  ................
	defb 000h,001h,001h,064h,089h,002h,001h,00fh,002h,000h,000h,001h,002h,014h,08ah,096h	; 88ca  ...d............
	defb 091h,08dh,010h,002h,035h,0e5h,000h,000h,034h,000h,035h,000h,000h,035h,0e5h,000h	; 88da  ....5...4.5..5..
	defb 000h,034h,000h,035h,000h,000h,035h,0e5h,000h,000h,034h,000h,035h,000h,032h,0f5h	; 88ea  .4.5..5...4.5.2.
	defb 000h,0e7h,081h,010h,0deh,088h,035h,0e5h,034h,030h,035h,034h,030h,035h,034h,030h	; 88fa  ......5.40540540
	defb 037h,035h,030h,035h,034h,030h,037h,0e7h,035h,034h,032h,0e5h,035h,0e9h,000h,0f4h	; 890a  7505407.542.5...
	defb 035h,0e5h,034h,030h,035h,034h,030h,035h,034h,030h,037h,035h,030h,035h,034h,030h	; 891a  5.40540540750540
	defb 037h,0e7h,035h,034h,032h,0e5h,03ch,0fch,000h,0ebh,035h,0e3h,034h,032h,030h,037h	; 892a  7.542.<...5.4207
	defb 0e9h,000h,0e7h,034h,0f4h,000h,0e5h,032h,0fah,034h,0e5h,030h,035h,030h,037h,030h	; 893a  ...4...2.4.05070
	defb 035h,030h,034h,0e4h,030h,035h,030h,037h,030h,035h,030h,034h,030h,035h,030h,03ch	; 894a  504.05070504050<
	defb 0e9h,000h,0e5h,03ah,039h,03ah,0fah,080h,0dbh,088h,096h,091h,030h,0e5h,000h,000h	; 895a  ...:9:......0...
	defb 030h,000h,030h,000h,000h,030h,000h,000h,030h,000h,030h,000h,000h,030h,000h,000h	; 896a  0.0..0..0.0..0..
	defb 030h,000h,030h,000h,02eh,0f5h,000h,0e7h,030h,0e5h,000h,000h,030h,000h,030h,000h	; 897a  0.0.....0...0.0.
	defb 000h,030h,000h,000h,030h,000h,030h,000h,000h,030h,000h,000h,030h,000h,030h,000h	; 898a  .0..0.0..0..0.0.
	defb 03ah,0f5h,000h,0e7h,000h,0f1h,08ah,0ffh,035h,0e5h,034h,030h,037h,035h,030h,035h	; 899a  :.......5.407505
	defb 034h,030h,037h,035h,030h,035h,034h,030h,0e3h,037h,0e7h,035h,034h,032h,0e5h,035h	; 89aa  40750540.7.542.5
	defb 0e9h,000h,0e9h,000h,0e5h,000h,0f1h,035h,0e5h,034h,030h,037h,035h,030h,035h,034h	; 89ba  .......5.4075054
	defb 030h,037h,035h,030h,035h,034h,030h,0e3h,037h,0e7h,035h,034h,032h,0e5h,08ah,001h	; 89ca  0750540.7.542...
	defb 03ch,0ebh,000h,0e5h,000h,0ebh,035h,0e3h,034h,032h,030h,030h,0e9h,000h,0e7h,030h	; 89da  <.....5.4200...0
	defb 0f4h,000h,0e5h,02eh,0fah,000h,0e4h,034h,0e5h,030h,035h,030h,037h,030h,035h,030h	; 89ea  .......4.0507050
	defb 034h,0e4h,030h,035h,030h,037h,030h,035h,030h,034h,030h,035h,030h,03ch,0e9h,000h	; 89fa  4.05070504050<..
	defb 0e5h,03ah,039h,03ah,0f5h,000h,0e6h,080h,066h,089h,096h,091h,08dh,010h,006h,011h	; 8a0a  .:9:....f.......
	defb 0e5h,011h,090h,003h,094h,003h,030h,0e3h,000h,090h,001h,094h,000h,011h,0e5h,081h	; 8a1a  ......0.........
	defb 010h,019h,08ah,08dh,010h,002h,011h,0e5h,011h,090h,003h,094h,003h,030h,0e3h,000h	; 8a2a  .............0..
	defb 030h,000h,090h,001h,094h,000h,081h,010h,030h,08ah,08dh,010h,007h,011h,0e5h,011h	; 8a3a  0.......0.......
	defb 090h,003h,094h,003h,030h,0e3h,000h,090h,001h,094h,000h,011h,0e5h,081h,010h,047h	; 8a4a  ....0..........G
	defb 08ah,090h,003h,094h,002h,038h,0e3h,038h,038h,038h,035h,035h,035h,035h,094h,000h	; 8a5a  .....8.8885555..
	defb 090h,001h,08dh,010h,001h,08dh,011h,002h,018h,0e5h,018h,090h,003h,094h,003h,030h	; 8a6a  ...............0
	defb 0e3h,000h,090h,001h,094h,000h,018h,0e5h,081h,011h,072h,08ah,08dh,011h,002h,016h	; 8a7a  ..........r.....
	defb 016h,090h,003h,094h,003h,030h,0e3h,000h,090h,001h,094h,000h,016h,0e5h,081h,011h	; 8a8a  .....0..........
	defb 089h,08ah,08dh,011h,002h,015h,015h,090h,003h,094h,003h,030h,0e3h,000h,090h,001h	; 8a9a  ...........0....
	defb 094h,000h,015h,0e5h,081h,011h,09fh,08ah,081h,010h,0d7h,08ah,016h,016h,090h,003h	; 8aaa  ................
	defb 094h,003h,030h,0e3h,000h,090h,001h,094h,000h,011h,0e5h,013h,014h,090h,003h,094h	; 8aba  ..0.............
	defb 003h,030h,0e3h,000h,090h,001h,094h,000h,016h,0e5h,080h,06fh,08ah,016h,0e7h,090h	; 8aca  .0.........o....
	defb 003h,094h,003h,030h,0e3h,000h,090h,001h,094h,000h,016h,0e7h,090h,003h,094h,003h	; 8ada  ...0............
	defb 030h,0e3h,000h,090h,001h,094h,000h,016h,0e7h,08dh,010h,002h,011h,0e5h,011h,090h	; 8aea  0...............
	defb 003h,094h,003h,030h,0e3h,000h,090h,001h,094h,000h,011h,0e5h,081h,010h,0f6h,08ah	; 8afa  ...0............
	defb 08dh,010h,002h,018h,0e5h,018h,090h,003h,094h,003h,030h,0e3h,000h,090h,001h,094h	; 8b0a  ..........0.....
	defb 000h,018h,0e5h,081h,010h,00dh,08bh,08dh,010h,002h,016h,0e5h,016h,090h,003h,094h	; 8b1a  ................
	defb 003h,030h,0e3h,000h,090h,001h,094h,000h,016h,0e5h,081h,010h,024h,08bh,016h,0e5h	; 8b2a  .0..........$...
	defb 016h,090h,003h,094h,003h,030h,0e3h,000h,090h,001h,094h,000h,016h,0e5h,016h,015h	; 8b3a  .....0..........
	defb 090h,003h,094h,003h,030h,0e3h,000h,030h,000h,094h,000h,090h,001h,08dh,010h,002h	; 8b4a  ....0..0........
	defb 011h,0e5h,011h,090h,003h,094h,003h,030h,0e3h,000h,090h,001h,094h,000h,011h,0e5h	; 8b5a  .......0........
	defb 081h,010h,05ah,08bh,08dh,010h,002h,018h,018h,090h,003h,094h,003h,030h,0e3h,000h	; 8b6a  ..Z..........0..
	defb 090h,001h,094h,000h,018h,0e5h,081h,010h,071h,08bh,08dh,010h,002h,016h,016h,090h	; 8b7a  ........q.......
	defb 003h,094h,003h,030h,0e3h,000h,090h,001h,094h,000h,016h,0e5h,081h,010h,087h,08bh	; 8b8a  ...0............
	defb 016h,016h,090h,003h,094h,003h,030h,0e3h,000h,090h,001h,094h,000h,013h,0e5h,014h	; 8b9a  ......0.........
	defb 090h,003h,094h,002h,035h,0e3h,035h,035h,035h,035h,035h,090h,001h,094h,000h,080h	; 8baa  ....5.55555.....
	defb 016h,08ah	; 8bba

; ----------------------------------------------------------------------
; DATOS sonido_08: La música del taller y de la clave. Voces, cabecera de diez
;   bytes para cada una y partituras
;   0x8bbc..0x8cf5  (313 bytes)
DATA_sonido_08:
	defb 003h,000h,001h,00fh,006h,000h,000h,001h,000h,0dbh,08bh,001h,001h,00bh,006h,000h	; 8bbc  ................
	defb 000h,001h,001h,023h,08ch,002h,003h,00dh,002h,001h,000h,001h,002h,06dh,08ch,096h	; 8bcc  ...#.........m..
	defb 0abh,08dh,010h,004h,011h,0e7h,000h,011h,000h,011h,000h,000h,01bh,0e5h,01dh,000h	; 8bdc  ................
	defb 0e7h,011h,000h,0e5h,011h,0e7h,000h,0e5h,011h,0e7h,000h,0f4h,081h,010h,0e0h,08bh	; 8bec  ................
	defb 018h,0e9h,018h,018h,018h,017h,017h,0e7h,016h,0e9h,016h,0f4h,011h,0e7h,000h,011h	; 8bfc  ................
	defb 000h,011h,000h,000h,01bh,0e5h,01dh,000h,0e7h,011h,000h,0e5h,011h,0e7h,000h,0e5h	; 8c0c  ................
	defb 011h,0e7h,000h,0f4h,080h,0ddh,08bh,096h,0abh,000h,0f1h,08dh,010h,004h,011h,0e7h	; 8c1c  ................
	defb 000h,011h,000h,011h,000h,000h,01bh,0e5h,01dh,000h,0e7h,011h,000h,0e5h,011h,0e7h	; 8c2c  ................
	defb 000h,0e5h,011h,0e7h,000h,0f4h,081h,010h,02ah,08ch,018h,0e9h,018h,018h,018h,017h	; 8c3c  ........*.......
	defb 017h,0e7h,016h,0e9h,016h,0f4h,011h,0e7h,000h,011h,000h,011h,000h,000h,01bh,0e5h	; 8c4c  ................
	defb 01dh,000h,0e7h,011h,000h,0e5h,011h,0e7h,000h,0e5h,011h,0e7h,000h,0f4h,080h,027h	; 8c5c  ...............'
	defb 08ch,096h,0abh,094h,003h,018h,0e3h,000h,0f1h,094h,000h,08ah,0feh,090h,002h,016h	; 8c6c  ................
	defb 0e7h,090h,003h,08ah,002h,094h,003h,029h,0e3h,000h,0f1h,094h,000h,08ah,0feh,090h	; 8c7c  .......)........
	defb 002h,016h,0e7h,016h,090h,003h,08ah,002h,094h,003h,018h,0e3h,000h,0f1h,094h,000h	; 8c8c  ................
	defb 094h,003h,029h,0e3h,000h,0f1h,094h,000h,094h,003h,018h,0e3h,000h,0f1h,094h,000h	; 8c9c  ..).............
	defb 08ah,0feh,090h,002h,016h,0e7h,090h,003h,08ah,002h,094h,003h,018h,0e3h,000h,0f1h	; 8cac  ................
	defb 094h,000h,094h,003h,029h,0e3h,000h,0e3h,094h,000h,094h,003h,018h,0e3h,000h,0f1h	; 8cbc  ....)...........
	defb 094h,000h,094h,003h,018h,0e3h,000h,0f1h,094h,000h,000h,0e5h,094h,003h,018h,0e3h	; 8ccc  ................
	defb 000h,0f1h,094h,000h,094h,003h,029h,0e3h,000h,0f1h,094h,000h,08ah,0feh,090h,002h	; 8cdc  ......).........
	defb 016h,0e7h,08ah,003h,090h,002h,080h,06fh,08ch	; 8cec  .......o.

; ----------------------------------------------------------------------
; DATOS sonido_0A: Moverse por un menú. Voces, cabecera de diez bytes para
;   cada una y partituras
;   0x8cf5..0x8d03  (14 bytes)
DATA_sonido_0A:
	defb 001h,004h,001h,00fh,002h,000h,012h,001h,001h,000h,08dh,02ch,0e2h,082h	; 8cf5  ...........,..

; ----------------------------------------------------------------------
; DATOS sonido_0B: Un efecto que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x8d03..0x8d1b  (24 bytes)
DATA_sonido_0B:
	defb 001h,004h,001h,00fh,002h,000h,012h,001h,001h,00eh,08dh,093h,086h,040h,094h,004h	; 8d03  .............@..
	defb 02ch,0e3h,089h,001h,095h,011h,08dh,082h	; 8d13  ,.......

; ----------------------------------------------------------------------
; DATOS sonido_0C: Error. Voces, cabecera de diez bytes para cada una y
;   partituras
;   0x8d1b..0x8d34  (25 bytes)
DATA_sonido_0C:
	defb 001h,004h,001h,00eh,002h,000h,012h,002h,001h,026h,08dh,08fh,001h,08dh,010h,00fh	; 8d1b  .........&......
	defb 094h,081h,00dh,0e1h,081h,010h,02bh,08dh,082h	; 8d2b  ......+..

; ----------------------------------------------------------------------
; DATOS sonido_0D: El rayo. Voces, cabecera de diez bytes para cada una y
;   partituras
;   0x8d34..0x8d4f  (27 bytes)
DATA_sonido_0D:
	defb 001h,004h,003h,00fh,002h,000h,012h,001h,001h,03fh,08dh,08fh,002h,08dh,010h,008h	; 8d34  .........?......
	defb 094h,051h,011h,0e1h,089h,004h,081h,010h,044h,08dh,082h	; 8d44  .Q......D..

; ----------------------------------------------------------------------
; DATOS sonido_0E: Disparo o golpe. Voces, cabecera de diez bytes para cada
;   una y partituras
;   0x8d4f..0x8d66  (23 bytes)
DATA_sonido_0E:
	defb 001h,004h,003h,00fh,002h,000h,012h,001h,001h,05ah,08dh,093h,086h,080h,094h,002h	; 8d4f  .........Z......
	defb 014h,0e3h,016h,095h,05dh,08dh,082h	; 8d5f

; ----------------------------------------------------------------------
; DATOS sonido_0F: Nivel nuevo. Voces, cabecera de diez bytes para cada una y
;   partituras
;   0x8d66..0x8d96  (48 bytes)
DATA_sonido_0F:
	defb 004h,003h,000h,004h,000h,003h,061h,00fh,004h,000h,0fch,002h,000h,07fh,08dh,004h	; 8d66  ......a.........
	defb 041h,00fh,004h,000h,0fch,002h,001h,08bh,08dh,038h,0e6h,038h,0e4h,03ch,03ah,038h	; 8d76  A........8.8.<:8
	defb 03ch,041h,03fh,0e8h,082h,035h,0e6h,0e4h,035h,036h,036h,038h,038h,03ch,0e8h,082h	; 8d86  <A?..5..56688<..

; ----------------------------------------------------------------------
; DATOS sonido_10: Un efecto que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x8d96..0x8da8  (18 bytes)
DATA_sonido_10:
	defb 001h,004h,003h,00fh,002h,000h,012h,001h,001h,0a1h,08dh,08fh,001h,094h,004h,044h	; 8d96  ...............D
	defb 0ebh,082h	; 8da6

; ----------------------------------------------------------------------
; DATOS sonido_11: Salto. Voces, cabecera de diez bytes para cada una y
;   partituras
;   0x8da8..0x8dc4  (28 bytes)
DATA_sonido_11:
	defb 001h,004h,003h,00fh,002h,000h,012h,001h,001h,0b3h,08dh,08fh,00ah,094h,081h,011h	; 8da8  ................
	defb 0e3h,093h,086h,090h,035h,0e1h,089h,001h,095h,0bch,08dh,082h	; 8db8  ....5.......

; ----------------------------------------------------------------------
; DATOS sonido_12: Explosión pequeña. Voces, cabecera de diez bytes para cada
;   una y partituras
;   0x8dc4..0x8dda  (22 bytes)
DATA_sonido_12:
	defb 001h,004h,003h,00fh,002h,000h,000h,001h,001h,0cfh,08dh,08fh,00ah,094h,081h,011h	; 8dc4  ................
	defb 0e3h,094h,081h,012h,0e7h,082h	; 8dd4

; ----------------------------------------------------------------------
; DATOS sonido_13: Un efecto que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x8dda..0x8df4  (26 bytes)
DATA_sonido_13:
	defb 001h,004h,003h,00fh,002h,000h,000h,001h,001h,0e5h,08dh,08fh,00ah,093h,086h,060h	; 8dda  ...............`
	defb 094h,002h,00dh,0e1h,01dh,025h,095h,0eah,08dh,082h	; 8dea  .....%....

; ----------------------------------------------------------------------
; DATOS sonido_14: Un efecto que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x8df4..0x8e0e  (26 bytes)
DATA_sonido_14:
	defb 001h,004h,003h,00fh,002h,000h,000h,001h,001h,0ffh,08dh,08fh,00ah,093h,086h,020h	; 8df4  ............... 
	defb 094h,002h,00dh,0e1h,01dh,025h,095h,004h,08eh,082h	; 8e04  .....%....

; ----------------------------------------------------------------------
; DATOS sonido_15: Explosión grande. Voces, cabecera de diez bytes para cada
;   una y partituras
;   0x8e0e..0x8e3b  (45 bytes)
DATA_sonido_15:
	defb 001h,004h,003h,00fh,002h,000h,006h,001h,001h,019h,08eh,08fh,00ah,08dh,010h,005h	; 8e0e  ................
	defb 094h,002h,00dh,0e1h,01dh,025h,094h,002h,029h,031h,081h,010h,01eh,08eh,000h,0e1h	; 8e1e  .....%..)1......
	defb 093h,086h,010h,094h,002h,00dh,0e1h,01dh,025h,095h,031h,08eh,082h	; 8e2e  ........%.1..

; ----------------------------------------------------------------------
; DATOS sonido_16: Elegir o coger un premio. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x8e3b..0x8e50  (21 bytes)
DATA_sonido_16:
	defb 001h,004h,001h,00dh,002h,000h,012h,001h,001h,046h,08eh,093h,088h,050h,025h,0e2h	; 8e3b  .........F...P%.
	defb 038h,095h,049h,08eh,082h	; 8e4b

; ----------------------------------------------------------------------
; DATOS sonido_17: Un efecto que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x8e50..0x8e65  (21 bytes)
DATA_sonido_17:
	defb 001h,004h,001h,00fh,000h,000h,000h,001h,001h,05bh,08eh,087h,00ch,093h,00fh,030h	; 8e50  .........[.....0
	defb 094h,086h,038h,0f2h,082h	; 8e60

; ----------------------------------------------------------------------
; DATOS sonido_18: Un efecto que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x8e65..0x8e83  (30 bytes)
DATA_sonido_18:
	defb 001h,004h,002h,00fh,002h,000h,012h,002h,001h,070h,08eh,087h,006h,093h,00fh,050h	; 8e65  .........p.....P
	defb 025h,0e1h,095h,075h,08eh,093h,082h,040h,025h,0e1h,095h,07dh,08eh,082h	; 8e75  %..u...@%..}..

; ----------------------------------------------------------------------
; DATOS sonido_19: Un efecto que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x8e83..0x8e9d  (26 bytes)
DATA_sonido_19:
	defb 001h,004h,001h,00fh,002h,000h,012h,003h,001h,08eh,08eh,08dh,010h,008h,094h,002h	; 8e83  ................
	defb 041h,0e1h,050h,089h,0feh,081h,010h,091h,08eh,082h	; 8e93  A.P.......

; ----------------------------------------------------------------------
; DATOS sonido_1A: La primera pantalla. Voces, cabecera de diez bytes para
;   cada una y partituras
;   0x8e9d..0x8ed6  (57 bytes)
DATA_sonido_1A:
	defb 003h,004h,001h,00fh,002h,000h,012h,002h,000h,0bch,08eh,002h,001h,00fh,002h,000h	; 8e9d  ................
	defb 012h,002h,001h,0c4h,08eh,003h,001h,00fh,002h,000h,012h,002h,002h,0cdh,08eh,031h	; 8ead  ...............1
	defb 0e3h,035h,038h,031h,035h,038h,082h,000h,0e3h,020h,01dh,019h,020h,01dh,03dh,082h	; 8ebd  .58158... .. .=.
	defb 014h,0e3h,00dh,011h,014h,00dh,011h,014h,086h	; 8ecd  .........

; ----------------------------------------------------------------------
; DATOS sonido_1B: Un efecto que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x8ed6..0x8f0b  (53 bytes)
DATA_sonido_1B:
	defb 001h,004h,003h,00fh,001h,000h,000h,001h,001h,0e1h,08eh,08fh,001h,094h,083h,019h	; 8ed6  ................
	defb 0e1h,020h,0e4h,000h,0e8h,094h,003h,025h,0e1h,02ch,0e4h,000h,0e8h,094h,003h,022h	; 8ee6  . .....%.,....."
	defb 0e1h,02ah,0e4h,000h,0e8h,094h,003h,020h,0e1h,028h,0e4h,000h,0e8h,094h,003h,01dh	; 8ef6  .*..... .(......
	defb 0e1h,024h,0e4h,000h,082h	; 8f06

; ----------------------------------------------------------------------
; DATOS sonido_1C: Un efecto que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x8f0b..0x8f28  (29 bytes)
DATA_sonido_1C:
	defb 001h,004h,003h,00fh,002h,000h,000h,001h,001h,016h,08fh,08fh,001h,08dh,010h,00ah	; 8f0b  ................
	defb 094h,081h,014h,0e3h,094h,081h,00dh,0e3h,081h,010h,01bh,08fh,082h	; 8f1b  .............

; ----------------------------------------------------------------------
; DATOS sonido_04: La música de la derrota. Voces, cabecera de diez bytes para
;   cada una y partituras
;   0x8f28..0x8fbd  (149 bytes)
DATA_sonido_04:
	defb 003h,000h,001h,00dh,007h,000h,000h,002h,000h,047h,08fh,001h,001h,00ch,004h,000h	; 8f28  .........G......
	defb 000h,002h,001h,071h,08fh,002h,001h,00eh,009h,001h,000h,002h,002h,09dh,08fh,096h	; 8f38  ...q............
	defb 0cdh,08dh,010h,00ah,013h,0e5h,01ah,021h,01ah,013h,01ah,021h,01ah,013h,0e5h,01ah	; 8f48  .......!...!....
	defb 021h,01ah,013h,01ah,021h,01ah,01bh,022h,029h,022h,027h,022h,01bh,022h,029h,022h	; 8f58  !...!..")"'".")"
	defb 027h,022h,08ah,0ffh,081h,010h,04ch,08fh,082h,096h,0cdh,000h,0f1h,08dh,010h,00ah	; 8f68  '"....L.........
	defb 013h,0e5h,01ah,021h,01ah,013h,01ah,021h,01ah,013h,0e5h,01ah,021h,01ah,013h,01ah	; 8f78  ...!...!....!...
	defb 021h,01ah,01bh,022h,029h,022h,027h,022h,01bh,022h,029h,022h,027h,022h,08ah,0ffh	; 8f88  !..")"'".")"'"..
	defb 081h,010h,078h,08fh,082h,096h,0cdh,039h,0edh,035h,0f6h,08ah,0ffh,039h,0edh,000h	; 8f98  ..x....9.5...9..
	defb 0e5h,08ah,0ffh,037h,0fbh,039h,0edh,08ah,0ffh,035h,087h,00ah,093h,087h,006h,039h	; 8fa8  ...7.9...5.....9
	defb 000h,0e5h,037h,0fbh,082h	; 8fb8

; ----------------------------------------------------------------------
; DATOS sonido_03: La música del mapa. Voces, cabecera de diez bytes para cada
;   una y partituras
;   0x8fbd..0x90b3  (246 bytes)
DATA_sonido_03:
	defb 003h,000h,001h,00dh,001h,000h,000h,002h,000h,0dch,08fh,001h,001h,00bh,001h,001h	; 8fbd  ................
	defb 000h,002h,001h,00fh,090h,002h,001h,00eh,004h,000h,000h,002h,002h,044h,090h,096h	; 8fcd  .............D..
	defb 0c8h,02eh,0e7h,035h,034h,033h,0e5h,02eh,0e7h,031h,0e5h,035h,0e7h,034h,033h,02eh	; 8fdd  ...543...1.5.43.
	defb 035h,034h,033h,0e5h,031h,0e7h,038h,037h,036h,0e5h,035h,034h,02eh,0e9h,030h,031h	; 8fed  543.1.876.54..01
	defb 032h,02eh,0e7h,035h,034h,033h,0e5h,02eh,0e7h,031h,0e5h,035h,0e7h,034h,033h,080h	; 8ffd  2..543...1.5.43.
	defb 0deh,08fh,096h,0c8h,000h,0f1h,02eh,0e7h,035h,034h,033h,0e5h,02eh,0e7h,031h,0e5h	; 900d  ........543...1.
	defb 035h,0e7h,034h,033h,02eh,035h,034h,033h,0e5h,031h,0e7h,038h,037h,036h,0e5h,035h	; 901d  5.43.543.1.876.5
	defb 034h,02eh,0e9h,030h,031h,032h,02eh,0e7h,035h,034h,033h,0e5h,02eh,0e7h,031h,0e5h	; 902d  4..012..543...1.
	defb 035h,0e7h,034h,033h,080h,013h,090h,096h,0c8h,097h,084h,090h,016h,0e7h,016h,016h	; 903d  5.43............
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,0e5h,019h,0e7h,000h,0e5h,019h,0e7h	; 904d  ................
	defb 019h,0e5h,013h,014h,015h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; 905d  ................
	defb 016h,016h,016h,016h,016h,016h,0e7h,016h,016h,016h,016h,016h,016h,0e5h,016h,016h	; 906d  ................
	defb 0e3h,016h,016h,016h,080h,046h,090h,020h,064h,020h,064h,020h,064h,020h,064h,020h	; 907d  .....F. d d d d 
	defb 064h,020h,064h,064h,020h,064h,020h,020h,064h,020h,020h,020h,064h,020h,020h,020h	; 908d  d dd d  d   d   
	defb 064h,020h,020h,020h,064h,020h,020h,020h,064h,020h,020h,064h,020h,064h,020h,064h	; 909d  d   d   d  d d d
	defb 020h,020h,064h,064h,064h,064h	; 90ad

; ----------------------------------------------------------------------
; DATOS sonido_05: Una música que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x90b3..0x91eb  (312 bytes)
DATA_sonido_05:
	defb 003h,000h,001h,00eh,004h,000h,000h,002h,000h,0d2h,090h,001h,001h,00ch,004h,000h	; 90b3  ................
	defb 000h,002h,001h,00eh,091h,002h,001h,00fh,002h,000h,000h,002h,002h,04fh,091h,096h	; 90c3  .............O..
	defb 0cdh,08dh,010h,004h,08dh,011h,002h,031h,0e4h,031h,02fh,031h,000h,031h,000h,02dh	; 90d3  .......1.1/1.1.-
	defb 000h,031h,02ch,000h,02ch,02dh,02fh,081h,011h,0dah,090h,08dh,011h,002h,02ch,02ch	; 90e3  .1,.,-/.......,,
	defb 02ah,02ch,000h,02ch,000h,028h,000h,02ch,027h,000h,027h,028h,02ah,081h,011h,0f1h	; 90f3  *,.,.(.,'.'(*...
	defb 090h,092h,0c3h,091h,081h,010h,0d7h,090h,080h,0d4h,090h,096h,0cdh,08dh,010h,002h	; 9103  ................
	defb 000h,0fch,000h,000h,000h,08dh,011h,002h,036h,0e4h,000h,038h,034h,000h,038h,000h	; 9113  ........6..84.8.
	defb 033h,000h,038h,031h,000h,02fh,030h,031h,081h,011h,01bh,091h,08dh,011h,002h,031h	; 9123  3.81./01.......1
	defb 000h,033h,02fh,000h,033h,000h,02eh,000h,033h,02ch,000h,02ah,02bh,02ch,081h,011h	; 9133  .3/.3...3,.*+,..
	defb 032h,091h,092h,0c7h,091h,081h,010h,013h,091h,080h,010h,091h,096h,0cdh,08dh,010h	; 9143  2...............
	defb 004h,019h,0e4h,019h,019h,090h,003h,094h,003h,030h,0e2h,000h,090h,001h,094h,000h	; 9153  .........0......
	defb 019h,0e4h,019h,019h,019h,019h,090h,003h,094h,003h,030h,0e2h,000h,090h,001h,094h	; 9163  ..........0.....
	defb 000h,019h,0e4h,019h,090h,003h,094h,003h,030h,030h,030h,090h,001h,094h,000h,092h	; 9173  ........000.....
	defb 0c9h,091h,081h,010h,054h,091h,08dh,010h,00ch,019h,025h,019h,090h,003h,094h,003h	; 9183  ....T.....%.....
	defb 030h,0e2h,000h,090h,001h,094h,000h,025h,0e4h,019h,019h,025h,019h,090h,003h,094h	; 9193  0......%...%....
	defb 003h,030h,0e2h,000h,090h,001h,094h,000h,025h,0e4h,019h,090h,003h,094h,003h,030h	; 91a3  .0......%......0
	defb 030h,030h,090h,001h,094h,000h,092h,0cdh,091h,081h,010h,08ch,091h,080h,051h,091h	; 91b3  00............Q.
	defb 0fdh,000h,003h,000h,0fdh,003h,005h,000h,0fbh,000h,002h,000h,0fbh,000h,005h,000h	; 91c3  ................
	defb 0fbh,000h,008h,000h,0fbh,000h,020h,020h,020h,064h,020h,020h,020h,020h,020h,064h	; 91d3  ......   d     d
	defb 020h,020h,064h,064h,064h,000h,0d9h,091h	; 91e3    ddd...

; ----------------------------------------------------------------------
; DATOS sonido_09: Otra música que nadie pide. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x91eb..0x9252  (103 bytes)
DATA_sonido_09:
	defb 003h,000h,001h,00eh,004h,000h,00ch,001h,000h,00ah,092h,001h,001h,00ch,004h,000h	; 91eb  ................
	defb 000h,001h,001h,023h,092h,002h,001h,00fh,002h,000h,000h,001h,002h,039h,092h,096h	; 91fb  ...#.........9..
	defb 0c8h,02dh,0e5h,000h,02dh,02fh,0e7h,02fh,032h,032h,034h,034h,032h,0ebh,039h,0e7h	; 920b  .-..-/./22442.9.
	defb 037h,032h,0e5h,034h,0f2h,036h,0ebh,082h,096h,0c8h,02ah,0e5h,000h,02ah,02ch,0e7h	; 921b  72.4.6....*..*,.
	defb 02ch,02eh,02eh,030h,030h,088h,005h,08ah,0feh,02dh,0eeh,000h,0e8h,082h,096h,0c8h	; 922b  ,..00....-......
	defb 021h,0e5h,039h,021h,021h,039h,021h,039h,01fh,02bh,01fh,01fh,02bh,01fh,02bh,037h	; 923b  !.9!!9!9.+..+.+7
	defb 026h,0ebh,088h,004h,021h,026h,082h	; 924b

; ----------------------------------------------------------------------
; DATOS sonido_07: La música del menú. Voces, cabecera de diez bytes para cada
;   una y partituras
;   0x9252..0x92d8  (134 bytes)
DATA_sonido_07:
	defb 003h,000h,001h,00fh,009h,000h,000h,002h,000h,071h,092h,001h,001h,00ch,009h,001h	; 9252  .........q......
	defb 000h,002h,001h,08dh,092h,002h,001h,00fh,002h,000h,000h,002h,002h,0abh,092h,096h	; 9262  ................
	defb 0cdh,000h,0ebh,000h,0f4h,000h,0e5h,029h,0ebh,027h,026h,027h,01dh,0e3h,029h,0f5h	; 9272  .......).'&'..).
	defb 000h,0e3h,027h,0ebh,026h,027h,000h,0e5h,080h,073h,092h,096h,0cdh,000h,0f1h,000h	; 9282  ..'.&'...s......
	defb 0ebh,000h,0f4h,000h,0e5h,029h,0ebh,027h,026h,027h,01dh,0e3h,029h,0f5h,000h,0e3h	; 9292  .....).'&'..)...
	defb 027h,0ebh,026h,027h,000h,0e5h,080h,091h,092h,096h,0cdh,08dh,010h,013h,011h,0e5h	; 92a2  '.&'............
	defb 011h,090h,003h,094h,003h,029h,0e3h,000h,094h,000h,090h,001h,011h,0e5h,081h,010h	; 92b2  .....)..........
	defb 0b0h,092h,090h,003h,094h,002h,03ah,0e3h,03ah,03ah,000h,035h,000h,035h,035h,094h	; 92c2  ......:.::.5.55.
	defb 000h,090h,001h,080h,0adh,092h	; 92d2

; ----------------------------------------------------------------------
; DATOS sonido_06: La música de los combates. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x92d8..0x93df  (263 bytes)
DATA_sonido_06:
	defb 003h,000h,001h,00dh,006h,000h,000h,002h,000h,0f7h,092h,001h,001h,00bh,00ah,001h	; 92d8  ................
	defb 000h,002h,001h,021h,093h,002h,001h,00fh,002h,000h,000h,002h,002h,04dh,093h,036h	; 92e8  ...!.........M.6
	defb 0e2h,037h,038h,0f5h,000h,0e2h,037h,0ebh,036h,035h,038h,037h,036h,035h,08dh,010h	; 92f8  .78...7.658765..
	defb 008h,011h,0e3h,000h,011h,000h,014h,000h,013h,000h,011h,000h,011h,000h,016h,000h	; 9308  ................
	defb 014h,000h,081h,010h,009h,093h,080h,0f7h,092h,036h,0e2h,037h,038h,0f5h,000h,0e2h	; 9318  .........6.78...
	defb 037h,0ebh,036h,035h,000h,0f1h,038h,0ebh,037h,036h,035h,0f4h,000h,0e3h,08dh,010h	; 9328  7.65..8.765.....
	defb 008h,088h,002h,011h,0e5h,011h,014h,013h,011h,011h,016h,014h,081h,010h,039h,093h	; 9338  ..............9.
	defb 088h,00ah,080h,021h,093h,08dh,010h,002h,08dh,011h,003h,011h,0e5h,011h,090h,003h	; 9348  ...!............
	defb 094h,003h,029h,0e3h,000h,090h,001h,094h,000h,013h,0e5h,011h,011h,090h,003h,094h	; 9358  ..).............
	defb 003h,029h,0e3h,000h,090h,001h,094h,000h,014h,0e5h,081h,011h,053h,093h,011h,0e5h	; 9368  .)..........S...
	defb 011h,090h,003h,094h,003h,029h,0e3h,000h,090h,001h,094h,000h,013h,0e5h,011h,090h	; 9378  .....)..........
	defb 003h,094h,003h,029h,0e3h,000h,029h,000h,029h,000h,090h,001h,094h,000h,081h,010h	; 9388  ...)..).).......
	defb 050h,093h,08dh,010h,007h,000h,0e7h,090h,003h,094h,003h,029h,0e3h,000h,094h,000h	; 9398  P..........)....
	defb 000h,000h,081h,010h,09dh,093h,094h,002h,03ah,03ah,03ah,03ah,035h,000h,029h,000h	; 93a8  ........::::5.).
	defb 094h,000h,08dh,010h,007h,000h,0e7h,094h,003h,029h,0e3h,000h,094h,000h,000h,000h	; 93b8  .........)......
	defb 081h,010h,0bdh,093h,090h,003h,094h,002h,03ah,03ah,035h,035h,02eh,02eh,029h,029h	; 93c8  ........::55..))
	defb 090h,001h,094h,000h,080h,04dh,093h	; 93d8

; ----------------------------------------------------------------------
; DATOS sonido_01: La música del título. Voces, cabecera de diez bytes para
;   cada una y partituras
;   0x93df..0x953d  (350 bytes)
DATA_sonido_01:
	defb 003h,000h,001h,00ch,007h,001h,000h,001h,000h,0feh,093h,001h,001h,00ch,002h,000h	; 93df  ................
	defb 00ch,001h,001h,055h,094h,002h,001h,00fh,004h,000h,000h,001h,002h,008h,095h,096h	; 93ef  ...U............
	defb 0aah,025h,0ebh,02ch,02bh,0f6h,000h,0e5h,025h,027h,028h,02ah,0ebh,031h,02fh,02ch	; 93ff  .%.,+...%'(*.1/,
	defb 033h,0e7h,02ch,0e5h,034h,0e7h,02ch,0e5h,036h,02ch,038h,0e7h,02ch,036h,034h,0e5h	; 940f  3.,.4.,.6,8.,64.
	defb 000h,033h,0e7h,02ch,0e5h,034h,0e7h,02ch,0e5h,036h,02ch,038h,0e7h,02ch,036h,034h	; 941f  .3.,.4.,.6,8.,64
	defb 0e5h,000h,034h,033h,000h,034h,000h,031h,033h,034h,036h,0e7h,034h,033h,031h,034h	; 942f  ..43.4.1346.4314
	defb 0ebh,033h,031h,030h,02fh,02eh,02dh,0ech,000h,0e8h,0e4h,02ah,0e7h,02ch,0ebh,027h	; 943f  .310/.-....*.,.'
	defb 0f4h,000h,0e7h,080h,000h,094h,096h,0aah,08dh,010h,007h,031h,0e5h,033h,08ah,003h	; 944f  ...........1.3..
	defb 090h,003h,094h,003h,020h,0e3h,000h,090h,001h,094h,000h,08ah,0fdh,038h,0e5h,034h	; 945f  .... ........8.4
	defb 08ah,003h,090h,003h,094h,003h,020h,0e3h,000h,08ah,0fdh,090h,001h,094h,000h,031h	; 946f  ...... ........1
	defb 0e5h,033h,081h,010h,05ah,094h,031h,0e5h,033h,08ah,003h,090h,003h,094h,003h,020h	; 947f  .3..Z.1.3...... 
	defb 0e3h,000h,090h,001h,094h,000h,08ah,0fdh,038h,0e5h,034h,08ah,003h,090h,003h,094h	; 948f  ........8.4.....
	defb 003h,020h,0e3h,000h,020h,000h,08ah,0fdh,090h,001h,094h,000h,033h,0e5h,08dh,010h	; 949f  . .. .......3...
	defb 007h,031h,0e5h,033h,08ah,003h,090h,003h,094h,003h,020h,0e3h,000h,090h,001h,094h	; 94af  .1.3...... .....
	defb 000h,08ah,0fdh,038h,0e5h,034h,08ah,003h,090h,003h,094h,003h,020h,0e3h,000h,08ah	; 94bf  ...8.4...... ...
	defb 0fdh,090h,001h,094h,000h,031h,0e5h,033h,081h,010h,0b0h,094h,031h,0e5h,08ah,003h	; 94cf  .....1.3....1...
	defb 090h,003h,094h,003h,020h,0e3h,000h,020h,000h,08ah,0fdh,090h,001h,094h,000h,038h	; 94df  .... .. .......8
	defb 0e5h,08ah,003h,090h,003h,094h,002h,02ch,0e3h,000h,029h,029h,029h,029h,025h,020h	; 94ef  .......,..))))% 
	defb 090h,001h,094h,000h,08ah,0fdh,080h,057h,094h,096h,0aah,08dh,010h,004h,019h,0e5h	; 94ff  .......W........
	defb 019h,000h,019h,000h,014h,015h,017h,081h,010h,00dh,095h,01eh,01eh,000h,01eh,000h	; 950f  ................
	defb 019h,01ah,01ch,01eh,01eh,000h,01eh,000h,019h,01ah,01ch,020h,020h,000h,020h,000h	; 951f  ...........  . .
	defb 01bh,01ch,01eh,020h,020h,000h,020h,000h,01bh,01ch,01eh,080h,00ah,095h	; 952f  ...  . .......

; ----------------------------------------------------------------------
; DATOS sonido_1D: La música del último combate. Voces, cabecera de diez bytes
;   para cada una y partituras
;   0x953d..0x977a  (573 bytes)
DATA_sonido_1D:
	defb 003h,000h,001h,00fh,006h,000h,000h,002h,000h,05ch,095h,001h,001h,00dh,006h,001h	; 953d  .........\......
	defb 000h,002h,001h,000h,096h,002h,001h,00fh,003h,000h,000h,002h,002h,0a6h,096h,096h	; 954d  ................
	defb 0cdh,025h,0e3h,000h,0e5h,02ch,0e3h,000h,0e5h,02eh,0e3h,000h,0e5h,02fh,0e3h,02eh	; 955d  .%...,......./..
	defb 02ch,02fh,000h,031h,000h,025h,000h,0e5h,02ch,0e3h,000h,0e5h,02eh,0e3h,000h,0e5h	; 956d  ,/.1.%..,.......
	defb 02fh,0e3h,02eh,02ch,02ah,0e5h,000h,025h,0e3h,000h,0e5h,02ch,0e3h,000h,0e5h,02eh	; 957d  /..,*..%...,....
	defb 0e3h,000h,0e5h,02fh,0e3h,02eh,02ch,02fh,000h,031h,000h,025h,000h,0e5h,02ch,0e3h	; 958d  .../..,/.1.%..,.
	defb 000h,0e5h,02fh,0e3h,000h,0e5h,02eh,0e3h,000h,0e5h,02ch,0e3h,000h,02ah,000h,089h	; 959d  ../.......,..*..
	defb 0feh,025h,000h,0e5h,02ch,0e3h,000h,0e5h,02eh,0e3h,000h,0e5h,02fh,0e3h,02eh,02ch	; 95ad  .%..,......./..,
	defb 02fh,000h,031h,000h,025h,000h,0e5h,02ch,0e3h,000h,0e5h,02eh,0e3h,000h,0e5h,02fh	; 95bd  /.1.%..,......./
	defb 0e3h,02eh,02ch,02ah,0e5h,000h,025h,0e3h,000h,0e5h,02ch,0e3h,000h,0e5h,02eh,0e3h	; 95cd  ..,*..%...,.....
	defb 000h,0e5h,02fh,0e3h,02eh,02ch,02fh,000h,031h,000h,025h,000h,0e5h,02ch,0e3h,000h	; 95dd  ../..,/.1.%..,..
	defb 0e5h,02fh,0e3h,000h,0e5h,02eh,0e3h,000h,0e5h,02ch,0e3h,02eh,02fh,031h,089h,002h	; 95ed  ./.......,../1..
	defb 080h,05eh,095h,096h,0cdh,000h,0e4h,025h,0e3h,000h,0e5h,02ch,0e3h,000h,0e5h,02eh	; 95fd  .^.....%...,....
	defb 0e3h,000h,0e5h,02fh,0e3h,02eh,02ch,02fh,000h,031h,000h,025h,000h,0e5h,02ch,0e3h	; 960d  .../..,/.1.%..,.
	defb 000h,0e5h,02eh,0e3h,000h,0e5h,02fh,0e3h,02eh,02ch,02ah,0e5h,000h,025h,0e3h,000h	; 961d  ....../..,*..%..
	defb 0e5h,02ch,0e3h,000h,0e5h,02eh,0e3h,000h,0e5h,02fh,0e3h,02eh,02ch,02fh,000h,031h	; 962d  .,......./..,/.1
	defb 000h,025h,000h,0e5h,02ch,0e3h,000h,0e5h,02fh,0e3h,000h,0e5h,02eh,0e3h,000h,0e5h	; 963d  .%..,.../.......
	defb 02ch,0e4h,000h,089h,0feh,088h,003h,08ah,001h,025h,0e3h,03dh,031h,038h,044h,03dh	; 964d  ,........%.=18D=
	defb 031h,031h,025h,03dh,031h,038h,044h,03dh,031h,031h,025h,03dh,031h,038h,044h,03dh	; 965d  11%=18D=11%=18D=
	defb 031h,031h,025h,03dh,031h,038h,044h,03dh,031h,031h,025h,03dh,031h,038h,044h,03dh	; 966d  11%=18D=11%=18D=
	defb 031h,031h,025h,03dh,031h,038h,044h,03dh,031h,031h,08ah,0ffh,088h,006h,083h,001h	; 967d  11%=18D=11......
	defb 02ah,000h,0e5h,034h,0e3h,000h,0e5h,033h,0e3h,000h,0e5h,031h,0e3h,000h,0e5h,031h	; 968d  *..4...3...1...1
	defb 0e3h,033h,034h,036h,089h,002h,080h,002h,096h,096h,0cdh,08dh,010h,001h,019h,0e3h	; 969d  .346............
	defb 019h,090h,003h,094h,003h,025h,090h,001h,094h,000h,025h,019h,019h,090h,003h,094h	; 96ad  .....%....%.....
	defb 003h,029h,090h,001h,094h,000h,025h,019h,019h,090h,003h,094h,003h,029h,090h,001h	; 96bd  .)....%......)..
	defb 094h,000h,019h,019h,019h,090h,003h,094h,003h,029h,090h,001h,094h,000h,019h,025h	; 96cd  .........).....%
	defb 025h,090h,003h,094h,003h,029h,090h,001h,094h,000h,019h,019h,019h,090h,003h,094h	; 96dd  %....)..........
	defb 003h,029h,090h,001h,094h,000h,019h,025h,025h,090h,003h,094h,003h,029h,090h,001h	; 96ed  .).....%%....)..
	defb 094h,000h,019h,025h,019h,090h,003h,094h,003h,029h,090h,001h,094h,000h,019h,019h	; 96fd  ...%.....)......
	defb 019h,090h,003h,094h,003h,029h,090h,001h,094h,000h,025h,019h,019h,090h,003h,094h	; 970d  .....)....%.....
	defb 003h,029h,090h,001h,094h,000h,025h,019h,019h,090h,003h,094h,003h,029h,090h,001h	; 971d  .)....%......)..
	defb 094h,000h,019h,019h,019h,090h,003h,094h,003h,029h,090h,001h,094h,000h,019h,025h	; 972d  .........).....%
	defb 025h,090h,003h,094h,003h,029h,090h,001h,094h,000h,019h,025h,025h,090h,003h,094h	; 973d  %....).....%%...
	defb 003h,029h,090h,001h,094h,000h,019h,019h,025h,090h,003h,094h,003h,029h,090h,001h	; 974d  .)......%....)..
	defb 094h,000h,019h,090h,003h,094h,003h,029h,029h,029h,029h,090h,001h,094h,000h,081h	; 975d  .......)))).....
	defb 010h,075h,097h,089h,0feh,080h,0abh,096h,089h,002h,080h,0a8h,096h	; 976d  .u...........

; ----------------------------------------------------------------------
; DATOS sonido_1E: Otra música más que nadie pide. Voces, cabecera de diez
;   bytes para cada una y partituras
;   0x977a..0x98bb  (321 bytes)
DATA_sonido_1E:
	defb 003h,000h,001h,00fh,002h,000h,000h,002h,000h,099h,097h,001h,001h,00dh,002h,001h	; 977a  ................
	defb 000h,002h,001h,0f0h,097h,002h,001h,00fh,004h,000h,000h,002h,002h,047h,098h,096h	; 978a  .............G..
	defb 0e6h,08dh,010h,001h,08dh,011h,004h,018h,0e4h,018h,018h,01bh,018h,01bh,01dh,01fh	; 979a  ................
	defb 01dh,01bh,01ah,016h,081h,011h,0a1h,097h,014h,014h,014h,017h,014h,017h,019h,01bh	; 97aa  ................
	defb 019h,017h,016h,012h,014h,014h,014h,017h,014h,017h,019h,01bh,019h,017h,016h,012h	; 97ba  ................
	defb 018h,018h,018h,01bh,018h,01bh,01dh,01fh,01dh,01bh,01ah,016h,018h,018h,018h,01bh	; 97ca  ................
	defb 018h,01bh,01dh,01fh,01dh,01bh,01dh,01fh,081h,010h,0ebh,097h,089h,002h,080h,09eh	; 97da  ................
	defb 097h,089h,0feh,080h,09bh,097h,096h,0e6h,08dh,010h,001h,08dh,011h,004h,024h,0e4h	; 97ea  ..............$.
	defb 024h,024h,027h,024h,027h,029h,02bh,029h,027h,026h,022h,081h,011h,0f8h,097h,020h	; 97fa  $$'$')+)'&".... 
	defb 020h,020h,023h,020h,023h,025h,027h,025h,023h,022h,01eh,020h,020h,020h,023h,020h	; 980a    # #%'%#".   # 
	defb 023h,025h,027h,025h,023h,022h,01eh,024h,024h,024h,027h,024h,027h,029h,02bh,029h	; 981a  #%'%#".$$$'$')+)
	defb 027h,026h,022h,024h,024h,024h,027h,024h,027h,029h,02bh,029h,027h,029h,02bh,081h	; 982a  '&"$$$'$')+)')+.
	defb 010h,042h,098h,089h,002h,080h,0f5h,097h,089h,0feh,080h,0f2h,097h,096h,0e6h,08dh	; 983a  .B..............
	defb 010h,001h,08dh,011h,004h,097h,0aeh,098h,018h,0e4h,000h,018h,024h,0e7h,018h,0e4h	; 984a  ............$...
	defb 000h,018h,024h,020h,01dh,081h,011h,052h,098h,014h,000h,014h,020h,0e7h,014h,0e4h	; 985a  ..$ ...R.... ...
	defb 000h,014h,020h,01ch,019h,014h,000h,014h,020h,0e7h,014h,0e4h,000h,014h,020h,01ch	; 986a  .. ..... ..... .
	defb 019h,018h,000h,018h,024h,0e7h,018h,0e4h,000h,018h,024h,020h,01dh,018h,000h,018h	; 987a  ....$.....$ ....
	defb 024h,0e5h,000h,088h,003h,090h,003h,094h,003h,02eh,0e4h,02eh,02eh,02eh,000h,02eh	; 988a  $...............
	defb 090h,001h,094h,000h,088h,004h,081h,010h,0a9h,098h,089h,002h,080h,04ch,098h,089h	; 989a  .............L..
	defb 0feh,080h,049h,098h,020h,020h,020h,068h,020h,020h,020h,068h,020h,020h,000h,0aeh	; 98aa  ..I.   h   h  ..
	defb 098h	; 98ba

; ----------------------------------------------------------------------
; DATOS relleno: A 0xFF
;   0x98bb..0x9b00  (581 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 990b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 991b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 992b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 993b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 994b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 995b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 996b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 997b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 998b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 999b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99bb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9abb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9acb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9adb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 9afb

; ----------------------------------------------------------------------
; DATOS fondo_0: La calle de la escalera de incendios: 16 filas de 32 casillas
;   0x9b00..0x9f00  (1024 bytes)
DATA_fondo_0:
	defw 00001h,00002h,00003h,00004h,00005h,00006h,00007h,00008h	; 9b00
	defw 00009h,0000ah,0000bh,0000ch,0000dh,0000eh,0000fh,00010h	; 9b10
	defw 00011h,00012h,00013h,00014h,00015h,00016h,00017h,00017h	; 9b20
	defw 00018h,00019h,00019h,0001ah,0001ah,0001bh,0001bh,0001ah	; 9b30
	defw 0001ch,0001dh,0001eh,0001fh,00020h,00021h,00022h,00023h	; 9b40
	defw 00024h,00025h,00026h,00027h,00028h,00029h,0002ah,0002bh	; 9b50
	defw 0002ch,0002dh,0002eh,00015h,03014h,0002fh,00030h,00031h	; 9b60
	defw 00032h,00033h,00034h,00032h,00032h,00035h,00032h,00032h	; 9b70
	defw 00036h,00037h,00038h,00039h,01038h,01037h,0003ah,0003bh	; 9b80
	defw 00024h,0003ch,0003dh,0003eh,0003fh,00040h,00041h,00042h	; 9b90
	defw 00043h,00044h,00045h,00046h,00014h,00047h,02031h,00017h	; 9ba0
	defw 0001bh,0001ah,00048h,0001bh,0001bh,00019h,0001bh,0001bh	; 9bb0
	defw 00022h,00049h,0004ah,0004bh,0104ah,01049h,00022h,00023h	; 9bc0
	defw 00024h,0004ch,00000h,0004dh,0004eh,0004fh,00050h,00051h	; 9bd0
	defw 00052h,00053h,00054h,00055h,00015h,00056h,00017h,00031h	; 9be0
	defw 00032h,00032h,00033h,00032h,00032h,00032h,00057h,00032h	; 9bf0
	defw 00001h,00058h,00059h,0005ah,0005bh,0005ch,0005dh,0005eh	; 9c00
	defw 00024h,0005fh,00000h,00060h,00061h,00062h,00063h,00064h	; 9c10
	defw 00065h,00066h,00067h,00068h,03014h,00069h,0006ah,0006bh	; 9c20
	defw 0001bh,0001bh,0001ah,0001bh,0001bh,0001bh,0006ch,0001bh	; 9c30
	defw 00022h,00023h,00022h,00022h,00023h,00022h,00022h,00022h	; 9c40
	defw 00024h,0006dh,00000h,0006eh,0006fh,00070h,0000fh,00071h	; 9c50
	defw 00029h,00072h,00073h,00074h,00075h,00076h,00017h,00077h	; 9c60
	defw 00032h,00033h,00032h,00033h,00033h,00033h,00033h,00033h	; 9c70
	defw 00058h,00059h,0005ah,0005bh,00001h,00001h,00001h,00058h	; 9c80
	defw 00024h,00078h,00079h,0007ah,0007bh,0007ch,0007dh,0007eh	; 9c90
	defw 00040h,0007fh,00080h,00081h,00082h,00083h,00084h,00085h	; 9ca0
	defw 0001bh,0001ah,0001bh,0001ah,0006ch,0001ah,0001ah,0001ah	; 9cb0
	defw 00022h,00022h,00022h,00022h,00022h,00023h,00022h,00023h	; 9cc0
	defw 00024h,00086h,00087h,00088h,00089h,0008ah,0008bh,00042h	; 9cd0
	defw 0008ch,0008dh,0008eh,0008fh,00090h,00091h,0006bh,00077h	; 9ce0
	defw 00033h,00032h,00033h,00033h,00033h,00033h,00092h,00032h	; 9cf0
	defw 00001h,00093h,00094h,00001h,00001h,00095h,00096h,00097h	; 9d00
	defw 00024h,00098h,00099h,0009ah,0009bh,0009ch,0009dh,00051h	; 9d10
	defw 0009eh,00063h,0009fh,000a0h,000a1h,000a2h,000a3h,000a4h	; 9d20
	defw 0001ah,0001bh,0001ah,0001ah,0001ah,0001ah,000a5h,0001bh	; 9d30
	defw 00023h,00023h,00023h,00022h,00022h,00022h,00023h,00022h	; 9d40
	defw 00024h,000a6h,000a7h,000a8h,000a9h,000aah,000abh,0000dh	; 9d50
	defw 0000eh,0000fh,000ach,000adh,000aeh,000afh,000b0h,00077h	; 9d60
	defw 00057h,00033h,00032h,00033h,00032h,00033h,00033h,00033h	; 9d70
	defw 00001h,00095h,00001h,00001h,00097h,00001h,00001h,00001h	; 9d80
	defw 00024h,00098h,000b1h,000b2h,000b3h,000b4h,000b5h,00028h	; 9d90
	defw 00029h,0002ah,000b6h,000aeh,000b7h,000b8h,000b9h,000b0h	; 9da0
	defw 0006ch,0001ah,0001bh,0001ah,0001bh,0001ah,0001ah,0001ah	; 9db0
	defw 00022h,00022h,00023h,00023h,00023h,00022h,00022h,00022h	; 9dc0
	defw 00024h,000bah,000bbh,000bch,000bdh,000beh,000bfh,000c0h	; 9dd0
	defw 00040h,000c1h,000c2h,000aeh,000c3h,000c4h,000c5h,000b9h	; 9de0
	defw 00032h,00033h,00033h,00033h,00033h,00033h,00032h,00032h	; 9df0
	defw 000c6h,000c7h,000c6h,000c8h,000c6h,000c9h,000c6h,000cah	; 9e00
	defw 00024h,000cbh,000cch,000cdh,000ceh,000cfh,000d0h,000d1h	; 9e10
	defw 0004fh,000d2h,000d3h,000d4h,000d5h,000d6h,000d7h,000d8h	; 9e20
	defw 000d9h,000dah,000dbh,000dah,000dch,000dah,000d9h,000ddh	; 9e30
	defw 000deh,000dfh,000deh,000dfh,000deh,000dfh,000e0h,000e1h	; 9e40
	defw 000e2h,000e3h,000e4h,000e5h,000e6h,000e7h,000e8h,000e9h	; 9e50
	defw 000eah,000ebh,000deh,000dfh,000deh,000dfh,000deh,000dfh	; 9e60
	defw 000deh,000dfh,000deh,000dfh,000deh,000dfh,000deh,000dfh	; 9e70
	defw 000deh,000dfh,000deh,000dfh,000deh,000ech,000edh,000eeh	; 9e80
	defw 000efh,000f0h,000f1h,000f2h,000f3h,000f4h,000f5h,000f6h	; 9e90
	defw 000f7h,000f8h,000f9h,000dfh,000deh,000dfh,000deh,000dfh	; 9ea0
	defw 000deh,000dfh,000deh,000dfh,000deh,000dfh,000deh,000dfh	; 9eb0
	defw 000fah,000fah,000fah,000fah,000fah,000fah,000fah,000fah	; 9ec0
	defw 000fah,000fah,000fah,000fah,000fah,000fah,000fah,000fah	; 9ed0
	defw 000fah,000fah,000fah,000fah,000fah,000fah,000fah,000fah	; 9ee0
	defw 000fah,000fah,000fah,000fah,000fah,000fah,000fah,000fah	; 9ef0

; ----------------------------------------------------------------------
; DATOS fondo_1: Las tuberias: 16 filas de 32 casillas
;   0x9f00..0xa300  (1024 bytes)
DATA_fondo_1:
	defw 000fch,000fdh,000feh,000ffh,00100h,00101h,00102h,00103h	; 9f00
	defw 00104h,000fdh,000feh,000ffh,00100h,00101h,00105h,00106h	; 9f10
	defw 000fch,000fdh,000feh,00107h,00108h,00109h,0010ah,0010bh	; 9f20
	defw 00107h,000ffh,00100h,00101h,00102h,00103h,00104h,000fdh	; 9f30
	defw 0010ch,0010dh,0010eh,000ffh,0010fh,00110h,00111h,00112h	; 9f40
	defw 00113h,0010dh,0010eh,000ffh,0010fh,00110h,00114h,00114h	; 9f50
	defw 0010ch,0010dh,0010eh,00107h,00108h,00115h,00116h,0010bh	; 9f60
	defw 00107h,000ffh,0010fh,00110h,00111h,00112h,00113h,0010dh	; 9f70
	defw 00117h,00118h,0010eh,000ffh,0210fh,00119h,0011ah,0011bh	; 9f80
	defw 0011ch,00118h,0010eh,000ffh,0210fh,00119h,000fch,000fch	; 9f90
	defw 00117h,00118h,0010eh,00107h,00108h,0011dh,0011eh,0010bh	; 9fa0
	defw 00107h,000ffh,0210fh,00119h,0011ah,0011bh,0011ch,00118h	; 9fb0
	defw 00114h,0011fh,0010eh,000ffh,02100h,00120h,00121h,00122h	; 9fc0
	defw 00123h,0011fh,0010eh,000ffh,02100h,00120h,00124h,00125h	; 9fd0
	defw 00114h,0011fh,0010eh,00107h,00108h,00109h,0010ah,0010bh	; 9fe0
	defw 00107h,000ffh,02100h,00120h,00121h,00122h,00123h,0011fh	; 9ff0
	defw 00107h,00126h,00127h,00128h,00129h,00107h,0012ah,0012bh	; a000
	defw 0012ch,00126h,00127h,00128h,00129h,00107h,0012dh,0012eh	; a010
	defw 00107h,00126h,00127h,00107h,00108h,0012fh,00130h,0010bh	; a020
	defw 00107h,00128h,00129h,00107h,0012ah,0012bh,0012ch,00126h	; a030
	defw 00107h,00131h,00132h,00133h,00134h,00107h,0012ah,0012bh	; a040
	defw 0012ch,00131h,00132h,00133h,00134h,00135h,00136h,00137h	; a050
	defw 00138h,00131h,00132h,00107h,00108h,00139h,0013ah,0010bh	; a060
	defw 00107h,00133h,00134h,00107h,0012ah,0012bh,0012ch,00131h	; a070
	defw 00107h,00107h,0013bh,0013ch,00107h,00107h,0012ah,0012bh	; a080
	defw 0013dh,00107h,0013bh,0013ch,00107h,00107h,0013eh,0013fh	; a090
	defw 00140h,00107h,0013bh,00141h,00142h,00143h,00144h,00145h	; a0a0
	defw 00146h,0013ch,00107h,00107h,0012ah,0012bh,0012ch,00107h	; a0b0
	defw 00107h,00107h,0010eh,000ffh,00107h,00107h,0213eh,00147h	; a0c0
	defw 00148h,00148h,00149h,0014ah,00148h,0014bh,0014ch,0014dh	; a0d0
	defw 00107h,00107h,0010eh,000ffh,0014eh,0014fh,0114fh,00150h	; a0e0
	defw 00151h,000ffh,00107h,00107h,0012ah,0012bh,0012ch,00107h	; a0f0
	defw 000fch,000fch,00152h,00153h,000fch,000fch,00154h,00155h	; a100
	defw 00156h,00157h,00158h,00159h,00157h,0015ah,0015bh,0015ch	; a110
	defw 0015dh,000fch,00152h,000ffh,0015eh,0015fh,0115fh,00160h	; a120
	defw 00151h,00153h,000fch,000fch,00161h,00162h,00104h,000fch	; a130
	defw 00114h,00114h,00163h,00164h,00114h,00114h,00114h,00114h	; a140
	defw 00114h,00114h,00163h,00164h,00114h,00114h,00114h,00114h	; a150
	defw 00114h,00114h,00163h,000ffh,00165h,00166h,01166h,00167h	; a160
	defw 00168h,00164h,00114h,00114h,01123h,00169h,00123h,00114h	; a170
	defw 0016ah,0016ah,0016bh,0016ch,0016ah,0016ah,0016dh,0116dh	; a180
	defw 0016ah,0016ah,0016bh,0016ch,0016ah,0016ah,0016dh,0116dh	; a190
	defw 0016ah,0016ah,0016bh,000ffh,0016eh,0016fh,00170h,00171h	; a1a0
	defw 00172h,0016ch,0016ah,0016ah,00173h,00174h,00175h,0016ah	; a1b0
	defw 0316ah,0316ah,0216bh,0216ch,0316ah,0316ah,0216dh,0316dh	; a1c0
	defw 0316ah,0316ah,0216bh,0216ch,0316ah,0316ah,0216dh,0316dh	; a1d0
	defw 0316ah,0316ah,0216bh,000ffh,00165h,00176h,00177h,00167h	; a1e0
	defw 00178h,0216ch,0316ah,0316ah,00179h,0017ah,0017bh,0316ah	; a1f0
	defw 000fch,000fch,00152h,00153h,000fch,000fch,000fch,000fch	; a200
	defw 000fch,000fch,00152h,00153h,000fch,000fch,000fch,000fch	; a210
	defw 000fch,000fch,00152h,000ffh,0016eh,0017ch,0117ch,00171h	; a220
	defw 00151h,00153h,000fch,000fch,0011ah,0011bh,0111ah,000fch	; a230
	defw 0017dh,0017dh,0017eh,0017fh,0017dh,0017dh,0017dh,0017dh	; a240
	defw 0017dh,0017dh,0017eh,0017fh,0017dh,0017dh,0017dh,0017dh	; a250
	defw 0017dh,0017dh,0017eh,000ffh,00180h,0215fh,0315fh,02160h	; a260
	defw 00151h,0017fh,0017dh,0017dh,00181h,00182h,01181h,0017dh	; a270
	defw 00183h,00183h,00184h,00185h,00183h,00183h,00183h,00183h	; a280
	defw 00183h,00183h,00184h,00185h,00183h,00183h,00183h,00183h	; a290
	defw 00183h,00183h,00184h,000ffh,00186h,00187h,00188h,00189h	; a2a0
	defw 00151h,00185h,00183h,00183h,00183h,00183h,00183h,00183h	; a2b0
	defw 0018ah,0018ah,0018ah,0018ah,0018ah,0018ah,0018ah,0018ah	; a2c0
	defw 0018ah,0018ah,0018ah,0018ah,0018ah,0018ah,0018ah,0018ah	; a2d0
	defw 0018ah,0018ah,0018ah,0018ah,0018ah,0018ah,0018ah,0018ah	; a2e0
	defw 0018ah,0018ah,0018ah,0018ah,0018ah,0018ah,0018ah,0018ah	; a2f0

; ----------------------------------------------------------------------
; DATOS fondo_2: El bosque rojo: 16 filas de 32 casillas
;   0xa300..0xa700  (1024 bytes)
DATA_fondo_2:
	defw 0018ch,0018ch,0018dh,0018eh,0018fh,00190h,00191h,00192h	; a300
	defw 0018ch,00193h,0018ch,0018dh,0018eh,00194h,00193h,00193h	; a310
	defw 00193h,00193h,00193h,00193h,00193h,00193h,00193h,00193h	; a320
	defw 00195h,00196h,00197h,00198h,00196h,00197h,00199h,00196h	; a330
	defw 0019ah,0019ah,0019bh,0019ch,0019dh,0019eh,0019fh,001a0h	; a340
	defw 0019ah,001a1h,0019ah,0019bh,0019ch,001a2h,001a1h,001a1h	; a350
	defw 001a1h,001a1h,001a1h,001a1h,001a1h,001a1h,001a1h,001a1h	; a360
	defw 001a3h,001a4h,001a5h,001a6h,001a7h,001a5h,001a8h,001a9h	; a370
	defw 001aah,001abh,001ach,001adh,001aeh,001afh,001b0h,001b1h	; a380
	defw 001aah,001b2h,001b3h,001ach,001adh,001b4h,001b5h,001b5h	; a390
	defw 001b5h,001b5h,001b5h,001b5h,001b5h,001b5h,001b5h,001b5h	; a3a0
	defw 001b5h,001b6h,001b7h,001b8h,001b9h,001b5h,001b7h,001bah	; a3b0
	defw 001bbh,001bch,001bdh,001beh,001bfh,001c0h,001c1h,001c2h	; a3c0
	defw 001c3h,001c4h,001c5h,001bdh,001beh,001c6h,001b5h,001b5h	; a3d0
	defw 001b5h,001b5h,001b5h,001b5h,001b5h,001b5h,001b5h,001b5h	; a3e0
	defw 001b5h,001c7h,001c8h,001b5h,001c9h,001b5h,001b5h,001cah	; a3f0
	defw 001cbh,001cch,001b5h,001cdh,001ceh,001cfh,001d0h,001d1h	; a400
	defw 001d2h,001d3h,001cch,001b5h,001d4h,001b5h,001b5h,001b5h	; a410
	defw 001b5h,001b5h,001b5h,001b5h,001b5h,001d5h,001b5h,001b5h	; a420
	defw 001b5h,001d6h,001d7h,001b5h,001d8h,001d9h,001dah,0018eh	; a430
	defw 001dbh,011d4h,001b5h,001b5h,001dch,00190h,00191h,001ddh	; a440
	defw 001deh,001dbh,011d4h,001b5h,001b5h,001b5h,001b5h,001b5h	; a450
	defw 001b5h,001b5h,001b5h,001b5h,001b5h,001dfh,001e0h,001c8h	; a460
	defw 001b5h,001e1h,001e2h,001e3h,001e4h,001e5h,001e6h,001e7h	; a470
	defw 001e8h,001b5h,001b5h,001b5h,001e9h,0019eh,0019fh,001eah	; a480
	defw 001ebh,001e8h,001b5h,001b5h,001b5h,001b5h,001b5h,001b5h	; a490
	defw 001b5h,001b5h,001b5h,001b5h,001ech,001edh,001eeh,001efh	; a4a0
	defw 001b5h,001b5h,001f0h,001f1h,001f2h,021e3h,001f3h,001f4h	; a4b0
	defw 001b5h,001b5h,001b5h,001f5h,001f6h,001afh,001b0h,001f7h	; a4c0
	defw 001f8h,001b5h,001b5h,001b5h,001b5h,001b5h,001b5h,001b5h	; a4d0
	defw 001b5h,001b5h,001b5h,001b5h,001f9h,001fah,001fbh,001fch	; a4e0
	defw 001b5h,001b5h,001fdh,001feh,001b5h,001b5h,001ffh,031d4h	; a4f0
	defw 001b5h,001b5h,00200h,00201h,00202h,001c0h,001c1h,00203h	; a500
	defw 00204h,001b5h,001b5h,001b5h,001b5h,001b5h,001b5h,001b5h	; a510
	defw 001b5h,001b5h,001b5h,001b5h,001b5h,00205h,00206h,00207h	; a520
	defw 001b5h,001b5h,001b5h,00208h,00209h,0020ah,0020bh,0020ch	; a530
	defw 001b5h,001b5h,0020dh,001b5h,0020eh,001cfh,001d0h,0020fh	; a540
	defw 00210h,00211h,001b5h,001b5h,001b5h,001b5h,001b5h,001b5h	; a550
	defw 001b5h,001b5h,001b5h,001b5h,001b5h,00212h,00213h,00214h	; a560
	defw 001b5h,001b5h,011c8h,00215h,001b5h,021d4h,00216h,00217h	; a570
	defw 001b5h,00218h,001b5h,00219h,0021ah,0021bh,0021ch,0021dh	; a580
	defw 0021eh,0021fh,00220h,00221h,001b5h,001b5h,001b5h,001b5h	; a590
	defw 001b5h,001b5h,00222h,00223h,00224h,00225h,00226h,00214h	; a5a0
	defw 001b5h,001b5h,00227h,001b5h,001b5h,00228h,00229h,0022ah	; a5b0
	defw 001b5h,001b5h,001b5h,0022bh,0021ah,0022ch,0022dh,0022eh	; a5c0
	defw 0022fh,00230h,00231h,011dah,00232h,031f2h,001b5h,001b5h	; a5d0
	defw 00233h,00234h,00235h,00236h,00237h,00238h,00239h,0023ah	; a5e0
	defw 0023bh,0023ch,0023dh,001b5h,001b5h,0023eh,0023fh,00240h	; a5f0
	defw 001b5h,001b5h,00241h,00242h,00243h,00244h,00245h,00246h	; a600
	defw 00247h,00248h,00249h,0024ah,0024bh,0024ch,0024dh,001b5h	; a610
	defw 001b5h,0024eh,0024fh,00250h,00251h,00252h,00253h,00254h	; a620
	defw 00255h,00256h,00257h,00258h,001b5h,00259h,0025ah,0025bh	; a630
	defw 0025ch,0025dh,0025eh,00244h,00244h,0025fh,00260h,00261h	; a640
	defw 00262h,00263h,00264h,00263h,00264h,00265h,0025ch,0025ch	; a650
	defw 0025ch,00266h,00267h,00268h,00269h,0026ah,0026bh,0026ch	; a660
	defw 0026dh,0026eh,0026fh,00270h,00271h,00272h,00273h,00272h	; a670
	defw 00274h,00274h,00275h,00276h,00277h,00278h,00279h,0027ah	; a680
	defw 0027bh,0027ch,0027dh,0027eh,0027fh,00274h,00274h,00274h	; a690
	defw 00274h,00280h,00281h,00282h,00283h,00284h,00285h,00274h	; a6a0
	defw 00274h,01279h,00286h,00287h,00276h,00276h,00276h,00276h	; a6b0
	defw 00288h,00288h,00288h,00288h,00288h,00288h,00288h,00288h	; a6c0
	defw 00288h,00288h,00288h,00288h,00288h,00288h,00288h,00288h	; a6d0
	defw 00288h,00288h,00288h,00288h,00288h,00288h,00288h,00288h	; a6e0
	defw 00288h,00288h,00288h,00288h,00288h,00288h,00288h,00288h	; a6f0

; ----------------------------------------------------------------------
; DATOS fondo_3: La cueva: 16 filas de 32 casillas
;   0xa700..0xab00  (1024 bytes)
DATA_fondo_3:
	defw 0028ah,0028bh,0028ch,0028dh,0028eh,00289h,00289h,00289h	; a700
	defw 00289h,00289h,0028fh,0128eh,00290h,00291h,00292h,00293h	; a710
	defw 00294h,00289h,00289h,00289h,00295h,00296h,00297h,00298h	; a720
	defw 00299h,0029ah,0029bh,00289h,0029ch,00289h,00289h,00289h	; a730
	defw 0029dh,0029eh,0029fh,002a0h,002a1h,00289h,00289h,00289h	; a740
	defw 00289h,00289h,002a2h,012a1h,002a3h,002a4h,002a5h,002a6h	; a750
	defw 002a7h,002a8h,002a9h,0128bh,0128ah,002aah,002abh,002ach	; a760
	defw 002adh,002aeh,002afh,002b0h,00289h,00289h,00289h,00289h	; a770
	defw 002b1h,002b2h,002b3h,002b4h,002b5h,00289h,00289h,00289h	; a780
	defw 00289h,002b6h,002b7h,002b8h,002b9h,002bah,002bbh,002bch	; a790
	defw 002bdh,002beh,0129fh,0129eh,0129dh,002bfh,002c0h,002c1h	; a7a0
	defw 002c2h,002c3h,002c4h,002c5h,00289h,00289h,00289h,00289h	; a7b0
	defw 002bah,002c6h,002c7h,002c8h,002c9h,00289h,00289h,00289h	; a7c0
	defw 00289h,002cah,002cbh,002cch,002cdh,002ceh,002cfh,002d0h	; a7d0
	defw 002d1h,002d2h,012b3h,012b2h,012b1h,002d3h,002d4h,002d5h	; a7e0
	defw 002bfh,002d6h,002d7h,00289h,00289h,00289h,00289h,00289h	; a7f0
	defw 002ceh,002d8h,002d9h,002dah,002dbh,00289h,00289h,00289h	; a800
	defw 00289h,002dch,002ddh,002deh,002dfh,002e0h,002e1h,002e2h	; a810
	defw 002e3h,002e4h,002e5h,002e6h,012bah,00289h,002e7h,002e8h	; a820
	defw 002e9h,002d4h,002eah,00289h,00289h,00289h,00289h,00289h	; a830
	defw 002ebh,012e0h,002ech,002edh,002eeh,002efh,00289h,00289h	; a840
	defw 00289h,002f0h,002f1h,002f2h,002f3h,002f4h,002f5h,002f6h	; a850
	defw 012f4h,012f3h,002f7h,002f8h,002e0h,002e0h,002f9h,002fah	; a860
	defw 002fbh,002e7h,002fch,002fdh,002feh,00289h,00289h,00289h	; a870
	defw 002ffh,00300h,00301h,00302h,00303h,00289h,00289h,00289h	; a880
	defw 00289h,00304h,00305h,00306h,00307h,00289h,00308h,00309h	; a890
	defw 00289h,00289h,00289h,00289h,0030ah,0030bh,0030ch,0030dh	; a8a0
	defw 0030eh,0030fh,00310h,00311h,012ech,00289h,00289h,00289h	; a8b0
	defw 00312h,00313h,00314h,00315h,00316h,00289h,00289h,00289h	; a8c0
	defw 00289h,00317h,00318h,00319h,0031ah,0031bh,0031ch,0031dh	; a8d0
	defw 00289h,00289h,00289h,00289h,00289h,00289h,0031eh,0031fh	; a8e0
	defw 00320h,00321h,002e0h,002e0h,012ech,00289h,00289h,00289h	; a8f0
	defw 00289h,00322h,00323h,00324h,00325h,00289h,00289h,00289h	; a900
	defw 00289h,00289h,00326h,00327h,00328h,00329h,0032ah,0032bh	; a910
	defw 00289h,00289h,00289h,00289h,00289h,00289h,00289h,0032ch	; a920
	defw 0032dh,0032eh,0032fh,00330h,00330h,002e0h,00289h,00289h	; a930
	defw 00331h,00332h,00333h,00334h,022a1h,00289h,00289h,00289h	; a940
	defw 00289h,0128eh,00335h,00336h,00337h,00338h,00339h,0033ah	; a950
	defw 00289h,00289h,00289h,00289h,00289h,00289h,00289h,0033bh	; a960
	defw 0033ch,0033dh,0033eh,0033eh,0033fh,00340h,00289h,00289h	; a970
	defw 00341h,00342h,00343h,03290h,0228eh,00289h,00289h,00289h	; a980
	defw 00289h,00344h,00345h,00346h,00347h,00348h,00349h,0133eh	; a990
	defw 00289h,00289h,00289h,00289h,00289h,00289h,00289h,00289h	; a9a0
	defw 0034ah,00320h,0034bh,0034bh,0034ch,0034dh,00289h,00289h	; a9b0
	defw 00345h,00343h,0034eh,0034fh,00289h,00289h,00289h,00289h	; a9c0
	defw 00289h,00350h,00351h,00352h,00353h,00289h,00354h,00355h	; a9d0
	defw 00356h,00357h,00358h,00359h,01359h,00358h,0035ah,0035bh	; a9e0
	defw 0035ch,0035dh,0035eh,0035fh,0033eh,02311h,032ech,00289h	; a9f0
	defw 00351h,0034eh,00360h,00361h,00362h,00289h,00289h,00289h	; aa00
	defw 00289h,00363h,00364h,00365h,00366h,00367h,00368h,00369h	; aa10
	defw 0036ah,0036bh,00289h,00289h,0036ch,0036dh,0036eh,0036fh	; aa20
	defw 00370h,00371h,00372h,00373h,022fch,022fdh,022feh,0029ch	; aa30
	defw 00364h,00365h,00361h,00374h,00375h,00376h,0335bh,0335bh	; aa40
	defw 0335bh,00377h,00378h,00379h,0037ah,0037bh,0037ch,00289h	; aa50
	defw 00289h,00289h,00289h,00289h,00289h,00289h,00289h,00289h	; aa60
	defw 00289h,00289h,0037dh,0037eh,0037fh,00380h,00381h,00382h	; aa70
	defw 00378h,00379h,00383h,00289h,00289h,00289h,00289h,00289h	; aa80
	defw 00289h,00289h,00289h,00289h,00289h,00289h,00289h,00289h	; aa90
	defw 00289h,00289h,00289h,00289h,00289h,00289h,00289h,00289h	; aaa0
	defw 00289h,00289h,00289h,00289h,00289h,00384h,00385h,00386h	; aab0
	defw 00387h,00387h,00387h,00387h,00387h,00387h,00387h,00387h	; aac0
	defw 00387h,00387h,00387h,00387h,00387h,00387h,00387h,00387h	; aad0
	defw 00387h,00387h,00387h,00387h,00387h,00387h,00387h,00387h	; aae0
	defw 00387h,00387h,00387h,00387h,00387h,00387h,00387h,00387h	; aaf0

; ----------------------------------------------------------------------
; DATOS fondo_4: La fachada antigua: 16 filas de 32 casillas
;   0xab00..0xaf00  (1024 bytes)
DATA_fondo_4:
	defw 00389h,0038ah,0038bh,0038ah,0138ah,0138ah,0138bh,0138ah	; ab00
	defw 0038ch,0038dh,0038eh,0038fh,00390h,00391h,00392h,00393h	; ab10
	defw 00394h,00395h,00396h,00397h,00398h,00399h,01399h,01398h	; ab20
	defw 01397h,01396h,00388h,00388h,00388h,00388h,00388h,00388h	; ab30
	defw 0039ah,0039bh,0038bh,0039bh,0139bh,0139bh,0138bh,0139bh	; ab40
	defw 0039ch,0038dh,0038eh,0038fh,00390h,00391h,0039dh,0039eh	; ab50
	defw 0039fh,003a0h,003a1h,003a2h,003a3h,003a4h,013a4h,013a3h	; ab60
	defw 013a2h,013a1h,003a5h,00388h,00388h,00388h,00388h,00388h	; ab70
	defw 003a6h,003a7h,003a8h,003a7h,013a7h,013a7h,013a8h,013a7h	; ab80
	defw 003a9h,0038dh,0038eh,0038fh,003aah,003abh,0039eh,003ach	; ab90
	defw 003adh,003aeh,003afh,003b0h,003b1h,003b2h,013b2h,013b1h	; aba0
	defw 013b0h,013afh,003b3h,00388h,00388h,00388h,00388h,00388h	; abb0
	defw 003b4h,003b5h,0038bh,003b5h,013b5h,013b5h,0138bh,013b5h	; abc0
	defw 003b6h,0038dh,0038eh,0038fh,003b7h,003b8h,003ach,003b9h	; abd0
	defw 003bah,003bbh,003bch,003bdh,003beh,003bfh,013bfh,013beh	; abe0
	defw 013bdh,013bch,003c0h,003c1h,00388h,00388h,00388h,00388h	; abf0
	defw 003c2h,003c3h,003c4h,003c5h,013c5h,013c5h,013c4h,013c3h	; ac00
	defw 003c6h,003c7h,0038eh,0038fh,003b8h,003c8h,003b9h,003c9h	; ac10
	defw 003cah,003cbh,003cch,003cdh,003ceh,003cfh,013cfh,013ceh	; ac20
	defw 013cdh,013cch,003d0h,003d1h,00388h,00388h,00388h,00388h	; ac30
	defw 003d2h,003d2h,003d2h,003d2h,003d2h,003d2h,003d2h,003d2h	; ac40
	defw 003d2h,003d3h,0038eh,0038fh,003d4h,003c9h,003d5h,003d6h	; ac50
	defw 003d7h,003d8h,003d9h,003dah,003dbh,003dch,013dch,013dbh	; ac60
	defw 013dah,013d9h,00388h,00388h,00388h,00388h,00388h,00388h	; ac70
	defw 003ddh,003ddh,003ddh,003ddh,003ddh,003ddh,003ddh,003ddh	; ac80
	defw 003ddh,003deh,0038eh,0038fh,00390h,003dfh,003e0h,003e1h	; ac90
	defw 003e2h,003e3h,003e4h,003e5h,003e6h,003e7h,013e7h,013e6h	; aca0
	defw 013e5h,013e4h,00388h,00388h,00388h,00388h,00388h,00388h	; acb0
	defw 003e8h,003e9h,003eah,003eah,013e9h,013e8h,003ebh,003ech	; acc0
	defw 003edh,003eeh,0038eh,0038fh,00390h,003efh,003f0h,003f1h	; acd0
	defw 003f2h,003f3h,003e4h,003f4h,003e6h,003e7h,013e7h,013e6h	; ace0
	defw 013f4h,013e4h,003f5h,003f6h,00388h,00388h,00388h,00388h	; acf0
	defw 003f7h,003f8h,003f9h,013f9h,013f8h,013f7h,003fah,003fbh	; ad00
	defw 003fch,003fdh,0038eh,0038fh,003feh,003ffh,00400h,00401h	; ad10
	defw 00402h,00403h,00404h,00405h,00406h,00407h,01407h,01406h	; ad20
	defw 01405h,01404h,00408h,00409h,00388h,00388h,00388h,00388h	; ad30
	defw 0040ah,0040bh,0040ch,0140ch,0140bh,0140ah,0040dh,0040eh	; ad40
	defw 0040fh,0038dh,0038eh,0038fh,00410h,00411h,00412h,00413h	; ad50
	defw 00414h,00415h,00416h,00417h,00418h,00419h,0041ah,00418h	; ad60
	defw 01417h,01416h,0041bh,0041ch,00388h,00388h,00388h,00388h	; ad70
	defw 0041dh,0041eh,0041fh,0141fh,0141eh,0141dh,00420h,00421h	; ad80
	defw 00422h,0038dh,0038eh,0038fh,00423h,00424h,00425h,00426h	; ad90
	defw 00427h,00428h,00429h,0042ah,0042bh,0042ch,0042dh,0042eh	; ada0
	defw 0142ah,01429h,01428h,0042fh,00430h,00388h,00388h,00388h	; adb0
	defw 00431h,00432h,00433h,01433h,01432h,01431h,00434h,00435h	; adc0
	defw 0038dh,0038dh,0038eh,0038fh,00390h,00436h,00437h,00438h	; add0
	defw 00439h,0043ah,0043bh,0043ch,0043dh,0043eh,0043fh,00440h	; ade0
	defw 0143ch,0143bh,0143ah,00441h,00442h,00388h,00388h,00388h	; adf0
	defw 00443h,00444h,00445h,01445h,01444h,01443h,00446h,00447h	; ae00
	defw 0038dh,0038dh,0038eh,0038fh,00390h,00448h,00449h,0044ah	; ae10
	defw 0044bh,0044ch,0044dh,0044eh,00449h,0044fh,00450h,00451h	; ae20
	defw 0144eh,0144dh,0144ch,00452h,00453h,00388h,00388h,00388h	; ae30
	defw 00454h,00455h,00456h,01456h,01455h,01454h,00457h,00458h	; ae40
	defw 00459h,0045ah,0045bh,0045ch,0045dh,0045eh,0045fh,00460h	; ae50
	defw 00461h,00462h,00463h,00464h,00465h,00466h,00467h,00461h	; ae60
	defw 01464h,01463h,01462h,00468h,00469h,00388h,00388h,00388h	; ae70
	defw 0046ah,0046bh,0046ch,0146ch,0146bh,0146ah,0046dh,0046eh	; ae80
	defw 0046fh,00470h,00471h,00472h,00473h,00474h,00475h,00476h	; ae90
	defw 00477h,00478h,00479h,0047ah,0047bh,0047ch,0047dh,0147ch	; aea0
	defw 0147ah,0047eh,0047fh,00480h,00481h,00482h,00483h,00484h	; aeb0
	defw 00485h,00485h,00485h,00485h,00485h,00485h,00485h,00485h	; aec0
	defw 00485h,00485h,00485h,00485h,00485h,00485h,00485h,00485h	; aed0
	defw 00485h,00485h,00485h,00485h,00485h,00485h,00485h,00485h	; aee0
	defw 00485h,00485h,00485h,00485h,00485h,00485h,00485h,00485h	; aef0

; ----------------------------------------------------------------------
; DATOS fondo_del_jefe: 16 filas de 32 casillas
;   0xaf00..0xb300  (1024 bytes)
DATA_fondo_del_jefe:
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00489h,0048ah	; af00
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00489h,0048ah	; af10
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00489h,0048ah	; af20
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00487h,00488h	; af30
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048dh,0048eh	; af40
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048dh,0048eh	; af50
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048dh,0048eh	; af60
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048bh,0048fh	; af70
	defw 00490h,00491h,00492h,00493h,00490h,00491h,00492h,00493h	; af80
	defw 00490h,00491h,00492h,00493h,00490h,00491h,00492h,00493h	; af90
	defw 00490h,00491h,00492h,00493h,00490h,00491h,00492h,00493h	; afa0
	defw 00490h,00491h,00492h,00494h,00495h,0048fh,00496h,00497h	; afb0
	defw 00498h,00499h,0049ah,0049bh,00498h,00499h,0049ah,0049bh	; afc0
	defw 00498h,00499h,0049ah,0049bh,00498h,00499h,0049ah,0049bh	; afd0
	defw 00498h,00499h,0049ah,0049bh,00498h,00499h,0049ah,0049bh	; afe0
	defw 00498h,0049ch,0049dh,0049eh,0049fh,004a0h,004a1h,004a2h	; aff0
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00489h,0048ah	; b000
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00489h,0048ah	; b010
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,004a3h,004a4h	; b020
	defw 004a5h,004a6h,004a7h,004a8h,004a9h,004aah,004abh,004ach	; b030
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048dh,0048eh	; b040
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048dh,0048eh	; b050
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,004adh,004aeh	; b060
	defw 004afh,004b0h,004b1h,004b2h,004b3h,004b4h,004b5h,004b6h	; b070
	defw 00490h,00491h,00492h,00493h,00490h,00491h,00492h,00493h	; b080
	defw 00490h,00491h,00492h,00493h,00490h,00491h,00492h,00493h	; b090
	defw 00490h,00491h,00492h,00493h,00490h,00491h,004b7h,004b8h	; b0a0
	defw 004b9h,0050bh,0050ch,004bch,004bdh,004beh,004bfh,004c0h	; b0b0
	defw 00498h,00499h,0049ah,0049bh,00498h,00499h,0049ah,0049bh	; b0c0
	defw 00498h,00499h,0049ah,0049bh,00498h,00499h,0049ah,0049bh	; b0d0
	defw 00498h,00499h,0049ah,0049bh,00498h,00499h,004c1h,004c2h	; b0e0
	defw 0050dh,0050eh,0050fh,004c6h,004c7h,004c8h,004c9h,004cah	; b0f0
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00489h,0048ah	; b100
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00489h,0048ah	; b110
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00489h,004cbh	; b120
	defw 00510h,00511h,004ceh,004cfh,004d0h,004d1h,004d2h,004d3h	; b130
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048dh,0048eh	; b140
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048dh,0048eh	; b150
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048dh,004d4h	; b160
	defw 004d5h,004d6h,004d7h,004d8h,00501h,00502h,004dbh,004dch	; b170
	defw 00490h,00491h,00492h,00493h,00490h,00491h,00492h,00493h	; b180
	defw 00490h,00491h,00492h,00493h,00490h,00491h,00492h,00493h	; b190
	defw 00490h,00491h,00492h,00493h,00490h,00491h,00492h,004ddh	; b1a0
	defw 004deh,004dfh,004e0h,004e1h,00505h,00506h,004e4h,004e5h	; b1b0
	defw 00498h,00499h,0049ah,0049bh,00498h,00499h,0049ah,0049bh	; b1c0
	defw 00498h,00499h,0049ah,0049bh,00498h,00499h,0049ah,0049bh	; b1d0
	defw 00498h,00499h,0049ah,0049bh,00498h,00499h,004e6h,004e7h	; b1e0
	defw 004e8h,004e9h,004eah,004ebh,00509h,0050ah,004eeh,004efh	; b1f0
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00489h,0048ah	; b200
	defw 00487h,00488h,00489h,0048ah,00487h,00488h,00489h,0048ah	; b210
	defw 00487h,00488h,00489h,0048ah,00487h,004f0h,00501h,00502h	; b220
	defw 004f1h,004f2h,004d8h,00501h,00502h,004f1h,004f3h,004f4h	; b230
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048dh,0048eh	; b240
	defw 0048bh,0048ch,0048dh,0048eh,0048bh,0048ch,0048dh,0048eh	; b250
	defw 0048bh,0048ch,0048dh,0048eh,004f5h,004f6h,00505h,00506h	; b260
	defw 004f7h,004f8h,004e1h,00505h,00506h,004f7h,004f8h,004f9h	; b270
	defw 00490h,00491h,00492h,00493h,00490h,00491h,00492h,00493h	; b280
	defw 00490h,00491h,00492h,00493h,00490h,00491h,00492h,00493h	; b290
	defw 00490h,00491h,00492h,00493h,004fah,004ebh,00509h,0050ah	; b2a0
	defw 004fbh,004fch,004ebh,00509h,0050ah,004fbh,004fch,004fdh	; b2b0
	defw 004feh,004feh,004feh,004feh,004feh,004feh,004feh,004feh	; b2c0
	defw 004feh,004feh,004feh,004feh,004feh,004feh,004feh,004feh	; b2d0
	defw 004feh,004feh,004feh,004feh,004feh,004feh,004feh,004feh	; b2e0
	defw 004feh,004feh,004feh,004feh,004feh,004feh,004feh,004feh	; b2f0

; ----------------------------------------------------------------------
; DATOS pantalla_del_taller: 24 filas de 32 casillas
;   0xb300..0xb900  (1536 bytes)
DATA_pantalla_del_taller:
	defw 00535h,00536h,00537h,00538h,00539h,0053ah,0053bh,0053ch	; b300
	defw 0053dh,0053eh,0053fh,00540h,00541h,00542h,00543h,00544h	; b310
	defw 01544h,01543h,01542h,01541h,01540h,0153fh,0153eh,0153dh	; b320
	defw 0153ch,0153bh,0153ah,01539h,01538h,01537h,01536h,01535h	; b330
	defw 00545h,00546h,00547h,00548h,00549h,0054ah,0054bh,0054ch	; b340
	defw 0054dh,0054eh,0054fh,00550h,00551h,00552h,00553h,00554h	; b350
	defw 01554h,01553h,01552h,01551h,01550h,0154fh,0154eh,0154dh	; b360
	defw 0154ch,0154bh,0154ah,01549h,01548h,01547h,01546h,01545h	; b370
	defw 00555h,00556h,00557h,00558h,00559h,0055ah,0055bh,0055ch	; b380
	defw 0055dh,0055eh,0055fh,00560h,00561h,00562h,00563h,00564h	; b390
	defw 01564h,01563h,01562h,01561h,01560h,0155fh,0155eh,0155dh	; b3a0
	defw 0155ch,0155bh,0155ah,01559h,01558h,01557h,01556h,01555h	; b3b0
	defw 00565h,00566h,00567h,00568h,00569h,0056ah,0056bh,0056ch	; b3c0
	defw 0056dh,0056eh,0056fh,00570h,00571h,00572h,00573h,00574h	; b3d0
	defw 01574h,01573h,01572h,01571h,01570h,0156fh,0156eh,0156dh	; b3e0
	defw 0156ch,0156bh,0156ah,01569h,01568h,01567h,01566h,01565h	; b3f0
	defw 00575h,00576h,00577h,00578h,00579h,0057ah,0057bh,0057ch	; b400
	defw 0057dh,0057eh,0057fh,00580h,00581h,00582h,00583h,00584h	; b410
	defw 01584h,01583h,01582h,01581h,01580h,0157fh,0157eh,0157dh	; b420
	defw 0157ch,0157bh,00579h,0057ah,01578h,01577h,01576h,01575h	; b430
	defw 00585h,00586h,00587h,00588h,00589h,00589h,0058ah,0058bh	; b440
	defw 0058ch,0058dh,0058eh,0058fh,00590h,00591h,00592h,00593h	; b450
	defw 00594h,00595h,01591h,00590h,0158fh,0158eh,0158dh,0158ch	; b460
	defw 0158bh,0158ah,00589h,00589h,01588h,01587h,01586h,01585h	; b470
	defw 00596h,00597h,00598h,00534h,00534h,00534h,00534h,00599h	; b480
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,0059ah	; b490
	defw 0059bh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b4a0
	defw 00534h,00534h,00534h,00534h,00534h,0059ch,01597h,01596h	; b4b0
	defw 0059dh,0059eh,0059fh,00534h,00534h,00534h,00534h,00599h	; b4c0
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b4d0
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b4e0
	defw 00534h,00534h,00534h,00534h,00534h,005a1h,0159eh,0059dh	; b4f0
	defw 0059dh,005a2h,005a3h,00534h,00534h,00534h,00534h,00599h	; b500
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b510
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b520
	defw 00534h,00534h,00534h,00534h,00534h,005a4h,015a2h,0059dh	; b530
	defw 005a5h,005a6h,005a7h,005a8h,005a8h,005a8h,005a8h,005a9h	; b540
	defw 005a8h,005a8h,005a8h,005a8h,005a8h,005a8h,005a8h,005aah	; b550
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b560
	defw 00534h,00534h,00534h,00534h,00534h,005abh,015a6h,015a5h	; b570
	defw 005ach,005adh,005aeh,00534h,00534h,00534h,00534h,00599h	; b580
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b590
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b5a0
	defw 00534h,00534h,00534h,00534h,00534h,005afh,015adh,015ach	; b5b0
	defw 005b0h,005b1h,005b2h,00534h,00534h,00534h,00534h,00599h	; b5c0
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b5d0
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b5e0
	defw 00534h,00534h,00534h,00534h,00534h,005b3h,005b4h,015b0h	; b5f0
	defw 005b5h,005b6h,005b7h,00534h,00534h,00534h,00534h,00599h	; b600
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b610
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b620
	defw 00534h,00534h,00534h,00534h,00534h,005b8h,015b6h,015b5h	; b630
	defw 005b9h,005bah,005bbh,005a8h,005a8h,005a8h,005a8h,005a9h	; b640
	defw 005a8h,005a8h,005a8h,005a8h,005a8h,005a8h,005a8h,005aah	; b650
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b660
	defw 00534h,00534h,00534h,00534h,00534h,005bch,015bah,015b9h	; b670
	defw 005bdh,005beh,005b2h,00534h,00534h,00534h,00534h,00599h	; b680
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b690
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b6a0
	defw 00534h,00534h,00534h,00534h,00534h,005a0h,015beh,015bdh	; b6b0
	defw 005bfh,005c0h,005c1h,00534h,00534h,00534h,00534h,00599h	; b6c0
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b6d0
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b6e0
	defw 00534h,00534h,00534h,00534h,00534h,005c2h,015c0h,015bfh	; b6f0
	defw 005c3h,005c4h,005c5h,00534h,00534h,00534h,00534h,00599h	; b700
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b710
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b720
	defw 00534h,00534h,00534h,00534h,00534h,005c6h,015c4h,015c3h	; b730
	defw 0059dh,005c7h,005c8h,005a8h,005a8h,005a8h,005a8h,005a9h	; b740
	defw 005a8h,005a8h,005a8h,005a8h,005a8h,005a8h,005a8h,005aah	; b750
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b760
	defw 00534h,00534h,00534h,00534h,00534h,005c9h,015c7h,0059dh	; b770
	defw 0059dh,005cah,005cbh,00534h,00534h,00534h,00534h,00599h	; b780
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b790
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b7a0
	defw 00534h,00534h,00534h,00534h,00534h,005cch,015cah,0059dh	; b7b0
	defw 0059dh,005cdh,005ceh,00534h,00534h,00534h,00534h,00599h	; b7c0
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b7d0
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b7e0
	defw 00534h,00534h,00534h,00534h,00534h,005cfh,015cdh,0059dh	; b7f0
	defw 005d0h,005d1h,005d2h,00534h,00534h,00534h,00534h,00599h	; b800
	defw 00534h,00534h,00534h,00534h,00534h,00534h,00534h,005a0h	; b810
	defw 0059dh,00534h,00534h,00534h,00534h,00534h,00534h,00534h	; b820
	defw 00534h,00534h,00534h,00534h,00534h,005d3h,015d1h,015d0h	; b830
	defw 005d4h,005d5h,005d6h,005d7h,005d7h,005d7h,005d8h,005d9h	; b840
	defw 005dah,005dbh,005dch,005ddh,005deh,005dfh,005d7h,005e0h	; b850
	defw 005e1h,005d7h,015dfh,015deh,015ddh,015dch,015dbh,015dah	; b860
	defw 005e2h,015d8h,005d7h,005d7h,005d7h,015d6h,015d5h,015d4h	; b870
	defw 005e3h,005e4h,005e5h,005e6h,0059dh,005e7h,005e8h,005e9h	; b880
	defw 005eah,005ebh,005ech,005edh,005eeh,005efh,005f0h,005f1h	; b890
	defw 015f1h,015f0h,015efh,005eeh,015edh,015ech,015ebh,015eah	; b8a0
	defw 015e9h,015e8h,015e7h,0059dh,015e6h,015e5h,015e4h,015e3h	; b8b0
	defw 005f2h,005f3h,005f4h,005f5h,005f6h,005f7h,005f8h,005f9h	; b8c0
	defw 005fah,005fbh,005fch,005fdh,005feh,005ffh,00600h,00601h	; b8d0
	defw 01601h,01600h,015ffh,005feh,015fdh,015fch,015fbh,015fah	; b8e0
	defw 015f9h,015f8h,015f7h,015f6h,015f5h,015f4h,015f3h,015f2h	; b8f0

; ----------------------------------------------------------------------
; DATOS pantalla_del_titulo: 24 filas de 32 casillas; las diez primeras son
;   las letras
;   0xb900..0xbf00  (1536 bytes)
DATA_pantalla_del_titulo:
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00603h,00604h	; b900
	defw 00605h,00605h,00605h,00606h,00602h,00602h,00602h,00602h	; b910
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; b920
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; b930
	defw 00602h,00602h,00602h,00602h,00602h,00607h,00608h,00609h	; b940
	defw 0060ah,0060ah,0060ah,0060bh,00602h,00602h,00602h,00602h	; b950
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; b960
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; b970
	defw 00602h,00602h,00602h,00602h,0060ch,0060dh,0060eh,0060fh	; b980
	defw 00610h,00611h,00612h,00611h,00613h,00614h,00615h,00611h	; b990
	defw 00612h,00602h,00616h,00617h,00618h,00619h,0061ah,0061bh	; b9a0
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; b9b0
	defw 00602h,00602h,00602h,00602h,0061ch,0061dh,00602h,0061ch	; b9c0
	defw 0061eh,0061fh,00620h,0061fh,00621h,00622h,00623h,0061fh	; b9d0
	defw 00620h,00602h,00602h,00624h,00625h,00626h,00627h,00602h	; b9e0
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; b9f0
	defw 00602h,00602h,00602h,00602h,00628h,00629h,0062ah,0062bh	; ba00
	defw 0062ch,0062dh,00620h,0062dh,0062eh,0062fh,00630h,00631h	; ba10
	defw 00632h,00633h,00634h,00635h,00636h,00637h,00602h,00602h	; ba20
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; ba30
	defw 00602h,00602h,00602h,00602h,00638h,00639h,0063ah,0063bh	; ba40
	defw 0063ch,0063dh,0063eh,0063dh,0063eh,0063fh,00640h,00641h	; ba50
	defw 00642h,00643h,00644h,00645h,00646h,00602h,00602h,00602h	; ba60
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; ba70
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00647h	; ba80
	defw 00648h,00611h,00613h,00649h,0064ah,00611h,00612h,00602h	; ba90
	defw 0064bh,0064ch,0064dh,0064eh,0064bh,0064ch,0064fh,00611h	; baa0
	defw 00650h,00651h,00652h,00602h,00602h,00602h,00602h,00602h	; bab0
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00653h	; bac0
	defw 00654h,0061fh,00655h,00656h,00657h,0061fh,00620h,00602h	; bad0
	defw 0061fh,00658h,00659h,0065ah,0061fh,00658h,0065bh,0065ch	; bae0
	defw 0065dh,0065eh,00602h,00602h,00602h,00602h,00602h,00602h	; baf0
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; bb00
	defw 00602h,0062dh,0065fh,00660h,00661h,00662h,00663h,00664h	; bb10
	defw 00662h,00663h,00665h,00666h,00662h,00663h,00667h,0062dh	; bb20
	defw 00668h,00669h,0066ah,00602h,00602h,00602h,00602h,00602h	; bb30
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; bb40
	defw 00602h,0066bh,0066ch,0066dh,0066eh,0066fh,00670h,00671h	; bb50
	defw 0066fh,00670h,00672h,00673h,0066fh,00670h,00674h,00675h	; bb60
	defw 00676h,00677h,00678h,00602h,00602h,00602h,00602h,00602h	; bb70
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; bb80
	defw 00602h,00679h,0067ah,00602h,00602h,00602h,00602h,0067bh	; bb90
	defw 0167bh,00602h,00602h,00602h,00602h,0167ah,01679h,00602h	; bba0
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; bbb0
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; bbc0
	defw 00602h,00602h,0067ch,0067dh,0067eh,0067fh,00680h,00681h	; bbd0
	defw 01681h,01680h,0167fh,0167eh,0167dh,0167ch,00602h,00602h	; bbe0
	defw 00602h,00602h,00602h,00602h,00602h,00602h,00602h,00602h	; bbf0
	defw 00602h,00602h,00602h,00602h,00682h,00683h,00684h,00602h	; bc00
	defw 00602h,00602h,00602h,00685h,00686h,00687h,00688h,00689h	; bc10
	defw 01689h,01688h,01687h,01686h,01685h,00602h,00602h,00602h	; bc20
	defw 00602h,01684h,01683h,01682h,00602h,00602h,00602h,00602h	; bc30
	defw 00602h,0068ah,0068bh,0068ch,0068dh,0068eh,0068fh,00690h	; bc40
	defw 00691h,00602h,00602h,00602h,00692h,00693h,00694h,00695h	; bc50
	defw 01695h,01694h,01693h,01692h,00602h,00602h,00602h,01691h	; bc60
	defw 01690h,0168fh,0168eh,0168dh,0168ch,0168bh,0168ah,00602h	; bc70
	defw 00696h,00697h,00698h,00699h,0069ah,0069bh,0069ch,0069dh	; bc80
	defw 0069eh,0069fh,006a0h,00602h,006a1h,006a2h,006a3h,006a4h	; bc90
	defw 016a4h,016a3h,016a2h,016a1h,00602h,016a0h,0169fh,0169eh	; bca0
	defw 0169dh,0169ch,0169bh,0169ah,01699h,01698h,01697h,01696h	; bcb0
	defw 006a5h,006a6h,006a7h,006a8h,006a9h,006a9h,006a9h,006a9h	; bcc0
	defw 006aah,006abh,006ach,006adh,006aeh,006afh,006b0h,006b1h	; bcd0
	defw 016b1h,016b0h,016afh,016aeh,016adh,016ach,016abh,016aah	; bce0
	defw 016a9h,016a9h,016a9h,016a9h,016a8h,016a7h,016a6h,016a5h	; bcf0
	defw 006b2h,006b3h,006b4h,006b5h,006b6h,00602h,00602h,00602h	; bd00
	defw 006b7h,006b8h,00602h,006b9h,006bah,006bbh,006bch,006bdh	; bd10
	defw 016bdh,016bch,016bbh,016bah,016b9h,00602h,016b8h,016b7h	; bd20
	defw 00602h,00602h,00602h,016b6h,016b5h,016b4h,016b3h,016b2h	; bd30
	defw 006beh,006bfh,006c0h,006c1h,006c2h,00602h,00602h,00602h	; bd40
	defw 006b7h,006c3h,006c4h,006c5h,006c6h,006c7h,006c8h,006c9h	; bd50
	defw 016c9h,016c8h,016c7h,016c6h,016c5h,016c4h,016c3h,016b7h	; bd60
	defw 00602h,00602h,00602h,016c2h,016c1h,016c0h,016bfh,016beh	; bd70
	defw 006cah,006cbh,006cch,006cdh,006ceh,006cfh,00602h,00602h	; bd80
	defw 00602h,006b7h,006d0h,006d1h,006d2h,006d3h,006d4h,006d5h	; bd90
	defw 016d5h,016d4h,016d3h,006d6h,016d1h,016d0h,016b7h,00602h	; bda0
	defw 00602h,00602h,016cfh,016ceh,016cdh,016cch,016cbh,016cah	; bdb0
	defw 006d7h,006d8h,006d9h,036b7h,00602h,00602h,006dah,00602h	; bdc0
	defw 00602h,00602h,006dbh,006dch,006ddh,006deh,006dfh,006e0h	; bdd0
	defw 016e0h,016dfh,016deh,016ddh,016dch,016dbh,00602h,00602h	; bde0
	defw 00602h,016dah,00602h,00602h,026b7h,016d9h,016d8h,016d7h	; bdf0
	defw 006e1h,006e2h,006e3h,006e4h,026a9h,026a9h,006e5h,006e6h	; be00
	defw 00602h,00602h,006e7h,006e8h,00602h,006e9h,006eah,006ebh	; be10
	defw 016ebh,016eah,016e9h,00602h,016e8h,016e7h,00602h,00602h	; be20
	defw 016e6h,016e5h,036a9h,036a9h,016e4h,016e3h,016e2h,016e1h	; be30
	defw 00602h,006ech,006edh,006eeh,006efh,006f0h,00602h,006f1h	; be40
	defw 00602h,00602h,00602h,00602h,00602h,006f2h,006f3h,006f4h	; be50
	defw 016f4h,016f3h,016f2h,00602h,00602h,00602h,00602h,00602h	; be60
	defw 016f1h,00602h,016f0h,016efh,016eeh,016edh,016ech,00602h	; be70
	defw 00602h,00602h,006f5h,006f6h,006f7h,006f8h,00602h,00602h	; be80
	defw 00602h,00602h,00602h,00602h,00602h,006f9h,006fah,006fbh	; be90
	defw 016fbh,016fah,016f9h,00602h,00602h,00602h,00602h,00602h	; bea0
	defw 00602h,00602h,016f8h,016f7h,016f6h,016f5h,00602h,00602h	; beb0
	defw 00602h,006fch,006fdh,006e2h,006feh,00602h,00602h,00602h	; bec0
	defw 00602h,00602h,00602h,00602h,00602h,006ffh,00700h,00701h	; bed0
	defw 01701h,01700h,016ffh,00602h,00602h,00602h,00602h,00602h	; bee0
	defw 00602h,00602h,00602h,016feh,016e2h,016fdh,016fch,00602h	; bef0

; ----------------------------------------------------------------------
; DATOS franja_de_arriba: GIRLY BLOCK, cuatro filas
;   0xbf00..0xc000  (256 bytes)
DATA_franja_de_arriba:
	defw 00703h,00704h,00705h,00706h,00707h,00708h,00709h,0070ah	; bf00
	defw 0070bh,0070ch,00702h,0070dh,0070eh,0070fh,00710h,00711h	; bf10
	defw 00712h,00713h,00714h,00715h,00716h,00702h,00717h,00718h	; bf20
	defw 00719h,0071ah,0071bh,0071ch,0071dh,0071eh,0071fh,00720h	; bf30
	defw 00715h,00721h,00722h,00723h,00724h,00725h,00726h,00727h	; bf40
	defw 00728h,00729h,00702h,0072ah,0072bh,0072ch,0072dh,0072eh	; bf50
	defw 0072fh,00730h,00731h,00715h,00732h,00702h,00725h,00733h	; bf60
	defw 0072fh,00715h,00734h,00735h,00736h,00737h,00738h,00702h	; bf70
	defw 00739h,0073ah,0073bh,0073ch,00724h,00725h,0073dh,0073eh	; bf80
	defw 0073fh,00740h,00741h,00742h,00743h,00744h,00745h,0072eh	; bf90
	defw 00746h,00747h,00748h,00749h,0074ah,0074bh,0074ch,0074dh	; bfa0
	defw 0074eh,00739h,0074ah,0074bh,0074fh,00750h,00751h,00752h	; bfb0
	defw 00753h,00754h,00755h,00756h,00757h,00758h,00759h,0075ah	; bfc0
	defw 0075bh,0075ch,0075dh,0075eh,0075fh,00760h,00702h,00761h	; bfd0
	defw 00762h,00762h,00763h,00764h,00762h,00765h,00766h,00762h	; bfe0
	defw 00767h,00753h,00762h,00765h,00768h,00769h,0076ah,00745h	; bff0
