; ==========================================================================
; GIRLY BLOCK - MSX2 (The Links) - banco 0: fijo en 0x4000: el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", la direccion de inicio y ceros
;   0x4000..0x4010  (16 bytes)
DATA_cabecera:
	defb 041h,042h	; 4000
	defw 04010h	; 4002  -> inicio
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4004  ............

; ======================================================================
; CODIGO 0x4010..0x4164  (340 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El arranque: gancho de interrupcion, memoria a cero, que hay en las otras ranuras y la primera pantalla
; ----------------------------------------------------------------------
inicio:		; INIT de la cabecera
	di			;4010   ; sin interrupciones mientras se cambia el gancho
	ld sp,0f280h		;4011   ; la pila, por debajo del area de la BIOS
	ld hl,0c3f1h		;4014   ; en memoria F1 C3: `pop af`, que tira la vuelta a la BIOS, y el codigo de `jp`
	ld (0fd9ah),hl		;4017   ; en H.KEYI, por donde la BIOS pasa en cada interrupcion
	ld hl,07cd5h		;401a   ; la rutina de cada cuadro, 0x7CD5
	ld (0fd9ch),hl		;401d   ; es la direccion de ese `jp`
	ld hl,0e000h		;4020   ; de 0xE000 a 0xE567, todas las variables
	ld de,0e001h		;4023   ; los avisos del jugador
	ld bc,00567h		;4026
	ld (hl),000h		;4029   ; el primer cero, que ldir va copiando
	ldir		;402b   ; hasta 1.384 bytes
	call 00138h		;402d   ; BIOS RSLREG - Reads the primary slot register | la ranura de la pagina 1 esta en los bits 2 y 3
	rrca			;4030   ; dos veces a la derecha
	rrca			;4031
	and 003h		;4032   ; se queda con esos dos bits
	ld c,a			;4034
	ld b,000h		;4035
	ld hl,0fcc1h		;4037   ; EXPTBL, la tabla de ranuras ampliadas de la BIOS
	add hl,bc			;403a
	ld c,a			;403b
	ld a,(hl)			;403c
	and 080h		;403d   ; el bit 7 dice si esta ranura esta ampliada
	or c			;403f   ; y se junta con el numero de ranura
	ld c,a			;4040
	inc hl			;4041   ; cuatro bytes mas alla, que subranura tiene puesta cada una
	inc hl			;4042
	inc hl			;4043
	inc hl			;4044
	ld a,(hl)			;4045
	and 00ch		;4046   ; la de la pagina 1
	or c			;4048   ; ya es un numero de los que quiere ENASLT
	ld (0e440h),a		;4049   ; donde esta este cartucho: hace falta para volver despues de mirar otras ranuras
	ei			;404c   ; ya se puede: el gancho esta puesto
	call busca_la_red		;404d   ; el adaptador de red de THE LINKS
	call busca_dires		;4050   ; el cartucho Dires, para guardar en su SRAM
	call comprueba_la_rom		;4053   ; y comprueba la propia ROM, banco a banco
	call presenta		;4056   ; THE LINKS PRESENTS
al_titulo:		; Aqui se vuelve al acabar una partida
	call titulo		;4059   ; espera a que se pulse un boton
otra_partida:		; Partida nueva
	ld hl,01000h		;405c   ; experiencia 0 y montaje 0x10: dos piernas, primer cuerpo, segunda arma
	ld (0e3a2h),hl		;405f   ; el robot del jugador 1
	ld (0e3b2h),hl		;4062   ; y el del 2
	ld hl,0e449h		;4065   ; las vidas
	ld (hl),003h		;4068   ; tres vidas
	ld hl,0e44ah		;406a   ; si el titulo hay que dibujarlo
	ld (hl),0ffh		;406d   ; el proximo menu se dibuja entero
	ld hl,0e44eh		;406f   ; la puerta
	ld (hl),020h		;4072   ; la 32 no es una puerta: es el sitio donde se empieza
menu_principal:		; 1 PLAYER o 2 PLAYERS
	ld sp,0f280h		;4074   ; se vuelve aqui desde cualquier sitio, asi que la pila empieza de nuevo
	ld hl,menu_principal		;4077   ; la direccion de vuelta de lo que se elija
	push hl			;407a
	ld hl,0468fh		;407b   ; el texto de 1 PLAYER y 2 PLAYERS
	ld bc,002ffh		;407e   ; dos opciones; vale cualquiera de los dos mandos
	call menu		;4081
	ret c			;4084   ; con el boton B, al mismo menu
	or a			;4085   ; la primera opcion
	jp z,menu_de_uno		;4086
	jp menu_de_dos		;4089   ; un combate de dos
menu_de_uno:		; BATTLE MODE, CONSTRUCTION, PASSWORD y LINKS
	ld hl,0e448h		;408c   ; 0xFF, un jugador; 0, dos
	ld (hl),0ffh		;408f   ; un solo jugador
	ld hl,0e44dh		;4091   ; si se juega por la red
	ld (hl),000h		;4094   ; y sin red
	ld hl,046a7h		;4096
	ld bc,00400h		;4099   ; cuatro opciones, con el mando 1
	call menu		;409c
	ret c			;409f   ; el boton B vuelve al menu de antes
	call quita_los_textos		;40a0   ; funde a negro lo de abajo y deja el titulo
	ld hl,menu_de_uno		;40a3   ; al terminar lo que se elija, otra vez a este menu
	push hl			;40a6   ; como si se hubiera llamado desde alli
	cp 000h		;40a7   ; 0, BATTLE MODE: la partida
	jp z,partida		;40a9
	cp 001h		;40ac   ; 1, CONSTRUCTION: montar el robot
	jp z,construye		;40ae
	cp 002h		;40b1   ; 2, PASSWORD
	jp z,menu_clave		;40b3
	jp por_la_red		;40b6   ; 3, LINKS: por el modem
menu_de_dos:		; Cada jugador elige robot y se empieza
	ld hl,0e448h		;40b9   ; 0xFF, un jugador; 0, dos
	ld (hl),000h		;40bc
	ld hl,046d8h		;40be   ; NORMAL, CONSTRUCTION y PASSWORD para el jugador 1
	ld bc,00300h		;40c1   ; tres opciones, mando 1
	call pide_robot		;40c4   ; pide el robot del jugador 1
	ret c			;40c7
	ld hl,04707h		;40c8   ; lo mismo para el jugador 2
	ld bc,00301h		;40cb   ; tres opciones, mando 2
	call pide_robot		;40ce   ; y el del 2
	ret c			;40d1
	ld hl,0e44ah		;40d2   ; si el titulo hay que dibujarlo
	ld (hl),0ffh		;40d5
	ld hl,menu_de_dos		;40d7   ; al acabar el combate se vuelve a preguntar
	push hl			;40da
un_combate_suelto:		; Con el fondo y los colores de siempre
	ld hl,0bb20h		;40db   ; los colores del fondo de combate
	ld (0e48ah),hl		;40de   ; los colores del fondo
	ld hl,09b00h		;40e1   ; la pantalla de la calle con la escalera
	ld (0e48ch),hl		;40e4   ; con esos dos, el fondo y los colores
	jp combate		;40e7   ; y a pelear
pide_robot:		; El menu de un jugador, en el modo de dos
	call menu		;40ea
	ret c			;40ed
	cp 000h		;40ee   ; NORMAL: se queda con el robot que tenga
	ret z			;40f0
	call quita_los_textos		;40f1
	cp 001h		;40f4   ; CONSTRUCTION
	jp z,construye		;40f6
	jp menu_clave		;40f9   ; PASSWORD
menu:		; Dibuja el menu de HL y devuelve en A la opcion; acarreo si se sale con el boton B
	ld (0e434h),hl		;40fc   ; los textos
	ld (0e430h),bc		;40ff   ; C, que mando manda; B, cuantas opciones
	call menu_dibuja		;4103
	call menu_elige		;4106   ; y espera la eleccion
	push af			;4109   ; la opcion elegida se guarda mientras se borra
	ld bc,00700h		;410a   ; solo se apagan siete colores: los del titulo se quedan
	call apaga_algunos		;410d
	call espera_al_fundido		;4110
	pop af			;4113
	ret			;4114
menu_dibuja:		; El titulo, los textos y el fundido
	ld a,(0e44ah)		;4115   ; si hay que dibujarlo todo o solo cambiar los textos
	or a			;4118
	jr z,menu_solo_textos		;4119
	call empieza_pantalla		;411b   ; pantalla nueva
	ld hl,01000h		;411e   ; el titulo empieza en la fila 32 de la pantalla
	ld de,0b900h		;4121
	ld c,00ah		;4124   ; diez filas de casillas: las letras sin el robot
	call pinta_filas		;4126   ; de dos bytes por casilla
	ld hl,0ba40h		;4129   ; los colores azules del menu
	call enciende_colores		;412c
	jr menu_textos		;412f
menu_solo_textos:		; El titulo ya esta puesto
	call cierra_interrupcion		;4131   ; sin interrupciones del VDP
	call calla_musica		;4134   ; calla lo que sonara
	ld hl,04164h		;4137   ; una orden del VDP que borra de la linea 128 a la 191
	call orden_de_tabla		;413a
	ld hl,0ba40h		;413d
	ld bc,00700h		;4140
	call enciende_algunos		;4143   ; solo cambian los colores de los textos
menu_textos:
	ld de,(0e434h)		;4146   ; los textos del menu
	call escribe_textos		;414a
	ld a,(0e44bh)		;414d   ; solo en el menu de CONTINUE se ensenian las vidas
	or a			;4150
	call nz,menu_vidas		;4151
	call ensenia_pantalla		;4154   ; ya se puede ver
	ld hl,0e44ah		;4157   ; si el titulo hay que dibujarlo
	ld (hl),000h		;415a   ; la proxima vez basta con los textos
	ld a,007h		;415c   ; la musica del menu
	call toca		;415e
	jp espera_al_fundido		;4161

; ----------------------------------------------------------------------
; DATOS orden_borra_textos: Una orden del VDP: a cero de la linea 128 a la 191
;   0x4164..0x4173  (15 bytes)
DATA_orden_borra_textos:
	defb 000h,000h,000h,000h,000h,000h,080h,000h,000h,001h,040h,000h,000h,000h,0c0h	; 4164  ..........@....

; ======================================================================
; CODIGO 0x4173..0x4332  (447 bytes)
; ======================================================================


menu_vidas:		; El numero de vidas junto a CONTINUE
	ld hl,01412h		;4173
	call pon_sitio_de_letra		;4176   ; fila 18, columna 20
	ld a,(0e449h)		;4179   ; las vidas
	jp pone_numero		;417c   ; en dos cifras
menu_elige:		; Mueve la bola con arriba y abajo hasta que se pulse un boton
	ld hl,01412h		;417f   ; la bola, delante de la primera opcion
	call pon_bola		;4182
	ld hl,0e432h		;4185   ; la opcion que toca
	ld (hl),000h		;4188   ; empieza en la primera
menu_cuadro:
	call espera_cuadro		;418a
	ld hl,(0e518h)		;418d   ; lo que se pulsa y lo que se pulsaba, mando 1
	ld de,(0e51ah)		;4190   ; lo mismo del mando 2
	ld bc,00000h		;4194
	ld a,(0e430h)		;4197   ; 0, solo el mando 1; 1, solo el 2; 0xFF, los dos
	cp 001h		;419a
	jr z,menu_cuadro_2		;419c
	ld c,l			;419e   ; mando 1
	ld b,h			;419f
menu_cuadro_2:
	or a			;41a0
	jr z,menu_cuadro_3		;41a1
	ld a,c			;41a3   ; los dos a la vez
	or e			;41a4
	ld c,a			;41a5
	ld a,b			;41a6
	or d			;41a7
	ld b,a			;41a8
menu_cuadro_3:
	bit 4,c		;41a9   ; el boton A
	jr z,menu_cuadro_4		;41ab
	bit 4,b		;41ad   ; si ya estaba pulsado en el cuadro de antes no cuenta
	jr nz,menu_cuadro		;41af   ; sigue sin soltarlo
	ld a,016h		;41b1   ; el pitido de elegir
	call toca		;41b3
	ld a,(0e432h)		;41b6   ; la opcion que toca
	or a			;41b9
	ret			;41ba
menu_cuadro_4:
	bit 5,c		;41bb   ; el boton B
	jr z,menu_mueve		;41bd
	bit 5,b		;41bf   ; tambien tiene que estar recien pulsado
	jr nz,menu_cuadro		;41c1
	ld a,016h		;41c3   ; sonido 0x16: elegir o coger un premio
	call toca		;41c5
	scf			;41c8   ; acarreo: se sale sin elegir
	ret			;41c9
menu_mueve:
	ld a,c			;41ca
	rrca			;41cb   ; arriba y abajo son los bits 0 y 1: solo cuenta si hay uno y no los dos
	xor c			;41cc
	bit 0,a		;41cd
	jr z,menu_cuadro		;41cf   ; ni arriba ni abajo
	ld a,b			;41d1   ; y si ha cambiado desde el cuadro de antes
	xor c			;41d2
	ld b,a			;41d3
	rrca			;41d4
	xor b			;41d5
	bit 0,a		;41d6
	jr z,menu_cuadro		;41d8
	bit 0,c		;41da   ; el bit 0 es arriba
	ld hl,0e432h		;41dc   ; la opcion que toca
	jr z,menu_mueve_2		;41df
	dec (hl)			;41e1
	jp p,menu_bola		;41e2   ; desde la primera, hacia arriba, se pasa a la ultima
	ld a,(0e431h)		;41e5   ; cuantas opciones
	dec a			;41e8
	ld (hl),a			;41e9
	jr menu_bola		;41ea
menu_mueve_2:
	inc (hl)			;41ec   ; una mas abajo
	ld a,(0e431h)		;41ed   ; cuantas opciones
	cp (hl)			;41f0   ; desde la ultima, hacia abajo, a la primera
	jr nz,menu_bola		;41f1
	ld (hl),000h		;41f3   ; vuelve a la primera
menu_bola:
	ld a,(hl)			;41f5
	add a,012h		;41f6   ; las opciones van en las filas 18, 19...
	ld l,a			;41f8
	ld h,014h		;41f9   ; y la bola, en la columna 20
	call pon_bola		;41fb
	ld a,00ah		;41fe   ; el pitido de moverse
	call toca		;4200
	jr menu_cuadro		;4203   ; y a esperar otra vez
presenta:		; THE LINKS PRESENTS, y espera unos dos segundos
	call empieza_pantalla		;4205   ; pantalla nueva
	ld de,04736h		;4208   ; el letrero
	call escribe_textos		;420b
	ld hl,0bac0h		;420e   ; el fondo azul
	ld a,(0e44ch)		;4211   ; si alguna suma de la ROM no cuadra, otros colores
	or a			;4214
	jr z,presenta_2		;4215   ; la suma esta bien
	ld hl,0ba00h		;4217   ; la paleta de cuando no lo esta
presenta_2:
	call enciende_colores		;421a
	call ensenia_pantalla		;421d
	ld a,01ah		;4220   ; la musica de esta pantalla
	call toca		;4222
	ld bc,00060h		;4225   ; 96 cuadros
presenta_3:
	push bc			;4228   ; guarda la cuenta
	call espera_cuadro		;4229
	pop bc			;422c   ; un cuadro menos
	dec bc			;422d
	ld a,c			;422e
	or b			;422f
	jr nz,presenta_3		;4230   ; hasta cero
	jp funde_a_negro		;4232   ; funde y sigue
titulo:		; El titulo grande: el robot y GIRLY BLOCK
	call empieza_pantalla		;4235
	ld de,0b900h		;4238   ; una pantalla entera del banco 1
	call pinta_pantalla		;423b
	ld hl,0ba20h		;423e   ; sus colores
	call enciende_colores		;4241
	call ensenia_pantalla		;4244
	ld a,001h		;4247   ; la musica del titulo
	call toca		;4249
titulo_espera:
	call espera_cuadro		;424c
	ld a,(0e518h)		;424f   ; el mando 1
	ld b,a			;4252   ; los dos mandos valen
	ld a,(0e51ah)		;4253   ; el mando 2
	or b			;4256   ; cualquiera de los dos
	bit 4,a		;4257   ; el boton A
	jr z,titulo_espera		;4259
	jp funde_a_negro		;425b

; ----------------------------------------------------------------------
; Los finales de la partida de un jugador
; ----------------------------------------------------------------------
gana:		; Ha caido el ultimo jefe: GREAT!
	ld de,0474ch		;425e   ; YOU DESTROYED OMEGA. AND RESCUED THE GIRL'S LIFE...
	call textos_y_puntos		;4261
	ld a,002h		;4264   ; la musica del final
	call toca		;4266
	ld bc,00f00h		;4269   ; hasta 3.840 cuadros, o un boton
	call espera_un_boton		;426c
	jp al_titulo		;426f   ; vuelve a empezar por el titulo
pierde:		; El robot del jugador ha caido
	ld de,047b4h		;4272   ; NO! NO! OH! MY GOD!...
	call pantalla_de_textos		;4275
	call pone_puntos		;4278   ; y los puntos
	ld a,(0e449h)		;427b   ; si era la ultima vida se pone tambien GAME OVER
	cp 001h		;427e   ; queda una
	call z,pone_game_over		;4280
	ld a,004h		;4283   ; la musica de la derrota
	call toca		;4285
	ld bc,00400h		;4288   ; 1.024 cuadros, o un boton
	call espera_un_boton		;428b
	jp c,al_titulo		;428e   ; si nadie pulsa, al titulo
	ld a,(0e449h)		;4291   ; las vidas
	dec a			;4294   ; una vida menos
	ld (0e449h),a		;4295   ; las vidas
	jp z,otra_partida		;4298   ; sin vidas, partida nueva
pregunta_si_sigue:		; CONTINUE o NEW GAME
	ld hl,0e44bh		;429b   ; si se ensenian las vidas
	ld (hl),0ffh		;429e
	ld hl,04808h		;42a0   ; los dos textos
	ld bc,00200h		;42a3   ; dos opciones con el mando 1
	call menu		;42a6
	ld hl,0e44bh		;42a9   ; si se ensenian las vidas
	ld (hl),000h		;42ac
	jr c,pregunta_si_sigue		;42ae   ; el boton B no vale aqui: vuelve a preguntar
	jp z,menu_de_uno		;42b0   ; CONTINUE vuelve al menu de un jugador, con la experiencia y el montaje de antes
	jp otra_partida		;42b3   ; NEW GAME lo pone todo a cero
pone_game_over:
	ld de,0481fh		;42b6
	jp escribe_textos		;42b9
pone_puntos:		; SCORE y cinco cifras
	call cierra_interrupcion		;42bc
	ld de,0482ch		;42bf
	call escribe_textos_de_color		;42c2
	call calcula_puntos		;42c5   ; los puntos no se han ido sumando: se calculan ahora
	call puntos_a_letras		;42c8   ; en letras, en 0xC806
	ld hl,0100eh		;42cb
	call direccion_de_letra		;42ce
	ld de,0c806h		;42d1   ; los puntos, en letras
	ld bc,00502h		;42d4   ; cinco cifras de color 2
pone_puntos_2:
	push de			;42d7
	push bc			;42d8   ; lo que falta y el color
	ld a,(de)			;42d9   ; la cifra
	call escribe_letra_grande		;42da
	pop bc			;42dd   ; y a la siguiente
	pop de			;42de
	inc de			;42df
	djnz pone_puntos_2		;42e0
	call abre_interrupcion		;42e2
	ret			;42e5
pantalla_de_textos:		; Borra, escribe los textos de DE y los ensenia
	push de			;42e6
	call empieza_pantalla		;42e7   ; pantalla nueva
	pop de			;42ea
	call escribe_textos		;42eb   ; los textos
	ld hl,0ba40h		;42ee   ; los colores del menu
	call enciende_colores		;42f1
	jp ensenia_pantalla		;42f4

; ----------------------------------------------------------------------
; LINKS: el combate contra un robot que llega por el modem. Comprobado hasta la pantalla de entrada del adaptador; lo de detras, solo leido
; ----------------------------------------------------------------------
por_la_red:
	ld a,(0e442h)		;42f7   ; si esta el adaptador de red
	or a			;42fa   ; sin el adaptador de red en una ranura la opcion no hace nada
	ret z			;42fb
	call empieza_pantalla		;42fc
	ld hl,0ba00h		;42ff
	call pon_paleta		;4302
	call 00072h		;4305   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | el programa del adaptador trabaja en SCREEN 2
	call 00156h		;4308   ; BIOS KILBUF - Clears keyboard buffer | olvida las teclas pulsadas
	call red_ficha		;430b   ; deja en 0xC800 el nombre del programa, los puntos y el robot
	call llama_a_la_red		;430e   ; y le da el mando al cartucho de red
	call red_lee_ficha		;4311   ; de lo que ha dejado alli sale el robot contrario
	ld hl,0e448h		;4314   ; 0xFF, un jugador; 0, dos
	ld (hl),000h		;4317
	ld hl,0e44dh		;4319   ; si se juega por la red
	ld (hl),0ffh		;431c   ; combate suelto contra la maquina
	jp un_combate_suelto		;431e
red_ficha:		; Lo que se le pasa al adaptador, desde 0xC800
	ld hl,04332h		;4321   ; CMP001, el nombre de este programa en la red
	ld de,0c800h		;4324   ; lo que se manda por la red
	ld bc,00006h		;4327   ; seis letras
	ldir		;432a
	call calcula_puntos		;432c
	jp red_ficha_letras		;432f

; ----------------------------------------------------------------------
; DATOS nombre_en_la_red: CMP001
;   0x4332..0x4338  (6 bytes)
DATA_nombre_en_la_red:
	defb 043h,04dh,050h,030h,030h,031h	; 4332

; ======================================================================
; CODIGO 0x4338..0x43e7  (175 bytes)
; ======================================================================


calcula_puntos:		; HL = (puerta x 256 + experiencia cambiada de signo) x 8
	ld hl,(0e44dh)		;4338   ; H, la ultima puerta que se ha pisado
	ld a,(0e3a2h)		;433b   ; la experiencia
	neg		;433e   ; cuanta mas se tiene, menos puntos
	ld l,a			;4340
	add hl,hl			;4341   ; por ocho
	add hl,hl			;4342
	add hl,hl			;4343
	ld (0e3a0h),hl		;4344   ; la ficha del robot del jugador 1; antes, los puntos
	ret			;4347
red_lee_ficha:
	jp red_saca_robot		;4348
red_ficha_letras:
	call puntos_a_letras		;434b
	call experiencia_a_letras		;434e
	jp montaje_a_letras		;4351
puntos_a_letras:		; Los puntos en cinco letras, con espacios delante
	ld hl,(0e3a0h)		;4354   ; los puntos
	ld de,02710h		;4357   ; 10.000
	ld b,0ffh		;435a   ; empieza en -1 para que la primera resta cuente 0
puntos_a_letras_2:
	inc b			;435c   ; una vez mas
	or a			;435d
	sbc hl,de		;435e   ; cabe otra
	jr nc,puntos_a_letras_2		;4360
	add hl,de			;4362   ; le devuelve la que sobraba
	ld a,b			;4363
	add a,030h		;4364   ; la cifra en ASCII
	ld (0c806h),a		;4366   ; la primera cifra
	ld de,003e8h		;4369   ; 1.000
	ld b,0ffh		;436c
puntos_a_letras_3:
	inc b			;436e
	or a			;436f
	sbc hl,de		;4370
	jr nc,puntos_a_letras_3		;4372
	add hl,de			;4374
	ld a,b			;4375
	add a,030h		;4376
	ld (0c807h),a		;4378   ; la segunda cifra
	ld de,00064h		;437b   ; 100
	ld b,0ffh		;437e
puntos_a_letras_4:
	inc b			;4380
	or a			;4381
	sbc hl,de		;4382
	jr nc,puntos_a_letras_4		;4384
	add hl,de			;4386
	ld a,b			;4387
	add a,030h		;4388
	ld (0c808h),a		;438a   ; la tercera cifra
	ld de,0000ah		;438d   ; 10
	ld b,0ffh		;4390
puntos_a_letras_5:
	inc b			;4392
	or a			;4393
	sbc hl,de		;4394
	jr nc,puntos_a_letras_5		;4396
	add hl,de			;4398
	ld a,b			;4399
	add a,030h		;439a
	ld (0c809h),a		;439c   ; la cuarta cifra
	ld a,l			;439f
	add a,030h		;43a0
	ld (0c80ah),a		;43a2   ; la quinta cifra
	ld hl,0c806h		;43a5   ; los puntos, en letras
	ld b,004h		;43a8   ; los ceros de delante, menos el ultimo, a espacios
puntos_a_letras_6:
	ld a,(hl)			;43aa
	cp 030h		;43ab   ; es un cero
	ret nz			;43ad   ; en cuanto hay otra cifra se deja
	ld (hl),020h		;43ae   ; un espacio
	inc hl			;43b0
	djnz puntos_a_letras_6		;43b1
	ret			;43b3
experiencia_a_letras:
	ld hl,043e7h		;43b4   ; seis ceros de partida
	ld de,0c80bh		;43b7   ; la experiencia, en letras
	ld bc,00006h		;43ba
	ldir		;43bd
	ex de,hl			;43bf   ; HL, detras de los seis ceros
	ld a,(0e3a2h)		;43c0   ; la experiencia del jugador 1
	ld b,0ffh		;43c3   ; cuantas centenas
experiencia_a_letras_2:
	inc b			;43c5
	sub 064h		;43c6   ; las centenas
	jr nc,experiencia_a_letras_2		;43c8   ; cabe otra
	add a,064h		;43ca   ; lo que sobro
	ld c,a			;43cc
	ld a,b			;43cd
	add a,030h		;43ce
	ld (hl),a			;43d0   ; centenas, en letra
	inc hl			;43d1
	ld a,c			;43d2
	ld b,0ffh		;43d3   ; cuantas decenas
experiencia_a_letras_3:
	inc b			;43d5
	sub 00ah		;43d6   ; las decenas
	jr nc,experiencia_a_letras_3		;43d8
	add a,00ah		;43da
	ld c,a			;43dc
	ld a,b			;43dd
	add a,030h		;43de
	ld (hl),a			;43e0   ; decenas, en letra
	inc hl			;43e1
	ld a,c			;43e2
	add a,030h		;43e3   ; y lo que queda, las unidades
	ld (hl),a			;43e5
	ret			;43e6

; ----------------------------------------------------------------------
; DATOS seis_ceros: La experiencia y el montaje, en letras
;   0x43e7..0x43ed  (6 bytes)
DATA_seis_ceros:
	defb 030h,030h,030h,030h,030h,030h	; 43e7

; ======================================================================
; CODIGO 0x43ed..0x45d8  (491 bytes)
; ======================================================================


montaje_a_letras:		; Las cuatro piezas, una cifra cada una
	ld de,0c814h		;43ed   ; el montaje, en letras
	ld a,(0e3a3h)		;43f0   ; el montaje del jugador 1
	ld c,a			;43f3
	ld b,004h		;43f4
montaje_a_letras_2:
	ld a,c			;43f6
	and 003h		;43f7   ; dos bits por pieza
	add a,030h		;43f9
	ld (de),a			;43fb
	rrc c		;43fc   ; la pieza siguiente
	rrc c		;43fe
	inc de			;4400
	djnz montaje_a_letras_2		;4401
	ret			;4403
red_saca_robot:
	call letras_a_experiencia		;4404
	jp letras_a_montaje		;4407
letras_a_experiencia:
	ld hl,0c811h		;440a   ; la experiencia del que llega
	ld a,(hl)			;440d
	sub 030h		;440e
	inc hl			;4410
	add a,a			;4411   ; centenas por diez, mas decenas...
	ld b,a			;4412   ; por dos
	add a,a			;4413
	add a,a			;4414
	add a,b			;4415   ; mas ocho veces: diez
	ld c,a			;4416
	ld a,(hl)			;4417
	sub 030h		;4418
	inc hl			;441a
	add a,c			;441b
	add a,a			;441c
	ld b,a			;441d
	add a,a			;441e
	add a,a			;441f
	add a,b			;4420
	ld c,a			;4421
	ld a,(hl)			;4422
	sub 030h		;4423
	add a,c			;4425   ; mas las unidades
	ld (0e3b2h),a		;4426   ; es la del contrario
	ret			;4429
letras_a_montaje:
	ld hl,0c814h		;442a   ; el montaje, en letras
	ld b,004h		;442d
letras_a_montaje_2:
	ld a,(hl)			;442f
	sub 030h		;4430   ; de letra a numero
	rrca			;4432   ; dos bits de cada letra, de abajo arriba
	rr c		;4433
	rrca			;4435
	rr c		;4436
	inc hl			;4438
	djnz letras_a_montaje_2		;4439
	ld a,c			;443b
	ld (0e3b3h),a		;443c   ; juntas otra vez en un byte
	ret			;443f

; ----------------------------------------------------------------------
; Guardar en otro cartucho: la SRAM de Dires (Bothtec, 1987), si esta en la otra ranura
; ----------------------------------------------------------------------
carga_de_dires:		; Trae los 16 bytes del robot; acarreo si no hay cartucho
	ld hl,08640h		;4440   ; desde 0x8640, en la SRAM del otro cartucho
	ld de,0e3a0h		;4443   ; a la ficha del jugador 1
	jp pasa_por_dires		;4446
guarda_en_dires:
	ld hl,0e3a0h		;4449   ; la ficha del jugador 1
	ld de,08640h		;444c   ; a la SRAM
pasa_por_dires:
	ld a,(0e443h)		;444f   ; si se puede guardar en Dires
	or a			;4452   ; 0, no lo hay
	scf			;4453
	ret z			;4454
	call copia_con_dires		;4455
	or a			;4458
	ret			;4459
busca_la_red:
	ld hl,ram_busca_la_red		;445a   ; la rutina que mira ranura por ranura
	ld bc,00051h		;445d
	jp corre_en_ram		;4460
llama_a_la_red:
	ld a,(0e440h)		;4463   ; la ranura de este cartucho
	ld (0de63h),a		;4466   ; la ranura a la que tiene que volver
	ld hl,vuelve_de_ram		;4469
	ld (0de64h),hl		;446c   ; y la direccion
	ld hl,ram_llama_a_la_red		;446f
	ld bc,00023h		;4472
	jp corre_en_ram		;4475
busca_dires:
	ld hl,ram_busca_dires		;4478
	ld bc,0008bh		;447b
	jp corre_en_ram		;447e
copia_con_dires:		; De HL a DE, con la SRAM puesta en la pagina 2
	ld (0e444h),hl		;4481   ; de donde copiar
	ld (0e446h),de		;4484   ; a donde copiar
	ld hl,ram_copia_con_dires		;4488
	ld bc,00025h		;448b
	jp corre_en_ram		;448e

; ----------------------------------------------------------------------
; Los trozos que cambian las ranuras de su propia pagina no pueden correr en la ROM: se copian a 0xDE40 y se saltan
; ----------------------------------------------------------------------
corre_en_ram:		; Copia BC bytes de HL a 0xDE40 y sigue alli
	di			;4491   ; nada puede interrumpir ahora
	ld a,0c9h		;4492   ; un `ret` en el gancho: la rutina de cada cuadro esta en la pagina que se va a quitar
	ld (0fd9ah),a		;4494   ; H.KEYI, de la BIOS
	ld (0e428h),sp		;4497   ; la pila, para volver
	ld de,0de40h		;449b
	ldir		;449e   ; copia
	jp 0de40h		;44a0   ; sigue en la RAM
vuelve_de_ram:
	ld sp,(0e428h)		;44a3   ; la pila, para volver
	ld a,0f1h		;44a7   ; otra vez `pop af` en el gancho
	ld (0fd9ah),a		;44a9   ; H.KEYI, de la BIOS
	ld a,(0e440h)		;44ac   ; la ranura de este cartucho
	ld h,080h		;44af   ; la pagina 2, de este cartucho
	call 00024h		;44b1   ; BIOS ENASLT - Switches to specified slot and page definitively
	call prepara_vdp		;44b4   ; los registros del VDP, como los quiere el juego
	call calla_todo		;44b7   ; y el PSG callado
	ei			;44ba
	ret			;44bb
ram_busca_la_red:		; Corre en 0xDE40
	ld hl,0e442h		;44bc   ; se da por supuesto que esta
	ld (hl),0ffh		;44bf
	ld a,003h		;44c1   ; las cuatro ranuras sin ampliar, de la 3 a la 0
	call 0de62h		;44c3   ; 0xDE62: es la rutina de mas abajo, 0x44DE
	dec a			;44c6
	jp p,0de47h		;44c7
	ld a,00fh		;44ca   ; y las dieciseis subranuras
	set 7,a		;44cc
	call 0de62h		;44ce
	res 7,a		;44d1
	dec a			;44d3
	jp p,0de50h		;44d4
	ld hl,0e442h		;44d7   ; si esta el adaptador de red
	ld (hl),000h		;44da   ; no hay ninguno
	jr ram_no_es_la_red_3		;44dc
ram_es_la_red:		; Mira la ranura A; si es el adaptador, no vuelve
	push af			;44de
	ld h,040h		;44df   ; en la pagina 1
	call 00024h		;44e1   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,0e0h		;44e4   ; algo que se escribe en 0x7FC4 y 0x7FC6 del adaptador, antes de leer
	ld (07fc4h),a		;44e6
	ld (07fc6h),a		;44e9
	ld a,(04012h)		;44ec   ; en la cabecera del NGA hay aqui un numero de version en letras
	cp 031h		;44ef   ; de '1'
	jr c,ram_no_es_la_red		;44f1
	cp 034h		;44f3   ; a '3'
	jr c,ram_no_es_la_red_2		;44f5
ram_no_es_la_red:
	pop af			;44f7
	ret			;44f8
ram_no_es_la_red_2:
	pop af			;44f9   ; encontrado: quita la direccion de vuelta
	ld h,040h		;44fa
	call 00024h		;44fc   ; BIOS ENASLT - Switches to specified slot and page definitively
	call 04180h		;44ff   ; una rutina suya, 0x4180
ram_no_es_la_red_3:
	ld a,(0e440h)		;4502   ; y otra vez este cartucho en la pagina 1
	ld h,040h		;4505
	call 00024h		;4507   ; BIOS ENASLT - Switches to specified slot and page definitively
	jp vuelve_de_ram		;450a
ram_llama_a_la_red:		; Corre en 0xDE40
	di			;450d
	ld a,0c9h		;450e
	ld (0fd9fh),a		;4510   ; tambien quita el gancho de reloj, H.TIMI
	ld a,(0c607h)		;4513   ; en que ranura esta el adaptador
	ld hl,04000h		;4516
	call 00024h		;4519   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld iy,0de5bh		;451c   ; a donde volvera: a 0xDE5B
	ld hl,(04181h)		;4520   ; la direccion a la que salta el `jp` de su tabla
	ld bc,00029h		;4523   ; 0x29 bytes mas alla
	add hl,bc			;4526
	jp (hl)			;4527
ram_vuelta_de_la_red:		; Es 0xDE5B
	ld hl,(04113h)		;4528   ; otra entrada de la tabla del adaptador
	ld bc,00007h		;452b
	add hl,bc			;452e
	jp (hl)			;452f
ram_copia_con_dires:		; Corre en 0xDE40
	di			;4530
	ld a,0c9h		;4531
	ld (0fd9fh),a		;4533   ; H.TIMI, de la BIOS
	ld a,(0e441h)		;4536   ; la ranura de Dires
	ld h,080h		;4539   ; en la pagina 2: ahi asoma su SRAM
	call 00024h		;453b   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,(0e444h)		;453e   ; de donde copiar
	ld de,(0e446h)		;4541   ; a donde copiar
	ld bc,00010h		;4545   ; los 16 bytes de una ficha
	ldir		;4548
	ld a,(0e440h)		;454a   ; la ranura de este cartucho
	ld h,040h		;454d
	call 00024h		;454f   ; BIOS ENASLT - Switches to specified slot and page definitively
	jp vuelve_de_ram		;4552
ram_busca_dires:		; Corre en 0xDE40
	ld hl,0e443h		;4555   ; se da por supuesto que esta
	ld (hl),0ffh		;4558
	ld a,003h		;455a   ; cuatro ranuras y, por este camino, ninguna subranura
	call 0de55h		;455c
	dec a			;455f
	jp p,0de47h		;4560
	ld hl,0e443h		;4563   ; si se puede guardar en Dires
	ld (hl),000h		;4566
	jr ram_sin_dires_2		;4568
ram_es_dires:		; Mira la ranura A; si es Dires, no vuelve
	push af			;456a
	ld h,040h		;456b
	call 00024h		;456d   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,0dec3h		;4570   ; 0xDEC3 son las letras THE, con su espacio, de 0x45D8
	ld de,0425eh		;4573   ; en Dires, aqui empieza THE LINKS PRESENTS
	ld b,004h		;4576   ; cuatro letras
ram_es_dires_2:
	ld a,(de)			;4578
	cp (hl)			;4579
	jr nz,ram_no_es_dires		;457a   ; no es la misma
	inc de			;457c
	inc hl			;457d
	djnz ram_es_dires_2		;457e
	jr ram_dires_hallado		;4580   ; las cuatro iguales
ram_no_es_dires:
	pop af			;4582
	ret			;4583
ram_dires_hallado:
	pop af			;4584
	ld (0e441h),a		;4585   ; la ranura de Dires
	ld h,080h		;4588
	call 00024h		;458a   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,010h		;458d   ; el banco 16 del otro cartucho es la SRAM
	ld (07000h),a		;458f
	ld hl,0862ch		;4592   ; prueba a escribir y leer en 0x862C
	ld b,(hl)			;4595
	ld a,00fh		;4596
	ld (hl),a			;4598
	cp (hl)			;4599
	jr nz,ram_sin_dires		;459a
	cpl			;459c   ; y lo contrario
	ld (hl),a			;459d
	cp (hl)			;459e
	jr nz,ram_sin_dires		;459f
	ld (hl),b			;45a1   ; deja lo que habia
	ld de,0dec7h		;45a2   ; ya hay algo de este juego: G.B.
	ld b,004h		;45a5
ram_dires_hallado_2:
	ld a,(de)			;45a7   ; compara la marca
	cp (hl)			;45a8
	jr nz,ram_dires_hallado_3		;45a9
	inc de			;45ab
	inc hl			;45ac
	djnz ram_dires_hallado_2		;45ad   ; la siguiente
	jr ram_sin_dires_2		;45af
ram_dires_hallado_3:
	ld hl,0dec7h		;45b1   ; si no, pone la marca G.B.
	ld de,0862ch		;45b4
	ld bc,00004h		;45b7
	ldir		;45ba
	ld l,e			;45bc
	ld h,d			;45bd
	inc de			;45be
	ld bc,001cdh		;45bf   ; y borra los 461 bytes de detras
	ld (hl),000h		;45c2
	ldir		;45c4
	jr ram_sin_dires_2		;45c6
ram_sin_dires:
	ld a,0ffh		;45c8
	ld (0e443h),a		;45ca   ; no se podra guardar
ram_sin_dires_2:
	ld a,(0e440h)		;45cd   ; la ranura de este cartucho
	ld h,040h		;45d0
	call 00024h		;45d2   ; BIOS ENASLT - Switches to specified slot and page definitively
	jp vuelve_de_ram		;45d5

; ----------------------------------------------------------------------
; DATOS marcas: THE, con espacio: asi se reconoce a Dires. G.B.: la marca de
;   este juego en su SRAM
;   0x45d8..0x45e0  (8 bytes)
DATA_marcas:
	defb 054h,048h,045h,020h	; 45d8
	defb 047h,02eh,042h,02eh	; 45dc

; ======================================================================
; CODIGO 0x45e0..0x4686  (166 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Esperas y fundidos
; ----------------------------------------------------------------------
funde_a_negro:		; Conserva A y el acarreo
	push af			;45e0
	call espera_cuadro		;45e1
	call apaga_colores		;45e4
	jr espera_al_fundido_2		;45e7
espera_al_fundido:
	push af			;45e9
espera_al_fundido_2:
	call espera_cuadro		;45ea   ; un cuadro
	ld a,(0e424h)		;45ed   ; 0, ya ha terminado
	or a			;45f0
	jr nz,espera_al_fundido_2		;45f1
	pop af			;45f3
	ret			;45f4
espera_un_boton:		; BC cuadros como mucho; acarreo si nadie pulsa
	push bc			;45f5
	call espera_cuadro		;45f6
	pop bc			;45f9
	dec bc			;45fa
	ld a,c			;45fb
	or b			;45fc
	scf			;45fd
	jr z,espera_un_boton_2		;45fe   ; se ha acabado el tiempo
	ld hl,(0e518h)		;4600   ; el mando 1
	bit 4,l		;4603   ; el boton A, y que no viniera pulsado
	jr z,espera_un_boton		;4605
	bit 4,h		;4607
	jr nz,espera_un_boton		;4609   ; la cuenta, otra vez a su sitio
	or a			;460b
espera_un_boton_2:
	push af			;460c
	call apaga_colores		;460d
	call espera_al_fundido		;4610
	pop af			;4613
	ret			;4614
quita_los_textos:		; Funde los colores de los textos y deja el titulo
	push af			;4615
	ld bc,00907h		;4616   ; nueve colores desde el 7
	call apaga_algunos		;4619
	call espera_al_fundido		;461c
	ld hl,0e44ah		;461f   ; si el titulo hay que dibujarlo
	ld (hl),0ffh		;4622
	pop af			;4624
	ret			;4625
espera_y_funde:		; Un boton y a negro
	call espera_cuadro		;4626
	ld hl,(0e518h)		;4629   ; el mando 1
	bit 4,l		;462c
	jr z,espera_y_funde		;462e
	bit 4,h		;4630
	jr nz,espera_y_funde		;4632
	call apaga_colores		;4634
espera_y_funde_2:
	call espera_cuadro		;4637
	ld a,(0e424h)		;463a   ; el fundido: 1 enciende, 0xFF apaga, 0 parado
	or a			;463d
	jr nz,espera_y_funde_2		;463e
	ret			;4640
empieza_pantalla:		; Apaga la imagen, calla y borra la VRAM
	call espera_cuadro		;4641   ; al final de un cuadro
	call cierra_interrupcion		;4644   ; sin interrupciones mientras se pinta
	call apaga_pantalla		;4647   ; imagen apagada
	call calla_musica		;464a
	call borra_vram		;464d   ; todo a cero
	jp espera_al_vdp		;4650   ; cuando el VDP acabe
ensenia_pantalla:		; Quita los sprites y enciende la imagen
	call quita_todos		;4653
	call espera_cuadro		;4656
	jp enciende_pantalla		;4659
comprueba_la_rom:		; Suma cada banco de 16 KB y lo compara con una tabla
	ld de,04686h		;465c   ; ocho sumas, de un byte cada una
	xor a			;465f   ; se supone que esta bien
	ld (0e44ch),a		;4660   ; si la suma de la ROM no cuadra
suma_un_banco:
	call pon_banco		;4663   ; pone el banco en 0x8000
	ld b,a			;4666
	ld hl,08000h		;4667
	xor a			;466a
suma_un_byte:
	add a,(hl)			;466b
	inc hl			;466c   ; byte a byte
	ld c,a			;466d
	ld a,h			;466e
	cp 0c0h		;466f   ; hasta 0xBFFF
	ld a,c			;4671
	jr c,suma_un_byte		;4672
	ld a,(de)			;4674   ; lo que tendria que dar
	inc de			;4675
	cp c			;4676
	jr nz,suma_mal		;4677
	ld a,b			;4679
	inc a			;467a
	cp 008h		;467b   ; ocho bancos
	jr c,suma_un_banco		;467d
	ret			;467f
suma_mal:
	ld a,0ffh		;4680   ; alguna no cuadra: se nota en los colores de la primera pantalla
	ld (0e44ch),a		;4682   ; si la suma de la ROM no cuadra
	ret			;4685

; ----------------------------------------------------------------------
; DATOS sumas_de_los_bancos: La suma de cada banco de 16 KB, del 0 al 7
;   0x4686..0x468e  (8 bytes)
DATA_sumas_de_los_bancos:
	defb 000h,014h,029h,017h,06ah,0d1h,053h,0e6h	; 4686  ..).j.S.

; ----------------------------------------------------------------------
; DATOS un_byte: No lo lee nadie
;   0x468e..0x468f  (1 bytes)
DATA_un_byte:
	defb 041h	; 468e

; ----------------------------------------------------------------------
; DATOS textos: Fila, columna, letras y 0xFF; otro 0xFF los acaba
;   0x468f..0x4836  (423 bytes)
DATA_textos:
	defb 012h,00bh,031h,020h,050h,04ch,041h,059h,045h,052h,0ffh,013h,00bh,032h,020h,050h	; 468f  ..1 PLAYER...2 P
	defb 04ch,041h,059h,045h,052h,053h,0ffh,0ffh,012h,00bh,042h,041h,054h,054h,04ch,045h	; 469f  LAYERS....BATTLE
	defb 020h,04dh,04fh,044h,045h,0ffh,013h,00bh,043h,04fh,04eh,053h,054h,052h,055h,043h	; 46af   MODE...CONSTRUC
	defb 054h,049h,04fh,04eh,0ffh,014h,00bh,050h,041h,053h,053h,057h,04fh,052h,044h,0ffh	; 46bf  TION...PASSWORD.
	defb 015h,00bh,04ch,049h,04eh,04bh,053h,0ffh,0ffh,010h,00bh,050h,04ch,041h,059h,045h	; 46cf  ..LINKS....PLAYE
	defb 052h,020h,031h,0ffh,012h,00bh,04eh,04fh,052h,04dh,041h,04ch,0ffh,013h,00bh,043h	; 46df  R 1...NORMAL...C
	defb 04fh,04eh,053h,054h,052h,055h,043h,054h,049h,04fh,04eh,0ffh,014h,00bh,050h,041h	; 46ef  ONSTRUCTION...PA
	defb 053h,053h,057h,04fh,052h,044h,0ffh,0ffh,010h,00bh,050h,04ch,041h,059h,045h,052h	; 46ff  SSWORD....PLAYER
	defb 020h,032h,0ffh,012h,00bh,04eh,04fh,052h,04dh,041h,04ch,0ffh,013h,00bh,043h,04fh	; 470f   2...NORMAL...CO
	defb 04eh,053h,054h,052h,055h,043h,054h,049h,04fh,04eh,0ffh,014h,00bh,050h,041h,053h	; 471f  NSTRUCTION...PAS
	defb 053h,057h,04fh,052h,044h,0ffh,0ffh,00bh,007h,054h,048h,045h,020h,04ch,049h,04eh	; 472f  SWORD....THE LIN
	defb 04bh,053h,020h,050h,052h,045h,053h,045h,04eh,054h,053h,0ffh,0ffh,004h,004h,047h	; 473f  KS PRESENTS....G
	defb 052h,045h,041h,054h,021h,0ffh,005h,004h,059h,04fh,055h,020h,044h,045h,053h,054h	; 474f  REAT!...YOU DEST
	defb 052h,04fh,059h,045h,044h,020h,04fh,04dh,045h,047h,041h,02eh,0ffh,006h,004h,041h	; 475f  ROYED OMEGA....A
	defb 04eh,044h,020h,052h,045h,053h,043h,055h,045h,044h,020h,054h,048h,045h,020h,047h	; 476f  ND RESCUED THE G
	defb 049h,052h,04ch,026h,053h,0ffh,007h,004h,04ch,049h,046h,045h,02eh,0ffh,008h,004h	; 477f  IRL&S...LIFE....
	defb 053h,048h,045h,020h,053h,041h,059h,053h,02ch,022h,057h,04fh,04eh,044h,045h,052h	; 478f  SHE SAYS,"WONDER
	defb 046h,055h,04ch,021h,020h,049h,0ffh,009h,004h,04ch,04fh,056h,045h,020h,059h,04fh	; 479f  FUL! I...LOVE YO
	defb 055h,022h,02eh,0ffh,0ffh,004h,004h,04eh,04fh,021h,020h,04eh,04fh,021h,0ffh,005h	; 47af  U".....NO! NO!..
	defb 004h,04fh,048h,021h,020h,04dh,059h,020h,047h,04fh,044h,021h,0ffh,006h,004h,059h	; 47bf  .OH! MY GOD!...Y
	defb 04fh,055h,052h,020h,04dh,049h,053h,053h,049h,04fh,04eh,020h,045h,04eh,044h,045h	; 47cf  OUR MISSION ENDE
	defb 044h,020h,049h,04eh,0ffh,007h,004h,046h,041h,049h,04ch,045h,044h,02eh,0ffh,008h	; 47df  D IN...FAILED...
	defb 004h,057h,048h,041h,054h,020h,041h,020h,04dh,049h,053h,045h,052h,041h,042h,04ch	; 47ef  .WHAT A MISERABL
	defb 045h,020h,043h,048h,041h,050h,021h,0ffh,0ffh,012h,00bh,043h,04fh,04eh,054h,049h	; 47ff  E CHAP!....CONTI
	defb 04eh,055h,045h,0ffh,013h,00bh,04eh,045h,057h,020h,047h,041h,04dh,045h,0ffh,0ffh	; 480f  NUE...NEW GAME..
	defb 00ch,00bh,047h,041h,04dh,045h,020h,04fh,056h,045h,052h,0ffh,0ffh,00eh,00ah,002h	; 481f  ..GAME OVER.....
	defb 053h,043h,04fh,052h,045h,0ffh,0ffh	; 482f

; ======================================================================
; CODIGO 0x4836..0x4cba  (1156 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; CONSTRUCTION: montar el robot
; ----------------------------------------------------------------------
construye:		; Elige las cuatro piezas; a E430 le dice de que jugador
	call construye_pantalla		;4836
construye_otra_vez:
	call construye_ficha		;4839
	call elige_piernas		;483c   ; 1: las piernas, que se llaman MOVING UNIT
	call elige_cuerpo		;483f   ; 2: el cuerpo, BASIC UNIT
	call elige_arma		;4842   ; 3: el arma
	call elige_opcion		;4845   ; 4: la opcion
	call pregunta_ok		;4848   ; OK ? Y o N
	jr c,construye_otra_vez		;484b   ; N, desde el principio
	call construye_apunta		;484d   ; apunta las cuatro piezas en un byte
	or a			;4850
construye_otra_vez_2:
	jp funde_a_negro		;4851
garaje:		; El que hay en el mapa: ensenia ademas la clave
	call construye_pantalla		;4854
	call pregunta_si_remonta		;4857   ; REMAKE ? Y o N
garaje_otra_vez:
	call construye_ficha		;485a
	call elige_piernas		;485d
	call garaje_cuerpo		;4860   ; aqui el cuerpo no se puede cambiar
	call elige_arma		;4863
	call elige_opcion		;4866
	call pregunta_ok		;4869
	jr c,garaje_otra_vez		;486c
	call construye_apunta		;486e
	jp ensenia_clave		;4871   ; al final, la clave
pregunta_si_remonta:
	call pregunta_remonta		;4874
	ret nc			;4877   ; Y
	pop hl			;4878
	jp ensenia_clave		;4879   ; N: no se toca nada, pero la clave se ensenia
construye_pantalla:
	call empieza_pantalla		;487c
	ld de,0b300h		;487f   ; el marco del taller, 24 filas
	call pinta_pantalla		;4882
	ld hl,0ba60h		;4885
	ld a,(0e430h)		;4888   ; que mando o que jugador
	or a			;488b
	jr z,construye_pantalla_2		;488c
	ld hl,0ba80h		;488e
construye_pantalla_2:
	call enciende_colores		;4891
	call ensenia_pantalla		;4894
	ld a,008h		;4897   ; sonido 0x08: la musica del taller y de la clave
	call toca		;4899
	jp abre_interrupcion		;489c
construye_ficha:		; El dibujo vacio y las piezas que lleva ahora
	call espera_cuadro		;489f
	call construye_borra		;48a2
	ld hl,0e3a3h		;48a5   ; el byte del montaje
	ld a,(0e430h)		;48a8   ; que mando o que jugador
	or a			;48ab
	jr z,construye_desmonta		;48ac
	ld hl,0e3b3h		;48ae   ; el montaje del robot 2
construye_desmonta:
	ld a,(hl)			;48b1
	ld hl,0e463h		;48b2   ; la opcion
	ld b,004h		;48b5
construye_desmonta_2:
	ld c,000h		;48b7
	add a,a			;48b9   ; dos bits por pieza, empezando por la opcion
	rl c		;48ba
	add a,a			;48bc
	rl c		;48bd
	ld (hl),c			;48bf   ; en 0xE463, 0xE462...
	dec hl			;48c0
	djnz construye_desmonta_2		;48c1
	ld hl,02411h		;48c3
	ld de,04ddeh		;48c6   ; PLAYER n'S G-B.
	ld bc,0130fh		;48c9
	call escribe_estrecho		;48cc
	ld hl,02b11h		;48cf
	call direccion_estrecha		;48d2
	ld c,004h		;48d5
	ld a,(0e430h)		;48d7   ; que mando o que jugador
	add a,031h		;48da   ; el numero del jugador
	call letra_estrecha		;48dc
	ld hl,02413h		;48df
	ld de,04df1h		;48e2   ; WEIGHT
	ld bc,00605h		;48e5
	call escribe_estrecho		;48e8
	ld hl,02a13h		;48eb
	xor a			;48ee
	jp pone_barra		;48ef
construye_borra:		; La ventana de la derecha
	ld hl,02206h		;48f2
	call direccion_estrecha		;48f5
	ld de,00080h		;48f8
	ld b,078h		;48fb   ; 120 lineas
construye_borra_2:
	push hl			;48fd
	push bc			;48fe
	ld bc,00030h		;48ff   ; 48 bytes: 96 puntos
	xor a			;4902   ; a cero
	call rellena_vram		;4903
	pop bc			;4906
	pop hl			;4907
	add hl,de			;4908   ; una linea mas abajo
	djnz construye_borra_2		;4909
	ret			;490b
construye_apunta:
	ld de,0e3a3h		;490c   ; el montaje del jugador 1
	ld a,(0e430h)		;490f   ; que mando o que jugador
	or a			;4912
	jr z,construye_apunta_2		;4913
	ld de,0e3b3h		;4915   ; el montaje del robot 2
construye_apunta_2:
	ld hl,0e460h		;4918   ; las piernas
	ld b,004h		;491b
	xor a			;491d
construye_apunta_3:
	ld c,(hl)			;491e
	rr c		;491f   ; de 0xE460 a 0xE463, dos bits cada una
	rra			;4921
	rr c		;4922
	rra			;4924
	inc hl			;4925
	djnz construye_apunta_3		;4926
	ld (de),a			;4928
	ret			;4929
elige_piernas:
	ld hl,0b000h		;492a   ; los cuatro dibujos, en el banco 6
	ld de,04cbah		;492d   ; SELECT MOVING UNIT.
	call pone_las_cuatro		;4930
elige_piernas_pide:
	ld a,(0e460h)		;4933   ; las piernas
	call elige_pieza		;4936
	jr c,elige_piernas_pide		;4939
	ld (0e460h),a		;493b   ; las piernas
	ld l,a			;493e
	add a,a			;493f   ; tres bytes por pieza
	add a,l			;4940
	ld l,a			;4941
	ld h,000h		;4942
	ld de,04cf9h		;4944   ; el tercero: el peso que aguantan (W.F.U.)
	add hl,de			;4947
	ld a,(hl)			;4948
	ld (0e464h),a		;4949   ; el peso que queda; de aqui no pasa a la partida
	call pone_peso		;494c
	ld hl,(0e45fh)		;494f   ; el sitio de la pieza en curso, menos uno
	ld l,000h		;4952
	ld de,0b000h		;4954   ; el dibujo de la elegida
	add hl,de			;4957
	ex de,hl			;4958
	ld hl,02a0eh		;4959   ; en la ventana de la derecha
	call pone_un_dibujo		;495c
	ld a,016h		;495f   ; sonido 0x16: elegir o coger un premio
	jp toca		;4961
elige_cuerpo:
	ld hl,0b400h		;4964
	ld de,04d03h		;4967   ; SELECT BASIC UNIT.
	call pone_las_cuatro		;496a
elige_cuerpo_2:
	ld a,(0e461h)		;496d   ; el cuerpo
	call elige_pieza		;4970
	jr c,elige_cuerpo_2		;4973
	ld (0e461h),a		;4975   ; el cuerpo
	ld l,a			;4978
	add a,a			;4979
	add a,l			;497a
	ld l,a			;497b
	ld h,000h		;497c
	ld de,04d42h		;497e   ; el tercer byte es lo que pesa
	add hl,de			;4981
	ld a,(0e464h)		;4982   ; el peso que queda
	sub (hl)			;4985   ; se resta de lo que aguantan las piernas, y nadie mira si falta
	ld (0e464h),a		;4986   ; el peso que queda
	call pone_peso		;4989
	ld hl,(0e460h)		;498c   ; las piernas
	ld l,000h		;498f
	ld de,0b400h		;4991
	add hl,de			;4994
	ex de,hl			;4995
	ld hl,02a0ah		;4996
	call pone_un_dibujo		;4999
	ld a,016h		;499c   ; sonido 0x16: elegir o coger un premio
	jp toca		;499e
elige_arma:
	ld hl,0b800h		;49a1
	ld de,04d4ch		;49a4   ; SELECT ARMS.
	call pone_las_cuatro		;49a7
elige_arma_2:
	ld a,(0e462h)		;49aa   ; el arma
	call elige_pieza		;49ad
	jr c,elige_arma_2		;49b0
	ld (0e462h),a		;49b2   ; el arma
	ld l,a			;49b5
	add a,a			;49b6
	add a,l			;49b7
	ld l,a			;49b8
	ld h,000h		;49b9
	ld de,04d8bh		;49bb
	add hl,de			;49be
	ld a,(0e464h)		;49bf   ; el peso que queda
	sub (hl)			;49c2
	ld (0e464h),a		;49c3   ; el peso que queda
	call pone_peso		;49c6
	ld hl,(0e461h)		;49c9   ; el cuerpo
	ld l,000h		;49cc
	ld de,0b800h		;49ce
	add hl,de			;49d1
	ex de,hl			;49d2
	ld hl,0240ch		;49d3
	call pone_un_dibujo		;49d6
	ld a,016h		;49d9   ; sonido 0x16: elegir o coger un premio
	jp toca		;49db
elige_opcion:
	ld hl,0bc00h		;49de
	ld de,04d95h		;49e1   ; SELECT OPTION UNIT.
	call pone_las_cuatro		;49e4
	ld a,(0e463h)		;49e7   ; la opcion
	call elige_pieza		;49ea
	ld (0e463h),a		;49ed   ; la opcion
	ld l,a			;49f0
	add a,a			;49f1
	add a,l			;49f2
	ld l,a			;49f3
	ld h,000h		;49f4
	ld de,04dd4h		;49f6
	add hl,de			;49f9
	ld a,(0e464h)		;49fa   ; el peso que queda
	sub (hl)			;49fd
	ld (0e464h),a		;49fe   ; el peso que queda
	call pone_peso		;4a01
	ld a,(0e463h)		;4a04   ; la opcion
	cp 0ffh		;4a07   ; con cuatro opciones no puede pasar
	ret z			;4a09
	ld hl,(0e462h)		;4a0a   ; el arma
	ld l,000h		;4a0d
	ld de,0bc00h		;4a0f
	add hl,de			;4a12
	ex de,hl			;4a13
	ld hl,0300ch		;4a14
	call pone_un_dibujo		;4a17
	ld a,016h		;4a1a   ; sonido 0x16: elegir o coger un premio
	jp toca		;4a1c
garaje_cuerpo:		; Resta el peso del cuerpo que ya lleva
	ld a,(0e461h)		;4a1f   ; el cuerpo
	ld l,a			;4a22
	add a,a			;4a23
	add a,l			;4a24
	ld l,a			;4a25
	ld h,000h		;4a26
	ld de,04d42h		;4a28
	add hl,de			;4a2b
	ld a,(0e464h)		;4a2c   ; el peso que queda
	sub (hl)			;4a2f
	jr c,garaje_pesa_demasiado		;4a30   ; no puede pasar: las piernas que menos aguantan dejan 160 y el cuerpo que mas pesa son 60
	ld (0e464h),a		;4a32   ; el peso que queda
	call pone_peso		;4a35
	ld hl,(0e45fh)		;4a38   ; el sitio de la pieza en curso, menos uno
	ld l,000h		;4a3b
	ld de,0b000h		;4a3d
	add hl,de			;4a40
	ex de,hl			;4a41
	ld hl,02a0eh		;4a42
	call pone_un_dibujo		;4a45
	ld hl,(0e460h)		;4a48   ; las piernas
	ld l,000h		;4a4b
	ld de,0b400h		;4a4d
	add hl,de			;4a50
	ex de,hl			;4a51
	ld hl,02a0ah		;4a52
	jp pone_un_dibujo		;4a55
garaje_pesa_demasiado:		; Nunca se llega
	ld hl,02407h		;4a58
	ld de,04df1h		;4a5b
	ld bc,0130fh		;4a5e
	call escribe_estrecho		;4a61
	ld a,00ch		;4a64   ; un pitido de error
	call toca		;4a66
	pop hl			;4a69
	jp garaje_otra_vez		;4a6a
pregunta_ok:		; Acarreo si se contesta N
	ld ix,0e518h		;4a6d   ; el mando 1
	ld a,(0e430h)		;4a71   ; el mando de quien este montando
	or a			;4a74
	jr z,pregunta_ok_textos		;4a75
	ld ix,0e51ah		;4a77   ; el mando 2
pregunta_ok_textos:
	ld hl,02407h		;4a7b
	ld de,04df7h		;4a7e   ; OK ? (  Y   N )
	ld bc,01307h		;4a81
	call escribe_estrecho		;4a84
	ld hl,02a07h		;4a87
	call pon_flecha		;4a8a
	xor a			;4a8d
	ld (0e465h),a		;4a8e   ; la opcion que toca
pregunta_ok_cuadro:
	call espera_cuadro		;4a91
	bit 4,(ix+000h)		;4a94   ; el mando
	jr z,pregunta_ok_mueve		;4a98
	bit 4,(ix+001h)		;4a9a   ; el boton A recien pulsado
	jr nz,pregunta_ok_cuadro		;4a9e
	call quita_todos		;4aa0
	ld a,016h		;4aa3   ; sonido 0x16: elegir o coger un premio
	call toca		;4aa5
	ld a,(0e465h)		;4aa8   ; la opcion que toca
	or a			;4aab
	ret z			;4aac
	scf			;4aad
	ret			;4aae
pregunta_ok_mueve:
	ld a,(ix+000h)		;4aaf   ; el mando
	ld b,a			;4ab2
	rrca			;4ab3   ; izquierda o derecha, pero no las dos
	xor b			;4ab4
	bit 2,a		;4ab5
	jr z,pregunta_ok_cuadro		;4ab7
	ld a,(ix+001h)		;4ab9   ; el mando, en el cuadro de antes
	xor b			;4abc
	ld c,a			;4abd
	rrca			;4abe
	xor c			;4abf
	bit 2,a		;4ac0
	jr z,pregunta_ok_cuadro		;4ac2
	bit 2,b		;4ac4
	jr z,pregunta_ok_n		;4ac6
	ld h,02ah		;4ac8
	xor a			;4aca
	jr pregunta_ok_flecha		;4acb
pregunta_ok_n:
	ld h,02eh		;4acd
	ld a,0ffh		;4acf
pregunta_ok_flecha:
	ld (0e465h),a		;4ad1   ; la opcion que toca
	ld l,007h		;4ad4
	call pon_flecha		;4ad6
	ld a,00ah		;4ad9   ; sonido 0x0A: moverse por un menu
	call toca		;4adb
	jr pregunta_ok_cuadro		;4ade
pregunta_remonta:		; REMAKE ?
	ld ix,0e518h		;4ae0   ; el mando 1
	ld a,(0e430h)		;4ae4   ; que mando o que jugador
	or a			;4ae7
	jr z,pregunta_remonta_2		;4ae8
	ld ix,0e51ah		;4aea   ; el mando 2
pregunta_remonta_2:
	ld hl,02407h		;4aee
	ld de,04e0ah		;4af1
	ld bc,01307h		;4af4
	call escribe_estrecho		;4af7
	ld hl,03207h		;4afa
	call pon_flecha		;4afd
	ld a,0ffh		;4b00   ; empieza en N
	ld (0e465h),a		;4b02   ; la opcion que toca
pregunta_remonta_3:
	call espera_cuadro		;4b05
	bit 4,(ix+000h)		;4b08   ; el mando
	jr z,pregunta_remonta_4		;4b0c
	bit 4,(ix+001h)		;4b0e   ; el mando, en el cuadro de antes
	jr nz,pregunta_remonta_3		;4b12
	call quita_todos		;4b14
	ld a,016h		;4b17   ; sonido 0x16: elegir o coger un premio
	call toca		;4b19
	ld a,(0e465h)		;4b1c   ; la opcion que toca
	or a			;4b1f
	ret z			;4b20
	scf			;4b21
	ret			;4b22
pregunta_remonta_4:
	ld a,(ix+000h)		;4b23   ; el mando
	ld b,a			;4b26
	rrca			;4b27
	xor b			;4b28
	bit 2,a		;4b29
	jr z,pregunta_remonta_3		;4b2b
	ld a,(ix+001h)		;4b2d   ; el mando, en el cuadro de antes
	xor b			;4b30
	ld c,a			;4b31
	rrca			;4b32
	xor c			;4b33
	bit 2,a		;4b34
	jr z,pregunta_remonta_3		;4b36
	bit 2,b		;4b38
	jr z,pregunta_remonta_5		;4b3a
	ld h,02eh		;4b3c
	xor a			;4b3e
	jr pregunta_remonta_6		;4b3f
pregunta_remonta_5:
	ld h,032h		;4b41
	ld a,0ffh		;4b43
pregunta_remonta_6:
	ld (0e465h),a		;4b45   ; la opcion que toca
	ld l,007h		;4b48
	call pon_flecha		;4b4a
	ld a,00ah		;4b4d   ; sonido 0x0A: moverse por un menu
	call toca		;4b4f
	jr pregunta_remonta_3		;4b52
elige_pieza:		; Arriba y abajo, y el boton A; A = 0-3
	ld (0e465h),a		;4b54   ; la opcion que toca
	ld ix,0e518h		;4b57   ; el mando 1
	ld a,(0e430h)		;4b5b   ; que mando o que jugador
	or a			;4b5e
	jr z,elige_pieza_2		;4b5f
	ld ix,0e51ah		;4b61   ; el mando 2
elige_pieza_2:
	ld a,(0e465h)		;4b65   ; la opcion que toca
	add a,a			;4b68   ; cada pieza ocupa cuatro filas
	add a,a			;4b69
	add a,006h		;4b6a
	ld l,a			;4b6c
	ld h,006h		;4b6d
	call pon_flecha		;4b6f
elige_pieza_cuadro:
	call espera_cuadro		;4b72
	ld a,(0e51ch)		;4b75   ; la fila 7 del teclado
	bit 4,a		;4b78   ; STOP: se sale del todo
	jr z,elige_pieza_cuadro_2		;4b7a
	pop hl			;4b7c   ; quita dos direcciones de vuelta
	pop hl			;4b7d
	scf			;4b7e
	jp construye_otra_vez_2		;4b7f
elige_pieza_cuadro_2:
	bit 4,(ix+000h)		;4b82   ; el mando
	jr z,elige_pieza_mueve		;4b86
	bit 4,(ix+001h)		;4b88   ; el mando, en el cuadro de antes
	jr nz,elige_pieza_cuadro		;4b8c
	call quita_todos		;4b8e
	ld a,(0e465h)		;4b91   ; la opcion que toca
	or a			;4b94
	ret			;4b95
elige_pieza_mueve:
	ld a,(ix+000h)		;4b96   ; el mando
	ld b,a			;4b99
	rrca			;4b9a
	xor b			;4b9b
	bit 0,a		;4b9c
	jr z,elige_pieza_cuadro		;4b9e
	ld a,(ix+001h)		;4ba0   ; el mando, en el cuadro de antes
	xor b			;4ba3
	ld c,a			;4ba4
	rrca			;4ba5
	xor c			;4ba6
	bit 0,a		;4ba7
	jr z,elige_pieza_cuadro		;4ba9
	ld a,(0e465h)		;4bab   ; la opcion que toca
	bit 0,b		;4bae
	jr z,elige_pieza_baja		;4bb0
	dec a			;4bb2   ; hacia arriba
	cp 0ffh		;4bb3
	jr nz,elige_pieza_flecha		;4bb5
	ld a,003h		;4bb7
	jr elige_pieza_flecha		;4bb9
elige_pieza_baja:
	inc a			;4bbb
	cp 004h		;4bbc
	jr nz,elige_pieza_flecha		;4bbe
	xor a			;4bc0
elige_pieza_flecha:
	ld (0e465h),a		;4bc1   ; la opcion que toca
	add a,a			;4bc4
	add a,a			;4bc5
	add a,006h		;4bc6
	ld l,a			;4bc8
	ld h,006h		;4bc9
	call pon_flecha		;4bcb
	ld a,00ah		;4bce   ; el pitido de moverse
	call toca		;4bd0
	jr elige_pieza_cuadro		;4bd3
pone_las_cuatro:		; El titulo, los nombres, los letreros, las barras y los dibujos de cuatro piezas
	push hl			;4bd5
	call espera_cuadro		;4bd6   ; al empezar un cuadro
	call pone_titulo_de_pieza		;4bd9   ; arriba, que pieza se elige
	call pone_nombres		;4bdc
	call pone_letreros		;4bdf
	call pone_barras		;4be2
	pop de			;4be5
	jp pone_dibujos		;4be6   ; los dibujos
pone_titulo_de_pieza:
	ld hl,02407h		;4be9
	ld bc,0130fh		;4bec   ; 19 letras
	jp escribe_estrecho		;4bef
pone_nombres:
	ld hl,00806h		;4bf2
	ld b,004h		;4bf5
pone_nombres_2:
	push hl			;4bf7
	push bc			;4bf8
	ld bc,0060fh		;4bf9   ; seis letras cada uno
	call escribe_estrecho		;4bfc
	pop bc			;4bff   ; la siguiente
	pop hl			;4c00
	ld a,l			;4c01
	add a,004h		;4c02   ; cuatro filas mas abajo
	ld l,a			;4c04
	djnz pone_nombres_2		;4c05
	ret			;4c07
pone_letreros:		; SPEED, JUMP, W.F.U...
	ld hl,01006h		;4c08
	ld c,004h		;4c0b
pone_letreros_2:
	push de			;4c0d
	ld b,003h		;4c0e
pone_letreros_3:
	push hl			;4c10
	push bc			;4c11
	ld bc,0060fh		;4c12
	call escribe_estrecho		;4c15   ; seis letras
	pop bc			;4c18
	pop hl			;4c19
	inc l			;4c1a   ; debajo
	djnz pone_letreros_3		;4c1b
	pop de			;4c1d
	inc l			;4c1e
	dec c			;4c1f   ; la pieza siguiente
	jr nz,pone_letreros_2		;4c20
	ld hl,00012h		;4c22   ; los tres letreros se repiten en las cuatro piezas; detras, los numeros
	add hl,de			;4c25
	ex de,hl			;4c26
	ret			;4c27
pone_barras:		; Tres numeros por pieza, en barras
	ld hl,01606h		;4c28
	ld c,004h		;4c2b
pone_barras_2:
	ld b,003h		;4c2d
pone_barras_3:
	push hl			;4c2f
	push de			;4c30
	push bc			;4c31
	ld a,007h		;4c32
	sub b			;4c34   ; cada una de su color
	ld c,a			;4c35
	add a,a			;4c36
	add a,a			;4c37
	add a,a			;4c38
	add a,a			;4c39
	or c			;4c3a
	ld c,a			;4c3b
	ld a,(de)			;4c3c   ; el numero
	call pone_barra		;4c3d
	pop bc			;4c40
	pop de			;4c41
	pop hl			;4c42
	inc de			;4c43   ; el siguiente
	inc l			;4c44
	djnz pone_barras_3		;4c45   ; tres
	inc l			;4c47
	dec c			;4c48
	jr nz,pone_barras_2		;4c49
	ret			;4c4b
pone_dibujos:		; Cuatro dibujos de 32x16
	ld hl,00607h		;4c4c
	call direccion_estrecha		;4c4f
	ld a,006h		;4c52   ; el banco 6
	call pon_banco		;4c54
	ld b,004h		;4c57
pone_dibujos_2:
	push bc			;4c59   ; guarda cuantos faltan
	push hl			;4c5a
	call espera_cuadro		;4c5b   ; al empezar un cuadro
	pop hl			;4c5e
	call casilla_normal		;4c5f   ; dos filas de cuatro casillas
	call casilla_normal		;4c62   ; las cuatro de arriba
	call casilla_normal		;4c65
	call casilla_normal		;4c68
	ld bc,003f0h		;4c6b   ; a la fila siguiente: siete lineas y media
	add hl,bc			;4c6e
	call casilla_normal		;4c6f
	call casilla_normal		;4c72
	call casilla_normal		;4c75
	call casilla_normal		;4c78   ; las cuatro de abajo
	ld bc,00bf0h		;4c7b
	add hl,bc			;4c7e   ; cuatro filas mas abajo
	pop bc			;4c7f
	djnz pone_dibujos_2		;4c80   ; cuatro piezas
	ret			;4c82
pone_un_dibujo:
	call direccion_estrecha		;4c83
	ld a,006h		;4c86   ; el banco del mapa y las fotos del taller
	call pon_banco		;4c88
	call casilla_normal		;4c8b
	call casilla_normal		;4c8e
	call casilla_normal		;4c91
	call casilla_normal		;4c94
	ld bc,003f0h		;4c97   ; la segunda fila de casillas, 1.008 bytes mas alla
	add hl,bc			;4c9a
	call casilla_normal		;4c9b
	call casilla_normal		;4c9e
	call casilla_normal		;4ca1
	jp casilla_normal		;4ca4
pone_peso:		; La barra del peso que queda
	ld hl,02a13h		;4ca7
	ld c,066h		;4caa
pone_barra:
	ld b,a			;4cac
	srl b		;4cad   ; un punto por cada 16
	srl b		;4caf
	srl b		;4cb1
	srl b		;4cb3
	ld e,00fh		;4cb5
	jp pinta_barra		;4cb7

; ----------------------------------------------------------------------
; DATOS textos_del_taller: De 19 en 19 el titulo; de seis en seis, nombres y
;   letreros; y tres numeros por pieza
;   0x4cba..0x4e1d  (355 bytes)
DATA_textos_del_taller:
	defb 053h,045h,04ch,045h,043h,054h,020h,04dh,04fh,056h,049h,04eh,047h,020h,055h,04eh	; 4cba  SELECT MOVING UN
	defb 049h,054h,02eh,032h,02dh,04ch,045h,047h,053h,034h,02dh,04ch,045h,047h,053h,042h	; 4cca  IT.2-LEGS4-LEGSB
	defb 045h,04ch,054h,020h,020h,048h,04fh,056h,045h,052h,020h,053h,050h,045h,045h,044h	; 4cda  ELT  HOVER SPEED
	defb 020h,04ah,055h,04dh,050h,020h,020h,057h,02eh,046h,02eh,055h,02eh,0a0h,0fah,0a0h	; 4cea   JUMP  W.F.U....
	defb 0c8h,0cch,0c8h,064h,000h,0fah,078h,078h,0dch,053h,045h,04ch,045h,043h,054h,020h	; 4cfa  ...d..xx.SELECT 
	defb 042h,041h,053h,049h,043h,020h,055h,04eh,049h,054h,02eh,020h,047h,052h,046h,02dh	; 4d0a  BASIC UNIT. GRF-
	defb 04bh,032h,049h,042h,056h,02dh,030h,037h,050h,04bh,044h,020h,020h,020h,04ah,050h	; 4d1a  K2IBV-07PKD   JP
	defb 048h,02dh,04bh,038h,044h,045h,046h,02eh,020h,020h,020h,020h,020h,020h,020h,020h	; 4d2a  H-K8DEF.        
	defb 057h,045h,049h,047h,048h,054h,064h,000h,028h,03ch,000h,01eh,0c8h,000h,032h,0fah	; 4d3a  WEIGHTd.(<....2.
	defb 000h,03ch,053h,045h,04ch,045h,043h,054h,020h,041h,052h,04dh,053h,02eh,020h,020h	; 4d4a  .<SELECT ARMS.  
	defb 020h,020h,020h,020h,020h,042h,04fh,04dh,042h,045h,052h,04ch,041h,055h,04eh,043h	; 4d5a       BOMBERLAUNC
	defb 048h,053h,050h,049h,04eh,020h,020h,057h,041h,056h,045h,020h,020h,048h,049h,054h	; 4d6a  HSPIN  WAVE  HIT
	defb 020h,050h,02eh,020h,020h,020h,020h,020h,020h,057h,045h,049h,047h,048h,054h,0fah	; 4d7a   P.      WEIGHT.
	defb 000h,014h,064h,000h,01eh,0a0h,000h,028h,0c8h,000h,032h,053h,045h,04ch,045h,043h	; 4d8a  ..d....(..2SELEC
	defb 054h,020h,04fh,050h,054h,049h,04fh,04eh,020h,055h,04eh,049h,054h,02eh,045h,052h	; 4d9a  T OPTION UNIT.ER
	defb 047h,02dh,054h,020h,05ah,045h,04eh,04fh,051h,02eh,042h,04fh,04fh,053h,054h,02eh	; 4daa  G-T ZENOQ.BOOST.
	defb 053h,048h,049h,045h,04ch,044h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 4dba  SHIELD          
	defb 020h,020h,057h,045h,049h,047h,048h,054h,000h,000h,028h,000h,000h,01eh,000h,000h	; 4dca    WEIGHT..(.....
	defb 032h,000h,000h,014h,050h,04ch,041h,059h,045h,052h,020h,05fh,026h,053h,020h,047h	; 4dda  2...PLAYER _&S G
	defb 02dh,042h,02eh,020h,020h,020h,020h,057h,045h,049h,047h,048h,054h,04fh,04bh,020h	; 4dea  -B.    WEIGHTOK 
	defb 03fh,020h,028h,020h,020h,059h,020h,020h,020h,04eh,020h,029h,020h,020h,020h,020h	; 4dfa  ? (  Y   N )    
	defb 052h,045h,04dh,041h,04bh,045h,020h,03fh,020h,028h,020h,020h,059h,020h,020h,020h	; 4e0a  REMAKE ? (  Y   
	defb 04eh,020h,029h	; 4e1a

; ======================================================================
; CODIGO 0x4e1d..0x5009  (492 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; BATTLE MODE: andar por el mapa. Cada edificio es una puerta: un combate, un garaje o el jefe
; ----------------------------------------------------------------------
partida:
	call calle_prepara		;4e1d   ; ninguna puerta visitada
a_la_calle:		; Se vuelve aqui al salir de cada edificio
	call sale_de_la_puerta		;4e20
calle_cuadro:
	call espera_cuadro		;4e23
	call calle_mando		;4e26   ; lo que se pulsa
	call calle_anda		;4e29   ; andar, si se puede
	call calle_registros		;4e2c   ; el mapa que se ve
	call calle_sprite		;4e2f   ; y el sprite
	jp calle_cuadro		;4e32
sal_de_la_calle:
	call funde_a_negro		;4e35
	ld bc,00017h		;4e38   ; el mapa, a su sitio: R#23 a cero
	jp registro		;4e3b
calle_prepara:
	ld hl,0e468h		;4e3e   ; la ficha de la puerta
	ld de,0e469h		;4e41
	ld bc,0001fh		;4e44
	ld (hl),000h		;4e47
	ldir		;4e49
	ld hl,0e528h		;4e4b   ; las marcas de las puertas, dos bytes cada una
	ld de,0e529h		;4e4e
	ld bc,0003fh		;4e51
	ld (hl),000h		;4e54
	ldir		;4e56
	call busca_puerta		;4e58
	ret			;4e5b
marca_puerta:		; No la llama nadie
	ld l,a			;4e5c
	ld h,000h		;4e5d
	sla l		;4e5f
	ld de,0e528h		;4e61   ; las puertas ya visitadas
	add hl,de			;4e64
	ld (hl),0ffh		;4e65   ; como si ya se hubiera entrado en la puerta A
	ret			;4e67
busca_puerta:		; La ficha de la puerta en la que se esta
	ld hl,(0e44eh)		;4e68   ; la puerta
	ld h,000h		;4e6b
	sla l		;4e6d
	ld de,051d8h		;4e6f   ; 33 direcciones
	add hl,de			;4e72   ; dos bytes por direccion
	ld e,(hl)			;4e73
	inc hl			;4e74
	ld d,(hl)			;4e75
	ex de,hl			;4e76
	ld (0e468h),hl		;4e77   ; la ficha de la puerta
	ret			;4e7a
sale_de_la_puerta:
	ld hl,(0e468h)		;4e7b   ; la ficha de la puerta
	ld d,(hl)			;4e7e   ; la fila del mapa, de cuatro en cuatro
	ld e,000h		;4e7f
	sra d		;4e81   ; por 128: ya es cuantas casillas hay que saltar
	rr e		;4e83
	ld (0e46ah),de		;4e85   ; la fila del mapa donde empieza la pantalla
	inc hl			;4e89
	inc hl			;4e8a
	ld de,0e46ch		;4e8b   ; la Y en el mapa
	ldi		;4e8e   ; donde aparece: la Y
	ldi		;4e90   ; y la X
	call calle_pantalla		;4e92
	ld a,003h		;4e95   ; la musica de la calle
	jp toca		;4e97
calle_pantalla:
	call empieza_pantalla		;4e9a
	call pinta_mapa		;4e9d
	ld hl,00040h		;4ea0   ; se empieza con 64 lineas por encima de lo que se ve
	ld (0e472h),hl		;4ea3   ; cuanto ha subido el mapa
	ld c,017h		;4ea6
	ld b,l			;4ea8
	call registro		;4ea9
	ld a,007h		;4eac   ; el banco de los sprites
	call pon_banco		;4eae
	ld hl,09600h		;4eb1   ; los sprites del robot andando, banco 7
	ld de,0b000h		;4eb4
	ld bc,00200h		;4eb7   ; cuatro direcciones, dos pasos, dos colores
	call a_la_vram		;4eba
	ld hl,00400h		;4ebd
	ld (0e470h),hl		;4ec0   ; el dibujo del que anda
	ld hl,0baa0h		;4ec3   ; los colores de la calle
	call enciende_colores		;4ec6
	call ensenia_pantalla		;4ec9
	call calle_sprite		;4ecc
	jp espera_al_fundido		;4ecf
pinta_mapa:		; 32 x 32 casillas: la pagina entera de 256 lineas
	ld hl,(0e46ah)		;4ed2   ; la fila del mapa donde empieza la pantalla
	ld de,08000h		;4ed5   ; el mapa, al principio del banco 6
	add hl,de			;4ed8
	ex de,hl			;4ed9
	ld hl,00000h		;4eda
	ld c,020h		;4edd
pinta_mapa_fila:
	ld b,020h		;4edf
pinta_mapa_casilla:
	push de			;4ee1   ; guarda la casilla y lo que falta
	push bc			;4ee2
	call pone_casilla_del_mapa		;4ee3
	pop bc			;4ee6
	pop de			;4ee7
	inc de			;4ee8   ; la casilla de la derecha
	djnz pinta_mapa_casilla		;4ee9   ; hasta 32
	push de			;4eeb
	ld de,00380h		;4eec   ; siete lineas de la VRAM: a la fila siguiente
	add hl,de			;4eef
	pop de			;4ef0
	dec c			;4ef1
	jr nz,pinta_mapa_fila		;4ef2
	ret			;4ef4
pone_casilla_del_mapa:
	ld a,006h		;4ef5   ; el banco del mapa y las fotos del taller
	call pon_banco		;4ef7
	ex de,hl			;4efa
	ld l,(hl)			;4efb
	ld h,000h		;4efc
	add hl,hl			;4efe   ; por 32 bytes
	add hl,hl			;4eff
	add hl,hl			;4f00
	add hl,hl			;4f01
	add hl,hl			;4f02
	ld bc,09200h		;4f03   ; las casillas del mapa empiezan en 0x9200
	add hl,bc			;4f06
	ex de,hl			;4f07
	ld a,006h		;4f08   ; el banco del mapa y las fotos del taller
	call pon_banco		;4f0a
	jp casilla_normal		;4f0d   ; en la VRAM
calle_mando:		; Hacia donde y con que dibujo
	ld hl,00000h		;4f10
	ld (0e46eh),hl		;4f13   ; cuanto se mueve
	ld bc,(0e518h)		;4f16   ; el mando 1
	call calle_sube_baja		;4f1a   ; arriba y abajo mandan sobre los lados
	call calle_lados		;4f1d
	ret			;4f20
calle_sube_baja:
	xor a			;4f21
	bit 0,c		;4f22
	jr z,calle_sube_baja_2		;4f24
	ld hl,00400h		;4f26   ; dibujos 0 y 4: de espaldas
	sub 001h		;4f29
calle_sube_baja_2:
	bit 1,c		;4f2b
	jr z,calle_sube_baja_3		;4f2d
	ld hl,01410h		;4f2f   ; de frente
	add a,001h		;4f32
calle_sube_baja_3:
	or a			;4f34
	ret z			;4f35
	ld (0e46eh),a		;4f36   ; cuanto se mueve
	ld a,(0e46ch)		;4f39   ; la Y en la pantalla...
	ld de,(0e472h)		;4f3c   ; cuanto ha subido el mapa
	add a,e			;4f40   ; cada cuatro puntos cambia de paso, contando lo que se ha movido el mapa
	bit 2,a		;4f41   ; el bit 2
	jr z,calle_dibujo		;4f43
	set 3,l		;4f45
	set 3,h		;4f47
calle_dibujo:
	ld (0e470h),hl		;4f49   ; el dibujo del que anda
	pop hl			;4f4c   ; si se mueve en vertical no mira los lados
	ret			;4f4d
calle_lados:
	xor a			;4f4e
	bit 2,c		;4f4f
	jr z,calle_lados_2		;4f51
	ld hl,02420h		;4f53   ; hacia la izquierda
	sub 001h		;4f56
calle_lados_2:
	bit 3,c		;4f58
	jr z,calle_lados_3		;4f5a
	ld hl,03430h		;4f5c   ; hacia la derecha
	add a,001h		;4f5f
calle_lados_3:
	or a			;4f61
	ret z			;4f62
	ld (0e46fh),a		;4f63   ; cuanto se mueve de lado
	ld a,(0e46dh)		;4f66   ; la X en el mapa
	bit 2,a		;4f69
	jr z,calle_lados_4		;4f6b
	set 3,l		;4f6d
	set 3,h		;4f6f
calle_lados_4:
	ld (0e470h),hl		;4f71   ; el dibujo del que anda
	ret			;4f74
calle_anda:		; Un punto, si la casilla deja
	ld hl,(0e46ch)		;4f75   ; la Y en el mapa
	ld de,(0e46eh)		;4f78   ; cuanto se mueve
	ld a,l			;4f7c
	add a,e			;4f7d
	ld l,a			;4f7e
	ld a,h			;4f7f
	add a,d			;4f80
	ld h,a			;4f81
	call mira_casilla		;4f82   ; aqui se entra tambien en las puertas
	call calle_borde		;4f85   ; y si llega al borde de arriba se mueve el mapa, no el
	ld (0e46ch),hl		;4f88   ; la Y en el mapa
	ret			;4f8b
mira_casilla:		; Que hay en el mapa en Y = H, X = L... y su rutina
	push hl			;4f8c
	ld e,h			;4f8d
	ld h,000h		;4f8e
	ld d,h			;4f90
	ld a,(0e472h)		;4f91   ; cuanto ha subido el mapa
	add a,l			;4f94
	and 0f8h		;4f95   ; la fila de casillas
	ld l,a			;4f97
	add hl,hl			;4f98
	add hl,hl			;4f99
	srl e		;4f9a
	srl e		;4f9c
	srl e		;4f9e
	add hl,de			;4fa0
	ld de,(0e46ah)		;4fa1   ; la fila del mapa donde empieza la pantalla
	add hl,de			;4fa5
	ld de,08041h		;4fa6   ; y una casilla mas alla, por el centro del robot
	add hl,de			;4fa9
	ld a,006h		;4faa   ; el banco del mapa y las fotos del taller
	call pon_banco		;4fac
	push hl			;4faf
	ld l,(hl)			;4fb0
	ld h,000h		;4fb1
	ld de,0512ch		;4fb3   ; la clase de cada casilla, de 0 a 5
	add hl,de			;4fb6
	ld l,(hl)			;4fb7
	ld h,000h		;4fb8
	sla l		;4fba
	ld de,05120h		;4fbc   ; seis rutinas
	add hl,de			;4fbf
	ld e,(hl)			;4fc0
	inc hl			;4fc1
	ld d,(hl)			;4fc2
	ex de,hl			;4fc3
	pop de			;4fc4
	jp (hl)			;4fc5
casilla_pared:		; No deja pasar
	pop hl			;4fc6   ; quita la direccion de vuelta: calle_anda no llega a apuntar el paso
casilla_suelo:		; Deja pasar
	pop hl			;4fc7
	ret			;4fc8
puerta_arriba_izquierda:		; Las cuatro casillas del centro del edificio
	ld hl,0ffbeh		;4fc9   ; dos filas mas arriba y dos columnas antes esta el numero de la puerta
	jr entra_en_la_puerta		;4fcc
puerta_arriba_derecha:
	ld hl,0ffbdh		;4fce
	jr entra_en_la_puerta		;4fd1
puerta_abajo_izquierda:
	ld hl,0ff9eh		;4fd3
	jr entra_en_la_puerta		;4fd6
puerta_abajo_derecha:
	ld hl,0ff9dh		;4fd8
entra_en_la_puerta:
	add hl,de			;4fdb
	ld a,(hl)			;4fdc
	sub 0c0h		;4fdd   ; en el mapa, 0xC0 + el numero de puerta
	ld (0e44eh),a		;4fdf   ; sera tambien el sitio donde se vuelve a empezar
	add a,a			;4fe2
	ld l,a			;4fe3
	ld h,000h		;4fe4
	ld de,0e528h		;4fe6   ; las puertas ya visitadas
	add hl,de			;4fe9
	ld a,(hl)			;4fea
	ld (hl),0ffh		;4feb   ; apuntada
	cp 0ffh		;4fed   ; si ya se habia entrado, es suelo como otro cualquiera
	pop hl			;4fef
	ret z			;4ff0
	pop hl			;4ff1
	pop hl			;4ff2
abre_la_puerta:
	call sal_de_la_calle		;4ff3
	call busca_puerta		;4ff6   ; la ficha de esta puerta
	ld hl,(0e44eh)		;4ff9   ; la puerta
	ld h,000h		;4ffc
	sla l		;4ffe
	ld de,05009h		;5000   ; y la rutina: garaje, combate o el jefe
	add hl,de			;5003
	ld e,(hl)			;5004
	inc hl			;5005
	ld d,(hl)			;5006
	ex de,hl			;5007
	jp (hl)			;5008

; ----------------------------------------------------------------------
; DATOS rutina_de_cada_puerta: 32 direcciones: garaje, combate o el jefe
;   0x5009..0x5049  (64 bytes)
DATA_rutina_de_cada_puerta:
	defw 0504fh	; 5009  -> puerta_combate
	defw 0504fh	; 500b  -> puerta_combate
	defw 0504fh	; 500d  -> puerta_combate
	defw 0504fh	; 500f  -> puerta_combate
	defw 0504fh	; 5011  -> puerta_combate
	defw 05049h	; 5013  -> puerta_garaje
	defw 0504fh	; 5015  -> puerta_combate
	defw 0504fh	; 5017  -> puerta_combate
	defw 0504fh	; 5019  -> puerta_combate
	defw 0504fh	; 501b  -> puerta_combate
	defw 0504fh	; 501d  -> puerta_combate
	defw 0504fh	; 501f  -> puerta_combate
	defw 0504fh	; 5021  -> puerta_combate
	defw 05049h	; 5023  -> puerta_garaje
	defw 0504fh	; 5025  -> puerta_combate
	defw 05049h	; 5027  -> puerta_garaje
	defw 05049h	; 5029  -> puerta_garaje
	defw 0504fh	; 502b  -> puerta_combate
	defw 0504fh	; 502d  -> puerta_combate
	defw 0504fh	; 502f  -> puerta_combate
	defw 0504fh	; 5031  -> puerta_combate
	defw 05049h	; 5033  -> puerta_garaje
	defw 0504fh	; 5035  -> puerta_combate
	defw 0504fh	; 5037  -> puerta_combate
	defw 0504fh	; 5039  -> puerta_combate
	defw 0504fh	; 503b  -> puerta_combate
	defw 0504fh	; 503d  -> puerta_combate
	defw 0504fh	; 503f  -> puerta_combate
	defw 0504fh	; 5041  -> puerta_combate
	defw 0504fh	; 5043  -> puerta_combate
	defw 05049h	; 5045  -> puerta_garaje
	defw 05064h	; 5047  -> puerta_jefe

; ======================================================================
; CODIGO 0x5049..0x5120  (215 bytes)
; ======================================================================


puerta_garaje:
	call garaje		;5049
	jp a_la_calle		;504c
puerta_combate:
	call combate_de_la_ficha		;504f   ; colores, fondo y enemigos, de la ficha
	ld hl,0e44fh		;5052   ; si es el ultimo combate
	ld (hl),000h		;5055
	call combate		;5057
	ld a,(0e495h)		;505a   ; como ha acabado el combate
	or a			;505d   ; 0, ha ganado
	jp z,a_la_calle		;505e
	jp pierde		;5061
puerta_jefe:		; La 31, el edificio grande de arriba
	ld hl,(0e468h)		;5064   ; la ficha de la puerta
	ld de,00007h		;5067   ; los enemigos van detras de siete bytes
	add hl,de			;506a
	ld (0e488h),hl		;506b   ; el enemigo que toca, en la lista
	ld hl,0af00h		;506e   ; el fondo del jefe
	ld (0e48ch),hl		;5071   ; el dibujo del fondo
	ld hl,0bc70h		;5074   ; y sus colores
	ld (0e48ah),hl		;5077   ; los colores del fondo
	ld hl,0e44fh		;507a   ; si es el ultimo combate
	ld (hl),0ffh		;507d   ; el combate final
	call combate		;507f
	ld a,(0e495h)		;5082   ; como ha acabado el combate
	or a			;5085
	jp z,gana		;5086   ; ha ganado: el final
	jp pierde		;5089
combate_de_la_ficha:
	ld hl,(0e468h)		;508c   ; la ficha de la puerta
	ld de,00005h		;508f
	add hl,de			;5092
	push hl			;5093
	pop ix		;5094
	ld h,(ix+000h)		;5096   ; que colores
	ld l,000h		;5099
	srl h		;509b   ; el numero de los colores, por 16
	rr l		;509d
	srl h		;509f
	rr l		;50a1
	srl h		;50a3
	rr l		;50a5
	srl h		;50a7
	rr l		;50a9
	ld de,0bae0h		;50ab   ; empiezan en 0xBAE0
	add hl,de			;50ae
	ld (0e48ah),hl		;50af   ; los colores del fondo
	ld h,(ix+001h)		;50b2   ; que fondo
	ld l,000h		;50b5
	sla h		;50b7   ; el numero del fondo, por 1.024
	sla h		;50b9
	ld de,09b00h		;50bb
	add hl,de			;50be
	ld (0e48ch),hl		;50bf   ; el dibujo del fondo
	ld de,00002h		;50c2   ; y detras, los enemigos
	add ix,de		;50c5
	ld (0e488h),ix		;50c7   ; el enemigo que toca, en la lista
	ret			;50cb
calle_borde:
	ld a,l			;50cc
	cp 040h		;50cd   ; por arriba, a 64 puntos
	jp c,calle_mueve_mapa		;50cf
	cp 0b0h		;50d2   ; por abajo, a 176
	ret c			;50d4
	ld a,(0e46ch)		;50d5   ; en el borde la Y no cambia
	ld l,a			;50d8
	ret			;50d9
calle_mueve_mapa:
	push hl			;50da
	ld hl,(0e468h)		;50db   ; la ficha de la puerta
	inc hl			;50de
	ld e,(hl)			;50df   ; hasta donde se puede subir desde esta puerta
	pop hl			;50e0
	ld a,(0e472h)		;50e1   ; cuanto ha subido el mapa
	cp e			;50e4
	ret z			;50e5
	dec a			;50e6   ; una linea hacia arriba; hacia abajo no se mueve nunca
	ld (0e472h),a		;50e7   ; cuanto ha subido el mapa
	ld a,(0e46ch)		;50ea   ; la Y en el mapa
	ld l,a			;50ed
	ret			;50ee
calle_registros:
	ld bc,(0e472h)		;50ef   ; cuanto ha subido el mapa
	ld a,c			;50f3
	add a,b			;50f4
	ld b,a			;50f5
	ld c,017h		;50f6   ; a R#23, la linea por la que se empieza a pintar
	jp registro		;50f8
calle_sprite:
	ld hl,(0e46ch)		;50fb   ; la Y en el mapa
	ld de,(0e472h)		;50fe   ; cuanto ha subido el mapa
	ld a,l			;5102
	add a,e			;5103
	add a,d			;5104
	cp 0d8h		;5105   ; 0xD8 en la Y esconderia todos los sprites: se cambia por la linea de antes
	jr nz,calle_sprite_2		;5107
	dec a			;5109
calle_sprite_2:
	ld l,a			;510a
	ld (0e300h),hl		;510b   ; la lista de sprites
	ld hl,(0e470h)		;510e   ; el dibujo del que anda
	ld (0e302h),hl		;5111   ; su dibujo
	ld hl,04201h		;5114   ; amarillo... los dos colores del robot
	ld (0e304h),hl		;5117   ; sus colores
	ld hl,0e422h		;511a   ; cuantos grupos de sprites
	ld (hl),001h		;511d   ; un solo grupo
	ret			;511f

; ----------------------------------------------------------------------
; DATOS rutina_de_cada_casilla: Suelo, pared y las cuatro esquinas de una
;   puerta
;   0x5120..0x512c  (12 bytes)
DATA_rutina_de_cada_casilla:
	defw 04fc7h	; 5120  -> casilla_suelo
	defw 04fc6h	; 5122  -> casilla_pared
	defw 04fc9h	; 5124  -> puerta_arriba_izquierda
	defw 04fceh	; 5126  -> puerta_arriba_derecha
	defw 04fd3h	; 5128  -> puerta_abajo_izquierda
	defw 04fd8h	; 512a  -> puerta_abajo_derecha

; ----------------------------------------------------------------------
; DATOS clase_de_cada_casilla: De las 172 casillas del mapa: 0 suelo, 1 pared,
;   2 a 5 puerta
;   0x512c..0x51d8  (172 bytes)
DATA_clase_de_cada_casilla:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 512c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 513c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; 514c  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 515c  ................
	defb 001h,001h,000h,000h,001h,001h,001h,001h,000h,000h,001h,001h,000h,000h,002h,003h	; 516c  ................
	defb 000h,000h,000h,000h,004h,005h,000h,000h,001h,001h,000h,000h,001h,001h,001h,001h	; 517c  ................
	defb 000h,000h,001h,001h,001h,001h,000h,000h,001h,001h,001h,001h,000h,000h,001h,001h	; 518c  ................
	defb 000h,000h,002h,003h,000h,000h,000h,000h,004h,005h,000h,000h,001h,001h,000h,000h	; 519c  ................
	defb 001h,001h,001h,001h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 51ac  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,004h,005h,001h,001h	; 51bc  ................
	defb 001h,001h,000h,000h,001h,001h,001h,001h,000h,000h,001h,001h	; 51cc  ............

; ----------------------------------------------------------------------
; DATOS ficha_de_cada_puerta: 33 direcciones; la ultima es donde se empieza
;   0x51d8..0x521a  (66 bytes)
DATA_ficha_de_cada_puerta:
	defw 0521ah	; 51d8  -> DATA_puertas
	defw 05225h	; 51da
	defw 05230h	; 51dc
	defw 0523bh	; 51de
	defw 05246h	; 51e0
	defw 05259h	; 51e2
	defw 0525dh	; 51e4
	defw 05270h	; 51e6
	defw 0527fh	; 51e8
	defw 0529ah	; 51ea
	defw 052a9h	; 51ec
	defw 052c4h	; 51ee
	defw 052e7h	; 51f0
	defw 052feh	; 51f2
	defw 05302h	; 51f4
	defw 0531dh	; 51f6
	defw 05321h	; 51f8
	defw 05325h	; 51fa
	defw 05340h	; 51fc
	defw 05357h	; 51fe
	defw 05372h	; 5200
	defw 05389h	; 5202
	defw 0538dh	; 5204
	defw 053a0h	; 5206
	defw 053d3h	; 5208
	defw 053f2h	; 520a
	defw 05411h	; 520c
	defw 05434h	; 520e
	defw 0545bh	; 5210
	defw 0548ah	; 5212
	defw 054c5h	; 5214
	defw 054c9h	; 5216
	defw 05518h	; 5218

; ----------------------------------------------------------------------
; DATOS puertas: Fila del mapa entre cuatro, hasta donde sube la pantalla, Y,
;   X; y los combates, cuantos robots y ladrillos, colores y fondo, y cuatro
;   bytes por enemigo: clase, montaje, experiencia y colores
;   0x521a..0x551c  (770 bytes)
DATA_puertas:
	defb 01ah,040h,098h,028h,021h,000h,004h,001h,002h,000h,000h,01ah,040h,098h,078h,021h	; 521a  .@.(!.......@.x!
	defb 001h,004h,001h,012h,000h,000h,01ah,040h,098h,0c8h,021h,002h,004h,001h,022h,000h	; 522a  .......@..!...".
	defb 000h,018h,040h,098h,078h,021h,003h,004h,001h,030h,001h,001h,016h,040h,098h,028h	; 523a  ..@.x!...0...@.(
	defb 022h,004h,000h,001h,001h,001h,001h,004h,000h,001h,000h,002h,000h,001h,009h,016h	; 524a  "...............
	defb 040h,098h,078h,016h,040h,098h,0c8h,022h,005h,000h,001h,013h,001h,001h,004h,000h	; 525a  @.x.@.."........
	defb 001h,000h,002h,001h,001h,009h,014h,040h,098h,028h,022h,006h,000h,001h,020h,020h	; 526a  .......@.("...  
	defb 002h,001h,032h,020h,002h,013h,040h,098h,0c8h,023h,007h,000h,001h,002h,020h,002h	; 527a  ..2 ..@..#.... .
	defb 001h,011h,020h,002h,005h,000h,060h,000h,004h,000h,001h,000h,001h,023h,020h,002h	; 528a  .. ...`......# .
	defb 012h,040h,098h,028h,022h,008h,000h,001h,030h,040h,003h,001h,001h,040h,003h,012h	; 529a  .@.("...0@...@..
	defb 040h,098h,078h,023h,009h,000h,001h,010h,040h,003h,001h,023h,040h,003h,005h,000h	; 52aa  @.x#....@..#@...
	defb 060h,000h,004h,000h,001h,000h,002h,000h,040h,009h,010h,000h,098h,0c8h,025h,00ah	; 52ba  `.......@.....%.
	defb 001h,001h,011h,040h,003h,001h,022h,040h,003h,001h,033h,040h,003h,004h,000h,040h	; 52ca  ...@.."@..3@...@
	defb 000h,005h,000h,060h,000h,002h,000h,060h,009h,002h,000h,060h,009h,00eh,040h,098h	; 52da  ...`...`...`..@.
	defb 028h,023h,00bh,001h,001h,003h,040h,003h,005h,000h,060h,000h,002h,001h,040h,009h	; 52ea  (#....@...`...@.
	defb 002h,001h,040h,009h,00eh,040h,098h,078h,00ah,040h,098h,078h,013h,00ch,001h,001h	; 52fa  ..@..@.x.@.x....
	defb 012h,060h,004h,001h,021h,060h,004h,005h,000h,060h,000h,004h,000h,001h,000h,001h	; 530a  .`..!`...`......
	defb 033h,060h,004h,00ah,040h,098h,0c8h,008h,040h,098h,028h,008h,040h,098h,078h,013h	; 531a  3`..@...@.(.@.x.
	defb 00dh,001h,001h,002h,060h,004h,001h,010h,060h,004h,005h,000h,060h,000h,004h,000h	; 532a  ....`...`...`...
	defb 001h,000h,002h,001h,060h,009h,006h,020h,098h,028h,013h,00eh,002h,001h,020h,080h	; 533a  ....`.. .(.... .
	defb 005h,005h,000h,060h,000h,002h,002h,080h,009h,002h,002h,080h,009h,006h,040h,098h	; 534a  ...`..........@.
	defb 078h,013h,00fh,002h,001h,033h,080h,005h,001h,000h,080h,005h,005h,000h,060h,000h	; 535a  x....3........`.
	defb 004h,000h,080h,000h,002h,002h,080h,009h,004h,040h,098h,078h,013h,010h,002h,001h	; 536a  .........@.x....
	defb 011h,0a0h,006h,001h,020h,0a0h,006h,004h,000h,0a0h,000h,001h,031h,0a0h,006h,004h	; 537a  .... .......1...
	defb 040h,098h,0c8h,002h,040h,098h,0c8h,013h,011h,002h,001h,003h,0a0h,006h,001h,013h	; 538a  @...@...........
	defb 0a0h,006h,002h,000h,0a0h,009h,001h,020h,098h,028h,016h,012h,002h,001h,021h,080h	; 539a  ....... .(....!.
	defb 005h,001h,030h,080h,005h,005h,000h,060h,000h,004h,000h,080h,000h,002h,000h,080h	; 53aa  ..0....`........
	defb 009h,001h,003h,0a0h,006h,001h,012h,0a0h,006h,005h,000h,060h,000h,005h,000h,060h	; 53ba  ...........`...`
	defb 000h,004h,000h,0a0h,000h,003h,001h,0a0h,009h,000h,040h,098h,078h,014h,013h,003h	; 53ca  ..........@.x...
	defb 001h,021h,0c0h,007h,001h,032h,0c0h,007h,005h,000h,060h,000h,004h,000h,0c0h,000h	; 53da  .!...2....`.....
	defb 001h,000h,0c0h,007h,002h,003h,0c0h,009h,000h,040h,098h,0c8h,014h,014h,003h,001h	; 53ea  .........@......
	defb 010h,0c0h,007h,001h,020h,0c0h,007h,005h,000h,060h,000h,004h,000h,0c0h,000h,002h	; 53fa  .... ....`......
	defb 000h,0c0h,009h,002h,000h,0c0h,009h,0feh,040h,098h,078h,015h,015h,003h,001h,031h	; 540a  ........@.x....1
	defb 0c0h,007h,001h,003h,0c0h,007h,001h,012h,0c0h,007h,005h,000h,060h,000h,004h,000h	; 541a  ............`...
	defb 0c0h,000h,002h,001h,0c0h,009h,002h,001h,0c0h,009h,0feh,040h,098h,0c8h,015h,016h	; 542a  ...........@....
	defb 003h,001h,020h,0c0h,007h,001h,031h,0c0h,007h,004h,000h,0c0h,000h,001h,000h,0c0h	; 543a  .. ...1.........
	defb 007h,001h,012h,0c0h,007h,005h,000h,060h,000h,004h,000h,0c0h,000h,002h,003h,0c0h	; 544a  .......`........
	defb 009h,0feh,040h,058h,028h,016h,017h,003h,001h,023h,0a0h,006h,001h,031h,0a0h,006h	; 545a  ..@X(....#...1..
	defb 001h,002h,0a0h,006h,005h,000h,060h,000h,005h,000h,060h,000h,004h,000h,0a0h,000h	; 546a  ......`...`.....
	defb 002h,000h,0e0h,009h,002h,001h,0e0h,009h,005h,000h,060h,000h,003h,003h,0e0h,009h	; 547a  ..........`.....
	defb 0feh,040h,058h,078h,017h,018h,003h,001h,013h,060h,004h,001h,023h,060h,004h,005h	; 548a  .@Xx.....`..#`..
	defb 000h,060h,000h,005h,000h,060h,000h,004h,000h,060h,000h,002h,001h,060h,009h,001h	; 549a  .`...`...`...`..
	defb 030h,0e0h,008h,001h,002h,0e0h,008h,005h,000h,060h,000h,004h,000h,0e0h,000h,003h	; 54aa  0........`......
	defb 003h,0e0h,009h,005h,000h,060h,000h,003h,003h,0e0h,009h,0feh,040h,058h,0c8h,0feh	; 54ba  .....`......@X..
	defb 040h,028h,078h,009h,019h,000h,001h,010h,060h,009h,001h,021h,060h,009h,005h,000h	; 54ca  @(x.....`..!`...
	defb 060h,000h,005h,000h,060h,000h,004h,000h,060h,000h,003h,001h,060h,009h,001h,033h	; 54da  `...`...`...`..3
	defb 0a0h,009h,005h,000h,060h,000h,005h,000h,060h,000h,004h,000h,0a0h,000h,003h,003h	; 54ea  ....`...`.......
	defb 0a0h,009h,001h,002h,0e0h,009h,005h,000h,060h,000h,005h,000h,060h,000h,004h,000h	; 54fa  ........`...`...
	defb 0e0h,000h,003h,003h,0e0h,009h,003h,003h,0e0h,009h,006h,000h,0e0h,000h,01ch,040h	; 550a  ...............@
	defb 098h,078h	; 551a

; ======================================================================
; CODIGO 0x551c..0x5557  (59 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; EL COMBATE. 24 fichas de 32 bytes desde 0xE000; el tipo es el primer byte, y su bit 5 dice si ya esta preparada
; ----------------------------------------------------------------------
combate:
	call combate_prepara		;551c
combate_cuadro:
	call espera_cuadro		;551f
	call reparte_sprites		;5522   ; los sprites, a la lista
	call mueve_todo		;5525   ; cada ficha hace lo suyo
	call pone_marcador		;5528   ; las barras
	call combate_reglas		;552b   ; y mira si alguien ha caido
	jp combate_cuadro		;552e
mueve_todo:
	ld ix,0e000h		;5531   ; el tipo del robot del jugador
	ld b,018h		;5535   ; 24 fichas
mueve_una:
	push bc			;5537
	ld l,(ix+000h)		;5538   ; el tipo; bit 5, ya preparado
	sla l		;553b   ; tipo 0: libre
	jr z,mueve_la_siguiente		;553d
	ld h,000h		;553f
	ld de,05557h		;5541   ; 64 rutinas
	add hl,de			;5544
	ld e,(hl)			;5545   ; la direccion de la rutina
	inc hl			;5546
	ld d,(hl)			;5547
	ex de,hl			;5548
	ld de,mueve_la_siguiente		;5549   ; la vuelta, porque se salta con jp
	push de			;554c
	jp (hl)			;554d   ; y a ella
mueve_la_siguiente:
	ld bc,00020h		;554e
	add ix,bc		;5551   ; 32 bytes por ficha
	pop bc			;5553
	djnz mueve_una		;5554   ; hasta la ultima
	ret			;5556

; ----------------------------------------------------------------------
; DATOS rutina_de_cada_tipo: 64 direcciones
;   0x5557..0x55d7  (128 bytes)
DATA_rutina_de_cada_tipo:
	defw 055d7h	; 5557  -> objeto_nada
	defw 073c4h	; 5559  -> jefe_empieza_a_caer
	defw 055d7h	; 555b  -> objeto_nada
	defw 06c1bh	; 555d  -> empieza_a_estallar
	defw 06443h	; 555f  -> nace_jugador
	defw 055d7h	; 5561  -> objeto_nada
	defw 0644ch	; 5563  -> nace_segundo
	defw 06455h	; 5565  -> nace_maquina
	defw 0696ah	; 5567  -> nace_bomba_mia
	defw 06976h	; 5569  -> nace_bala_mia
	defw 0697ch	; 556b  -> nace_giro_mio
	defw 06982h	; 556d  -> nace_onda_mia
	defw 06988h	; 556f  -> nace_bomba_suya
	defw 069a3h	; 5571  -> nace_bala_suya
	defw 069a9h	; 5573  -> nace_giro_suyo
	defw 069c8h	; 5575  -> nace_onda_suya
	defw 06ab7h	; 5577  -> nace_bomba
	defw 06ad5h	; 5579  -> nace_pedazo
	defw 06b9dh	; 557b  -> nace_premio
	defw 07199h	; 557d  -> nace_jefe
	defw 06788h	; 557f  -> nace_rayo
	defw 055d7h	; 5581  -> objeto_nada
	defw 06c69h	; 5583  -> nace_explosion
	defw 06ccdh	; 5585  -> nace_explosion_grande
	defw 072dbh	; 5587  -> nace_bala_del_jefe
	defw 06f48h	; 5589  -> nace_gusano
	defw 06ff0h	; 558b  -> nace_bola
	defw 07023h	; 558d  -> nace_torreta
	defw 06821h	; 558f  -> nace_ladrillos
	defw 055d7h	; 5591  -> objeto_nada
	defw 055d7h	; 5593  -> objeto_nada
	defw 055d7h	; 5595  -> objeto_nada
	defw 055d7h	; 5597  -> objeto_nada
	defw 0734eh	; 5599  -> jefe_cae
	defw 055d7h	; 559b  -> objeto_nada
	defw 06bb6h	; 559d  -> robot_estalla
	defw 05bf0h	; 559f  -> robot_jugador
	defw 055d7h	; 55a1  -> objeto_nada
	defw 05c1eh	; 55a3  -> robot_segundo
	defw 05c24h	; 55a5  -> robot_maquina
	defw 0687ah	; 55a7  -> bomba_mia
	defw 06880h	; 55a9  -> bala_mia
	defw 06886h	; 55ab  -> giro_mio
	defw 0688ch	; 55ad  -> onda_mia
	defw 06892h	; 55af  -> bomba_suya
	defw 06898h	; 55b1  -> bala_suya
	defw 0689eh	; 55b3  -> giro_suyo
	defw 068a4h	; 55b5  -> onda_suya
	defw 06a51h	; 55b7  -> bomba
	defw 06a7eh	; 55b9  -> pedazo
	defw 06b17h	; 55bb  -> premio
	defw 07058h	; 55bd  -> jefe
	defw 066d4h	; 55bf  -> rayo
	defw 07209h	; 55c1  -> focos
	defw 06c39h	; 55c3  -> explosion
	defw 06c8ah	; 55c5  -> explosion_grande
	defw 072bbh	; 55c7  -> bala_del_jefe
	defw 06eb1h	; 55c9  -> gusano
	defw 06f7bh	; 55cb  -> bola
	defw 06cf6h	; 55cd  -> espera_y_borra
	defw 067b3h	; 55cf  -> ladrillo
	defw 055d7h	; 55d1  -> objeto_nada
	defw 05d3ah	; 55d3  -> mitad_del_jugador
	defw 05e2ah	; 55d5  -> mitad_del_contrario

; ======================================================================
; CODIGO 0x55d7..0x5b99  (1474 bytes)
; ======================================================================


objeto_nada:		; Un tipo que no hace nada
	ret			;55d7
combate_reglas:		; Pausa, bombas, premios y el final del combate
	call pausa		;55d8   ; la pausa
	call cuenta_para_bomba		;55db   ; cada cierto tiempo, una bomba
	call cuenta_para_premio		;55de   ; y cada 512 cuadros, un premio
	ld a,(0e000h)		;55e1   ; el robot del jugador
	sub 001h		;55e4
	jp c,fin_del_combate		;55e6   ; no queda ni su ficha: ha perdido
	ld a,(0e0c0h)		;55e9   ; la del contrario
	or a			;55ec
	jp z,cae_el_contrario		;55ed
	cp 003h		;55f0   ; 3: acaba de caer
	jp z,un_enemigo_menos		;55f2
	ret			;55f5
cae_el_contrario:
	ld a,(0e448h)		;55f6   ; 0xFF, un jugador; 0, dos
	or a			;55f9
	jr z,fin_del_combate		;55fa
	ld a,(0e4c4h)		;55fc   ; los robots que quedan en este edificio: la bola y el gusano no cuentan
	or a			;55ff
	jp nz,sale_el_siguiente		;5600   ; sale el siguiente
fin_del_combate:		; A = 0, gana el jugador 1
	ld (0e495h),a		;5603   ; como ha acabado el combate
	ld a,032h		;5606   ; si queda un premio en pantalla, espera a que se coja o se vaya
	call busca_objeto		;5608
	ret z			;560b
	ld a,03bh		;560c   ; y si queda una explosion, tambien
	call busca_objeto		;560e
	ret z			;5611   ; aun hay algo: otro cuadro
	ld a,(0e032h)		;5612   ; la experiencia ganada se queda para el siguiente
	ld (0e3a2h),a		;5615   ; la experiencia del jugador 1
	ld a,(0e0f2h)		;5618   ; la experiencia del contrario
	ld (0e3b2h),a		;561b   ; la experiencia del robot 2
	ld hl,0e43ch		;561e   ; no la lee nadie
	ld (hl),000h		;5621
	pop hl			;5623   ; quita la vuelta a combate_cuadro
	jp funde_a_negro		;5624
combate_prepara:
	ld hl,0e000h		;5627   ; el tipo del robot del jugador
	ld de,0e001h		;562a   ; los avisos del jugador
	ld bc,002ffh		;562d   ; las 24 fichas a cero
	ld (hl),000h		;5630
	ldir		;5632
	ld hl,0e490h		;5634   ; cuadros hasta la bomba
	ld de,0e491h		;5637   ; lo que tarda la bomba
	ld bc,00017h		;563a
	ld (hl),000h		;563d
	ldir		;563f
	ld hl,0e43ch		;5641   ; no la lee nadie
	ld (hl),0ffh		;5644
	call combate_pantalla		;5646
	ld hl,00200h		;5649
	ld (0e4b0h),hl		;564c   ; el primer premio, a los 512 cuadros
	ld hl,0e000h		;564f   ; el tipo del robot del jugador
	ld (hl),004h		;5652   ; tipo 4: el jugador 1
	ld a,(0e448h)		;5654   ; 0xFF, un jugador; 0, dos
	or a			;5657   ; con dos jugadores, el otro es de verdad
	jr z,combate_de_dos		;5658
	ld hl,0e0c0h		;565a   ; el tipo del contrario
	ld (hl),007h		;565d   ; tipo 7: el robot que lleva la maquina
	ld hl,0e180h		;565f   ; los doce objetos
	ld (hl),01ch		;5662   ; tipo 0x1C: los ladrillos que suben y bajan
	ld ix,(0e488h)		;5664   ; el enemigo que toca, en la lista
	ld a,(ix-003h)		;5668   ; cuantos robots hay, en la ficha de la puerta
	and 00fh		;566b
	ld (0e4c4h),a		;566d   ; los robots que quedan
	call pone_los_que_quedan		;5670
	ld a,(ix+001h)		;5673   ; el montaje del primero
	ld (0e3b3h),a		;5676   ; el montaje del robot 2
	ld a,(ix+002h)		;5679   ; y su experiencia
	ld (0e3b2h),a		;567c   ; la experiencia del robot 2
	jr combate_musica		;567f
combate_de_dos:
	ld a,(0e44dh)		;5681   ; si se juega por la red
	or a			;5684
	ld a,006h		;5685   ; tipo 6: el jugador 2
	jr z,combate_de_dos_2		;5687
	ld a,007h		;5689   ; por la red, el 7: lo lleva la maquina
combate_de_dos_2:
	ld (0e0c0h),a		;568b   ; el tipo del contrario
combate_musica:
	ld a,(0e44fh)		;568e   ; si es el ultimo combate
	or a			;5691
	ld a,006h		;5692   ; la de siempre
	jr z,combate_musica_2		;5694
	ld a,01dh		;5696   ; la del ultimo combate
combate_musica_2:
	call toca		;5698
	call siembra_azar		;569b   ; el azar sale del registro R
	ret			;569e
combate_pantalla:
	call empieza_pantalla		;569f
	ld hl,00000h		;56a2
	ld de,0bf00h		;56a5   ; arriba, GIRLY BLOCK en cuatro filas
	ld c,004h		;56a8
	call pinta_filas		;56aa
	ld de,(0e48ch)		;56ad   ; el dibujo del fondo
	ld c,010h		;56b1   ; el fondo, dieciseis filas
	call pinta_filas		;56b3
	ld bc,01000h		;56b6
	xor a			;56b9
	call rellena_vram		;56ba
	ld a,(0e44fh)		;56bd   ; si es el ultimo combate
	or a			;56c0
	call nz,dibuja_jefe		;56c1   ; en el ultimo combate, el jefe dibujado sobre el fondo
	call pone_letreros_del_marcador		;56c4
	call sube_sprites_de_combate		;56c7
	ld a,(0e448h)		;56ca   ; 0xFF, un jugador; 0, dos
	or a			;56cd
	jr nz,combate_colores_del_enemigo		;56ce
	ld a,005h		;56d0   ; el banco de las paletas y las letras
	call pon_banco		;56d2
	ld de,(0bca0h)		;56d5   ; los dos colores del contrario
	ld bc,(0bca2h)		;56d9
	jr combate_paleta		;56dd
combate_colores_del_enemigo:
	ld a,005h		;56df   ; el banco de las paletas y las letras
	call pon_banco		;56e1
	ld hl,(0e488h)		;56e4   ; el enemigo que toca, en la lista
	ld de,00003h		;56e7
	add hl,de			;56ea
	ld l,(hl)			;56eb
	ld h,000h		;56ec
	sla l		;56ee   ; cuatro bytes por color
	sla l		;56f0
	ld de,0bca0h		;56f2
	add hl,de			;56f5
	ld e,(hl)			;56f6
	inc hl			;56f7
	ld d,(hl)			;56f8
	inc hl			;56f9
	ld c,(hl)			;56fa
	inc hl			;56fb
	ld b,(hl)			;56fc
combate_paleta:
	push de			;56fd
	push bc			;56fe
	ld hl,0bc90h		;56ff   ; los ocho primeros colores: los del jugador y las letras
	ld de,0e360h		;5702   ; la paleta buena
	ld bc,00010h		;5705
	ldir		;5708
	pop bc			;570a
	pop de			;570b
	ld (0e368h),de		;570c   ; en medio, los del contrario
	ld (0e36ah),bc		;5710   ; los otros dos
	ld hl,(0e48ah)		;5714   ; los colores del fondo
	ld de,0e370h		;5717   ; y los otros ocho, los del fondo
	ld bc,00010h		;571a
	ldir		;571d
	ld hl,0e360h		;571f   ; la paleta buena
	call enciende_colores		;5722
	jp ensenia_pantalla		;5725
pone_letreros_del_marcador:		; PLAYER 1, PLAYER 2 o ENEMY; LIFE, FUEL y LEVEL
	ld de,05b99h		;5728
	call escribe_textos_de_color		;572b
	ld de,05ba6h		;572e
	ld a,(0e448h)		;5731   ; 0xFF, un jugador; 0, dos
	or a			;5734
	jr z,pone_letreros_del_marcador_2		;5735
	ld de,05bb3h		;5737
pone_letreros_del_marcador_2:
	call escribe_textos_de_color		;573a
	ld de,05bbdh		;573d
	jp escribe_textos_de_color		;5740
pone_marcador:		; Solo repinta la barra que ha cambiado
	ld ix,0e4a2h		;5743   ; lo que hay pintado en las barras
	ld a,(0e030h)		;5747   ; la vida del jugador
	cp (ix+000h)		;574a   ; la vida, contra la que habia pintada
	ld (ix+000h),a		;574d   ; lo que hay pintado
	ld hl,00e15h		;5750
	ld c,022h		;5753
	call nz,pone_barra_del_marcador		;5755
	ld a,(0e031h)		;5758   ; el combustible del jugador
	cp (ix+001h)		;575b   ; el combustible
	ld (ix+001h),a		;575e   ; lo que hay pintado
	ld hl,00e16h		;5761
	ld c,055h		;5764
	call nz,pone_barra_del_marcador		;5766
	ld a,(0e0f0h)		;5769   ; la vida del contrario
	cp (ix+002h)		;576c   ; la vida del contrario
	ld (ix+002h),a		;576f   ; lo que hay pintado
	ld hl,02e15h		;5772
	ld c,022h		;5775
	call nz,pone_barra_del_marcador		;5777
	ld a,(0e0f1h)		;577a   ; el combustible del contrario
	cp (ix+003h)		;577d   ; su combustible
	ld (ix+003h),a		;5780   ; lo que hay pintado
	ld hl,02e16h		;5783
	ld c,055h		;5786
	call nz,pone_barra_del_marcador		;5788
	ld c,00eh		;578b
	ld a,(0e032h)		;578d   ; la experiencia del jugador
	cp (ix+004h)		;5790   ; y los dos niveles
	ld (ix+004h),a		;5793   ; lo que hay pintado
	call nz,pone_cuadros_de_nivel		;5796
	ld c,02eh		;5799
	ld a,(0e0f2h)		;579b   ; la experiencia del contrario
	cp (ix+005h)		;579e   ; lo que hay pintado
	ld (ix+005h),a		;57a1   ; lo que hay pintado
	jp nz,pone_cuadros_de_nivel		;57a4
	ret			;57a7
pone_barra_del_marcador:
	ld b,a			;57a8
	srl b		;57a9   ; un punto por cada ocho
	srl b		;57ab
	srl b		;57ad
	ld e,01fh		;57af
	call pinta_barra		;57b1
	ret			;57b4
pone_cuadros_de_nivel:
	ld l,017h		;57b5
	ld h,c			;57b7
	ld b,008h		;57b8
	or a			;57ba   ; sin nada de experiencia, ninguno
	jr z,pone_cuadros_vacios		;57bb
	rlca			;57bd   ; los tres bits de arriba: el nivel, de 0 a 7
	rlca			;57be
	rlca			;57bf
	and 007h		;57c0
	inc a			;57c2   ; y uno mas
	push af			;57c3
	ld b,a			;57c4
pone_cuadros_de_nivel_2:
	push hl			;57c5   ; guarda el sitio
	push bc			;57c6
	ld b,003h		;57c7   ; tres puntos de ancho
	ld e,003h		;57c9
	ld c,066h		;57cb   ; rojo
	call pinta_barra		;57cd
	pop bc			;57d0
	pop hl			;57d1
	ld a,h			;57d2
	add a,002h		;57d3   ; dos columnas mas alla
	ld h,a			;57d5
	djnz pone_cuadros_de_nivel_2		;57d6
	pop af			;57d8
	ld b,a			;57d9
	ld a,008h		;57da   ; hasta los ocho
	sub b			;57dc
	ret z			;57dd   ; ya estan todos
	ld b,a			;57de
pone_cuadros_vacios:
	push hl			;57df
	push bc			;57e0   ; lo que falta
	ld b,003h		;57e1
	ld e,003h		;57e3   ; cada cuadro, tres puntos
	ld c,000h		;57e5   ; del color del fondo
	call pinta_barra		;57e7
	pop bc			;57ea
	pop hl			;57eb
	ld a,h			;57ec
	add a,002h		;57ed   ; y dos columnas mas alla
	ld h,a			;57ef
	djnz pone_cuadros_vacios		;57f0
	ret			;57f2
cuenta_para_bomba:
	ld hl,(0e490h)		;57f3   ; cuadros hasta la bomba
	dec l			;57f6   ; baja uno por cuadro
	ld (0e490h),hl		;57f7   ; cuadros hasta la bomba
	ret nz			;57fa
	ld a,(0e494h)		;57fb   ; 0xFF, no caen bombas
	cp 0ffh		;57fe   ; 0xFF: ya no caen mas
	ret z			;5800
	ld a,h			;5801
	sub 002h		;5802   ; cada una tarda dos cuadros menos que la de antes
	cp 040h		;5804   ; hasta 64
	jr c,suelta_bomba		;5806
	ld h,a			;5808
suelta_bomba:
	ld l,h			;5809
	ld (0e490h),hl		;580a   ; cuadros hasta la bomba
	xor a			;580d
	call busca_objeto		;580e   ; un hueco libre entre los doce objetos
	ret c			;5811
	ld (hl),010h		;5812   ; tipo 0x10
	ret			;5814
cuenta_para_premio:
	ld hl,(0e4b0h)		;5815   ; cuadros hasta el premio
	dec hl			;5818
	ld (0e4b0h),hl		;5819   ; cuadros hasta el premio
	ld a,l			;581c
	or h			;581d
	ret nz			;581e
	ld hl,00200h		;581f   ; otra vez 512 cuadros
	ld (0e4b0h),hl		;5822   ; cuadros hasta el premio
	xor a			;5825
	call busca_objeto		;5826
	ret c			;5829
	ld (hl),012h		;582a   ; tipo 0x12
	ret			;582c
pausa:		; STOP
	ld hl,(0e51ch)		;582d   ; la fila 7 del teclado
	bit 4,l		;5830   ; el bit 4 de la fila 7 del teclado
	ret z			;5832
	bit 4,h		;5833   ; recien pulsada
	ret nz			;5835
	call pausa_musica		;5836   ; calla el sonido
pausa_espera:
	call espera_cuadro		;5839
	ld hl,(0e51ch)		;583c   ; la fila 7 del teclado
	bit 4,l		;583f
	jr z,pausa_espera		;5841
	bit 4,h		;5843
	jr nz,pausa_espera		;5845
	call sigue_musica		;5847   ; y otra vez STOP para seguir
	ret			;584a
busca_tiro_mio:		; No la llama nadie
	ld hl,0e040h		;584b   ; los tiros del jugador
	jp busca_entre_cuatro		;584e
busca_tiro_suyo:		; Una ficha del tipo A entre los cuatro tiros del contrario
	ld hl,0e100h		;5851   ; los cuatro tiros del contrario
busca_entre_cuatro:
	ld de,00020h		;5854
	ld b,004h		;5857
busca_entre_cuatro_2:
	cp (hl)			;5859   ; es el tipo que se busca
	jr z,busca_entre_cuatro_3		;585a
	add hl,de			;585c
	djnz busca_entre_cuatro_2		;585d   ; cuatro
	scf			;585f   ; no hay ninguno
	ret			;5860
busca_entre_cuatro_3:
	push hl			;5861
	pop iy		;5862
	ret			;5864
busca_objeto:		; Una ficha del tipo A entre los doce objetos: HL e IY; acarreo si no la hay
	ld hl,0e180h		;5865   ; los doce objetos
	ld de,00020h		;5868
	ld b,00ch		;586b   ; doce fichas desde 0xE180
busca_objeto_2:
	cp (hl)			;586d   ; es el tipo que se busca
	jr z,busca_objeto_3		;586e
	add hl,de			;5870
	djnz busca_objeto_2		;5871   ; doce
	scf			;5873   ; no hay ninguno
	ret			;5874
busca_objeto_3:
	push hl			;5875
	pop iy		;5876
	ret			;5878
borra_ficha:
	ld (ix+000h),000h		;5879   ; el tipo; bit 5, ya preparado
	ret			;587d
avanza:		; Suma la velocidad a la posicion; acarreo si se sale. HL y DE, el rectangulo que ocupa
	ld l,(ix+004h)		;587e   ; la Y, la fraccion
	ld h,(ix+005h)		;5881   ; la Y
	ld e,(ix+008h)		;5884   ; la velocidad en Y, la fraccion
	ld d,(ix+009h)		;5887   ; la velocidad en Y
	add hl,de			;588a   ; la Y, con su fraccion
	ld (ix+004h),l		;588b   ; la Y, la fraccion
	ld (ix+005h),h		;588e   ; la Y
	ld l,(ix+006h)		;5891   ; la X, la fraccion
	ld h,(ix+007h)		;5894   ; la X
	ld e,(ix+00ah)		;5897   ; la velocidad en X, la fraccion
	ld d,(ix+00bh)		;589a   ; la velocidad en X
	add hl,de			;589d   ; la X
	ld (ix+006h),l		;589e   ; la X, la fraccion
	ld (ix+007h),h		;58a1   ; la X
	res 6,(ix+002h)		;58a4   ; todavia no toca el suelo
	res 7,(ix+002h)		;58a8   ; ni una pared
	call rectangulo		;58ac
	jr nc,avanza_suelo		;58af   ; la X se ha pasado de 255
	set 7,(ix+002h)		;58b1   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
avanza_suelo:
	ld a,l			;58b5
	cp 0c0h		;58b6   ; por encima de la pantalla
	jr nc,avanza_mira		;58b8
	ld a,h			;58ba
	cp 098h		;58bb   ; el suelo esta en la linea 152
	jr c,avanza_mira		;58bd
	set 6,(ix+002h)		;58bf   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
avanza_mira:
	ld a,(ix+002h)		;58c3   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
	rrca			;58c6
	or (ix+002h)		;58c7   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
	bit 6,a		;58ca   ; cualquiera de los dos
	ret z			;58cc
	scf			;58cd
	ret			;58ce
rectangulo:		; L y H, arriba y abajo; E y D, izquierda y derecha; acarreo si se sale por el lado
	ld a,(ix+005h)		;58cf   ; la Y
	ld l,a			;58d2
	add a,(ix+010h)		;58d3   ; el alto
	ld h,a			;58d6
	ld a,(ix+007h)		;58d7   ; la X
	ld e,a			;58da
	add a,(ix+011h)		;58db   ; el ancho
	ld d,a			;58de
	ret			;58df
da_al_contrario:		; Acarreo si el rectangulo toca al segundo robot
	ld iy,0e0c0h		;58e0   ; el tipo del contrario
	jp da_a_un_robot		;58e4
da_al_jugador:		; Acarreo si el rectangulo toca al primero
	ld iy,0e000h		;58e7   ; el tipo del robot del jugador
da_a_un_robot:
	ld a,(iy+000h)		;58eb   ; el tipo; bit 5, ya preparado, del otro
	or a			;58ee
	bit 5,a		;58ef   ; si aun no esta preparado, no
	ret z			;58f1
	cp 023h		;58f2   ; si esta cayendo, tampoco
	ret z			;58f4
	cp 021h		;58f5
	ret z			;58f7
	cp 03bh		;58f8
	ret z			;58fa
	jp se_tocan		;58fb
da_a_un_tiro_suyo:		; No la llama nadie
	ld iy,0e100h		;58fe   ; los cuatro tiros del contrario
	jp da_a_un_tiro		;5902
da_a_un_tiro_mio:
	ld iy,0e040h		;5905   ; los cuatro tiros del jugador
da_a_un_tiro:
	ld b,004h		;5909
da_a_un_tiro_2:
	ld a,(iy+000h)		;590b   ; el tipo; bit 5, ya preparado, del otro
	or a			;590e
	bit 5,a		;590f
	jr z,da_a_un_tiro_3		;5911
	cp 036h		;5913   ; 0x36: ese tiro ya esta estallando
	jr z,da_a_un_tiro_3		;5915
	call se_tocan		;5917
	ret c			;591a
da_a_un_tiro_3:
	push bc			;591b   ; el tiro siguiente
	ld bc,00020h		;591c
	add iy,bc		;591f
	pop bc			;5921
	djnz da_a_un_tiro_2		;5922   ; hasta cuatro
	or a			;5924   ; ninguno: sin acarreo
	ret			;5925
se_tocan:		; Dos rectangulos; apunta en cada uno por que lado le han dado
	dec h			;5926
	dec d			;5927
	ld a,(iy+005h)		;5928   ; la Y, del otro
	cp l			;592b
	jr c,se_tocan_2		;592c   ; mira en vertical
	cp h			;592e
	jr c,se_tocan_3		;592f
	ret			;5931
se_tocan_2:
	dec a			;5932
	add a,(iy+010h)		;5933   ; el alto, del otro
	cp l			;5936
	ccf			;5937
	jr c,se_tocan_3		;5938
	ret			;593a
se_tocan_3:
	ld a,(iy+007h)		;593b   ; la X, del otro
	cp e			;593e
	jr c,se_tocan_por_el_otro_lado		;593f   ; y en horizontal
	cp d			;5941
	ret nc			;5942
	set 2,(ix+002h)		;5943   ; le han dado por la izquierda...
	res 3,(ix+002h)		;5947   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
	res 2,(iy+002h)		;594b   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado, del otro
	set 3,(iy+002h)		;594f   ; y al otro, por la derecha
	ret			;5953
se_tocan_por_el_otro_lado:
	dec a			;5954
	add a,(iy+011h)		;5955   ; el ancho, del otro
	cp e			;5958
	ccf			;5959
	ret nc			;595a
	res 2,(ix+002h)		;595b   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
	set 3,(ix+002h)		;595f   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
	set 2,(iy+002h)		;5963   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado, del otro
	res 3,(iy+002h)		;5967   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado, del otro
	ret			;596b
sube_sprites_de_combate:		; Tiros, explosiones, premios y ladrillos, del banco 7 a la VRAM
	ld a,007h		;596c   ; el banco de los sprites
	call pon_banco		;596e
	ld hl,09c00h		;5971   ; las bombas
	ld de,0b200h		;5974
	ld bc,00100h		;5977
	call a_la_vram		;597a
	ld hl,09800h		;597d   ; las explosiones
	ld de,0b300h		;5980
	ld bc,00100h		;5983
	call a_la_vram		;5986
	ld hl,09d80h		;5989
	ld de,0b580h		;598c
	ld bc,00180h		;598f
	call a_la_vram		;5992
	ld hl,09f40h		;5995
	ld de,0b700h		;5998
	ld bc,00080h		;599b
	call a_la_vram		;599e
	ld hl,09940h		;59a1
	ld de,0b780h		;59a4
	ld bc,00080h		;59a7
	call a_la_vram		;59aa
	ld hl,09ac0h		;59ad
	ld de,0b400h		;59b0
	ld bc,00080h		;59b3
	call a_la_vram		;59b6
	ld hl,09b80h		;59b9
	ld de,0b480h		;59bc
	ld bc,00080h		;59bf
	call a_la_vram		;59c2
	ld hl,09b80h		;59c5
	ld de,0b500h		;59c8   ; los mismos, mirando al otro lado
	ld b,001h		;59cb
	call sube_espejo		;59cd
	ret			;59d0
sube_sprites_mios:		; El cuerpo y las piernas del jugador, y sus espejos
	ld a,007h		;59d1   ; el banco de los sprites
	call pon_banco		;59d3
	call donde_esta_el_robot		;59d6
	ld hl,(0e498h)		;59d9   ; el cuerpo con su arma
	ld de,0a000h		;59dc
	ld bc,00180h		;59df
	call a_la_vram		;59e2
	ld hl,(0e49ah)		;59e5   ; las piernas
	ld de,0a180h		;59e8
	ld bc,00180h		;59eb
	call a_la_vram		;59ee
	ld hl,(0e498h)		;59f1   ; y los dos, mirando a la izquierda
	ld de,0a300h		;59f4
	call sube_espejo_de_tres		;59f7
	ld hl,(0e49ah)		;59fa   ; el dibujo de las piernas
	ld de,0a480h		;59fd
	call sube_espejo_de_tres		;5a00
	ret			;5a03
sube_sprites_suyos:
	ld a,007h		;5a04   ; el banco de los sprites
	call pon_banco		;5a06
	call donde_esta_el_robot		;5a09
	ld hl,(0e498h)		;5a0c   ; el dibujo del cuerpo
	ld de,0a600h		;5a0f
	ld bc,00180h		;5a12
	call a_la_vram		;5a15
	ld hl,(0e49ah)		;5a18   ; el dibujo de las piernas
	ld de,0a780h		;5a1b
	ld bc,00180h		;5a1e
	call a_la_vram		;5a21
	ld hl,(0e498h)		;5a24   ; el dibujo del cuerpo
	ld de,0a900h		;5a27
	call sube_espejo_de_tres		;5a2a
	ld hl,(0e49ah)		;5a2d   ; el dibujo de las piernas
	ld de,0aa80h		;5a30
	call sube_espejo_de_tres		;5a33
	ret			;5a36
donde_esta_el_robot:		; HL, el cuerpo; las piernas, 0x9000 y 384 bytes por juego
	ld h,(ix+037h)		;5a37   ; el cuerpo, por 1.024...
	ld d,(ix+038h)		;5a3a   ; mas el arma, por 256
	ld l,000h		;5a3d
	ld e,l			;5a3f
	add hl,hl			;5a40
	add hl,hl			;5a41
	add hl,de			;5a42
	ld de,08000h		;5a43
	add hl,de			;5a46
	ld (0e498h),hl		;5a47   ; el dibujo del cuerpo
	ld h,(ix+036h)		;5a4a   ; las piernas
	ld l,000h		;5a4d
	ld e,l			;5a4f
	ld d,h			;5a50
	srl d		;5a51
	rr e		;5a53
	add hl,de			;5a55
	ld de,09000h		;5a56
	add hl,de			;5a59
	ld (0e49ah),hl		;5a5a   ; el dibujo de las piernas
	ret			;5a5d
sube_espejo_de_tres:
	ld b,003h		;5a5e
sube_espejo:		; Cada 128 bytes son un robot de 32 puntos de ancho: se cambian de lado las mitades y los bits
	push bc			;5a60   ; cuantos quedan
	push hl			;5a61
	push de			;5a62
	call espejo_mitades		;5a63   ; uno entero
	pop hl			;5a66
	ld bc,00080h		;5a67   ; 128 bytes por robot
	add hl,bc			;5a6a
	ex de,hl			;5a6b
	pop hl			;5a6c
	add hl,bc			;5a6d
	pop bc			;5a6e   ; y el siguiente
	djnz sube_espejo		;5a6f
	ret			;5a71
espejo_mitades:
	push hl			;5a72
	push de			;5a73
	ex de,hl			;5a74   ; la mitad izquierda...
	ld bc,00040h		;5a75   ; ...va a la derecha
	add hl,bc			;5a78
	ex de,hl			;5a79
	call espejo_dos_planos		;5a7a   ; los dos planos
	pop de			;5a7d
	pop hl			;5a7e
	ld bc,00040h		;5a7f   ; y la mitad derecha, a la izquierda
	add hl,bc			;5a82
	call espejo_dos_planos		;5a83
	ret			;5a86
espejo_dos_planos:
	call espejo_columnas		;5a87   ; un plano
	ld bc,00020h		;5a8a   ; y el otro, 32 bytes mas alla
	add hl,bc			;5a8d
	ex de,hl			;5a8e
	add hl,bc			;5a8f
	ex de,hl			;5a90
espejo_columnas:
	push hl			;5a91   ; los 16 bytes de la izquierda...
	push de			;5a92
	ex de,hl			;5a93
	ld bc,00010h		;5a94   ; ...a la derecha
	add hl,bc			;5a97
	ex de,hl			;5a98
	call espejo_columna		;5a99   ; del reves
	pop de			;5a9c
	pop hl			;5a9d
	push hl			;5a9e   ; y los de la derecha...
	push de			;5a9f
	ld bc,00010h		;5aa0
	add hl,bc			;5aa3
	call espejo_columna		;5aa4   ; ...a la izquierda
	pop de			;5aa7
	pop hl			;5aa8
	ret			;5aa9
espejo_columna:		; 16 bytes, cada uno del reves
	di			;5aaa
	push bc			;5aab
	ex de,hl			;5aac
	scf			;5aad
	call pon_direccion_vram		;5aae   ; para escribir en la VRAM
	ex de,hl			;5ab1
	ld b,010h		;5ab2   ; una columna de 16 puntos de alto
espejo_byte:
	push bc			;5ab4   ; cuantos quedan
	ld a,(hl)			;5ab5   ; un byte del dibujo
	ld b,000h		;5ab6
	add a,a			;5ab8   ; el bit que sale por arriba entra por abajo
	rr b		;5ab9
	add a,a			;5abb
	rr b		;5abc
	add a,a			;5abe
	rr b		;5abf
	add a,a			;5ac1
	rr b		;5ac2
	add a,a			;5ac4
	rr b		;5ac5
	add a,a			;5ac7
	rr b		;5ac8
	add a,a			;5aca
	rr b		;5acb
	add a,a			;5acd
	rr b		;5ace
	out (c),b		;5ad0   ; el byte del reves, a la VRAM
	pop bc			;5ad2
	inc hl			;5ad3   ; el siguiente
	djnz espejo_byte		;5ad4
	pop bc			;5ad6
	ei			;5ad7   ; ya se puede
	ret			;5ad8
un_enemigo_menos:
	ld a,(0e448h)		;5ad9   ; 0xFF, un jugador; 0, dos
	or a			;5adc
	ret z			;5add
	ld hl,0e4c4h		;5ade   ; los robots que quedan
	dec (hl)			;5ae1
pone_los_que_quedan:
	ld hl,01814h		;5ae2
	call pon_sitio_de_letra		;5ae5
	ld a,(0e4c4h)		;5ae8   ; los robots que quedan
	jp pone_numero		;5aeb
pone_nivel_en_numero:		; La experiencia, sin sus tres bits de arriba
	ld h,00ch		;5aee
	bit 1,(ix+000h)		;5af0   ; el del jugador, a la izquierda
	jr z,pone_nivel_en_numero_2		;5af4
	ld h,01ch		;5af6
pone_nivel_en_numero_2:
	ld l,014h		;5af8
	call pon_sitio_de_letra		;5afa
	ld a,(ix+032h)		;5afd   ; la experiencia
	and 01fh		;5b00   ; de 0 a 31: lo que falta para subir de nivel
pone_numero:		; Dos cifras, con un espacio si sobra la primera
	cp 00ah		;5b02
	jr c,pone_numero_3		;5b04
	ld b,0ffh		;5b06
pone_numero_2:
	inc b			;5b08   ; una decena mas
	sub 00ah		;5b09
	jr nc,pone_numero_2		;5b0b
	add a,00ah		;5b0d   ; las unidades
	push af			;5b0f   ; para luego
	ld a,b			;5b10
	add a,030h		;5b11   ; las decenas, en letra
	jr pone_numero_4		;5b13
pone_numero_3:
	push af			;5b15
	ld a,020h		;5b16
pone_numero_4:
	call escribe_letra		;5b18
	pop af			;5b1b
	add a,030h		;5b1c
	jp escribe_letra		;5b1e
sale_el_siguiente:
	ld ix,(0e488h)		;5b21   ; el enemigo que toca, en la lista
	ld de,00004h		;5b25   ; cuatro bytes por enemigo
	add ix,de		;5b28   ; al siguiente de la lista
	ld (0e488h),ix		;5b2a   ; el enemigo que toca, en la lista
	ld a,(ix+000h)		;5b2e   ; la clase de enemigo
	cp 004h		;5b31   ; 4: la bola con cuatro torretas
	jr z,sale_la_bola		;5b33
	cp 005h		;5b35   ; 5: el gusano
	jr z,sale_el_gusano		;5b37
	cp 006h		;5b39   ; 6: el ultimo jefe
	jr z,sale_el_jefe		;5b3b
	ld a,(ix+001h)		;5b3d   ; los demas son robots: su montaje
	ld (0e3b3h),a		;5b40   ; el montaje del robot 2
	ld a,(ix+002h)		;5b43   ; y su experiencia
	ld (0e3b2h),a		;5b46   ; la experiencia del robot 2
	ld a,005h		;5b49   ; el banco de las paletas y las letras
	call pon_banco		;5b4b
	ld l,(ix+003h)		;5b4e   ; el numero de sus colores
	ld h,000h		;5b51
	sla l		;5b53   ; sus dos colores
	sla l		;5b55
	ld de,0bca0h		;5b57
	add hl,de			;5b5a
	ld e,(hl)			;5b5b
	inc hl			;5b5c
	ld d,(hl)			;5b5d
	inc hl			;5b5e
	ld c,(hl)			;5b5f
	inc hl			;5b60
	ld b,(hl)			;5b61
	ld (0e368h),de		;5b62   ; sus colores del contrario
	ld (0e36ah),bc		;5b66   ; los otros dos
	ld hl,0e360h		;5b6a   ; la paleta buena
	call pon_paleta		;5b6d   ; cambia los colores en el momento
	ld a,007h		;5b70   ; tipo 7
	ld (0e0c0h),a		;5b72   ; el tipo del contrario
	jr salio		;5b75
sale_la_bola:
	ld a,01ah		;5b77
	jr sale_algo		;5b79
sale_el_gusano:
	ld a,019h		;5b7b
	jr sale_algo		;5b7d
sale_el_jefe:
	ld a,013h		;5b7f
sale_algo:
	ld (0e0c0h),a		;5b81   ; el tipo del contrario
salio:
	ld hl,0e495h		;5b84   ; como ha acabado el combate
	ld (hl),000h		;5b87
	cp 007h		;5b89
	ret nz			;5b8b
	ld a,(0e4c4h)		;5b8c   ; los robots que quedan
	or a			;5b8f
	jp z,fin_del_combate		;5b90
	ld hl,0e494h		;5b93   ; con otro robot delante vuelven a caer bombas
	ld (hl),000h		;5b96
	ret			;5b98

; ----------------------------------------------------------------------
; DATOS letreros_del_marcador: Fila, columna, color y letras
;   0x5b99..0x5bf0  (87 bytes)
DATA_letreros_del_marcador:
	defb 014h,001h,002h,050h,04ch,041h,059h,045h,052h,020h,031h,0ffh,0ffh,014h,011h,005h	; 5b99  ...PLAYER 1.....
	defb 050h,04ch,041h,059h,045h,052h,020h,032h,0ffh,0ffh,014h,011h,005h,045h,04eh,045h	; 5ba9  PLAYER 2.....ENE
	defb 04dh,059h,0ffh,0ffh,015h,001h,007h,04ch,049h,046h,045h,0ffh,016h,001h,007h,046h	; 5bb9  MY.....LIFE....F
	defb 055h,045h,04ch,0ffh,017h,001h,007h,04ch,045h,056h,045h,04ch,0ffh,015h,011h,007h	; 5bc9  UEL....LEVEL....
	defb 04ch,049h,046h,045h,0ffh,016h,011h,007h,046h,055h,045h,04ch,0ffh,017h,011h,007h	; 5bd9  LIFE....FUEL....
	defb 04ch,045h,056h,045h,04ch,0ffh,0ffh	; 5be9

; ======================================================================
; CODIGO 0x5bf0..0x6243  (1619 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los robots. El jugador es la ficha 0 (0xE000) y el contrario la 6 (0xE0C0); los dos ocupan dos fichas seguidas
; ----------------------------------------------------------------------
robot_jugador:		; Tipo 0x24
	ld a,(0e518h)		;5bf0   ; el mando 1
	ld b,(ix+022h)		;5bf3   ; lo que se pulsaba en el cuadro de antes
	ld (ix+023h),b		;5bf6   ; lo que se pulsaba
	ld (ix+022h),a		;5bf9   ; lo que se pulsa
	call golpes		;5bfc   ; lo que le hayan hecho desde entonces
	call orugas_jugador		;5bff   ; agacharse, si va sobre orugas
	call dispara_jugador		;5c02   ; disparar
	call parpadea_jugador		;5c05   ; parpadea si le acaban de dar
	call anda		;5c08   ; los lados
	call salta_y_cae		;5c0b   ; el salto y el peso
	call avanza		;5c0e
	call c,robot_en_los_bordes		;5c11   ; los bordes
	call da_al_contrario		;5c14
	call c,robots_se_tocan		;5c17   ; los robots se empujan al tocarse
	call figura_jugador		;5c1a
	ret			;5c1d
robot_segundo:		; Tipo 0x26, el del mando 2
	ld a,(0e51ah)		;5c1e   ; el mando 2
	jp robot_segundo_sigue		;5c21
robot_maquina:		; Tipo 0x27: decide ella lo que se pulsa
	call piensa		;5c24
	bit 7,(ix+001h)		;5c27   ; recien salido, mientras parpadea en rojo, ni se mueve ni dispara
	jr z,robot_segundo_sigue		;5c2b
	call parpadea_contrario		;5c2d
	ld a,(ix+01eh)		;5c30   ; cuadros que le quedan parpadeando
	xor a			;5c33
	bit 3,(ix+001h)		;5c34   ; los avisos
	jr nz,robot_segundo_sigue		;5c38
	res 7,(ix+001h)		;5c3a   ; los avisos
robot_segundo_sigue:
	ld b,(ix+022h)		;5c3e   ; lo que se pulsa
	ld (ix+023h),b		;5c41   ; lo que se pulsaba
	ld (ix+022h),a		;5c44   ; lo que se pulsa
	call golpes		;5c47
	call orugas_contrario		;5c4a
	call dispara_contrario		;5c4d
	call disparo_grande		;5c50   ; el disparo grande, si es de los que lo tienen
	call parpadea_contrario		;5c53
	call carga_el_disparo		;5c56   ; quieto mientras lo prepara
	call anda		;5c59
	call salta_y_cae		;5c5c
	call avanza		;5c5f
	call c,robot_en_los_bordes		;5c62
	call figura_contrario		;5c65
	ret			;5c68
orugas_jugador:		; Las orugas no saltan: abajo, el robot se encoge y ocupa la mitad
	bit 0,(ix+000h)		;5c69   ; solo el tipo 0x24
	ret nz			;5c6d
	ld a,(ix+036h)		;5c6e   ; las piernas
	cp 002h		;5c71   ; 2, BELT
	ret nz			;5c73
	bit 1,(ix+022h)		;5c74   ; lo que se pulsa
	jr z,orugas_jugador_arriba		;5c78
	res 4,(ix+022h)		;5c7a   ; encogido no dispara
	ld a,(ix+010h)		;5c7e   ; el alto
	cp 010h		;5c81   ; ya esta encogido
	ret z			;5c83
	ld a,(0e0a0h)		;5c84   ; el cuarto tiro del jugador, o su mitad
	cp 03eh		;5c87   ; 0x3E: la otra mitad todavia baja
	ret z			;5c89
	ld a,(ix+005h)		;5c8a   ; la Y
	add a,010h		;5c8d   ; medio robot mas abajo
	ld (ix+005h),a		;5c8f   ; la Y
	ld (ix+010h),010h		;5c92   ; 16 puntos de alto
	ld (ix+012h),003h		;5c96   ; solo se ven sus dos sprites de arriba...
	ld (ix+016h),010h		;5c9a   ; ...que ahora ensenian las orugas
	ld (ix+017h),018h		;5c9e   ; el de arriba a la derecha
	ld hl,0e000h		;5ca2   ; el tipo del robot del jugador
	ld de,0e0a0h		;5ca5   ; el cuarto tiro del jugador, o su mitad
	ld bc,00020h		;5ca8
	ldir		;5cab   ; una copia suya, para la mitad que se esconde
	ld iy,0e0a0h		;5cad   ; el cuarto tiro del jugador, o su mitad
	ld (iy+010h),000h		;5cb1   ; sin alto ni ancho: nadie la toca
	ld (iy+011h),000h		;5cb5   ; el ancho
	ld (iy+012h),003h		;5cb9   ; cuales de sus cuatro sprites se ven
	ld (iy+016h),000h		;5cbd   ; el dibujo de arriba a la izquierda
	ld (iy+017h),008h		;5cc1   ; el de arriba a la derecha
	ld (iy+01ch),0f0h		;5cc5   ; empieza 16 puntos por encima
	ld (iy+01dh),001h		;5cc9   ; y baja uno por cuadro
	ld (iy+01eh),000h		;5ccd   ; cuadros que le quedan parpadeando
	ld (iy+000h),03eh		;5cd1   ; tipo 0x3E
	ret			;5cd5
orugas_jugador_arriba:
	ld a,(0e0a0h)		;5cd6   ; el cuarto tiro del jugador, o su mitad
	cp 03eh		;5cd9
	ret z			;5cdb
	ld a,(ix+012h)		;5cdc   ; cuales de sus cuatro sprites se ven
	cp 00ch		;5cdf
	jr z,orugas_jugador_entero		;5ce1
	ld a,(ix+010h)		;5ce3   ; el alto
	cp 020h		;5ce6
	ret z			;5ce8
	ld a,(ix+005h)		;5ce9   ; la Y
	sub 010h		;5cec   ; se estira
	ld (ix+005h),a		;5cee   ; la Y
	ld (ix+010h),020h		;5cf1   ; el alto
	ld (ix+012h),00ch		;5cf5   ; cuales de sus cuatro sprites se ven
	ld (ix+016h),000h		;5cf9   ; el dibujo de arriba a la izquierda
	ld (ix+017h),008h		;5cfd   ; el de arriba a la derecha
	ld hl,0e000h		;5d01   ; el tipo del robot del jugador
	ld de,0e0a0h		;5d04   ; el cuarto tiro del jugador, o su mitad
	ld bc,00020h		;5d07
	ldir		;5d0a
	ld iy,0e0a0h		;5d0c   ; el cuarto tiro del jugador, o su mitad
	ld (iy+010h),000h		;5d10   ; el alto
	ld (iy+011h),000h		;5d14   ; el ancho
	ld (iy+012h),003h		;5d18   ; cuales de sus cuatro sprites se ven
	ld (iy+016h),000h		;5d1c   ; el dibujo de arriba a la izquierda
	ld (iy+017h),008h		;5d20   ; el de arriba a la derecha
	ld (iy+01ch),010h		;5d24   ; de 16 puntos por debajo...
	ld (iy+01dh),0ffh		;5d28   ; ...a su sitio
	ld (iy+01eh),000h		;5d2c   ; cuadros que le quedan parpadeando
	ld (iy+000h),03eh		;5d30   ; el tipo; bit 5, ya preparado
	ret			;5d34
orugas_jugador_entero:
	ld (ix+012h),00fh		;5d35   ; cuales de sus cuatro sprites se ven
	ret			;5d39
mitad_del_jugador:		; Tipo 0x3E: la mitad del robot que baja o sube
	ld a,(0e005h)		;5d3a   ; la Y del jugador
	add a,(ix+01ch)		;5d3d   ; una cuenta suya
	ld (ix+005h),a		;5d40   ; la Y
	ld a,(0e007h)		;5d43   ; la X del jugador
	ld (ix+007h),a		;5d46   ; la X
	ld a,(ix+01ch)		;5d49   ; va pegada a el, a una distancia que cambia
	add a,(ix+01dh)		;5d4c   ; otra cuenta suya
	ld (ix+01ch),a		;5d4f   ; una cuenta suya
	cp (ix+01eh)		;5d52   ; cuadros que le quedan parpadeando
	jp z,borra_ficha		;5d55   ; ha llegado
	ret			;5d58
orugas_contrario:		; Lo mismo, con el segundo robot
	bit 0,(ix+000h)		;5d59   ; el tipo; bit 5, ya preparado
	ret nz			;5d5d
	ld a,(ix+036h)		;5d5e   ; las piernas
	cp 002h		;5d61
	ret nz			;5d63
	bit 1,(ix+022h)		;5d64   ; lo que se pulsa
	jr z,orugas_contrario_arriba		;5d68
	res 4,(ix+022h)		;5d6a   ; lo que se pulsa
	ld a,(ix+010h)		;5d6e   ; el alto
	cp 010h		;5d71
	ret z			;5d73
	ld a,(0e160h)		;5d74   ; el cuarto tiro del contrario, o su mitad
	cp 03fh		;5d77
	ret z			;5d79
	ld a,(ix+005h)		;5d7a   ; la Y
	add a,010h		;5d7d
	ld (ix+005h),a		;5d7f   ; la Y
	ld (ix+010h),010h		;5d82   ; 16 puntos de alto
	ld (ix+012h),003h		;5d86   ; cuales de sus cuatro sprites se ven
	ld (ix+016h),030h		;5d8a   ; las orugas, en su sitio de la VRAM
	ld (ix+017h),038h		;5d8e   ; el de arriba a la derecha
	ld hl,0e0c0h		;5d92   ; el tipo del contrario
	ld de,0e160h		;5d95   ; el cuarto tiro del contrario, o su mitad
	ld bc,00020h		;5d98
	ldir		;5d9b
	ld iy,0e160h		;5d9d   ; el cuarto tiro del contrario, o su mitad
	ld (iy+010h),000h		;5da1   ; tampoco se puede tocar
	ld (iy+011h),000h		;5da5   ; el ancho
	ld (iy+012h),003h		;5da9   ; cuales de sus cuatro sprites se ven
	ld (iy+016h),020h		;5dad   ; los dibujos del segundo robot
	ld (iy+017h),028h		;5db1   ; el de arriba a la derecha
	ld (iy+01ch),0f0h		;5db5   ; una cuenta suya
	ld (iy+01dh),001h		;5db9   ; otra cuenta suya
	ld (iy+01eh),000h		;5dbd   ; cuadros que le quedan parpadeando
	ld (iy+000h),03fh		;5dc1   ; el tipo; bit 5, ya preparado
	ret			;5dc5
orugas_contrario_arriba:
	ld a,(0e160h)		;5dc6   ; el cuarto tiro del contrario, o su mitad
	cp 03fh		;5dc9
	ret z			;5dcb
	ld a,(ix+012h)		;5dcc   ; cuales de sus cuatro sprites se ven
	cp 00ch		;5dcf
	jr z,orugas_contrario_entero		;5dd1
	ld a,(ix+010h)		;5dd3   ; el alto
	cp 020h		;5dd6
	ret z			;5dd8
	ld a,(ix+005h)		;5dd9   ; la Y
	sub 010h		;5ddc
	ld (ix+005h),a		;5dde   ; la Y
	ld (ix+010h),020h		;5de1   ; el alto
	ld (ix+012h),00ch		;5de5   ; cuales de sus cuatro sprites se ven
	ld (ix+016h),020h		;5de9   ; el dibujo de arriba a la izquierda
	ld (ix+017h),028h		;5ded   ; el de arriba a la derecha
	ld hl,0e0c0h		;5df1   ; el tipo del contrario
	ld de,0e160h		;5df4   ; el cuarto tiro del contrario, o su mitad
	ld bc,00020h		;5df7
	ldir		;5dfa
	ld iy,0e160h		;5dfc   ; el cuarto tiro del contrario, o su mitad
	ld (iy+010h),000h		;5e00   ; el alto
	ld (iy+011h),000h		;5e04   ; el ancho
	ld (iy+012h),003h		;5e08   ; cuales de sus cuatro sprites se ven
	ld (iy+016h),020h		;5e0c   ; el dibujo de arriba a la izquierda
	ld (iy+017h),028h		;5e10   ; el de arriba a la derecha
	ld (iy+01ch),010h		;5e14   ; una cuenta suya
	ld (iy+01dh),0ffh		;5e18   ; otra cuenta suya
	ld (iy+01eh),000h		;5e1c   ; cuadros que le quedan parpadeando
	ld (iy+000h),03fh		;5e20   ; el tipo; bit 5, ya preparado
	ret			;5e24
orugas_contrario_entero:
	ld (ix+012h),00fh		;5e25   ; cuales de sus cuatro sprites se ven
	ret			;5e29
mitad_del_contrario:		; Tipo 0x3F
	ld a,(0e0c5h)		;5e2a   ; la Y del contrario
	add a,(ix+01ch)		;5e2d   ; una cuenta suya
	ld (ix+005h),a		;5e30   ; la Y
	ld a,(0e0c7h)		;5e33   ; la X del contrario
	ld (ix+007h),a		;5e36   ; la X
	ld a,(ix+01ch)		;5e39   ; una cuenta suya
	add a,(ix+01dh)		;5e3c   ; otra cuenta suya
	ld (ix+01ch),a		;5e3f   ; una cuenta suya
	cp (ix+01eh)		;5e42   ; cuadros que le quedan parpadeando
	jp z,borra_ficha		;5e45   ; ha llegado
	ret			;5e48
golpes:		; Que le ha dado y cuanto le quita
	bit 2,(ix+001h)		;5e49   ; nadie le ha dado
	ret z			;5e4d
	res 2,(ix+001h)		;5e4e   ; ya esta mirado
	ld a,(ix+026h)		;5e52   ; el tipo de lo que le ha dado
	ld (ix+026h),000h		;5e55   ; que le ha dado
	cp 03ch		;5e59   ; un ladrillo: solo lo lleva encima
	ret z			;5e5b
	cp 032h		;5e5c   ; un premio
	jp z,coge_premio		;5e5e
	cp 028h		;5e61   ; otro robot: empuja y no quita vida
	jp c,rebota		;5e63
	cp 039h		;5e66   ; el gusano hace las dos cosas
	call z,rebota		;5e68
	bit 3,(ix+001h)		;5e6b   ; mientras parpadea no le quitan nada
	ret nz			;5e6f
	ld (ix+01eh),020h		;5e70   ; 33 cuadros a salvo
	set 3,(ix+001h)		;5e74   ; los avisos
	ld a,(ix+030h)		;5e78   ; la vida
	or a			;5e7b   ; sin vida: este golpe era el ultimo
	jr z,robot_cae		;5e7c
	ld b,(ix+027h)		;5e7e   ; cuanto le quita
	ld c,a			;5e81
	ld a,(ix+039h)		;5e82   ; la opcion
	cp 003h		;5e85   ; 3, SHIELD
	jr nz,golpe_resta		;5e87
	srl b		;5e89   ; la mitad del golpe
golpe_resta:
	ld a,c			;5e8b
	sub b			;5e8c   ; puede dejarla a cero, y todavia aguanta uno mas
	ld (ix+030h),a		;5e8d   ; la vida
	ld (ix+027h),000h		;5e90   ; ya esta cobrado
	ret nc			;5e94
	ld (ix+030h),000h		;5e95   ; la vida
	ret			;5e99
robot_cae:
	ld a,(ix+000h)		;5e9a   ; el tipo; bit 5, ya preparado
	cp 027h		;5e9d   ; si es el de la maquina se borran sus barras
	jr nz,robot_cae_sigue		;5e9f
	ld (ix+031h),000h		;5ea1   ; el combustible
	ld (ix+032h),000h		;5ea5   ; la experiencia
	call pone_nivel_en_numero		;5ea9
robot_cae_sigue:
	ld (ix+000h),003h		;5eac   ; tipo 3: la fila de explosiones
	push ix		;5eb0
	pop hl			;5eb2
	ld de,00040h		;5eb3   ; sus cuatro tiros, detras de su segunda ficha
	add hl,de			;5eb6
	ld e,l			;5eb7
	ld d,h			;5eb8
	inc de			;5eb9
	ld bc,0007fh		;5eba
	ld (hl),000h		;5ebd   ; y borra 128 bytes
	ldir		;5ebf
	pop hl			;5ec1
	ret			;5ec2
robots_se_tocan:
	set 2,(iy+001h)		;5ec3   ; los avisos, del otro
	ld a,(ix+000h)		;5ec7   ; el tipo; bit 5, ya preparado
	ld (iy+026h),a		;5eca   ; el otro sabra que ha sido un robot
	ld a,00eh		;5ecd   ; sonido 0x0E: disparo o golpe
	call toca		;5ecf
rebota:		; Medio salto hacia el lado contrario
	ld hl,0fe00h		;5ed2
	bit 7,(ix+009h)		;5ed5   ; si caia, sale hacia arriba, y si subia, hacia abajo
	jr z,rebota_vertical		;5ed9
	ld hl,00200h		;5edb   ; dos puntos por cuadro
rebota_vertical:
	ld (ix+008h),l		;5ede   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;5ee1   ; la velocidad en Y
	set 0,(ix+001h)		;5ee4   ; los avisos
	set 6,(ix+001h)		;5ee8   ; los avisos
	bit 2,(ix+002h)		;5eec   ; por que lado le han dado
	jp z,rebota_derecha		;5ef0
	jp rebota_izquierda		;5ef3
rebota_derecha:
	ld l,(ix+00eh)		;5ef6   ; la velocidad de andar, la fraccion
	ld h,(ix+00fh)		;5ef9   ; la velocidad de andar de este robot
	ld a,(ix+039h)		;5efc   ; la opcion
	cp 001h		;5eff   ; 1, ZENOQ.
	jr z,rebota_derecha_pon		;5f01
	add hl,hl			;5f03   ; sin ella sale el doble de deprisa
rebota_derecha_pon:
	ld (ix+00ah),l		;5f04   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;5f07   ; la velocidad en X
	ret			;5f0a
rebota_izquierda:
	ld e,(ix+00eh)		;5f0b   ; la velocidad de andar, la fraccion
	ld d,(ix+00fh)		;5f0e   ; la velocidad de andar
	ld hl,00000h		;5f11
	or a			;5f14
	sbc hl,de		;5f15
	ld a,(ix+039h)		;5f17   ; la opcion
	cp 001h		;5f1a
	jr z,rebota_izquierda_pon		;5f1c
	add hl,hl			;5f1e
rebota_izquierda_pon:
	ld (ix+00ah),l		;5f1f   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;5f22   ; la velocidad en X
	ret			;5f25
coge_premio:		; Un premio: 16 de vida, 16 de combustible y un punto de experiencia
	ld a,(ix+030h)		;5f26   ; la vida
	add a,010h		;5f29
	jr c,premio_tope_de_vida		;5f2b
	cp (ix+033h)		;5f2d   ; sin pasar del tope
	jr c,premio_combustible		;5f30
premio_tope_de_vida:
	ld a,(ix+033h)		;5f32   ; los topes de vida y combustible
premio_combustible:
	ld (ix+030h),a		;5f35   ; la vida
	ld a,(ix+031h)		;5f38   ; el combustible
	add a,010h		;5f3b
	jr c,premio_tope_de_combustible		;5f3d
	cp (ix+033h)		;5f3f   ; los topes de vida y combustible
	jr c,premio_experiencia		;5f42
premio_tope_de_combustible:
	ld a,(ix+033h)		;5f44   ; los topes de vida y combustible
premio_experiencia:
	ld (ix+031h),a		;5f47   ; el combustible
	ld a,(ix+032h)		;5f4a   ; la experiencia
	add a,001h		;5f4d
	jr nc,premio_nivel		;5f4f   ; no ha pasado de 255
	ld a,(0e449h)		;5f51   ; las vidas
	inc a			;5f54   ; si pasa, una vida mas
	cp 00ah		;5f55   ; nueve como mucho
	jr nc,premio_experiencia_2		;5f57
	ld (0e449h),a		;5f59   ; las vidas
premio_experiencia_2:
	ld a,0e0h		;5f5c   ; y vuelve al principio del ultimo nivel
premio_nivel:
	ld (ix+032h),a		;5f5e   ; la experiencia
	cp 001h		;5f61   ; el primer punto suena igual que un nivel nuevo
	call z,suena_nivel		;5f63
	and 01fh		;5f66   ; cada 32 puntos, un nivel
	call z,suena_nivel		;5f68
	jp saca_numeros		;5f6b   ; vuelve a sacar la fuerza y los topes
suena_nivel:
	bit 0,(ix+000h)		;5f6e   ; el tipo; bit 5, ya preparado
	ret nz			;5f72
	push af			;5f73
	ld a,00fh		;5f74   ; sonido 0x0F: nivel nuevo
	call toca		;5f76
	pop af			;5f79
	ret			;5f7a
parpadea_jugador:		; Dos y uno: blanco y azul
	ld hl,00201h		;5f7b
	jp parpadea		;5f7e
parpadea_contrario:
	ld hl,00401h		;5f81
	ld a,(0e44fh)		;5f84   ; si es el ultimo combate
	or a			;5f87
	jp z,parpadea		;5f88
	ld a,(ix+03ah)		;5f8b   ; en el ultimo combate, otros colores
	cp 002h		;5f8e
	jr z,parpadea		;5f90
	cp 003h		;5f92
	jr z,parpadea		;5f94
	ld hl,00601h		;5f96
parpadea:
	bit 3,(ix+001h)		;5f99   ; los avisos
	ret z			;5f9d   ; solo si le acaban de dar
	ld (ix+01ah),l		;5f9e   ; el color del primer plano
	ld (ix+01bh),h		;5fa1   ; el color del segundo plano
	bit 1,(ix+01eh)		;5fa4   ; dos cuadros de cada color
	jr z,parpadea_cuenta		;5fa8
	ld (ix+01ah),006h		;5faa   ; rojo
	ld (ix+01bh),006h		;5fae   ; el color del segundo plano
parpadea_cuenta:
	dec (ix+01eh)		;5fb2   ; cuadros que le quedan parpadeando
	ret p			;5fb5
	res 3,(ix+001h)		;5fb6   ; los avisos
	ret			;5fba
carga_el_disparo:		; Mientras prepara el disparo grande cambia de color y no se mueve
	ld hl,00401h		;5fbb
	bit 4,(ix+001h)		;5fbe   ; los avisos
	ret z			;5fc2   ; no lo esta preparando
	ld (ix+01ah),l		;5fc3   ; el color del primer plano
	ld (ix+01bh),h		;5fc6   ; el color del segundo plano
	bit 1,(ix+01dh)		;5fc9   ; otra cuenta suya
	jr z,carga_el_disparo_2		;5fcd
	ld (ix+01ah),007h		;5fcf   ; el color del primer plano
	ld (ix+01bh),007h		;5fd3   ; el color del segundo plano
carga_el_disparo_2:
	ld (ix+022h),000h		;5fd7   ; como si no se pulsara nada
	dec (ix+01dh)		;5fdb   ; otra cuenta suya
	ret p			;5fde
	res 4,(ix+001h)		;5fdf   ; los avisos
	ret			;5fe3
salta_y_cae:
	bit 0,(ix+001h)		;5fe4   ; esta en el aire
	jr nz,pesa		;5fe8
	set 0,(ix+001h)		;5fea   ; los avisos
	ld a,(ix+036h)		;5fee   ; en el suelo
	cp 002h		;5ff1   ; 2, BELT: no salta
	jr z,quieto_en_el_suelo		;5ff3
	bit 0,(ix+022h)		;5ff5   ; arriba
	jr z,quieto_en_el_suelo		;5ff9
	ld a,(ix+031h)		;5ffb   ; el combustible
	sub 001h		;5ffe   ; cada salto gasta uno de combustible
	ld (ix+031h),a		;6000   ; el combustible
	jr c,salto_sin_combustible		;6003   ; sin combustible no hay salto
	ld l,(ix+028h)		;6005   ; la velocidad de salto de este robot
	ld h,(ix+029h)		;6008   ; la velocidad del salto
	ld (ix+008h),l		;600b   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;600e   ; la velocidad en Y
	ld a,011h		;6011   ; el sonido del salto
	call toca		;6013
	jr pesa		;6016
salto_sin_combustible:
	ld (ix+031h),000h		;6018   ; el combustible
quieto_en_el_suelo:
	ld (ix+008h),000h		;601c   ; la velocidad en Y, la fraccion
	ld (ix+009h),000h		;6020   ; la velocidad en Y
pesa:		; Cuanto acelera hacia abajo en cada cuadro
	ld e,(ix+008h)		;6024   ; la velocidad en Y, la fraccion
	ld d,(ix+009h)		;6027   ; la velocidad en Y
	ld hl,00040h		;602a   ; un cuarto de punto, con dos o cuatro piernas
	ld a,(ix+036h)		;602d   ; las piernas
	cp 002h		;6030
	jr c,pesa_2		;6032
	ld hl,00100h		;6034   ; un punto, con orugas
	cp 003h		;6037
	jr c,pesa_2		;6039
	ld hl,00010h		;603b   ; y 16 veces menos, HOVER: planea
pesa_2:
	bit 0,(ix+022h)		;603e   ; lo que se pulsa
	jr z,pesa_3		;6042
	srl h		;6044   ; con arriba pulsado, la mitad: el salto llega mas alto
	rr l		;6046
pesa_3:
	bit 1,(ix+022h)		;6048   ; lo que se pulsa
	jr z,pesa_4		;604c
	add hl,hl			;604e   ; con abajo, el doble
pesa_4:
	add hl,de			;604f
	ld (ix+008h),l		;6050   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;6053   ; la velocidad en Y
	ret			;6056
anda:
	bit 0,(ix+001h)		;6057   ; en el aire no se frena, pero solo se gira una vez
	jr z,anda_2		;605b
	bit 6,(ix+001h)		;605d   ; los avisos
	ret nz			;6061
anda_2:
	ld hl,anda_y_suma		;6062   ; la vuelta: la rutina que suma el empuje del ladrillo
	push hl			;6065
	ld l,(ix+00ah)		;6066   ; la velocidad en X, la fraccion
	ld h,(ix+00bh)		;6069   ; la velocidad en X
	ld a,(ix+022h)		;606c   ; lo que se pulsa
	ld b,a			;606f
	rrca			;6070   ; izquierda o derecha, y no las dos
	xor b			;6071
	bit 2,a		;6072
	jp z,anda_nada		;6074
	bit 2,b		;6077
	jp z,anda_derecha		;6079
	jp anda_izquierda		;607c
anda_y_suma:		; Lo que se mueve el ladrillo en el que esta subido
	ld e,(ix+02ah)		;607f   ; lo que se mueve el ladrillo, la fraccion
	ld d,(ix+02bh)		;6082   ; lo que se mueve el ladrillo
	add hl,de			;6085
	ld (ix+00ah),l		;6086   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;6089   ; la velocidad en X
	ld (ix+02ah),000h		;608c   ; lo que se mueve el ladrillo, la fraccion
	ld (ix+02bh),000h		;6090   ; lo que se mueve el ladrillo
	ret			;6094
anda_nada:
	ld hl,00000h		;6095
	ret			;6098
anda_izquierda:
	set 6,(ix+001h)		;6099   ; los avisos
	res 1,(ix+001h)		;609d   ; mira a la izquierda
	ld e,(ix+00eh)		;60a1   ; la velocidad de andar, la fraccion
	ld d,(ix+00fh)		;60a4   ; la velocidad de andar
	ld hl,00000h		;60a7
	or a			;60aa
	sbc hl,de		;60ab   ; la velocidad, cambiada de signo
	ret			;60ad
anda_derecha:
	set 6,(ix+001h)		;60ae   ; los avisos
	set 1,(ix+001h)		;60b2   ; los avisos
	ld l,(ix+00eh)		;60b6   ; la velocidad de andar, la fraccion
	ld h,(ix+00fh)		;60b9   ; la velocidad de andar
	ret			;60bc
dispara_jugador:
	bit 4,(ix+022h)		;60bd   ; el boton A
	ret z			;60c1
	bit 4,(ix+023h)		;60c2   ; y que no viniera pulsado: hay que soltarlo para cada tiro
	ret nz			;60c6
	call hueco_para_tiro_mio		;60c7   ; un hueco para el tiro
	ret c			;60ca
	ld a,(ix+038h)		;60cb   ; tipo 8 a 11, segun el arma
	add a,008h		;60ce
	ld (iy+000h),a		;60d0   ; el tipo; bit 5, ya preparado, del otro
	jp sale_el_tiro		;60d3
dispara_contrario:
	ld hl,(0e488h)		;60d6   ; el enemigo que toca, en la lista
	ld a,(hl)			;60d9
	cp 002h		;60da   ; los de la clase 2 solo usan el disparo grande
	ret z			;60dc
	bit 4,(ix+022h)		;60dd   ; lo que se pulsa
	ret z			;60e1
	bit 4,(ix+023h)		;60e2   ; lo que se pulsaba
	ret nz			;60e6
	call hueco_para_tiro_suyo		;60e7
	ret c			;60ea
	ld a,(ix+038h)		;60eb   ; tipo 12 a 15
	add a,00ch		;60ee
	ld (iy+000h),a		;60f0   ; el tipo; bit 5, ya preparado, del otro
sale_el_tiro:
	ld a,(ix+005h)		;60f3   ; desde donde esta el robot
	ld (iy+005h),a		;60f6   ; la Y, del otro
	ld a,(ix+007h)		;60f9   ; la X
	add a,008h		;60fc
	ld (iy+007h),a		;60fe   ; la X, del otro
	ld a,(ix+022h)		;6101   ; lo que se pulsa
	add a,a			;6104   ; lo que se pulsa, arriba: 0x10 y 0x20, arriba y abajo
	add a,a			;6105
	add a,a			;6106
	add a,a			;6107
	or (ix+001h)		;6108   ; y hacia donde mira
	ld (iy+001h),a		;610b   ; los avisos, del otro
	ld a,(ix+032h)		;610e   ; la experiencia
	srl a		;6111   ; la experiencia entre 64: de 0 a 3 mas de fuerza
	srl a		;6113
	srl a		;6115
	srl a		;6117
	srl a		;6119
	srl a		;611b
	ld (iy+01fh),a		;611d   ; cuanto quita, del otro
	ret			;6120
hueco_para_tiro_mio:
	ld hl,0e040h		;6121   ; los cuatro tiros del jugador
	jp hueco_para_tiro		;6124
hueco_para_tiro_suyo:
	ld hl,0e100h		;6127   ; los cuatro tiros del contrario
hueco_para_tiro:		; Cuantos tiros puede tener a la vez; acarreo si estan todos
	ld de,00020h		;612a
	ld a,(ix+031h)		;612d   ; el combustible
	sub 001h		;6130   ; cada disparo gasta uno, aunque no salga
	ld (ix+031h),a		;6132   ; el combustible
	jr nc,hueco_para_tiro_2		;6135
	xor a			;6137   ; sin combustible, como en el nivel mas bajo
	ld (ix+031h),a		;6138   ; el combustible
	jr hueco_cuantos		;613b
hueco_para_tiro_2:
	ld a,(ix+032h)		;613d   ; la experiencia
hueco_cuantos:
	rlca			;6140
	rlca			;6141
	and 003h		;6142   ; los dos bits de arriba de la experiencia: de 1 a 4 tiros
	inc a			;6144
	ld b,a			;6145
hueco_cuantos_2:
	inc (hl)			;6146   ; el truco para mirar si es cero sin tocar A
	dec (hl)			;6147
	jr z,hueco_cuantos_3		;6148   ; libre
	add hl,de			;614a   ; el siguiente
	djnz hueco_cuantos_2		;614b
	scf			;614d   ; no queda ninguno
	ret			;614e
hueco_cuantos_3:
	push hl			;614f
	pop iy		;6150
	ret			;6152
disparo_grande:		; Las clases 2 y 3
	ld a,(0e448h)		;6153   ; 0xFF, un jugador; 0, dos
	or a			;6156
	ret z			;6157   ; con dos jugadores no hay
	ld hl,(0e488h)		;6158   ; el enemigo que toca, en la lista
	ld a,(hl)			;615b
	cp 002h		;615c   ; clase 1: robot normal
	ret c			;615e
	dec (ix+02ch)		;615f   ; cuadros hasta el disparo grande
	ret nz			;6162
	call hueco_para_tiro_suyo		;6163   ; uno de sus cuatro huecos
	ret c			;6166
	ld a,(ix+02dh)		;6167   ; cada cuanto lo dispara
	ld (ix+02ch),a		;616a   ; cuadros hasta el disparo grande
	ld (ix+01dh),040h		;616d   ; 64 cuadros de carga
	set 4,(ix+001h)		;6171   ; los avisos
	ld (iy+000h),014h		;6175   ; tipo 0x14
	jp sale_el_tiro		;6179

; ----------------------------------------------------------------------
; Como piensa la maquina: cada 16 cuadros mira distancias, vida, combustible y experiencia, y saca de dos tablas lo que pulsaria
; ----------------------------------------------------------------------
piensa:
	ld iy,0e000h		;617c   ; va a por el jugador
	ld a,(ix+022h)		;6180   ; lo que se pulsa
	dec (ix+01ch)		;6183   ; una cuenta suya
	ret nz			;6186   ; hasta entonces, lo mismo de antes
	ld (ix+01ch),010h		;6187   ; una cuenta suya
	ld a,032h		;618b
	call busca_objeto		;618d   ; pero si hay un premio en pantalla va a por el
	call donde_esta		;6190   ; donde queda y a que distancia
	sla h		;6193   ; los dos bits altos de la distancia en X
	rla			;6195
	sla h		;6196
	rla			;6198
	sla l		;6199   ; y los de la Y
	rla			;619b
	sla l		;619c
	rla			;619e
	ld c,a			;619f
	call azar		;61a0   ; un bit al azar
	rrca			;61a3
	rl c		;61a4
	ld a,(ix+030h)		;61a6   ; la vida
	cp (iy+030h)		;61a9   ; quien tiene mas vida
	rl c		;61ac
	ld a,(ix+031h)		;61ae   ; el combustible
	cp (iy+031h)		;61b1   ; mas combustible
	rl c		;61b4
	ld a,(ix+032h)		;61b6   ; la experiencia
	cp (iy+032h)		;61b9   ; y mas experiencia
	rl c		;61bc
	ld b,000h		;61be
	ld hl,06243h		;61c0   ; 256 situaciones
	add hl,bc			;61c3
	ld a,(hl)			;61c4
	srl c		;61c5   ; para la otra tabla, solo las distancias...
	srl c		;61c7
	srl c		;61c9
	srl c		;61cb
	bit 0,(ix+001h)		;61cd   ; ...si esta en el aire
	jr z,piensa_su_aire		;61d1
	set 4,c		;61d3
piensa_su_aire:
	bit 0,(iy+001h)		;61d5   ; y si lo esta el otro
	jr z,piensa_piernas		;61d9
	set 5,c		;61db
piensa_piernas:
	ld h,(ix+036h)		;61dd   ; 64 situaciones para cada clase de piernas
	ld l,000h		;61e0
	srl h		;61e2
	rr l		;61e4
	srl h		;61e6
	rr l		;61e8
	ld b,000h		;61ea
	add hl,bc			;61ec
	ld bc,06343h		;61ed
	add hl,bc			;61f0
	xor (hl)			;61f1   ; las dos cambian lo que se pulsa...
	xor d			;61f2   ; ...a partir de hacia donde esta el otro
	bit 0,a		;61f3
	jr z,piensa_boton		;61f5   ; si no iba a saltar, ya esta
	ld b,a			;61f7
	call azar		;61f8
	and 003h		;61fb   ; de cada cuatro saltos quita tres
	ld a,b			;61fd
	jr z,piensa_boton		;61fe
	res 0,a		;6200
piensa_boton:
	bit 4,(ix+022h)		;6202   ; lo que se pulsa
	ret z			;6206
	res 4,a		;6207   ; el boton hay que soltarlo entre tiro y tiro
	ret			;6209
donde_esta:		; D, hacia donde (como en el mando); L y H, las distancias en Y y en X
	ld d,000h		;620a
	ld a,(ix+005h)		;620c   ; la Y
	sub (iy+005h)		;620f   ; la Y, del otro
	jr z,donde_esta_x		;6212
	jr c,donde_esta_abajo		;6214
	cp 020h		;6216   ; menos de 32 puntos no cuentan
	jr c,donde_esta_x		;6218
	set 0,d		;621a
	jr donde_esta_x		;621c
donde_esta_abajo:
	cp 0e0h		;621e
	jr nc,donde_esta_y		;6220
	set 1,d		;6222
donde_esta_y:
	neg		;6224
donde_esta_x:
	ld l,a			;6226
	ld a,(ix+007h)		;6227   ; la X
	sub (iy+007h)		;622a   ; la X, del otro
	jr z,donde_esta_fin		;622d
	jr c,donde_esta_derecha		;622f
	cp 010h		;6231   ; y en X, menos de 16
	jr c,donde_esta_fin		;6233
	set 2,d		;6235
	jr donde_esta_fin		;6237
donde_esta_derecha:
	cp 0f0h		;6239
	jr nc,donde_esta_x_signo		;623b
	set 3,d		;623d
donde_esta_x_signo:
	neg		;623f
donde_esta_fin:
	ld h,a			;6241
	ret			;6242

; ----------------------------------------------------------------------
; DATOS que_pulsa: 256 situaciones: lo que cambia respecto a ir hacia el otro
;   0x6243..0x6343  (256 bytes)
DATA_que_pulsa:
	defb 050h,050h,050h,050h,050h,050h,050h,050h,048h,048h,048h,048h,048h,048h,048h,048h	; 6243  PPPPPPPPHHHHHHHH
	defb 050h,050h,050h,050h,050h,050h,050h,050h,048h,048h,048h,048h,048h,048h,048h,048h	; 6253  PPPPPPPPHHHHHHHH
	defb 040h,040h,040h,040h,040h,040h,040h,040h,048h,048h,048h,048h,048h,048h,048h,048h	; 6263  @@@@@@@@HHHHHHHH
	defb 040h,040h,040h,040h,040h,040h,040h,040h,048h,048h,048h,048h,048h,048h,048h,048h	; 6273  @@@@@@@@HHHHHHHH
	defb 050h,050h,050h,050h,050h,050h,050h,050h,048h,048h,048h,048h,048h,048h,048h,048h	; 6283  PPPPPPPPHHHHHHHH
	defb 050h,050h,050h,050h,050h,050h,050h,050h,048h,048h,048h,048h,048h,048h,048h,048h	; 6293  PPPPPPPPHHHHHHHH
	defb 040h,040h,040h,040h,040h,040h,040h,040h,048h,048h,048h,048h,048h,048h,048h,048h	; 62a3  @@@@@@@@HHHHHHHH
	defb 040h,040h,040h,040h,040h,040h,040h,040h,048h,048h,048h,048h,048h,048h,048h,048h	; 62b3  @@@@@@@@HHHHHHHH
	defb 040h,040h,040h,040h,040h,040h,040h,040h,048h,048h,048h,048h,048h,048h,048h,048h	; 62c3  @@@@@@@@HHHHHHHH
	defb 050h,050h,050h,050h,050h,050h,050h,050h,048h,048h,048h,048h,048h,048h,048h,048h	; 62d3  PPPPPPPPHHHHHHHH
	defb 050h,050h,050h,050h,050h,050h,050h,050h,048h,048h,048h,048h,048h,048h,048h,048h	; 62e3  PPPPPPPPHHHHHHHH
	defb 040h,040h,040h,040h,040h,040h,040h,040h,048h,048h,048h,048h,048h,048h,048h,048h	; 62f3  @@@@@@@@HHHHHHHH
	defb 050h,050h,050h,050h,050h,050h,050h,050h,048h,048h,048h,048h,048h,048h,048h,048h	; 6303  PPPPPPPPHHHHHHHH
	defb 040h,040h,040h,040h,040h,040h,040h,040h,048h,048h,048h,048h,048h,048h,048h,048h	; 6313  @@@@@@@@HHHHHHHH
	defb 040h,040h,040h,040h,040h,040h,040h,040h,048h,048h,048h,048h,048h,048h,048h,048h	; 6323  @@@@@@@@HHHHHHHH
	defb 050h,050h,050h,050h,050h,050h,050h,050h,048h,048h,048h,048h,048h,048h,048h,048h	; 6333  PPPPPPPPHHHHHHHH

; ----------------------------------------------------------------------
; DATOS que_pulsa_segun_las_piernas: 64 situaciones para cada juego de piernas
;   0x6343..0x6443  (256 bytes)
DATA_que_pulsa_segun_las_piernas:
	defb 021h,021h,021h,021h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 6343  !!!!@@@@@@@@@@@@
	defb 021h,021h,021h,021h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 6353  !!!!@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 6363  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 6373  @@@@@@@@@@@@@@@@
	defb 021h,021h,021h,021h,021h,021h,021h,021h,040h,040h,040h,040h,040h,040h,040h,040h	; 6383  !!!!!!!!@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 6393  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 63a3  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 63b3  @@@@@@@@@@@@@@@@
	defb 021h,021h,021h,021h,021h,021h,021h,021h,040h,040h,040h,040h,040h,040h,040h,040h	; 63c3  !!!!!!!!@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 63d3  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 63e3  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 63f3  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 6403  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 6413  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 6423  @@@@@@@@@@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 6433  @@@@@@@@@@@@@@@@

; ======================================================================
; CODIGO 0x6443..0x66cd  (650 bytes)
; ======================================================================


nace_jugador:		; Tipo 4
	ld hl,02020h		;6443   ; X 32, Y 32: cae desde arriba
	call pon_jugador		;6446
	jp sube_sprites_mios		;6449   ; y sus dibujos
nace_segundo:		; Tipo 6
	ld hl,0d010h		;644c
	call pon_contrario		;644f
	jp sube_sprites_suyos		;6452
nace_maquina:		; Tipo 7
	ld hl,0d070h		;6455
	call pon_contrario		;6458
	ld (ix+01eh),080h		;645b   ; 128 cuadros en rojo, sin moverse
	set 3,(ix+001h)		;645f   ; los avisos
	set 7,(ix+001h)		;6463   ; los avisos
	ld hl,(0e488h)		;6467   ; el enemigo que toca, en la lista
	ld a,(hl)			;646a   ; la clase, el primer byte de su ficha
	ld b,a			;646b
	ld (ix+03ah),b		;646c   ; la clase de enemigo
	cp 002h		;646f
	jp c,sube_sprites_suyos		;6471
	srl (ix+00fh)		;6474   ; los de disparo grande van a la mitad
	rr (ix+00eh)		;6478   ; la velocidad de andar, la fraccion
	xor a			;647c   ; y cuanta mas experiencia, menos esperan entre un disparo y otro
	sub (ix+032h)		;647d   ; la experiencia
	srl a		;6480
	srl a		;6482
	add a,080h		;6484
	ld (ix+02dh),a		;6486   ; cada cuanto lo dispara
	ld (ix+02ch),a		;6489   ; cuadros hasta el disparo grande
	jp sube_sprites_suyos		;648c
pon_jugador:
	set 0,(ix+001h)		;648f   ; los avisos
	ld (ix+005h),l		;6493   ; la Y
	ld (ix+007h),h		;6496   ; la X
	set 1,(ix+001h)		;6499   ; mira a la derecha
	ld (ix+016h),000h		;649d   ; cuatro sprites de dos colores
	ld (ix+017h),008h		;64a1   ; el de arriba a la derecha
	ld (ix+018h),010h		;64a5   ; el de abajo a la izquierda
	ld (ix+019h),018h		;64a9   ; el de abajo a la derecha
	ld (ix+01ah),001h		;64ad   ; colores 1 y 2
	ld (ix+01bh),002h		;64b1   ; el color del segundo plano
	ld iy,0e3a0h		;64b5   ; la experiencia y el montaje, de su ficha
	jp pon_robot		;64b9
pon_contrario:
	set 0,(ix+001h)		;64bc   ; los avisos
	ld (ix+005h),l		;64c0   ; la Y
	ld (ix+007h),h		;64c3   ; la X
	res 1,(ix+001h)		;64c6   ; los avisos
	ld (ix+016h),020h		;64ca   ; el dibujo de arriba a la izquierda
	ld (ix+017h),028h		;64ce   ; el de arriba a la derecha
	ld (ix+018h),030h		;64d2   ; el de abajo a la izquierda
	ld (ix+019h),038h		;64d6   ; el de abajo a la derecha
	ld (ix+01ah),001h		;64da   ; colores 1 y 4
	ld (ix+01bh),004h		;64de   ; el color del segundo plano
	ld iy,0e3b0h		;64e2   ; la ficha del robot 2
pon_robot:
	ld (ix+010h),020h		;64e6   ; 32 de alto
	ld (ix+011h),018h		;64ea   ; y 24 de ancho
	ld (ix+012h),00fh		;64ee   ; cuales de sus cuatro sprites se ven
	ld (ix+013h),000h		;64f2   ; cuadros hasta el dibujo siguiente
	ld (ix+024h),0ffh		;64f6   ; el dibujo del cuerpo que tiene puesto
	ld (ix+025h),0ffh		;64fa   ; el de las piernas
	ld a,(iy+002h)		;64fe   ; la experiencia guardada
	ld (ix+032h),a		;6501   ; la experiencia
	ld h,(iy+003h)		;6504   ; el montaje guardado
	xor a			;6507
	sla h		;6508   ; los dos bits de arriba: la opcion
	rla			;650a
	sla h		;650b
	rla			;650d
	ld (ix+039h),a		;650e   ; la opcion
	xor a			;6511
	sla h		;6512   ; el arma
	rla			;6514
	sla h		;6515
	rla			;6517
	ld (ix+038h),a		;6518   ; el arma
	xor a			;651b
	sla h		;651c   ; el cuerpo
	rla			;651e
	sla h		;651f
	rla			;6521
	ld (ix+037h),a		;6522   ; el cuerpo
	xor a			;6525
	sla h		;6526   ; y las piernas
	rla			;6528
	sla h		;6529
	rla			;652b
	ld (ix+036h),a		;652c   ; las piernas
	ld (ix+01ch),010h		;652f   ; una cuenta suya
	call saca_numeros		;6533
	ld a,(ix+033h)		;6536   ; los topes de vida y combustible
	ld (ix+030h),a		;6539   ; lleno de vida
	ld (ix+031h),a		;653c   ; y de combustible
	set 5,(ix+000h)		;653f   ; el tipo; bit 5, ya preparado
	ret			;6543
saca_numeros:		; Vida, salto y velocidad: de las piernas, la opcion y el nivel. El cuerpo no cuenta
	ld a,(ix+032h)		;6544   ; la experiencia
	and 0e0h		;6547   ; el nivel, por 32
	ld c,a			;6549
	ld b,000h		;654a
	ld hl,06400h		;654c   ; cien de vida
	ld e,b			;654f
	ld d,c			;6550
	srl d		;6551   ; y 16 mas por nivel
	add hl,de			;6553
	ld a,(ix+039h)		;6554   ; la opcion
	cp 000h		;6557   ; 0, ERG-T
	jr nz,saca_salto		;6559
	ld a,h			;655b
	add a,014h		;655c   ; veinte mas
	ld h,a			;655e
saca_salto:
	ld (ix+033h),h		;655f   ; los topes de vida y combustible
	ld l,(ix+036h)		;6562   ; las piernas
	ld h,000h		;6565   ; tres bytes por juego de piernas: velocidad, salto y lo que aguantan
	ld e,l			;6567
	ld d,h			;6568
	add hl,hl			;6569
	add hl,de			;656a
	ld de,04cf7h		;656b
	add hl,de			;656e
	push hl			;656f
	pop iy		;6570
	ld l,(iy+001h)		;6572   ; el salto de esas piernas
	ld h,000h		;6575
	add hl,hl			;6577   ; el salto, por cuatro
	add hl,hl			;6578
	ld e,c			;6579
	ld d,000h		;657a
	srl e		;657c   ; y 8 mas por nivel
	srl e		;657e
	add hl,de			;6580
	ex de,hl			;6581
	ld hl,00000h		;6582
	ld a,(ix+039h)		;6585   ; la opcion
	cp 002h		;6588   ; 2, BOOST
	jr nz,saca_velocidad		;658a
	ld hl,0ff00h		;658c   ; un punto mas por cuadro
saca_velocidad:
	or a			;658f   ; hacia arriba es restar
	sbc hl,de		;6590
	ld (ix+028h),l		;6592   ; la velocidad del salto, la fraccion
	ld (ix+029h),h		;6595   ; la velocidad del salto
	ld l,(iy+000h)		;6598   ; la velocidad de esas piernas
	ld h,000h		;659b
	ld e,l			;659d
	ld d,h			;659e
	srl e		;659f
	add hl,de			;65a1   ; la velocidad, por uno y medio
	ld e,c			;65a2
	ld d,000h		;65a3
	add hl,de			;65a5   ; mas 32 por nivel
	ld (ix+00eh),l		;65a6   ; la velocidad de andar, la fraccion
	ld (ix+00fh),h		;65a9   ; la velocidad de andar
	ld (ix+035h),001h		;65ac   ; se escribe y no se lee
	jp pone_nivel_en_numero		;65b0   ; y la cifra del marcador
robot_en_los_bordes:
	res 6,(ix+001h)		;65b3   ; ya puede volver a girar en el aire
	bit 6,(ix+002h)		;65b7   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
	call nz,robot_suelo		;65bb
	bit 7,(ix+002h)		;65be   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
	call nz,robot_pared		;65c2
	ret			;65c5
robot_suelo:
	push hl			;65c6
	push de			;65c7
	bit 7,(ix+009h)		;65c8   ; subiendo: ha dado en el techo, y rebota
	jr z,robot_pisa		;65cc
	ld e,(ix+008h)		;65ce   ; la velocidad en Y, la fraccion
	ld d,(ix+009h)		;65d1   ; la velocidad en Y
	ld hl,00000h		;65d4
	or a			;65d7
	sbc hl,de		;65d8
	ld (ix+008h),l		;65da   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;65dd   ; la velocidad en Y
	pop de			;65e0
	pop hl			;65e1
	ret			;65e2
robot_pisa:
	ld a,098h		;65e3   ; lo deja justo encima de la linea 152
	sub (ix+010h)		;65e5   ; el alto
	ld (ix+004h),000h		;65e8   ; la Y, la fraccion
	ld (ix+005h),a		;65ec   ; la Y
	res 0,(ix+001h)		;65ef   ; en el suelo
	pop de			;65f3
	pop hl			;65f4
	ret			;65f5
robot_pared:
	push hl			;65f6
	ld de,00000h		;65f7
	bit 7,(ix+00bh)		;65fa   ; salia por la izquierda
	jr nz,robot_pared_pon		;65fe
	ld d,0e8h		;6600   ; por la derecha: el borde menos los 24 que mide
robot_pared_pon:
	ld (ix+006h),e		;6602   ; la X, la fraccion
	ld (ix+007h),d		;6605   ; la X
	ld e,(ix+00ah)		;6608   ; la velocidad en X, la fraccion
	ld d,(ix+00bh)		;660b   ; la velocidad en X
	ld hl,00000h		;660e
	or a			;6611
	sbc hl,de		;6612
	ld (ix+00ah),l		;6614   ; y rebota
	ld (ix+00bh),h		;6617   ; la velocidad en X
	pop hl			;661a
	ld a,(ix+007h)		;661b   ; la X
	ld e,a			;661e
	add a,018h		;661f
	ld d,a			;6621
	ret			;6622
figura_jugador:		; Que dibujo del cuerpo y de las piernas toca
	ld hl,00001h		;6623
	ld de,00103h		;6626
	jp figura		;6629
figura_contrario:
	ld hl,0020dh		;662c
	ld de,0030fh		;662f
figura:
	call figura_cuerpo		;6632
	call figura_piernas		;6635
	ret			;6638
figura_cuerpo:
	push de			;6639
	ld a,l			;663a
	bit 1,(ix+001h)		;663b   ; los avisos
	jr z,figura_salto		;663f
	add a,006h		;6641   ; mirando a la izquierda, seis mas alla
figura_salto:
	bit 0,(ix+022h)		;6643   ; lo que se pulsa
	jr z,figura_copia_cuerpo		;6647
	dec a			;6649   ; con arriba pulsado, el otro dibujo del cuerpo
figura_copia_cuerpo:
	cp (ix+024h)		;664a   ; ya es el que hay
	jr z,figura_cuerpo_fin		;664d
	ld (ix+024h),a		;664f   ; el dibujo del cuerpo que tiene puesto
	ld l,a			;6652
	ld a,h			;6653
	call copia_figura		;6654
figura_cuerpo_fin:
	pop de			;6657
	ret			;6658
figura_piernas:
	ld a,(ix+013h)		;6659   ; cuadros hasta el dibujo siguiente
	srl a		;665c   ; ocho cuadros por paso
	srl a		;665e
	srl a		;6660
	cp 003h		;6662   ; 0, 1, 2 y otra vez 1
	jr c,figura_lado		;6664
	ld a,001h		;6666
figura_lado:
	add a,e			;6668
	bit 1,(ix+001h)		;6669   ; los avisos
	jr z,figura_copia_piernas		;666d
	add a,006h		;666f
figura_copia_piernas:
	cp (ix+025h)		;6671   ; el de las piernas
	jr z,figura_paso		;6674
	ld (ix+025h),a		;6676   ; el de las piernas
	ld l,a			;6679
	ld a,d			;667a
	call copia_figura		;667b
figura_paso:
	ld a,(ix+036h)		;667e   ; las piernas
	cp 003h		;6681   ; HOVER no mueve las piernas
	ret z			;6683
	bit 0,(ix+001h)		;6684   ; los avisos
	jr z,figura_cuenta		;6688
	bit 6,(ix+002h)		;668a   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
	jr nz,figura_cuenta		;668e
	res 3,(ix+013h)		;6690   ; en el aire, parado
	ret			;6694
figura_cuenta:
	ld a,(ix+00ah)		;6695   ; la velocidad en X, la fraccion
	or (ix+00bh)		;6698   ; quieto
	ret z			;669b
	dec (ix+013h)		;669c   ; cuadros hasta el dibujo siguiente
	ret p			;669f
	ld (ix+013h),01fh		;66a0   ; cuatro pasos de ocho cuadros
	ret			;66a4
copia_figura:		; Copia dentro de la VRAM 128 bytes: el dibujo L al sitio A
	ld h,000h		;66a5
	ld de,00140h		;66a7   ; los dibujos, desde la linea 0x140
	add hl,de			;66aa
	ld (0e50ah),hl		;66ab   ; la Y de origen
	ld hl,00000h		;66ae
	ld (0e508h),hl		;66b1   ; la orden del VDP
	ld (0e50ch),hl		;66b4   ; la X de destino
	ld l,a			;66b7
	ld de,00160h		;66b8   ; los que se ven, desde la 0x160
	add hl,de			;66bb
	ld (0e50eh),hl		;66bc   ; la Y de destino
	ld hl,066cdh		;66bf   ; 256 x 1 puntos, de golpe
	ld de,0e510h		;66c2   ; el ancho
	ld bc,00007h		;66c5
	ldir		;66c8
	jp manda_orden		;66ca

; ----------------------------------------------------------------------
; DATOS orden_copia_figura: El final de la orden del VDP: 256 x 1 puntos, de
;   golpe
;   0x66cd..0x66d4  (7 bytes)
DATA_orden_copia_figura:
	defb 000h,000h,001h,000h,000h,000h,0e0h	; 66cd

; ======================================================================
; CODIGO 0x66d4..0x6793  (191 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El disparo grande, los ladrillos y los tiros
; ----------------------------------------------------------------------
rayo:		; Tipo 0x34
	call rayo_colores		;66d4
	ld a,(ix+01ch)		;66d7   ; todavia cargando
	or a			;66da
	jp z,rayo_sale		;66db
	dec (ix+01ch)		;66de   ; cuando acaba la cuenta, suena
	ld a,00dh		;66e1   ; sonido 0x0D: el rayo
	call z,toca		;66e3
	ld a,(ix+01ch)		;66e6   ; una cuenta suya
	and 007h		;66e9   ; cada ocho cuadros cambia de dibujo
	jr nz,rayo_pegado		;66eb
	ld a,(ix+016h)		;66ed   ; el dibujo de arriba a la izquierda
	xor 008h		;66f0
	ld (ix+016h),a		;66f2   ; el dibujo de arriba a la izquierda
	ld (ix+017h),a		;66f5   ; el de arriba a la derecha
rayo_pegado:		; Va con el robot
	ld hl,0f800h		;66f8   ; saldra a ocho puntos por cuadro
	ld a,(0e0c1h)		;66fb   ; los avisos del contrario
	bit 1,a		;66fe
	jr z,rayo_pegado_pon		;6700
	ld hl,00800h		;6702
rayo_pegado_pon:
	ld (ix+00ah),l		;6705   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;6708   ; la velocidad en X
	ld a,(0e0c5h)		;670b   ; la Y del contrario
	ld (ix+005h),a		;670e   ; la Y
	ld a,(0e0c7h)		;6711   ; la X del contrario
	ld (ix+007h),a		;6714   ; la X
	bit 7,h		;6717
	jr z,rayo_derecha		;6719
	ld (ix+012h),001h		;671b   ; cuales de sus cuatro sprites se ven
	ld (ix+018h),090h		;671f   ; el de abajo a la izquierda
	ld (ix+019h),098h		;6723   ; el de abajo a la derecha
	ret			;6727
rayo_derecha:
	ld (ix+012h),002h		;6728   ; cuales de sus cuatro sprites se ven
	ld (ix+018h),0a0h		;672c   ; el de abajo a la izquierda
	ld (ix+019h),0a8h		;6730   ; el de abajo a la derecha
	ret			;6734
rayo_sale:
	ld (ix+012h),003h		;6735   ; cuales de sus cuatro sprites se ven
	ld l,(ix+018h)		;6739   ; el de abajo a la izquierda
	ld h,(ix+019h)		;673c   ; el de abajo a la derecha
	ld (ix+016h),l		;673f   ; el dibujo de arriba a la izquierda
	ld (ix+017h),h		;6742   ; el de arriba a la derecha
	call avanza		;6745
	jp c,borra_ficha		;6748   ; se ha ido
	call da_al_jugador		;674b   ; solo mira al jugador
	jp c,rayo_da		;674e
	ret			;6751
rayo_da:
	set 2,(iy+001h)		;6752   ; los avisos, del otro
	ld a,(ix+01fh)		;6756   ; su fuerza: 100
	ld (iy+027h),a		;6759   ; cuanto le quita, del otro
	ld a,(ix+000h)		;675c   ; el tipo; bit 5, ya preparado
	ld (iy+026h),a		;675f   ; que le ha dado, del otro
estalla:		; Se borra dejando una explosion grande
	xor a			;6762   ; un hueco
	call busca_objeto		;6763
	ret c			;6766
	call copia_ficha		;6767
	ld (iy+000h),017h		;676a   ; tipo 0x17
	ld (ix+01ch),080h		;676e   ; y su ficha espera 128 cuadros
	ld (ix+000h),03bh		;6772   ; el tipo; bit 5, ya preparado
	ret			;6776
rayo_colores:		; Los dos colores, saltando
	ld a,(ix+01ah)		;6777   ; el color del primer plano
	xor 001h		;677a
	ld (ix+01ah),a		;677c   ; el color del primer plano
	ld a,(ix+01bh)		;677f   ; el color del segundo plano
	xor 001h		;6782
	ld (ix+01bh),a		;6784   ; el color del segundo plano
	ret			;6787
nace_rayo:		; Tipo 0x14
	ld hl,06793h		;6788
	call pon_ficha		;678b
	ld (ix+01fh),064h		;678e   ; 100 de fuerza
	ret			;6792

; ----------------------------------------------------------------------
; DATOS ficha_del_rayo: 32 bytes
;   0x6793..0x67b3  (32 bytes)
DATA_ficha_del_rayo:
	defb 034h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h,000h,000h,000h	; 6793  4...............
	defb 00ch,010h,000h,000h,000h,000h,080h,080h,000h,000h,006h,007h,040h,000h,000h,064h	; 67a3  ............@..d

; ======================================================================
; CODIGO 0x67b3..0x683a  (135 bytes)
; ======================================================================


ladrillo:		; Tipo 0x3C: sube al robot que lo pisa
	call avanza		;67b3
	jp c,ladrillo_vuelve		;67b6
	call da_al_contrario		;67b9   ; el contrario
	call c,ladrillo_lleva		;67bc
	call da_al_jugador		;67bf   ; y el jugador
	call c,ladrillo_lleva		;67c2
	ret			;67c5
ladrillo_vuelve:		; En los lados da la vuelta
	ld e,(ix+00ah)		;67c6   ; la velocidad en X, la fraccion
	ld d,(ix+00bh)		;67c9   ; la velocidad en X
	ld hl,00000h		;67cc
	or a			;67cf
	sbc hl,de		;67d0
	ld (ix+00ah),l		;67d2   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;67d5   ; la velocidad en X
	ld e,(ix+006h)		;67d8   ; la X, la fraccion
	ld d,(ix+007h)		;67db   ; la X
	add hl,de			;67de
	ld (ix+006h),l		;67df   ; la X, la fraccion
	ld (ix+007h),h		;67e2   ; la X
	ret			;67e5
ladrillo_lleva:
	bit 7,(iy+009h)		;67e6   ; la velocidad en Y, del otro
	ret nz			;67ea   ; solo si viene cayendo
	ld a,(iy+005h)		;67eb   ; la Y, del otro
	add a,01ah		;67ee   ; y con los pies a la altura del ladrillo
	cp l			;67f0
	ret nc			;67f1
	push hl			;67f2
	ld a,(ix+005h)		;67f3   ; la Y
	sub 01fh		;67f6   ; lo pone encima
	ld (iy+005h),a		;67f8   ; la Y, del otro
	ld (iy+008h),000h		;67fb   ; la velocidad en Y, la fraccion, del otro
	ld (iy+009h),000h		;67ff   ; la velocidad en Y, del otro
	ld l,(ix+00ah)		;6803   ; la velocidad en X, la fraccion
	ld h,(ix+00bh)		;6806   ; y le presta su velocidad
	ld (iy+02ah),l		;6809   ; lo que se mueve el ladrillo, la fraccion, del otro
	ld (iy+02bh),h		;680c   ; lo que se mueve el ladrillo, del otro
	ld (iy+026h),03ch		;680f   ; 0x3C: no es un golpe
	res 0,(iy+001h)		;6813   ; como si fuera suelo
	set 2,(iy+001h)		;6817   ; los avisos, del otro
	res 6,(iy+001h)		;681b   ; los avisos, del otro
	pop hl			;681f
	ret			;6820
nace_ladrillos:		; Tipo 0x1C
	ld iy,(0e488h)		;6821   ; el enemigo que toca, en la lista
	ld a,(iy-003h)		;6825
	and 030h		;6828   ; 0, no hay ninguno; 0x10 y 0x20 en la ficha de la puerta
	jp z,borra_ficha		;682a
	add a,a			;682d
	ld c,a			;682e
	ld b,000h		;682f
	ld hl,0683ah		;6831
	push ix		;6834
	pop de			;6836
	ldir		;6837   ; una o dos fichas ya hechas
	ret			;6839

; ----------------------------------------------------------------------
; DATOS fichas_de_los_ladrillos: Uno o dos
;   0x683a..0x687a  (64 bytes)
DATA_fichas_de_los_ladrillos:
	defb 03ch,000h,000h,000h,000h,068h,000h,080h,000h,000h,080h,000h,000h,000h,000h,000h	; 683a  <....h..........
	defb 008h,01ch,003h,000h,000h,000h,0f0h,0f0h,000h,000h,001h,004h,000h,000h,000h,000h	; 684a  ................
	defb 03ch,000h,000h,000h,000h,058h,000h,0c0h,000h,000h,080h,000h,000h,000h,000h,000h	; 685a  <....X..........
	defb 008h,01ch,003h,000h,000h,000h,0f0h,0f0h,000h,000h,001h,004h,000h,000h,000h,000h	; 686a  ................

; ======================================================================
; CODIGO 0x687a..0x6b0f  (661 bytes)
; ======================================================================


bomba_mia:		; Tipo 0x28, BOMBER: cae
	call tiro_mio_choca		;687a
	jp cae_un_poco		;687d
bala_mia:		; Tipo 0x29, LAUNCH: recta
	call tiro_mio_choca		;6880
	jp sigue_recto		;6883
giro_mio:		; Tipo 0x2A, SPIN: da vueltas y atraviesa
	call tiro_mio_atraviesa		;6886
	jp da_vueltas		;6889
onda_mia:		; Tipo 0x2B, WAVE: sube y baja
	call tiro_mio_choca		;688c
	jp sube_y_baja		;688f
bomba_suya:		; Tipo 0x2C
	call tiro_suyo_choca		;6892
	jp cae_un_poco		;6895
bala_suya:		; Tipo 0x2D
	call tiro_suyo_choca		;6898
	jp sigue_recto		;689b
giro_suyo:		; Tipo 0x2E
	call tiro_suyo_atraviesa		;689e
	jp da_vueltas		;68a1
onda_suya:		; Tipo 0x2F
	call tiro_suyo_choca		;68a4
	jp sube_y_baja		;68a7
cae_un_poco:
	ld l,(ix+008h)		;68aa   ; la velocidad en Y, la fraccion
	ld h,(ix+009h)		;68ad   ; la velocidad en Y
	ld de,00010h		;68b0
	add hl,de			;68b3
	ld (ix+008h),l		;68b4   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;68b7   ; la velocidad en Y
	ret			;68ba
sigue_recto:
	ret			;68bb
da_vueltas:
	call sube_y_baja		;68bc
	ex de,hl			;68bf   ; el coseno, el doble, mas lo que avanza
	add hl,hl			;68c0
	ld e,(ix+00eh)		;68c1   ; la velocidad del centro en X, la fraccion
	ld d,(ix+00fh)		;68c4   ; la velocidad del centro en X
	add hl,de			;68c7
	ld (ix+00ah),l		;68c8   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;68cb   ; la velocidad en X
	ret			;68ce
sube_y_baja:
	ld a,(ix+01dh)		;68cf   ; el angulo
	add a,(ix+01eh)		;68d2   ; el angulo
	ld (ix+01dh),a		;68d5   ; el angulo
	srl a		;68d8
	srl a		;68da   ; dieciseis posiciones
	srl a		;68dc
	srl a		;68de
	ld (ix+003h),a		;68e0   ; por que angulo va
	call seno_y_coseno		;68e3   ; seno y coseno
	add hl,hl			;68e6
	ld c,(ix+00ch)		;68e7   ; la velocidad del centro, la fraccion
	ld b,(ix+00dh)		;68ea   ; la velocidad del centro
	add hl,bc			;68ed   ; mas la velocidad con la que salio
	ld (ix+008h),l		;68ee   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;68f1   ; la velocidad en Y
	ret			;68f4
tiro_mio_choca:		; Con el contrario; al dar, se acaba
	call avanza		;68f5
	jp c,borra_ficha		;68f8   ; fuera de la pantalla
	call da_al_contrario		;68fb
	jp c,tiro_da		;68fe
	ret			;6901
tiro_mio_atraviesa:		; Le da y sigue
	call avanza		;6902
	jp c,borra_ficha		;6905
	ld a,l			;6908
	cp 098h		;6909   ; al llegar al suelo desaparece
	jp nc,borra_ficha		;690b
	call da_al_contrario		;690e
	jp c,tiro_da_y_sigue		;6911
	ret			;6914
tiro_suyo_choca:
	call avanza		;6915
	jp c,borra_ficha		;6918
	call da_al_jugador		;691b
	jp c,tiro_da		;691e
	ret			;6921
tiro_suyo_atraviesa:
	call avanza		;6922
	jp c,borra_ficha		;6925   ; fuera de la pantalla
	ld a,l			;6928   ; la altura
	cp 098h		;6929
	jp nc,borra_ficha		;692b
	call da_al_jugador		;692e   ; mira si toca al jugador
	jp c,tiro_da_y_sigue		;6931
	ret			;6934
tiro_da:
	set 2,(iy+001h)		;6935   ; los avisos, del otro
	ld a,(ix+01fh)		;6939   ; cuanto quita
	ld (iy+027h),a		;693c   ; cuanto le quita, del otro
	ld a,(ix+000h)		;693f   ; el tipo; bit 5, ya preparado
	ld (iy+026h),a		;6942   ; y que ha sido
	ld (ix+000h),016h		;6945   ; el tiro se vuelve una explosion pequenia
	pop hl			;6949   ; no vuelve a la rutina del tiro
	ret			;694a
tiro_da_y_sigue:
	set 2,(iy+001h)		;694b   ; los avisos, del otro
	ld a,(ix+01fh)		;694f   ; cuanto quita
	ld (iy+027h),a		;6952   ; cuanto le quita, del otro
	ld a,(ix+000h)		;6955   ; el tipo; bit 5, ya preparado
	ld (iy+026h),a		;6958   ; que le ha dado, del otro
	ld hl,0e220h		;695b   ; la explosion va siempre en la sexta ficha de objetos
	ld a,(hl)			;695e
	or a			;695f
	ret nz			;6960   ; si ya hay algo, ninguna
	call copia_ficha		;6961
	ld a,016h		;6964
	ld (0e220h),a		;6966   ; la sexta ficha de objetos
	ret			;6969
nace_bomba_mia:		; Tipo 8
	ld hl,06d01h		;696a
	call nace_tiro		;696d
	ld hl,(0e0c7h)		;6970   ; calcula la velocidad para caer donde esta el contrario
	jp apunta_bomba		;6973
nace_bala_mia:		; Tipo 9
	ld hl,06d21h		;6976
	jp nace_tiro		;6979
nace_giro_mio:		; Tipo 0x0A
	ld hl,06d41h		;697c
	jp nace_giro		;697f
nace_onda_mia:		; Tipo 0x0B
	ld hl,06d61h		;6982
	jp nace_onda		;6985
nace_bomba_suya:		; Tipo 0x0C
	ld hl,06d81h		;6988
	call nace_tiro		;698b
	ld hl,(0e007h)		;698e   ; la X del jugador
apunta_bomba:
	ld h,000h		;6991
	ld e,(ix+007h)		;6993   ; la X
	ld d,h			;6996
	or a			;6997
	sbc hl,de		;6998   ; lo que falta en X, por cuatro: 64 cuadros de viaje
	add hl,hl			;699a
	add hl,hl			;699b
	ld (ix+00ah),l		;699c   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;699f   ; la velocidad en X
	ret			;69a2
nace_bala_suya:		; Tipo 0x0D
	ld hl,06da1h		;69a3
	jp nace_tiro		;69a6
nace_giro_suyo:		; Tipo 0x0E
	ld hl,06dc1h		;69a9
nace_giro:
	call nace_tiro		;69ac
	ld l,(ix+008h)		;69af   ; la velocidad en Y, la fraccion
	ld h,(ix+009h)		;69b2   ; la velocidad en Y
	ld (ix+00ch),l		;69b5   ; guarda la velocidad: es la del centro
	ld (ix+00dh),h		;69b8   ; la velocidad del centro
	ld l,(ix+00ah)		;69bb   ; la velocidad en X, la fraccion
	ld h,(ix+00bh)		;69be   ; la velocidad en X
	ld (ix+00eh),l		;69c1   ; la velocidad del centro en X, la fraccion
	ld (ix+00fh),h		;69c4   ; la velocidad del centro en X
	ret			;69c7
nace_onda_suya:		; Tipo 0x0F
	ld hl,06de1h		;69c8
nace_onda:
	call nace_tiro		;69cb
	ld l,(ix+008h)		;69ce   ; la velocidad en Y, la fraccion
	ld h,(ix+009h)		;69d1   ; la velocidad en Y
	ld (ix+00ch),l		;69d4   ; la velocidad del centro, la fraccion
	ld (ix+00dh),h		;69d7   ; la velocidad del centro
	ret			;69da
nace_tiro:		; Pone la ficha HL conservando el sitio, el tipo y la fuerza
	ld a,00eh		;69db   ; el sonido del disparo
	call toca		;69dd
	ld e,(ix+005h)		;69e0   ; la Y
	ld d,(ix+007h)		;69e3   ; la X
	ld c,(ix+000h)		;69e6   ; el tipo; bit 5, ya preparado
	ld b,(ix+001h)		;69e9   ; los avisos
	ld a,(ix+01fh)		;69ec   ; cuanto quita
	push de			;69ef
	push bc			;69f0
	call pon_ficha		;69f1
	pop bc			;69f4
	pop hl			;69f5
	add a,(ix+01fh)		;69f6   ; la fuerza del arma y la del nivel
	ld (ix+01fh),a		;69f9   ; cuanto quita
	set 5,c		;69fc   ; preparado
	ld (ix+000h),c		;69fe   ; el tipo; bit 5, ya preparado
	ld (ix+005h),l		;6a01   ; la Y
	ld (ix+007h),h		;6a04   ; la X
	call inclina_tiro		;6a07
	call tiro_a_la_derecha		;6a0a
	ret			;6a0d
inclina_tiro:		; Con arriba o abajo, el tiro sale en diagonal
	ld l,(ix+00ah)		;6a0e   ; la velocidad en X, la fraccion
	ld h,(ix+00bh)		;6a11   ; la velocidad en X
	sra h		;6a14   ; tres cuartos de la velocidad en cada eje
	rr l		;6a16
	ld e,l			;6a18
	ld d,h			;6a19
	sra d		;6a1a
	rr e		;6a1c
	add hl,de			;6a1e
	ld e,l			;6a1f
	ld d,h			;6a20
	bit 4,b		;6a21   ; 0x10, arriba
	jr nz,inclina_tiro_pon		;6a23
	bit 5,b		;6a25   ; 0x20, abajo
	ret z			;6a27
	ex de,hl			;6a28
	ld hl,00000h		;6a29
	or a			;6a2c
	sbc hl,de		;6a2d
inclina_tiro_pon:
	ld (ix+008h),l		;6a2f   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;6a32   ; la velocidad en Y
	ld (ix+00ah),e		;6a35   ; la velocidad en X, la fraccion
	ld (ix+00bh),d		;6a38   ; la velocidad en X
	ret			;6a3b
tiro_a_la_derecha:
	bit 1,b		;6a3c   ; salen hacia la izquierda: si mira a la derecha, del reves
	ret z			;6a3e
	ld e,(ix+00ah)		;6a3f   ; la velocidad en X, la fraccion
	ld d,(ix+00bh)		;6a42   ; la velocidad en X
	ld hl,00000h		;6a45
	sbc hl,de		;6a48
	ld (ix+00ah),l		;6a4a   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;6a4d   ; la velocidad en X
	ret			;6a50

; ----------------------------------------------------------------------
; Las bombas que caen del cielo y los premios
; ----------------------------------------------------------------------
bomba:		; Tipo 0x30: no hace danio, lo hacen los pedazos
	call avanza		;6a51
	jp c,bomba_estalla		;6a54
	jp cae_otro_poco		;6a57
bomba_estalla:
	ld (ix+000h),016h		;6a5a   ; una explosion pequenia
	ld b,000h		;6a5e   ; y dos pedazos, uno a cada lado
	call suelta_pedazo		;6a60
	ld b,001h		;6a63
suelta_pedazo:
	push bc			;6a65
	xor a			;6a66
	call busca_objeto		;6a67
	pop bc			;6a6a
	ret c			;6a6b
	ld (hl),011h		;6a6c   ; tipo 0x11
	ld (iy+001h),b		;6a6e   ; los avisos, del otro
	ld l,(ix+005h)		;6a71   ; la Y
	ld h,(ix+007h)		;6a74   ; la X
	ld (iy+005h),l		;6a77   ; la Y, del otro
	ld (iy+007h),h		;6a7a   ; la X, del otro
	ret			;6a7d
pedazo:		; Tipo 0x31
	call avanza		;6a7e   ; avanza
	jp c,borra_ficha		;6a81
	call da_al_contrario		;6a84   ; al contrario
	jp c,pedazo_da		;6a87
	call da_al_jugador		;6a8a   ; o al jugador
	jp c,pedazo_da		;6a8d
cae_otro_poco:
	ld l,(ix+008h)		;6a90   ; la velocidad en Y, la fraccion
	ld h,(ix+009h)		;6a93   ; la velocidad en Y
	ld de,00010h		;6a96
	add hl,de			;6a99
	ld (ix+008h),l		;6a9a   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;6a9d   ; la velocidad en Y
	ret			;6aa0
pedazo_da:
	ld a,(iy+000h)		;6aa1   ; el tipo; bit 5, ya preparado, del otro
	rrca			;6aa4   ; los robots de la maquina son de tipo impar: a ellos no les hacen nada
	ret c			;6aa5
	set 2,(iy+001h)		;6aa6   ; los avisos, del otro
	ld (iy+027h),00ch		;6aaa   ; 12 de vida
	ld (iy+026h),031h		;6aae   ; que le ha dado, del otro
	ld (ix+000h),016h		;6ab2   ; el tipo; bit 5, ya preparado
	ret			;6ab6
nace_bomba:		; Tipo 0x10
	ld hl,06e01h		;6ab7
	call pon_ficha		;6aba
	ld hl,(0e007h)		;6abd   ; hacia el jugador...
	ld a,(0e491h)		;6ac0   ; ...o hacia el otro, segun la cuenta
	bit 1,a		;6ac3
	jr z,nace_bomba_pon		;6ac5
	ld hl,(0e0c7h)		;6ac7   ; la X del contrario
nace_bomba_pon:
	ld h,000h		;6aca
	add hl,hl			;6acc   ; sale de X = 0 y tarda 64 cuadros en llegar
	add hl,hl			;6acd
	ld (ix+00ah),l		;6ace   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;6ad1   ; la velocidad en X
	ret			;6ad4
nace_pedazo:		; Tipo 0x11
	ld a,(ix+001h)		;6ad5   ; los avisos
	ld l,(ix+005h)		;6ad8   ; la Y
	ld h,(ix+007h)		;6adb   ; la X
	push hl			;6ade
	ld hl,06e01h		;6adf
	call pon_ficha		;6ae2
	pop hl			;6ae5
	ld (ix+005h),l		;6ae6   ; la Y
	ld (ix+007h),h		;6ae9   ; la X
	add a,a			;6aec   ; cuatro bytes de velocidades para cada uno
	add a,a			;6aed
	ld l,a			;6aee
	ld h,000h		;6aef
	ld de,06b0fh		;6af1
	add hl,de			;6af4
	push ix		;6af5
	ld de,00008h		;6af7
	add ix,de		;6afa
	push ix		;6afc
	pop de			;6afe
	pop ix		;6aff
	ld bc,00004h		;6b01
	ldir		;6b04
	ld (ix+01bh),006h		;6b06   ; el color del segundo plano
	ld (ix+000h),031h		;6b0a   ; el tipo; bit 5, ya preparado
	ret			;6b0e

; ----------------------------------------------------------------------
; DATOS velocidades_de_los_pedazos: Cuatro bytes para cada uno: Y y X
;   0x6b0f..0x6b17  (8 bytes)
DATA_velocidades_de_los_pedazos:
	defw 0fd00h,0fe00h	; 6b0f
	defw 0fd00h,00200h	; 6b13

; ======================================================================
; CODIGO 0x6b17..0x6d01  (490 bytes)
; ======================================================================


premio:		; Tipo 0x32
	bit 7,(ix+001h)		;6b17   ; parado en el aire
	jr nz,premio_parado		;6b1b
	call avanza		;6b1d
	jp c,borra_ficha		;6b20
	bit 6,(ix+001h)		;6b23   ; cuando ya baja, se puede coger
	jr z,premio_vuela		;6b27
	call da_al_contrario		;6b29
	call c,premio_cogido		;6b2c
	call da_al_jugador		;6b2f
	call c,premio_cogido		;6b32
premio_vuela:
	ld l,(ix+008h)		;6b35   ; la velocidad en Y, la fraccion
	ld h,(ix+009h)		;6b38   ; la velocidad en Y
	ld de,00010h		;6b3b
	add hl,de			;6b3e
	ld (ix+008h),l		;6b3f   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;6b42   ; la velocidad en Y
	bit 7,h		;6b45
	ret m			;6b47   ; todavia sube
	bit 6,(ix+001h)		;6b48   ; los avisos
	ret nz			;6b4c
	ld (ix+00ah),000h		;6b4d   ; arriba del todo se para
	ld (ix+00bh),000h		;6b51   ; la velocidad en X
	ld (ix+01ch),040h		;6b55   ; 64 cuadros
	set 7,(ix+001h)		;6b59   ; los avisos
	ret			;6b5d
premio_parado:
	call rectangulo		;6b5e
	call da_al_contrario		;6b61
	call c,premio_cogido		;6b64
	call da_al_jugador		;6b67
	call c,premio_cogido		;6b6a
	dec (ix+01ch)		;6b6d   ; una cuenta suya
	ret nz			;6b70
	set 6,(ix+001h)		;6b71   ; y ahora cae
	res 7,(ix+001h)		;6b75   ; los avisos
	ret			;6b79
premio_cogido:
	ld a,(iy+000h)		;6b7a   ; el tipo; bit 5, ya preparado, del otro
	cp 033h		;6b7d   ; ni el jefe, ni sus focos, ni la bola
	ret z			;6b7f
	cp 035h		;6b80
	ret z			;6b82
	cp 03ah		;6b83
	ret z			;6b85
	set 2,(iy+001h)		;6b86   ; los avisos, del otro
	ld (iy+026h),032h		;6b8a   ; 0x32: es un premio
	ld a,016h		;6b8e   ; sonido 0x16: elegir o coger un premio
	call toca		;6b90
	ld (ix+01ch),040h		;6b93   ; una cuenta suya
	ld (ix+000h),03bh		;6b97   ; la ficha espera 64 cuadros, y mientras tanto no acaba el combate
	pop hl			;6b9b
	ret			;6b9c
nace_premio:		; Tipo 0x12
	ld hl,06e21h		;6b9d
	call pon_ficha		;6ba0
	call azar		;6ba3   ; cada vez mas lejos o mas cerca, al azar
	ld l,a			;6ba6
	ld h,000h		;6ba7
	add hl,hl			;6ba9
	add hl,hl			;6baa
	ld de,00200h		;6bab
	add hl,de			;6bae
	ld (ix+00ah),l		;6baf   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;6bb2   ; la velocidad en X
	ret			;6bb5
robot_estalla:		; Tipo 0x23: ocho explosiones alrededor
	bit 7,(ix+001h)		;6bb6   ; ya han salido todas
	jr nz,robot_estalla_fin		;6bba
	dec (ix+01ch)		;6bbc   ; una cuenta suya
	ret nz			;6bbf
	ld (ix+01ch),018h		;6bc0   ; una cada 24 cuadros
	xor a			;6bc4
	call busca_objeto		;6bc5
	ret c			;6bc8
	call copia_ficha		;6bc9
	call azar		;6bcc   ; a menos de ocho puntos del robot, al azar
	srl a		;6bcf
	srl a		;6bd1
	srl a		;6bd3
	srl a		;6bd5
	add a,(ix+005h)		;6bd7   ; la Y
	sub 008h		;6bda
	jr c,robot_estalla_x		;6bdc
	ld (iy+005h),a		;6bde   ; la Y, del otro
robot_estalla_x:
	call azar		;6be1
	srl a		;6be4
	srl a		;6be6
	srl a		;6be8
	srl a		;6bea
	add a,(ix+007h)		;6bec   ; la X
	sub 008h		;6bef
	jr c,robot_estalla_pon		;6bf1
	ld (iy+007h),a		;6bf3   ; la X, del otro
robot_estalla_pon:
	ld (iy+000h),017h		;6bf6   ; el tipo; bit 5, ya preparado, del otro
	dec (ix+01dh)		;6bfa   ; el angulo
	jp z,robot_estalla_espera		;6bfd
	ld a,(ix+01dh)		;6c00   ; el angulo
	cp 002h		;6c03   ; en las dos ultimas ya no se ve el robot
	ret nz			;6c05
	ld (ix+012h),000h		;6c06   ; cuales de sus cuatro sprites se ven
	ret			;6c0a
robot_estalla_espera:
	ld (ix+01dh),080h		;6c0b   ; 128 cuadros mas
	set 7,(ix+001h)		;6c0f   ; los avisos
	ret			;6c13
robot_estalla_fin:
	dec (ix+01dh)		;6c14   ; el angulo
	jp z,borra_ficha		;6c17
	ret			;6c1a
empieza_a_estallar:		; Tipo 3
	ld (ix+010h),000h		;6c1b   ; el alto
	ld (ix+011h),000h		;6c1f   ; el ancho
	ld (ix+01ch),018h		;6c23   ; una cuenta suya
	ld (ix+01dh),008h		;6c27   ; el angulo
	ld (ix+001h),000h		;6c2b   ; los avisos
	set 5,(ix+000h)		;6c2f   ; el tipo; bit 5, ya preparado
	ld a,0ffh		;6c33   ; no caen mas bombas
	ld (0e494h),a		;6c35   ; 0xFF, no caen bombas
	ret			;6c38
explosion:		; Tipo 0x36, la pequenia
	bit 7,(ix+001h)		;6c39   ; ya se ha visto entera
	jr z,explosion_paso		;6c3d
	dec (ix+01ch)		;6c3f   ; una cuenta suya
	jp z,borra_ficha		;6c42
	ret			;6c45
explosion_paso:
	dec (ix+013h)		;6c46   ; cuadros hasta el dibujo siguiente
	jp z,explosion_dibujo		;6c49
	ret			;6c4c
explosion_dibujo:
	ld (ix+013h),002h		;6c4d   ; cuadros hasta el dibujo siguiente
	ld a,(ix+016h)		;6c51   ; el dibujo de arriba a la izquierda
	add a,008h		;6c54   ; cuatro dibujos, dos cuadros cada uno
	cp 060h		;6c56
	ld (ix+016h),a		;6c58   ; el dibujo de arriba a la izquierda
	ret c			;6c5b
	set 7,(ix+001h)		;6c5c   ; los avisos
	ld (ix+012h),000h		;6c60   ; cuales de sus cuatro sprites se ven
	ld (ix+01ch),004h		;6c64   ; una cuenta suya
	ret			;6c68
nace_explosion:		; Tipo 0x16
	ld (ix+012h),001h		;6c69   ; cuales de sus cuatro sprites se ven
	ld (ix+013h),002h		;6c6d   ; cuadros hasta el dibujo siguiente
	ld (ix+016h),040h		;6c71   ; el dibujo de arriba a la izquierda
	ld (ix+01ah),005h		;6c75   ; el color del primer plano
	ld (ix+01bh),006h		;6c79   ; el color del segundo plano
	ld (ix+001h),000h		;6c7d   ; los avisos
	set 5,(ix+000h)		;6c81   ; el tipo; bit 5, ya preparado
	ld a,012h		;6c85   ; sonido 0x12: explosion pequena
	jp toca		;6c87
explosion_grande:		; Tipo 0x37
	dec (ix+013h)		;6c8a   ; cuadros hasta el dibujo siguiente
	jp z,explosion_grande_dibujo		;6c8d
	ret			;6c90
explosion_grande_dibujo:
	ld (ix+013h),002h		;6c91   ; cuadros hasta el dibujo siguiente
	ld a,(ix+016h)		;6c95   ; el dibujo de arriba a la izquierda
	add a,008h		;6c98
	cp 060h		;6c9a
	jr c,explosion_grande_pon		;6c9c
	ld a,040h		;6c9e
explosion_grande_pon:
	ld (ix+016h),a		;6ca0   ; el dibujo de arriba a la izquierda
	ld (ix+017h),a		;6ca3   ; el de arriba a la derecha
	ld (ix+018h),a		;6ca6   ; el de abajo a la izquierda
	ld (ix+019h),a		;6ca9   ; el de abajo a la derecha
	ret c			;6cac
	ld a,(ix+012h)		;6cad   ; y va cambiando cuales de sus cuatro sprites se ven
	rrca			;6cb0
	ld (ix+012h),a		;6cb1   ; cuales de sus cuatro sprites se ven
	cp 029h		;6cb4   ; ha dado la vuelta: se acabo
	jp z,explosion_grande_fin		;6cb6
	ret			;6cb9
explosion_grande_fin:
	ld (ix+01ch),020h		;6cba   ; una cuenta suya
	ld (ix+000h),03bh		;6cbe   ; el tipo; bit 5, ya preparado
	call azar		;6cc2
	cp 0e0h		;6cc5   ; una de cada ocho
	ret c			;6cc7
	ld (ix+000h),012h		;6cc8   ; deja un premio
	ret			;6ccc
nace_explosion_grande:		; Tipo 0x17
	ld (ix+012h),029h		;6ccd   ; cuales de sus cuatro sprites se ven
	ld (ix+013h),002h		;6cd1   ; cuadros hasta el dibujo siguiente
	ld (ix+016h),040h		;6cd5   ; el dibujo de arriba a la izquierda
	ld (ix+017h),040h		;6cd9   ; el de arriba a la derecha
	ld (ix+018h),040h		;6cdd   ; el de abajo a la izquierda
	ld (ix+019h),040h		;6ce1   ; el de abajo a la derecha
	ld (ix+01ah),005h		;6ce5   ; el color del primer plano
	ld (ix+01bh),006h		;6ce9   ; el color del segundo plano
	set 5,(ix+000h)		;6ced   ; el tipo; bit 5, ya preparado
	ld a,015h		;6cf1   ; sonido 0x15: explosion grande
	jp toca		;6cf3
espera_y_borra:		; Tipo 0x3B: un hueco ocupado
	ld (ix+012h),000h		;6cf6   ; cuales de sus cuatro sprites se ven
	dec (ix+01ch)		;6cfa   ; una cuenta suya
	jp z,borra_ficha		;6cfd
	ret			;6d00

; ----------------------------------------------------------------------
; DATOS fichas_de_los_tiros: Los cuatro del jugador y los cuatro del contrario
;   0x6d01..0x6e01  (256 bytes)
DATA_fichas_de_los_tiros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,0feh,000h,000h,000h,000h,000h,000h	; 6d01  ................
	defb 00ch,00ch,001h,000h,000h,000h,068h,000h,000h,000h,003h,007h,000h,000h,000h,010h	; 6d11  ......h.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a8h,0fdh,000h,000h,000h,000h	; 6d21  ................
	defb 00ch,00ch,001h,000h,000h,000h,068h,000h,000h,000h,003h,007h,000h,000h,000h,00ch	; 6d31  ......h.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,09ch,0ffh,000h,000h,000h,000h	; 6d41  ................
	defb 00ch,00ch,001h,000h,000h,000h,068h,000h,000h,000h,003h,007h,000h,0c0h,0f8h,008h	; 6d51  ......h.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,070h,0feh,000h,000h,000h,000h	; 6d61  ..........p.....
	defb 00ch,00ch,001h,000h,000h,000h,068h,000h,000h,000h,003h,007h,000h,0c0h,0f8h,00ch	; 6d71  ......h.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,0feh,000h,000h,000h,000h,000h,000h	; 6d81  ................
	defb 00ch,00ch,001h,000h,000h,000h,068h,000h,000h,000h,004h,007h,000h,000h,000h,010h	; 6d91  ......h.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a8h,0fdh,000h,000h,000h,000h	; 6da1  ................
	defb 00ch,00ch,001h,000h,000h,000h,068h,000h,000h,000h,004h,007h,000h,000h,000h,00ch	; 6db1  ......h.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,09ch,0ffh,000h,000h,000h,000h	; 6dc1  ................
	defb 00ch,00ch,001h,000h,000h,000h,068h,000h,000h,000h,004h,007h,000h,0c0h,0f8h,008h	; 6dd1  ......h.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,070h,0feh,000h,000h,000h,000h	; 6de1  ..........p.....
	defb 00ch,00ch,001h,000h,000h,000h,068h,000h,000h,000h,004h,007h,000h,0c0h,0f8h,00ch	; 6df1  ......h.........

; ----------------------------------------------------------------------
; DATOS ficha_de_la_bomba: 32 bytes
;   0x6e01..0x6e21  (32 bytes)
DATA_ficha_de_la_bomba:
	defb 030h,000h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e01  0.... ..........
	defb 00ch,00ch,001h,000h,000h,000h,0b0h,000h,000h,000h,001h,004h,000h,000h,000h,000h	; 6e11  ................

; ----------------------------------------------------------------------
; DATOS ficha_del_premio: 32 bytes
;   0x6e21..0x6e41  (32 bytes)
DATA_ficha_del_premio:
	defb 032h,000h,000h,000h,000h,048h,000h,000h,000h,0feh,000h,002h,000h,000h,000h,000h	; 6e21  2....H..........
	defb 008h,00ch,001h,000h,000h,000h,0e8h,000h,000h,000h,007h,006h,000h,000h,000h,000h	; 6e31  ................

; ======================================================================
; CODIGO 0x6e41..0x6e5e  (29 bytes)
; ======================================================================


seno_y_coseno:		; HL y DE, de los dieciseis angulos
	ld l,(ix+003h)		;6e41   ; el coseno
	sla l		;6e44
	sla l		;6e46
	ld h,000h		;6e48
	ld de,06e5eh		;6e4a
	add hl,de			;6e4d
	push hl			;6e4e
	pop iy		;6e4f
	ld l,(iy+000h)		;6e51   ; el seno
	ld h,(iy+001h)		;6e54   ; el seno
	ld e,(iy+002h)		;6e57   ; el coseno
	ld d,(iy+003h)		;6e5a   ; el coseno
	ret			;6e5d

; ----------------------------------------------------------------------
; DATOS senos: Dieciseis angulos: seno y coseno por 256
;   0x6e5e..0x6e9e  (64 bytes)
DATA_senos:
	defw 00000h,00100h	; 6e5e
	defw 00060h,000ech	; 6e62
	defw 000b5h,000b5h	; 6e66
	defw 000ech,00060h	; 6e6a
	defw 00100h,00000h	; 6e6e
	defw 000ech,0ffa0h	; 6e72
	defw 000b5h,0ff4bh	; 6e76
	defw 00060h,0ff14h	; 6e7a
	defw 00000h,0ff00h	; 6e7e
	defw 0ffa0h,0ff14h	; 6e82
	defw 0ff4bh,0ff4bh	; 6e86
	defw 0ff14h,0ffa0h	; 6e8a
	defw 0ff00h,00000h	; 6e8e
	defw 0ff14h,00060h	; 6e92
	defw 0ff4bh,000b5h	; 6e96
	defw 0ffa0h,000ech	; 6e9a

; ======================================================================
; CODIGO 0x6e9e..0x6f5b  (189 bytes)
; ======================================================================


pon_ficha:		; 32 bytes de HL a la ficha IX
	push ix		;6e9e
	pop de			;6ea0
	ld bc,00020h		;6ea1
	ldir		;6ea4
	ret			;6ea6
copia_ficha:		; De la ficha IX a la de HL
	ex de,hl			;6ea7   ; a donde
	push ix		;6ea8   ; desde IX
	pop hl			;6eaa
	ld bc,00020h		;6eab
	ldir		;6eae   ; los 32 bytes
	ret			;6eb0

; ----------------------------------------------------------------------
; El gusano, la bola de las torretas y el ultimo jefe
; ----------------------------------------------------------------------
gusano:		; Tipo 0x39
	dec (ix+013h)		;6eb1   ; cuadros hasta el dibujo siguiente
	call z,gusano_mitad		;6eb4   ; mueve las dos mitades por turnos
	ld a,(ix+013h)		;6eb7   ; cuadros hasta el dibujo siguiente
	cp 008h		;6eba
	call z,gusano_otra_mitad		;6ebc
	call avanza		;6ebf   ; avanza sin parar hacia la izquierda
	call c,gusano_borde		;6ec2
	call da_al_jugador		;6ec5   ; toca al jugador
	call c,gusano_toca		;6ec8
	call da_a_un_tiro_mio		;6ecb   ; le da un tiro
	call c,gusano_tiro		;6ece
	ld l,(ix+008h)		;6ed1   ; la velocidad en Y, la fraccion
	ld h,(ix+009h)		;6ed4   ; la velocidad en Y
	ld de,00020h		;6ed7
	add hl,de			;6eda
	ld (ix+008h),l		;6edb   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;6ede   ; la velocidad en Y
	ret			;6ee1
gusano_mitad:
	ld (ix+013h),010h		;6ee2   ; cuadros hasta el dibujo siguiente
	ld a,(ix+016h)		;6ee6   ; el dibujo de arriba a la izquierda
	xor 010h		;6ee9
	ld (ix+016h),a		;6eeb   ; el dibujo de arriba a la izquierda
	ret			;6eee
gusano_otra_mitad:
	ld a,(ix+017h)		;6eef   ; el de arriba a la derecha
	xor 010h		;6ef2
	ld (ix+017h),a		;6ef4   ; el de arriba a la derecha
	ret			;6ef7
gusano_borde:
	bit 7,(ix+002h)		;6ef8   ; que toca: 6, el suelo; 7, un lado; 2 y 3, por donde le han dado
	jr z,gusano_bota		;6efc
	pop hl			;6efe
	jp borra_ficha		;6eff   ; por el lado se marcha, y sale el siguiente de la lista
gusano_bota:
	push hl			;6f02
	push de			;6f03
	ld e,(ix+008h)		;6f04   ; la velocidad en Y, la fraccion
	ld d,(ix+009h)		;6f07   ; la velocidad en Y
	ld hl,0ff00h		;6f0a
	sbc hl,de		;6f0d   ; cuanto mas deprisa cae, mas salta
	sra h		;6f0f
	rr l		;6f11
	ld (ix+008h),l		;6f13   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;6f16   ; la velocidad en Y
	pop de			;6f19
	pop hl			;6f1a
	ret			;6f1b
gusano_tiro:
	ld (iy+000h),016h		;6f1c   ; el tipo; bit 5, ya preparado, del otro
	jp gusano_herido		;6f20
gusano_toca:
	set 2,(iy+001h)		;6f23   ; los avisos, del otro
	ld (iy+026h),039h		;6f27   ; 0x39: empuja y ademas quita 16
	ld (iy+027h),010h		;6f2b   ; cuanto le quita, del otro
gusano_herido:
	ld (ix+008h),000h		;6f2f   ; la velocidad en Y, la fraccion
	ld (ix+009h),0feh		;6f33   ; salta
	ld a,(ix+030h)		;6f37   ; la vida
	sub 008h		;6f3a   ; ocho menos de los 32 que tiene
	ld (ix+030h),a		;6f3c   ; la vida
	ret nc			;6f3f
	ld (ix+030h),000h		;6f40   ; la vida
	pop hl			;6f44
	jp estalla		;6f45
nace_gusano:		; Tipo 0x19
	ld hl,06f5bh		;6f48
	call pon_ficha		;6f4b
	ld (ix+030h),020h		;6f4e   ; la vida
	ld (ix+031h),000h		;6f52   ; el combustible
	ld (ix+032h),000h		;6f56   ; la experiencia
	ret			;6f5a

; ----------------------------------------------------------------------
; DATOS ficha_del_gusano: 32 bytes
;   0x6f5b..0x6f7b  (32 bytes)
DATA_ficha_del_gusano:
	defb 039h,000h,000h,000h,000h,040h,000h,0e0h,000h,0ffh,0c0h,0ffh,000h,000h,000h,000h	; 6f5b  9....@..........
	defb 00eh,01ch,003h,010h,0c0h,0c8h,0c0h,0c8h,000h,000h,001h,006h,008h,000h,000h,020h	; 6f6b  ............... 

; ======================================================================
; CODIGO 0x6f7b..0x7003  (136 bytes)
; ======================================================================


bola:		; Tipo 0x3A
	ld l,(ix+00eh)		;6f7b   ; la velocidad del centro en X, la fraccion
	ld h,(ix+00fh)		;6f7e   ; la velocidad del centro en X
	dec hl			;6f81   ; 4.096 cuadros: si no la rompen antes, estalla sola
	ld (ix+00eh),l		;6f82   ; la velocidad del centro en X, la fraccion
	ld (ix+00fh),h		;6f85   ; la velocidad del centro en X
	ld a,l			;6f88
	or h			;6f89
	call z,tiro_da		;6f8a
	ld a,(0e100h)		;6f8d   ; los cuatro tiros del contrario
	or a			;6f90
	call z,bola_torretas		;6f91   ; cuando no quedan torretas suelta otras cuatro
	bit 2,(ix+001h)		;6f94   ; los avisos
	call nz,bola_golpe		;6f98   ; le han dado
	call avanza		;6f9b
	call sube_y_baja		;6f9e   ; sube y baja
	sra h		;6fa1
	rr l		;6fa3
	ld (ix+008h),l		;6fa5   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;6fa8   ; la velocidad en Y
	ld a,(ix+007h)		;6fab   ; la X
	cp 040h		;6fae   ; entre X = 64
	jr nc,bola_derecha		;6fb0
	ld (ix+00bh),001h		;6fb2   ; la velocidad en X
	ret			;6fb6
bola_derecha:
	cp 0c0h		;6fb7   ; y X = 192
	ret c			;6fb9
	ld (ix+00bh),0ffh		;6fba   ; la velocidad en X
	ret			;6fbe
bola_torretas:
	ld a,01bh		;6fbf
	ld (0e100h),a		;6fc1   ; los cuatro tiros del contrario
	ld (0e120h),a		;6fc4   ; las cuatro fichas de tiros del contrario
	ld (0e140h),a		;6fc7   ; el tercer tiro del contrario
	ld (0e160h),a		;6fca   ; el cuarto tiro del contrario, o su mitad
	ret			;6fcd
bola_golpe:
	res 2,(ix+001h)		;6fce   ; los avisos
	ld a,(ix+026h)		;6fd2   ; que le ha dado
	ld (ix+026h),000h		;6fd5   ; que le ha dado
	cp 028h		;6fd9   ; solo valen los cuatro tiros del jugador
	ret c			;6fdb
	cp 02ch		;6fdc
	ret nc			;6fde
	ld a,(ix+030h)		;6fdf   ; la vida
	sub 008h		;6fe2   ; ocho de los 32 que tiene
	ld (ix+030h),a		;6fe4   ; la vida
	ret nc			;6fe7
	ld (ix+030h),000h		;6fe8   ; la vida
	pop hl			;6fec
	jp estalla		;6fed
nace_bola:		; Tipo 0x1A
	ld hl,07003h		;6ff0
	call pon_ficha		;6ff3
	ld (ix+030h),020h		;6ff6   ; la vida
	ld (ix+031h),000h		;6ffa   ; el combustible
	ld (ix+032h),000h		;6ffe   ; la experiencia
	ret			;7002

; ----------------------------------------------------------------------
; DATOS ficha_de_la_bola: 32 bytes
;   0x7003..0x7023  (32 bytes)
DATA_ficha_de_la_bola:
	defb 03ah,000h,000h,000h,000h,040h,000h,078h,000h,000h,000h,0ffh,000h,000h,000h,010h	; 7003  :....@.x........
	defb 00ch,00ch,001h,000h,000h,000h,0b8h,000h,000h,000h,001h,006h,020h,000h,0fch,000h	; 7013  ............ ...

; ======================================================================
; CODIGO 0x7023..0x7038  (21 bytes)
; ======================================================================


nace_torreta:		; Tipo 0x1B: se queda en una bala que acelera hacia el jugador
	ld hl,07038h		;7023
	call pon_ficha		;7026
	ld a,(0e0c5h)		;7029   ; sale de la bola
	ld (ix+005h),a		;702c   ; la Y
	ld a,(0e0c7h)		;702f   ; la X del contrario
	ld (ix+007h),a		;7032   ; la X
	jp apunta_bala		;7035

; ----------------------------------------------------------------------
; DATOS ficha_de_la_torreta: 32 bytes
;   0x7038..0x7058  (32 bytes)
DATA_ficha_de_la_torreta:
	defb 038h,000h,000h,000h,000h,000h,000h,000h,000h,0feh,000h,000h,010h,000h,000h,000h	; 7038  8...............
	defb 004h,004h,001h,000h,000h,000h,0e0h,000h,000h,000h,001h,006h,000h,000h,000h,010h	; 7048  ................

; ======================================================================
; CODIGO 0x7058..0x717b  (291 bytes)
; ======================================================================


jefe:		; Tipo 0x33. Una cuenta de 256 cuadros, hacia atras
	bit 0,(ix+02eh)		;7058   ; los dos primeros pasos son fundidos
	jp nz,jefe_aparece		;705c
	bit 1,(ix+02eh)		;705f   ; los fundidos del jefe
	jp nz,jefe_aparecido		;7063
	dec (ix+022h)		;7066   ; la cuenta
	ld a,(ix+022h)		;7069   ; lo que se pulsa
	cp 000h		;706c   ; 0: se cambia de sitio y abre el ojo
	jp z,jefe_empieza_a_abrir		;706e
	cp 060h		;7071   ; 96: la cierra
	jp z,jefe_empieza_a_cerrar		;7073
	call jefe_abre		;7076
	call jefe_cierra		;7079
	bit 2,(ix+001h)		;707c   ; los avisos
	jp nz,jefe_golpe		;7080
	ld a,(ix+022h)		;7083   ; de 255 a 192 se le puede dar
	ld (ix+010h),000h		;7086   ; si no, no ocupa nada
	cp 0c0h		;708a
	ret c			;708c
	ld (ix+010h),008h		;708d   ; el alto
	cp 0e0h		;7091
	jp z,jefe_rayo		;7093   ; a los 224, un rayo
	and 007h		;7096
	jp z,jefe_bala		;7098   ; y cada ocho, una bala
	ret			;709b
jefe_aparece:
	ld a,(0e424h)		;709c   ; el fundido: 1 enciende, 0xFF apaga, 0 parado
	or a			;709f
	ret nz			;70a0
	res 0,(ix+02eh)		;70a1   ; los fundidos del jefe
	set 1,(ix+02eh)		;70a5   ; los fundidos del jefe
	ld hl,0bc70h		;70a9   ; los colores del jefe, del 4 al 15
	ld bc,0040ch		;70ac
	jp enciende_algunos		;70af
jefe_aparecido:
	ld a,(0e424h)		;70b2   ; el fundido: 1 enciende, 0xFF apaga, 0 parado
	or a			;70b5
	ret nz			;70b6
	res 1,(ix+02eh)		;70b7   ; los fundidos del jefe
	ret			;70bb
jefe_golpe:
	res 2,(ix+001h)		;70bc   ; los avisos
	ld b,(ix+026h)		;70c0   ; que le ha dado
	ld (ix+026h),000h		;70c3   ; que le ha dado
	ld a,(ix+030h)		;70c7   ; la vida
	sub 002h		;70ca   ; dos de 255, sea lo que sea lo que le de
	ld (ix+030h),a		;70cc   ; la vida
	ret nc			;70cf
	ld (ix+000h),001h		;70d0   ; el final
	ld hl,0e0e0h		;70d4   ; todas las fichas de detras, a cero
	ld de,0e0e1h		;70d7
	ld bc,0021fh		;70da
	ld (hl),000h		;70dd
	ldir		;70df
	ret			;70e1
jefe_abre:		; El ojo, en cuatro dibujos
	bit 7,(ix+001h)		;70e2   ; los avisos
	ret z			;70e6
	dec (ix+01dh)		;70e7   ; el angulo
	jp z,jefe_abre_paso		;70ea
	ret			;70ed
jefe_abre_paso:
	ld (ix+01dh),008h		;70ee   ; el angulo
	ld a,(ix+01ch)		;70f2   ; una cuenta suya
	sub 018h		;70f5   ; 24 puntos a la izquierda: el dibujo de al lado
	cp 018h		;70f7
	jp z,jefe_abierto		;70f9
	ld (ix+01ch),a		;70fc   ; una cuenta suya
	ld e,a			;70ff
	ld d,000h		;7100
	ld hl,073eeh		;7102   ; la orden del VDP: copia de otra pagina
	jp tapa_o_destapa		;7105
jefe_abierto:
	res 7,(ix+001h)		;7108   ; los avisos
	ret			;710c
jefe_empieza_a_abrir:
	ld (ix+01ch),078h		;710d   ; una cuenta suya
	ld (ix+01dh),008h		;7111   ; el angulo
	set 7,(ix+001h)		;7115   ; los avisos
	jp jefe_cambia_de_sitio		;7119
jefe_cierra:
	bit 6,(ix+001h)		;711c   ; los avisos
	ret z			;7120
	dec (ix+01dh)		;7121   ; el angulo
	jp z,jefe_cierra_paso		;7124
	ret			;7127
jefe_cierra_paso:
	ld (ix+01dh),008h		;7128   ; el angulo
	ld a,(ix+01ch)		;712c   ; una cuenta suya
	add a,018h		;712f
	cp 078h		;7131
	jp z,jefe_cerrado		;7133
	ld (ix+01ch),a		;7136   ; una cuenta suya
	ld e,a			;7139
	ld d,000h		;713a
	ld hl,073eeh		;713c
	jp tapa_o_destapa		;713f
jefe_cerrado:
	res 6,(ix+001h)		;7142   ; los avisos
	jp jefe_se_apaga		;7146
jefe_empieza_a_cerrar:
	ld (ix+01ch),018h		;7149   ; una cuenta suya
	ld (ix+01dh),008h		;714d   ; el angulo
	set 6,(ix+001h)		;7151   ; los avisos
	ret			;7155
jefe_cambia_de_sitio:
	call azar		;7156
	and 003h		;7159   ; uno de cuatro
	add a,a			;715b
	ld (ix+00fh),a		;715c   ; la velocidad del centro en X
	ld hl,0bc70h		;715f
	ld bc,00408h		;7162   ; ocho colores, del 4 al 11
	call enciende_algunos		;7165
	ld l,(ix+00fh)		;7168   ; la velocidad del centro en X
	ld h,000h		;716b
	ld de,0717bh		;716d
	add hl,de			;7170
	ld e,(hl)			;7171
	inc hl			;7172
	ld d,(hl)			;7173
	ld (ix+005h),e		;7174   ; la Y
	ld (ix+007h),d		;7177   ; la X
	ret			;717a

; ----------------------------------------------------------------------
; DATOS sitios_del_jefe: Cuatro parejas de Y y X, tres sitios: los de los
;   focos
;   0x717b..0x7183  (8 bytes)
DATA_sitios_del_jefe:
	defb 06ah,0deh	; 717b
	defb 082h,0aeh	; 717d
	defb 06ah,0deh	; 717f
	defb 082h,0d6h	; 7181

; ======================================================================
; CODIGO 0x7183..0x71c9  (70 bytes)
; ======================================================================


jefe_se_apaga:
	ld bc,00408h		;7183
	jp apaga_algunos		;7186
jefe_bala:
	xor a			;7189
	call busca_objeto		;718a
	ret c			;718d
	ld (hl),018h		;718e   ; tipo 0x18
	ret			;7190
jefe_rayo:
	xor a			;7191
	call busca_tiro_suyo		;7192
	ret c			;7195
	ld (hl),014h		;7196   ; tipo 0x14
	ret			;7198
nace_jefe:		; Tipo 0x13
	ld hl,071c9h		;7199   ; dos fichas: el jefe
	ld de,0e0c0h		;719c   ; el tipo del contrario
	ld bc,00020h		;719f
	ldir		;71a2
	ld hl,071e9h		;71a4   ; y sus tres focos
	ld de,0e180h		;71a7   ; los doce objetos
	ld bc,00020h		;71aa
	ldir		;71ad
	set 0,(ix+02eh)		;71af   ; los fundidos del jefe
	ld (ix+022h),060h		;71b3   ; lo que se pulsa
	ld (ix+030h),0ffh		;71b7   ; 255 de vida
	ld (ix+031h),0ffh		;71bb   ; el combustible
	ld (ix+032h),0ffh		;71bf   ; la experiencia
	ld bc,00808h		;71c3
	jp apaga_algunos		;71c6

; ----------------------------------------------------------------------
; DATOS fichas_del_jefe: El jefe y sus focos
;   0x71c9..0x7209  (64 bytes)
DATA_fichas_del_jefe:
	defb 033h,000h,000h,000h,000h,068h,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; 71c9  3....h..........
	defb 020h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,008h,000h	; 71d9   ...............
	defb 035h,000h,000h,000h,000h,000h,000h,0bch,000h,000h,000h,000h,000h,000h,000h,000h	; 71e9  5...............
	defb 090h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71f9  ................

; ======================================================================
; CODIGO 0x7209..0x7324  (283 bytes)
; ======================================================================


focos:		; Tipo 0x35: los tres de abajo. Siguen la cuenta del jefe
	ld a,(0e0e2h)		;7209   ; la cuenta del jefe
	cp 0e0h		;720c   ; a los 224 se abren
	jp z,focos_empiezan_a_abrir		;720e
	cp 080h		;7211   ; a los 128 se cierran
	jp z,focos_empiezan_a_cerrar		;7213
	call focos_abren		;7216
	call focos_cierran		;7219
	call rectangulo		;721c
	call da_al_jugador		;721f
	jp c,focos_tocan		;7222
	ret			;7225
focos_tocan:
	set 2,(iy+001h)		;7226   ; los avisos, del otro
	ld (iy+026h),027h		;722a   ; como si fuera otro robot: empuja y no quita vida
	ld a,00eh		;722e   ; sonido 0x0E: disparo o golpe
	jp toca		;7230
focos_abren:
	bit 7,(ix+001h)		;7233   ; los avisos
	ret z			;7237
	dec (ix+01dh)		;7238   ; el angulo
	jp z,focos_abren_paso		;723b
	ret			;723e
focos_abren_paso:
	ld (ix+01dh),008h		;723f   ; el angulo
	ld a,(ix+01ch)		;7243   ; una cuenta suya
	sub 010h		;7246   ; 16 puntos a la izquierda
	cp 0f0h		;7248
	jp z,focos_abiertos		;724a
	ld (ix+01ch),a		;724d   ; una cuenta suya
	ld e,a			;7250
	ld d,000h		;7251
	ld hl,073fbh		;7253   ; tres trozos de la pantalla
	call tapa_o_destapa		;7256
	ld hl,07408h		;7259
	call tapa_o_destapa		;725c
	ld hl,07415h		;725f
	jp tapa_o_destapa		;7262
focos_abiertos:
	res 7,(ix+001h)		;7265   ; los avisos
	ret			;7269
focos_empiezan_a_abrir:
	ld (ix+01ch),030h		;726a   ; una cuenta suya
	ld (ix+01dh),008h		;726e   ; el angulo
	set 7,(ix+001h)		;7272   ; los avisos
	ret			;7276
focos_cierran:
	bit 6,(ix+001h)		;7277   ; los avisos
	ret z			;727b
	dec (ix+01dh)		;727c   ; el angulo
	jp z,focos_cierran_paso		;727f
	ret			;7282
focos_cierran_paso:
	ld (ix+01dh),008h		;7283   ; el angulo
	ld a,(ix+01ch)		;7287   ; una cuenta suya
	add a,010h		;728a
	cp 030h		;728c
	jp z,focos_cerrados		;728e
	ld (ix+01ch),a		;7291   ; una cuenta suya
	ld e,a			;7294
	ld d,000h		;7295
	ld hl,073fbh		;7297
	call tapa_o_destapa		;729a
	ld hl,07408h		;729d
	call tapa_o_destapa		;72a0
	ld hl,07415h		;72a3
	jp tapa_o_destapa		;72a6
focos_cerrados:
	res 6,(ix+001h)		;72a9   ; los avisos
	ret			;72ad
focos_empiezan_a_cerrar:
	ld (ix+01ch),0f0h		;72ae   ; una cuenta suya
	ld (ix+01dh),008h		;72b2   ; el angulo
	set 6,(ix+001h)		;72b6   ; los avisos
	ret			;72ba
bala_del_jefe:		; Tipo 0x38: cada vez mas deprisa
	ld l,(ix+008h)		;72bb   ; la velocidad en Y, la fraccion
	ld h,(ix+009h)		;72be   ; la velocidad en Y
	ld e,(ix+00ch)		;72c1   ; la velocidad del centro, la fraccion
	ld d,(ix+00dh)		;72c4   ; la velocidad del centro
	add hl,de			;72c7
	ld (ix+008h),l		;72c8   ; la velocidad en Y, la fraccion
	ld (ix+009h),h		;72cb   ; la velocidad en Y
	call avanza		;72ce
	jp c,borra_ficha		;72d1
	call da_al_jugador		;72d4
	call c,tiro_da		;72d7
	ret			;72da
nace_bala_del_jefe:		; Tipo 0x18
	ld hl,0732eh		;72db
	call pon_ficha		;72de
	call azar		;72e1   ; de uno de cinco sitios
	ld l,a			;72e4
	ld h,000h		;72e5
	add hl,hl			;72e7
	add hl,hl			;72e8
	ld e,a			;72e9
	ld d,000h		;72ea
	add hl,de			;72ec
	ld a,h			;72ed
	add a,a			;72ee
	ld l,a			;72ef
	ld h,000h		;72f0
	ld de,07324h		;72f2
	add hl,de			;72f5
	ld e,(hl)			;72f6
	inc hl			;72f7
	ld d,(hl)			;72f8
	ld (ix+005h),e		;72f9   ; la Y
	ld (ix+007h),d		;72fc   ; la X
apunta_bala:
	ld hl,(0e007h)		;72ff   ; la X del jugador
	ld e,(ix+007h)		;7302   ; la X
	ld h,000h		;7305
	ld d,h			;7307
	or a			;7308
	sbc hl,de		;7309   ; hacia el jugador
	add hl,hl			;730b
	call azar		;730c   ; mas o menos: una parte al azar
	ld e,a			;730f
	bit 7,e		;7310
	jr z,apunta_bala_pon		;7312
	ld d,0ffh		;7314
apunta_bala_pon:
	or a			;7316
	sbc hl,de		;7317
	ld (ix+00ah),l		;7319   ; la velocidad en X, la fraccion
	ld (ix+00bh),h		;731c   ; la velocidad en X
	set 5,(ix+000h)		;731f   ; el tipo; bit 5, ya preparado
	ret			;7323

; ----------------------------------------------------------------------
; DATOS sitios_de_las_balas: Cinco parejas de Y y X
;   0x7324..0x732e  (10 bytes)
DATA_sitios_de_las_balas:
	defb 050h,0aeh	; 7324
	defb 03eh,0aeh	; 7326
	defb 03ah,0c8h	; 7328
	defb 034h,0d8h	; 732a
	defb 04eh,0dah	; 732c

; ----------------------------------------------------------------------
; DATOS ficha_de_la_bala: 32 bytes
;   0x732e..0x734e  (32 bytes)
DATA_ficha_de_la_bala:
	defb 038h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,008h,000h,000h,000h	; 732e  8...............
	defb 004h,004h,001h,000h,000h,000h,0e0h,000h,000h,000h,001h,006h,000h,000h,000h,008h	; 733e  ................

; ======================================================================
; CODIGO 0x734e..0x73ee  (160 bytes)
; ======================================================================


jefe_cae:		; Tipo 0x21: 128 cuadros y cuatro explosiones
	dec (ix+01ch)		;734e   ; una cuenta suya
	jp z,jefe_cae_ultima		;7351
	ld a,(ix+01ch)		;7354   ; una cuenta suya
	cp 060h		;7357   ; a los 96, la primera
	jp z,jefe_cae_primera		;7359
	cp 040h		;735c
	jp z,jefe_cae_segunda		;735e
	cp 020h		;7361
	jp z,jefe_cae_tercera		;7363
	ret			;7366
jefe_cae_ultima:
	ld (ix+000h),003h		;7367   ; tipo 3: como un robot
	ld (ix+005h),050h		;736b   ; la Y
	ld (ix+007h),0bch		;736f   ; la X
	ld hl,07422h		;7373   ; y tapa el dibujo que hay debajo
	ld de,00090h		;7376
	jp tapa_o_destapa		;7379
jefe_cae_primera:
	xor a			;737c
	call busca_tiro_suyo		;737d
	ret c			;7380
	ld (hl),003h		;7381
	ld (iy+005h),080h		;7383   ; la Y, del otro
	ld (iy+007h),0b0h		;7387   ; la X, del otro
	ld hl,0742fh		;738b
	ld de,00078h		;738e
	jp tapa_o_destapa		;7391
jefe_cae_segunda:
	xor a			;7394
	call busca_tiro_suyo		;7395
	ret c			;7398
	ld (hl),003h		;7399
	ld (iy+005h),068h		;739b   ; la Y, del otro
	ld (iy+007h),0e0h		;739f   ; la X, del otro
	ld hl,0743ch		;73a3
	ld de,00078h		;73a6
	jp tapa_o_destapa		;73a9
jefe_cae_tercera:
	xor a			;73ac
	call busca_tiro_suyo		;73ad
	ret c			;73b0
	ld (hl),003h		;73b1
	ld (iy+005h),080h		;73b3   ; la Y, del otro
	ld (iy+007h),0d8h		;73b7   ; la X, del otro
	ld hl,07449h		;73bb
	ld de,00078h		;73be
	jp tapa_o_destapa		;73c1
jefe_empieza_a_caer:		; Tipo 1
	ld hl,0e0c0h		;73c4   ; todo, menos el jugador, a cero
	ld de,0e0c1h		;73c7   ; los avisos del contrario
	ld bc,0023fh		;73ca
	ld (hl),000h		;73cd
	ldir		;73cf
	ld a,021h		;73d1
	ld (0e0c0h),a		;73d3   ; el tipo del contrario
	ld a,080h		;73d6   ; 128 cuadros
	ld (0e0dch),a		;73d8   ; la cuenta de la caida
	ret			;73db
tapa_o_destapa:		; Una orden del VDP de la tabla HL, con la X de origen en DE
	push de			;73dc
	ld (0e508h),de		;73dd   ; la orden del VDP
	ld de,0e50ah		;73e1   ; la Y de origen
	ld bc,0000dh		;73e4
	ldir		;73e7
	call manda_orden		;73e9
	pop de			;73ec
	ret			;73ed

; ----------------------------------------------------------------------
; DATOS ordenes_del_jefe: Ocho ordenes del VDP de trece bytes: el ojo, los
;   tres focos y los cuatro trozos que lo tapan
;   0x73ee..0x7456  (104 bytes)
DATA_ordenes_del_jefe:
	defb 000h,001h,0c0h,000h,050h,000h,018h,000h,018h,000h,000h,000h,0d0h	; 73ee  ....P........
	defb 000h,001h,0b0h,000h,080h,000h,010h,000h,018h,000h,000h,000h,0d0h	; 73fb  .............
	defb 000h,001h,0e0h,000h,068h,000h,010h,000h,018h,000h,000h,000h,0d0h	; 7408  ....h........
	defb 000h,001h,0d8h,000h,080h,000h,010h,000h,018h,000h,000h,000h,0d0h	; 7415  .............
	defb 000h,001h,0c0h,000h,050h,000h,018h,000h,028h,000h,000h,000h,0d0h	; 7422  ....P...(....
	defb 000h,001h,0b0h,000h,080h,000h,018h,000h,018h,000h,000h,000h,0d0h	; 742f  .............
	defb 000h,001h,0e0h,000h,068h,000h,018h,000h,018h,000h,000h,000h,0d0h	; 743c  ....h........
	defb 000h,001h,0d8h,000h,080h,000h,018h,000h,018h,000h,000h,000h,0d0h	; 7449  .............

; ======================================================================
; CODIGO 0x7456..0x7487  (49 bytes)
; ======================================================================


dibuja_jefe:		; 22 x 5 casillas, en la pagina que no se ve
	ld a,004h		;7456   ; el banco de los dibujos del jefe
	call pon_banco		;7458
	ld hl,08000h		;745b   ; la linea 256
	ld de,07487h		;745e   ; que casillas son
	ld c,005h		;7461
dibuja_jefe_fila:
	ld b,016h		;7463
dibuja_jefe_casilla:
	push de			;7465   ; guarda la tabla y la cuenta
	push bc			;7466
	ex de,hl			;7467
	ld l,(hl)			;7468   ; el numero de la casilla
	ld h,000h		;7469
	ld bc,00486h		;746b   ; las suyas empiezan en la 0x486 del banco 4
	add hl,bc			;746e   ; 32 bytes por casilla
	add hl,hl			;746f
	add hl,hl			;7470
	add hl,hl			;7471
	add hl,hl			;7472
	add hl,hl			;7473
	ex de,hl			;7474
	call casilla_normal		;7475   ; la pone
	pop bc			;7478
	pop de			;7479
	inc de			;747a   ; la siguiente
	djnz dibuja_jefe_casilla		;747b   ; 22 por fila
	push de			;747d
	ld de,003a8h		;747e   ; a la fila siguiente
	add hl,de			;7481
	pop de			;7482
	dec c			;7483
	jr nz,dibuja_jefe_fila		;7484   ; cinco filas
	ret			;7486

; ----------------------------------------------------------------------
; DATOS dibujo_del_jefe: 22 x 5 casillas; las suyas empiezan en la 0x486 del
;   banco 4
;   0x7487..0x74f5  (110 bytes)
DATA_dibujo_del_jefe:
	defb 053h,054h,079h,07ah,07bh,07ch,033h,034h,035h,033h,08ch,08dh,033h,085h,086h,091h,092h,093h,09ah,09bh,09ch,09dh	; 7487  STyz{|3453..3.........
	defb 05ch,05dh,07dh,07eh,07fh,080h,03dh,03eh,03fh,08eh,08fh,090h,087h,088h,089h,094h,095h,096h,09eh,09fh,0aah,0abh	; 749d  \]}~..=>?.............
	defb 066h,067h,081h,082h,083h,084h,046h,047h,048h,08ah,08bh,048h,08ah,08bh,048h,097h,098h,099h,0a2h,0a3h,0ach,0adh	; 74b3  fg....FGH..H..H.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a5h,0a6h,0a7h,052h	; 74c9  .....................R
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,058h,059h,0a8h,0a9h	; 74df  ..................XY..

; ======================================================================
; CODIGO 0x74f5..0x7766  (625 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La clave: ocho letras. Guarda la experiencia y el montaje, y nada mas
; ----------------------------------------------------------------------
ensenia_clave:
	ld a,(0e430h)		;74f5   ; que mando o que jugador
	or a			;74f8
	call z,guarda_en_dires		;74f9   ; si esta Dires en la otra ranura, tambien ahi
	call calcula_clave		;74fc
	call empieza_pantalla		;74ff
	call escribe_clave		;7502
	call ensenia_pantalla		;7505
	jp espera_y_funde		;7508
escribe_clave:
	ld de,07780h		;750b   ; YOUR PASSWORD
	call escribe_textos		;750e
	ld hl,00c04h		;7511
	ld de,0e3d0h		;7514   ; las ocho letras de la clave
	ld b,008h		;7517
	call escribe_seguidas		;7519
	ld hl,0bac0h		;751c
	jp enciende_colores		;751f
menu_clave:		; PASSWORD
	ld a,(0e430h)		;7522   ; que mando o que jugador
	or a			;7525
	scf			;7526   ; el jugador 2 no puede leer de la SRAM
	call z,carga_de_dires		;7527   ; y el 1, si esta Dires, no tiene que escribir nada
	ret nc			;752a
	call prepara_clave		;752b
menu_clave_otra:
	call clave_escribe		;752e
	call lee_clave		;7531
	jp nc,funde_a_negro		;7534   ; la suma cuadra
	ld a,00ch		;7537   ; no cuadra: el pitido de error, y a escribirla otra vez
	call toca		;7539
	jr menu_clave_otra		;753c
prepara_clave:
	call empieza_pantalla		;753e
	call pantalla_de_clave		;7541
	call ensenia_pantalla		;7544
	ld hl,0e3d0h		;7547   ; las ocho letras de la clave
	ld de,0e3d1h		;754a
	ld bc,00007h		;754d
	ld (hl),041h		;7550   ; AAAAAAAA de partida
	ldir		;7552
	ld hl,0070ah		;7554   ; la bola, en la A
	ld (0e4c8h),hl		;7557   ; la fila de la bola
	xor a			;755a
	ld (0e4cah),a		;755b   ; por que letra va
	ld a,008h		;755e   ; sonido 0x08: la musica del taller y de la clave
	call toca		;7560
	ret			;7563
clave_escribe:
	call pide_letra		;7564
	cp 020h		;7567   ; el hueco no es nada
	jr z,clave_escribe		;7569
	cp 03ch		;756b   ; el signo < es una flecha: atras
	jp z,clave_atras		;756d
	cp 03dh		;7570   ; el = , adelante
	jp z,clave_adelante		;7572
	cp 03fh		;7575   ; y el ? , terminar
	jp z,clave_termina		;7577
	jp clave_letra		;757a
clave_termina:
	xor a			;757d
	ld (0e4cah),a		;757e   ; por que letra va
	ret			;7581
clave_atras:
	ld a,(0e4cah)		;7582   ; por que letra va
	dec a			;7585
	jp m,clave_escribe		;7586
	ld (0e4cah),a		;7589   ; por que letra va
	jp clave_escribe		;758c
clave_adelante:
	ld a,(0e4cah)		;758f   ; por que letra va
	inc a			;7592
	cp 008h		;7593
	jp z,clave_escribe		;7595
	ld (0e4cah),a		;7598   ; por que letra va
	jp clave_escribe		;759b
clave_letra:		; Pone la letra y pasa a la siguiente
	ld hl,(0e4cah)		;759e   ; por que letra va
	ld h,000h		;75a1
	ld bc,0e3d0h		;75a3   ; las ocho letras de la clave
	add hl,bc			;75a6
	ld (hl),a			;75a7
	ld b,a			;75a8
	ld a,(0e4cah)		;75a9   ; por que letra va
	ld l,004h		;75ac
	add a,00ch		;75ae
	ld h,a			;75b0
	call direccion_de_letra		;75b1
	ld a,b			;75b4
	ld c,00eh		;75b5
	call escribe_letra_grande		;75b7
	ld a,(0e4cah)		;75ba   ; por que letra va
	inc a			;75bd
	ld (0e4cah),a		;75be   ; por que letra va
	cp 008h		;75c1   ; con la octava se acaba
	jp c,clave_escribe		;75c3
	jp clave_termina		;75c6
pide_letra:
	call pon_cursores		;75c9
pide_letra_cuadro:
	call espera_cuadro		;75cc
	ld a,(0e51ch)		;75cf   ; la fila 7 del teclado
	bit 4,a		;75d2   ; STOP
	jr z,pide_letra_mandos		;75d4
pide_letra_sale:
	pop hl			;75d6
	pop hl			;75d7
	scf			;75d8
	jp funde_a_negro		;75d9
pide_letra_mandos:
	ld hl,(0e518h)		;75dc   ; el mando 1
	ld de,(0e51ah)		;75df   ; el mando 2
	ld a,l			;75e3
	or e			;75e4   ; los dos mandos valen
	ld l,a			;75e5
	ld a,h			;75e6
	or d			;75e7
	ld h,a			;75e8
	bit 4,l		;75e9
	jr z,pide_letra_boton_b		;75eb
	bit 4,h		;75ed
	jp z,letra_elegida		;75ef
pide_letra_boton_b:
	bit 5,l		;75f2
	jr z,pide_letra_mueve		;75f4
	bit 5,h		;75f6
	jr z,pide_letra_sale		;75f8
pide_letra_mueve:
	ld a,l			;75fa
	ld b,a			;75fb
	xor h			;75fc   ; igual que antes: nada nuevo
	jr z,pide_letra_cuadro		;75fd
	ld a,b			;75ff   ; arriba o abajo
	rrca			;7600
	xor b			;7601
	bit 0,a		;7602
	jp nz,pide_letra_fila		;7604   ; una de las dos: cambia de fila
	bit 2,a		;7607   ; izquierda o derecha
	jp nz,pide_letra_columna		;7609   ; cambia de columna
	jr pide_letra_cuadro		;760c
pide_letra_pitido:
	call pon_cursores		;760e
	ld a,016h		;7611   ; sonido 0x16: elegir o coger un premio
	call toca		;7613
	jp pide_letra_cuadro		;7616
pide_letra_fila:
	ld a,(0e4c8h)		;7619   ; la fila de la bola
	bit 0,l		;761c
	jr z,pide_letra_abajo		;761e
	sub 002h		;7620
	cp 008h		;7622   ; de la primera fila a la ultima
	jr nz,pide_letra_fila_pon		;7624
	ld a,010h		;7626
	jr pide_letra_fila_pon		;7628
pide_letra_abajo:
	add a,002h		;762a
	cp 012h		;762c
	jr nz,pide_letra_fila_pon		;762e
	ld a,00ah		;7630
pide_letra_fila_pon:
	ld (0e4c8h),a		;7632   ; la fila de la bola
	jp pide_letra_pitido		;7635
pide_letra_columna:
	ld a,(0e4c9h)		;7638   ; la columna de la bola
	bit 2,l		;763b
	jr z,pide_letra_derecha		;763d
	sub 002h		;763f
	cp 005h		;7641
	jr nz,pide_letra_columna_pon		;7643
	ld a,017h		;7645
	jr pide_letra_columna_pon		;7647
pide_letra_derecha:
	add a,002h		;7649
	cp 019h		;764b
	jr nz,pide_letra_columna_pon		;764d
	ld a,007h		;764f
pide_letra_columna_pon:
	ld (0e4c9h),a		;7651   ; la columna de la bola
	jp pide_letra_pitido		;7654
letra_elegida:
	ld a,016h		;7657   ; sonido 0x16: elegir o coger un premio
	call toca		;7659
	ld hl,(0e4c8h)		;765c   ; la fila de la bola
	ld a,l			;765f
	sub 00ah		;7660
	add a,a			;7662
	ld l,a			;7663   ; 20 letras por fila, contando los espacios
	add a,a			;7664
	add a,a			;7665
	add a,l			;7666
	add a,h			;7667
	ld l,a			;7668
	ld h,000h		;7669
	ld de,077a8h		;766b   ; se lee del propio texto de la pantalla
	add hl,de			;766e
	ld a,(hl)			;766f
	ret			;7670
pantalla_de_clave:
	ld de,07791h		;7671
	call escribe_textos		;7674
	ld hl,0bac0h		;7677
	call enciende_colores		;767a
	ret			;767d
calcula_clave:		; La ficha del robot, revuelta, en ocho letras
	ld hl,0e3a2h		;767e   ; la experiencia del jugador 1
	ld a,(0e430h)		;7681   ; que mando o que jugador
	or a			;7684
	jr z,calcula_clave_copia		;7685
	ld hl,0e3b2h		;7687   ; la experiencia del robot 2
calcula_clave_copia:
	ld de,0e3c1h		;768a   ; los tres bytes revueltos
	ldi		;768d   ; la experiencia
	ldi		;768f   ; y el montaje
calcula_clave_llave:
	call siembra_azar		;7691
	or a			;7694   ; cualquier numero menos el cero
	jr z,calcula_clave_llave		;7695
	ld (0e3c0h),a		;7697   ; la llave de la clave
	call suma_clave		;769a   ; la suma de los tres
	ld (0e3c3h),a		;769d   ; la suma de la clave
	ld hl,(0e3c0h)		;76a0   ; la llave de la clave
	ld h,000h		;76a3
	ld (0e438h),hl		;76a5   ; la llave es el principio del azar
	ld l,000h		;76a8
	ld (0e43ah),hl		;76aa   ; un sumando del azar, siempre cero
	ld hl,0e3c1h		;76ad   ; los tres bytes revueltos
	ld b,003h		;76b0
calcula_clave_revuelve:		; A cada byte le suma un numero al azar
	call azar		;76b2
	add a,(hl)			;76b5   ; lo suma al byte
	ld (hl),a			;76b6
	inc hl			;76b7
	djnz calcula_clave_revuelve		;76b8   ; los tres
	call clave_a_letras		;76ba   ; y ahora, en letras
	ret			;76bd
lee_clave:		; Acarreo si no vale
	call descifra_clave		;76be   ; deshace la mezcla
	ret c			;76c1   ; la suma no cuadra
	ld de,0e3a2h		;76c2   ; a la ficha del 1
	ld a,(0e430h)		;76c5   ; que mando o que jugador
	or a			;76c8
	jr z,lee_clave_pon		;76c9
	ld de,0e3b2h		;76cb   ; la experiencia del robot 2
lee_clave_pon:
	ld hl,0e3c1h		;76ce   ; los tres bytes revueltos
	ldi		;76d1
	ldi		;76d3
	ret			;76d5
descifra_clave:
	call letras_a_clave		;76d6
	ld hl,(0e3c0h)		;76d9   ; la llave de la clave
	ld h,000h		;76dc
	ld (0e438h),hl		;76de   ; el azar
	ld l,000h		;76e1
	ld (0e43ah),hl		;76e3   ; un sumando del azar, siempre cero
	ld hl,0e3c1h		;76e6   ; los tres bytes revueltos
	ld b,003h		;76e9
descifra_byte:
	call azar		;76eb
	neg		;76ee   ; el mismo numero, restado
	add a,(hl)			;76f0
	ld (hl),a			;76f1
	inc hl			;76f2
	djnz descifra_byte		;76f3
	call suma_clave		;76f5
	ld hl,(0e3c3h)		;76f8   ; la suma de la clave
	cp l			;76fb   ; la suma que venia dentro
	ret z			;76fc
	scf			;76fd
	ret			;76fe
clave_a_letras:		; Cada byte, dos letras: los cinco bits de abajo y los cinco de arriba
	ld hl,0e3c0h		;76ff   ; la llave de la clave
	ld de,0e3d0h		;7702   ; las ocho letras de la clave
	ld b,004h		;7705
clave_a_letras_byte:
	ld a,(hl)			;7707
	and 01fh		;7708
	cp 01ah		;770a   ; de la A a la Z, y despues del 2 al 7
	ld c,041h		;770c
	jr c,clave_a_letras_alta		;770e
	ld c,018h		;7710
clave_a_letras_alta:
	add a,c			;7712
	ld (de),a			;7713   ; la primera de las dos
	inc de			;7714
	ld a,(hl)			;7715
	srl a		;7716   ; los cinco bits de arriba
	srl a		;7718
	srl a		;771a
	cp 01ah		;771c   ; dos de ellos van repetidos en las dos letras
	ld c,041h		;771e
	jr c,clave_a_letras_pon		;7720
	ld c,018h		;7722
clave_a_letras_pon:
	add a,c			;7724
	ld (de),a			;7725   ; la segunda
	inc de			;7726
	inc hl			;7727
	djnz clave_a_letras_byte		;7728   ; cuatro bytes
	ret			;772a
letras_a_clave:
	ld hl,0e3c0h		;772b   ; la llave de la clave
	ld de,0e3d0h		;772e   ; las ocho letras de la clave
	ld b,004h		;7731
letras_a_clave_byte:
	ld a,(de)			;7733
	cp 041h		;7734
	ld c,018h		;7736
	jr c,letras_a_clave_alta		;7738
	ld c,041h		;773a
letras_a_clave_alta:
	sub c			;773c   ; de letra a numero
	ld (hl),a			;773d
	inc de			;773e
	ld a,(de)			;773f   ; la segunda letra
	cp 041h		;7740   ; letra o cifra
	ld c,018h		;7742
	jr c,letras_a_clave_junta		;7744
	ld c,041h		;7746
letras_a_clave_junta:
	sub c			;7748
	add a,a			;7749   ; los de arriba, a su sitio
	add a,a			;774a
	add a,a			;774b
	or (hl)			;774c   ; y los dos repetidos se juntan
	ld (hl),a			;774d
	inc de			;774e
	inc hl			;774f
	djnz letras_a_clave_byte		;7750   ; cuatro bytes
	ret			;7752
suma_clave:
	ld a,(0e3c0h)		;7753   ; la llave de la clave
	ld hl,(0e3c1h)		;7756   ; los tres bytes revueltos
	add a,l			;7759
	add a,h			;775a
	ret			;775b
siembra_azar:		; Empieza el azar con el registro R, y saca uno
	push hl			;775c
	ld a,r		;775d
	ld l,a			;775f
	ld a,r		;7760
	ld h,a			;7762
	ld (0e438h),hl		;7763   ; el azar

; ----------------------------------------------------------------------
; DATOS medio_cp: Con el byte de detras hace un `cp 0xE5`, y asi no se repite
;   el `push hl` al llegar desde arriba
;   0x7766..0x7767  (1 bytes)
DATA_medio_cp:
	defb 0feh	; 7766

; ======================================================================
; CODIGO 0x7767..0x7780  (25 bytes)
; ======================================================================


azar:		; A, un numero al azar
	push hl			;7767
	push de			;7768
	ld hl,(0e438h)		;7769   ; el azar
	ld e,l			;776c
	ld d,h			;776d
	add hl,hl			;776e   ; por cinco
	add hl,hl			;776f
	add hl,de			;7770
	ld e,h			;7771
	ld d,l			;7772
	add hl,de			;7773
	ld (0e438h),hl		;7774   ; y un paso mas de la cuenta
	ld de,(0e43ah)		;7777   ; un sumando del azar, siempre cero
	add hl,de			;777b
	ld a,h			;777c
	pop de			;777d
	pop hl			;777e
	ret			;777f

; ----------------------------------------------------------------------
; DATOS textos_de_la_clave: YOUR PASSWORD, INPUT PASSWORD y las letras. < y =
;   son flechas y ? es terminar
;   0x7780..0x77fe  (126 bytes)
DATA_textos_de_la_clave:
	defb 002h,009h,059h,04fh,055h,052h,020h,050h,041h,053h,053h,057h,04fh,052h,044h,0ffh	; 7780  ..YOUR PASSWORD.
	defb 0ffh,002h,009h,049h,04eh,050h,055h,054h,020h,050h,041h,053h,053h,057h,04fh,052h	; 7790  ...INPUT PASSWOR
	defb 044h,0ffh,005h,00ch,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,0ffh,00ah,008h,041h	; 77a0  D...^^^^^^^^...A
	defb 020h,042h,020h,043h,020h,044h,020h,045h,020h,046h,020h,047h,020h,048h,020h,049h	; 77b0   B C D E F G H I
	defb 0ffh,00ch,008h,04ah,020h,04bh,020h,04ch,020h,04dh,020h,04eh,020h,04fh,020h,050h	; 77c0  ...J K L M N O P
	defb 020h,051h,020h,052h,0ffh,00eh,008h,053h,020h,054h,020h,055h,020h,056h,020h,057h	; 77d0   Q R...S T U V W
	defb 020h,058h,020h,059h,020h,05ah,020h,032h,0ffh,010h,008h,033h,020h,034h,020h,035h	; 77e0   X Y Z 2...3 4 5
	defb 020h,036h,020h,037h,020h,020h,020h,03ch,020h,03dh,020h,03fh,0ffh,0ffh	; 77f0   6 7   < = ?..

; ======================================================================
; CODIGO 0x77fe..0x7901  (259 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las rutinas del VDP. En 0xE4E8 hay una copia de cada registro
; ----------------------------------------------------------------------
apaga_pantalla:
	ld bc,(0e4e8h)		;77fe   ; la copia de los registros del VDP
	res 6,b		;7802
	ld c,001h		;7804
	jp registro_seguro		;7806
enciende_pantalla:
	ld bc,(0e4e8h)		;7809   ; la copia de los registros del VDP
	set 6,b		;780d
	ld c,001h		;780f
	jp registro_seguro		;7811
cierra_interrupcion:		; La del VDP, que es la unica
	ld bc,(0e4e8h)		;7814   ; la copia de los registros del VDP
	res 5,b		;7818
	ld c,001h		;781a
	jp registro_seguro		;781c
abre_interrupcion:
	ld bc,(0e4e8h)		;781f   ; la copia de los registros del VDP
	set 5,b		;7823
	ld c,001h		;7825
	jp registro_seguro		;7827
quita_sprites:
	ld bc,(0e4efh)		;782a   ; la copia de R#7 y R#8
	set 1,b		;782e
	ld c,008h		;7830
	jp registro_seguro		;7832
vuelve_sprites:
	ld bc,(0e4efh)		;7835   ; la copia de R#7 y R#8
	res 1,b		;7839
	ld c,008h		;783b
registro_seguro:		; Lo mismo, sin interrupciones por medio
	di			;783d
	call registro		;783e
	ei			;7841
	ret			;7842
registro:		; B al registro C del VDP, y apuntado
	push hl			;7843
	push bc			;7844
	ld hl,0e4e8h		;7845   ; la copia
	ld b,000h		;7848
	add hl,bc			;784a
	pop bc			;784b
	ld (hl),b			;784c
	ld l,c			;784d
	ld h,b			;784e
	ld bc,(00007h)		;784f   ; el puerto del VDP, donde diga la BIOS
	inc c			;7853
	out (c),h		;7854
	set 7,l		;7856   ; el numero de registro lleva el bit 7
	out (c),l		;7858
	pop hl			;785a
	ret			;785b
lee_estado:		; El registro de estado A
	ld bc,(00007h)		;785c   ; el puerto de los registros
	inc c			;7860
	out (c),a		;7861
	ld b,08fh		;7863   ; R#15 dice cual se lee
	out (c),b		;7865
	in a,(c)		;7867
	ld b,000h		;7869   ; y vuelve al 0
	out (c),b		;786b
	ld b,08fh		;786d
	out (c),b		;786f
	ret			;7871
de_la_vram:		; No la llama nadie: lee BC bytes de la VRAM
	di			;7872   ; sin interrupciones
	push bc			;7873
	or a			;7874
	call pon_direccion_vram		;7875   ; sin acarreo: para leer
	ex de,hl			;7878
	pop de			;7879
de_la_vram_byte:
	ini		;787a   ; un byte
	dec de			;787c   ; uno menos
	ld a,e			;787d
	or d			;787e
	jr nz,de_la_vram_byte		;787f
	ei			;7881
	ret			;7882
a_la_vram:		; BC bytes de HL a la direccion DE de la VRAM
	di			;7883   ; sin interrupciones
	push bc			;7884
	ex de,hl			;7885
	scf			;7886
	call pon_direccion_vram		;7887   ; con acarreo: para escribir
	ex de,hl			;788a
	pop de			;788b
a_la_vram_byte:
	outi		;788c   ; un byte
	dec de			;788e   ; uno menos
	ld a,e			;788f
	or d			;7890
	jr nz,a_la_vram_byte		;7891
	ei			;7893
	ret			;7894
rellena_vram:		; BC veces A desde HL
	di			;7895
	push bc			;7896
	scf			;7897   ; para escribir
	call pon_direccion_vram		;7898
	pop hl			;789b
	ld b,a			;789c   ; el valor, a B
rellena_vram_byte:
	out (c),b		;789d   ; uno
	dec hl			;789f   ; y uno menos
	ld a,l			;78a0
	or h			;78a1
	jr nz,rellena_vram_byte		;78a2
	ei			;78a4
	ret			;78a5
pon_direccion_vram:		; HL; con acarreo, para escribir
	push af			;78a6
	ld bc,(00007h)		;78a7
	inc c			;78ab
	ld b,h			;78ac
	xor a			;78ad
	sla b		;78ae   ; los dos bits de arriba van a R#14
	rla			;78b0
	sla b		;78b1
	rla			;78b3
	out (c),a		;78b4
	ld a,08eh		;78b6
	out (c),a		;78b8
	out (c),l		;78ba
	pop af			;78bc   ; el acarreo de la entrada
	rr b		;78bd   ; es el bit 6 del segundo byte
	srl b		;78bf
	out (c),b		;78c1
	dec c			;78c3
	ret			;78c4
prepara_vdp:
	di			;78c5
	xor a			;78c6   ; lee el estado para quitar una interrupcion pendiente
	call lee_estado		;78c7
	ld hl,07901h		;78ca   ; nueve registros
	ld a,009h		;78cd
prepara_vdp_registro:
	ld c,(hl)			;78cf
	inc hl			;78d0
	ld b,(hl)			;78d1
	inc hl			;78d2
	call registro		;78d3
	dec a			;78d6
	jr nz,prepara_vdp_registro		;78d7
	ld a,(0ffe7h)		;78d9   ; lo que habia puesto la BIOS en R#8
	and 018h		;78dc
	or 020h		;78de
	ld c,008h		;78e0
	ld b,a			;78e2
	call registro		;78e3
	ld a,(0ffe8h)		;78e6   ; y en R#9: respeta si es de 50 o de 60 cuadros
	and 077h		;78e9
	or 000h		;78eb   ; 192 lineas
	ld c,009h		;78ed
	ld b,a			;78ef
	call registro		;78f0
	call prepara_letras		;78f3
	call borra_vram		;78f6
	call espera_al_vdp		;78f9
	call quita_todos		;78fc
	ei			;78ff
	ret			;7900

; ----------------------------------------------------------------------
; DATOS registros_del_vdp: Nueve parejas de registro y valor: SCREEN 5,
;   sprites de 16x16, 0xB000 y 0xBA00
;   0x7901..0x7913  (18 bytes)
DATA_registros_del_vdp:
	defb 000h,006h	; 7901
	defb 001h,002h	; 7903
	defb 002h,01fh	; 7905
	defb 005h,077h	; 7907
	defb 006h,016h	; 7909
	defb 007h,000h	; 790b
	defb 00bh,001h	; 790d
	defb 017h,000h	; 790f
	defb 02eh,000h	; 7911

; ======================================================================
; CODIGO 0x7913..0x7c75  (866 bytes)
; ======================================================================


pon_paleta:		; 16 colores del banco 5
	di			;7913
	push bc			;7914
	ld a,005h		;7915   ; las paletas estan en el banco 5
	call pon_banco		;7917
	ld bc,00010h		;791a   ; R#16 a cero: desde el primer color
	call registro		;791d
	inc c			;7920   ; el puerto de la paleta
	ld b,020h		;7921   ; 32 bytes
	otir		;7923
	pop bc			;7925
	ei			;7926
	ret			;7927
pon_color:		; El color A, a HL
	di			;7928
	push bc			;7929
	ld c,010h		;792a   ; R#16, el color
	ld b,a			;792c
	call registro		;792d
	inc c			;7930   ; el puerto de la paleta
	out (c),l		;7931   ; rojo y azul
	out (c),h		;7933   ; verde
	pop bc			;7935
	ei			;7936
	ret			;7937
paso_del_fundido:		; Uno por cuadro
	ld a,(0e424h)		;7938   ; nada en marcha
	or a			;793b
	ret z			;793c
	cp 001h		;793d
	jp z,fundido_enciende		;793f
	jp fundido_apaga		;7942
fundido_enciende:
	call colores_restados		;7945
	ld a,(0e425h)		;7948   ; por que paso va el fundido
	sub 001h		;794b   ; de 15 a 0
	ld (0e425h),a		;794d   ; por que paso va el fundido
	cp 0ffh		;7950
	ret c			;7952
	xor a			;7953
	ld (0e424h),a		;7954   ; el fundido: 1 enciende, 0xFF apaga, 0 parado
	ret			;7957
fundido_apaga:
	call colores_restados		;7958
	ld a,(0e425h)		;795b   ; por que paso va el fundido
	add a,001h		;795e
	ld (0e425h),a		;7960   ; por que paso va el fundido
	cp 010h		;7963
	ret c			;7965
	xor a			;7966
	ld (0e424h),a		;7967   ; el fundido: 1 enciende, 0xFF apaga, 0 parado
	ret			;796a
colores_restados:		; A cada color le quita lo que falta
	ld hl,0e360h		;796b   ; la paleta buena
	ld de,0e380h		;796e   ; la paleta oscurecida
	ld bc,00020h		;7971   ; de una copia, para no estropear la buena
	ldir		;7974
	ld de,(0e425h)		;7976   ; por que paso va el fundido
	srl e		;797a   ; dos cuadros por cada paso
	ld bc,(0e426h)		;797c   ; desde que color y cuantos
	ld a,b			;7980
	ld b,000h		;7981
	add hl,bc			;7983
	add hl,bc			;7984
	ld b,c			;7985
	ld c,010h		;7986
	call registro		;7988
	inc c			;798b
	ld b,a			;798c
colores_restados_uno:
	xor a			;798d
	rld		;798e   ; la mitad alta
	sub e			;7990
	jr nc,colores_restados_baja		;7991
	xor a			;7993   ; nunca por debajo de cero
colores_restados_baja:
	add a,a			;7994   ; a la mitad de arriba
	add a,a			;7995
	add a,a			;7996
	add a,a			;7997
	ld d,a			;7998
	xor a			;7999   ; ahora la mitad de abajo
	rld		;799a
	sub e			;799c
	jr nc,colores_restados_junta		;799d
	xor a			;799f
colores_restados_junta:
	or d			;79a0   ; los dos juntos: rojo y azul
	out (c),a		;79a1   ; al VDP
	inc hl			;79a3
	ld a,(hl)			;79a4   ; el verde
	sub e			;79a5
	jr nc,colores_restados_verde		;79a6
	xor a			;79a8
colores_restados_verde:
	out (c),a		;79a9
	inc hl			;79ab
	djnz colores_restados_uno		;79ac   ; el color siguiente
	ret			;79ae
enciende_colores:		; Los 16
	ld bc,01000h		;79af
enciende_algunos:		; B colores desde el C, de la paleta HL
	push bc			;79b2
	ld a,005h		;79b3   ; el banco de las paletas y las letras
	call pon_banco		;79b5
	ld de,0e360h		;79b8   ; la paleta buena
	ld bc,00020h		;79bb
	ldir		;79be
	ld hl,00000h		;79c0   ; empiezan en negro
	pop bc			;79c3
	push bc			;79c4
	ld a,c			;79c5
enciende_algunos_negro:
	push bc			;79c6
	call pon_color		;79c7
	inc a			;79ca
	pop bc			;79cb
	djnz enciende_algunos_negro		;79cc
	ld hl,00f01h		;79ce   ; 1, encender, desde el paso 15
	ld (0e424h),hl		;79d1   ; el fundido: 1 enciende, 0xFF apaga, 0 parado
	pop hl			;79d4
	ld (0e426h),hl		;79d5   ; desde que color y cuantos
	ret			;79d8
apaga_colores:
	ld bc,01000h		;79d9
apaga_algunos:
	ld hl,000ffh		;79dc
	ld (0e424h),hl		;79df   ; el fundido: 1 enciende, 0xFF apaga, 0 parado
	ld (0e426h),bc		;79e2   ; desde que color y cuantos
	ret			;79e6
pinta_pantalla:		; Una pantalla entera del banco 1
	ld hl,00000h		;79e7
	ld c,018h		;79ea
pinta_filas:		; C filas de 32 casillas, de DE a la VRAM HL
	ld b,020h		;79ec
pinta_fila_casilla:
	push de			;79ee   ; guarda por donde va
	push bc			;79ef
	call pinta_casilla		;79f0   ; una casilla
	pop bc			;79f3
	pop de			;79f4
	inc de			;79f5   ; dos bytes por casilla
	inc de			;79f6
	djnz pinta_fila_casilla		;79f7
	push de			;79f9
	ld de,00380h		;79fa   ; siete lineas: a la fila siguiente
	add hl,de			;79fd
	pop de			;79fe
	dec c			;79ff
	jr nz,pinta_filas		;7a00
	ret			;7a02
pinta_casilla:		; La palabra (DE): casilla, banco y espejos
	ld a,001h		;7a03   ; el banco del sonido y las pantallas
	call pon_banco		;7a05
	ex de,hl			;7a08
	ld a,(hl)			;7a09
	inc hl			;7a0a
	ld b,(hl)			;7a0b
	ld l,a			;7a0c
	ld h,002h		;7a0d
	srl b		;7a0f   ; el bit 8 de la casilla
	rl h		;7a11
	add hl,hl			;7a13   ; por 32
	add hl,hl			;7a14
	add hl,hl			;7a15
	add hl,hl			;7a16
	add hl,hl			;7a17
	ex de,hl			;7a18
	ld a,b			;7a19
	res 3,a		;7a1a   ; tres bits para el banco
	res 4,a		;7a1c
	add a,002h		;7a1e   ; los dibujos empiezan en el banco 2
	call pon_banco		;7a20
	ld a,b			;7a23
	cp 007h		;7a24   ; los otros dos bits: en que sentido se pinta
	jp c,casilla_normal		;7a26
	cp 00fh		;7a29
	jp c,casilla_espejo		;7a2b
	cp 018h		;7a2e
	jp c,casilla_boca_abajo		;7a30
	jp casilla_girada		;7a33
casilla_normal:		; 8 x 8 puntos de cuatro bits
	ld b,008h		;7a36
casilla_normal_linea:
	push bc			;7a38
	scf			;7a39
	call pon_direccion_vram		;7a3a
	ex de,hl			;7a3d
	outi		;7a3e
	outi		;7a40
	outi		;7a42
	outi		;7a44
	ex de,hl			;7a46
	ld bc,00080h		;7a47   ; 128 bytes: una linea mas abajo
	add hl,bc			;7a4a
	pop bc			;7a4b
	djnz casilla_normal_linea		;7a4c
	ld bc,0fc04h		;7a4e   ; y al acabar, en la casilla de la derecha
	add hl,bc			;7a51
	ret			;7a52
casilla_espejo:		; Cambia la izquierda por la derecha
	ex de,hl			;7a53
	ld bc,0001fh		;7a54   ; desde el ultimo byte
	add hl,bc			;7a57
	ex de,hl			;7a58
	ld bc,00380h		;7a59
	add hl,bc			;7a5c
	ld b,008h		;7a5d
casilla_espejo_linea:
	push bc			;7a5f
	scf			;7a60
	call pon_direccion_vram		;7a61
	ld b,004h		;7a64
casilla_espejo_byte:
	ld a,(de)			;7a66   ; dos puntos
	rrca			;7a67   ; los dos puntos del byte, cambiados
	rrca			;7a68
	rrca			;7a69
	rrca			;7a6a
	out (c),a		;7a6b
	dec de			;7a6d   ; hacia atras
	djnz casilla_espejo_byte		;7a6e
	ld bc,0ff80h		;7a70   ; una linea mas arriba
	add hl,bc			;7a73
	pop bc			;7a74
	djnz casilla_espejo_linea		;7a75
	ld bc,00084h		;7a77
	add hl,bc			;7a7a
	ret			;7a7b
casilla_boca_abajo:
	ld bc,00380h		;7a7c
	add hl,bc			;7a7f
	ld b,008h		;7a80
casilla_boca_abajo_linea:
	push bc			;7a82   ; cuantas lineas faltan
	scf			;7a83
	call pon_direccion_vram		;7a84   ; para escribir ahi
	ex de,hl			;7a87
	outi		;7a88   ; cuatro bytes: ocho puntos
	outi		;7a8a
	outi		;7a8c
	outi		;7a8e
	ex de,hl			;7a90
	ld bc,0ff80h		;7a91   ; una linea mas arriba
	add hl,bc			;7a94
	pop bc			;7a95
	djnz casilla_boca_abajo_linea		;7a96   ; las ocho
	ld bc,00084h		;7a98   ; y se queda en la casilla de la derecha
	add hl,bc			;7a9b
	ret			;7a9c
casilla_girada:		; Media vuelta
	ex de,hl			;7a9d
	ld bc,0001fh		;7a9e
	add hl,bc			;7aa1
	ex de,hl			;7aa2
	ld b,008h		;7aa3
casilla_girada_linea:
	push bc			;7aa5
	scf			;7aa6
	call pon_direccion_vram		;7aa7
	ld b,004h		;7aaa
casilla_girada_byte:
	ld a,(de)			;7aac   ; dos puntos
	rrca			;7aad
	rrca			;7aae
	rrca			;7aaf
	rrca			;7ab0
	out (c),a		;7ab1
	dec de			;7ab3   ; hacia atras
	djnz casilla_girada_byte		;7ab4
	ld bc,00080h		;7ab6   ; una linea mas abajo
	add hl,bc			;7ab9
	pop bc			;7aba
	djnz casilla_girada_linea		;7abb
	ld bc,0fc04h		;7abd
	add hl,bc			;7ac0
	ret			;7ac1
prepara_letras:		; Las 64 letras, ya pintadas, en la VRAM que no se ve
	ld hl,09800h		;7ac2   ; la linea 0x130
	ld a,020h		;7ac5
	ld c,002h		;7ac7
prepara_letras_fila:
	ld b,020h		;7ac9
prepara_letras_una:
	push bc			;7acb
	push af			;7acc
	ld c,006h		;7acd   ; de color 6
	call escribe_letra_grande		;7acf   ; la pinta con unos y ceros del color
	pop af			;7ad2
	pop bc			;7ad3
	inc a			;7ad4
	djnz prepara_letras_una		;7ad5   ; 32 por fila
	ld de,00380h		;7ad7
	add hl,de			;7ada
	dec c			;7adb
	jr nz,prepara_letras_fila		;7adc
	ret			;7ade
escribe_textos_de_color:		; Fila, columna, color y letras hasta 0xFF
	ld a,(de)			;7adf
	cp 0ffh		;7ae0   ; se acabo
	ret z			;7ae2
	ex de,hl			;7ae3
	ld e,(hl)			;7ae4   ; la fila y la columna
	inc hl			;7ae5
	ld d,(hl)			;7ae6
	inc hl			;7ae7
	ld c,(hl)			;7ae8   ; el color
	inc hl			;7ae9
	ex de,hl			;7aea
	call direccion_de_letra		;7aeb   ; a direccion de la VRAM
escribe_textos_letra:
	ld a,(de)			;7aee   ; la letra
	inc de			;7aef
	cp 0ffh		;7af0
	jr z,escribe_textos_de_color		;7af2   ; otro texto
	push de			;7af4
	push bc			;7af5
	call escribe_letra_grande		;7af6   ; la pinta
	pop bc			;7af9
	pop de			;7afa
	jr escribe_textos_letra		;7afb
escribe_letra_grande:		; La letra A, de color C
	call dibuja_letra		;7afd
	jp casilla_normal		;7b00
dibuja_letra:		; De un bit a cuatro bits por punto
	push af			;7b03
	ld a,005h		;7b04   ; el banco de las paletas y las letras
	call pon_banco		;7b06
	pop af			;7b09
	push hl			;7b0a
	sub 020h		;7b0b
	ld l,a			;7b0d
	ld h,000h		;7b0e
	add hl,hl			;7b10
	add hl,hl			;7b11
	add hl,hl			;7b12
	ld de,0bd00h		;7b13   ; las letras de 8x8, banco 5
	add hl,de			;7b16
	ld de,0e3f0h		;7b17   ; una letra ya pintada
	ld b,008h		;7b1a
dibuja_letra_fila:
	push hl			;7b1c
	push bc			;7b1d
	ld h,(hl)			;7b1e
	ld b,004h		;7b1f
dibuja_letra_par:
	xor a			;7b21
	sla h		;7b22
	jr nc,dibuja_letra_segundo		;7b24
	or c			;7b26
dibuja_letra_segundo:
	add a,a			;7b27   ; a la mitad alta
	add a,a			;7b28
	add a,a			;7b29
	add a,a			;7b2a
	sla h		;7b2b   ; el punto siguiente
	jr nc,dibuja_letra_pon		;7b2d
	or c			;7b2f
dibuja_letra_pon:
	ld (de),a			;7b30   ; dos puntos en un byte
	inc de			;7b31
	djnz dibuja_letra_par		;7b32
	pop bc			;7b34   ; la fila siguiente
	pop hl			;7b35
	inc hl			;7b36
	djnz dibuja_letra_fila		;7b37
	ld de,0e3f0h		;7b39   ; una letra ya pintada
	pop hl			;7b3c
	ret			;7b3d
escribe_estrecho:		; B letras de 4 puntos de ancho
	call direccion_estrecha		;7b3e
escribe_estrecho_letra:
	di			;7b41   ; una letra
	push de			;7b42
	push bc			;7b43
	ld a,(de)			;7b44
	call letra_estrecha		;7b45   ; cuatro puntos de ancho
	pop bc			;7b48
	pop de			;7b49
	inc de			;7b4a   ; la siguiente
	djnz escribe_estrecho_letra		;7b4b
	ei			;7b4d
	ret			;7b4e
letra_estrecha:
	call dibuja_estrecha		;7b4f
	ld b,008h		;7b52
letra_estrecha_linea:
	push bc			;7b54   ; cuenta las lineas
	scf			;7b55
	call pon_direccion_vram		;7b56
	ex de,hl			;7b59
	outi		;7b5a   ; dos bytes: cuatro puntos
	outi		;7b5c
	ex de,hl			;7b5e
	ld bc,00080h		;7b5f   ; una linea mas abajo
	add hl,bc			;7b62
	pop bc			;7b63
	djnz letra_estrecha_linea		;7b64
	ld bc,0fc02h		;7b66
	add hl,bc			;7b69
	ret			;7b6a
dibuja_estrecha:
	push af			;7b6b
	ld a,005h		;7b6c   ; el banco de las paletas y las letras
	call pon_banco		;7b6e
	pop af			;7b71
	push hl			;7b72
	sub 020h		;7b73
	add a,a			;7b75
	add a,a			;7b76
	ld l,a			;7b77
	ld h,000h		;7b78
	ld de,0bf00h		;7b7a   ; cuatro bytes por letra: dos filas en cada byte
	add hl,de			;7b7d
	ld de,0e410h		;7b7e   ; una letra estrecha ya pintada
	ld b,004h		;7b81
dibuja_estrecha_fila:
	push hl			;7b83
	push bc			;7b84
	ld h,(hl)			;7b85
	ld b,004h		;7b86
dibuja_estrecha_par:
	xor a			;7b88
	sla h		;7b89
	jr nc,dibuja_estrecha_segundo		;7b8b
	or c			;7b8d
dibuja_estrecha_segundo:
	add a,a			;7b8e   ; a la mitad alta
	add a,a			;7b8f
	add a,a			;7b90
	add a,a			;7b91
	sla h		;7b92   ; el punto siguiente
	jr nc,dibuja_estrecha_pon		;7b94
	or c			;7b96
dibuja_estrecha_pon:
	ld (de),a			;7b97   ; dos puntos en un byte
	inc de			;7b98
	djnz dibuja_estrecha_par		;7b99
	pop bc			;7b9b   ; la fila siguiente
	pop hl			;7b9c
	inc hl			;7b9d
	djnz dibuja_estrecha_fila		;7b9e
	ld de,0e410h		;7ba0   ; una letra estrecha ya pintada
	pop hl			;7ba3
	ret			;7ba4
direccion_de_letra:		; Columna H, fila L, a direccion de la VRAM
	push de			;7ba5
	ld e,l			;7ba6   ; cambia fila por columna
	ld l,h			;7ba7
	ld h,e			;7ba8
	add hl,hl			;7ba9   ; cuatro bytes por columna
	add hl,hl			;7baa
	ld de,00000h		;7bab
	add hl,de			;7bae   ; y ocho lineas por fila
	pop de			;7baf
	ret			;7bb0
direccion_estrecha:		; Lo mismo, con columnas de 4 puntos
	push de			;7bb1
	ld e,l			;7bb2
	ld l,h			;7bb3
	ld h,e			;7bb4
	sla h		;7bb5   ; ocho lineas por fila
	add hl,hl			;7bb7   ; dos bytes por columna
	ld de,00000h		;7bb8
	add hl,de			;7bbb
	pop de			;7bbc
	ret			;7bbd
pinta_barra:		; B puntos de color C y, hasta E, del color del fondo
	push de			;7bbe
	add hl,hl			;7bbf
	add hl,hl			;7bc0
	sla l		;7bc1
	ld e,h			;7bc3
	ld d,000h		;7bc4
	ld h,d			;7bc6
	ld (0e50ch),de		;7bc7   ; la X de destino
	ld (0e50eh),hl		;7bcb   ; la Y de destino
	ld l,b			;7bce
	ld h,000h		;7bcf
	add hl,hl			;7bd1
	ld (0e510h),hl		;7bd2   ; el ancho
	ld hl,00007h		;7bd5   ; siete lineas de alto
	ld (0e512h),hl		;7bd8   ; el alto
	ld l,c			;7bdb
	ld h,000h		;7bdc
	ld (0e514h),hl		;7bde   ; el color
	ld hl,0e516h		;7be1   ; que orden es
	ld (hl),0c0h		;7be4   ; la orden HMMV: rellenar
	ld a,b			;7be6
	or a			;7be7
	call nz,manda_orden		;7be8
	ld hl,(0e50ch)		;7beb   ; la X de destino
	ld bc,(0e510h)		;7bee   ; el ancho
	add hl,bc			;7bf2
	ld (0e50ch),hl		;7bf3   ; la X de destino
	pop hl			;7bf6
	ld h,000h		;7bf7
	add hl,hl			;7bf9
	or a			;7bfa
	sbc hl,bc		;7bfb
	ret z			;7bfd
	ret c			;7bfe
	ld (0e510h),hl		;7bff   ; el ancho
	ld hl,00011h		;7c02   ; lo que falta de la barra
	ld (0e514h),hl		;7c05   ; el color
	jp manda_orden		;7c08
escribe_textos:		; Fila, columna y letras hasta 0xFF; las copia ya pintadas
	ld a,(de)			;7c0b
	cp 0ffh		;7c0c   ; se acabo
	ret z			;7c0e
	ex de,hl			;7c0f
	ld e,(hl)			;7c10   ; fila y columna
	inc hl			;7c11
	ld d,(hl)			;7c12
	inc hl			;7c13
	ex de,hl			;7c14
	call pon_sitio_de_letra		;7c15   ; donde empieza
escribe_textos_siguiente:
	ld a,(de)			;7c18   ; la letra
	inc de			;7c19
	cp 0ffh		;7c1a
	jr z,escribe_textos		;7c1c   ; otro texto
	push de			;7c1e
	call escribe_letra		;7c1f   ; la copia
	pop de			;7c22
	jr escribe_textos_siguiente		;7c23
escribe_seguidas:		; B letras de DE
	ld a,b			;7c25
	call pon_sitio_de_letra		;7c26
	ld b,a			;7c29
escribe_seguidas_una:
	push de			;7c2a
	push bc			;7c2b
	ld a,(de)			;7c2c   ; la letra
	call escribe_letra		;7c2d   ; la copia
	pop bc			;7c30
	pop de			;7c31
	inc de			;7c32
	djnz escribe_seguidas_una		;7c33   ; hasta B
	ret			;7c35
pon_sitio_de_letra:
	add hl,hl			;7c36
	add hl,hl			;7c37
	add hl,hl			;7c38
	ld b,l			;7c39
	ld l,h			;7c3a
	ld h,000h		;7c3b
	ld (0e50ch),hl		;7c3d   ; la X de destino
	ld l,b			;7c40
	ld (0e50eh),hl		;7c41   ; la Y de destino
	ret			;7c44
escribe_letra:		; Copia una letra de la VRAM que no se ve
	sub 020h		;7c45
	add a,a			;7c47
	add a,a			;7c48
	add a,a			;7c49
	ld l,a			;7c4a
	ld h,000h		;7c4b
	ld (0e508h),hl		;7c4d   ; la orden del VDP
	ld a,000h		;7c50
	adc a,a			;7c52
	add a,a			;7c53
	add a,a			;7c54
	add a,a			;7c55
	add a,030h		;7c56
	ld l,a			;7c58
	ld h,001h		;7c59
	ld (0e50ah),hl		;7c5b   ; la Y de origen
	ld hl,07c75h		;7c5e
	ld de,0e510h		;7c61   ; el ancho
	ld bc,00007h		;7c64
	ldir		;7c67
	call manda_orden		;7c69   ; el VDP la copia mientras sigue el programa
	ld a,(0e50ch)		;7c6c   ; la X de destino
	add a,008h		;7c6f
	ld (0e50ch),a		;7c71   ; la X de destino
	ret			;7c74

; ----------------------------------------------------------------------
; DATOS orden_copia_letra: El final de la orden: 8 x 8 puntos sin pintar el
;   cero
;   0x7c75..0x7c7c  (7 bytes)
DATA_orden_copia_letra:
	defb 008h,000h,008h,000h,000h,000h,0d0h	; 7c75

; ======================================================================
; CODIGO 0x7c7c..0x7c82  (6 bytes)
; ======================================================================


borra_vram:
	ld hl,07c82h		;7c7c
	jp orden_de_tabla		;7c7f

; ----------------------------------------------------------------------
; DATOS orden_borra_vram: Las dos paginas de 256 lineas a cero
;   0x7c82..0x7c91  (15 bytes)
DATA_orden_borra_vram:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,001h,000h,000h,0c0h	; 7c82  ...............

; ======================================================================
; CODIGO 0x7c91..0x7fec  (859 bytes)
; ======================================================================


orden_de_tabla:
	ld de,0e508h		;7c91   ; la orden del VDP
	ld bc,0000fh		;7c94
	ldir		;7c97
manda_orden:		; Espera a que el VDP acabe la de antes
	call espera_al_vdp		;7c99
	jp escribe_orden		;7c9c
espera_al_vdp:
	di			;7c9f
	ld bc,(00007h)		;7ca0
	inc c			;7ca4
espera_al_vdp_mira:
	ld b,002h		;7ca5   ; el registro de estado 2
	out (c),b		;7ca7
	ld b,08fh		;7ca9
	out (c),b		;7cab
	in a,(c)		;7cad
	ld b,000h		;7caf   ; y vuelve a dejar elegido el 0
	out (c),b		;7cb1
	ld b,08fh		;7cb3
	out (c),b		;7cb5
	rrca			;7cb7   ; el bit 0: trabajando
	jr c,espera_al_vdp_mira		;7cb8
	ei			;7cba
	ret			;7cbb
escribe_orden:
	di			;7cbc
	ld bc,(00007h)		;7cbd
	inc c			;7cc1
	ld b,020h		;7cc2   ; desde R#32
	out (c),b		;7cc4
	ld b,091h		;7cc6   ; a R#17: los siguientes van seguidos
	out (c),b		;7cc8
	inc c			;7cca
	inc c			;7ccb
	ld hl,0e508h		;7ccc   ; la orden del VDP
	ld b,00fh		;7ccf   ; quince registros
	otir		;7cd1
	ei			;7cd3
	ret			;7cd4

; ----------------------------------------------------------------------
; Lo que pasa en cada cuadro
; ----------------------------------------------------------------------
cada_cuadro:		; El gancho H.KEYI: 60 o 50 veces por segundo
	ld bc,(00007h)		;7cd5
	inc c			;7cd9
	in a,(c)		;7cda   ; leer el estado quita el aviso de interrupcion
	ld a,(0e420h)		;7cdc   ; lo que mira espera_cuadro
	cpl			;7cdf
	ld (0e420h),a		;7ce0   ; cambia en cada interrupcion
	call cierra_interrupcion		;7ce3
	call quita_sprites		;7ce6   ; los sprites se esconden mientras se cambian
	call vuelca_sprites		;7ce9   ; donde va cada uno
	call vuelca_colores		;7cec   ; y de que color
	call vuelve_sprites		;7cef
	call lee_mandos		;7cf2   ; los mandos
	call paso_del_fundido		;7cf5   ; el fundido
	ld a,(0e42ah)		;7cf8   ; guarda el banco que hubiera
	push af			;7cfb
	ld a,001h		;7cfc   ; el del sonido
	call pon_banco		;7cfe
	call 08000h		;7d01   ; la musica
	pop af			;7d04
	call pon_banco		;7d05
	call abre_interrupcion		;7d08
	pop ix		;7d0b   ; todo lo que habia guardado la BIOS al entrar
	pop iy		;7d0d
	pop af			;7d0f
	pop bc			;7d10
	pop de			;7d11
	pop hl			;7d12
	ex af,af'			;7d13
	exx			;7d14
	pop af			;7d15
	pop bc			;7d16
	pop de			;7d17
	pop hl			;7d18
	ei			;7d19
	ret			;7d1a   ; vuelve directamente al programa: el `pop af` del gancho ya quito la direccion de la BIOS
calla_todo:
	ld a,(0e42ah)		;7d1b   ; que banco hay en 0x8000
	push af			;7d1e
	ld a,001h		;7d1f   ; el banco del sonido y las pantallas
	call pon_banco		;7d21
	call 08520h		;7d24
	pop af			;7d27
	call pon_banco		;7d28
	ret			;7d2b
calla_musica:
	ld a,(0e42ah)		;7d2c   ; que banco hay en 0x8000
	push af			;7d2f
	ld a,001h		;7d30   ; el banco del sonido y las pantallas
	call pon_banco		;7d32
	call 08524h		;7d35
	pop af			;7d38
	call pon_banco		;7d39
	xor a			;7d3c
	ld (0e42bh),a		;7d3d   ; si no es cero, no se toca nada
	ret			;7d40
toca:		; El sonido A
	ld b,a			;7d41
	ld a,(0e42bh)		;7d42   ; nadie la pone nunca a otra cosa que cero
	or a			;7d45
	ret nz			;7d46
	ld a,(0e42ah)		;7d47   ; que banco hay en 0x8000
	push af			;7d4a
	ld a,001h		;7d4b   ; el banco del sonido y las pantallas
	call pon_banco		;7d4d
	ld a,b			;7d50
	call 08540h		;7d51   ; en el banco 1
	pop af			;7d54
	call pon_banco		;7d55
	ret			;7d58
pausa_musica:
	ld a,(0e42ah)		;7d59   ; que banco hay en 0x8000
	push af			;7d5c
	ld a,001h		;7d5d   ; el banco del sonido y las pantallas
	call pon_banco		;7d5f
	call 086a5h		;7d62
	pop af			;7d65
	call pon_banco		;7d66
	ret			;7d69
sigue_musica:
	ld a,(0e42ah)		;7d6a   ; que banco hay en 0x8000
	push af			;7d6d
	ld a,001h		;7d6e   ; el banco del sonido y las pantallas
	call pon_banco		;7d70
	call 086abh		;7d73
	pop af			;7d76
	call pon_banco		;7d77
	ret			;7d7a
espera_cuadro:
	ld hl,0e420h		;7d7b   ; cambia en cada interrupcion
	ld a,(hl)			;7d7e
espera_cuadro_mira:
	call abre_interrupcion		;7d7f
	cp (hl)			;7d82
	jr z,espera_cuadro_mira		;7d83   ; hasta que la interrupcion la cambie
	ret			;7d85
pon_bola:		; La bola amarilla de los menus
	ld de,04201h		;7d86
	call pon_un_sprite		;7d89
	ld hl,0a000h		;7d8c
	jp sube_cursor		;7d8f
pon_flecha:		; La flecha del taller
	ld de,04006h		;7d92
	call pon_un_sprite		;7d95
	ld hl,0a040h		;7d98
	jp sube_cursor		;7d9b
pon_un_sprite:		; Uno solo, en la fila L y la columna H
	add hl,hl			;7d9e
	add hl,hl			;7d9f
	sla l		;7da0
	dec l			;7da2
	ld (0e300h),hl		;7da3   ; la lista de sprites
	ld hl,00400h		;7da6
	ld (0e302h),hl		;7da9   ; su dibujo
	ld (0e304h),de		;7dac   ; sus colores
	ld hl,0e422h		;7db0   ; cuantos grupos de sprites
	ld (hl),001h		;7db3
	ret			;7db5
sube_cursor:
	ld a,007h		;7db6   ; el banco de los sprites
	call pon_banco		;7db8
	ld de,0b000h		;7dbb
	ld bc,00040h		;7dbe
	call a_la_vram		;7dc1
	ld hl,0e43ch		;7dc4   ; no la lee nadie
	ld (hl),000h		;7dc7
	ret			;7dc9
vuelca_sprites:		; Los sitios y los dibujos
	ld hl,0ba00h		;7dca
	scf			;7dcd
	call pon_direccion_vram		;7dce
	ld a,(0e422h)		;7dd1   ; cuantos grupos de sprites
	add a,a			;7dd4   ; cuatro bytes por sprite, y dos sprites en cada grupo
	add a,a			;7dd5
	jr z,vuelca_sprites_fin		;7dd6
	ld hl,0e300h		;7dd8   ; la lista de sprites
	ld b,a			;7ddb
vuelca_un_grupo:
	ld e,(hl)			;7ddc   ; la Y
	outi		;7ddd
	ld d,(hl)			;7ddf
	outi		;7de0
	outi		;7de2   ; el dibujo
	out (c),a		;7de4   ; los dos en el mismo sitio, con dibujos distintos: asi salen tres colores
	out (c),e		;7de6
	out (c),d		;7de8
	outi		;7dea   ; el segundo dibujo
	out (c),a		;7dec
	inc hl			;7dee   ; se salta los colores
	inc hl			;7def
	jp nz,vuelca_un_grupo		;7df0
vuelca_sprites_fin:
	ld a,0d8h		;7df3   ; 216: no hay mas
	out (c),a		;7df5
	ret			;7df7
vuelca_colores:		; Dieciseis veces el mismo color por sprite
	ld hl,0b800h		;7df8   ; la tabla de colores
	scf			;7dfb
	call pon_direccion_vram		;7dfc
	ld a,(0e422h)		;7dff   ; cuantos grupos de sprites
	or a			;7e02   ; no hay ninguno
	ret z			;7e03
	ld hl,0e300h		;7e04   ; la lista de sprites
	ld de,00004h		;7e07
	add a,a			;7e0a
	ld b,a			;7e0b
vuelca_un_color:
	add hl,de			;7e0c   ; a los colores de este grupo
	ld a,(hl)			;7e0d
	out (c),a		;7e0e   ; una linea del sprite
	out (c),a		;7e10   ; otra
	out (c),a		;7e12
	out (c),a		;7e14
	out (c),a		;7e16
	out (c),a		;7e18
	out (c),a		;7e1a
	out (c),a		;7e1c
	out (c),a		;7e1e
	out (c),a		;7e20
	out (c),a		;7e22
	out (c),a		;7e24
	out (c),a		;7e26
	out (c),a		;7e28
	out (c),a		;7e2a
	outi		;7e2c   ; esta avanza HL
	ld a,(hl)			;7e2e   ; el color del segundo
	out (c),a		;7e2f   ; las suyas, igual
	out (c),a		;7e31
	out (c),a		;7e33
	out (c),a		;7e35
	out (c),a		;7e37
	out (c),a		;7e39
	out (c),a		;7e3b
	out (c),a		;7e3d
	out (c),a		;7e3f
	out (c),a		;7e41
	out (c),a		;7e43
	out (c),a		;7e45
	out (c),a		;7e47
	out (c),a		;7e49
	out (c),a		;7e4b
	outi		;7e4d
	jp nz,vuelca_un_color		;7e4f   ; el grupo siguiente
	ret			;7e52
reparte_sprites:		; De las fichas a la lista
	ld ix,0e000h		;7e53   ; el tipo del robot del jugador
	ld iy,0e300h		;7e57   ; la lista de sprites
	ld de,00020h		;7e5b
	ld bc,01810h		;7e5e   ; 24 fichas y 16 grupos como mucho
	ld a,(0e420h)		;7e61   ; cambia en cada interrupcion
	or a			;7e64   ; un cuadro de principio a fin y el siguiente del reves: asi parpadean en vez de faltar siempre los mismos
	jp z,reparte_ficha		;7e65
	ld ix,0e2e0h		;7e68   ; la ultima ficha
	ld de,0ffe0h		;7e6c
reparte_ficha:
	exx			;7e6f
	bit 5,(ix+000h)		;7e70   ; solo los tipos ya preparados
	jr z,reparte_siguiente		;7e74
	ld c,(ix+005h)		;7e76   ; la Y
	ld b,(ix+007h)		;7e79   ; la X
	ld a,c			;7e7c
	cp 098h		;7e7d   ; por debajo del suelo
	jr c,reparte_mira		;7e7f
	cp 0e0h		;7e81   ; y por encima del todo, si
	jr c,reparte_siguiente		;7e83
reparte_mira:
	ld a,(ix+012h)		;7e85   ; un bit por cada uno de sus cuatro sprites
	rrc a		;7e88
	jr z,reparte_siguiente		;7e8a
	call c,sprite_1		;7e8c
	rrca			;7e8f
	call c,sprite_2		;7e90
	rrca			;7e93
	call c,sprite_3		;7e94
	rrca			;7e97
	call c,sprite_4		;7e98
reparte_siguiente:
	exx			;7e9b
	add ix,de		;7e9c
	djnz reparte_ficha		;7e9e
	ld a,010h		;7ea0   ; cuantos se han usado
	sub c			;7ea2
	ld (0e422h),a		;7ea3   ; cuantos grupos de sprites
	ret			;7ea6
sprite_1:		; Arriba a la izquierda
	ld l,c			;7ea7
	ld h,b			;7ea8
	ld e,(ix+016h)		;7ea9   ; el dibujo de arriba a la izquierda
	ld d,e			;7eac
	set 2,d		;7ead
	jp sprite_a_la_lista		;7eaf
sprite_2:		; Arriba a la derecha
	ld hl,01000h		;7eb2
	add hl,bc			;7eb5
	ld e,(ix+017h)		;7eb6   ; el de arriba a la derecha
	ld d,e			;7eb9
	set 2,d		;7eba
	jp sprite_a_la_lista		;7ebc
sprite_3:		; Abajo a la izquierda
	ld hl,00010h		;7ebf
	add hl,bc			;7ec2
	ld e,(ix+018h)		;7ec3   ; el de abajo a la izquierda
	ld d,e			;7ec6
	set 2,d		;7ec7
	jp sprite_a_la_lista		;7ec9
sprite_4:		; Abajo a la derecha
	ld hl,01010h		;7ecc
	add hl,bc			;7ecf
	ld e,(ix+019h)		;7ed0   ; el de abajo a la derecha
	ld d,e			;7ed3
	set 2,d		;7ed4
sprite_a_la_lista:
	dec l			;7ed6
	ld (iy+000h),l		;7ed7   ; la Y
	ld (iy+001h),h		;7eda   ; la X
	ld (iy+002h),e		;7edd   ; el primer dibujo
	ld (iy+003h),d		;7ee0   ; el segundo
	ld l,(ix+01ah)		;7ee3   ; el color del primer plano
	ld h,(ix+01bh)		;7ee6   ; el color del segundo plano
	ld (iy+004h),l		;7ee9   ; el color del primero
	set 6,h		;7eec   ; el segundo lleva el bit de juntar colores
	ld (iy+005h),h		;7eee   ; el del segundo
	ld de,00006h		;7ef1
	add iy,de		;7ef4
	exx			;7ef6
	dec c			;7ef7
	exx			;7ef8
	ret nz			;7ef9   ; lleno: no cabe ninguno mas
	ld a,010h		;7efa
	ld (0e422h),a		;7efc   ; cuantos grupos de sprites
	pop hl			;7eff
	ret			;7f00
quita_todos:
	ld hl,0ba00h		;7f01
	ld bc,00080h		;7f04
	ld a,0d8h		;7f07   ; 216 en todas las Y
	call rellena_vram		;7f09
	ld hl,00000h		;7f0c
	ld (0e420h),hl		;7f0f   ; cambia en cada interrupcion
	ld (0e422h),hl		;7f12   ; cuantos grupos de sprites
	ret			;7f15
pon_banco:		; El banco A en 0x8000-0xBFFF
	ld (0e42ah),a		;7f16   ; apuntado, para que la interrupcion lo devuelva
	ld (07000h),a		;7f19   ; el mapper ASCII de 16 KB
	ret			;7f1c
lee_mandos:
	call lee_mando_1		;7f1d
	call lee_mando_2		;7f20
	call lee_fila_7		;7f23
	ret			;7f26
lee_mando_1:		; Y el teclado
	ld b,000h		;7f27
	call lee_mando		;7f29
	ld hl,(0e517h)		;7f2c   ; los mandos del cuadro de antes
	ld l,a			;7f2f   ; lo de ahora abajo, lo de antes arriba
	ld (0e518h),hl		;7f30   ; el mando 1
	call suma_teclado		;7f33
	ret			;7f36
lee_mando_2:
	ld b,001h		;7f37
	call lee_mando		;7f39
	ld hl,(0e519h)		;7f3c   ; el mando 2, antes
	ld l,a			;7f3f
	ld (0e51ah),hl		;7f40   ; el mando 2
	ret			;7f43
lee_mando:		; B, 0 o 1: que puerto
	ld a,007h		;7f44
	call 00096h		;7f46   ; BIOS RDPSG - Reads value from PSG-register
	ld e,a			;7f49
	res 6,e		;7f4a   ; el puerto A de entrada y el B de salida
	set 7,e		;7f4c
	ld a,007h		;7f4e
	call 00093h		;7f50   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00fh		;7f53
	call 00096h		;7f55   ; BIOS RDPSG - Reads value from PSG-register
	add a,a			;7f58
	add a,a			;7f59
	rr b		;7f5a   ; el bit 6 del registro 15 elige el mando
	rra			;7f5c
	scf			;7f5d
	rra			;7f5e
	ld e,a			;7f5f
	ld a,00fh		;7f60
	call 00093h		;7f62   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;7f65   ; lo que pulsa
	call 00096h		;7f67   ; BIOS RDPSG - Reads value from PSG-register
	cpl			;7f6a   ; del reves: un 1 es pulsado
	ret			;7f6b
suma_teclado:		; Cursores, espacio y RETURN, como si fueran el mando 1
	ld a,008h		;7f6c   ; la fila 8
	call 00141h		;7f6e   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;7f71
	ld l,a			;7f72
	ld h,000h		;7f73
	add hl,hl			;7f75
	sla h		;7f76
	add hl,hl			;7f78
	add hl,hl			;7f79
	bit 7,l		;7f7a
	jr z,suma_espacio		;7f7c
	set 2,h		;7f7e
suma_espacio:
	bit 3,l		;7f80
	jr z,suma_return		;7f82
	set 4,h		;7f84
suma_return:
	ld a,(0e518h)		;7f86   ; el mando 1
	or h			;7f89
	ld h,a			;7f8a
	ld a,007h		;7f8b   ; la fila 7
	call 00141h		;7f8d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	add a,a			;7f90
	ld a,h			;7f91
	jr c,suma_teclado_pon		;7f92
	or 020h		;7f94   ; RETURN hace de boton B
suma_teclado_pon:
	ld (0e518h),a		;7f96   ; el mando 1
	ret			;7f99
lee_fila_7:		; STOP
	ld a,007h		;7f9a
	call 00141h		;7f9c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;7f9f
	ld hl,(0e51bh)		;7fa0   ; la fila 7, antes
	ld l,a			;7fa3
	ld (0e51ch),hl		;7fa4   ; la fila 7 del teclado
	ret			;7fa7
pon_cursores:		; La bola y la marca de la letra que toca
	call pon_bola_en_letras		;7fa8
	call pon_marca_de_letra		;7fab
	ld hl,0a000h		;7fae
	call sube_cursor		;7fb1
	ret			;7fb4
pon_bola_en_letras:
	ld hl,(0e4c8h)		;7fb5   ; la fila de la bola
	add hl,hl			;7fb8
	add hl,hl			;7fb9
	add hl,hl			;7fba
	dec l			;7fbb
	ld (0e300h),hl		;7fbc   ; la lista de sprites
	ld hl,00400h		;7fbf
	ld (0e302h),hl		;7fc2   ; su dibujo
	ld hl,04201h		;7fc5
	ld (0e304h),hl		;7fc8   ; sus colores
	ret			;7fcb
pon_marca_de_letra:
	ld a,(0e4cah)		;7fcc   ; por que letra va
	ld l,005h		;7fcf
	add a,00ch		;7fd1
	ld h,a			;7fd3
	add hl,hl			;7fd4
	add hl,hl			;7fd5
	add hl,hl			;7fd6
	ld (0e306h),hl		;7fd7   ; el segundo de la lista
	ld hl,00400h		;7fda
	ld (0e308h),hl		;7fdd   ; su dibujo
	ld hl,04201h		;7fe0
	ld (0e30ah),hl		;7fe3   ; sus colores
	ld hl,0e422h		;7fe6   ; cuantos grupos de sprites
	ld (hl),002h		;7fe9
	ret			;7feb

; ----------------------------------------------------------------------
; DATOS relleno: A 0xFF
;   0x7fec..0x7ff0  (4 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh	; 7fec

; ======================================================================
; CODIGO 0x7ff0..0x7ff7  (7 bytes)
; ======================================================================


textos_y_puntos:
	call pantalla_de_textos		;7ff0
	call pone_puntos		;7ff3
	ret			;7ff6

; ----------------------------------------------------------------------
; DATOS relleno_2: A 0xFF
;   0x7ff7..0x8000  (9 bytes)
DATA_relleno_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ff7  .........
