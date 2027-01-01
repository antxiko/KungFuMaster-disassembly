; ==========================================================================
; Kung Fu Master - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB" y la direccion de INIT, 0x8010
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,010h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ======================================================================
; CODIGO 0x8010..0x96c1  (5809 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL JUEGO, DE PRINCIPIO A FIN =====
; ----------------------------------------------------------------------
inicio:
	di			;8010
	ld a,0c3h		;8011
	ld (0fd9ah),a		;8013   ; un JP en el gancho de la interrupcion
	ld hl,interrupcion		;8016
	ld (0fd9bh),hl		;8019   ; el gancho: a donde salta
	ei			;801c
	ld sp,0f000h		;801d
	ld hl,0e000h		;8020   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld de,0e001h		;8023   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld (hl),000h		;8026   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld bc,00fffh		;8028   ; 4 KB de variables a cero
	ldir		;802b   ; 4095 bytes
	ld hl,04000h		;802d   ; en los dibujos de los caracteres, tercio 1
	xor a			;8030
	call llena_la_VRAM		;8031   ; HL bytes con A, desde DE
	ld b,006h		;8034   ; el record, seis ceros
	ld hl,0e258h		;8036   ; el record, en cifras
	call pone_ceros		;8039   ; B caracteres "0" desde HL
	call pone_los_registros		;803c   ; del chip de video
	call carga_los_caracteres		;803f   ; los tres tercios
	call carga_los_sprites		;8042
	ld b,014h		;8045   ; veinte fichas
	ld ix,0e000h		;8047   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld de,0e065h		;804b   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld hl,0b0bch		;804e
	call encadena_las_fichas		;8051   ; Cada cosa dice cual va detras
	ld hl,0e000h		;8054   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld (0e0fah),hl		;8057   ; por que cosa se empieza a pintar: cambia cuando se juntan, para que no desaparezca siempre la misma
	call presentacion		;805a   ; los letreros, unos segundos
menu_y_partida:
	call esconde_todo		;805d   ; las veinte fichas
	call menu		;8060   ; y espera una tecla
	call elige_el_nivel		;8063   ; Del 1 al 6; desde el 4, a dos jugadores
	call pone_el_marcador_a_cero		;8066   ; cinco maestros, 60 enemigos
	call pinta_los_puntos		;8069   ; los de los dos, y el record
	call cambia_de_fase		;806c   ; Apunta lo del que jugaba, y ensena de quien es el turno
empieza_la_fase:
	ld a,006h		;806f
	ld (0e0f3h),a		;8071   ; lo que falta para mirar la palanca
	ld (0e170h),a		;8074   ; los pasos de la muerte
	ld a,007h		;8077
	ld (0e10fh),a		;8079   ; lo que falta para que salga otro enemigo
	ld a,002h		;807c
	ld (0e0f4h),a		;807e   ; que sala se ve, de 1 a 4
	ld (0e114h),a		;8081   ; los pasos que faltan para cambiar de sala
	ld a,008h		;8084
	ld (0e0fch),a		;8086   ; lo que falta para mover a los enemigos
	ld a,001h		;8089
	ld (0e15fh),a		;808b   ; 1, no hay estrella volando
	ld (0e1a0h),a		;808e   ; el letrero que parpadea de arriba
	ld (0e1a8h),a		;8091   ; 1, quedan enemigos por tumbar
	ld hl,0e0fdh		;8094   ; por donde sale el siguiente enemigo, de 1 a 5
	ld (hl),001h		;8097   ; por donde sale el siguiente enemigo, de 1 a 5
	ld de,0e0feh		;8099   ; 1, el maestro anda de lado
	ld bc,00010h		;809c
	ldir		;809f   ; 16 bytes
	xor a			;80a1
	ld (0e11ch),a		;80a2   ; lo que falta para recoger el golpe
	ld (0e132h),a		;80a5   ; 1, el primer enemigo esta saliendo
	ld (0e14dh),a		;80a8   ; 1, el segundo enemigo esta saliendo
	ld (0e270h),a		;80ab   ; la voz A
	ld (0e279h),a		;80ae   ; la voz B
	ld (0e282h),a		;80b1   ; la voz C
	ld (0e10eh),a		;80b4   ; 1, ya ha sonado la musica de empezar
	ld hl,0e151h		;80b7   ; 0, el segundo enemigo espera para salir
	ld (hl),000h		;80ba   ; 0, el segundo enemigo espera para salir
	ld de,0e152h		;80bc   ; 1, al pegar se echa atras
	ld bc,00004h		;80bf
	ldir		;80c2   ; 4 bytes
	ld a,005h		;80c4
	ld (0e19fh),a		;80c6   ; el letrero que parpadea de arriba
	ld (0e1a3h),a		;80c9   ; el otro letrero que parpadea
	ld a,008h		;80cc
	ld (0e115h),a		;80ce   ; lo que falta para mirar los botones
	ld a,030h		;80d1
	ld (0e164h),a		;80d3   ; lo que falta para que salga un cuchillo
	ld a,008h		;80d6
	ld (0e150h),a		;80d8   ; lo que espera el primero
	ld a,020h		;80db
	ld (0e1a7h),a		;80dd   ; lo que falta para quitar un segundo
	ld a,080h		;80e0   ; 128 cuadros de respiro al acabar
	ld (0e156h),a		;80e2   ; lo que espera el segundo
	ld (0e16fh),a		;80e5   ; lo que falta para el siguiente paso de la muerte
	ld (0e262h),a		;80e8   ; lo que queda de la pausa al acabar una fase
	ld a,078h		;80eb
	ld (0e110h),a		;80ed   ; la columna del maestro
	call calla_las_tres_voces		;80f0   ; volumen a cero
	ld hl,0be3dh		;80f3
	call pone_dos_voces		;80f6   ; HL, las dos seguidas
	call pone_la_linea		;80f9   ; A los cuatro sprites del maestro
	call pone_la_columna		;80fc   ; a los cuatro sprites del maestro
	ld hl,0e065h		;80ff   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld b,004h		;8102
	ld a,000h		;8104
	call pone_A_cada_siete		;8106   ; B veces, desde HL: un dato de cada ficha
	call a_la_derecha		;8109
	call sube_los_sprites		;810c   ; Siguiendo la cadena
	ld bc,0e201h		;810f   ; los enemigos que le faltan al primero, y lo de las vasijas
	call 00047h		;8112   ; BIOS WRTVDP - Writes data in the VDP-register
	call borra_el_aviso_del_cuadro		;8115   ; hasta el siguiente
vuelta_del_juego:		; Una por cuadro
	ld hl,0e265h		;8118   ; el bit 0, ha pasado un cuadro
espera_al_cuadro:
	bit 0,(hl)		;811b   ; el bit 0, ha pasado un cuadro
	jr z,espera_al_cuadro		;811d
	call borra_el_aviso_del_cuadro		;811f   ; hasta el siguiente
	ld a,(0e266h)		;8122   ; el estado del chip de video en ese cuadro
	call con_que_cosa_se_queda		;8125   ; El quinto sprite de la linea, segun el chip
	call mira_las_teclas_de_mando		;8128   ; ESC, pausa; CTRL y STOP, al menu
	ld a,(0e10bh)		;812b   ; 1, en marcha; 0, en pausa
	and a			;812e
	jp z,en_pausa		;812f
	ld iy,0e19fh		;8132   ; el letrero que parpadea de arriba
	ld (iy+002h),01fh		;8136
	ld (iy+003h),013h		;813a
	ld b,008h		;813e
	ld de,00548h		;8140
	ld a,(0e1aeh)		;8143   ; 1, le toca al segundo
	and a			;8146
	jr z,parpadea_el_letrero		;8147   ; El "1" o el "2" del que juega
	ld de,00540h		;8149
parpadea_el_letrero:		; El "1" o el "2" del que juega
	call parpadea		;814c   ; B caracteres
	ld a,(0e10eh)		;814f   ; 1, ya ha sonado la musica de empezar
	and a			;8152
	jp z,musica_y_record		;8153
	ld a,(0e10dh)		;8156   ; 1, la partida sigue
	and a			;8159
	jp z,le_toca_morir		;815a
	ld a,(0e106h)		;815d   ; 1, el maestro sigue vivo
	and a			;8160
	push af			;8161
	call z,se_va_al_cielo		;8162   ; Con un aro, subiendo hasta arriba
	pop af			;8165
	jp z,musica_y_record		;8166
	call gasta_la_barra		;8169
	ld a,(0e262h)		;816c   ; lo que queda de la pausa al acabar una fase
	cp 080h		;816f
	jr nz,fase_acabada		;8171
	call gasta_el_tiempo		;8173   ; uno cada 32 cuadros; a cero, muere
	call mira_la_palanca_a_su_ritmo		;8176   ; segun la dificultad
	call mira_los_botones_a_su_ritmo		;8179   ; cada seis cuadros
	call quita_las_nubes		;817c   ; las que ya han durado bastante
	call mueve_el_cuchillo		;817f   ; Desde el nivel 2; cruza la pantalla de lado a lado
	call mueve_a_los_enemigos_a_su_ritmo		;8182   ; segun la dificultad
	call da_un_maestro_mas		;8185   ; Cada diez mil puntos, hasta siete
	call avisa_de_que_queda_poco		;8188   ; un pitido
	call que_fase_es		;818b   ; Cero, la de las vasijas
	jr z,fase_de_las_vasijas		;818e
	call mueve_la_estrella		;8190   ; En el nivel 3; la tira el segundo enemigo
	call mira_si_sale_otro_enemigo		;8193
	jr fin_de_la_vuelta		;8196
fase_de_las_vasijas:
	call rompe_la_vasija		;8198   ; Cinco cuadros por paso, y cinco pasos
	call coge_el_trozo		;819b   ; si el maestro esta encima
	call sale_un_trozo_de_llave		;819e   ; Tras la tercera vasija si la columna del maestro acaba en 0Ch o mas; si no, tras la sexta. Sale donde estaba la ultima
	call deja_el_trozo		;81a1   ; Si esta justo en el hueco de la llave
	call salen_de_golpe		;81a4   ; Cada cierto tiempo, todos los enemigos que falten a la vez
	call se_escapa_el_trozo		;81a7   ; En el nivel 3, el trozo da vueltas por la pantalla
fin_de_la_vuelta:
	call recoge_el_golpe		;81aa   ; cuando acaba la cuenta
	call cambia_el_orden_de_pintar		;81ad   ; El chip solo ensena cuatro sprites por linea
fase_acabada:
	call mira_si_acaba_la_fase		;81b0   ; Ni un enemigo y, ademas, la llave entera o el final de las salas
	jr musica_y_record		;81b3
le_toca_morir:
	ld a,(0e270h)		;81b5   ; la voz A
	and a			;81b8
	jr nz,musica_y_record		;81b9
	call cambia_de_fase		;81bb   ; Apunta lo del que jugaba, y ensena de quien es el turno
	jp empieza_la_fase		;81be
musica_y_record:
	call toca_las_tres_voces		;81c1
	call mira_si_acaba_la_musica		;81c4   ; Hasta que no acaba la de empezar, no se mueve nada
	call mira_el_record		;81c7
en_pausa:
	call sube_los_sprites		;81ca   ; Siguiendo la cadena
	jp vuelta_del_juego		;81cd   ; Una por cuadro
borra_el_aviso_del_cuadro:		; hasta el siguiente
	di			;81d0
	ld hl,0e265h		;81d1   ; el bit 0, ha pasado un cuadro
	res 0,(hl)		;81d4   ; el bit 0, ha pasado un cuadro
	ei			;81d6
	ret			;81d7
interrupcion:
	call 0013eh		;81d8   ; BIOS RDVDP - Reads VDP status register
	ld (0e266h),a		;81db   ; el estado del chip de video en ese cuadro
	ld hl,0e265h		;81de   ; el bit 0, ha pasado un cuadro
	set 0,(hl)		;81e1   ; el bit 0, ha pasado un cuadro
	ret			;81e3
mira_si_acaba_la_musica:		; Hasta que no acaba la de empezar, no se mueve nada
	ld a,(0e270h)		;81e4   ; la voz A
	and a			;81e7
	ret nz			;81e8
	ld a,001h		;81e9
	ld (0e10eh),a		;81eb   ; 1, ya ha sonado la musica de empezar
	ret			;81ee
calla_las_tres_voces:		; volumen a cero
	ld b,003h		;81ef
	ld a,008h		;81f1
otra_voz:
	push af			;81f3
	ld (0e28bh),a		;81f4   ; el registro del volumen de esa voz
	call calla_la_voz		;81f7   ; la que toque
	pop af			;81fa
	inc a			;81fb
	djnz otra_voz		;81fc
	ret			;81fe
mira_las_teclas_de_mando:		; ESC, pausa; CTRL y STOP, al menu
	ld c,007h		;81ff
	call lee_una_fila_del_teclado		;8201   ; la fila C
	bit 4,a		;8204   ; STOP
	jr nz,mira_la_pausa		;8206
	ld c,006h		;8208
	call lee_una_fila_del_teclado		;820a   ; la fila C
	bit 1,a		;820d   ; CTRL
	jp nz,mira_la_pausa		;820f
	call calla_las_tres_voces		;8212   ; volumen a cero
	jp menu_y_partida		;8215
mira_la_pausa:
	bit 2,a		;8218   ; ESC
	jr nz,se_ha_soltado		;821a
	ld a,(0e10ch)		;821c   ; 1, se ha soltado la tecla de pausa
	and a			;821f
	ret z			;8220
	xor a			;8221
	ld (0e10ch),a		;8222   ; 1, se ha soltado la tecla de pausa
	ld a,(0e10bh)		;8225   ; 1, en marcha; 0, en pausa
	and a			;8228
	jr z,sigue		;8229
	xor a			;822b
	jr apunta_la_pausa		;822c
sigue:
	ld a,001h		;822e
apunta_la_pausa:
	ld (0e10bh),a		;8230   ; 1, en marcha; 0, en pausa
	ret			;8233
se_ha_soltado:
	ld a,001h		;8234
	ld (0e10ch),a		;8236   ; 1, se ha soltado la tecla de pausa
	ret			;8239
presentacion:		; los letreros, unos segundos
	call borra_la_pantalla		;823a   ; toda en negro
	ld hl,0b242h		;823d
	call escribe_los_letreros		;8240   ; HL: cuantos, y cada uno con su sitio y su largo
	ld hl,05ac6h		;8243   ; fila 22, columna 6
	ld a,0b5h		;8246
	call 0004dh		;8248   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,05896h		;824b   ; fila 4, columna 22
	ld a,0b4h		;824e
	call 0004dh		;8250   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,004ffh		;8253
	call espera		;8256   ; HL vueltas de 255
	ret			;8259
menu:		; y espera una tecla
	call borra_la_pantalla		;825a   ; toda en negro
	ld a,0f1h		;825d
	call colores_de_las_letras		;825f   ; A, el color
	ld hl,0b297h		;8262
	call escribe_los_letreros		;8265   ; HL: cuantos, y cada uno con su sitio y su largo
	ld hl,00180h		;8268
	call espera		;826b   ; HL vueltas de 255
	ret			;826e
colores_de_las_letras:		; A, el color
	ld hl,06180h		;826f   ; los colores de los caracteres, tercio 1
	ld b,050h		;8272
	call repite_un_byte		;8274   ; B veces A, desde HL
	ret			;8277
pone_ceros:		; B caracteres "0" desde HL
	and a			;8278
pone_ceros_p1:
	ld (hl),030h		;8279
	inc hl			;827b
	djnz pone_ceros_p1		;827c
	ret			;827e
elige_el_nivel:		; Del 1 al 6; desde el 4, a dos jugadores
	ld ix,0e1ach		;827f   ; el nivel elegido, de 1 a 3
otra_mirada_al_teclado:
	ld c,000h		;8283
	call lee_una_fila_del_teclado		;8285   ; la fila C
	ld b,001h		;8288
	ld hl,0e1ach		;828a   ; el nivel elegido, de 1 a 3
	push af			;828d
otra_tecla_del_1_al_6:
	ld (hl),b			;828e   ; el nivel elegido, de 1 a 3
	pop af			;828f
	srl a		;8290   ; entre 2
	bit 0,a		;8292
	jr z,apunta_el_nivel		;8294
	push af			;8296
	inc b			;8297
	ld a,b			;8298
	cp 004h		;8299
	jr nz,otra_tecla_del_1_al_6_p1		;829b
	inc b			;829d
	jr otra_tecla_del_1_al_6		;829e
otra_tecla_del_1_al_6_p1:
	cp 008h		;82a0
	jr nz,otra_tecla_del_1_al_6		;82a2
	pop af			;82a4
	jr otra_mirada_al_teclado		;82a5
apunta_el_nivel:
	ld a,(0e1ach)		;82a7   ; el nivel elegido, de 1 a 3
	cp 004h		;82aa
	jp p,dos_jugadores		;82ac
	ld (ix+001h),000h		;82af   ; lo del jugador: 2, sigue
	ld (ix+015h),001h		;82b3   ; lo del jugador: 1, ha perdido
	jr prepara_el_nivel		;82b7
dos_jugadores:
	ld (0e1b0h),a		;82b9   ; el nivel del segundo jugador
	ld (ix+001h),001h		;82bc   ; lo del jugador: 2, sigue
	ld (ix+012h),000h		;82c0   ; lo del jugador: 1, juegan dos
	ld (ix+015h),000h		;82c4   ; lo del jugador: 1, ha perdido
	push af			;82c8
	call pregunta_cuantas_palancas		;82c9   ; para dos jugadores
	pop af			;82cc
prepara_el_nivel:
	ld (0e1afh),a		;82cd   ; el nivel del primer jugador
	ld (ix+002h),001h		;82d0
	ld (ix+00ah),000h		;82d4
	ld (ix+00dh),000h		;82d8
	ld bc,00201h		;82dc
	xor a			;82df
	push af			;82e0
prepara_el_nivel_p1:
	ld a,(0e1ach)		;82e1   ; el nivel elegido, de 1 a 3
	and 003h		;82e4
	cp c			;82e6
	jr z,prepara_el_nivel_p2		;82e7
	pop af			;82e9
	add a,004h		;82ea
	push af			;82ec
	inc c			;82ed
	djnz prepara_el_nivel_p1		;82ee
prepara_el_nivel_p2:
	pop af			;82f0
	ld (0e1bah),a		;82f1   ; la fase del primero, para la dificultad
	ld (0e1c2h),a		;82f4   ; la fase del segundo, para la dificultad
	ret			;82f7
pregunta_cuantas_palancas:		; para dos jugadores
	call borra_la_pantalla		;82f8   ; toda en negro
	ld hl,0b328h		;82fb
	call escribe_los_letreros		;82fe   ; HL: cuantos, y cada uno con su sitio y su largo
espera_el_1_o_el_2:
	ld c,000h		;8301
	call lee_una_fila_del_teclado		;8303   ; la fila C
	bit 1,a		;8306   ; el 1
	jr z,una_para_los_dos		;8308
	bit 2,a		;830a   ; el 2
	jr z,una_cada_uno		;830c
	jr espera_el_1_o_el_2		;830e
una_para_los_dos:
	ld a,001h		;8310   ; el muro numero 1
	jr una_cada_uno_p1		;8312
una_cada_uno:
	xor a			;8314
una_cada_uno_p1:
	ld (0e263h),a		;8315   ; 1, una sola palanca para los dos
	ret			;8318
pone_el_marcador_a_cero:		; cinco maestros, 60 enemigos
	ld a,030h		;8319   ; el muro numero 48
	ld (0e1ech),a		;831b   ; los enemigos que le faltan al primero, y lo de las vasijas
	ld (0e22ch),a		;831e   ; los enemigos que le faltan al segundo, y lo de las vasijas
	ld a,036h		;8321   ; 60 enemigos, primera cifra
	ld (0e1edh),a		;8323   ; los enemigos que le faltan al primero, y lo de las vasijas
	ld (0e22dh),a		;8326   ; los enemigos que le faltan al segundo, y lo de las vasijas
	ld a,035h		;8329   ; cinco maestros
	ld (0e1f0h),a		;832b   ; los enemigos que le faltan al primero, y lo de las vasijas
	ld (0e230h),a		;832e   ; los enemigos que le faltan al segundo, y lo de las vasijas
	ld ix,0e1ach		;8331   ; el nivel elegido, de 1 a 3
	ld (ix+00ch),007h		;8335
	ld (ix+014h),007h		;8339
	ld (ix+008h),030h		;833d   ; lo del jugador: sus enemigos, decenas
	ld (ix+009h),030h		;8341   ; lo del jugador: sus enemigos, unidades
	ld (ix+010h),030h		;8345
	ld (ix+011h),030h		;8349
	ld (ix+00fh),031h		;834d
	ld (ix+017h),031h		;8351
	ld a,013h		;8355   ; el muro numero 19
	call colores_de_las_letras		;8357   ; A, el color
	ld b,00ch		;835a
	ld hl,0e24ch		;835c   ; los puntos de los dos jugadores, en cifras
	call pone_ceros		;835f   ; B caracteres "0" desde HL
	ret			;8362
donde_van_sus_puntos:		; DE, segun a quien le toque
	ld de,00008h		;8363
	ld a,(0e1aeh)		;8366   ; 1, le toca al segundo
	and a			;8369
	ret nz			;836a
	ld de,00048h		;836b
	ret			;836e
mira_si_acaba_la_fase:		; Ni un enemigo y, ademas, la llave entera o el final de las salas
	ld b,002h		;836f
	ld hl,0180bh		;8371   ; los enemigos que faltan, leidos del marcador
mira_si_acaba_la_fase_p1:
	call lee_un_caracter		;8374   ; el que hay en HL, en la pantalla
	cp 030h		;8377   ; ¿un cero?
	ret nz			;8379
	inc hl			;837a
	djnz mira_si_acaba_la_fase_p1		;837b
	ld iy,0e1a3h		;837d   ; el otro letrero que parpadea
	ld (iy+002h),013h		;8381
	ld (iy+003h),019h		;8385
	ld b,010h		;8389
	ld de,00530h		;838b
	call parpadea		;838e   ; B caracteres
	xor a			;8391
	ld (0e109h),a		;8392   ; 0, ya no queda nadie por tumbar: los que caigan de mas valen 80
	call que_fase_es		;8395   ; Cero, la de las vasijas
	jr nz,mira_si_acaba_la_fase_p2		;8398
	ld a,(0e17fh)		;839a   ; que trozo de llave toca: 20h, 21h o 22h; 23h, ya estan los tres
	cp 023h		;839d   ; ¿ya estan los tres trozos?
	ret m			;839f
	jr fase_terminada		;83a0
mira_si_acaba_la_fase_p2:
	ld a,(0e18dh)		;83a2   ; 0, ha llegado al final de las salas
	and a			;83a5
	ret nz			;83a6
	ld hl,0e262h		;83a7   ; lo que queda de la pausa al acabar una fase
	dec (hl)			;83aa   ; lo que queda de la pausa al acabar una fase
	ret nz			;83ab
fase_terminada:
	call donde_van_sus_puntos		;83ac   ; DE, segun a quien le toque
	ld bc,00401h		;83af   ; 1 en la cifra 4
	call suma_puntos		;83b2   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	call sube_los_sprites		;83b5   ; Siguiendo la cadena
	ld a,(0e106h)		;83b8   ; 1, el maestro sigue vivo
	and a			;83bb
	ret z			;83bc
	xor a			;83bd
	ld (0e10dh),a		;83be   ; 1, la partida sigue
	ld hl,0bddfh		;83c1
	call pone_dos_voces		;83c4   ; HL, las dos seguidas
	ret			;83c7
quita_un_maestro:
	push de			;83c8
	ld de,0004ch		;83c9
	ld b,001h		;83cc
	call resta_uno		;83ce   ; Tambien sobre la pantalla
	pop de			;83d1
	ret			;83d2
mueve_a_los_enemigos_a_su_ritmo:		; segun la dificultad
	ld hl,0e0fch		;83d3   ; lo que falta para mover a los enemigos
	dec (hl)			;83d6   ; lo que falta para mover a los enemigos
	ret nz			;83d7
	ld a,(0e260h)		;83d8   ; cada cuanto se mueven los enemigos
	ld (hl),a			;83db   ; lo que falta para mover a los enemigos
	call mueve_a_los_tres		;83dc   ; enemigos
	ret			;83df
trae_a_otro_enemigo:		; si no viene ya uno
	ld a,(0e153h)		;83e0   ; 1, hay uno saliendo
	and a			;83e3
	ret nz			;83e4
	ld hl,0e10fh		;83e5   ; lo que falta para que salga otro enemigo
	dec (hl)			;83e8   ; lo que falta para que salga otro enemigo
	ret nz			;83e9
	call llega_uno_desde_el_fondo		;83ea   ; Cinco pasos, cada vez mas grande
	ld a,010h		;83ed   ; el muro numero 16
	ld (0e10fh),a		;83ef   ; lo que falta para que salga otro enemigo
	ret			;83f2
recoge_el_golpe:		; cuando acaba la cuenta
	ld a,(0e11ch)		;83f3   ; lo que falta para recoger el golpe
	and a			;83f6
	ret z			;83f7
	dec a			;83f8
	ld (0e11ch),a		;83f9   ; lo que falta para recoger el golpe
	ret nz			;83fc
	call vuelve_a_su_postura		;83fd   ; la de antes de pegar
	ret			;8400
mira_la_palanca_a_su_ritmo:		; segun la dificultad
	ld hl,0e0f3h		;8401   ; lo que falta para mirar la palanca
	dec (hl)			;8404   ; lo que falta para mirar la palanca
	ld a,(hl)			;8405   ; lo que falta para mirar la palanca
	cp 003h		;8406   ; a mitad de la cuenta mira solo arriba y abajo
	jr z,mira_la_palanca_a_su_ritmo_p1		;8408
	and a			;840a
	ret nz			;840b
	ld d,000h		;840c
	ld a,(0e261h)		;840e   ; cada cuanto se mira la palanca
	ld (0e0f3h),a		;8411   ; lo que falta para mirar la palanca
	jr mira_la_palanca_a_su_ritmo_p2		;8414
mira_la_palanca_a_su_ritmo_p1:
	ld d,001h		;8416
mira_la_palanca_a_su_ritmo_p2:
	call lee_la_palanca		;8418   ; De la 1 o la 2; si esta suelta, los cursores
	ret			;841b
mira_los_botones_a_su_ritmo:		; cada seis cuadros
	ld hl,0e115h		;841c   ; lo que falta para mirar los botones
	dec (hl)			;841f   ; lo que falta para mirar los botones
	ret nz			;8420
	call mira_el_boton_del_puno		;8421   ; el boton de la palanca o el espacio
	call mira_el_boton_de_la_patada		;8424   ; el segundo boton o GRAPH
	ld a,006h		;8427
	ld (0e115h),a		;8429   ; lo que falta para mirar los botones
	ret			;842c
mira_si_sale_otro_enemigo:
	call trae_a_otro_enemigo		;842d   ; si no viene ya uno
	ld c,001h		;8430
	ld de,0e14fh		;8432   ; 0, el primer enemigo espera para salir
	ld hl,0e150h		;8435   ; lo que espera el primero
	ld ix,0e0ffh		;8438   ; 1, no hay primer enemigo
	call cuenta_para_salir		;843c   ; HL, la espera; DE, si ya ha salido; IX, su marca
	ld c,002h		;843f
	ld de,0e151h		;8441   ; 0, el segundo enemigo espera para salir
	ld hl,0e156h		;8444   ; lo que espera el segundo
	ld ix,0e102h		;8447   ; 1, no hay segundo enemigo
	call cuenta_para_salir		;844b   ; HL, la espera; DE, si ya ha salido; IX, su marca
	ld c,000h		;844e
	ld hl,0e0ffh		;8450   ; 1, no hay primer enemigo
	call le_toca_salir		;8453   ; si no esta llegando otro
	ld c,001h		;8456
	ld hl,0e102h		;8458   ; 1, no hay segundo enemigo
	call le_toca_salir		;845b   ; si no esta llegando otro
	ret			;845e
lee_la_palanca:		; De la 1 o la 2; si esta suelta, los cursores
	ld a,001h		;845f
	call lee_un_mando		;8461   ; A, cual; con el bit 7, su boton
	and a			;8464
	jr nz,mueve_al_maestro		;8465   ; y a la sala
	ld c,008h		;8467
	call lee_una_fila_del_teclado		;8469   ; la fila C
	bit 5,a		;846c   ; arriba
	jr nz,lee_la_palanca_p1		;846e
	ld a,001h		;8470
	jr mueve_al_maestro		;8472   ; y a la sala
lee_la_palanca_p1:
	bit 6,a		;8474   ; abajo
	jr nz,lee_la_palanca_p2		;8476
	ld a,005h		;8478
	jr mueve_al_maestro		;847a   ; y a la sala
lee_la_palanca_p2:
	bit 4,a		;847c   ; izquierda
	jr nz,lee_la_palanca_p3		;847e
	ld a,007h		;8480
	jr mueve_al_maestro		;8482   ; y a la sala
lee_la_palanca_p3:
	bit 7,a		;8484   ; derecha
	ret nz			;8486
	ld a,003h		;8487
mueve_al_maestro:		; y a la sala
	ld (0e0f2h),a		;8489   ; la direccion apretada, de 1 a 8
	ld a,(0e11ch)		;848c   ; lo que falta para recoger el golpe
	and a			;848f
	ret nz			;8490
	ld a,(0e0f2h)		;8491   ; la direccion apretada, de 1 a 8
	cp 001h		;8494   ; ¿arriba?
	jp z,hacia_arriba		;8496
	cp 005h		;8499   ; ¿abajo?
	jp z,hacia_abajo		;849b
	ld a,d			;849e
	and a			;849f
	ret nz			;84a0
	ld a,(0e0f2h)		;84a1   ; la direccion apretada, de 1 a 8
	cp 007h		;84a4   ; ¿a la izquierda?
	jp z,a_la_izquierda		;84a6
	cp 003h		;84a9   ; ¿a la derecha?
	jp z,a_la_derecha		;84ab
	ld a,(0e270h)		;84ae   ; la voz A
	cp 004h		;84b1
	jr z,mueve_al_maestro_p1		;84b3
	cp 005h		;84b5
	jr z,mueve_al_maestro_p1		;84b7
	cp 006h		;84b9
	ret nz			;84bb
mueve_al_maestro_p1:
	ld a,008h		;84bc
	ld (0e28bh),a		;84be   ; el registro del volumen de esa voz
	call calla_la_voz		;84c1   ; la que toque
	ret			;84c4
cuenta_para_salir:		; HL, la espera; DE, si ya ha salido; IX, su marca
	ld a,(de)			;84c5
	and a			;84c6
	ret nz			;84c7
	dec (hl)			;84c8
	ret nz			;84c9
	ld a,c			;84ca
	cp 001h		;84cb
	jr z,cuenta_para_salir_p1		;84cd
	ld (hl),0ffh		;84cf   ; 255 cuadros de espera
	jr cuenta_para_salir_p2		;84d1
cuenta_para_salir_p1:
	ld (hl),080h		;84d3   ; 128
cuenta_para_salir_p2:
	ld a,001h		;84d5
	ld (de),a			;84d7
	ld a,(0e153h)		;84d8   ; 1, hay uno saliendo
	and a			;84db
	jr z,cuenta_para_salir_p3		;84dc
	xor a			;84de
	ld (0e153h),a		;84df   ; 1, hay uno saliendo
	ld a,c			;84e2
	cp 001h		;84e3
	ret z			;84e5
	xor a			;84e6
	ld (0e101h),a		;84e7   ; cual sale ahora: el primero o el segundo
	ret			;84ea
cuenta_para_salir_p3:
	ld (ix+000h),000h		;84eb   ; 1, escondido
	ret			;84ef
le_toca_salir:		; si no esta llegando otro
	ld a,(hl)			;84f0
	and a			;84f1
	ret nz			;84f2
	ld a,(0e153h)		;84f3   ; 1, hay uno saliendo
	and a			;84f6
	ret z			;84f7
	xor a			;84f8
	ld (0e153h),a		;84f9   ; 1, hay uno saliendo
	ld (hl),001h		;84fc
	ld a,c			;84fe
	and a			;84ff
	ret z			;8500
	xor a			;8501
	ld (0e101h),a		;8502   ; cual sale ahora: el primero o el segundo
	ret			;8505

; ----------------------------------------------------------------------
; ===== LAS VASIJAS Y LA LLAVE =====
; ----------------------------------------------------------------------
monta_la_fase_de_las_vasijas:		; paredes, vasijas, llave y barra
	call pinta_las_paredes		;8506   ; de ladrillo, a los lados
	ld a,(0e19dh)		;8509   ; cuantas vasijas hay en cada una de las cuatro franjas: 7, y una mas cada vez, hasta 15
	ld c,a			;850c
	ld b,004h		;850d
	ld d,00fh		;850f
	ld iy,(0e196h)		;8511   ; donde estan las vasijas de esta fase
	call pone_las_vasijas		;8515   ; De una en una, de dos colores
	ld hl,05800h		;8518   ; fila 0, columna 0
	ld de,(0e198h)		;851b   ; donde va la llave: direccion en la pantalla, linea y columna
	add hl,de			;851f
	ld b,006h		;8520
	ld a,07dh		;8522
	call pinta_dos_renglones		;8524   ; de B caracteres cada uno
	call nada_roto		;8527   ; todo a cero
monta_la_fase_de_las_vasijas_p1:
	call pone_el_tiempo		;852a   ; a 999
	ld a,09fh		;852d
	call pinta_la_barra		;852f   ; DE, los caracteres
	ld ix,0e065h		;8532   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld (ix+00bh),004h		;8536   ; el sprite 2: su color
	ld (ix+019h),004h		;853a   ; el sprite 4: su color
	ld (ix+004h),009h		;853e   ; su color
	ld (ix+012h),009h		;8542   ; el sprite 3: su color
	ld a,008h		;8546
	ld (0e111h),a		;8548   ; la linea del maestro
	xor a			;854b
	ld (0e171h),a		;854c   ; 1, la fase de las salas; 0, la de las vasijas
	ret			;854f
nada_roto:		; todo a cero
	xor a			;8550
	ld (0e174h),a		;8551   ; para pintar las vasijas de dos colores
	ld (0e175h),a		;8554   ; la vasija que se rompe: el paso, lo que falta y donde esta
	ld (0e19eh),a		;8557   ; 1, el tercer enemigo esta saliendo
	ld (0e17ah),a		;855a   ; las vasijas rotas
	ld a,001h		;855d
	ld (0e17eh),a		;855f   ; 1, no hay trozo de llave a la vista
	ld a,020h		;8562   ; el primer trozo
	ld (0e17fh),a		;8564   ; que trozo de llave toca: 20h, 21h o 22h; 23h, ya estan los tres
	ld hl,00100h		;8567
	ld (0e185h),hl		;856a   ; lo que falta para que salgan mas enemigos de golpe
	ret			;856d
rompe_la_vasija:		; Cinco cuadros por paso, y cinco pasos
	ld a,(0e175h)		;856e   ; la vasija que se rompe: el paso, lo que falta y donde esta
	and a			;8571
	ret z			;8572
	ld iy,0e175h		;8573   ; la vasija que se rompe: el paso, lo que falta y donde esta
	dec (iy+001h)		;8577   ; la vasija que se rompe: lo que falta
	ret nz			;857a
	ld a,(iy+000h)		;857b   ; la vasija que se rompe: el paso
	cp 001h		;857e
	jr nz,rompe_la_vasija_p1		;8580
	ld a,095h		;8582
	call siguiente_trozo_de_vasija		;8584   ; A, el dibujo
	ret			;8587
rompe_la_vasija_p1:
	cp 002h		;8588
	jr nz,vasija_rota		;858a
	ld a,099h		;858c
	call siguiente_trozo_de_vasija		;858e   ; A, el dibujo
	ret			;8591
vasija_rota:
	ld de,0e282h		;8592   ; la voz C
	ld hl,0befbh		;8595
	call pone_un_sonido		;8598   ; Si no suena otro mas importante
	ld hl,0e17ah		;859b   ; las vasijas rotas
	inc (hl)			;859e   ; las vasijas rotas
	ld (iy+000h),000h		;859f   ; la vasija que se rompe: el paso
	ld l,(iy+002h)		;85a3   ; la vasija que se rompe: donde esta, parte baja
	ld h,(iy+003h)		;85a6   ; la vasija que se rompe: donde esta, parte alta
	call borra_la_vasija		;85a9   ; cuatro caracteres
	ret			;85ac
siguiente_trozo_de_vasija:		; A, el dibujo
	inc (iy+000h)		;85ad   ; la vasija que se rompe: el paso
	ld (iy+001h),005h		;85b0   ; la vasija que se rompe: lo que falta
	ld l,(iy+002h)		;85b4   ; la vasija que se rompe: donde esta, parte baja
	ld h,(iy+003h)		;85b7   ; la vasija que se rompe: donde esta, parte alta
pinta_la_vasija:		; HL, donde
	call pinta_dos_caracteres_p1		;85ba
	ld bc,00020h		;85bd   ; 32 bytes
	inc a			;85c0
	call pinta_dos_caracteres		;85c1   ; A y el siguiente, uno al lado del otro
	ret			;85c4
a_que_altura_esta:		; el enemigo A: si esta entre dos filas, no
	call busca_la_ficha		;85c5   ; La de la cosa A
	ld a,(ix+001h)		;85c8   ; su linea
	and 00fh		;85cb
	cp 008h		;85cd
	ret			;85cf
sale_un_trozo_de_llave:		; Tras la tercera vasija si la columna del maestro acaba en 0Ch o mas; si no, tras la sexta. Sale donde estaba la ultima
	ld a,(0e17ah)		;85d0   ; las vasijas rotas
	and 003h		;85d3   ; ¿tres rotas desde el ultimo trozo?
	cp 003h		;85d5
	ret nz			;85d7
	ld a,(0e17eh)		;85d8   ; 1, no hay trozo de llave a la vista
	and a			;85db
	ret z			;85dc
	ld a,(0e110h)		;85dd   ; la columna del maestro
	and 00fh		;85e0   ; como cae entre dos caracteres
	cp 00ch		;85e2
	jp p,pone_el_trozo		;85e4
	ld a,(0e17ah)		;85e7   ; las vasijas rotas
	cp 007h		;85ea
	jp p,pone_el_trozo		;85ec
	inc a			;85ef
	ld (0e17ah),a		;85f0   ; las vasijas rotas
	ret			;85f3
pone_el_trozo:
	ld a,(0e17fh)		;85f4   ; que trozo de llave toca: 20h, 21h o 22h; 23h, ya estan los tres
	cp 023h		;85f7   ; ¿ya estan los tres?
	ret p			;85f9
	call busca_la_ficha		;85fa   ; La de la cosa A
	ld (ix+000h),000h		;85fd   ; 1, escondido
	ld a,(0e17bh)		;8601   ; donde se rompio la ultima: linea y columna
	and 0f8h		;8604   ; en el centro de donde estaba la vasija
	ld (ix+001h),a		;8606   ; su linea
	ld a,(0e17ch)		;8609   ; donde se rompio la ultima: linea y columna
	and 0f8h		;860c
	nop			;860e   ; le da tiempo al chip de video
	nop			;860f
	ld (ix+002h),a		;8610   ; su columna
	ld (0e182h),a		;8613   ; 1, lleva el trozo encima
	xor a			;8616
	ld (0e17eh),a		;8617   ; 1, no hay trozo de llave a la vista
	ld (0e17ah),a		;861a   ; las vasijas rotas
	call nivel_elegido_de_1_a_3		;861d   ; tanto si juega uno como si juegan dos
	cp 003h		;8620
	ret nz			;8622
	ld hl,0e180h		;8623   ; hacia donde se escapa el trozo
	ld a,(0e110h)		;8626   ; la columna del maestro
	cp (ix+002h)		;8629   ; su columna
	jp m,pone_el_trozo_p1		;862c
	ld (hl),000h		;862f
	jr pone_el_trozo_p2		;8631
pone_el_trozo_p1:
	ld (hl),006h		;8633
pone_el_trozo_p2:
	inc hl			;8635
	ld (hl),002h		;8636
	ret			;8638
nivel_elegido_de_1_a_3:		; tanto si juega uno como si juegan dos
	ld a,(0e1ach)		;8639   ; el nivel elegido, de 1 a 3
	and 003h		;863c
	ret			;863e
salen_de_golpe:		; Cada cierto tiempo, todos los enemigos que falten a la vez
	ld bc,00307h		;863f
salen_de_golpe_p1:
	ld a,c			;8642
	call busca_la_ficha		;8643   ; La de la cosa A
	ld a,(ix+000h)		;8646   ; 1, escondido
	and a			;8649
	jr nz,salen_de_golpe_p2		;864a
	inc c			;864c
	inc c			;864d
	djnz salen_de_golpe_p1		;864e
	ret			;8650
salen_de_golpe_p2:
	ld hl,(0e185h)		;8651   ; lo que falta para que salgan mas enemigos de golpe
	dec hl			;8654
	ld a,l			;8655
	or h			;8656
	jr z,salen_de_golpe_p3		;8657
	ld (0e185h),hl		;8659   ; lo que falta para que salgan mas enemigos de golpe
	ret			;865c
salen_de_golpe_p3:
	ld hl,00200h		;865d   ; 512 cuadros hasta la siguiente
	ld (0e185h),hl		;8660   ; lo que falta para que salgan mas enemigos de golpe
	ld ix,0e096h		;8663   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld a,(ix+000h)		;8667   ; 1, escondido
	and a			;866a
	jr z,salen_de_golpe_p4		;866b
	ld hl,0e132h		;866d   ; 1, el primer enemigo esta saliendo
	ld (hl),001h		;8670   ; 1, el primer enemigo esta saliendo
salen_de_golpe_p4:
	ld a,009h		;8672   ; el segundo enemigo
	call busca_la_ficha		;8674   ; La de la cosa A
	ld a,(ix+000h)		;8677   ; 1, escondido
	and a			;867a
	jr z,salen_de_golpe_p5		;867b
	ld hl,0e14dh		;867d   ; 1, el segundo enemigo esta saliendo
	ld (hl),001h		;8680   ; 1, el segundo enemigo esta saliendo
salen_de_golpe_p5:
	ld hl,01800h		;8682   ; fila 0, columna 0
	ld de,(0e198h)		;8685   ; donde va la llave: direccion en la pantalla, linea y columna
	add hl,de			;8689
	call lee_un_caracter		;868a   ; el que hay en HL, en la pantalla
	cp 089h		;868d
	ret nz			;868f
	ld a,00bh		;8690   ; el tercer enemigo
	call busca_la_ficha		;8692   ; La de la cosa A
	ld a,(ix+000h)		;8695   ; 1, escondido
	and a			;8698
	ret z			;8699
	ld hl,0e19eh		;869a   ; 1, el tercer enemigo esta saliendo
	ld (hl),001h		;869d   ; 1, el tercer enemigo esta saliendo
	ret			;869f
cambia_de_sala:		; Hay tres dibujos, y se van turnando
	ld a,(0e18dh)		;86a0   ; 0, ha llegado al final de las salas
	and a			;86a3
	ret z			;86a4
	ld hl,0e18ah		;86a5   ; los pasos de sala que faltan para gastar una raya
	dec (hl)			;86a8   ; los pasos de sala que faltan para gastar una raya
	xor a			;86a9
	ld (0e100h),a		;86aa   ; 1, el maestro anda de alto
	ld a,(0e0f4h)		;86ad   ; que sala se ve, de 1 a 4
	cp 001h		;86b0   ; ¿la primera?
	jr nz,cambia_de_sala_p1		;86b2
	call pinta_la_sala_1		;86b4   ; la primera
	jr cambia_de_sala_p3		;86b7
cambia_de_sala_p1:
	cp 002h		;86b9
	jr nz,cambia_de_sala_p2		;86bb
	call pinta_la_sala_2		;86bd   ; la segunda
	jr cambia_de_sala_p3		;86c0
cambia_de_sala_p2:
	call pinta_la_sala_3		;86c2   ; la tercera
	ld a,001h		;86c5
	jr cambia_de_sala_p4		;86c7
cambia_de_sala_p3:
	ld a,(0e0f4h)		;86c9   ; que sala se ve, de 1 a 4
	inc a			;86cc
cambia_de_sala_p4:
	ld (0e0f4h),a		;86cd   ; que sala se ve, de 1 a 4
	ret			;86d0
mira_el_boton_del_puno:		; el boton de la palanca o el espacio
	ld a,081h		;86d1
	call lee_un_mando		;86d3   ; A, cual; con el bit 7, su boton
	and a			;86d6
	jr z,mira_el_boton_del_puno_p1		;86d7
	ld a,(0e116h)		;86d9   ; 1, el boton del puno sigue apretado
	and a			;86dc
	jr nz,mira_el_boton_del_puno_p2		;86dd
	ld a,001h		;86df
	ld (0e116h),a		;86e1   ; 1, el boton del puno sigue apretado
	jr pega		;86e4
mira_el_boton_del_puno_p1:
	xor a			;86e6
	ld (0e116h),a		;86e7   ; 1, el boton del puno sigue apretado
mira_el_boton_del_puno_p2:
	ld c,008h		;86ea
	call lee_una_fila_del_teclado		;86ec   ; la fila C
	bit 0,a		;86ef
	jr z,mira_el_boton_del_puno_p3		;86f1
	xor a			;86f3
	ld (0e11ah),a		;86f4   ; 1, el espacio sigue apretado
	ret			;86f7
mira_el_boton_del_puno_p3:
	ld a,(0e11ah)		;86f8   ; 1, el espacio sigue apretado
	and a			;86fb
	ret nz			;86fc
	ld a,001h		;86fd
	ld (0e11ah),a		;86ff   ; 1, el espacio sigue apretado
pega:
	ld a,(0e103h)		;8702   ; 1, se puede pegar
	and a			;8705
	ret z			;8706
	ld a,(0e112h)		;8707   ; hacia donde mira el maestro: 0, a la derecha; 1, a la izquierda
	and a			;870a
	jr nz,pega_p1		;870b
	call puno		;870d   ; hacia la derecha
	ret			;8710
pega_p1:
	call puno_hacia_la_izquierda		;8711
	ret			;8714
vuelve_a_su_postura:		; la de antes de pegar
	ld a,001h		;8715   ; el maestro
	call busca_la_ficha		;8717   ; La de la cosa A
	ld iy,0e11ch		;871a   ; lo que falta para recoger el golpe
	ld b,004h		;871e
	inc iy		;8720
	inc hl			;8722
vuelve_a_su_postura_p1:
	push bc			;8723
	call guarda_la_postura_p4		;8724
	inc hl			;8727
	inc hl			;8728
	pop bc			;8729
	djnz vuelve_a_su_postura_p1		;872a
	ld a,(ix+009h)		;872c   ; el sprite 2: su columna
	ld (ix+002h),a		;872f   ; su columna
	ld a,001h		;8732
	ld (0e103h),a		;8734   ; 1, se puede pegar
	ret			;8737
guarda_la_postura:		; del maestro, y pone la de pegar
	ld hl,0e11ch		;8738   ; lo que falta para recoger el golpe
	ld (hl),00ch		;873b   ; doce cuadros con el brazo fuera
	ld (0e0f5h),ix		;873d   ; para pasar una direccion de un registro a otro
	ld iy,(0e0f5h)		;8741   ; para pasar una direccion de un registro a otro
	ld a,(0e110h)		;8745   ; la columna del maestro
	ld (ix+002h),a		;8748   ; su columna
	ld b,004h		;874b
	inc iy		;874d
	inc hl			;874f
guarda_la_postura_p1:
	push bc			;8750
	call guarda_la_postura_p4		;8751
	inc iy		;8754
	inc iy		;8756
	pop bc			;8758
	djnz guarda_la_postura_p1		;8759
	call que_fase_es		;875b   ; Cero, la de las vasijas
	jr nz,guarda_la_postura_p2		;875e
	ld (ix+012h),004h		;8760   ; el sprite 3: su color
	jr guarda_la_postura_p3		;8764
guarda_la_postura_p2:
	ld (ix+012h),001h		;8766   ; el sprite 3: su color
guarda_la_postura_p3:
	xor a			;876a
	ld (0e103h),a		;876b   ; 1, se puede pegar
	ld hl,(0e0f5h)		;876e   ; para pasar una direccion de un registro a otro
	call dibujos_del_golpe		;8771
	ret			;8774
guarda_la_postura_p4:
	ld b,005h		;8775
guarda_la_postura_p5:
	ld a,(iy+000h)		;8777   ; cinco de los siete datos
	ld (hl),a			;877a
	inc hl			;877b
	inc iy		;877c
	djnz guarda_la_postura_p5		;877e
	ret			;8780

; ----------------------------------------------------------------------
; ===== ANDAR =====
; ----------------------------------------------------------------------
a_la_derecha:
	ld a,001h		;8781   ; el maestro
	call busca_la_ficha		;8783   ; La de la cosa A
	ld c,001h		;8786
	ld d,000h		;8788
	call prueba_a_la_derecha		;878a   ; a ver si cabe
	ld a,c			;878d
	and a			;878e
	jr nz,a_la_derecha_p1		;878f
	ld c,001h		;8791
	ld a,001h		;8793
	ld (0e155h),a		;8795   ; 1, prueba por el otro lado
	call prueba_a_la_derecha		;8798   ; a ver si cabe
	ld a,c			;879b
	and a			;879c
	ret z			;879d
a_la_derecha_p1:
	ld a,001h		;879e
	ld (0e113h),a		;87a0   ; 1, lo que se mueve es de lado
	ld (0e0feh),a		;87a3   ; 1, el maestro anda de lado
	ld hl,0b15ch		;87a6
cambia_de_postura:
	call quita_la_cinta		;87a9
	ld a,(ix+005h)		;87ac   ; el paso de la zancada
cambia_de_postura_p1:
	cp c			;87af
	jr z,cambia_de_postura_p2		;87b0
	ld de,00004h		;87b2
	add hl,de			;87b5   ; cuatro dibujos por postura
	inc c			;87b6
	jr cambia_de_postura_p1		;87b7
cambia_de_postura_p2:
	cp 004h		;87b9
	jr nz,cambia_de_postura_p3		;87bb
	ld (ix+005h),001h		;87bd   ; el paso de la zancada
	jr cambia_de_postura_p4		;87c1
cambia_de_postura_p3:
	inc (ix+005h)		;87c3   ; el paso de la zancada
cambia_de_postura_p4:
	ld a,(0e113h)		;87c6   ; 1, lo que se mueve es de lado
	and a			;87c9
	jr z,cambia_de_postura_p6		;87ca
	ld b,004h		;87cc
	ld a,(0e110h)		;87ce   ; la columna del maestro
	ld c,a			;87d1
cambia_de_postura_p5:
	ld (ix+002h),c		;87d2   ; su columna
	ld a,(hl)			;87d5
	ld (ix+003h),a		;87d6   ; su dibujo
	inc hl			;87d9
	ld de,00007h		;87da
	add ix,de		;87dd   ; la siguiente
	djnz cambia_de_postura_p5		;87df
	ld hl,0bfc0h		;87e1
	ld de,0e270h		;87e4   ; la voz A
	jr suena_el_paso		;87e7
cambia_de_postura_p6:
	ld b,002h		;87e9
	ld a,(0e111h)		;87eb   ; la linea del maestro
	ld c,a			;87ee
	call suena_el_paso_p1		;87ef
	ld b,002h		;87f2
	ld a,(0e111h)		;87f4   ; la linea del maestro
	add a,010h		;87f7   ; 16 puntos mas abajo
	ld c,a			;87f9
	call suena_el_paso_p1		;87fa
	ld hl,0bfc9h		;87fd
	ld de,0e270h		;8800   ; la voz A
suena_el_paso:
	call pone_un_sonido		;8803   ; Si no suena otro mas importante
	ret			;8806
suena_el_paso_p1:
	ld (ix+001h),c		;8807   ; su linea
	ld a,(hl)			;880a
	ld (ix+003h),a		;880b   ; su dibujo
	inc hl			;880e
	ld de,00007h		;880f
	add ix,de		;8812   ; la siguiente
	djnz suena_el_paso_p1		;8814
	ret			;8816
prueba_a_la_derecha:		; a ver si cabe
	ld a,(ix+005h)		;8817   ; el paso de la zancada
	cp 002h		;881a
	jr z,prueba_a_la_derecha_p1		;881c
	cp 004h		;881e
	jr z,prueba_a_la_derecha_p1		;8820
	ld a,(0e110h)		;8822   ; la columna del maestro
	add a,004h		;8825   ; 4 puntos mas a la derecha
	jr prueba_a_la_derecha_p2		;8827
prueba_a_la_derecha_p1:
	ld a,(0e110h)		;8829   ; la columna del maestro
	add a,006h		;882c
prueba_a_la_derecha_p2:
	ld (ix+002h),a		;882e   ; su columna
	call que_fase_es		;8831   ; Cero, la de las vasijas
	jr nz,prueba_a_la_derecha_p4		;8834
	ld a,(0e155h)		;8836   ; 1, prueba por el otro lado
	and a			;8839
	jr z,prueba_a_la_derecha_p4		;883a
	xor a			;883c
	ld (0e155h),a		;883d   ; 1, prueba por el otro lado
	ld a,(0e111h)		;8840   ; la linea del maestro
	and 00fh		;8843
	and a			;8845
	jr z,prueba_a_la_derecha_p3		;8846
	cp 008h		;8848
	jr z,prueba_a_la_derecha_p3		;884a
	ld c,000h		;884c
	jr prueba_a_la_derecha_p5		;884e
prueba_a_la_derecha_p3:
	ld a,(0e111h)		;8850   ; la linea del maestro
	add a,010h		;8853   ; 16 puntos mas abajo
	call caracter_en_la_linea_A		;8855   ; HL, la fila; A, la columna
	call mira_si_cabe		;8858   ; C, a cero si no
	jr prueba_a_la_derecha_p5		;885b
prueba_a_la_derecha_p4:
	call prueba_a_la_derecha_p7		;885d
prueba_a_la_derecha_p5:
	ld a,c			;8860
	and a			;8861
	jr nz,prueba_a_la_derecha_p6		;8862
	ld a,(0e110h)		;8864   ; la columna del maestro
	ld (ix+002h),a		;8867   ; su columna
	ret			;886a
prueba_a_la_derecha_p6:
	ld a,(ix+002h)		;886b   ; su columna
	ld (0e110h),a		;886e   ; la columna del maestro
	call pone_la_linea		;8871   ; A los cuatro sprites del maestro
	ret			;8874
prueba_a_la_derecha_p7:
	call que_hay_a_sus_pies		;8875   ; el caracter de debajo
mira_si_cabe:		; C, a cero si no
	push hl			;8878
	ld hl,0e112h		;8879   ; hacia donde mira el maestro: 0, a la derecha; 1, a la izquierda
	ld (hl),000h		;887c   ; hacia donde mira el maestro: 0, a la derecha; 1, a la izquierda
	ld (0e0f5h),hl		;887e   ; para pasar una direccion de un registro a otro
	pop hl			;8881
	call mira_dos_caracteres		;8882   ; el de la fila HL, columna A, y el de al lado
	ret			;8885
a_la_izquierda:
	xor a			;8886
	ld (0e152h),a		;8887   ; 1, al pegar se echa atras
	ld d,000h		;888a
	call a_la_izquierda_p2		;888c
	jr nz,a_la_izquierda_p1		;888f
	ld a,001h		;8891
	ld (0e155h),a		;8893   ; 1, prueba por el otro lado
	call a_la_izquierda_p2		;8896
	ret z			;8899
a_la_izquierda_p1:
	ld a,001h		;889a
	ld (0e113h),a		;889c   ; 1, lo que se mueve es de lado
	ld (0e0feh),a		;889f   ; 1, el maestro anda de lado
	ld hl,0b16ch		;88a2
	jp cambia_de_postura		;88a5
a_la_izquierda_p2:
	ld a,001h		;88a8   ; el maestro
	call busca_la_ficha		;88aa   ; La de la cosa A
	ld c,001h		;88ad
	call prueba_a_la_izquierda		;88af
	ld a,c			;88b2
	and a			;88b3
	ret			;88b4
prueba_a_la_izquierda:
	ld a,(0e110h)		;88b5   ; la columna del maestro
	ld b,003h		;88b8
prueba_a_la_izquierda_p1:
	cp 006h		;88ba   ; ¿pegado a la pared?
	jp z,no_cabe		;88bc
	sub 002h		;88bf
	djnz prueba_a_la_izquierda_p1		;88c1
	ld a,(ix+005h)		;88c3   ; el paso de la zancada
	cp 002h		;88c6
	jr z,prueba_a_la_izquierda_p2		;88c8
	cp 004h		;88ca
	jr z,prueba_a_la_izquierda_p2		;88cc
	ld a,(0e110h)		;88ce   ; la columna del maestro
	sub 004h		;88d1   ; 4 puntos mas a la izquierda
	jr prueba_a_la_izquierda_p3		;88d3
prueba_a_la_izquierda_p2:
	ld a,(0e110h)		;88d5   ; la columna del maestro
	sub 006h		;88d8   ; 6 puntos mas a la izquierda
prueba_a_la_izquierda_p3:
	ld (ix+002h),a		;88da   ; su columna
	call que_fase_es		;88dd   ; Cero, la de las vasijas
	jr nz,prueba_a_la_izquierda_p5		;88e0
	ld a,(0e155h)		;88e2   ; 1, prueba por el otro lado
	and a			;88e5
	jr z,prueba_a_la_izquierda_p5		;88e6
	xor a			;88e8
	ld (0e155h),a		;88e9   ; 1, prueba por el otro lado
	ld a,(0e111h)		;88ec   ; la linea del maestro
	and 00fh		;88ef
	jr z,prueba_a_la_izquierda_p4		;88f1
	cp 008h		;88f3
	jr z,prueba_a_la_izquierda_p4		;88f5
	ld c,000h		;88f7
	jr prueba_a_la_izquierda_p6		;88f9
prueba_a_la_izquierda_p4:
	ld a,(0e111h)		;88fb   ; la linea del maestro
	add a,010h		;88fe   ; 16 puntos mas abajo
	call caracter_en_la_linea_A		;8900   ; HL, la fila; A, la columna
	call mira_si_cabe_a_la_izquierda		;8903   ; C, a cero si no
	jr prueba_a_la_izquierda_p6		;8906
prueba_a_la_izquierda_p5:
	call caracter_en_la_linea_A_p3		;8908
prueba_a_la_izquierda_p6:
	ld a,c			;890b
	and a			;890c
	jr nz,prueba_a_la_izquierda_p8		;890d
prueba_a_la_izquierda_p7:
	ld a,(0e110h)		;890f   ; la columna del maestro
	ld (ix+002h),a		;8912   ; su columna
	ret			;8915
prueba_a_la_izquierda_p8:
	ld a,(0e152h)		;8916   ; 1, al pegar se echa atras
	and a			;8919
	jr nz,prueba_a_la_izquierda_p7		;891a
	ld a,(ix+002h)		;891c   ; su columna
	ld (0e110h),a		;891f   ; la columna del maestro
	call pone_la_linea		;8922   ; A los cuatro sprites del maestro
	ret			;8925
que_hay_a_sus_pies:		; el caracter de debajo
	ld a,(0e111h)		;8926   ; la linea del maestro
	add a,018h		;8929   ; 24 lineas mas abajo
caracter_en_la_linea_A:		; HL, la fila; A, la columna
	ld h,a			;892b
	srl a		;892c   ; entre ocho: de puntos a caracteres
	srl a		;892e
	srl a		;8930
	ld b,a			;8932
	ld a,(0e107h)		;8933   ; 1, esta pegando
	and a			;8936
	jr z,caracter_en_la_linea_A_p1		;8937
	inc b			;8939
caracter_en_la_linea_A_p1:
	ld hl,01800h		;893a   ; fila 0, columna 0
	ld de,00020h		;893d   ; una fila
caracter_en_la_linea_A_p2:
	add hl,de			;8940
	djnz caracter_en_la_linea_A_p2		;8941
	ld a,(ix+002h)		;8943   ; su columna
	srl a		;8946   ; entre 8
	srl a		;8948
	srl a		;894a
	ret			;894c
caracter_en_la_linea_A_p3:
	call que_hay_a_sus_pies		;894d   ; el caracter de debajo
mira_si_cabe_a_la_izquierda:		; C, a cero si no
	push hl			;8950
	ld hl,0e112h		;8951   ; hacia donde mira el maestro: 0, a la derecha; 1, a la izquierda
	ld (hl),001h		;8954   ; hacia donde mira el maestro: 0, a la derecha; 1, a la izquierda
	ld (0e0f5h),hl		;8956   ; para pasar una direccion de un registro a otro
	pop hl			;8959
	dec a			;895a
mira_dos_caracteres:		; el de la fila HL, columna A, y el de al lado
	ld d,000h		;895b
	ld e,a			;895d
	add hl,de			;895e
	call lee_un_caracter		;895f   ; el que hay en HL, en la pantalla
	call no_cabe_p3		;8962
	jr nz,mira_dos_caracteres_p1		;8965
	call lee_el_siguiente		;8967   ; sin volver a decir donde
mira_dos_caracteres_p1:
	push af			;896a
	ld a,(0e107h)		;896b   ; 1, esta pegando
	and a			;896e
	jr z,con_la_lista_entera		;896f
	ld hl,0b1aah		;8971
	pop af			;8974
	jr con_la_lista_entera_p1		;8975
con_la_lista_entera:
	ld hl,0b1c6h		;8977
	pop af			;897a
con_la_lista_entera_p1:
	cp (hl)			;897b   ; ¿es de los que no se pisan?
	jr z,con_la_lista_entera_p7		;897c
	inc hl			;897e
	push af			;897f
	ld a,0ffh		;8980   ; el fin de la lista
	cp (hl)			;8982
	jr nz,con_la_lista_entera_p2		;8983
	pop af			;8985
	jr con_la_lista_entera_p3		;8986
con_la_lista_entera_p2:
	pop af			;8988
	jr con_la_lista_entera_p1		;8989
con_la_lista_entera_p3:
	call lee_el_siguiente		;898b   ; sin volver a decir donde
	push af			;898e
	ld a,(0e107h)		;898f   ; 1, esta pegando
	and a			;8992
	jr z,con_la_lista_entera_p4		;8993
	ld hl,0b1aah		;8995
	pop af			;8998
	jr con_la_lista_entera_p5		;8999
con_la_lista_entera_p4:
	ld hl,0b1c6h		;899b
	pop af			;899e
con_la_lista_entera_p5:
	cp (hl)			;899f
	jr z,no_cabe_p1		;89a0
	inc hl			;89a2   ; el siguiente de la lista
	push af			;89a3
	ld a,0ffh		;89a4
	cp (hl)			;89a6
	jr nz,con_la_lista_entera_p6		;89a7
	pop af			;89a9
	ret			;89aa
con_la_lista_entera_p6:
	pop af			;89ab
	jr con_la_lista_entera_p5		;89ac
con_la_lista_entera_p7:
	call no_cabe_p3		;89ae
	jr nz,con_la_lista_entera_p3		;89b1
no_cabe:
	ld c,000h		;89b3
	ret			;89b5
no_cabe_p1:
	call no_cabe_p3		;89b6
	jr nz,no_cabe_p2		;89b9
	ld a,(ix+002h)		;89bb   ; su columna
	and 00fh		;89be   ; segun como caiga, el segundo caracter no estorba
	ret z			;89c0
	cp 008h		;89c1
	ret z			;89c3
	cp 002h		;89c4
	ret z			;89c6
	cp 00ah		;89c7
	ret z			;89c9
	jr no_cabe		;89ca
no_cabe_p2:
	ld a,(ix+002h)		;89cc   ; su columna
	and 00fh		;89cf
	cp 006h		;89d1
	ret z			;89d3
	cp 00eh		;89d4
	ret z			;89d6
	jr no_cabe		;89d7
no_cabe_p3:
	ld hl,(0e0f5h)		;89d9   ; para pasar una direccion de un registro a otro
	ld a,(hl)			;89dc
	and a			;89dd
	ret			;89de
hacia_arriba:
	ld a,001h		;89df   ; el maestro
	call busca_la_ficha		;89e1   ; La de la cosa A
	ld c,001h		;89e4
	call prueba_hacia_arriba		;89e6   ; En las salas, no pasa de la linea 74h: a partir de ahi es la sala la que se mueve
	ld a,c			;89e9
	and a			;89ea
	ret z			;89eb
	call pone_la_columna		;89ec   ; a los cuatro sprites del maestro
	ld hl,0b17ch		;89ef
	xor a			;89f2
	ld (0e113h),a		;89f3   ; 1, lo que se mueve es de lado
	jp cambia_de_postura		;89f6
prueba_hacia_arriba:		; En las salas, no pasa de la linea 74h: a partir de ahi es la sala la que se mueve
	ld a,(ix+005h)		;89f9   ; el paso de la zancada
	cp 001h		;89fc
	jr z,prueba_hacia_arriba_p1		;89fe
	cp 003h		;8a00
	jr nz,prueba_hacia_arriba_p2		;8a02
prueba_hacia_arriba_p1:
	ld a,(0e111h)		;8a04   ; la linea del maestro
	jr prueba_hacia_arriba_p3		;8a07
prueba_hacia_arriba_p2:
	ld a,(0e111h)		;8a09   ; la linea del maestro
	sub 004h		;8a0c   ; 4 puntos mas arriba
prueba_hacia_arriba_p3:
	push af			;8a0e
	call que_fase_es		;8a0f   ; Cero, la de las vasijas
	jr nz,prueba_hacia_arriba_p4		;8a12
	pop af			;8a14
	and a			;8a15
	jp z,no_puede_subir		;8a16
	jr sube		;8a19
prueba_hacia_arriba_p4:
	pop af			;8a1b
	cp 074h		;8a1c   ; la linea de la puerta
	jr nz,sube		;8a1e
	ld a,(0e18dh)		;8a20   ; 0, ha llegado al final de las salas
	and a			;8a23
	jp z,no_puede_subir		;8a24
	ld a,(0e110h)		;8a27   ; la columna del maestro
	srl a		;8a2a   ; entre 2
	push af			;8a2c
	ld a,(0e0f4h)		;8a2d   ; que sala se ve, de 1 a 4
	cp 004h		;8a30   ; ¿la cuarta?
	jr nz,prueba_hacia_arriba_p5		;8a32
	pop af			;8a34
	cp 015h		;8a35
	jp m,no_puede_subir		;8a37
	jr prueba_hacia_arriba_p6		;8a3a
prueba_hacia_arriba_p5:
	pop af			;8a3c
	cp 023h		;8a3d   ; solo por el hueco entre las columnas
	jp m,no_puede_subir		;8a3f
prueba_hacia_arriba_p6:
	push af			;8a42
	ld a,(0e0f4h)		;8a43   ; que sala se ve, de 1 a 4
	cp 002h		;8a46   ; ¿la segunda?
	jr nz,prueba_hacia_arriba_p7		;8a48
	pop af			;8a4a
	cp 070h		;8a4b
	jp p,no_puede_subir		;8a4d
	jr prueba_hacia_arriba_p8		;8a50
prueba_hacia_arriba_p7:
	pop af			;8a52
	cp 064h		;8a53
	jp p,no_puede_subir		;8a55
prueba_hacia_arriba_p8:
	push ix		;8a58
	push bc			;8a5a
	push de			;8a5b
	ld hl,0bfd2h		;8a5c
	ld de,0e270h		;8a5f   ; la voz A
	call pone_un_sonido		;8a62   ; Si no suena otro mas importante
	ld a,(0e114h)		;8a65   ; los pasos que faltan para cambiar de sala
	dec a			;8a68   ; un paso menos para cambiar de sala
	ld (0e114h),a		;8a69   ; los pasos que faltan para cambiar de sala
	jr nz,prueba_hacia_arriba_p11		;8a6c
	call cambia_de_sala		;8a6e   ; Hay tres dibujos, y se van turnando
	ld d,008h		;8a71
	ld bc,00201h		;8a73
	ld a,(0e261h)		;8a76   ; cada cuanto se mira la palanca
prueba_hacia_arriba_p9:
	cp d			;8a79   ; segun lo deprisa que vaya la partida, mas pasos o menos
	jr z,prueba_hacia_arriba_p10		;8a7a
	inc c			;8a7c
	inc c			;8a7d
	dec d			;8a7e
	dec d			;8a7f
	djnz prueba_hacia_arriba_p9		;8a80
prueba_hacia_arriba_p10:
	ld a,c			;8a82
	ld (0e114h),a		;8a83   ; los pasos que faltan para cambiar de sala
prueba_hacia_arriba_p11:
	pop de			;8a86
	pop bc			;8a87
	pop ix		;8a88
	ret			;8a8a
sube:
	ld (ix+001h),a		;8a8b   ; su linea
	ld (0e111h),a		;8a8e   ; la linea del maestro
	ld c,001h		;8a91
	ld (0e173h),a		;8a93   ; 1, va hacia arriba o hacia un lado libre
	call mira_lo_que_pisa		;8a96   ; los dos caracteres
	ld a,c			;8a99
	and a			;8a9a
	ret nz			;8a9b
	ld a,001h		;8a9c
	ld (0e100h),a		;8a9e   ; 1, el maestro anda de alto
	ld a,(0e111h)		;8aa1   ; la linea del maestro
	add a,004h		;8aa4   ; 4 puntos mas abajo
	ld (0e111h),a		;8aa6   ; la linea del maestro
	ld (ix+001h),a		;8aa9   ; su linea
	ret			;8aac
no_puede_subir:
	ld c,000h		;8aad
	ret			;8aaf
mira_lo_que_pisa:		; los dos caracteres
	call que_hay_a_sus_pies		;8ab0   ; el caracter de debajo
mira_lo_que_pisa_p1:
	ld e,a			;8ab3
	add hl,de			;8ab4
	ld a,(ix+002h)		;8ab5   ; su columna
	and 007h		;8ab8
	cp 006h		;8aba
	jr z,mira_lo_que_pisa_p2		;8abc
	cp 00eh		;8abe
	jr nz,mira_lo_que_pisa_p3		;8ac0
mira_lo_que_pisa_p2:
	inc hl			;8ac2
mira_lo_que_pisa_p3:
	call lee_un_caracter		;8ac3   ; el que hay en HL, en la pantalla
	ld hl,0b1aah		;8ac6
mira_lo_que_pisa_p4:
	cp (hl)			;8ac9
	jr z,mira_lo_que_pisa_p8		;8aca
	inc hl			;8acc   ; el siguiente de la lista
	push af			;8acd
	ld a,0ffh		;8ace
	cp (hl)			;8ad0
	jr z,mira_lo_que_pisa_p5		;8ad1
	pop af			;8ad3
	jr mira_lo_que_pisa_p4		;8ad4
mira_lo_que_pisa_p5:
	pop af			;8ad6
	call lee_el_siguiente		;8ad7   ; sin volver a decir donde
	ld hl,0b1aah		;8ada
mira_lo_que_pisa_p6:
	cp (hl)			;8add
	jr z,mira_lo_que_pisa_p8		;8ade
	inc hl			;8ae0   ; lo mismo, con el caracter de al lado
	push af			;8ae1
	ld a,0ffh		;8ae2
	cp (hl)			;8ae4
	jr z,mira_lo_que_pisa_p7		;8ae5
	pop af			;8ae7
	jr mira_lo_que_pisa_p6		;8ae8
mira_lo_que_pisa_p7:
	pop af			;8aea
	ret			;8aeb
mira_lo_que_pisa_p8:
	ld a,(0e173h)		;8aec   ; 1, va hacia arriba o hacia un lado libre
	and a			;8aef
	jr nz,mira_lo_que_pisa_p9		;8af0
	ld a,(ix+001h)		;8af2   ; su linea
	and 00fh		;8af5
	ret z			;8af7
	cp 008h		;8af8
	ret z			;8afa
	jr mira_lo_que_pisa_p10		;8afb
mira_lo_que_pisa_p9:
	ld de,00103h		;8afd
	ld a,(ix+005h)		;8b00   ; el paso de la zancada
	cp d			;8b03
	ret z			;8b04
	cp e			;8b05
	ret z			;8b06
mira_lo_que_pisa_p10:
	ld c,000h		;8b07
	ret			;8b09
hacia_abajo:
	ld a,001h		;8b0a   ; el maestro
	call busca_la_ficha		;8b0c   ; La de la cosa A
	ld c,001h		;8b0f
	call prueba_hacia_abajo		;8b11
	ld a,c			;8b14
	and a			;8b15
	ret z			;8b16
	ld hl,0b18ch		;8b17
	xor a			;8b1a
	ld (0e113h),a		;8b1b   ; 1, lo que se mueve es de lado
	ld a,001h		;8b1e
	ld (0e100h),a		;8b20   ; 1, el maestro anda de alto
	jp cambia_de_postura		;8b23
prueba_hacia_abajo:
	ld a,(ix+005h)		;8b26   ; el paso de la zancada
	cp 002h		;8b29
	jr z,prueba_hacia_abajo_p1		;8b2b
	cp 004h		;8b2d
	jr nz,prueba_hacia_abajo_p2		;8b2f
prueba_hacia_abajo_p1:
	ld a,(0e111h)		;8b31   ; la linea del maestro
	ld (0e172h),a		;8b34   ; la linea de antes
	jr prueba_hacia_abajo_p3		;8b37
prueba_hacia_abajo_p2:
	xor a			;8b39
	ld (0e172h),a		;8b3a   ; la linea de antes
	ld a,(0e111h)		;8b3d   ; la linea del maestro
	add a,004h		;8b40   ; 4 puntos mas abajo
prueba_hacia_abajo_p3:
	cp 0a0h		;8b42   ; el borde de la pantalla
	jr nz,prueba_hacia_abajo_p4		;8b44
	ld c,000h		;8b46
	ret			;8b48
prueba_hacia_abajo_p4:
	ld (0e111h),a		;8b49   ; la linea del maestro
	ld (ix+001h),a		;8b4c   ; su linea
	call que_fase_es		;8b4f   ; Cero, la de las vasijas
	ret nz			;8b52
	xor a			;8b53
	ld (0e173h),a		;8b54   ; 1, va hacia arriba o hacia un lado libre
	call mira_lo_que_pisa		;8b57   ; los dos caracteres
	ld a,c			;8b5a
	and a			;8b5b
	ret nz			;8b5c
	ld a,(0e172h)		;8b5d   ; la linea de antes
	and a			;8b60
	ret nz			;8b61
	ld a,(0e111h)		;8b62   ; la linea del maestro
	sub 004h		;8b65   ; 4 puntos mas arriba
	ld (0e111h),a		;8b67   ; la linea del maestro
	ld (ix+001h),a		;8b6a   ; su linea
	ret			;8b6d
quita_la_cinta:
	ld a,001h		;8b6e
	cp (ix+012h)		;8b70   ; el sprite 3: su color
	ret nz			;8b73
	ld (ix+012h),009h		;8b74   ; el sprite 3: su color
	ret			;8b78
dibujos_del_golpe:
	ld a,0d4h		;8b79
	ld b,004h		;8b7b
	ld de,00003h		;8b7d
	add hl,de			;8b80
dibujos_del_golpe_p1:
	ld (hl),a			;8b81
	ld de,00007h		;8b82
	add hl,de			;8b85
	add a,004h		;8b86   ; el siguiente sprite, cuatro mas
	djnz dibujos_del_golpe_p1		;8b88
	ret			;8b8a
pone_la_linea:		; A los cuatro sprites del maestro
	ld a,(0e111h)		;8b8b   ; la linea del maestro
	ld (ix+001h),a		;8b8e   ; su linea
	ld (ix+008h),a		;8b91   ; el sprite 2: su linea
	add a,010h		;8b94
	ld (ix+00fh),a		;8b96   ; el sprite 3: su linea
	ld (ix+016h),a		;8b99   ; el sprite 4: su linea
	ret			;8b9c
pone_la_columna:		; a los cuatro sprites del maestro
	ld a,(0e110h)		;8b9d   ; la columna del maestro
	ld (ix+002h),a		;8ba0   ; su columna
	ld (ix+009h),a		;8ba3   ; el sprite 2: su columna
	ld (ix+010h),a		;8ba6   ; el sprite 3: su columna
	ld (ix+017h),a		;8ba9   ; el sprite 4: su columna
	ret			;8bac

; ----------------------------------------------------------------------
; ===== LOS ENEMIGOS =====
; ----------------------------------------------------------------------
mueve_a_los_tres:		; enemigos
	ld a,007h		;8bad   ; el primer enemigo
	ld (0e137h),a		;8baf   ; a que enemigo le toca
	call busca_la_ficha		;8bb2   ; La de la cosa A
	ld a,(ix+000h)		;8bb5   ; 1, escondido
	and a			;8bb8
	jr z,mueve_al_primero		;8bb9
	ld a,(0e132h)		;8bbb   ; 1, el primer enemigo esta saliendo
	and a			;8bbe
	jr z,mira_al_segundo		;8bbf
	call que_fase_es		;8bc1   ; Cero, la de las vasijas
	jr z,mueve_a_los_tres_p1		;8bc4
	call sale_del_fondo		;8bc6   ; ya ha llegado: coge el sitio del que venia
	jr mueve_al_primero		;8bc9
mueve_a_los_tres_p1:
	call sale_por_debajo		;8bcb   ; De una esquina o de la otra, segun donde este el maestro
mueve_al_primero:
	ld c,018h		;8bce
	ld hl,0e133h		;8bd0   ; hacia donde va el primero: 1, arriba; 2, abajo; 3, a la izquierda; 4, a la derecha
	ld iy,0e13ch		;8bd3   ; como rodea el primero un obstaculo
	call va_hacia_el_maestro		;8bd7   ; Por el lado que tenga mas lejos... y si no, rodea
mira_al_segundo:
	ld a,009h		;8bda   ; el segundo enemigo
	ld (0e137h),a		;8bdc   ; a que enemigo le toca
	call busca_la_ficha		;8bdf   ; La de la cosa A
	ld a,(ix+000h)		;8be2   ; 1, escondido
	and a			;8be5
	jr z,mueve_al_segundo		;8be6
	ld a,(0e14dh)		;8be8   ; 1, el segundo enemigo esta saliendo
	and a			;8beb
	jr z,mira_al_tercero		;8bec   ; Solo en la fase de las vasijas
	call que_fase_es		;8bee   ; Cero, la de las vasijas
	jr z,mira_al_segundo_p1		;8bf1
	ld a,040h		;8bf3
	ld (0e104h),a		;8bf5   ; lo que falta para que el segundo tire una estrella
	call sale_del_fondo		;8bf8   ; ya ha llegado: coge el sitio del que venia
	jr mira_al_segundo_p2		;8bfb
mira_al_segundo_p1:
	call sale_por_debajo		;8bfd   ; De una esquina o de la otra, segun donde este el maestro
mira_al_segundo_p2:
	call se_para_a_tirar_la_estrella_p1		;8c00
	jr mira_al_tercero		;8c03   ; Solo en la fase de las vasijas
mueve_al_segundo:
	call que_fase_es		;8c05   ; Cero, la de las vasijas
	jr nz,mueve_al_segundo_p1		;8c08
	call se_para_a_tirar_la_estrella_p1		;8c0a
	jr mira_al_tercero		;8c0d   ; Solo en la fase de las vasijas
mueve_al_segundo_p1:
	call nivel_elegido_de_1_a_3		;8c0f   ; tanto si juega uno como si juegan dos
	cp 003h		;8c12
	jr nz,mueve_al_segundo_p2		;8c14
	ld hl,0e104h		;8c16   ; lo que falta para que el segundo tire una estrella
	dec (hl)			;8c19   ; lo que falta para que el segundo tire una estrella
	jr z,mira_al_tercero		;8c1a   ; Solo en la fase de las vasijas
	call se_para_a_tirar_la_estrella		;8c1c
	jr mira_al_tercero		;8c1f   ; Solo en la fase de las vasijas
mueve_al_segundo_p2:
	call se_para_a_tirar_la_estrella_p1		;8c21
mira_al_tercero:		; Solo en la fase de las vasijas
	call que_fase_es		;8c24   ; Cero, la de las vasijas
	ret nz			;8c27
	ld a,00bh		;8c28   ; el tercer enemigo
	ld (0e137h),a		;8c2a   ; a que enemigo le toca
	call busca_la_ficha		;8c2d   ; La de la cosa A
	ld a,(ix+000h)		;8c30   ; 1, escondido
	and a			;8c33
	jr z,mueve_al_tercero		;8c34
	ld a,(0e19eh)		;8c36   ; 1, el tercer enemigo esta saliendo
	and a			;8c39
	ret z			;8c3a
	call sale_por_debajo		;8c3b   ; De una esquina o de la otra, segun donde este el maestro
mueve_al_tercero:
	ld c,028h		;8c3e
	ld hl,0e135h		;8c40   ; hacia donde va el tercero
	ld iy,0e144h		;8c43   ; como rodea el tercero un obstaculo
	call va_hacia_el_maestro		;8c47   ; Por el lado que tenga mas lejos... y si no, rodea
	ret			;8c4a
se_para_a_tirar_la_estrella:
	ld a,(hl)			;8c4b
	cp 018h		;8c4c
	jr nz,se_para_a_tirar_la_estrella_p1		;8c4e
	ld (ix+004h),00ch		;8c50   ; se pone verde oscuro para avisar
	ld (ix+00bh),00ch		;8c54   ; el sprite 2: su color
se_para_a_tirar_la_estrella_p1:
	call que_fase_es		;8c58   ; Cero, la de las vasijas
	jr nz,se_para_a_tirar_la_estrella_p2		;8c5b
	ld c,018h		;8c5d
	jr se_para_a_tirar_la_estrella_p3		;8c5f
se_para_a_tirar_la_estrella_p2:
	ld c,028h		;8c61
se_para_a_tirar_la_estrella_p3:
	ld hl,0e134h		;8c63   ; hacia donde va el segundo
	ld iy,0e140h		;8c66   ; como rodea el segundo un obstaculo
	call va_hacia_el_maestro		;8c6a   ; Por el lado que tenga mas lejos... y si no, rodea
	ret			;8c6d
sale_del_fondo:		; ya ha llegado: coge el sitio del que venia
	push ix		;8c6e
	ld a,005h		;8c70   ; el que llega
	call esconde_dos_fichas		;8c72   ; la cosa A y la siguiente
	ld (0e0f5h),ix		;8c75   ; para pasar una direccion de un registro a otro
	ld iy,(0e0f5h)		;8c79   ; para pasar una direccion de un registro a otro
	pop ix		;8c7d
	ld (ix+000h),000h		;8c7f   ; 1, escondido
	ld (ix+007h),000h		;8c83   ; el sprite 2: 1, escondido
	ld a,(iy+001h)		;8c87
	ld (ix+001h),a		;8c8a   ; su linea
	ld a,(iy+002h)		;8c8d
	ld (ix+002h),a		;8c90   ; su columna
	ld a,(iy+008h)		;8c93
	ld (ix+008h),a		;8c96   ; el sprite 2: su linea
	ld a,(iy+009h)		;8c99
	ld (ix+009h),a		;8c9c   ; el sprite 2: su columna
	xor a			;8c9f
	ld (0e132h),a		;8ca0   ; 1, el primer enemigo esta saliendo
	ld (0e14dh),a		;8ca3   ; 1, el segundo enemigo esta saliendo
	ret			;8ca6
sale_por_debajo:		; De una esquina o de la otra, segun donde este el maestro
	ld (ix+000h),000h		;8ca7   ; 1, escondido
	ld (ix+007h),000h		;8cab   ; el sprite 2: 1, escondido
	ld a,(0e111h)		;8caf   ; la linea del maestro
	srl a		;8cb2   ; entre 2
	cp 024h		;8cb4
	jp m,sale_por_debajo_p1		;8cb6
	ld d,008h		;8cb9
	jr sale_por_debajo_p2		;8cbb
sale_por_debajo_p1:
	ld d,09ch		;8cbd
sale_por_debajo_p2:
	ld e,070h		;8cbf
	ld a,(0e137h)		;8cc1   ; a que enemigo le toca
	cp 007h		;8cc4   ; ¿el primero?
	jr z,sale_por_debajo_p4		;8cc6
	cp 009h		;8cc8   ; ¿el segundo?
	jr nz,sale_por_debajo_p3		;8cca
	ld a,e			;8ccc
	add a,010h		;8ccd
	ld e,a			;8ccf
	jr sale_por_debajo_p4		;8cd0
sale_por_debajo_p3:
	ld a,e			;8cd2
	add a,020h		;8cd3
	ld e,a			;8cd5
sale_por_debajo_p4:
	ld (ix+001h),d		;8cd6   ; su linea
	ld a,d			;8cd9
	add a,010h		;8cda
	ld (ix+008h),a		;8cdc   ; el sprite 2: su linea
	ld (ix+002h),e		;8cdf   ; su columna
	ld (ix+009h),e		;8ce2   ; el sprite 2: su columna
	ret			;8ce5
va_hacia_el_maestro:		; Por el lado que tenga mas lejos... y si no, rodea
	ld a,c			;8ce6
	cp (iy+000h)		;8ce7   ; ¿ya lleva bastante con ese rumbo?
	jr z,va_hacia_el_maestro_p1		;8cea
	ld a,(ix+006h)		;8cec   ; lo que falta para pensar otra vez
	and a			;8cef
	jr nz,sigue_ese_rumbo		;8cf0
	ld a,(iy+003h)		;8cf2   ; como lo rodea: lo que le faltaba
	and a			;8cf5
	jr z,va_hacia_el_maestro_p1		;8cf6
	call busca_por_donde_rodear		;8cf8
	jr sigue_ese_rumbo		;8cfb
va_hacia_el_maestro_p1:
	ld a,(0e187h)		;8cfd   ; hacia donde va el enemigo que se mira
	cp 003h		;8d00   ; si iba de lado, ahora de alto
	jp m,va_hacia_el_maestro_p3		;8d02
	call esta_mas_arriba_o_mas_abajo		;8d05   ; el maestro que el enemigo
	jp m,va_hacia_el_maestro_p2		;8d08
	call cuantos_pasos		;8d0b   ; la mitad de lo que le falta
	ld a,002h		;8d0e
	jr apunta_el_rumbo		;8d10
va_hacia_el_maestro_p2:
	ld d,a			;8d12
	ld a,(ix+001h)		;8d13   ; su linea
	srl a		;8d16   ; entre 2
	call cuantos_pasos		;8d18   ; la mitad de lo que le falta
	ld a,001h		;8d1b
	jr apunta_el_rumbo		;8d1d
va_hacia_el_maestro_p3:
	call esta_a_la_izquierda_o_a_la_derecha		;8d1f   ; el maestro que el enemigo
	jp m,va_hacia_el_maestro_p4		;8d22
	call cuantos_pasos		;8d25   ; la mitad de lo que le falta
	ld a,004h		;8d28
	jr apunta_el_rumbo		;8d2a
va_hacia_el_maestro_p4:
	ld d,a			;8d2c
	ld a,(ix+002h)		;8d2d   ; su columna
	srl a		;8d30   ; entre 2
	call cuantos_pasos		;8d32   ; la mitad de lo que le falta
	ld a,003h		;8d35
apunta_el_rumbo:
	ld (ix+006h),b		;8d37   ; lo que falta para pensar otra vez
	ld (iy+000h),000h		;8d3a   ; como lo rodea: lo que lleva con ese rumbo
	ld (iy+001h),000h		;8d3e   ; como lo rodea: que obstaculo es
	ld (iy+002h),001h		;8d42   ; como lo rodea: 1, ya ha probado un lado
	ld (iy+003h),000h		;8d46   ; como lo rodea: lo que le faltaba
	ld (hl),a			;8d4a
	ld (0e187h),a		;8d4b   ; hacia donde va el enemigo que se mira
	jr anda_el_enemigo		;8d4e   ; segun su rumbo
sigue_ese_rumbo:
	dec (ix+006h)		;8d50   ; lo que falta para pensar otra vez
	inc (iy+000h)		;8d53   ; como lo rodea: lo que lleva con ese rumbo
anda_el_enemigo:		; segun su rumbo
	ld a,(hl)			;8d56   ; el rumbo de este enemigo
	cp 001h		;8d57
	jp z,enemigo_hacia_arriba		;8d59
	cp 002h		;8d5c
	jp z,enemigo_hacia_abajo		;8d5e
	cp 003h		;8d61
	jp z,enemigo_a_la_izquierda		;8d63
	jp enemigo_a_la_derecha		;8d66
esta_mas_arriba_o_mas_abajo:		; el maestro que el enemigo
	ld a,(0e111h)		;8d69   ; la linea del maestro
	srl a		;8d6c   ; entre 2
	ld d,(ix+001h)		;8d6e   ; su linea
	srl d		;8d71   ; entre 2
	cp d			;8d73
	ret			;8d74
esta_a_la_izquierda_o_a_la_derecha:		; el maestro que el enemigo
	ld a,(0e110h)		;8d75   ; la columna del maestro
	srl a		;8d78   ; entre 2
	ld d,(ix+002h)		;8d7a   ; su columna
	srl d		;8d7d   ; entre 2
	cp d			;8d7f
	ret			;8d80
cuantos_pasos:		; la mitad de lo que le falta
	sub d			;8d81
	srl a		;8d82   ; no va derecho: a mitad de camino lo piensa otra vez
	ld b,a			;8d84
	ret			;8d85
enemigo_a_la_derecha:
	xor a			;8d86
	ld (0e14ah),a		;8d87   ; el enemigo va: 0, a la derecha; 1, a la izquierda
	ld a,004h		;8d8a
	ld (0e14ch),a		;8d8c   ; hacia donde va ese enemigo
	ld a,(ix+002h)		;8d8f   ; su columna
	add a,004h		;8d92   ; 4 puntos mas a la derecha
	ld (ix+002h),a		;8d94   ; su columna
	jr mira_si_cabe_el_enemigo		;8d97
enemigo_a_la_izquierda:
	ld a,001h		;8d99
	ld (0e14ah),a		;8d9b   ; el enemigo va: 0, a la derecha; 1, a la izquierda
	ld a,003h		;8d9e
	ld (0e14ch),a		;8da0   ; hacia donde va ese enemigo
	ld a,(ix+002h)		;8da3   ; su columna
	sub 004h		;8da6   ; 4 puntos mas a la izquierda
	ld (ix+002h),a		;8da8   ; su columna
mira_si_cabe_el_enemigo:
	call prueba_el_enemigo		;8dab   ; a ver si cabe
	ld a,c			;8dae
	and a			;8daf
	jr nz,pinta_el_paso_del_enemigo		;8db0
	ld c,001h		;8db2
	ld a,001h		;8db4
	ld (0e155h),a		;8db6   ; 1, prueba por el otro lado
	call prueba_el_enemigo		;8db9   ; a ver si cabe
	ld a,c			;8dbc
	and a			;8dbd
	jr nz,pinta_el_paso_del_enemigo		;8dbe
	ld a,(0e14ah)		;8dc0   ; el enemigo va: 0, a la derecha; 1, a la izquierda
	and a			;8dc3
	jr nz,mira_si_cabe_el_enemigo_p1		;8dc4
	call no_cabe_de_lado		;8dc6   ; empieza a rodear
	ld a,(ix+002h)		;8dc9   ; su columna
	sub 004h		;8dcc   ; 4 puntos mas a la izquierda
	ld (ix+002h),a		;8dce   ; su columna
	ret			;8dd1
mira_si_cabe_el_enemigo_p1:
	ld a,(ix+002h)		;8dd2   ; su columna
	add a,004h		;8dd5   ; 4 puntos mas a la derecha
	ld (ix+002h),a		;8dd7   ; su columna
	call no_cabe_de_lado		;8dda   ; empieza a rodear
	ret			;8ddd
pinta_el_paso_del_enemigo:
	ld hl,0ad6ch		;8dde
	call sube_el_dibujo_del_enemigo		;8de1
	call mira_a_quien_da		;8de4   ; a los tres enemigos
	ret			;8de7
su_memoria_para_rodear:
	ld hl,0e133h		;8de8   ; hacia donde va el primero: 1, arriba; 2, abajo; 3, a la izquierda; 4, a la derecha
	ld iy,0e13ch		;8deb   ; como rodea el primero un obstaculo
	ld a,(0e137h)		;8def   ; a que enemigo le toca
	ld bc,00307h		;8df2
su_memoria_para_rodear_p1:
	cp c			;8df5
	ret z			;8df6
	inc c			;8df7
	inc c			;8df8
	inc hl			;8df9
	ld de,00004h		;8dfa   ; el siguiente: cuatro bytes mas alla
	add iy,de		;8dfd
	djnz su_memoria_para_rodear_p1		;8dff
	ret			;8e01
prueba_el_enemigo:		; a ver si cabe
	ld hl,0e14ah		;8e02   ; el enemigo va: 0, a la derecha; 1, a la izquierda
	ld (0e0f5h),hl		;8e05   ; para pasar una direccion de un registro a otro
	call que_fase_es		;8e08   ; Cero, la de las vasijas
	jr nz,prueba_el_enemigo_p2		;8e0b
	ld a,(0e155h)		;8e0d   ; 1, prueba por el otro lado
	and a			;8e10
	jr z,prueba_el_enemigo_p2		;8e11
	xor a			;8e13
	ld (0e155h),a		;8e14   ; 1, prueba por el otro lado
	ld a,(ix+001h)		;8e17   ; su linea
	and 00fh		;8e1a
	jr z,prueba_el_enemigo_p1		;8e1c
	cp 008h		;8e1e
	jr z,prueba_el_enemigo_p1		;8e20
	ld c,000h		;8e22
	ret			;8e24
prueba_el_enemigo_p1:
	ld a,(ix+001h)		;8e25   ; su linea
	add a,010h		;8e28   ; 16 puntos mas abajo
	jr prueba_el_enemigo_p3		;8e2a
prueba_el_enemigo_p2:
	ld a,(ix+001h)		;8e2c   ; su linea
	add a,018h		;8e2f   ; 24 puntos mas abajo
prueba_el_enemigo_p3:
	call caracter_en_la_linea_A		;8e31   ; HL, la fila; A, la columna
	push af			;8e34
	ld de,(0e0f5h)		;8e35   ; para pasar una direccion de un registro a otro
	ld a,(de)			;8e39
	and a			;8e3a
	jr z,prueba_el_enemigo_p4		;8e3b
	pop af			;8e3d
	dec a			;8e3e
	jr prueba_el_enemigo_p5		;8e3f
prueba_el_enemigo_p4:
	pop af			;8e41
prueba_el_enemigo_p5:
	call mira_dos_caracteres		;8e42   ; el de la fila HL, columna A, y el de al lado
	ret			;8e45
sube_el_dibujo_del_enemigo:
	push de			;8e46
	ld a,(ix+005h)		;8e47   ; el paso de la zancada
	bit 0,a		;8e4a
	jr z,sube_el_dibujo_del_enemigo_p1		;8e4c
	cp 003h		;8e4e
	jr z,sube_el_dibujo_del_enemigo_p3		;8e50
	jr sube_el_dibujo_del_enemigo_p4		;8e52
sube_el_dibujo_del_enemigo_p1:
	ld de,00041h		;8e54
	add hl,de			;8e57
	cp 004h		;8e58
	jr z,sube_el_dibujo_del_enemigo_p2		;8e5a
	jr sube_el_dibujo_del_enemigo_p4		;8e5c
sube_el_dibujo_del_enemigo_p2:
	ld (ix+005h),000h		;8e5e   ; el paso de la zancada
	jr sube_el_dibujo_del_enemigo_p4		;8e62
sube_el_dibujo_del_enemigo_p3:
	ld de,00082h		;8e64
	add hl,de			;8e67
sube_el_dibujo_del_enemigo_p4:
	ld a,(0e14ah)		;8e68   ; el enemigo va: 0, a la derecha; 1, a la izquierda
	and a			;8e6b
	jr z,sube_el_dibujo_del_enemigo_p5		;8e6c
	ld a,(ix+009h)		;8e6e   ; el sprite 2: su columna
	sub 004h		;8e71   ; 4 puntos mas a la izquierda
	jr sube_el_dibujo_del_enemigo_p6		;8e73
sube_el_dibujo_del_enemigo_p5:
	ld a,(ix+009h)		;8e75   ; el sprite 2: su columna
	add a,004h		;8e78   ; 4 puntos mas a la derecha
sube_el_dibujo_del_enemigo_p6:
	ld (ix+002h),a		;8e7a   ; su columna
	ld (ix+009h),a		;8e7d   ; el sprite 2: su columna
	inc (ix+005h)		;8e80   ; el paso de la zancada
	pop de			;8e83
	ld a,(0e14ah)		;8e84   ; el enemigo va: 0, a la derecha; 1, a la izquierda
	and a			;8e87
	jr nz,sube_el_dibujo_del_enemigo_p7		;8e88
	ld de,07b40h		;8e8a
	call su_sitio_en_los_sprites_2		;8e8d   ; DE, segun cual sea
	call sube_un_dibujo		;8e90   ; HL, el dibujo; DE, a donde
	ret			;8e93
sube_el_dibujo_del_enemigo_p7:
	inc hl			;8e94
	ld (0e0f5h),hl		;8e95   ; para pasar una direccion de un registro a otro
	ld ix,(0e0f5h)		;8e98   ; para pasar una direccion de un registro a otro
	ld hl,03b40h		;8e9c   ; el dibujo del sprite 26
	call su_sitio_en_los_sprites		;8e9f   ; segun cual sea
	ld b,002h		;8ea2
	call sube_B_sprites_del_reves		;8ea4   ; mirando a la izquierda
	ret			;8ea7
su_sitio_en_los_sprites:		; segun cual sea
	ld a,(0e137h)		;8ea8   ; a que enemigo le toca
	cp 007h		;8eab   ; ¿el primero?
	ret z			;8ead
	push de			;8eae
	cp 009h		;8eaf   ; ¿el segundo?
	jr nz,su_sitio_en_los_sprites_p1		;8eb1
	ld de,00040h		;8eb3
	jr su_sitio_en_los_sprites_p2		;8eb6
su_sitio_en_los_sprites_p1:
	ld de,000e0h		;8eb8
su_sitio_en_los_sprites_p2:
	add hl,de			;8ebb
	pop de			;8ebc
	ret			;8ebd
enemigo_hacia_arriba:
	call que_fase_es		;8ebe   ; Cero, la de las vasijas
	jr nz,enemigo_hacia_arriba_p1		;8ec1
	ld a,(ix+001h)		;8ec3   ; su linea
	cp 004h		;8ec6
	jr z,enemigo_hacia_arriba_p3		;8ec8
	jr enemigo_hacia_arriba_p2		;8eca
enemigo_hacia_arriba_p1:
	ld a,(ix+001h)		;8ecc   ; su linea
	cp 078h		;8ecf
	jr z,enemigo_hacia_arriba_p3		;8ed1
enemigo_hacia_arriba_p2:
	ld a,(ix+001h)		;8ed3   ; su linea
	sub 004h		;8ed6   ; 4 puntos mas arriba
	ld (ix+001h),a		;8ed8   ; su linea
	ld a,001h		;8edb
	ld (0e173h),a		;8edd   ; 1, va hacia arriba o hacia un lado libre
	ld c,001h		;8ee0
	ld a,(ix+001h)		;8ee2   ; su linea
	add a,018h		;8ee5   ; 24 puntos mas abajo
	call caracter_en_la_linea_A		;8ee7   ; HL, la fila; A, la columna
	call mira_lo_que_pisa_p1		;8eea
	ld a,(ix+001h)		;8eed   ; su linea
	add a,004h		;8ef0   ; 4 puntos mas abajo
	ld (ix+001h),a		;8ef2   ; su linea
	ld a,c			;8ef5
	and a			;8ef6
	jr nz,enemigo_hacia_arriba_p4		;8ef7
enemigo_hacia_arriba_p3:
	call no_cabe_de_alto		;8ef9   ; empieza a rodear
	ret			;8efc
enemigo_hacia_arriba_p4:
	ld c,000h		;8efd
	ld hl,0aef2h		;8eff
	call sube_el_dibujo_del_enemigo_2		;8f02
	ld a,001h		;8f05
	ld (0e14ch),a		;8f07   ; hacia donde va ese enemigo
	call mira_a_quien_da		;8f0a   ; a los tres enemigos
	ret			;8f0d
enemigo_hacia_abajo:
	ld a,(ix+001h)		;8f0e   ; su linea
	cp 09ch		;8f11
	jr z,enemigo_hacia_abajo_p1		;8f13
	call que_fase_es		;8f15   ; Cero, la de las vasijas
	jr nz,enemigo_hacia_abajo_p2		;8f18
	xor a			;8f1a
	ld (0e173h),a		;8f1b   ; 1, va hacia arriba o hacia un lado libre
	ld c,001h		;8f1e
	ld a,(ix+001h)		;8f20   ; su linea
	add a,004h		;8f23   ; 4 puntos mas abajo
	ld (ix+001h),a		;8f25   ; su linea
	ld a,(ix+001h)		;8f28   ; su linea
	add a,018h		;8f2b   ; 24 puntos mas abajo
	call caracter_en_la_linea_A		;8f2d   ; HL, la fila; A, la columna
	call mira_lo_que_pisa_p1		;8f30
	ld a,(ix+001h)		;8f33   ; su linea
	sub 004h		;8f36   ; 4 puntos mas arriba
	ld (ix+001h),a		;8f38   ; su linea
	ld a,c			;8f3b
	and a			;8f3c
	jr nz,enemigo_hacia_abajo_p2		;8f3d
enemigo_hacia_abajo_p1:
	call no_cabe_de_alto		;8f3f   ; empieza a rodear
	ret			;8f42
enemigo_hacia_abajo_p2:
	ld c,001h		;8f43
	ld hl,0ae2fh		;8f45
	call sube_el_dibujo_del_enemigo_2		;8f48
	ld a,002h		;8f4b
	ld (0e14ch),a		;8f4d   ; hacia donde va ese enemigo
	call mira_a_quien_da		;8f50   ; a los tres enemigos
	ret			;8f53
sube_el_dibujo_del_enemigo_2:
	ld a,(ix+005h)		;8f54   ; el paso de la zancada
	bit 0,a		;8f57
	jr z,sube_el_dibujo_del_enemigo_2_p1		;8f59
	cp 003h		;8f5b
	jr z,sube_el_dibujo_del_enemigo_2_p4		;8f5d
	jr sube_el_dibujo_del_enemigo_2_p5		;8f5f
sube_el_dibujo_del_enemigo_2_p1:
	ld de,00041h		;8f61
	add hl,de			;8f64
	cp 004h		;8f65
	jr z,sube_el_dibujo_del_enemigo_2_p2		;8f67
	jr sube_el_dibujo_del_enemigo_2_p3		;8f69
sube_el_dibujo_del_enemigo_2_p2:
	ld (ix+005h),000h		;8f6b   ; el paso de la zancada
sube_el_dibujo_del_enemigo_2_p3:
	ld a,c			;8f6f
	and a			;8f70
	jr nz,sube_el_dibujo_del_enemigo_2_p7		;8f71
	ld a,(ix+008h)		;8f73   ; el sprite 2: su linea
	sub 004h		;8f76   ; 4 puntos mas arriba
	jr sube_el_dibujo_del_enemigo_2_p6		;8f78
sube_el_dibujo_del_enemigo_2_p4:
	ld de,00082h		;8f7a
	add hl,de			;8f7d
sube_el_dibujo_del_enemigo_2_p5:
	ld a,c			;8f7e
	and a			;8f7f
	jr z,sube_el_dibujo_del_enemigo_2_p7		;8f80
	ld a,(ix+008h)		;8f82   ; el sprite 2: su linea
	add a,004h		;8f85   ; 4 puntos mas abajo
sube_el_dibujo_del_enemigo_2_p6:
	ld (ix+008h),a		;8f87   ; el sprite 2: su linea
	sub 010h		;8f8a
	ld (ix+001h),a		;8f8c   ; su linea
sube_el_dibujo_del_enemigo_2_p7:
	inc (ix+005h)		;8f8f   ; el paso de la zancada
	ld de,07b40h		;8f92
	call su_sitio_en_los_sprites_2		;8f95   ; DE, segun cual sea
	call sube_un_dibujo		;8f98   ; HL, el dibujo; DE, a donde
	ret			;8f9b
su_sitio_en_los_sprites_2:		; DE, segun cual sea
	ld a,(0e137h)		;8f9c   ; a que enemigo le toca
	cp 007h		;8f9f   ; ¿el primero?
	ret z			;8fa1
	push hl			;8fa2
	cp 009h		;8fa3   ; ¿el segundo?
	jr nz,su_sitio_en_los_sprites_2_p1		;8fa5
	ld hl,00040h		;8fa7
	jr su_sitio_en_los_sprites_2_p2		;8faa
su_sitio_en_los_sprites_2_p1:
	ld hl,000e0h		;8fac
su_sitio_en_los_sprites_2_p2:
	add hl,de			;8faf
	ld d,h			;8fb0
	ld e,l			;8fb1
	pop hl			;8fb2
	ret			;8fb3
esconde_dos_fichas:		; la cosa A y la siguiente
	call busca_la_ficha		;8fb4   ; La de la cosa A
	ld b,002h		;8fb7
	call ensena_B_fichas		;8fb9   ; las hace visibles
	ret			;8fbc
llega_uno_desde_el_fondo:		; Cinco pasos, cada vez mas grande
	ld c,001h		;8fbd
	ld hl,0ac87h		;8fbf
	ld iy,0b19ch		;8fc2
llega_uno_desde_el_fondo_p1:
	ld a,(0e0fdh)		;8fc6   ; por donde sale el siguiente enemigo, de 1 a 5
	cp c			;8fc9
	jr z,llega_uno_desde_el_fondo_p3		;8fca
	ld a,c			;8fcc
	cp 004h		;8fcd
	jr nz,llega_uno_desde_el_fondo_p2		;8fcf
	ld de,00020h		;8fd1   ; un renglon de la pantalla
	add hl,de			;8fd4
llega_uno_desde_el_fondo_p2:
	inc c			;8fd5
	ld de,00021h		;8fd6   ; 33 bytes: cuatro caracteres y cuantos son
	add hl,de			;8fd9
	inc iy		;8fda
	inc iy		;8fdc
	jr llega_uno_desde_el_fondo_p1		;8fde
llega_uno_desde_el_fondo_p3:
	call pone_al_que_llega		;8fe0   ; C, el paso
	ld a,(0e0fdh)		;8fe3   ; por donde sale el siguiente enemigo, de 1 a 5
	inc a			;8fe6
	ld (0e0fdh),a		;8fe7   ; por donde sale el siguiente enemigo, de 1 a 5
	cp 006h		;8fea
	jr nz,llega_uno_desde_el_fondo_p5		;8fec
	ld a,001h		;8fee
	ld (0e153h),a		;8ff0   ; 1, hay uno saliendo
	ld (0e0fdh),a		;8ff3   ; por donde sale el siguiente enemigo, de 1 a 5
	ld a,(0e101h)		;8ff6   ; cual sale ahora: el primero o el segundo
	and a			;8ff9
	jr z,llega_uno_desde_el_fondo_p4		;8ffa
	ld a,001h		;8ffc
	ld (0e132h),a		;8ffe   ; 1, el primer enemigo esta saliendo
	ld (0e0ffh),a		;9001   ; 1, no hay primer enemigo
	jr llega_uno_desde_el_fondo_p5		;9004
llega_uno_desde_el_fondo_p4:
	ld a,001h		;9006
	ld (0e14dh),a		;9008   ; 1, el segundo enemigo esta saliendo
	ld (0e101h),a		;900b   ; cual sale ahora: el primero o el segundo
	ld (0e102h),a		;900e   ; 1, no hay segundo enemigo
llega_uno_desde_el_fondo_p5:
	ld de,0e282h		;9011   ; la voz C
	ld hl,0bf85h		;9014
	call pone_un_sonido		;9017   ; Si no suena otro mas importante
	ret			;901a
pone_al_que_llega:		; C, el paso
	ld ix,0e0c0h		;901b   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld a,c			;901f
	cp 004h		;9020
	jr z,pone_al_que_llega_p1		;9022
	cp 005h		;9024
	jr nz,pone_al_que_llega_p2		;9026
	call por_que_lado_llega		;9028
pone_al_que_llega_p1:
	ld (ix+007h),000h		;902b   ; el sprite 2: 1, escondido
	ld a,(iy+000h)		;902f
	add a,010h		;9032
	ld (ix+008h),a		;9034   ; el sprite 2: su linea
	ld a,(iy+001h)		;9037
	ld (ix+009h),a		;903a   ; el sprite 2: su columna
pone_al_que_llega_p2:
	ld (ix+000h),000h		;903d   ; 1, escondido
	ld a,(iy+000h)		;9041
	ld (ix+001h),a		;9044   ; su linea
	ld a,(iy+001h)		;9047
	ld (ix+002h),a		;904a   ; su columna
	ld a,(0e101h)		;904d   ; cual sale ahora: el primero o el segundo
	and a			;9050
	jr z,pone_al_que_llega_p3		;9051
	ld a,(0e09ah)		;9053   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	jr pone_al_que_llega_p4		;9056
pone_al_que_llega_p3:
	ld a,(0e0a8h)		;9058   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
pone_al_que_llega_p4:
	ld (ix+004h),a		;905b   ; su color
	ld (ix+00bh),a		;905e   ; el sprite 2: su color
	ld de,07fc0h		;9061
sube_un_dibujo:		; HL, el dibujo; DE, a donde
	ld (0e0f5h),hl		;9064   ; para pasar una direccion de un registro a otro
	ld ix,(0e0f5h)		;9067   ; para pasar una direccion de un registro a otro
	call sube_A_caracteres		;906b   ; de ocho bytes
	ret			;906e
por_que_lado_llega:
	ld a,(0e110h)		;906f   ; la columna del maestro
	srl a		;9072   ; entre 2
	ld d,(iy+001h)		;9074
	srl d		;9077   ; entre 2
	sub d			;9079
	jp m,por_que_lado_llega_p1		;907a
	cp 00ch		;907d   ; si el maestro esta cerca, sale por el otro lado
	ret p			;907f
	inc iy		;9080
	inc iy		;9082
	ret			;9084
por_que_lado_llega_p1:
	cp 0f4h		;9085
	ret m			;9087
	ld de,00004h		;9088   ; el siguiente: cuatro bytes mas alla
	add iy,de		;908b
	ret			;908d
quita_las_nubes:		; las que ya han durado bastante
	ld hl,0e16dh		;908e   ; lo que queda de la nube de cada golpe
	ld bc,00214h		;9091
quita_las_nubes_p1:
	ld a,(hl)			;9094   ; lo que queda de la nube de cada golpe
	and a			;9095
	jr z,quita_las_nubes_p2		;9096
	dec (hl)			;9098   ; lo que queda de la nube de cada golpe
	jr nz,quita_las_nubes_p2		;9099
	ld a,c			;909b
	push hl			;909c
	call busca_la_ficha		;909d   ; La de la cosa A
	ld (ix+000h),001h		;90a0   ; 1, escondido
	pop hl			;90a4
quita_las_nubes_p2:
	inc hl			;90a5
	inc c			;90a6
	djnz quita_las_nubes_p1		;90a7
	ret			;90a9
pone_una_nube:		; A, cual; B y C, donde; D, el color
	push de			;90aa
	ld (hl),080h		;90ab
	call busca_la_ficha		;90ad   ; La de la cosa A
	ld (ix+001h),b		;90b0   ; su linea
	ld (ix+002h),c		;90b3   ; su columna
	ld (ix+000h),000h		;90b6   ; 1, escondido
	pop de			;90ba
	ld (ix+004h),d		;90bb   ; su color
	ret			;90be

; ----------------------------------------------------------------------
; ===== LA PANTALLA Y LAS FASES =====
; ----------------------------------------------------------------------
pone_los_registros:		; del chip de video
	ld bc,00800h		;90bf
	ld ix,0a899h		;90c2
pone_los_registros_p1:
	push bc			;90c6
	ld b,(ix+000h)		;90c7   ; 1, escondido
	call 00047h		;90ca   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;90cd
	inc ix		;90ce
	inc c			;90d0
	djnz pone_los_registros_p1		;90d1
	ret			;90d3
carga_los_caracteres:		; los tres tercios
	ld hl,04000h		;90d4   ; en los dibujos de los caracteres, tercio 1
	call carga_los_dibujos_comprimidos		;90d7   ; los caracteres, en un tercio
	ld hl,04800h		;90da   ; en los dibujos de los caracteres, tercio 2
	call carga_los_dibujos_comprimidos		;90dd   ; los caracteres, en un tercio
	ld hl,05000h		;90e0   ; en los dibujos de los caracteres, tercio 3
	call carga_los_dibujos_comprimidos		;90e3   ; los caracteres, en un tercio
	ld hl,06000h		;90e6   ; los colores de los caracteres, tercio 1
	call carga_los_colores		;90e9   ; en un tercio
	ld hl,06800h		;90ec   ; los colores de los caracteres, tercio 2
	call carga_los_colores		;90ef   ; en un tercio
	ld hl,07000h		;90f2   ; los colores de los caracteres, tercio 3
	call carga_los_colores		;90f5   ; en un tercio
	ld hl,04000h		;90f8   ; en los dibujos de los caracteres, tercio 1
	ld b,003h		;90fb
carga_los_caracteres_p1:
	push bc			;90fd
	push hl			;90fe
	ld de,003a8h		;90ff   ; los 40 caracteres de las letras
	add hl,de			;9102
	ld de,0b61bh		;9103
	ld b,040h		;9106
	call escribe_B_caracteres		;9108   ; de DE a la direccion HL
	pop hl			;910b
	ld de,00800h		;910c
	add hl,de			;910f
	pop bc			;9110
	djnz carga_los_caracteres_p1		;9111
	ret			;9113
repite_un_byte:		; B veces A, desde HL
	call apunta_a_la_VRAM		;9114   ; HL, sin tocar A
repite_un_byte_p1:
	call al_chip_de_video		;9117   ; un byte a la pantalla, por el puerto
	djnz repite_un_byte_p1		;911a
	ret			;911c
carga_los_sprites:
	ld de,079a0h		;911d
	ld ix,0a8a1h		;9120
	call sube_A_caracteres		;9124   ; de ocho bytes
	ld ix,0a8a2h		;9127
	ld hl,03800h		;912b   ; el dibujo del sprite 0
	ld b,00dh		;912e
	call sube_B_sprites_del_reves		;9130   ; mirando a la izquierda
	ld hl,07cc0h		;9133   ; el dibujo del sprite 38
	ld ix,0aa75h		;9136
	ld iy,0aa42h		;913a
	ld a,(0aa74h)		;913e
	call descomprime		;9141   ; Linea a linea: o es la de arriba repetida, o una nueva
	ld hl,07bc0h		;9144   ; el dibujo del sprite 30
	ld ix,0b079h		;9147
	ld iy,0b06ch		;914b
	ld a,(0b078h)		;914f
	call descomprime		;9152   ; Linea a linea: o es la de arriba repetida, o una nueva
	ld hl,07f40h		;9155   ; el dibujo del sprite 58
	ld ix,0b03eh		;9158
	ld iy,0b039h		;915c
	ld a,(0b03dh)		;9160
	call descomprime		;9163   ; Linea a linea: o es la de arriba repetida, o una nueva
	ret			;9166
pinta_el_marcador:		; los dos renglones de arriba
	ld hl,05800h		;9167   ; fila 0, columna 0
	ld ix,0b7f5h		;916a
	ld iy,0b7e6h		;916e
	ld a,(0b7f4h)		;9172
	call descomprime		;9175   ; Linea a linea: o es la de arriba repetida, o una nueva
	ret			;9178
pinta_la_sala_1:		; la primera
	ld ix,0b81fh		;9179
	jr pinta_la_sala_3_p1		;917d
pinta_la_sala_2:		; la segunda
	ld ix,0b94dh		;917f
	jr pinta_la_sala_3_p1		;9183
pinta_la_sala_3:		; la tercera
	ld ix,0ba7eh		;9185
pinta_la_sala_3_p1:
	ld hl,05880h		;9189   ; fila 4, columna 0
	call descomprime_la_sala		;918c   ; A partir de HL
	ret			;918f
pone_el_ritmo_sin_usar:
	ld a,00ch		;9190
	ld (0e0f3h),a		;9192   ; lo que falta para mirar la palanca
	ret			;9195
que_fase_es:		; Cero, la de las vasijas
	ld a,(0e171h)		;9196   ; 1, la fase de las salas; 0, la de las vasijas
	and a			;9199
	ret			;919a
le_dan_al_maestro:		; solo la primera vez
	ld a,(0e154h)		;919b   ; 1, ya le han dado al maestro
	and a			;919e
	ret nz			;919f
	call sube_los_sprites		;91a0   ; Siguiendo la cadena
	xor a			;91a3
	ld (0e106h),a		;91a4   ; 1, el maestro sigue vivo
	ld a,001h		;91a7
	ld (0e154h),a		;91a9   ; 1, ya le han dado al maestro
	call tapa_los_colores		;91ac   ; mientras cambia
	ld hl,0bf19h		;91af
	call pone_dos_voces		;91b2   ; HL, las dos seguidas
	ret			;91b5
se_va_al_cielo:		; Con un aro, subiendo hasta arriba
	ld a,(0e106h)		;91b6   ; 1, el maestro sigue vivo
	and a			;91b9
	ret nz			;91ba
	call recoge_el_golpe		;91bb   ; cuando acaba la cuenta
	ld hl,0e16fh		;91be   ; lo que falta para el siguiente paso de la muerte
	dec (hl)			;91c1   ; lo que falta para el siguiente paso de la muerte
	ret nz			;91c2
	ld (hl),001h		;91c3   ; lo que falta para el siguiente paso de la muerte
	ld b,00ch		;91c5   ; los enemigos, fuera
	ld hl,0e096h		;91c7   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
se_va_al_cielo_p1:
	ld (hl),001h		;91ca   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld de,00007h		;91cc
	add hl,de			;91cf
	djnz se_va_al_cielo_p1		;91d0
	ld hl,0e170h		;91d2   ; los pasos de la muerte
	dec (hl)			;91d5   ; los pasos de la muerte
	ret nz			;91d6
	ld (hl),006h		;91d7   ; los pasos de la muerte
	xor a			;91d9
	ld (0e0eah),a		;91da   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld a,(0e067h)		;91dd   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld (0e0ech),a		;91e0   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld a,(0e066h)		;91e3   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	sub 004h		;91e6   ; cuatro puntos mas arriba
	ld (0e066h),a		;91e8   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld (0e06dh),a		;91eb   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	add a,010h		;91ee
	ld (0e074h),a		;91f0   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld (0e07bh),a		;91f3   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	sub 018h		;91f6
	ld (0e0ebh),a		;91f8   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	cp 0f8h		;91fb   ; ¿ya ha salido por arriba?
	ret nz			;91fd
	call pierde_un_maestro		;91fe   ; y le toca al otro, si juegan dos
	jp empieza_la_fase		;9201
esconde_todo:		; las veinte fichas
	ld hl,0e065h		;9204   ; las fichas, de siete bytes: escondida, linea, columna, dibujo, color, paso y cuenta
	ld b,014h		;9207
	ld a,001h		;9209
	call pone_A_cada_siete		;920b   ; B veces, desde HL: un dato de cada ficha
	call sube_los_sprites		;920e   ; Siguiendo la cadena
	ret			;9211
borra_la_pantalla:		; toda en negro
	ld bc,00107h		;9212   ; registro 7 del chip de video
	call 00047h		;9215   ; BIOS WRTVDP - Writes data in the VDP-register
	ld de,05800h		;9218   ; fila 0, columna 0
	ld hl,00300h		;921b
	ld a,09eh		;921e
	call llena_la_VRAM_p1		;9220
	ret			;9223
cambia_de_fase:		; Apunta lo del que jugaba, y ensena de quien es el turno
	call esconde_todo		;9224   ; las veinte fichas
	call guarda_el_marcador		;9227   ; los puntos, de la pantalla a la memoria
	ld a,(0e11ch)		;922a   ; lo que falta para recoger el golpe
	and a			;922d
	call nz,vuelve_a_su_postura		;922e   ; la de antes de pegar
	call borra_la_pantalla		;9231   ; toda en negro
	ld hl,05948h		;9234   ; fila 10, columna 8
	ld b,010h		;9237
	ld de,0b20eh		;9239
	call escribe_B_caracteres		;923c   ; de DE a la direccion HL
	ld hl,0594fh		;923f   ; fila 10, columna 15
	ld b,001h		;9242
	ld a,(0e1adh)		;9244   ; 1, juegan dos
	and a			;9247
	jr z,cambia_de_fase_p1		;9248
	ld a,(0e1aeh)		;924a   ; 1, le toca al segundo
	and a			;924d
	jr nz,cambia_de_fase_p1		;924e
	ld a,032h		;9250
	jr cambia_de_fase_p2		;9252
cambia_de_fase_p1:
	ld a,031h		;9254
cambia_de_fase_p2:
	call repite_un_byte		;9256   ; B veces A, desde HL
	ld hl,059afh		;9259   ; fila 13, columna 15
	ld b,002h		;925c
	ld a,(0e1aeh)		;925e   ; 1, le toca al segundo
	and a			;9261
	jr z,cambia_de_fase_p3		;9262
	ld de,0e1b4h		;9264   ; la fase del primer jugador, en dos cifras
	push de			;9267
	ld a,(0e1b6h)		;9268   ; 1, el primer jugador sigue una partida a medias
	and a			;926b
	jr nz,cambia_de_fase_p5		;926c
	jr cambia_de_fase_p4		;926e
cambia_de_fase_p3:
	ld de,0e1bch		;9270   ; la fase del segundo jugador, en dos cifras
	push de			;9273
	ld a,(0e1beh)		;9274   ; 1, el segundo jugador sigue una partida a medias
	and a			;9277
	jr nz,cambia_de_fase_p5		;9278
cambia_de_fase_p4:
	call escribe_B_caracteres		;927a   ; de DE a la direccion HL
	ld bc,00101h		;927d   ; 1 en la cifra 1
	ld de,001b1h		;9280
	call suma_puntos		;9283   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	jr cambia_de_fase_p6		;9286
cambia_de_fase_p5:
	call escribe_B_caracteres		;9288   ; de DE a la direccion HL
cambia_de_fase_p6:
	ld hl,019afh		;928b   ; fila 13, columna 15
	call lee_un_caracter		;928e   ; el que hay en HL, en la pantalla
	pop de			;9291
	ld (de),a			;9292
	inc de			;9293
	call lee_el_siguiente		;9294   ; sin volver a decir donde
	ld (de),a			;9297
	ld hl,00200h		;9298
	call espera		;929b   ; HL vueltas de 255
	ld bc,00307h		;929e   ; registro 7 del chip de video
	call 00047h		;92a1   ; BIOS WRTVDP - Writes data in the VDP-register
	call pinta_los_puntos		;92a4   ; los de los dos, y el record
	call monta_la_fase		;92a7   ; Las impares, salas; las pares, vasijas
	ret			;92aa
guarda_el_marcador:		; los puntos, de la pantalla a la memoria
	call tapa_los_colores		;92ab   ; mientras cambia
	ld hl,01802h		;92ae   ; fila 0, columna 2
	ld b,006h		;92b1
	ld de,0e24ch		;92b3   ; los puntos de los dos jugadores, en cifras
	call lee_B_caracteres		;92b6   ; de la pantalla, que hace de memoria
	ld hl,01842h		;92b9   ; fila 2, columna 2
	ld b,006h		;92bc
	call lee_B_caracteres		;92be   ; de la pantalla, que hace de memoria
	ld hl,01813h		;92c1   ; fila 0, columna 19
	ld b,006h		;92c4
	call lee_B_caracteres		;92c6   ; de la pantalla, que hace de memoria
	ret			;92c9
tapa_los_colores:		; mientras cambia
	ld hl,06540h		;92ca   ; los colores de los caracteres, tercio 1
	ld b,010h		;92cd
	ld a,01fh		;92cf   ; los colores de la barra
	call repite_un_byte		;92d1   ; B veces A, desde HL
	ld hl,06530h		;92d4   ; los colores de los caracteres, tercio 1
	ld b,010h		;92d7
	ld a,013h		;92d9
	call repite_un_byte		;92db   ; B veces A, desde HL
	ret			;92de
pinta_los_puntos:		; los de los dos, y el record
	call pinta_el_marcador		;92df   ; los dos renglones de arriba
	ld hl,05802h		;92e2   ; fila 0, columna 2
	ld de,0e24ch		;92e5   ; los puntos de los dos jugadores, en cifras
	ld b,006h		;92e8
	call escribe_B_caracteres		;92ea   ; de DE a la direccion HL
	ld hl,05842h		;92ed   ; fila 2, columna 2
	ld b,006h		;92f0
	call escribe_B_caracteres		;92f2   ; de DE a la direccion HL
pinta_los_puntos_p1:
	ld hl,05813h		;92f5   ; fila 0, columna 19
	ld b,006h		;92f8
	call escribe_B_caracteres		;92fa   ; de DE a la direccion HL
	ret			;92fd
escribe_B_caracteres:		; de DE a la direccion HL
	call apunta_a_la_VRAM		;92fe   ; HL, sin tocar A
escribe_B_caracteres_p1:
	ld a,(de)			;9301
	call al_chip_de_video		;9302   ; un byte a la pantalla, por el puerto
	inc de			;9305
	djnz escribe_B_caracteres_p1		;9306
	ret			;9308
monta_la_fase:		; Las impares, salas; las pares, vasijas
	ld a,(0e1adh)		;9309   ; 1, juegan dos
	and a			;930c
	jr z,monta_la_fase_p1		;930d
	ld a,(0e1aeh)		;930f   ; 1, le toca al segundo
	and a			;9312
	jr z,monta_la_fase_p4		;9313
monta_la_fase_p1:
	ld a,(0e1afh)		;9315   ; el nivel del primer jugador
	ld (0e1ach),a		;9318   ; el nivel elegido, de 1 a 3
	ld hl,0e1b6h		;931b   ; 1, el primer jugador sigue una partida a medias
	ld a,(0e1b5h)		;931e   ; la fase del primer jugador, en dos cifras
	and 001h		;9321   ; ¿impar?
	cp 001h		;9323
	jr nz,monta_la_fase_p2		;9325
	ld de,0e1cch		;9327   ; lo guardado del primer jugador en las salas
	ld a,(hl)			;932a   ; 1, el primer jugador sigue una partida a medias
	and a			;932b
	jr nz,monta_la_fase_p6		;932c
	ld iy,0e1afh		;932e   ; el nivel del primer jugador
	ld hl,0e1bah		;9332   ; la fase del primero, para la dificultad
	call sube_la_dificultad		;9335   ; Cada cuatro fases
	ld de,0e1ech		;9338   ; los enemigos que le faltan al primero, y lo de las vasijas
	jr monta_la_fase_p5		;933b
monta_la_fase_p2:
	ld ix,0e1b7h		;933d   ; sus vasijas rotas
	ld de,0e1ech		;9341   ; los enemigos que le faltan al primero, y lo de las vasijas
	push de			;9344
	ld a,(hl)			;9345
	and a			;9346
	jp z,monta_la_fase_p3		;9347
	ld (hl),000h		;934a
	ld hl,00600h		;934c
	jr monta_la_fase_p9		;934f
monta_la_fase_p3:
	ld iy,0e1afh		;9351   ; el nivel del primer jugador
	ld hl,0e1bah		;9355   ; la fase del primero, para la dificultad
	call sube_la_dificultad		;9358   ; Cada cuatro fases
	jp monta_la_fase_p12		;935b
monta_la_fase_p4:
	ld a,(0e1b0h)		;935e   ; el nivel del segundo jugador
	ld (0e1ach),a		;9361   ; el nivel elegido, de 1 a 3
	ld hl,0e1beh		;9364   ; 1, el segundo jugador sigue una partida a medias
	ld a,(0e1bdh)		;9367   ; la fase del segundo jugador, en dos cifras
	and 001h		;936a
	cp 001h		;936c
	jr nz,monta_la_fase_p8		;936e
	ld de,0e20ch		;9370   ; lo guardado del segundo jugador en las salas
	ld a,(hl)			;9373   ; 1, el segundo jugador sigue una partida a medias
	and a			;9374
	jr nz,monta_la_fase_p6		;9375
	ld iy,0e1b0h		;9377   ; el nivel del segundo jugador
	ld hl,0e1c2h		;937b   ; la fase del segundo, para la dificultad
	call sube_la_dificultad		;937e   ; Cada cuatro fases
	ld de,0e22ch		;9381   ; los enemigos que le faltan al segundo, y lo de las vasijas
monta_la_fase_p5:
	call quita_dos_enemigos		;9384   ; Salvo que empiece
	jr monta_la_fase_p7		;9387
monta_la_fase_p6:
	ld (hl),000h		;9389
	ld hl,06510h		;938b   ; los colores de los caracteres, tercio 1
	call quita_dos_enemigos_p2		;938e
monta_la_fase_p7:
	ld de,0b22ah		;9391
	call pinta_la_barra		;9394   ; DE, los caracteres
	call pinta_la_sala_1		;9397   ; la primera
	call pone_el_tiempo		;939a   ; a 999
	ld a,001h		;939d
	ld (0e171h),a		;939f   ; 1, la fase de las salas; 0, la de las vasijas
	ld a,080h		;93a2
	ld (0e111h),a		;93a4   ; la linea del maestro
	ld a,001h		;93a7   ; el maestro
	call busca_la_ficha		;93a9   ; La de la cosa A
	ld (ix+00bh),001h		;93ac   ; el sprite 2: su color
	ld (ix+019h),001h		;93b0   ; el sprite 4: su color
	jp monta_la_fase_p14		;93b4
monta_la_fase_p8:
	ld ix,0e1bfh		;93b7   ; sus vasijas rotas
	ld de,0e22ch		;93bb   ; los enemigos que le faltan al segundo, y lo de las vasijas
	push de			;93be
	ld a,(hl)			;93bf
	and a			;93c0
	jr z,monta_la_fase_p11		;93c1
	ld (hl),000h		;93c3
	ld hl,02600h		;93c5   ; los colores de los caracteres, tercio 1
monta_la_fase_p9:
	ld (0e0f5h),hl		;93c8   ; para pasar una direccion de un registro a otro
	ld hl,05880h		;93cb   ; fila 4, columna 0
	ld (0e0f7h),hl		;93ce   ; para guardar otra
	call guarda_la_pantalla_p1		;93d1
	ld hl,(0e0f5h)		;93d4   ; para pasar una direccion de un registro a otro
	ld de,006c0h		;93d7
	add hl,de			;93da
	ld (0e0f5h),hl		;93db   ; para pasar una direccion de un registro a otro
	call guarda_la_pantalla_p1		;93de
	ld a,(ix+000h)		;93e1   ; 1, escondido
	ld (0e17ah),a		;93e4   ; las vasijas rotas
	pop de			;93e7
	call escribe_lo_que_le_queda		;93e8   ; enemigos y maestros
	push de			;93eb
	pop hl			;93ec
	ld bc,00005h		;93ed
	ld de,0e17eh		;93f0   ; 1, no hay trozo de llave a la vista
	ldir		;93f3   ; 5 bytes
	ld bc,00006h		;93f5
	ld de,0e198h		;93f8   ; donde va la llave: direccion en la pantalla, linea y columna
	ldir		;93fb   ; 6 bytes
	ld a,(0e17fh)		;93fd   ; que trozo de llave toca: 20h, 21h o 22h; 23h, ya estan los tres
	cp 023h		;9400   ; ¿ya estan los tres trozos?
	jp p,monta_la_fase_p10		;9402
	push hl			;9405
	call busca_la_ficha		;9406   ; La de la cosa A
	ld de,(0e0f5h)		;9409   ; para pasar una direccion de un registro a otro
	pop hl			;940d
	ld bc,00003h		;940e
	ldir		;9411   ; 3 bytes
monta_la_fase_p10:
	call monta_la_fase_de_las_vasijas_p1		;9413
	jr monta_la_fase_p14		;9416
monta_la_fase_p11:
	ld iy,0e1b0h		;9418   ; el nivel del segundo jugador
	ld hl,0e1c2h		;941c   ; la fase del segundo, para la dificultad
	call sube_la_dificultad		;941f   ; Cada cuatro fases
monta_la_fase_p12:
	pop de			;9422
	ld hl,0580bh		;9423   ; fila 0, columna 11
	ld b,002h		;9426
	call escribe_B_caracteres		;9428   ; de DE a la direccion HL
	inc de			;942b
	inc de			;942c
	call quita_dos_enemigos_p4		;942d
	call elige_la_llave		;9430   ; por la columna del maestro: es lo unico al azar
	call monta_la_fase_de_las_vasijas		;9433   ; paredes, vasijas, llave y barra
	ld b,004h		;9436
monta_la_fase_p13:
	push bc			;9438
	ld de,0000dh		;9439
	ld bc,00201h		;943c
	call resta_uno		;943f   ; Tambien sobre la pantalla
	pop bc			;9442
	djnz monta_la_fase_p13		;9443
monta_la_fase_p14:
	ld a,007h		;9445
	ld bc,00604h		;9447
	call pone_un_dato_a_B_fichas		;944a   ; C, el color
	ld a,009h		;944d
	ld bc,00206h		;944f
	call pone_un_dato_a_B_fichas		;9452   ; C, el color
	ld a,002h		;9455
	ld (0e138h),a		;9457   ; los golpes que le quedan al primero
	ld (0e139h),a		;945a   ; los golpes que le quedan al segundo
	ld (0e13ah),a		;945d   ; los golpes que le quedan al tercero
	ret			;9460
escribe_lo_que_le_queda:		; enemigos y maestros
	inc de			;9461   ; detras de las dos cifras de la fase
	inc de			;9462
	call quita_dos_enemigos_p3		;9463
	call quita_un_maestro		;9466
	dec de			;9469
	call guarda_lo_que_le_queda_p1		;946a
	ret			;946d
sube_la_dificultad:		; Cada cuatro fases
	inc (hl)			;946e
	ld bc,0050fh		;946f
	ld de,096c1h		;9472   ; dificultad
	ld a,004h		;9475
sube_la_dificultad_p1:
	cp (hl)			;9477   ; ¿en que grupo de cuatro fases va?
	jp p,sube_la_dificultad_p2		;9478
	add a,004h		;947b
	inc de			;947d   ; la siguiente velocidad
	dec c			;947e
	dec c			;947f
	djnz sube_la_dificultad_p1		;9480
sube_la_dificultad_p2:
	ld b,001h		;9482
	cp 004h		;9484
	jr z,sube_la_dificultad_p3		;9486
	inc b			;9488   ; la dificultad de verdad, de 1 a 3
	cp 008h		;9489
	jr z,sube_la_dificultad_p3		;948b
	inc b			;948d
sube_la_dificultad_p3:
	ld a,b			;948e
	ld (0e1ach),a		;948f   ; el nivel elegido, de 1 a 3
	ld (iy+000h),a		;9492
	ld a,(de)			;9495
	ld (0e261h),a		;9496   ; cada cuanto se mira la palanca
	ld a,c			;9499
	ld (0e260h),a		;949a   ; cada cuanto se mueven los enemigos
	ret			;949d
quita_dos_enemigos:		; Salvo que empiece
	push de			;949e
	ld hl,0580bh		;949f   ; fila 0, columna 11
	ld b,002h		;94a2
	call escribe_B_caracteres		;94a4   ; de DE a la direccion HL
	dec de			;94a7
	ld a,(de)			;94a8
	cp 030h		;94a9
	jr nz,quita_dos_enemigos_p1		;94ab
	dec de			;94ad
	ld a,(de)			;94ae
	cp 032h		;94af
	jr nz,quita_dos_enemigos_p1		;94b1
	pop de			;94b3
	ret			;94b4
quita_dos_enemigos_p1:
	ld bc,00102h		;94b5   ; en la decena del marcador: cada fase, mas enemigos
	ld de,0000dh		;94b8
	call suma_puntos		;94bb   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	pop de			;94be
	ld hl,0180bh		;94bf   ; fila 0, columna 11
	call lee_un_caracter		;94c2   ; el que hay en HL, en la pantalla
	ld (de),a			;94c5
	inc de			;94c6
	call lee_el_siguiente		;94c7   ; sin volver a decir donde
	ld (de),a			;94ca
	inc de			;94cb
	inc de			;94cc
	inc de			;94cd
	call quita_dos_enemigos_p4		;94ce
	ld hl,06510h		;94d1   ; los colores de los caracteres, tercio 1
	ld b,020h		;94d4
	ld a,01fh		;94d6
	call repite_un_byte		;94d8   ; B veces A, desde HL
	ld hl,096c7h		;94db   ; barra llena
	ld de,0e18ah		;94de   ; los pasos de sala que faltan para gastar una raya
	ld bc,00005h		;94e1
	ldir		;94e4   ; 5 bytes
	ret			;94e6
quita_dos_enemigos_p2:
	ld b,020h		;94e7
	call escribe_B_caracteres		;94e9   ; de DE a la direccion HL
	call escribe_lo_que_le_queda		;94ec   ; enemigos y maestros
	ld h,d			;94ef
	ld l,e			;94f0
	ld de,0e18ah		;94f1   ; los pasos de sala que faltan para gastar una raya
	ld bc,00009h		;94f4
	ldir		;94f7   ; 9 bytes
	ret			;94f9
quita_dos_enemigos_p3:
	ld hl,0580bh		;94fa   ; fila 0, columna 11
	ld b,002h		;94fd
	call escribe_B_caracteres		;94ff   ; de DE a la direccion HL
quita_dos_enemigos_p4:
	ld hl,0584bh		;9502   ; fila 2, columna 11
	ld b,001h		;9505
	call escribe_B_caracteres		;9507   ; de DE a la direccion HL
	ret			;950a
lee_B_caracteres:		; de la pantalla, que hace de memoria
	call 00050h		;950b   ; BIOS SETRD - Enables VDP to read
lee_B_caracteres_p1:
	call lee_el_siguiente		;950e   ; sin volver a decir donde
	ld (de),a			;9511
	inc de			;9512
	djnz lee_B_caracteres_p1		;9513
	ret			;9515
guarda_la_pantalla:		; La de quien deja de jugar, en la parte de la VRAM que no se ve
	ld (0e0f7h),hl		;9516   ; para guardar otra
	ld hl,01880h		;9519   ; fila 4, columna 0
	ld (0e0f5h),hl		;951c   ; para pasar una direccion de un registro a otro
guarda_la_pantalla_p1:
	ld de,00140h		;951f
guarda_la_pantalla_p2:
	ld hl,(0e0f5h)		;9522   ; para pasar una direccion de un registro a otro
	call lee_un_caracter		;9525   ; un caracter de la pantalla
	inc hl			;9528
	ld (0e0f5h),hl		;9529   ; para pasar una direccion de un registro a otro
	ld hl,(0e0f7h)		;952c   ; para guardar otra
	call apunta_a_la_VRAM		;952f   ; HL, sin tocar A
	call al_chip_de_video		;9532   ; a la parte que no se ve
	inc hl			;9535
	ld (0e0f7h),hl		;9536   ; para guardar otra
	dec de			;9539
	ld a,d			;953a
	or e			;953b
	jr nz,guarda_la_pantalla_p2		;953c
	ret			;953e
elige_la_llave:		; por la columna del maestro: es lo unico al azar
	ld hl,0b1d2h		;953f
	ld (0e196h),hl		;9542   ; donde estan las vasijas de esta fase
	ld hl,0b236h		;9545
	ld b,002h		;9548
	ld a,(0e110h)		;954a   ; la columna del maestro
	add a,c			;954d
	and 00fh		;954e   ; la columna del maestro y lo que lleve la interrupcion... tres casos
	ld c,a			;9550
	ld a,004h		;9551
elige_la_llave_p1:
	cp c			;9553
	jp m,elige_la_llave_p2		;9554
	add a,004h		;9557
	ld de,00004h		;9559   ; la siguiente de las tres
	add hl,de			;955c
	djnz elige_la_llave_p1		;955d
elige_la_llave_p2:
	ld de,0e198h		;955f   ; donde va la llave: direccion en la pantalla, linea y columna
	ld b,004h		;9562
elige_la_llave_p3:
	ld a,(hl)			;9564
	ld (de),a			;9565
	inc hl			;9566
	inc de			;9567
	djnz elige_la_llave_p3		;9568
	ld a,(ix+001h)		;956a   ; su linea
	cp 010h		;956d
	jr nz,elige_la_llave_p4		;956f
	dec (ix+001h)		;9571   ; su linea
elige_la_llave_p4:
	ld a,(ix+001h)		;9574   ; su linea
	ld (0e19dh),a		;9577   ; cuantas vasijas hay en cada una de las cuatro franjas: 7, y una mas cada vez, hasta 15
	inc (ix+001h)		;957a   ; su linea
	ret			;957d
pierde_un_maestro:		; y le toca al otro, si juegan dos
	ld a,(0e1adh)		;957e   ; 1, juegan dos
	and a			;9581
	jr z,pierde_un_maestro_p1		;9582
	ld a,(0e1aeh)		;9584   ; 1, le toca al segundo
	and a			;9587
	jr z,pierde_un_maestro_p6		;9588
	xor a			;958a
	ld (0e1aeh),a		;958b   ; 1, le toca al segundo
pierde_un_maestro_p1:
	ld a,(0e1b9h)		;958e   ; 1, el primer jugador ha perdido
	and a			;9591
	jr nz,pierde_un_maestro_p2		;9592
	call queda_el_ultimo		;9594
	jr nz,pierde_un_maestro_p3		;9597
	call game_over		;9599
	ld a,001h		;959c
	ld (0e1b9h),a		;959e   ; 1, el primer jugador ha perdido
pierde_un_maestro_p2:
	ld a,(0e1c1h)		;95a1   ; 1, el segundo jugador ha perdido
	and a			;95a4
	jp z,pierde_un_maestro_p13		;95a5
	jp espera_una_tecla		;95a8
pierde_un_maestro_p3:
	ld a,(0e1c1h)		;95ab   ; 1, el segundo jugador ha perdido
	and a			;95ae
	jr z,pierde_un_maestro_p4		;95af
	ld a,001h		;95b1
	ld (0e1aeh),a		;95b3   ; 1, le toca al segundo
pierde_un_maestro_p4:
	ld a,001h		;95b6
	ld (0e1b6h),a		;95b8   ; 1, el primer jugador sigue una partida a medias
	ld a,(0e1b5h)		;95bb   ; la fase del primer jugador, en dos cifras
	and 001h		;95be
	cp 001h		;95c0
	jr nz,pierde_un_maestro_p5		;95c2
	ld de,0e1cch		;95c4   ; lo guardado del primer jugador en las salas
	jr pierde_un_maestro_p10		;95c7
pierde_un_maestro_p5:
	ld hl,04600h		;95c9   ; en los dibujos de los caracteres, tercio 1
	call guarda_la_pantalla		;95cc   ; La de quien deja de jugar, en la parte de la VRAM que no se ve
	ld hl,04e00h		;95cf   ; en los dibujos de los caracteres, tercio 2
	ld (0e0f7h),hl		;95d2   ; para guardar otra
	call guarda_la_pantalla_p1		;95d5
	ld a,(0e17ah)		;95d8   ; las vasijas rotas
	ld (0e1b7h),a		;95db   ; sus vasijas rotas
	ld de,0e1eeh		;95de   ; los enemigos que le faltan al primero, y lo de las vasijas
	jr pierde_un_maestro_p12		;95e1
pierde_un_maestro_p6:
	ld a,001h		;95e3
	ld (0e1aeh),a		;95e5   ; 1, le toca al segundo
	ld a,(0e1c1h)		;95e8   ; 1, el segundo jugador ha perdido
	and a			;95eb
	jr nz,pierde_un_maestro_p7		;95ec
	call queda_el_ultimo		;95ee
	jr nz,pierde_un_maestro_p8		;95f1
	call game_over		;95f3
	ld a,001h		;95f6
	ld (0e1c1h),a		;95f8   ; 1, el segundo jugador ha perdido
pierde_un_maestro_p7:
	ld a,(0e1b9h)		;95fb   ; 1, el primer jugador ha perdido
	and a			;95fe
	jr z,pierde_un_maestro_p13		;95ff
	jp espera_una_tecla		;9601
pierde_un_maestro_p8:
	ld a,(0e1b9h)		;9604   ; 1, el primer jugador ha perdido
	and a			;9607
	jr z,pierde_un_maestro_p9		;9608
	xor a			;960a
	ld (0e1aeh),a		;960b   ; 1, le toca al segundo
pierde_un_maestro_p9:
	ld a,001h		;960e
	ld (0e1beh),a		;9610   ; 1, el segundo jugador sigue una partida a medias
	ld a,(0e1bdh)		;9613   ; la fase del segundo jugador, en dos cifras
	and 001h		;9616
	cp 001h		;9618
	jr nz,pierde_un_maestro_p11		;961a
	ld de,0e20ch		;961c   ; lo guardado del segundo jugador en las salas
pierde_un_maestro_p10:
	ld b,020h		;961f
	ld hl,02510h		;9621   ; los colores de los caracteres, tercio 1
	call lee_B_caracteres		;9624   ; de la pantalla, que hace de memoria
	inc de			;9627
	inc de			;9628
	call guarda_lo_que_le_queda		;9629   ; enemigos y maestros
	ld hl,0e18ah		;962c   ; los pasos de sala que faltan para gastar una raya
	ld bc,00009h		;962f
	ldir		;9632   ; 9 bytes
	jr pierde_un_maestro_p13		;9634
pierde_un_maestro_p11:
	ld hl,06600h		;9636   ; los colores de los caracteres, tercio 1
	call guarda_la_pantalla		;9639   ; La de quien deja de jugar, en la parte de la VRAM que no se ve
	ld hl,06e00h		;963c   ; los colores de los caracteres, tercio 2
	ld (0e0f7h),hl		;963f   ; para guardar otra
	call guarda_la_pantalla_p1		;9642
	ld a,(0e17ah)		;9645   ; las vasijas rotas
	ld (0e1bfh),a		;9648   ; sus vasijas rotas
	ld de,0e22eh		;964b   ; los enemigos que le faltan al segundo, y lo de las vasijas
pierde_un_maestro_p12:
	call guarda_lo_que_le_queda		;964e   ; enemigos y maestros
	ld bc,00005h		;9651
	ld hl,0e17eh		;9654   ; 1, no hay trozo de llave a la vista
	ldir		;9657   ; 5 bytes
	ld bc,00006h		;9659
	ld hl,0e198h		;965c   ; donde va la llave: direccion en la pantalla, linea y columna
	ldir		;965f   ; 6 bytes
	ld a,(0e17fh)		;9661   ; que trozo de llave toca: 20h, 21h o 22h; 23h, ya estan los tres
	cp 023h		;9664   ; ¿ya estan los tres trozos?
	jp p,pierde_un_maestro_p13		;9666
	push de			;9669
	call busca_la_ficha		;966a   ; La de la cosa A
	pop de			;966d
	ld bc,00003h		;966e
	ldir		;9671   ; 3 bytes
pierde_un_maestro_p13:
	call cambia_de_fase		;9673   ; Apunta lo del que jugaba, y ensena de quien es el turno
	ret			;9676
guarda_lo_que_le_queda:		; enemigos y maestros
	ld hl,0180bh		;9677   ; fila 0, columna 11
	ld b,002h		;967a
	call lee_B_caracteres		;967c   ; de la pantalla, que hace de memoria
guarda_lo_que_le_queda_p1:
	ld hl,0184bh		;967f   ; fila 2, columna 11
	ld b,001h		;9682
	call lee_B_caracteres		;9684   ; de la pantalla, que hace de memoria
	ret			;9687
queda_el_ultimo:
	ld hl,0184bh		;9688   ; fila 2, columna 11
	call lee_un_caracter		;968b   ; el que hay en HL, en la pantalla
	cp 031h		;968e
	ret			;9690
game_over:
	call esconde_todo		;9691   ; las veinte fichas
	ld hl,0596ah		;9694   ; fila 11, columna 10
	ld de,0b21eh		;9697
	ld b,00ch		;969a
	call escribe_B_caracteres		;969c   ; de DE a la direccion HL
	ld hl,001ffh		;969f
	call espera		;96a2   ; HL vueltas de 255
	ret			;96a5
espera_una_tecla:
	ld b,009h		;96a6
espera_una_tecla_p1:
	ld c,000h		;96a8
espera_una_tecla_p2:
	push bc			;96aa
	ld b,008h		;96ab
	call lee_una_fila_del_teclado		;96ad   ; la fila C
espera_una_tecla_p3:
	bit 0,a		;96b0
	jp z,menu_y_partida		;96b2
	srl a		;96b5   ; entre 2
	djnz espera_una_tecla_p3		;96b7
	pop bc			;96b9
	inc c			;96ba
	djnz espera_una_tecla_p2		;96bb
	ld b,009h		;96bd
	jr espera_una_tecla_p1		;96bf

; ----------------------------------------------------------------------
; DATOS dificultad: Seis cifras: cada cuanto se mueven los enemigos y cada
;   cuanto se mira la palanca
;   0x96c1..0x96c7  (6 bytes)
DATA_dificultad:
	defb 008h,008h,006h,006h,004h,004h	; 96c1

; ----------------------------------------------------------------------
; DATOS barra_llena: Como empieza la barra de la derecha
;   0x96c7..0x96cc  (5 bytes)
DATA_barra_llena:
	defb 004h,004h,008h,001h,004h	; 96c7

; ======================================================================
; CODIGO 0x96cc..0x9e06  (1850 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LO QUE VUELA =====
; ----------------------------------------------------------------------
mueve_la_estrella:		; En el nivel 3; la tira el segundo enemigo
	call nivel_elegido_de_1_a_3		;96cc   ; tanto si juega uno como si juegan dos
	cp 003h		;96cf
	ret nz			;96d1
	ld a,(0e104h)		;96d2   ; lo que falta para que el segundo tire una estrella
	and a			;96d5
	jr nz,mueve_la_estrella_p3		;96d6
	ld a,009h		;96d8   ; el segundo enemigo
	call busca_la_ficha		;96da   ; La de la cosa A
	ld iy,(0e0f5h)		;96dd   ; para pasar una direccion de un registro a otro
	ld (iy+000h),001h		;96e1   ; 1, escondido
	ld (iy+007h),001h		;96e5   ; el sprite 2: 1, escondido
	ld (iy+004h),006h		;96e9   ; su color
	ld (iy+00bh),006h		;96ed   ; el sprite 2: su color
	ld a,002h		;96f1
	ld (0e139h),a		;96f3   ; los golpes que le quedan al segundo
	xor a			;96f6
	ld (0e15fh),a		;96f7   ; 1, no hay estrella volando
	ld a,002h		;96fa
	ld (0e15ch),a		;96fc   ; lo que falta para mover la estrella
	ld (0e104h),a		;96ff   ; lo que falta para que el segundo tire una estrella
	ld a,010h		;9702   ; la estrella
	call busca_la_ficha		;9704   ; La de la cosa A
	ld (ix+000h),000h		;9707   ; 1, escondido
	ld a,(iy+008h)		;970b   ; el sprite 2: su linea
	ld (ix+001h),a		;970e   ; su linea
	ld a,(iy+009h)		;9711   ; el sprite 2: su columna
	ld (ix+002h),a		;9714   ; su columna
	ld (ix+004h),00ch		;9717   ; su color
	call a_que_lado_esta_el_maestro		;971b   ; de lo que vuela
	jp p,mueve_la_estrella_p1		;971e
	ld a,003h		;9721
	jr mueve_la_estrella_p2		;9723
mueve_la_estrella_p1:
	ld a,004h		;9725
mueve_la_estrella_p2:
	ld (0e15dh),a		;9727   ; hacia donde va la estrella
	ld (0e15eh),a		;972a   ; hacia donde la tiraron
	ret			;972d
mueve_la_estrella_p3:
	ld a,(0e15fh)		;972e   ; 1, no hay estrella volando
	and a			;9731
	ret nz			;9732
	ld hl,0e15ch		;9733   ; lo que falta para mover la estrella
	dec (hl)			;9736   ; lo que falta para mover la estrella
	ret nz			;9737
	ld (hl),002h		;9738   ; lo que falta para mover la estrella
	ld a,010h		;973a   ; la estrella
	call busca_la_ficha		;973c   ; La de la cosa A
	ld bc,01802h		;973f
	ld hl,0afb5h		;9742
	ld (0e0f5h),hl		;9745   ; para pasar una direccion de un registro a otro
	ld hl,0e15dh		;9748   ; hacia donde va la estrella
	ld a,(0e15eh)		;974b   ; hacia donde la tiraron
	ld (0e0f7h),a		;974e   ; para guardar otra
	xor a			;9751
	ld (0e160h),a		;9752   ; 1, se mira el cuchillo; 0, la estrella
	call mueve_lo_que_vuela		;9755   ; C y B, cada cuantos pasos piensa; HL, su rumbo
	ret			;9758
a_que_lado_esta_el_maestro:		; de lo que vuela
	ld a,(0e110h)		;9759   ; la columna del maestro
	srl a		;975c   ; entre 2
	ld d,(ix+002h)		;975e   ; su columna
	srl d		;9761   ; entre 2
	cp d			;9763
	ret			;9764
mueve_lo_que_vuela:		; C y B, cada cuantos pasos piensa; HL, su rumbo
	ld a,(ix+006h)		;9765   ; lo que falta para pensar otra vez
	and a			;9768   ; ¿sigue con el mismo rumbo?
	jr nz,mueve_lo_que_vuela_p8		;9769
	ld a,(hl)			;976b
	cp 003h		;976c
	jp m,mueve_lo_que_vuela_p7		;976e
	ld a,(hl)			;9771
	cp 003h		;9772
	jr z,mueve_lo_que_vuela_p1		;9774
	call a_que_lado_esta_el_maestro		;9776   ; de lo que vuela
	jp p,mueve_lo_que_vuela_p2		;9779
	jr mueve_lo_que_vuela_p7		;977c
mueve_lo_que_vuela_p1:
	call a_que_lado_esta_el_maestro		;977e   ; de lo que vuela
	jp p,mueve_lo_que_vuela_p7		;9781
mueve_lo_que_vuela_p2:
	ld a,(0e160h)		;9784   ; 1, se mira el cuchillo; 0, la estrella
	and a			;9787
	jr z,mueve_lo_que_vuela_p3		;9788
	ld a,(0e111h)		;978a   ; la linea del maestro
	jr mueve_lo_que_vuela_p4		;978d
mueve_lo_que_vuela_p3:
	ld a,(0e111h)		;978f   ; la linea del maestro
	add a,010h		;9792   ; 16 puntos mas abajo
mueve_lo_que_vuela_p4:
	srl a		;9794   ; entre 2
	ld d,(ix+001h)		;9796   ; su linea
	srl d		;9799   ; entre 2
	cp d			;979b
	jp m,mueve_lo_que_vuela_p5		;979c
	jr z,mueve_lo_que_vuela_p7		;979f
	ld a,002h		;97a1
	jr mueve_lo_que_vuela_p6		;97a3
mueve_lo_que_vuela_p5:
	ld a,001h		;97a5
mueve_lo_que_vuela_p6:
	ld (ix+006h),c		;97a7   ; lo que falta para pensar otra vez
	ld (hl),a			;97aa
	jr mueve_lo_que_vuela_p8		;97ab
mueve_lo_que_vuela_p7:
	ld (ix+006h),b		;97ad   ; lo que falta para pensar otra vez
	ld a,(0e0f7h)		;97b0   ; para guardar otra
	ld (hl),a			;97b3
mueve_lo_que_vuela_p8:
	dec (ix+006h)		;97b4   ; lo que falta para pensar otra vez
	ld de,(0e0f5h)		;97b7   ; para pasar una direccion de un registro a otro
	ld (0e0f5h),ix		;97bb   ; para pasar una direccion de un registro a otro
	ld iy,(0e0f5h)		;97bf   ; para pasar una direccion de un registro a otro
	inc iy		;97c3
	ld a,(hl)			;97c5
	cp 001h		;97c6
	jr z,mueve_lo_que_vuela_p9		;97c8
	cp 002h		;97ca
	jr z,mueve_lo_que_vuela_p10		;97cc
	cp 003h		;97ce
	jr z,mueve_lo_que_vuela_p11		;97d0
	jr mueve_lo_que_vuela_p12		;97d2
mueve_lo_que_vuela_p9:
	ld a,(ix+001h)		;97d4   ; su linea
	call mueve_lo_que_vuela_p13		;97d7
	ret			;97da
mueve_lo_que_vuela_p10:
	ld a,(ix+001h)		;97db   ; su linea
	call mueve_lo_que_vuela_p14		;97de
	ret			;97e1
mueve_lo_que_vuela_p11:
	ld a,(ix+002h)		;97e2   ; su columna
	inc iy		;97e5
	call mueve_lo_que_vuela_p13		;97e7
	ret			;97ea
mueve_lo_que_vuela_p12:
	ld a,(ix+002h)		;97eb   ; su columna
	inc iy		;97ee
	call mueve_lo_que_vuela_p14		;97f0
	ret			;97f3
mueve_lo_que_vuela_p13:
	sub 004h		;97f4
	jr mueve_lo_que_vuela_p15		;97f6
mueve_lo_que_vuela_p14:
	add a,004h		;97f8
mueve_lo_que_vuela_p15:
	ld (iy+000h),a		;97fa
	ld c,001h		;97fd
	ld a,(0e160h)		;97ff   ; 1, se mira el cuchillo; 0, la estrella
	and a			;9802
	jr z,mueve_lo_que_vuela_p16		;9803
	call mira_si_le_da_el_cuchillo		;9805   ; al maestro
	jr mueve_lo_que_vuela_p17		;9808
mueve_lo_que_vuela_p16:
	call mira_si_le_da		;980a   ; la estrella al maestro
mueve_lo_que_vuela_p17:
	ld a,(0e106h)		;980d   ; 1, el maestro sigue vivo
	and a			;9810
	ret z			;9811
	ld a,c			;9812
	and a			;9813
	jr nz,mueve_lo_que_vuela_p18		;9814
	ld a,(0e160h)		;9816   ; 1, se mira el cuchillo; 0, la estrella
	and a			;9819
	ret nz			;981a
	xor a			;981b
	ld (0e151h),a		;981c   ; 0, el segundo enemigo espera para salir
	ret			;981f
mueve_lo_que_vuela_p18:
	ld h,d			;9820
	ld l,e			;9821
	dec (ix+005h)		;9822   ; el paso de la zancada
	jr nz,mueve_lo_que_vuela_p19		;9825
	ld (ix+005h),002h		;9827   ; el paso de la zancada
	jr mueve_lo_que_vuela_p20		;982b
mueve_lo_que_vuela_p19:
	ld de,00021h		;982d
	add hl,de			;9830
mueve_lo_que_vuela_p20:
	ld a,(0e160h)		;9831   ; 1, se mira el cuchillo; 0, la estrella
	and a			;9834
	jr nz,mueve_lo_que_vuela_p21		;9835
	ld de,07fa0h		;9837
	call sube_un_dibujo		;983a   ; HL, el dibujo; DE, a donde
	call ruido_de_volar		;983d   ; voz B
	ret			;9840
mueve_lo_que_vuela_p21:
	ld a,(0e0f7h)		;9841   ; para guardar otra
	cp 003h		;9844
	jr z,mueve_lo_que_vuela_p22		;9846
	inc hl			;9848
	ld (0e0f5h),hl		;9849   ; para pasar una direccion de un registro a otro
	ld ix,(0e0f5h)		;984c   ; para pasar una direccion de un registro a otro
	ld hl,03f80h		;9850   ; el dibujo del sprite 60
	ld b,001h		;9853
	call sube_B_sprites_del_reves		;9855   ; mirando a la izquierda
	jr mueve_lo_que_vuela_p23		;9858
mueve_lo_que_vuela_p22:
	ld de,07f80h		;985a
	call sube_un_dibujo		;985d   ; HL, el dibujo; DE, a donde
mueve_lo_que_vuela_p23:
	ld de,0e282h		;9860   ; la voz C
	ld hl,0bfa2h		;9863
	call pone_un_sonido		;9866   ; Si no suena otro mas importante
	ret			;9869
mira_si_le_da:		; la estrella al maestro
	ld b,007h		;986a
	ld a,(0e111h)		;986c   ; la linea del maestro
	add a,00ah		;986f   ; 10 puntos mas abajo
mira_si_le_da_p1:
	cp (ix+001h)		;9871   ; ¿a su altura?
	jr z,mira_si_le_da_p2		;9874
	add a,002h		;9876
	djnz mira_si_le_da_p1		;9878
	jr mira_si_le_da_p4		;987a
mira_si_le_da_p2:
	ld b,007h		;987c
	ld a,(0e110h)		;987e   ; la columna del maestro
	sub 006h		;9881   ; 6 puntos mas a la izquierda
mira_si_le_da_p3:
	cp (ix+002h)		;9883   ; ¿encima?
	jp z,le_dan_al_maestro		;9886   ; solo la primera vez
	add a,002h		;9889
	djnz mira_si_le_da_p3		;988b
mira_si_le_da_p4:
	ld a,(ix+002h)		;988d   ; su columna
	cp 008h		;9890
	jr z,mira_si_le_da_p5		;9892
	cp 0e8h		;9894
	jr nz,mira_si_le_da_p6		;9896
mira_si_le_da_p5:
	ld c,000h		;9898
	ld (ix+000h),001h		;989a   ; 1, escondido
	ld a,001h		;989e
	ld (0e15fh),a		;98a0   ; 1, no hay estrella volando
	ret			;98a3
mira_si_le_da_p6:
	ld a,(hl)			;98a4
	cp 003h		;98a5
	jr nz,mira_si_le_da_p7		;98a7
	ld a,(ix+002h)		;98a9   ; su columna
	cp 030h		;98ac
	ret nz			;98ae
	jr mira_si_le_da_p8		;98af
mira_si_le_da_p7:
	ld a,(ix+002h)		;98b1   ; su columna
	cp 0c8h		;98b4
	ret nz			;98b6
mira_si_le_da_p8:
	ld (ix+004h),001h		;98b7   ; su color
	ret			;98bb
mueve_el_cuchillo:		; Desde el nivel 2; cruza la pantalla de lado a lado
	call nivel_elegido_de_1_a_3		;98bc   ; tanto si juega uno como si juegan dos
	cp 001h		;98bf
	ret z			;98c1
	ld a,(0e105h)		;98c2   ; 1, no hay cuchillo volando
	and a			;98c5
	jr z,mueve_el_cuchillo_p4		;98c6
	ld hl,0e164h		;98c8   ; lo que falta para que salga un cuchillo
	dec (hl)			;98cb   ; lo que falta para que salga un cuchillo
	ret nz			;98cc
	ld a,007h		;98cd   ; el primer enemigo
	call a_que_altura_esta		;98cf   ; el enemigo A: si esta entre dos filas, no
	jp m,mueve_el_cuchillo_p3		;98d2
	ld a,009h		;98d5   ; el segundo enemigo
	call a_que_altura_esta		;98d7   ; el enemigo A: si esta entre dos filas, no
	jp p,mueve_el_cuchillo_p3		;98da
	ld a,001h		;98dd   ; el maestro
	call a_que_altura_esta		;98df   ; el enemigo A: si esta entre dos filas, no
	jp p,mueve_el_cuchillo_p3		;98e2
	ld a,012h		;98e5   ; el cuchillo
	call busca_la_ficha		;98e7   ; La de la cosa A
	ld (ix+000h),000h		;98ea   ; 1, escondido
	ld a,(0e111h)		;98ee   ; la linea del maestro
	ld (ix+001h),a		;98f1   ; su linea
	ld a,(0e110h)		;98f4   ; la columna del maestro
	srl a		;98f7   ; entre 2
	cp 040h		;98f9
	jp m,mueve_el_cuchillo_p1		;98fb
	ld (ix+002h),008h		;98fe   ; su columna
	ld a,004h		;9902
	jr mueve_el_cuchillo_p2		;9904
mueve_el_cuchillo_p1:
	ld (ix+002h),0e0h		;9906   ; su columna
	ld a,003h		;990a
mueve_el_cuchillo_p2:
	ld (0e162h),a		;990c   ; hacia donde va el cuchillo
	ld (0e163h),a		;990f   ; hacia donde lo tiraron
	xor a			;9912
	ld (0e105h),a		;9913   ; 1, no hay cuchillo volando
	ld a,002h		;9916
	ld (0e161h),a		;9918   ; lo que falta para mover el cuchillo
	ret			;991b
mueve_el_cuchillo_p3:
	ld hl,0e164h		;991c   ; lo que falta para que salga un cuchillo
	ld (hl),001h		;991f   ; lo que falta para que salga un cuchillo
	ret			;9921
mueve_el_cuchillo_p4:
	ld hl,0e161h		;9922   ; lo que falta para mover el cuchillo
	dec (hl)			;9925   ; lo que falta para mover el cuchillo
	ret nz			;9926
	ld (hl),002h		;9927   ; lo que falta para mover el cuchillo
	ld a,012h		;9929   ; el cuchillo
	call busca_la_ficha		;992b   ; La de la cosa A
	ld bc,01f01h		;992e
	ld hl,0aff7h		;9931
	ld (0e0f5h),hl		;9934   ; para pasar una direccion de un registro a otro
	ld hl,0e162h		;9937   ; hacia donde va el cuchillo
	ld a,(0e163h)		;993a   ; hacia donde lo tiraron
	ld (0e0f7h),a		;993d   ; para guardar otra
	ld a,001h		;9940
	ld (0e160h),a		;9942   ; 1, se mira el cuchillo; 0, la estrella
	call mueve_lo_que_vuela		;9945   ; C y B, cada cuantos pasos piensa; HL, su rumbo
	ret			;9948
mira_si_le_da_el_cuchillo:		; al maestro
	ld b,005h		;9949
	ld a,(0e111h)		;994b   ; la linea del maestro
mira_si_le_da_el_cuchillo_p1:
	cp (ix+001h)		;994e   ; su linea
	jr z,mira_si_le_da_el_cuchillo_p2		;9951
	add a,002h		;9953
	djnz mira_si_le_da_el_cuchillo_p1		;9955
	jr mira_si_le_da_el_cuchillo_p4		;9957
mira_si_le_da_el_cuchillo_p2:
	ld b,008h		;9959
	ld a,(0e110h)		;995b   ; la columna del maestro
	sub 008h		;995e   ; 8 puntos mas a la izquierda
mira_si_le_da_el_cuchillo_p3:
	cp (ix+002h)		;9960   ; su columna
	jp z,le_dan_al_maestro		;9963   ; solo la primera vez
	add a,002h		;9966
	djnz mira_si_le_da_el_cuchillo_p3		;9968
mira_si_le_da_el_cuchillo_p4:
	ld a,(ix+002h)		;996a   ; su columna
	cp 008h		;996d
	jr z,mira_si_le_da_el_cuchillo_p5		;996f
	cp 0e8h		;9971
	ret nz			;9973
mira_si_le_da_el_cuchillo_p5:
	ld c,000h		;9974
	ld (ix+000h),001h		;9976   ; 1, escondido
	ld a,001h		;997a
	ld (0e105h),a		;997c   ; 1, no hay cuchillo volando
	ld a,030h		;997f
	ld (0e164h),a		;9981   ; lo que falta para que salga un cuchillo
	ret			;9984
cambia_el_orden_de_pintar:		; El chip solo ensena cuatro sprites por linea
	ld a,(0e16ch)		;9985   ; 1, se puede cambiar el orden
	and a			;9988
	ret z			;9989
	ld a,007h		;998a
	ld iy,0e165h		;998c   ; donde estan los dos enemigos
	ld b,002h		;9990
cambia_el_orden_de_pintar_p1:
	push bc			;9992
	push af			;9993
	call busca_la_ficha		;9994   ; La de la cosa A
	ld a,(ix+001h)		;9997   ; su linea
	ld (iy+000h),a		;999a
	ld a,(ix+002h)		;999d   ; su columna
	ld (iy+001h),a		;99a0
	inc iy		;99a3
	inc iy		;99a5
	pop af			;99a7
	add a,002h		;99a8
	pop bc			;99aa
	djnz cambia_el_orden_de_pintar_p1		;99ab
	call mira_si_estan_a_la_misma_altura		;99ad
	ret			;99b0
mira_si_estan_a_la_misma_altura:
	ld hl,0e166h		;99b1   ; donde estan los dos enemigos
	ld b,002h		;99b4
mira_si_estan_a_la_misma_altura_p1:
	ld a,(0e110h)		;99b6   ; la columna del maestro
	srl a		;99b9   ; entre 2
	srl (hl)		;99bb   ; donde estan los dos enemigos
	sub (hl)			;99bd   ; donde estan los dos enemigos
	jp m,mira_si_estan_a_la_misma_altura_p2		;99be
	cp 008h		;99c1
	jp p,mira_si_estan_a_la_misma_altura_p3		;99c3
	call mira_si_estan_a_la_misma_altura_p4		;99c6
	ret			;99c9
mira_si_estan_a_la_misma_altura_p2:
	cp 0f8h		;99ca
	jp m,mira_si_estan_a_la_misma_altura_p3		;99cc
	call mira_si_estan_a_la_misma_altura_p4		;99cf
	ret			;99d2
mira_si_estan_a_la_misma_altura_p3:
	inc hl			;99d3
	inc hl			;99d4
	djnz mira_si_estan_a_la_misma_altura_p1		;99d5
	ret			;99d7
mira_si_estan_a_la_misma_altura_p4:
	ld a,(0e16bh)		;99d8   ; 1, el orden de pintar esta cambiado
	and a			;99db
	call nz,orden_de_siempre		;99dc
	ld hl,0e165h		;99df   ; donde estan los dos enemigos
	ld a,(0e111h)		;99e2   ; la linea del maestro
	srl a		;99e5   ; entre 2
	srl (hl)		;99e7   ; donde estan los dos enemigos
	cp (hl)			;99e9   ; donde estan los dos enemigos
	jp p,mira_si_estan_a_la_misma_altura_p6		;99ea
	inc hl			;99ed
	inc hl			;99ee
	srl (hl)		;99ef
	cp (hl)			;99f1
	jp p,mira_si_estan_a_la_misma_altura_p5		;99f2
	ld hl,0e023h		;99f5   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	jr mira_si_estan_a_la_misma_altura_p8		;99f8
mira_si_estan_a_la_misma_altura_p5:
	ld hl,0e02dh		;99fa   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld (0e0fah),hl		;99fd   ; por que cosa se empieza a pintar: cambia cuando se juntan, para que no desaparezca siempre la misma
	call el_otro_orden		;9a00   ; los enemigos, delante
	ret			;9a03
mira_si_estan_a_la_misma_altura_p6:
	inc hl			;9a04
	inc hl			;9a05
	srl (hl)		;9a06
	cp (hl)			;9a08
	jp p,mira_si_estan_a_la_misma_altura_p7		;9a09
	ld hl,0e02dh		;9a0c   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	jr mira_si_estan_a_la_misma_altura_p8		;9a0f
mira_si_estan_a_la_misma_altura_p7:
	ld hl,0e000h		;9a11   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
mira_si_estan_a_la_misma_altura_p8:
	ld (0e0fah),hl		;9a14   ; por que cosa se empieza a pintar: cambia cuando se juntan, para que no desaparezca siempre la misma
	ret			;9a17
orden_de_siempre:
	xor a			;9a18
	ld (0e16bh),a		;9a19   ; 1, el orden de pintar esta cambiado
	ld hl,0e023h		;9a1c   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld ix,0e021h		;9a1f   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld b,003h		;9a23
	call el_otro_orden_p1		;9a25
	ret			;9a28
el_otro_orden:		; los enemigos, delante
	ld a,001h		;9a29
	ld (0e16bh),a		;9a2b   ; 1, el orden de pintar esta cambiado
	ld hl,0e02dh		;9a2e   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld ix,0e021h		;9a31   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld b,003h		;9a35
	call el_otro_orden_p1		;9a37
	ld hl,0e023h		;9a3a   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld ix,0e035h		;9a3d   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld b,001h		;9a41
	call el_otro_orden_p1		;9a43
	ret			;9a46
el_otro_orden_p1:
	and a			;9a47
el_otro_orden_p2:
	ld (ix+000h),l		;9a48   ; 1, escondido
	ld (ix+001h),h		;9a4b   ; su linea
	ld de,0000ah		;9a4e
	add hl,de			;9a51
	add ix,de		;9a52   ; la siguiente
	djnz el_otro_orden_p2		;9a54
	ret			;9a56
con_que_cosa_se_queda:		; El quinto sprite de la linea, segun el chip
	bit 6,a		;9a57   ; ¿habia mas de cuatro?
	jr nz,con_que_cosa_se_queda_p1		;9a59
	ld hl,0e000h		;9a5b   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	ld (0e0fah),hl		;9a5e   ; por que cosa se empieza a pintar: cambia cuando se juntan, para que no desaparezca siempre la misma
	ld a,001h		;9a61
	ld (0e16ch),a		;9a63   ; 1, se puede cambiar el orden
	ret			;9a66
con_que_cosa_se_queda_p1:
	and 01fh		;9a67   ; el numero del quinto sprite
	add a,001h		;9a69
	ld b,a			;9a6b
	ld ix,(0e0fah)		;9a6c   ; por que cosa se empieza a pintar: cambia cuando se juntan, para que no desaparezca siempre la misma
con_que_cosa_se_queda_p2:
	ld h,(ix+002h)		;9a70   ; su columna
	ld l,(ix+001h)		;9a73   ; su linea
	xor a			;9a76
	cp (hl)			;9a77   ; las escondidas no cuentan
	jr nz,con_que_cosa_se_queda_p3		;9a78
	dec b			;9a7a
	jr z,con_que_cosa_se_queda_p4		;9a7b
con_que_cosa_se_queda_p3:
	ld h,(ix+004h)		;9a7d   ; su color
	ld l,(ix+003h)		;9a80   ; su dibujo
	ld (0e0f5h),hl		;9a83   ; para pasar una direccion de un registro a otro
	ld ix,(0e0f5h)		;9a86   ; para pasar una direccion de un registro a otro
	jr con_que_cosa_se_queda_p2		;9a8a
con_que_cosa_se_queda_p4:
	ld (0e0fah),ix		;9a8c   ; por que cosa se empieza a pintar: cambia cuando se juntan, para que no desaparezca siempre la misma
	xor a			;9a90
	ld (0e16ch),a		;9a91   ; 1, se puede cambiar el orden
	ret			;9a94

; ----------------------------------------------------------------------
; ===== GOLPEAR VASIJAS =====
; ----------------------------------------------------------------------
puno_a_la_derecha:		; mira si hay una vasija
	call donde_cae_el_golpe		;9a95
	call lee_un_caracter		;9a98   ; el que hay en HL, en la pantalla
	cp 06dh		;9a9b   ; una vasija entera
	jr z,puno_a_la_derecha_p1		;9a9d
	cp 071h		;9a9f   ; una ya tocada
	jr z,segundo_golpe		;9aa1   ; se rompe
	ret			;9aa3
puno_a_la_derecha_p1:
	ld a,(0e110h)		;9aa4   ; la columna del maestro
	and 00fh		;9aa7   ; como cae entre dos caracteres
	cp 008h		;9aa9
	jr z,puno_a_la_derecha_p2		;9aab
	cp 00ah		;9aad
	jr z,puno_a_la_derecha_p2		;9aaf
	cp 00ch		;9ab1
	ret nz			;9ab3
puno_a_la_derecha_p2:
	ld a,(0e110h)		;9ab4   ; la columna del maestro
	add a,010h		;9ab7   ; 16 puntos mas a la derecha
primer_golpe:		; se agrieta
	call donde_cae_el_golpe_2		;9ab9   ; A, la columna
	ld a,071h		;9abc
	call pinta_la_vasija		;9abe   ; HL, donde
	call donde_van_sus_puntos		;9ac1   ; DE, segun a quien le toque
	ld bc,00105h		;9ac4   ; 5 en la cifra 1
	call suma_puntos		;9ac7   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	ret			;9aca
segundo_golpe:		; se rompe
	ld a,(0e110h)		;9acb   ; la columna del maestro
	and 00fh		;9ace   ; como cae entre dos caracteres
	cp 008h		;9ad0
	jr z,segundo_golpe_p1		;9ad2
	cp 00ah		;9ad4
	jr z,segundo_golpe_p1		;9ad6
	cp 00ch		;9ad8
	ret nz			;9ada
segundo_golpe_p1:
	ld a,(0e110h)		;9adb   ; la columna del maestro
	add a,010h		;9ade   ; 16 puntos mas a la derecha
segundo_golpe_p2:
	call donde_cae_el_golpe_2		;9ae0   ; A, la columna
empieza_a_romperse:		; y 200 puntos
	ld iy,0e175h		;9ae3   ; la vasija que se rompe: el paso, lo que falta y donde esta
	ld (iy+000h),001h		;9ae7
	ld (iy+001h),005h		;9aeb
	ld (iy+002h),l		;9aef
	ld (iy+003h),h		;9af2
	call donde_van_sus_puntos		;9af5   ; DE, segun a quien le toque
	ld bc,00201h		;9af8   ; 1 en la cifra 2
	call suma_puntos		;9afb   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	ret			;9afe
borra_la_vasija:		; cuatro caracteres
	call borra_la_vasija_p1		;9aff
	ld de,00020h		;9b02   ; un renglon de la pantalla
	add hl,de			;9b05
borra_la_vasija_p1:
	call apunta_a_la_VRAM		;9b06   ; HL, sin tocar A
	ld a,09eh		;9b09
	call pinta_dos_caracteres_p2		;9b0b
	call pinta_dos_caracteres_p2		;9b0e
	ret			;9b11
donde_cae_el_golpe:
	ld a,(0e110h)		;9b12   ; la columna del maestro
	add a,010h		;9b15   ; 16 puntos mas a la derecha
donde_cae_el_golpe_2:		; A, la columna
	ld (ix+002h),a		;9b17   ; su columna
	ld a,(0e111h)		;9b1a   ; la linea del maestro
	add a,004h		;9b1d   ; 4 puntos mas abajo
donde_cae_el_golpe_2_p1:
	ld iy,0e17ah		;9b1f   ; las vasijas rotas
	ld (iy+001h),a		;9b23
	call caracter_en_la_linea_A		;9b26   ; HL, la fila; A, la columna
	ld d,000h		;9b29
	nop			;9b2b   ; le da tiempo al chip de video
	ld e,a			;9b2c
	add hl,de			;9b2d
	ld a,(ix+002h)		;9b2e   ; su columna
	ld (iy+002h),a		;9b31
	ret			;9b34
puno_a_la_izquierda:		; mira si hay una vasija
	ld a,(0e110h)		;9b35   ; la columna del maestro
	sub 008h		;9b38   ; 8 puntos mas a la izquierda
	call donde_cae_el_golpe_2		;9b3a   ; A, la columna
	call lee_un_caracter		;9b3d   ; el que hay en HL, en la pantalla
	cp 06eh		;9b40
	jr z,puno_a_la_izquierda_p1		;9b42
	cp 072h		;9b44
	jr z,puno_a_la_izquierda_p2		;9b46
	cp 06dh		;9b48
	jr z,puno_a_la_izquierda_p3		;9b4a
	cp 071h		;9b4c
	jr z,puno_a_la_izquierda_p5		;9b4e
	ret			;9b50
puno_a_la_izquierda_p1:
	ld a,(0e110h)		;9b51   ; la columna del maestro
	and 00fh		;9b54   ; como cae entre dos caracteres
	cp 008h		;9b56
	ret nz			;9b58
	ld a,(0e110h)		;9b59   ; la columna del maestro
	sub 010h		;9b5c   ; 16 puntos mas a la izquierda
	call primer_golpe		;9b5e   ; se agrieta
	ret			;9b61
puno_a_la_izquierda_p2:
	ld a,(0e110h)		;9b62   ; la columna del maestro
	and 00fh		;9b65   ; como cae entre dos caracteres
	cp 008h		;9b67
	ret nz			;9b69
	ld a,(0e110h)		;9b6a   ; la columna del maestro
	sub 010h		;9b6d   ; 16 puntos mas a la izquierda
	call segundo_golpe_p2		;9b6f
	ret			;9b72
puno_a_la_izquierda_p3:
	ld a,(0e110h)		;9b73   ; la columna del maestro
	and 00fh		;9b76   ; como cae entre dos caracteres
	cp 006h		;9b78
	jr z,puno_a_la_izquierda_p4		;9b7a
	cp 004h		;9b7c
	ret nz			;9b7e
puno_a_la_izquierda_p4:
	ld a,(0e110h)		;9b7f   ; la columna del maestro
	sub 008h		;9b82   ; 8 puntos mas a la izquierda
	call primer_golpe		;9b84   ; se agrieta
	ret			;9b87
puno_a_la_izquierda_p5:
	ld a,(0e110h)		;9b88   ; la columna del maestro
	and 00fh		;9b8b   ; como cae entre dos caracteres
	cp 006h		;9b8d
	jr z,puno_a_la_izquierda_p6		;9b8f
	cp 004h		;9b91
	ret nz			;9b93
puno_a_la_izquierda_p6:
	ld a,(0e110h)		;9b94   ; la columna del maestro
	sub 008h		;9b97   ; 8 puntos mas a la izquierda
	call segundo_golpe_p2		;9b99
	ret			;9b9c
patada_a_la_derecha:		; mira si hay una vasija
	ld a,(0e110h)		;9b9d   ; la columna del maestro
	add a,018h		;9ba0   ; 24 puntos mas a la derecha
	ld (ix+002h),a		;9ba2   ; su columna
	ld a,(0e111h)		;9ba5   ; la linea del maestro
	add a,00ch		;9ba8   ; 12 puntos mas abajo
	call donde_cae_el_golpe_2_p1		;9baa
	call lee_un_caracter		;9bad   ; el que hay en HL, en la pantalla
	cp 075h		;9bb0
	jr z,patada_a_la_derecha_p1		;9bb2
	cp 079h		;9bb4
	jr z,patada_a_la_derecha_p4		;9bb6
	ret			;9bb8
patada_a_la_derecha_p1:
	ld a,(0e110h)		;9bb9   ; la columna del maestro
	and 00fh		;9bbc   ; como cae entre dos caracteres
	jr z,patada_a_la_derecha_p2		;9bbe
	cp 002h		;9bc0
	jr z,patada_a_la_derecha_p2		;9bc2
	cp 004h		;9bc4
	ret nz			;9bc6
patada_a_la_derecha_p2:
	ld a,(0e110h)		;9bc7   ; la columna del maestro
	add a,018h		;9bca   ; 24 puntos mas a la derecha
	ld (ix+002h),a		;9bcc   ; su columna
	ld a,(0e111h)		;9bcf   ; la linea del maestro
	add a,00ch		;9bd2   ; 12 puntos mas abajo
patada_a_la_derecha_p3:
	call donde_cae_el_golpe_2_p1		;9bd4
	ld a,079h		;9bd7
	call pinta_la_vasija		;9bd9   ; HL, donde
	call donde_van_sus_puntos		;9bdc   ; DE, segun a quien le toque
	ld bc,00105h		;9bdf   ; 5 en la cifra 1
	call suma_puntos		;9be2   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	ret			;9be5
patada_a_la_derecha_p4:
	ld a,(0e110h)		;9be6   ; la columna del maestro
	and 00fh		;9be9   ; como cae entre dos caracteres
	jr z,patada_a_la_derecha_p5		;9beb
	cp 002h		;9bed
	jr z,patada_a_la_derecha_p5		;9bef
	cp 004h		;9bf1
	ret nz			;9bf3
patada_a_la_derecha_p5:
	ld a,(0e110h)		;9bf4   ; la columna del maestro
	add a,018h		;9bf7   ; 24 puntos mas a la derecha
	ld (ix+002h),a		;9bf9   ; su columna
	ld a,(0e111h)		;9bfc   ; la linea del maestro
	add a,00ch		;9bff   ; 12 puntos mas abajo
patada_a_la_derecha_p6:
	call donde_cae_el_golpe_2_p1		;9c01
	call empieza_a_romperse		;9c04   ; y 200 puntos
	ret			;9c07
patada_a_la_izquierda:		; mira si hay una vasija
	ld a,(0e110h)		;9c08   ; la columna del maestro
	sub 010h		;9c0b   ; 16 puntos mas a la izquierda
	ld (ix+002h),a		;9c0d   ; su columna
	ld a,(0e111h)		;9c10   ; la linea del maestro
	add a,00ch		;9c13   ; 12 puntos mas abajo
	call donde_cae_el_golpe_2_p1		;9c15
	call lee_un_caracter		;9c18   ; el que hay en HL, en la pantalla
	cp 076h		;9c1b
	jr z,patada_a_la_izquierda_p1		;9c1d
	cp 07ah		;9c1f
	jr z,patada_a_la_izquierda_p2		;9c21
	cp 075h		;9c23
	jr z,patada_a_la_izquierda_p3		;9c25
	cp 079h		;9c27
	jr z,patada_a_la_izquierda_p5		;9c29
	ret			;9c2b
patada_a_la_izquierda_p1:
	ld a,(0e110h)		;9c2c   ; la columna del maestro
	and 00fh		;9c2f   ; como cae entre dos caracteres
	ret nz			;9c31
	ld a,(0e110h)		;9c32   ; la columna del maestro
	sub 018h		;9c35   ; 24 puntos mas a la izquierda
	ld (ix+002h),a		;9c37   ; su columna
	ld a,(0e111h)		;9c3a   ; la linea del maestro
	add a,00ch		;9c3d   ; 12 puntos mas abajo
	call patada_a_la_derecha_p3		;9c3f
	ret			;9c42
patada_a_la_izquierda_p2:
	ld a,(0e110h)		;9c43   ; la columna del maestro
	and 00fh		;9c46   ; como cae entre dos caracteres
	ret nz			;9c48
	ld a,(0e110h)		;9c49   ; la columna del maestro
	sub 018h		;9c4c   ; 24 puntos mas a la izquierda
	ld (ix+002h),a		;9c4e   ; su columna
	ld a,(0e111h)		;9c51   ; la linea del maestro
	add a,00ch		;9c54   ; 12 puntos mas abajo
	call patada_a_la_derecha_p6		;9c56
	ret			;9c59
patada_a_la_izquierda_p3:
	ld a,(0e110h)		;9c5a   ; la columna del maestro
	and 00fh		;9c5d   ; como cae entre dos caracteres
	cp 00ch		;9c5f
	jr z,patada_a_la_izquierda_p4		;9c61
	cp 00eh		;9c63
	ret nz			;9c65
patada_a_la_izquierda_p4:
	ld a,(0e110h)		;9c66   ; la columna del maestro
	sub 010h		;9c69   ; 16 puntos mas a la izquierda
	ld (ix+002h),a		;9c6b   ; su columna
	ld a,(0e111h)		;9c6e   ; la linea del maestro
	add a,00ch		;9c71   ; 12 puntos mas abajo
	call patada_a_la_derecha_p3		;9c73
	ret			;9c76
patada_a_la_izquierda_p5:
	ld a,(0e110h)		;9c77   ; la columna del maestro
	and 00fh		;9c7a   ; como cae entre dos caracteres
	cp 00ch		;9c7c
	jr z,patada_a_la_izquierda_p6		;9c7e
	cp 00eh		;9c80
	ret nz			;9c82
patada_a_la_izquierda_p6:
	ld a,(0e110h)		;9c83   ; la columna del maestro
	sub 010h		;9c86   ; 16 puntos mas a la izquierda
	ld (ix+002h),a		;9c88   ; su columna
	ld a,(0e111h)		;9c8b   ; la linea del maestro
	add a,00ch		;9c8e   ; 12 puntos mas abajo
	call patada_a_la_derecha_p6		;9c90
	ret			;9c93
coge_el_trozo:		; si el maestro esta encima
	ld a,(0e17eh)		;9c94   ; 1, no hay trozo de llave a la vista
	and a			;9c97
	ret nz			;9c98
	call ficha_del_trozo		;9c99   ; IY
	ld a,(0e111h)		;9c9c   ; la linea del maestro
	add a,00ch		;9c9f   ; 12 puntos mas abajo
	ld b,003h		;9ca1
coge_el_trozo_p1:
	cp (iy+001h)		;9ca3
	jr z,coge_el_trozo_p2		;9ca6
	add a,004h		;9ca8
	djnz coge_el_trozo_p1		;9caa
	jr coge_el_trozo_p5		;9cac
coge_el_trozo_p2:
	ld a,(0e110h)		;9cae   ; la columna del maestro
	sub 006h		;9cb1   ; 6 puntos mas a la izquierda
	ld b,007h		;9cb3
coge_el_trozo_p3:
	cp (iy+002h)		;9cb5
	jr z,coge_el_trozo_p4		;9cb8
	add a,002h		;9cba
	djnz coge_el_trozo_p3		;9cbc
	jr coge_el_trozo_p5		;9cbe
coge_el_trozo_p4:
	ld a,(0e111h)		;9cc0   ; la linea del maestro
	add a,010h		;9cc3   ; 16 puntos mas abajo
	ld (iy+001h),a		;9cc5
	ld a,(0e110h)		;9cc8   ; la columna del maestro
	ld (iy+002h),a		;9ccb
	jr coge_el_trozo_p6		;9cce
coge_el_trozo_p5:
	xor a			;9cd0
coge_el_trozo_p6:
	ld (0e182h),a		;9cd1   ; 1, lleva el trozo encima
	ret			;9cd4
ficha_del_trozo:		; IY
	push ix		;9cd5
	ld a,(0e17fh)		;9cd7   ; que trozo de llave toca: 20h, 21h o 22h; 23h, ya estan los tres
	call busca_la_ficha		;9cda   ; La de la cosa A
	ld iy,(0e0f5h)		;9cdd   ; para pasar una direccion de un registro a otro
	pop ix		;9ce1
	ret			;9ce3
se_escapa_el_trozo:		; En el nivel 3, el trozo da vueltas por la pantalla
	call nivel_elegido_de_1_a_3		;9ce4   ; tanto si juega uno como si juegan dos
	cp 003h		;9ce7
	ret nz			;9ce9
	ld a,(0e17eh)		;9cea   ; 1, no hay trozo de llave a la vista
	and a			;9ced
	ret nz			;9cee
	ld a,(0e182h)		;9cef   ; 1, lleva el trozo encima
	and a			;9cf2
	ret nz			;9cf3
	ld hl,0e181h		;9cf4   ; lo que falta para que se mueva el trozo
	dec (hl)			;9cf7   ; lo que falta para que se mueva el trozo
	ret nz			;9cf8
	ld (hl),004h		;9cf9   ; lo que falta para que se mueva el trozo
	call da_la_vuelta_en_las_esquinas		;9cfb   ; cinco sitios fijos
	call ficha_del_trozo		;9cfe   ; IY
	ld hl,09e06h		;9d01   ; por donde se escapa el trozo
	ld de,00005h		;9d04
	ld b,004h		;9d07
	ld a,(0e180h)		;9d09   ; hacia donde se escapa el trozo
	and 003h		;9d0c
se_escapa_el_trozo_p1:
	cp (hl)			;9d0e
	jr z,se_escapa_el_trozo_p2		;9d0f
	add hl,de			;9d11
	djnz se_escapa_el_trozo_p1		;9d12
	ret			;9d14
se_escapa_el_trozo_p2:
	ld a,(hl)			;9d15
	and 001h		;9d16
	jr nz,se_escapa_el_trozo_p3		;9d18
	inc iy		;9d1a
se_escapa_el_trozo_p3:
	inc iy		;9d1c
	ld a,(iy+000h)		;9d1e
	inc hl			;9d21
	cp (hl)			;9d22   ; ¿ha llegado a la esquina?
	jr z,se_escapa_el_trozo_p7		;9d23
	inc hl			;9d25
	cp (hl)			;9d26
	jr z,se_escapa_el_trozo_p8		;9d27
se_escapa_el_trozo_p4:
	ld a,(0e180h)		;9d29   ; hacia donde se escapa el trozo
	and 003h		;9d2c
	jr z,se_escapa_el_trozo_p5		;9d2e
	cp 003h		;9d30
	jr z,se_escapa_el_trozo_p5		;9d32
	ld a,(iy+000h)		;9d34
	add a,004h		;9d37
	jr se_escapa_el_trozo_p6		;9d39
se_escapa_el_trozo_p5:
	ld a,(iy+000h)		;9d3b
	sub 004h		;9d3e
se_escapa_el_trozo_p6:
	ld (iy+000h),a		;9d40
	ret			;9d43
se_escapa_el_trozo_p7:
	inc hl			;9d44
se_escapa_el_trozo_p8:
	call se_escapa_el_trozo_p4		;9d45
	ld a,(0e180h)		;9d48   ; hacia donde se escapa el trozo
	and 004h		;9d4b
	jr nz,se_escapa_el_trozo_p9		;9d4d
	inc hl			;9d4f
se_escapa_el_trozo_p9:
	inc hl			;9d50
	ld a,(hl)			;9d51
	ld (0e180h),a		;9d52   ; hacia donde se escapa el trozo
	ret			;9d55
da_la_vuelta_en_las_esquinas:		; cinco sitios fijos
	ld hl,09e1ah		;9d56   ; esquinas de la huida
	ld b,004h		;9d59
da_la_vuelta_en_las_esquinas_p1:
	ld a,(hl)			;9d5b
	cp (iy+001h)		;9d5c
	jr nz,da_la_vuelta_en_las_esquinas_p2		;9d5f
	inc hl			;9d61
	cp (iy+002h)		;9d62
	jr nz,da_la_vuelta_en_las_esquinas_p3		;9d65
	inc hl			;9d67
	ld a,(hl)			;9d68
	ld (0e180h),a		;9d69   ; hacia donde se escapa el trozo
	ret			;9d6c
da_la_vuelta_en_las_esquinas_p2:
	inc hl			;9d6d
da_la_vuelta_en_las_esquinas_p3:
	inc hl			;9d6e
	inc hl			;9d6f
	djnz da_la_vuelta_en_las_esquinas_p1		;9d70
	ret			;9d72
deja_el_trozo:		; Si esta justo en el hueco de la llave
	ld a,(0e17eh)		;9d73   ; 1, no hay trozo de llave a la vista
	and a			;9d76
	ret nz			;9d77
	ld de,0e279h		;9d78   ; la voz B
	ld hl,0bf85h		;9d7b
	call pone_un_sonido		;9d7e   ; Si no suena otro mas importante
	ld a,(0e17fh)		;9d81   ; que trozo de llave toca: 20h, 21h o 22h; 23h, ya estan los tres
	call busca_la_ficha		;9d84   ; La de la cosa A
	ld a,(0e19ah)		;9d87   ; donde va la llave: direccion en la pantalla, linea y columna
	cp (ix+001h)		;9d8a   ; su linea
	ret nz			;9d8d
	ld d,020h		;9d8e
	ld a,(0e19bh)		;9d90   ; donde va la llave: direccion en la pantalla, linea y columna
	ld e,a			;9d93
	ld b,003h		;9d94
deja_el_trozo_p1:
	ld a,(0e17fh)		;9d96   ; que trozo de llave toca: 20h, 21h o 22h; 23h, ya estan los tres
	cp d			;9d99
	jr z,deja_el_trozo_p2		;9d9a
	ld a,e			;9d9c
	add a,010h		;9d9d
	ld e,a			;9d9f
	inc d			;9da0
	djnz deja_el_trozo_p1		;9da1
	ret			;9da3
deja_el_trozo_p2:
	ld a,(ix+002h)		;9da4   ; su columna
	sub 002h		;9da7
	ld b,003h		;9da9
deja_el_trozo_p3:
	cp e			;9dab
	jr z,deja_el_trozo_p4		;9dac
	add a,002h		;9dae
	djnz deja_el_trozo_p3		;9db0
	ret			;9db2
deja_el_trozo_p4:
	ld hl,05800h		;9db3   ; fila 0, columna 0
	ld de,(0e198h)		;9db6   ; donde va la llave: direccion en la pantalla, linea y columna
	add hl,de			;9dba
	ld a,(0e17fh)		;9dbb   ; que trozo de llave toca: 20h, 21h o 22h; 23h, ya estan los tres
	ld c,089h		;9dbe
	ld e,020h		;9dc0
	ld b,003h		;9dc2
deja_el_trozo_p5:
	cp e			;9dc4
	jr z,trozo_puesto		;9dc5
	push af			;9dc7
	ld a,c			;9dc8
	add a,004h		;9dc9   ; los cuatro caracteres de ese trozo de llave
	ld c,a			;9dcb
	pop af			;9dcc
	inc hl			;9dcd   ; el siguiente hueco de la llave
	inc hl			;9dce
	inc e			;9dcf
	djnz deja_el_trozo_p5		;9dd0
	ret			;9dd2
trozo_puesto:
	inc a			;9dd3
	ld (0e17fh),a		;9dd4   ; que trozo de llave toca: 20h, 21h o 22h; 23h, ya estan los tres
	cp 023h		;9dd7
	jr nz,trozo_puesto_p1		;9dd9
	call trozo_puesto_p1		;9ddb
	call musica_de_fase_hecha_2		;9dde   ; las dos voces
	ld bc,00305h		;9de1
	jr trozo_puesto_p2		;9de4
trozo_puesto_p1:
	ld b,002h		;9de6
	ld a,c			;9de8
	call pinta_dos_renglones		;9de9   ; de B caracteres cada uno
	ld a,001h		;9dec
	ld (0e17eh),a		;9dee   ; 1, no hay trozo de llave a la vista
	ld (0e182h),a		;9df1   ; 1, lleva el trozo encima
	xor a			;9df4
	ld (0e17ah),a		;9df5   ; las vasijas rotas
	ld (ix+000h),001h		;9df8   ; 1, escondido
	ld bc,00205h		;9dfc   ; 5 en la cifra 2
trozo_puesto_p2:
	call donde_van_sus_puntos		;9dff   ; DE, segun a quien le toque
	call suma_puntos		;9e02   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	ret			;9e05

; ----------------------------------------------------------------------
; DATOS por_donde_se_escapa_el_trozo: Cuatro rumbos de cinco bytes: cual,
;   donde da la vuelta y hacia donde sigue
;   0x9e06..0x9e1a  (20 bytes)
DATA_por_donde_se_escapa_el_trozo:
	defb 000h,050h,00ch,003h,001h,002h,0a0h,0e4h,007h,005h,003h,090h,024h,004h,006h,001h	; 9e06  .P..........$...
	defb 060h,0ach,000h,002h	; 9e16

; ----------------------------------------------------------------------
; DATOS esquinas_de_la_huida: Cinco esquinas: linea, columna y rumbo
;   0x9e1a..0x9e29  (15 bytes)
DATA_esquinas_de_la_huida:
	defb 020h,008h,005h,020h,0e8h,001h,0b0h,008h,003h,0b0h,0e8h,007h,021h,000h,017h	; 9e1a   .. ........!..

; ======================================================================
; CODIGO 0x9e29..0xa899  (2672 bytes)
; ======================================================================


espera:		; HL vueltas de 255
	ld de,000ffh		;9e29
espera_p1:
	dec de			;9e2c
	ld a,e			;9e2d
	or d			;9e2e
	jr nz,espera_p1		;9e2f
	dec hl			;9e31
	ld a,l			;9e32
	or h			;9e33
	jr nz,espera		;9e34   ; HL vueltas de 255
	ret			;9e36

; ----------------------------------------------------------------------
; ===== PINTAR =====
; ----------------------------------------------------------------------
carga_los_dibujos_comprimidos:		; los caracteres, en un tercio
	ld ix,0b417h		;9e37
	ld iy,0b39ah		;9e3b
	ld a,(0b416h)		;9e3f
descomprime:		; Linea a linea: o es la de arriba repetida, o una nueva
	ld d,a			;9e42
	ld e,000h		;9e43
	call 00053h		;9e45   ; BIOS SETWRT - Enables VDP to write
descomprime_p1:
	ld h,000h		;9e48
descomprime_p2:
	ld a,e			;9e4a
	and 00fh		;9e4b
	ld c,(iy+000h)		;9e4d   ; la cifra alta: en que caracter; la baja, en que linea
	srl c		;9e50   ; en que caracter esta el siguiente hueco
	srl c		;9e52
	srl c		;9e54
	srl c		;9e56
	cp c			;9e58
	jr nz,descomprime_p4		;9e59
	ld a,(iy+000h)		;9e5b
	and 00fh		;9e5e
	cp h			;9e60
	jr nz,descomprime_p3		;9e61
	ld l,a			;9e63
	ld a,008h		;9e64
	sub l			;9e66
	ld b,a			;9e67
	call descomprime_p7		;9e68
	jr descomprime_p6		;9e6b
descomprime_p3:
	cp 008h		;9e6d
	jp m,descomprime_p4		;9e6f
	sub 007h		;9e72
	ld b,a			;9e74   ; las lineas que quedan, todas iguales
	call descomprime_p7		;9e75
	jr descomprime_p5		;9e78
descomprime_p4:
	ld b,001h		;9e7a
	call descomprime_p8		;9e7c
descomprime_p5:
	ld a,h			;9e7f
	cp 008h		;9e80   ; ¿8?
	jr nz,descomprime_p2		;9e82
descomprime_p6:
	inc e			;9e84
	ld a,e			;9e85
	cp d			;9e86
	jr nz,descomprime_p1		;9e87
	ret			;9e89
descomprime_p7:
	inc iy		;9e8a
descomprime_p8:
	ld a,(ix+000h)		;9e8c
descomprime_p9:
	call al_chip_de_video		;9e8f   ; un byte a la pantalla, por el puerto
	inc h			;9e92
	djnz descomprime_p9		;9e93
	inc ix		;9e95
	ret			;9e97
sube_A_caracteres:		; de ocho bytes
	ld h,d			;9e98
	ld l,e			;9e99
	call 00053h		;9e9a   ; BIOS SETWRT - Enables VDP to write
	ld a,(ix+000h)		;9e9d
	inc ix		;9ea0
sube_A_caracteres_p1:
	ld b,008h		;9ea2
	call sube_A_caracteres_p2		;9ea4
	dec a			;9ea7
	jr nz,sube_A_caracteres_p1		;9ea8
	ret			;9eaa
sube_A_caracteres_p2:
	ex af,af'			;9eab   ; lo guarda en los de repuesto
sube_A_caracteres_p3:
	ld a,(ix+000h)		;9eac
	call al_chip_de_video		;9eaf   ; un byte a la pantalla, por el puerto
	inc ix		;9eb2
	djnz sube_A_caracteres_p3		;9eb4
	ex af,af'			;9eb6   ; y lo recupera
	ret			;9eb7
carga_los_colores:		; en un tercio
	ld ix,0b77bh		;9eb8
	call 00053h		;9ebc   ; BIOS SETWRT - Enables VDP to write
carga_los_colores_p1:
	ld a,(ix+000h)		;9ebf
	cp 0ffh		;9ec2
	ret z			;9ec4
	ld b,a			;9ec5
	ld a,(ix+001h)		;9ec6
carga_los_colores_p2:
	call al_chip_de_video		;9ec9   ; un byte a la pantalla, por el puerto
	djnz carga_los_colores_p2		;9ecc
	ld de,00002h		;9ece
	add ix,de		;9ed1   ; la siguiente
	jr carga_los_colores_p1		;9ed3
descomprime_la_sala:		; A partir de HL
	call 00053h		;9ed5   ; BIOS SETWRT - Enables VDP to write
	ld a,(ix+000h)		;9ed8
descomprime_la_sala_p1:
	and a			;9edb
	jp p,descomprime_la_sala_p3		;9edc
	ld b,a			;9edf
	ld a,(ix+001h)		;9ee0
descomprime_la_sala_p2:
	call al_chip_de_video		;9ee3   ; un byte a la pantalla, por el puerto
	inc b			;9ee6
	jr nz,descomprime_la_sala_p2		;9ee7
	inc ix		;9ee9
	jr descomprime_la_sala_p4		;9eeb
descomprime_la_sala_p3:
	call al_chip_de_video		;9eed   ; un byte a la pantalla, por el puerto
descomprime_la_sala_p4:
	inc ix		;9ef0
	ld a,(ix+000h)		;9ef2
	cp 0ffh		;9ef5
	jr nz,descomprime_la_sala_p1		;9ef7
	ret			;9ef9
encadena_las_fichas:		; Cada cosa dice cual va detras
	and a			;9efa
encadena_las_fichas_p1:
	ld a,(hl)			;9efb
	ld (ix+000h),a		;9efc   ; que cosa es
	inc hl			;9eff
	ld (ix+001h),e		;9f00   ; donde esta su ficha, parte baja
	ld (ix+002h),d		;9f03   ; donde esta su ficha, parte alta
	push bc			;9f06
	push hl			;9f07
	ld (0e0f5h),ix		;9f08   ; para pasar una direccion de un registro a otro
	ld hl,(0e0f5h)		;9f0c   ; para pasar una direccion de un registro a otro
	ld bc,00005h		;9f0f
	add hl,bc			;9f12
	ld (ix+003h),l		;9f13   ; la siguiente, parte baja
	ld (ix+004h),h		;9f16   ; la siguiente, parte alta
	ld (0e0f5h),hl		;9f19   ; para pasar una direccion de un registro a otro
	ld ix,(0e0f5h)		;9f1c   ; para pasar una direccion de un registro a otro
	pop hl			;9f20
	ld bc,00007h		;9f21
	ldir		;9f24   ; 7 bytes
	pop bc			;9f26
	djnz encadena_las_fichas_p1		;9f27
	ld hl,0e000h		;9f29   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
	dec ix		;9f2c
	dec ix		;9f2e
	ld (ix+001h),h		;9f30   ; donde esta su ficha, parte baja
	ld (ix+000h),l		;9f33   ; que cosa es
	ret			;9f36
sube_los_sprites:		; Siguiendo la cadena
	ld hl,05c00h		;9f37   ; los atributos de los sprites
	call 00053h		;9f3a   ; BIOS SETWRT - Enables VDP to write
	ld c,001h		;9f3d
	ld hl,(0e0fah)		;9f3f   ; por que cosa se empieza a pintar: cambia cuando se juntan, para que no desaparezca siempre la misma
	ld (0e0f5h),hl		;9f42   ; para pasar una direccion de un registro a otro
sube_los_sprites_p1:
	ld ix,(0e0f5h)		;9f45   ; para pasar una direccion de un registro a otro
	ld e,(ix+001h)		;9f49   ; donde esta su ficha, parte baja
	ld d,(ix+002h)		;9f4c   ; donde esta su ficha, parte alta
	ld a,(de)			;9f4f
	cp 000h		;9f50
	jr nz,sube_los_sprites_p4		;9f52
sube_los_sprites_p2:
	ld b,004h		;9f54
	inc de			;9f56
sube_los_sprites_p3:
	ld a,(de)			;9f57
	call al_chip_de_video		;9f58   ; un byte a la pantalla, por el puerto
	inc de			;9f5b
	djnz sube_los_sprites_p3		;9f5c
sube_los_sprites_p4:
	ld l,(ix+003h)		;9f5e   ; la siguiente, parte baja
	ld h,(ix+004h)		;9f61   ; la siguiente, parte alta
	ld (0e0f5h),hl		;9f64   ; para pasar una direccion de un registro a otro
	ld de,(0e0fah)		;9f67   ; por que cosa se empieza a pintar: cambia cuando se juntan, para que no desaparezca siempre la misma
	ld a,d			;9f6b
	cp h			;9f6c
	jr nz,sube_los_sprites_p1		;9f6d
	ld a,e			;9f6f
	cp l			;9f70
	jr nz,sube_los_sprites_p1		;9f71
	dec c			;9f73
	ld a,c			;9f74
	ret nz			;9f75
	ld de,0b0b7h		;9f76
	jr sube_los_sprites_p2		;9f79
ensena_B_fichas:		; las hace visibles
	xor a			;9f7b
ensena_B_fichas_p1:
	ld a,(hl)			;9f7c
	cp 000h		;9f7d
	jr nz,ensena_B_fichas_p2		;9f7f
	ld (hl),001h		;9f81
ensena_B_fichas_p2:
	ld de,00007h		;9f83
	add hl,de			;9f86
	djnz ensena_B_fichas_p1		;9f87
	ret			;9f89
busca_la_ficha:		; La de la cosa A
	ld ix,0e000h		;9f8a   ; las cosas que se pintan, encadenadas: numero, donde esta su ficha y cual va detras
busca_la_ficha_p1:
	cp (ix+000h)		;9f8e   ; que cosa es
	jr z,busca_la_ficha_p2		;9f91
	ld de,00005h		;9f93   ; el siguiente: cinco bytes mas alla
	add ix,de		;9f96   ; la siguiente
	jr busca_la_ficha_p1		;9f98
busca_la_ficha_p2:
	ld l,(ix+001h)		;9f9a   ; donde esta su ficha, parte baja
	ld h,(ix+002h)		;9f9d   ; donde esta su ficha, parte alta
	ld (0e0f5h),hl		;9fa0   ; para pasar una direccion de un registro a otro
	ld ix,(0e0f5h)		;9fa3   ; para pasar una direccion de un registro a otro
	ret			;9fa7
llena_la_VRAM:		; HL bytes con A, desde DE
	ld de,04000h		;9fa8
llena_la_VRAM_p1:
	push af			;9fab
	push hl			;9fac
	ld h,d			;9fad
	ld l,e			;9fae
	call 00053h		;9faf   ; BIOS SETWRT - Enables VDP to write
	pop hl			;9fb2
llena_la_VRAM_p2:
	pop af			;9fb3
	call al_chip_de_video		;9fb4   ; un byte a la pantalla, por el puerto
	push af			;9fb7
	dec hl			;9fb8
	ld a,h			;9fb9
	or l			;9fba
	jr nz,llena_la_VRAM_p2		;9fbb
	pop af			;9fbd
	ret			;9fbe
lee_un_caracter:		; el que hay en HL, en la pantalla
	call 0004ah		;9fbf   ; BIOS RDVRM - Reads the content of VRAM
	ret			;9fc2
lee_el_siguiente:		; sin volver a decir donde
	push bc			;9fc3
	ld a,(00006h)		;9fc4   ; el puerto de leer, que dice la BIOS
	ld c,a			;9fc7
	in a,(c)		;9fc8   ; el chip pasa solo al siguiente
	pop bc			;9fca
	ret			;9fcb
sube_un_sprite_del_reves:		; Punto a punto
	ld de,00020h		;9fcc   ; un renglon de la pantalla
	add hl,de			;9fcf
	ld c,002h		;9fd0
sube_un_sprite_del_reves_p1:
	ld de,0fff0h		;9fd2   ; la otra mitad, primero: dieciseis atras
	add hl,de			;9fd5
	call apunta_a_la_VRAM		;9fd6   ; HL, sin tocar A
	ld b,010h		;9fd9
sube_un_sprite_del_reves_p2:
	xor a			;9fdb
	push af			;9fdc
	ld de,08001h		;9fdd
sube_un_sprite_del_reves_p3:
	ld a,(ix+000h)		;9fe0
	and d			;9fe3   ; un punto de un lado
	jr z,sube_un_sprite_del_reves_p4		;9fe4
	pop af			;9fe6
	or e			;9fe7   ; al otro
	push af			;9fe8
sube_un_sprite_del_reves_p4:
	sla e		;9fe9
	srl d		;9feb   ; entre 2
	jr nz,sube_un_sprite_del_reves_p3		;9fed
	pop af			;9fef
	call al_chip_de_video		;9ff0   ; un byte a la pantalla, por el puerto
	inc ix		;9ff3
	djnz sube_un_sprite_del_reves_p2		;9ff5
	dec c			;9ff7
	jr nz,sube_un_sprite_del_reves_p1		;9ff8
	ret			;9ffa
parpadea:		; B caracteres
	dec (iy+000h)		;9ffb   ; ¿toca?
	ret nz			;9ffe
	inc (iy+000h)		;9fff
	dec b			;a002
	ld a,(iy+001h)		;a003
	and a			;a006   ; encendido o apagado
	jr z,parpadea_p1		;a007
	ld c,(iy+002h)		;a009
	xor a			;a00c
	jr parpadea_p2		;a00d
parpadea_p1:
	ld c,(iy+003h)		;a00f
	ld a,001h		;a012
parpadea_p2:
	ld (iy+001h),a		;a014
	ld a,c			;a017
	ld hl,06000h		;a018   ; los colores de los caracteres, tercio 1
	add hl,de			;a01b
	call apunta_a_la_VRAM		;a01c   ; HL, sin tocar A
repite_un_color:
	call al_chip_de_video		;a01f   ; un byte a la pantalla, por el puerto
	djnz repite_un_color		;a022
	ret			;a024
al_chip_de_video:		; un byte a la pantalla, por el puerto
	push bc			;a025
	ld b,a			;a026
	ld a,(00007h)		;a027   ; por que puerto se le mandan datos al chip de video
	ld c,a			;a02a
	out (c),b		;a02b
	ld a,b			;a02d
	pop bc			;a02e
	ret			;a02f
suma_puntos:		; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	ld hl,01800h		;a030   ; fila 0, columna 0
	add hl,de			;a033
	ld a,006h		;a034
	sub b			;a036
	ld d,a			;a037
suma_puntos_p1:
	dec hl			;a038   ; hasta su cifra
	djnz suma_puntos_p1		;a039
	call lee_un_caracter		;a03b   ; el que hay en HL, en la pantalla
	ld b,c			;a03e
	call suma_a_una_cifra		;a03f   ; A, la cifra; E, lo que se lleva
	call escribe_la_cifra		;a042
	ld a,d			;a045
	and a			;a046
	ret z			;a047
	ld b,d			;a048
suma_puntos_p2:
	push bc			;a049
	ld a,e			;a04a   ; ¿se lleva una?
	and a			;a04b
	jr z,suma_puntos_p3		;a04c
	ld b,e			;a04e
	dec hl			;a04f
	call lee_un_caracter		;a050   ; el que hay en HL, en la pantalla
	call suma_a_una_cifra		;a053   ; A, la cifra; E, lo que se lleva
	call escribe_la_cifra		;a056
	pop bc			;a059
	djnz suma_puntos_p2		;a05a
	ret			;a05c
suma_puntos_p3:
	pop bc			;a05d
	ret			;a05e
suma_a_una_cifra:		; A, la cifra; E, lo que se lleva
	ld e,000h		;a05f
suma_a_una_cifra_p1:
	inc a			;a061
	cp 03ah		;a062   ; ¿pasa de nueve?
	jr nz,suma_a_una_cifra_p2		;a064
	inc e			;a066
	ld a,030h		;a067
suma_a_una_cifra_p2:
	djnz suma_a_una_cifra_p1		;a069
	ret			;a06b
escribe_la_cifra:
	push af			;a06c
	call 00053h		;a06d   ; BIOS SETWRT - Enables VDP to write
	pop af			;a070
	call al_chip_de_video		;a071   ; un byte a la pantalla, por el puerto
	ret			;a074
resta_uno:		; Tambien sobre la pantalla
	ld hl,01800h		;a075   ; fila 0, columna 0
	add hl,de			;a078
	ld c,b			;a079
resta_uno_p1:
	dec hl			;a07a
	call lee_un_caracter		;a07b   ; el que hay en HL, en la pantalla
	dec a			;a07e
	cp 02fh		;a07f   ; ¿menos de cero?
	jr nz,resta_uno_p3		;a081
	djnz resta_uno_p1		;a083
	ld b,c			;a085
	ld a,030h		;a086
resta_uno_p2:
	call escribe_la_cifra		;a088
	inc hl			;a08b
	djnz resta_uno_p2		;a08c
	ld c,000h		;a08e
	ret			;a090
resta_uno_p3:
	push af			;a091
	ld a,c			;a092
	inc a			;a093
	sub b			;a094
	ld b,a			;a095   ; cuantas hay que poner a nueve
	pop af			;a096
resta_uno_p4:
	call escribe_la_cifra		;a097
	ld a,039h		;a09a   ; las de la derecha, a nueve
	inc hl			;a09c
	djnz resta_uno_p4		;a09d
	ld b,c			;a09f
resta_uno_p5:
	dec hl			;a0a0
	djnz resta_uno_p5		;a0a1
	ld b,c			;a0a3
resta_uno_p6:
	call lee_un_caracter		;a0a4   ; el que hay en HL, en la pantalla
	cp 030h		;a0a7   ; ¿todo ceros?
	jr nz,resta_uno_p7		;a0a9
	inc hl			;a0ab
	djnz resta_uno_p6		;a0ac
	ld c,000h		;a0ae
	ret			;a0b0
resta_uno_p7:
	ld c,001h		;a0b1
	ret			;a0b3
escribe_los_letreros:		; HL: cuantos, y cada uno con su sitio y su largo
	ld b,(hl)			;a0b4   ; cuantos letreros
	inc hl			;a0b5
escribe_los_letreros_p1:
	push bc			;a0b6
	ld c,(hl)			;a0b7   ; donde
	inc hl			;a0b8
	ld b,(hl)			;a0b9
	push hl			;a0ba
	ld l,c			;a0bb
	ld h,b			;a0bc
	call 00053h		;a0bd   ; BIOS SETWRT - Enables VDP to write
	pop hl			;a0c0
	inc hl			;a0c1
	ld b,(hl)			;a0c2
	inc hl			;a0c3
escribe_los_letreros_p2:
	ld a,(hl)			;a0c4
	cp 05dh		;a0c5   ; el hueco
	jr nz,escribe_los_letreros_p3		;a0c7
	ld a,09eh		;a0c9
escribe_los_letreros_p3:
	call al_chip_de_video		;a0cb   ; un byte a la pantalla, por el puerto
	inc hl			;a0ce
	djnz escribe_los_letreros_p2		;a0cf
	pop bc			;a0d1
	djnz escribe_los_letreros_p1		;a0d2
	ret			;a0d4
mira_el_record:
	ld hl,01802h		;a0d5   ; fila 0, columna 2
	ld a,(0e1aeh)		;a0d8   ; 1, le toca al segundo
	and a			;a0db
	jr nz,mira_el_record_p1		;a0dc
	ld hl,01842h		;a0de   ; fila 2, columna 2
mira_el_record_p1:
	call 00050h		;a0e1   ; BIOS SETRD - Enables VDP to read
	ld b,006h		;a0e4
	ld ix,0e258h		;a0e6   ; el record, en cifras
	push ix		;a0ea
mira_el_record_p2:
	call lee_el_siguiente		;a0ec   ; sin volver a decir donde
	cp (ix+000h)		;a0ef   ; cifra a cifra
	jr z,mira_el_record_p3		;a0f2
	jp p,mira_el_record_p4		;a0f4
	pop ix		;a0f7
	ret			;a0f9
mira_el_record_p3:
	inc ix		;a0fa
	djnz mira_el_record_p2		;a0fc
mira_el_record_p4:
	pop de			;a0fe
	push de			;a0ff
	ld b,006h		;a100
	call lee_B_caracteres		;a102   ; de la pantalla, que hace de memoria
	pop de			;a105
	call pinta_los_puntos_p1		;a106
	ret			;a109
da_un_maestro_mas:		; Cada diez mil puntos, hasta siete
	ld hl,0184bh		;a10a   ; fila 2, columna 11
	call lee_un_caracter		;a10d   ; el que hay en HL, en la pantalla
	cp 037h		;a110
	ret z			;a112
	ld iy,0e1f0h		;a113   ; los enemigos que le faltan al primero, y lo de las vasijas
	ld ix,0e1bbh		;a117   ; cuando gana un maestro mas el primero
	ld hl,01803h		;a11b   ; fila 0, columna 3
	ld a,(0e1aeh)		;a11e   ; 1, le toca al segundo
	and a			;a121
	jr nz,da_un_maestro_mas_p1		;a122
	ld iy,0e230h		;a124   ; los enemigos que le faltan al segundo, y lo de las vasijas
	ld ix,0e1c3h		;a128   ; cuando gana un maestro mas el segundo
	ld hl,01843h		;a12c   ; fila 2, columna 3
da_un_maestro_mas_p1:
	call lee_un_caracter		;a12f   ; el que hay en HL, en la pantalla
	cp (ix+000h)		;a132   ; ¿las decenas de millar han llegado a la que toca?
	ret nz			;a135
	inc (ix+000h)		;a136
	ld a,03ah		;a139
	cp (ix+000h)		;a13b
	jr nz,da_un_maestro_mas_p2		;a13e
	ld (ix+000h),030h		;a140
da_un_maestro_mas_p2:
	ld de,0004ch		;a144
	ld bc,00101h		;a147   ; 1 en la cifra 1
	call suma_puntos		;a14a   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	push iy		;a14d
	pop de			;a14f
	call guarda_lo_que_le_queda_p1		;a150
	ld de,0e282h		;a153   ; la voz C
	ld hl,0bf59h		;a156
	call pone_un_sonido		;a159   ; Si no suena otro mas importante
	ret			;a15c
gasta_el_tiempo:		; uno cada 32 cuadros; a cero, muere
	ld hl,0e1a7h		;a15d   ; lo que falta para quitar un segundo
	dec (hl)			;a160   ; lo que falta para quitar un segundo
	ret nz			;a161
	ld (hl),010h		;a162   ; lo que falta para quitar un segundo
	ld de,00056h		;a164
	ld bc,00301h		;a167
	call resta_uno		;a16a   ; Tambien sobre la pantalla
	ld a,c			;a16d
	and a			;a16e
	ret nz			;a16f
	jp le_dan_al_maestro		;a170   ; solo la primera vez
avisa_de_que_queda_poco:		; un pitido
	ld hl,01853h		;a173   ; fila 2, columna 19
	call lee_un_caracter		;a176   ; el que hay en HL, en la pantalla
	cp 030h		;a179
	ret nz			;a17b
	ld de,0e279h		;a17c   ; la voz B
	ld hl,0bf77h		;a17f
	call pone_un_sonido		;a182   ; Si no suena otro mas importante
	ret			;a185
pone_el_tiempo:		; a 999
	ld hl,05853h		;a186   ; fila 2, columna 19
	call apunta_a_la_VRAM		;a189   ; HL, sin tocar A
	ld b,003h		;a18c
	ld a,039h		;a18e   ; 999
pone_el_tiempo_p1:
	call al_chip_de_video		;a190   ; un byte a la pantalla, por el puerto
	djnz pone_el_tiempo_p1		;a193
	ret			;a195
pinta_las_paredes:		; de ladrillo, a los lados
	ld hl,05880h		;a196   ; fila 4, columna 0
	call apunta_a_la_VRAM		;a199   ; HL, sin tocar A
	ld b,015h		;a19c
	ld de,09d9eh		;a19e
pinta_las_paredes_p1:
	push bc			;a1a1
	ld b,020h		;a1a2
pinta_las_paredes_p2:
	ld a,b			;a1a4
	cp 020h		;a1a5   ; la primera y la ultima columna
	jr z,pinta_las_paredes_p3		;a1a7
	cp 001h		;a1a9
	jr z,pinta_las_paredes_p3		;a1ab
	ld a,e			;a1ad
	call al_chip_de_video		;a1ae   ; un byte a la pantalla, por el puerto
	jr pinta_las_paredes_p4		;a1b1
pinta_las_paredes_p3:
	ld a,d			;a1b3
	call al_chip_de_video		;a1b4   ; un byte a la pantalla, por el puerto
pinta_las_paredes_p4:
	djnz pinta_las_paredes_p2		;a1b7
	pop bc			;a1b9
	djnz pinta_las_paredes_p1		;a1ba
	ret			;a1bc
pone_un_dato_a_B_fichas:		; C, el color
	call busca_la_ficha		;a1bd   ; La de la cosa A
	ld de,00007h		;a1c0
pone_un_dato_a_B_fichas_p1:
	ld (ix+004h),c		;a1c3
	add ix,de		;a1c6   ; la siguiente
	djnz pone_un_dato_a_B_fichas_p1		;a1c8
	ret			;a1ca
pinta_la_barra:		; DE, los caracteres
	ld bc,00304h		;a1cb
	ld hl,0581ah		;a1ce   ; fila 0, columna 26
pinta_la_barra_p1:
	push bc			;a1d1
	call apunta_a_la_VRAM		;a1d2   ; HL, sin tocar A
	cp 09fh		;a1d5
	jr z,pinta_la_barra_p3		;a1d7
pinta_la_barra_p2:
	ld a,(de)			;a1d9
	call al_chip_de_video		;a1da   ; un byte a la pantalla, por el puerto
	inc de			;a1dd
	djnz pinta_la_barra_p2		;a1de
	jr pinta_la_barra_p4		;a1e0
pinta_la_barra_p3:
	call al_chip_de_video		;a1e2   ; un byte a la pantalla, por el puerto
	djnz pinta_la_barra_p3		;a1e5
pinta_la_barra_p4:
	pop bc			;a1e7
	dec c			;a1e8
	ret z			;a1e9
	push bc			;a1ea
	ld bc,00020h		;a1eb   ; un renglon de la pantalla
	add hl,bc			;a1ee
	pop bc			;a1ef
	jr pinta_la_barra_p1		;a1f0
apunta_a_la_VRAM:		; HL, sin tocar A
	push af			;a1f2
	call 00053h		;a1f3   ; BIOS SETWRT - Enables VDP to write
	pop af			;a1f6
	ret			;a1f7
pone_A_cada_siete:		; B veces, desde HL: un dato de cada ficha
	ld de,00007h		;a1f8
pone_A_cada_siete_p1:
	ld (hl),a			;a1fb
	add hl,de			;a1fc
	djnz pone_A_cada_siete_p1		;a1fd
	ret			;a1ff
pone_las_vasijas:		; De una en una, de dos colores
	and a			;a200
pone_las_vasijas_p1:
	ld e,c			;a201
	push bc			;a202
	push de			;a203
pone_las_vasijas_p2:
	ld hl,05881h		;a204   ; fila 4, columna 1
	ld a,(iy+000h)		;a207
pone_las_vasijas_p3:
	ld b,00fh		;a20a
	ld c,000h		;a20c
pone_las_vasijas_p4:
	cp c			;a20e
	jr z,pone_las_vasijas_p5		;a20f
	inc c			;a211
	djnz pone_las_vasijas_p4		;a212
	ld bc,00020h		;a214   ; un renglon de la pantalla
	add hl,bc			;a217
	sub 00fh		;a218
	jr pone_las_vasijas_p3		;a21a
pone_las_vasijas_p5:
	sla a		;a21c
	ld c,a			;a21e
	ld b,000h		;a21f
	ld a,(0e174h)		;a221   ; para pintar las vasijas de dos colores
	and a			;a224
	jr nz,pone_las_vasijas_p6		;a225
	ld a,06dh		;a227
	call pinta_dos_caracteres		;a229   ; A y el siguiente, uno al lado del otro
	ld bc,00020h		;a22c   ; 32 bytes
	ld a,06fh		;a22f
	call pinta_dos_caracteres		;a231   ; A y el siguiente, uno al lado del otro
	ld a,001h		;a234
	ld (0e174h),a		;a236   ; para pintar las vasijas de dos colores
	jr pone_las_vasijas_p7		;a239
pone_las_vasijas_p6:
	ld a,075h		;a23b
	call pinta_dos_caracteres		;a23d   ; A y el siguiente, uno al lado del otro
	ld bc,00020h		;a240   ; 32 bytes
	ld a,077h		;a243
	call pinta_dos_caracteres		;a245   ; A y el siguiente, uno al lado del otro
	xor a			;a248
	ld (0e174h),a		;a249   ; para pintar las vasijas de dos colores
pone_las_vasijas_p7:
	push de			;a24c
	ld hl,00030h		;a24d   ; una pequena espera entre vasija y vasija
	call espera		;a250   ; HL vueltas de 255
	pop de			;a253
	inc iy		;a254
	dec d			;a256
	dec e			;a257
	jr nz,pone_las_vasijas_p2		;a258
	ld b,d			;a25a
	inc b			;a25b
	dec iy		;a25c
pone_las_vasijas_p8:
	inc iy		;a25e   ; el siguiente grupo
	djnz pone_las_vasijas_p8		;a260
	pop de			;a262
	pop bc			;a263
	djnz pone_las_vasijas_p1		;a264
	ret			;a266
pinta_dos_caracteres:		; A y el siguiente, uno al lado del otro
	add hl,bc			;a267
pinta_dos_caracteres_p1:
	call apunta_a_la_VRAM		;a268   ; HL, sin tocar A
	call al_chip_de_video		;a26b   ; un byte a la pantalla, por el puerto
	inc a			;a26e
pinta_dos_caracteres_p2:
	call al_chip_de_video		;a26f   ; un byte a la pantalla, por el puerto
	ret			;a272
pinta_dos_renglones:		; de B caracteres cada uno
	push bc			;a273
	push af			;a274
	call pinta_dos_renglones_p1		;a275
	pop af			;a278
	pop bc			;a279
	ld de,00020h		;a27a   ; un renglon de la pantalla
	add hl,de			;a27d
	inc a			;a27e
	call pinta_dos_renglones_p1		;a27f
	ret			;a282
pinta_dos_renglones_p1:
	call apunta_a_la_VRAM		;a283   ; HL, sin tocar A
pinta_dos_renglones_p2:
	call al_chip_de_video		;a286   ; un byte a la pantalla, por el puerto
	add a,002h		;a289
	djnz pinta_dos_renglones_p2		;a28b
	ret			;a28d
lee_un_mando:		; A, cual; con el bit 7, su boton
	ld b,a			;a28e
	ld a,(0e1aeh)		;a28f   ; 1, le toca al segundo
	and a			;a292
	jr nz,lee_un_mando_p1		;a293
	ld a,(0e263h)		;a295   ; 1, una sola palanca para los dos
	and a			;a298
	jr nz,lee_un_mando_p1		;a299
	inc b			;a29b
lee_un_mando_p1:
	push de			;a29c
	ld a,b			;a29d
	bit 7,a		;a29e
	jr nz,lee_un_mando_p2		;a2a0
	call 000d5h		;a2a2   ; BIOS GTSTCK - Returns the joystick status
	jr lee_un_mando_p3		;a2a5
lee_un_mando_p2:
	and 00fh		;a2a7
	call 000d8h		;a2a9   ; BIOS GTTRIG - Returns current trigger status
lee_un_mando_p3:
	pop de			;a2ac
	ret			;a2ad
lee_una_fila_del_teclado:		; la fila C
	ld a,c			;a2ae
	push bc			;a2af
	call 00141h		;a2b0   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;a2b3
	ret			;a2b4
busca_por_donde_rodear:
	ld de,0b352h		;a2b5
	ld bc,00801h		;a2b8
busca_por_donde_rodear_p1:
	ld a,(iy+001h)		;a2bb   ; como lo rodea: que obstaculo es
	cp c			;a2be   ; ¿de ese obstaculo?
	jr nz,busca_por_donde_rodear_p5		;a2bf
	ld a,(de)			;a2c1
	cp (hl)			;a2c2
	jr z,busca_por_donde_rodear_p3		;a2c3
	inc de			;a2c5
	ld a,(iy+002h)		;a2c6   ; como lo rodea: 1, ya ha probado un lado
	and a			;a2c9
	jr z,busca_por_donde_rodear_p2		;a2ca
	ld a,(de)			;a2cc
	cp (hl)			;a2cd
	jr z,busca_por_donde_rodear_p3		;a2ce
busca_por_donde_rodear_p2:
	inc de			;a2d0
	ld a,(de)			;a2d1
	ld (hl),a			;a2d2
	ld a,(iy+003h)		;a2d3   ; como lo rodea: lo que le faltaba
	ld (ix+006h),a		;a2d6   ; lo que falta para pensar otra vez
	ret			;a2d9
busca_por_donde_rodear_p3:
	inc de			;a2da
	inc de			;a2db
	inc de			;a2dc
	ld a,(de)			;a2dd
	ld (hl),a			;a2de
	cp 003h		;a2df
	jp p,busca_por_donde_rodear_p4		;a2e1
	ld (ix+006h),008h		;a2e4   ; lo que falta para pensar otra vez
	ret			;a2e8
busca_por_donde_rodear_p4:
	ld (ix+006h),004h		;a2e9   ; lo que falta para pensar otra vez
	ret			;a2ed
busca_por_donde_rodear_p5:
	inc c			;a2ee
	inc de			;a2ef   ; cinco bytes por caso
	inc de			;a2f0
	inc de			;a2f1
	inc de			;a2f2
	inc de			;a2f3
	djnz busca_por_donde_rodear_p1		;a2f4
	ret			;a2f6
sigue_rodeando:
	ld bc,00801h		;a2f7
sigue_rodeando_p1:
	ld a,(iy+001h)		;a2fa   ; como lo rodea: que obstaculo es
	cp c			;a2fd
	jr nz,anda_menos_sin_usar_p1		;a2fe
	ld a,(de)			;a300
	and a			;a301
	ret z			;a302
	ld (hl),a			;a303
	cp 003h		;a304
	jp p,busca_por_donde_rodear_p4		;a306
	ld (ix+006h),008h		;a309   ; lo que falta para pensar otra vez
	ret			;a30d
anda_menos_sin_usar:
	ld (ix+006h),004h		;a30e   ; lo que falta para pensar otra vez
	ret			;a312
anda_menos_sin_usar_p1:
	inc c			;a313
	inc de			;a314
	djnz sigue_rodeando_p1		;a315
	ret			;a317
no_cabe_de_alto:		; empieza a rodear
	call su_memoria_para_rodear		;a318
	ld a,(iy+001h)		;a31b   ; como lo rodea: que obstaculo es
	and a			;a31e
	jr nz,no_cabe_de_alto_p7		;a31f
	call esta_a_la_izquierda_o_a_la_derecha		;a321   ; el maestro que el enemigo
	jp m,no_cabe_de_alto_p3		;a324
	ld a,(0e173h)		;a327   ; 1, va hacia arriba o hacia un lado libre
	and a			;a32a
	jr z,no_cabe_de_alto_p1		;a32b
	ld (iy+001h),002h		;a32d   ; como lo rodea: que obstaculo es
	jr no_cabe_de_alto_p2		;a331
no_cabe_de_alto_p1:
	ld (iy+001h),004h		;a333   ; como lo rodea: que obstaculo es
no_cabe_de_alto_p2:
	ld (hl),004h		;a337
	jr no_cabe_de_alto_p6		;a339
no_cabe_de_alto_p3:
	ld a,(0e173h)		;a33b   ; 1, va hacia arriba o hacia un lado libre
	and a			;a33e
	jr z,no_cabe_de_alto_p4		;a33f
	ld (iy+001h),001h		;a341   ; como lo rodea: que obstaculo es
	jr no_cabe_de_alto_p5		;a345
no_cabe_de_alto_p4:
	ld (iy+001h),003h		;a347   ; como lo rodea: que obstaculo es
no_cabe_de_alto_p5:
	ld (hl),003h		;a34b
no_cabe_de_alto_p6:
	ld a,(ix+006h)		;a34d   ; lo que falta para pensar otra vez
	ld (iy+003h),a		;a350   ; como lo rodea: lo que le faltaba
	ld (ix+006h),004h		;a353   ; lo que falta para pensar otra vez
	ret			;a357
no_cabe_de_alto_p7:
	ld a,(0e173h)		;a358   ; 1, va hacia arriba o hacia un lado libre
	and a			;a35b
	jr z,no_cabe_de_alto_p8		;a35c
	ld de,0b37ah		;a35e
	jr no_cabe_de_alto_p9		;a361
no_cabe_de_alto_p8:
	ld de,0b382h		;a363
no_cabe_de_alto_p9:
	call sigue_rodeando		;a366
	ret			;a369
no_cabe_de_lado:		; empieza a rodear
	call su_memoria_para_rodear		;a36a
	ld a,(iy+001h)		;a36d   ; como lo rodea: que obstaculo es
	and a			;a370
	jr nz,no_cabe_de_lado_p7		;a371
	call esta_mas_arriba_o_mas_abajo		;a373   ; el maestro que el enemigo
	jp m,no_cabe_de_lado_p3		;a376
	ld a,(0e14ah)		;a379   ; el enemigo va: 0, a la derecha; 1, a la izquierda
	and a			;a37c
	jr z,no_cabe_de_lado_p1		;a37d
	ld (iy+001h),006h		;a37f   ; como lo rodea: que obstaculo es
	jr no_cabe_de_lado_p2		;a383
no_cabe_de_lado_p1:
	ld (iy+001h),008h		;a385   ; como lo rodea: que obstaculo es
no_cabe_de_lado_p2:
	ld (hl),002h		;a389
	jr no_cabe_de_lado_p6		;a38b
no_cabe_de_lado_p3:
	ld a,(0e14ah)		;a38d   ; el enemigo va: 0, a la derecha; 1, a la izquierda
	and a			;a390
	jr z,no_cabe_de_lado_p4		;a391
	ld (iy+001h),005h		;a393   ; como lo rodea: que obstaculo es
	jr no_cabe_de_lado_p5		;a397
no_cabe_de_lado_p4:
	ld (iy+001h),007h		;a399   ; como lo rodea: que obstaculo es
no_cabe_de_lado_p5:
	ld (hl),001h		;a39d
no_cabe_de_lado_p6:
	ld a,(ix+006h)		;a39f   ; lo que falta para pensar otra vez
	ld (iy+003h),a		;a3a2   ; como lo rodea: lo que le faltaba
	ld (ix+006h),008h		;a3a5   ; lo que falta para pensar otra vez
	ret			;a3a9
no_cabe_de_lado_p7:
	ld a,(0e14ah)		;a3aa   ; el enemigo va: 0, a la derecha; 1, a la izquierda
	and a			;a3ad
	jr z,no_cabe_de_lado_p8		;a3ae
	ld de,0b38ah		;a3b0
	jr no_cabe_de_lado_p9		;a3b3
no_cabe_de_lado_p8:
	ld de,0b392h		;a3b5
no_cabe_de_lado_p9:
	call sigue_rodeando		;a3b8
	ret			;a3bb
gasta_la_barra:
	ld a,(0e18dh)		;a3bc   ; 0, ha llegado al final de las salas
	and a			;a3bf
	jr nz,gasta_la_barra_p1		;a3c0
	ld iy,0e18eh		;a3c2   ; la luz que parpadea al final
	ld (iy+002h),011h		;a3c6
	ld (iy+003h),0ffh		;a3ca
	ld b,020h		;a3ce
	ld de,00510h		;a3d0
	call parpadea		;a3d3   ; B caracteres
	ret			;a3d6
gasta_la_barra_p1:
	ld a,(0e18ah)		;a3d7   ; los pasos de sala que faltan para gastar una raya
	and a			;a3da
	ret nz			;a3db
	ld a,004h		;a3dc
	ld (0e18ah),a		;a3de   ; los pasos de sala que faltan para gastar una raya
	ld hl,06510h		;a3e1   ; los colores de los caracteres, tercio 1
	ld de,00008h		;a3e4
	ld bc,00401h		;a3e7
	ld a,(0e18bh)		;a3ea   ; el bloque de la barra que se gasta
gasta_la_barra_p2:
	cp c			;a3ed
	jr z,borra_una_raya		;a3ee
	add hl,de			;a3f0   ; ocho rayas por bloque
	inc c			;a3f1
	djnz gasta_la_barra_p2		;a3f2
	ret			;a3f4
borra_una_raya:
	ld a,(0e18ch)		;a3f5   ; la raya de la barra que se gasta
	ld bc,00801h		;a3f8
borra_una_raya_p1:
	cp c			;a3fb
	jr z,borra_una_raya_p2		;a3fc
	inc c			;a3fe   ; la raya siguiente
	inc hl			;a3ff
	djnz borra_una_raya_p1		;a400
	ret			;a402
borra_una_raya_p2:
	ld a,c			;a403
	cp 001h		;a404
	jr nz,borra_una_raya_p4		;a406
	ld a,008h		;a408
	ld (0e18ch),a		;a40a   ; la raya de la barra que se gasta
	ld a,(0e18bh)		;a40d   ; el bloque de la barra que se gasta
	dec a			;a410
	jr z,borra_una_raya_p3		;a411
	ld (0e18bh),a		;a413   ; el bloque de la barra que se gasta
	jr borra_una_raya_p5		;a416
borra_una_raya_p3:
	xor a			;a418
	ld (0e18dh),a		;a419   ; 0, ha llegado al final de las salas
	push hl			;a41c
	call donde_van_sus_puntos		;a41d   ; DE, segun a quien le toque
	ld bc,00305h		;a420   ; 5 en la cifra 3
	call suma_puntos		;a423   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	call musica_de_fase_hecha_2		;a426   ; las dos voces
	pop hl			;a429
borra_una_raya_p4:
	ld a,(0e18ch)		;a42a   ; la raya de la barra que se gasta
	dec a			;a42d
	ld (0e18ch),a		;a42e   ; la raya de la barra que se gasta
borra_una_raya_p5:
	ld a,011h		;a431
	call 0004dh		;a433   ; BIOS WRTVRM - Writes data in VRAM
	call baja_a_los_enemigos		;a436   ; Uno de cada dos pasos: la sala se acerca
	call donde_van_sus_puntos		;a439   ; DE, segun a quien le toque
	ld bc,00201h		;a43c   ; 1 en la cifra 2
	call suma_puntos		;a43f   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	ret			;a442
baja_a_los_enemigos:		; Uno de cada dos pasos: la sala se acerca
	ld a,(0e264h)		;a443   ; para mover a los enemigos una vez si y otra no
	and a			;a446
	jr z,baja_a_los_enemigos_p1		;a447
	xor a			;a449
	ld (0e264h),a		;a44a   ; para mover a los enemigos una vez si y otra no
	ret			;a44d
baja_a_los_enemigos_p1:
	ld b,002h		;a44e
	ld a,007h		;a450
	ld (0e264h),a		;a452   ; para mover a los enemigos una vez si y otra no
baja_a_los_enemigos_p2:
	push af			;a455
	call busca_la_ficha		;a456   ; La de la cosa A
	ld a,(ix+000h)		;a459   ; 1, escondido
	and a			;a45c
	jr nz,baja_a_los_enemigos_p3		;a45d
	ld a,0a0h		;a45f   ; si aun no ha llegado abajo
	sub (ix+001h)		;a461   ; su linea
	cp 008h		;a464
	jp m,baja_a_los_enemigos_p3		;a466
	ld a,(ix+001h)		;a469   ; su linea
	add a,004h		;a46c   ; cuatro puntos mas cerca
	ld (ix+001h),a		;a46e   ; su linea
	ld a,(ix+008h)		;a471   ; el sprite 2: su linea
	add a,004h		;a474   ; 4 puntos mas abajo
	ld (ix+008h),a		;a476   ; el sprite 2: su linea
baja_a_los_enemigos_p3:
	pop af			;a479
	add a,002h		;a47a
	djnz baja_a_los_enemigos_p2		;a47c
	ret			;a47e

; ----------------------------------------------------------------------
; ===== LOS GOLPES =====
; ----------------------------------------------------------------------
puno:		; hacia la derecha
	call que_fase_es		;a47f   ; Cero, la de las vasijas
	jr nz,puno_p1		;a482
	xor a			;a484
	ld (0e107h),a		;a485   ; 1, esta pegando
puno_p1:
	ld a,001h		;a488   ; el maestro
	call busca_la_ficha		;a48a   ; La de la cosa A
	ld a,(ix+002h)		;a48d   ; su columna
	add a,008h		;a490   ; 8 puntos mas a la derecha
	ld (ix+002h),a		;a492   ; su columna
	ld a,(0e111h)		;a495   ; la linea del maestro
	add a,018h		;a498   ; 24 puntos mas abajo
	ld c,001h		;a49a
	call caracter_en_la_linea_A		;a49c   ; HL, la fila; A, la columna
	call mira_si_cabe		;a49f   ; C, a cero si no
	xor a			;a4a2
	ld (0e118h),a		;a4a3   ; el puno: 0, a la derecha; 1, a la izquierda
saca_el_brazo:
	ld a,c			;a4a6
	and a			;a4a7
	jp z,no_hay_sitio		;a4a8
	ld a,(0e118h)		;a4ab   ; el puno: 0, a la derecha; 1, a la izquierda
	and a			;a4ae
	jr nz,saca_el_brazo_p1		;a4af
	call que_fase_es		;a4b1   ; Cero, la de las vasijas
	call z,puno_a_la_derecha		;a4b4   ; mira si hay una vasija
	jr saca_el_brazo_p2		;a4b7
saca_el_brazo_p1:
	call que_fase_es		;a4b9   ; Cero, la de las vasijas
	call z,puno_a_la_izquierda		;a4bc   ; mira si hay una vasija
saca_el_brazo_p2:
	ld a,001h		;a4bf
	ld (0e107h),a		;a4c1   ; 1, esta pegando
	call guarda_la_postura		;a4c4   ; del maestro, y pone la de pegar
	ld a,(0e111h)		;a4c7   ; la linea del maestro
	ld (ix+00fh),a		;a4ca   ; el sprite 3: su linea
	ld (ix+008h),a		;a4cd   ; el sprite 2: su linea
	add a,004h		;a4d0
	ld (ix+001h),a		;a4d2   ; su linea
	add a,00ch		;a4d5
	ld (ix+016h),a		;a4d7   ; el sprite 4: su linea
	ld a,(0e110h)		;a4da   ; la columna del maestro
	ld (ix+002h),a		;a4dd   ; su columna
	ld (ix+009h),a		;a4e0   ; el sprite 2: su columna
	push af			;a4e3
	ld a,(0e118h)		;a4e4   ; el puno: 0, a la derecha; 1, a la izquierda
	and a			;a4e7
	jr nz,saca_el_brazo_p3		;a4e8
	pop af			;a4ea
	add a,008h		;a4eb
	jr saca_el_brazo_p4		;a4ed
saca_el_brazo_p3:
	pop af			;a4ef
	sub 008h		;a4f0
saca_el_brazo_p4:
	ld (ix+010h),a		;a4f2   ; el sprite 3: su columna
	ld (ix+017h),a		;a4f5   ; el sprite 4: su columna
	xor a			;a4f8
	ld (0e15bh),a		;a4f9   ; 1, es una patada
	ld (0e14ch),a		;a4fc   ; hacia donde va ese enemigo
	ld iy,0e118h		;a4ff   ; el puno: 0, a la derecha; 1, a la izquierda
	call mira_a_quien_da		;a503   ; a los tres enemigos
	ld a,(ix+000h)		;a506   ; 1, escondido
	and a			;a509
	ret nz			;a50a
	call suena_el_golpe		;a50b   ; voz B
	ld a,(0e118h)		;a50e   ; el puno: 0, a la derecha; 1, a la izquierda
	and a			;a511
	jr nz,saca_el_brazo_p5		;a512
	ld hl,0ab85h		;a514
	ld de,07ea0h		;a517
	call sube_un_dibujo		;a51a   ; HL, el dibujo; DE, a donde
	ret			;a51d
saca_el_brazo_p5:
	ld ix,0ab86h		;a51e
	ld hl,03ea0h		;a522   ; el dibujo del sprite 53
	ld b,004h		;a525
	call sube_B_sprites_del_reves		;a527   ; mirando a la izquierda
	ret			;a52a
no_hay_sitio:
	ld a,(0e110h)		;a52b   ; la columna del maestro
	ld (ix+002h),a		;a52e   ; su columna
	ld (0e107h),a		;a531   ; 1, esta pegando
	ret			;a534
suena_el_golpe:		; voz B
	ld de,0e279h		;a535   ; la voz B
	ld hl,0bee5h		;a538
	call pone_un_sonido		;a53b   ; Si no suena otro mas importante
	ret			;a53e
mira_a_quien_da:		; a los tres enemigos
	push ix		;a53f
	ld a,007h		;a541   ; el primer enemigo
	ld (0e0f9h),a		;a543   ; a que enemigo se mira
	call busca_la_ficha		;a546   ; La de la cosa A
	ld hl,0e133h		;a549   ; hacia donde va el primero: 1, arriba; 2, abajo; 3, a la izquierda; 4, a la derecha
	call mira_si_da_a_ese		;a54c   ; A la altura, y luego a la distancia justa
	ld a,009h		;a54f   ; el segundo enemigo
	ld (0e0f9h),a		;a551   ; a que enemigo se mira
	call busca_la_ficha		;a554   ; La de la cosa A
	ld hl,0e134h		;a557   ; hacia donde va el segundo
	call mira_si_da_a_ese		;a55a   ; A la altura, y luego a la distancia justa
	call que_fase_es		;a55d   ; Cero, la de las vasijas
	jr nz,mira_a_quien_da_p1		;a560
	ld a,00bh		;a562   ; el tercer enemigo
	ld (0e0f9h),a		;a564   ; a que enemigo se mira
	call busca_la_ficha		;a567   ; La de la cosa A
	ld hl,0e135h		;a56a   ; hacia donde va el tercero
	call mira_si_da_a_ese		;a56d   ; A la altura, y luego a la distancia justa
mira_a_quien_da_p1:
	pop ix		;a570
	ret			;a572
mira_si_da_a_ese:		; A la altura, y luego a la distancia justa
	ld a,(ix+000h)		;a573   ; 1, escondido
	and a			;a576
	ret nz			;a577
	ld b,005h		;a578
	ld a,(0e111h)		;a57a   ; la linea del maestro
	add a,008h		;a57d   ; 8 puntos mas abajo
mira_si_da_a_ese_p1:
	cp (ix+001h)		;a57f   ; su linea
	jr z,mira_si_da_a_ese_p2		;a582
	sub 004h		;a584
	djnz mira_si_da_a_ese_p1		;a586
	ret			;a588
mira_si_da_a_ese_p2:
	ld b,006h		;a589
	ld a,(0e14ch)		;a58b   ; hacia donde va ese enemigo
	and a			;a58e
	jr z,mira_si_da_a_ese_p3		;a58f
	call el_enemigo_le_da_al_maestro		;a591
	ret			;a594
mira_si_da_a_ese_p3:
	ld a,(iy+000h)		;a595
	and a			;a598
	jr z,mira_si_da_a_ese_p7		;a599
	ld a,(hl)			;a59b
	cp 004h		;a59c
	jr z,mira_si_da_a_ese_p5		;a59e
	ld a,(0e15bh)		;a5a0   ; 1, es una patada
	and a			;a5a3
	jr nz,mira_si_da_a_ese_p4		;a5a4
	ld a,(0e110h)		;a5a6   ; la columna del maestro
	sub 018h		;a5a9   ; 24 puntos mas a la izquierda
	jr mira_si_da_a_ese_p11		;a5ab
mira_si_da_a_ese_p4:
	ld a,(0e110h)		;a5ad   ; la columna del maestro
	sub 020h		;a5b0
	jr mira_si_da_a_ese_p11		;a5b2
mira_si_da_a_ese_p5:
	ld a,(0e15bh)		;a5b4   ; 1, es una patada
	and a			;a5b7
	jr nz,mira_si_da_a_ese_p6		;a5b8
	ld a,(0e110h)		;a5ba   ; la columna del maestro
	sub 010h		;a5bd   ; 16 puntos mas a la izquierda
	jr mira_si_da_a_ese_p11		;a5bf
mira_si_da_a_ese_p6:
	ld a,(0e110h)		;a5c1   ; la columna del maestro
	sub 01ah		;a5c4
	jr mira_si_da_a_ese_p11		;a5c6
mira_si_da_a_ese_p7:
	ld a,(hl)			;a5c8
	cp 003h		;a5c9
	jr z,mira_si_da_a_ese_p9		;a5cb
	ld a,(0e15bh)		;a5cd   ; 1, es una patada
	and a			;a5d0
	jr nz,mira_si_da_a_ese_p8		;a5d1
	ld a,(0e110h)		;a5d3   ; la columna del maestro
	add a,010h		;a5d6   ; 16 puntos mas a la derecha
	jr mira_si_da_a_ese_p11		;a5d8
mira_si_da_a_ese_p8:
	ld a,(0e110h)		;a5da   ; la columna del maestro
	add a,018h		;a5dd   ; 24 puntos mas a la derecha
	jr mira_si_da_a_ese_p11		;a5df
mira_si_da_a_ese_p9:
	ld a,(0e15bh)		;a5e1   ; 1, es una patada
	and a			;a5e4
	jr nz,mira_si_da_a_ese_p10		;a5e5
	ld a,(0e110h)		;a5e7   ; la columna del maestro
	add a,008h		;a5ea   ; 8 puntos mas a la derecha
	jr mira_si_da_a_ese_p11		;a5ec
mira_si_da_a_ese_p10:
	ld a,(0e110h)		;a5ee   ; la columna del maestro
	add a,010h		;a5f1   ; 16 puntos mas a la derecha
mira_si_da_a_ese_p11:
	cp (ix+002h)		;a5f3   ; su columna
	jr z,le_ha_dado		;a5f6
	add a,002h		;a5f8
	djnz mira_si_da_a_ese_p11		;a5fa
	ret			;a5fc
el_enemigo_le_da_al_maestro:
	cp 003h		;a5fd
	jp m,el_enemigo_le_da_al_maestro_p2		;a5ff
	ld b,004h		;a602
	ld a,(0e110h)		;a604   ; la columna del maestro
	add a,004h		;a607   ; 4 puntos mas a la derecha
el_enemigo_le_da_al_maestro_p1:
	cp (ix+002h)		;a609   ; su columna
	jp z,le_dan_al_maestro		;a60c   ; solo la primera vez
	add a,002h		;a60f
	djnz el_enemigo_le_da_al_maestro_p1		;a611
	ret			;a613
el_enemigo_le_da_al_maestro_p2:
	ld a,(0e110h)		;a614   ; la columna del maestro
	sub 004h		;a617   ; 4 puntos mas a la izquierda
	jr el_enemigo_le_da_al_maestro_p1		;a619
le_ha_dado:
	ld hl,0e138h		;a61b   ; los golpes que le quedan al primero
	ld a,(0e0f9h)		;a61e   ; a que enemigo se mira
	cp 007h		;a621   ; ¿el primero?
	jr z,segun_de_que_color_es		;a623   ; Los rojos caen con el puno; los azules, con la patada
	inc hl			;a625
	cp 009h		;a626   ; ¿el segundo?
	jr z,le_ha_dado_p1		;a628
	inc hl			;a62a
	jr segun_de_que_color_es		;a62b   ; Los rojos caen con el puno; los azules, con la patada
le_ha_dado_p1:
	ld a,(ix+004h)		;a62d   ; su color
	cp 00ch		;a630
	jr nz,segun_de_que_color_es		;a632   ; Los rojos caen con el puno; los azules, con la patada
	ld a,018h		;a634
	ld (0e0fch),a		;a636   ; lo que falta para mover a los enemigos
	call ruido_de_volar		;a639   ; voz B
	ret			;a63c
segun_de_que_color_es:		; Los rojos caen con el puno; los azules, con la patada
	ld a,006h		;a63d   ; rojo oscuro
	cp (ix+004h)		;a63f   ; su color
	jr nz,segun_de_que_color_es_p1		;a642
	ld c,004h		;a644   ; azul
	ld a,(0e15bh)		;a646   ; 1, es una patada
	and a			;a649
	jr z,cambia_de_color		;a64a   ; de rojo a azul, o al reves
	ret			;a64c
segun_de_que_color_es_p1:
	ld a,(0e15bh)		;a64d   ; 1, es una patada
	and a			;a650
	ret z			;a651
	ld c,006h		;a652
cambia_de_color:		; de rojo a azul, o al reves
	ld d,(ix+004h)		;a654   ; su color
	ld (ix+004h),c		;a657   ; su color
	ld (ix+00bh),c		;a65a   ; el sprite 2: su color
	call nivel_elegido_de_1_a_3		;a65d   ; tanto si juega uno como si juegan dos
	cp 003h		;a660
	jr nz,fuera_de_la_pantalla		;a662
	dec (hl)			;a664
	jr z,cambia_de_color_p1		;a665
	ld a,020h		;a667
	ld (0e0fch),a		;a669   ; lo que falta para mover a los enemigos
	ld bc,00202h		;a66c
	jp puntos_por_el_golpe		;a66f
cambia_de_color_p1:
	ld (hl),002h		;a672
fuera_de_la_pantalla:
	ld (ix+000h),001h		;a674   ; 1, escondido
	ld (ix+007h),001h		;a678   ; el sprite 2: 1, escondido
	ld b,(ix+008h)		;a67c   ; el sprite 2: su linea
	ld c,(ix+009h)		;a67f   ; el sprite 2: su columna
	ld a,(0e0f9h)		;a682   ; a que enemigo se mira
	cp 007h		;a685   ; ¿el primero?
	jr z,fuera_de_la_pantalla_p4		;a687
	cp 009h		;a689   ; ¿el segundo?
	jr z,fuera_de_la_pantalla_p1		;a68b
	xor a			;a68d
	ld (0e19eh),a		;a68e   ; 1, el tercer enemigo esta saliendo
	jr fuera_de_la_pantalla_p3		;a691
fuera_de_la_pantalla_p1:
	call que_fase_es		;a693   ; Cero, la de las vasijas
	jr nz,fuera_de_la_pantalla_p2		;a696
	xor a			;a698
	ld (0e14dh),a		;a699   ; 1, el segundo enemigo esta saliendo
	jr fuera_de_la_pantalla_p3		;a69c
fuera_de_la_pantalla_p2:
	xor a			;a69e
	ld (0e151h),a		;a69f   ; 0, el segundo enemigo espera para salir
fuera_de_la_pantalla_p3:
	ld hl,0e16eh		;a6a2   ; lo que queda de la nube de cada golpe
	ld a,015h		;a6a5
	jr deja_una_nube		;a6a7   ; durante 128 cuadros
fuera_de_la_pantalla_p4:
	call que_fase_es		;a6a9   ; Cero, la de las vasijas
	jr nz,fuera_de_la_pantalla_p5		;a6ac
	xor a			;a6ae
	ld (0e132h),a		;a6af   ; 1, el primer enemigo esta saliendo
	jr fuera_de_la_pantalla_p6		;a6b2
fuera_de_la_pantalla_p5:
	xor a			;a6b4
	ld (0e14fh),a		;a6b5   ; 0, el primer enemigo espera para salir
fuera_de_la_pantalla_p6:
	ld hl,0e16dh		;a6b8   ; lo que queda de la nube de cada golpe
	ld a,014h		;a6bb
deja_una_nube:		; durante 128 cuadros
	call pone_una_nube		;a6bd   ; A, cual; B y C, donde; D, el color
	ld de,0e282h		;a6c0   ; la voz C
	ld hl,0befbh		;a6c3
	call pone_un_sonido		;a6c6   ; Si no suena otro mas importante
	call donde_van_sus_puntos		;a6c9   ; DE, segun a quien le toque
	ld bc,00202h		;a6cc
	ld a,(0e109h)		;a6cf   ; 0, ya no queda nadie por tumbar: los que caigan de mas valen 80
	and a			;a6d2
	jr nz,uno_menos		;a6d3   ; para acabar la fase
	ld bc,00208h		;a6d5   ; 8 en la cifra 2
	jr puntos_por_el_golpe		;a6d8
uno_menos:		; para acabar la fase
	call suma_puntos		;a6da   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	ld a,(0e1a8h)		;a6dd   ; 1, quedan enemigos por tumbar
	and a			;a6e0
	ret z			;a6e1
	ld de,0000dh		;a6e2
	ld bc,00201h		;a6e5
	call resta_uno		;a6e8   ; Tambien sobre la pantalla
	ld a,c			;a6eb
	and a			;a6ec
	ret nz			;a6ed
	xor a			;a6ee
	ld (0e1a8h),a		;a6ef   ; 1, quedan enemigos por tumbar
	call musica_de_fase_hecha_2		;a6f2   ; las dos voces
	ld bc,00305h		;a6f5   ; 5 en la cifra 3
puntos_por_el_golpe:
	call donde_van_sus_puntos		;a6f8   ; DE, segun a quien le toque
	call suma_puntos		;a6fb   ; E, cuantos; C, en que cifra; se suman sobre la propia pantalla
	ret			;a6fe
musica_de_fase_hecha_2:		; las dos voces
	ld hl,0bdf1h		;a6ff
pone_dos_voces:		; HL, las dos seguidas
	ld de,0e270h		;a702   ; la voz A
	ld bc,00012h		;a705
	ldir		;a708   ; 18 bytes
	ret			;a70a
ruido_de_volar:		; voz B
	ld de,0e279h		;a70b   ; la voz B
	ld hl,0bf99h		;a70e
pone_un_sonido:		; Si no suena otro mas importante
	ld a,(de)			;a711
	cp (hl)			;a712   ; el primer byte es la importancia
	ret p			;a713
	ld bc,00009h		;a714
	ldir		;a717   ; 9 bytes
	ret			;a719
puno_hacia_la_izquierda:
	ld a,001h		;a71a
	ld (0e152h),a		;a71c   ; 1, al pegar se echa atras
	call que_fase_es		;a71f   ; Cero, la de las vasijas
	jr nz,puno_hacia_la_izquierda_p1		;a722
	ld (0e107h),a		;a724   ; 1, esta pegando
puno_hacia_la_izquierda_p1:
	call a_la_izquierda_p2		;a727
	jr nz,puno_hacia_la_izquierda_p2		;a72a
	ld a,001h		;a72c
	ld (0e107h),a		;a72e   ; 1, esta pegando
	ret			;a731
puno_hacia_la_izquierda_p2:
	ld a,001h		;a732   ; el maestro
	call busca_la_ficha		;a734   ; La de la cosa A
	ld a,(ix+002h)		;a737   ; su columna
	sub 008h		;a73a   ; 8 puntos mas a la izquierda
	ld (ix+002h),a		;a73c   ; su columna
	ld a,(0e111h)		;a73f   ; la linea del maestro
	add a,018h		;a742   ; 24 puntos mas abajo
	ld c,001h		;a744
	call caracter_en_la_linea_A		;a746   ; HL, la fila; A, la columna
	call mira_si_cabe_a_la_izquierda		;a749   ; C, a cero si no
	ld a,001h		;a74c
	ld (0e118h),a		;a74e   ; el puno: 0, a la derecha; 1, a la izquierda
	jp saca_el_brazo		;a751
mira_el_boton_de_la_patada:		; el segundo boton o GRAPH
	ld a,(0e103h)		;a754   ; 1, se puede pegar
	and a			;a757
	ret z			;a758
	ld a,083h		;a759
	call lee_un_mando		;a75b   ; A, cual; con el bit 7, su boton
	and a			;a75e
	jr nz,mira_el_boton_de_la_patada_p1		;a75f
	xor a			;a761
	ld (0e117h),a		;a762   ; 1, el de la patada sigue apretado
	jr mira_el_boton_de_la_patada_p2		;a765
mira_el_boton_de_la_patada_p1:
	ld a,(0e117h)		;a767   ; 1, el de la patada sigue apretado
	and a			;a76a
	jr nz,mira_el_boton_de_la_patada_p2		;a76b
	ld a,001h		;a76d
	ld (0e117h),a		;a76f   ; 1, el de la patada sigue apretado
	jr mira_el_boton_de_la_patada_p4		;a772
mira_el_boton_de_la_patada_p2:
	ld c,006h		;a774
	call lee_una_fila_del_teclado		;a776   ; la fila C
	bit 2,a		;a779
	jr z,mira_el_boton_de_la_patada_p3		;a77b
	xor a			;a77d
	ld (0e11bh),a		;a77e   ; 1, la tecla GRAPH sigue apretada
	ret			;a781
mira_el_boton_de_la_patada_p3:
	ld a,(0e11bh)		;a782   ; 1, la tecla GRAPH sigue apretada
	and a			;a785
	ret nz			;a786
	ld a,001h		;a787
	ld (0e11bh),a		;a789   ; 1, la tecla GRAPH sigue apretada
mira_el_boton_de_la_patada_p4:
	ld a,(0e112h)		;a78c   ; hacia donde mira el maestro: 0, a la derecha; 1, a la izquierda
	and a			;a78f
	jr z,mira_el_boton_de_la_patada_p5		;a790
	call patada_hacia_la_izquierda		;a792
	ret			;a795
mira_el_boton_de_la_patada_p5:
	call patada		;a796   ; hacia la derecha
	ret			;a799
patada:		; hacia la derecha
	call que_fase_es		;a79a   ; Cero, la de las vasijas
	jr nz,patada_p1		;a79d
	xor a			;a79f
	ld (0e107h),a		;a7a0   ; 1, esta pegando
patada_p1:
	ld a,001h		;a7a3   ; el maestro
	call busca_la_ficha		;a7a5   ; La de la cosa A
	ld a,(ix+002h)		;a7a8   ; su columna
	add a,010h		;a7ab   ; 16 puntos mas a la derecha
	ld (ix+002h),a		;a7ad   ; su columna
	ld a,(ix+001h)		;a7b0   ; su linea
	add a,018h		;a7b3   ; 24 puntos mas abajo
	ld c,001h		;a7b5
	call caracter_en_la_linea_A		;a7b7   ; HL, la fila; A, la columna
	call mira_si_cabe		;a7ba   ; C, a cero si no
	xor a			;a7bd
	ld (0e119h),a		;a7be   ; la patada: 0, a la derecha; 1, a la izquierda
saca_la_pierna:
	ld a,c			;a7c1
	and a			;a7c2
	jp z,saca_la_pierna_p6		;a7c3
	ld a,(0e119h)		;a7c6   ; la patada: 0, a la derecha; 1, a la izquierda
	and a			;a7c9
	jr nz,saca_la_pierna_p1		;a7ca
	call que_fase_es		;a7cc   ; Cero, la de las vasijas
	call z,patada_a_la_derecha		;a7cf   ; mira si hay una vasija
	jr saca_la_pierna_p2		;a7d2
saca_la_pierna_p1:
	call que_fase_es		;a7d4   ; Cero, la de las vasijas
	call z,patada_a_la_izquierda		;a7d7   ; mira si hay una vasija
saca_la_pierna_p2:
	ld a,001h		;a7da
	ld (0e107h),a		;a7dc   ; 1, esta pegando
	call guarda_la_postura		;a7df   ; del maestro, y pone la de pegar
	ld a,(0e111h)		;a7e2   ; la linea del maestro
	ld (ix+008h),a		;a7e5   ; el sprite 2: su linea
	add a,008h		;a7e8
	ld (ix+001h),a		;a7ea   ; su linea
	add a,008h		;a7ed
	ld (ix+00fh),a		;a7ef   ; el sprite 3: su linea
	ld (ix+016h),a		;a7f2   ; el sprite 4: su linea
	ld a,(0e110h)		;a7f5   ; la columna del maestro
	ld (ix+017h),a		;a7f8   ; el sprite 4: su columna
	push af			;a7fb
	ld a,(0e119h)		;a7fc   ; la patada: 0, a la derecha; 1, a la izquierda
	and a			;a7ff
	jr nz,saca_la_pierna_p3		;a800
	pop af			;a802
	add a,010h		;a803
	jr saca_la_pierna_p4		;a805
saca_la_pierna_p3:
	pop af			;a807
	sub 010h		;a808
saca_la_pierna_p4:
	ld (ix+002h),a		;a80a   ; su columna
	ld (ix+009h),a		;a80d   ; el sprite 2: su columna
	ld (ix+010h),a		;a810   ; el sprite 3: su columna
	ld a,001h		;a813
	ld (0e15bh),a		;a815   ; 1, es una patada
	ld iy,0e119h		;a818   ; la patada: 0, a la derecha; 1, a la izquierda
	xor a			;a81c
	ld (0e14ch),a		;a81d   ; hacia donde va ese enemigo
	call mira_a_quien_da		;a820   ; a los tres enemigos
	ld a,(ix+000h)		;a823   ; 1, escondido
	and a			;a826
	ret nz			;a827
	call suena_el_golpe		;a828   ; voz B
	ld a,(0e119h)		;a82b   ; la patada: 0, a la derecha; 1, a la izquierda
	and a			;a82e
	jr nz,saca_la_pierna_p5		;a82f
	ld hl,0ac06h		;a831
	ld de,07ea0h		;a834
	call sube_un_dibujo		;a837   ; HL, el dibujo; DE, a donde
	ret			;a83a
saca_la_pierna_p5:
	ld ix,0ac07h		;a83b
	ld hl,03ea0h		;a83f   ; el dibujo del sprite 53
	ld b,004h		;a842
	call sube_B_sprites_del_reves		;a844   ; mirando a la izquierda
	ret			;a847
saca_la_pierna_p6:
	ld a,(0e110h)		;a848   ; la columna del maestro
	ld (ix+002h),a		;a84b   ; su columna
	ld (0e107h),a		;a84e   ; 1, esta pegando
	ret			;a851
sube_B_sprites_del_reves:		; mirando a la izquierda
	nop			;a852   ; le da tiempo al chip de video
sube_B_sprites_del_reves_p1:
	push bc			;a853
	call sube_un_sprite_del_reves		;a854   ; Punto a punto
	ld de,00020h		;a857   ; un renglon de la pantalla
	add hl,de			;a85a
	pop bc			;a85b
	djnz sube_B_sprites_del_reves_p1		;a85c
	ret			;a85e
patada_hacia_la_izquierda:
	ld a,001h		;a85f
	ld (0e152h),a		;a861   ; 1, al pegar se echa atras
	call que_fase_es		;a864   ; Cero, la de las vasijas
	jr nz,patada_hacia_la_izquierda_p1		;a867
	ld (0e107h),a		;a869   ; 1, esta pegando
patada_hacia_la_izquierda_p1:
	call a_la_izquierda_p2		;a86c
	jr nz,patada_hacia_la_izquierda_p2		;a86f
	ld a,001h		;a871
	ld (0e107h),a		;a873   ; 1, esta pegando
	ret			;a876
patada_hacia_la_izquierda_p2:
	ld a,001h		;a877   ; el maestro
	call busca_la_ficha		;a879   ; La de la cosa A
	ld a,(ix+002h)		;a87c   ; su columna
	sub 010h		;a87f   ; 16 puntos mas a la izquierda
	ld (ix+002h),a		;a881   ; su columna
	ld a,(ix+001h)		;a884   ; su linea
	add a,018h		;a887   ; 24 puntos mas abajo
	ld c,001h		;a889
	call caracter_en_la_linea_A		;a88b   ; HL, la fila; A, la columna
	call mira_si_cabe_a_la_izquierda		;a88e   ; C, a cero si no
	ld a,001h		;a891
	ld (0e119h),a		;a893   ; la patada: 0, a la derecha; 1, a la izquierda
	jp saca_la_pierna		;a896

; ----------------------------------------------------------------------
; DATOS registros_del_video: Los ocho registros
;   0xa899..0xa8a1  (8 bytes)
DATA_registros_del_video:
	defb 002h,0c2h,006h,0ffh,003h,038h,007h,003h	; a899  .....8..

; ----------------------------------------------------------------------
; DATOS dibujos_del_maestro: Cuantos, y 13 sprites de 16 por 16. Los que miran
;   a la izquierda se sacan dandoles la vuelta
;   0xa8a1..0xaa42  (417 bytes)
DATA_dibujos_del_maestro:
	defb 034h,000h,000h,000h,000h,000h,003h,007h,003h,001h,001h,003h,003h,003h,007h,006h	; a8a1  4...............
	defb 00eh,000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,000h,090h,090h,090h,010h,010h	; a8b1  ................
	defb 030h,000h,000h,000h,005h,003h,000h,000h,000h,000h,003h,007h,007h,007h,007h,007h	; a8c1  0...............
	defb 007h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; a8d1  ................
	defb 0e0h,00ch,01ch,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8e1  ................
	defb 000h,010h,010h,010h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8f1  ....0...........
	defb 000h,001h,001h,001h,001h,005h,00dh,01dh,018h,018h,018h,018h,018h,018h,018h,078h	; a901  ...............x
	defb 000h,0e0h,0e0h,0e0h,0e0h,0c0h,0c0h,0c0h,0c0h,0e0h,060h,070h,030h,030h,038h,018h	; a911  ..........`p008.
	defb 078h,000h,000h,000h,000h,000h,003h,007h,003h,001h,001h,001h,001h,001h,001h,000h	; a921  x...............
	defb 000h,000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,080h,0c0h,0c0h,0c0h,0c0h,0c0h	; a931  ................
	defb 0c0h,000h,000h,000h,00ah,007h,000h,000h,000h,000h,003h,003h,003h,003h,003h,003h	; a941  ................
	defb 003h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; a951  ................
	defb 0c0h,000h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a961  ................
	defb 000h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a971  ................
	defb 000h,001h,001h,003h,003h,007h,007h,00eh,00eh,007h,003h,001h,000h,001h,001h,001h	; a981  ................
	defb 007h,0e0h,0e0h,0e0h,080h,040h,0c0h,0c0h,0c0h,000h,080h,0c0h,0c0h,060h,0e0h,080h	; a991  .....@.......`..
	defb 080h,000h,000h,000h,000h,000h,006h,00fh,007h,003h,001h,003h,001h,000h,000h,000h	; a9a1  ................
	defb 00ch,000h,000h,000h,000h,000h,000h,000h,080h,080h,000h,080h,0c0h,0e0h,070h,038h	; a9b1  ..............p8
	defb 01ch,000h,000h,000h,008h,007h,007h,007h,007h,000h,007h,007h,007h,007h,007h,007h	; a9c1  ................
	defb 003h,000h,000h,000h,000h,080h,080h,080h,080h,080h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; a9d1  ................
	defb 080h,01ch,038h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9e1  ..80............
	defb 000h,00eh,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9f1  ................
	defb 000h,003h,003h,003h,007h,007h,00fh,01eh,00ch,00ch,01ch,01ch,018h,018h,018h,018h	; aa01  ................
	defb 078h,0c0h,0c0h,0c0h,080h,000h,040h,0c0h,060h,060h,070h,030h,030h,038h,018h,018h	; aa11  x.....@.``p008..
	defb 078h,001h,001h,001h,001h,005h,00dh,00dh,00bh,003h,001h,001h,001h,001h,001h,001h	; aa21  x...............
	defb 007h,0e0h,0e0h,0e0h,0c0h,0c0h,0c0h,080h,080h,080h,080h,0c0h,0e0h,0b0h,0f0h,080h	; aa31  ................
	defb 080h	; aa41

; ----------------------------------------------------------------------
; DATOS huecos_de_otras_posturas: Que lineas son iguales a la de arriba
;   0xaa42..0xaa74  (50 bytes)
DATA_huecos_de_otras_posturas:
	defb 00dh,02dh,044h,064h,072h,082h,090h,0ach,0a5h,0b0h,0c5h,0deh,0fah,0f4h,00dh,013h	; aa42  .-Ddr...........
	defb 02dh,034h,044h,064h,08bh,084h,090h,0abh,0a4h,0b0h,0c4h,0deh,0e5h,0feh,00dh,02dh	; aa52  -4Dd...........-
	defb 044h,052h,064h,08ch,085h,090h,0a2h,0b0h,0dah,0d4h,0e5h,0feh,00ch,02ch,04ch,06ch	; aa62  DRd..........,Ll
	defb 08ch,0ach	; aa72

; ----------------------------------------------------------------------
; DATOS dibujos_de_otras_posturas: Las demas lineas: el maestro de frente y de
;   espaldas
;   0xaa74..0xab85  (273 bytes)
DATA_dibujos_de_otras_posturas:
	defb 03ch,000h,007h,007h,007h,003h,00bh,019h,018h,038h,030h,030h,000h,0c0h,0c0h,0c0h	; aa74  <........800....
	defb 080h,0a0h,030h,030h,030h,030h,038h,000h,000h,002h,003h,007h,007h,000h,00fh,00fh	; aa84  ..00008.........
	defb 00fh,00fh,007h,007h,000h,000h,040h,080h,0c0h,0c0h,000h,0e0h,030h,010h,000h,000h	; aa94  ......@.....0...
	defb 018h,000h,000h,007h,003h,007h,007h,007h,006h,006h,00eh,0c0h,080h,0c0h,0c0h,0e0h	; aaa4  ................
	defb 0e0h,0e0h,060h,060h,070h,000h,000h,003h,003h,003h,001h,005h,00ch,000h,0e0h,0e0h	; aab4  ..``p...........
	defb 0e0h,0c0h,0d0h,098h,018h,000h,000h,002h,001h,003h,003h,001h,007h,007h,007h,007h	; aac4  ................
	defb 003h,003h,000h,000h,040h,0c0h,0e0h,0e0h,000h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,00ch	; aad4  ....@...........
	defb 000h,000h,018h,000h,000h,007h,001h,007h,007h,003h,003h,007h,0f0h,0c0h,0f0h,0e0h	; aae4  ................
	defb 0e0h,060h,060h,070h,000h,003h,003h,003h,001h,005h,00ch,00ch,00ch,00ch,01ch,000h	; aaf4  .``p............
	defb 0e0h,0e0h,0e0h,0c0h,0d0h,098h,018h,01ch,00ch,00ch,000h,000h,002h,001h,003h,003h	; ab04  ................
	defb 001h,007h,000h,000h,040h,0c0h,0e0h,0e0h,000h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,018h	; ab14  ....@...........
	defb 000h,000h,00ch,008h,000h,000h,003h,001h,003h,003h,007h,007h,007h,006h,006h,00eh	; ab24  ................
	defb 000h,0e0h,0c0h,0e0h,0e0h,0e0h,060h,060h,070h,000h,007h,005h,007h,006h,003h,00bh	; ab34  ......``p.......
	defb 019h,018h,038h,030h,030h,000h,0c0h,040h,0c0h,0c0h,080h,0a0h,030h,030h,030h,030h	; ab44  ..800..@....0000
	defb 038h,000h,003h,002h,003h,003h,001h,005h,00ch,00ch,00ch,008h,008h,000h,0e0h,0a0h	; ab54  8...............
	defb 0e0h,060h,0c0h,0d0h,098h,018h,018h,008h,008h,000h,003h,002h,003h,003h,001h,005h	; ab64  .`..............
	defb 00ch,00ch,00ch,00ch,01ch,000h,0e0h,0a0h,0e0h,060h,0c0h,0d0h,098h,018h,01ch,00ch	; ab74  .........`......
	defb 00ch	; ab84

; ----------------------------------------------------------------------
; DATOS dibujos_del_puno: Cuatro sprites
;   0xab85..0xac06  (129 bytes)
DATA_dibujos_del_puno:
	defb 010h,000h,000h,000h,000h,000h,001h,007h,000h,000h,004h,006h,003h,003h,001h,000h	; ab85  ................
	defb 000h,000h,000h,080h,081h,083h,003h,033h,03bh,01fh,00fh,004h,000h,080h,080h,000h	; ab95  .......3;.......
	defb 000h,000h,000h,000h,000h,002h,007h,00fh,00fh,00fh,00fh,007h,007h,00fh,007h,007h	; aba5  ................
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,0b0h,0f0h,0f0h,0ffh,0ffh,0ffh	; abb5  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abc5  ................
	defb 000h,000h,000h,000h,000h,000h,00ch,006h,007h,00eh,01ch,038h,070h,0f0h,0e0h,0e0h	; abd5  ...........8p...
	defb 0c0h,0ffh,01fh,01eh,01eh,01eh,01ch,01ch,01ch,00ch,00ch,00ch,00ch,00ch,03ch,01ch	; abe5  ..............<.
	defb 004h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abf5  ................
	defb 000h	; ac05

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_patada: Cuatro sprites
;   0xac06..0xac87  (129 bytes)
DATA_dibujos_de_la_patada:
	defb 010h,006h,00fh,01eh,01ch,000h,01fh,05fh,0dfh,0c0h,040h,000h,000h,000h,000h,000h	; ac06  ......._..@.....
	defb 000h,000h,000h,000h,000h,000h,0feh,0f6h,000h,000h,000h,000h,000h,000h,000h,000h	; ac16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,005h,01eh,01eh,01eh,01eh,000h,03eh,03eh,03eh	; ac26  .............>>>
	defb 03eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac36  >...............
	defb 000h,03eh,03eh,03ch,078h,07ch,07fh,0ffh,0f7h,0e0h,0c0h,000h,000h,000h,000h,000h	; ac46  .>><x|..........
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0f0h,000h	; ac56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,003h,00fh,01eh,03ch,070h,0e0h	; ac76  .............<p.
	defb 0f8h	; ac86

; ----------------------------------------------------------------------
; DATOS un_enemigo_que_llega: Cinco dibujos, cada vez mas grande
;   0xac87..0xad6c  (229 bytes)
DATA_un_enemigo_que_llega:
	defb 004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,007h,003h,003h,002h	; ac87  ................
	defb 002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,080h,080h,080h	; ac97  ................
	defb 080h,004h,000h,000h,000h,000h,000h,000h,001h,001h,007h,005h,005h,003h,002h,002h	; aca7  ................
	defb 002h,002h,000h,000h,000h,000h,000h,000h,080h,080h,0e0h,0a0h,0a0h,0e0h,040h,040h	; acb7  ..............@@
	defb 040h,000h,004h,001h,001h,001h,000h,007h,005h,005h,004h,005h,007h,003h,003h,001h	; acc7  @...............
	defb 003h,000h,000h,0c0h,0c0h,0c0h,080h,0f0h,0d0h,0d0h,090h,0c0h,060h,060h,060h,060h	; acd7  ............````
	defb 060h,040h,060h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,002h,003h	; ace7  `@`.............
	defb 001h,036h,03fh,036h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h	; acf7  .6?6............
	defb 080h,06ch,0fch,06ch,037h,037h,031h,027h,02fh,006h,006h,006h,006h,006h,006h,006h	; ad07  .l.l771'/.......
	defb 006h,002h,006h,000h,0ech,0ech,08ch,0ech,0fch,068h,06ch,060h,060h,060h,040h,060h	; ad17  .........hl```@`
	defb 060h,000h,000h,000h,008h,000h,000h,007h,005h,007h,007h,002h,001h,076h,07fh,076h	; ad27  `............v.v
	defb 077h,077h,077h,077h,023h,000h,000h,0e0h,020h,0e0h,0e0h,040h,080h,060h,0feh,06eh	; ad37  wwww#... ..@.`.n
	defb 0eeh,0eeh,0eeh,0e4h,0ceh,071h,077h,076h,024h,074h,074h,00ch,01ch,01ch,008h,01ch	; ad47  .....qwv$tt.....
	defb 01ch,000h,000h,000h,000h,08eh,0f2h,07ch,07ah,03ah,038h,038h,038h,038h,038h,038h	; ad57  .......|z:888888
	defb 038h,038h,010h,038h,038h	; ad67

; ----------------------------------------------------------------------
; DATOS enemigo_de_lado: Tres posturas
;   0xad6c..0xae2f  (195 bytes)
DATA_enemigo_de_lado:
	defb 008h,000h,000h,03eh,034h,03fh,03eh,03ch,01ch,07eh,07fh,0ffh,0ffh,0feh,0beh,03ch	; ad6c  ...>4?><.~.....<
	defb 018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bfh,0fbh,080h,000h,000h,000h	; ad7c  ................
	defb 000h,03ch,076h,062h,076h,03ch,03ch,05eh,06eh,06fh,06fh,077h,073h,073h,071h,07dh	; ad8c  .<vbv<<^noowssq}
	defb 07dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,0c0h,0f0h	; ad9c  }...............
	defb 0f0h,008h,000h,000h,03eh,032h,03fh,03eh,03ch,01ch,07eh,07eh,07eh,07eh,07ch,03eh	; adac  ....>2?><.~~~~|>
	defb 03fh,01ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,038h,0f8h	; adbc  ?.............8.
	defb 0e0h,0c0h,03ch,076h,062h,076h,03ch,03ch,03ch,03ch,01ch,01ch,01ch,01ch,01ch,01ch	; adcc  ..<vbv<<<<......
	defb 01fh,01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; addc  ................
	defb 000h,000h,008h,000h,000h,03eh,034h,03fh,03eh,03ch,01ch,07eh,07fh,07fh,07fh,07ch	; adec  .....>4?><.~...|
	defb 07fh,03eh,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0dfh,0fbh,040h,000h	; adfc  .>............@.
	defb 0c0h,0c0h,000h,03ch,06ah,076h,06ah,03ch,03dh,03dh,07bh,07bh,07bh,077h,077h,0f3h	; ae0c  ...<jvj<=={{{ww.
	defb 0e3h,0fbh,0fbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h	; ae1c  ................
	defb 080h,0e0h,0e0h	; ae2c

; ----------------------------------------------------------------------
; DATOS enemigo_que_baja: Tres posturas
;   0xae2f..0xaef2  (195 bytes)
DATA_enemigo_que_baja:
	defb 008h,000h,000h,007h,005h,007h,007h,002h,001h,077h,07fh,077h,077h,077h,077h,077h	; ae2f  .........w.wwwww
	defb 023h,000h,000h,0e0h,020h,0e0h,0e0h,040h,080h,0e0h,0feh,0eeh,0eeh,0eeh,0eeh,0e4h	; ae3f  #... ..@........
	defb 0ceh,071h,077h,076h,024h,074h,074h,00ch,01ch,01ch,008h,01ch,01ch,000h,000h,000h	; ae4f  .qwv$tt.........
	defb 000h,08eh,0f2h,07ch,07ah,03ah,038h,038h,038h,038h,038h,038h,038h,038h,010h,038h	; ae5f  ...|z:88888888.8
	defb 038h,008h,000h,000h,007h,004h,007h,007h,002h,001h,077h,07fh,077h,077h,077h,077h	; ae6f  8.........w.wwww
	defb 027h,073h,000h,000h,0e0h,0a0h,0e0h,0e0h,040h,080h,0e0h,0feh,0eeh,0eeh,0eeh,0eeh	; ae7f  's......@.......
	defb 0e4h,0ceh,07ah,04fh,03eh,05ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,008h	; ae8f  ..zO>\..........
	defb 01ch,01ch,08eh,0f2h,07ch,07ah,03ah,038h,038h,038h,038h,038h,038h,038h,038h,010h	; ae9f  ....|z:88888888.
	defb 038h,038h,008h,000h,000h,007h,005h,007h,007h,002h,001h,007h,07fh,077h,077h,077h	; aeaf  88...........www
	defb 077h,027h,073h,000h,000h,0e0h,020h,0e0h,0e0h,040h,080h,0e0h,0feh,0eeh,0eeh,0eeh	; aebf  w's... ..@......
	defb 0eeh,0eeh,0c4h,071h,04fh,03eh,05eh,05ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; aecf  ...qO>^\........
	defb 008h,01ch,01ch,08eh,0eeh,06eh,024h,02eh,02eh,030h,038h,038h,010h,038h,038h,000h	; aedf  .....n$..088.88.
	defb 000h,000h,000h	; aeef

; ----------------------------------------------------------------------
; DATOS enemigo_que_sube: Tres posturas
;   0xaef2..0xafb5  (195 bytes)
DATA_enemigo_que_sube:
	defb 008h,000h,000h,007h,007h,007h,007h,003h,001h,077h,07fh,077h,077h,077h,077h,077h	; aef2  .........w.wwwww
	defb 023h,000h,000h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,0e0h,0feh,0eeh,0eeh,0eeh,0eeh,0e4h	; af02  #...............
	defb 0ceh,071h,077h,076h,024h,074h,074h,00ch,01ch,01ch,008h,01ch,01ch,000h,000h,000h	; af12  .qwv$tt.........
	defb 000h,08eh,0f2h,07ch,07ah,03ah,038h,038h,038h,038h,038h,038h,038h,038h,010h,038h	; af22  ...|z:88888888.8
	defb 038h,008h,000h,000h,007h,007h,007h,007h,003h,001h,007h,07fh,077h,077h,077h,077h	; af32  8...........wwww
	defb 027h,073h,000h,000h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,0e0h,0feh,0eeh,0eeh,0eeh,0eeh	; af42  's..............
	defb 0e4h,0ceh,07ah,04fh,03eh,05ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,008h	; af52  ..zO>\..........
	defb 01ch,01ch,08eh,0f2h,07ch,07ah,03ah,038h,038h,038h,038h,038h,038h,038h,038h,010h	; af62  ....|z:88888888.
	defb 038h,038h,008h,000h,000h,007h,007h,007h,007h,003h,001h,007h,07fh,077h,077h,077h	; af72  88...........www
	defb 077h,027h,073h,000h,000h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,0eeh,0feh,0eeh,0eeh,0eeh	; af82  w's.............
	defb 0eeh,0eeh,0c4h,071h,04fh,03eh,05eh,05ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch	; af92  ...qO>^\........
	defb 008h,01ch,01ch,08eh,0eeh,06eh,024h,02eh,02eh,030h,038h,038h,010h,038h,038h,000h	; afa2  .....n$..088.88.
	defb 000h,000h,000h	; afb2

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_estrella: Dos
;   0xafb5..0xaff7  (66 bytes)
DATA_dibujos_de_la_estrella:
	defb 004h,007h,01fh,03fh,07eh,07ch,07ch,0fch,0ffh,0e3h,0f3h,0ffh,07fh,07fh,03fh,01fh	; afb5  ...?~||.......?.
	defb 007h,0e0h,0f8h,0fch,0feh,0feh,0ffh,0cfh,0c7h,0ffh,0ffh,03fh,03eh,07eh,0fch,0f8h	; afc5  ...........?>~..
	defb 0e0h,004h,007h,01eh,03fh,07bh,073h,0e7h,0e7h,0e3h,0ffh,0ffh,0e6h,070h,07ch,03fh	; afd5  ....?{s......p|?
	defb 01fh,007h,0e0h,0f8h,0fch,01eh,00eh,067h,0ffh,0ffh,0c7h,0e7h,0e7h,0ceh,0deh,0fch	; afe5  .......g........
	defb 0f8h,0e0h	; aff5

; ----------------------------------------------------------------------
; DATOS dibujos_del_cuchillo: Dos
;   0xaff7..0xb039  (66 bytes)
DATA_dibujos_del_cuchillo:
	defb 004h,000h,000h,000h,000h,000h,000h,0ffh,060h,03fh,00fh,000h,000h,000h,000h,000h	; aff7  ........`?......
	defb 000h,000h,000h,000h,000h,018h,030h,0f0h,07fh,0ffh,0f0h,030h,000h,000h,000h,000h	; b007  ......0....0....
	defb 000h,004h,000h,000h,000h,000h,000h,000h,03fh,0ffh,060h,01fh,000h,000h,000h,000h	; b017  ........?.`.....
	defb 000h,000h,000h,000h,000h,000h,030h,060h,0ffh,0d5h,07fh,0c0h,060h,030h,000h,000h	; b027  ......0`....`0..
	defb 000h,000h	; b037

; ----------------------------------------------------------------------
; DATOS huecos_de_la_llave: Lo mismo que el otro
;   0xb039..0xb03d  (4 bytes)
DATA_huecos_de_la_llave:
	defb 00ah,010h,02ah,030h	; b039

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_llave: Los tres trozos
;   0xb03d..0xb06c  (47 bytes)
DATA_dibujos_de_la_llave:
	defb 008h,000h,007h,018h,020h,018h,007h,000h,000h,0c0h,030h,008h,030h,0c0h,000h,000h	; b03d  .... .....0.0...
	defb 001h,001h,001h,001h,000h,000h,001h,001h,003h,007h,01fh,01fh,00fh,007h,000h,000h	; b04d  ................
	defb 0f8h,048h,0f8h,0f8h,090h,0b8h,0fch,0fch,05eh,0bfh,06fh,0c7h,0efh,0ffh,03ch	; b05d  .H......^.o...<

; ----------------------------------------------------------------------
; DATOS huecos_de_la_nube: Lo mismo
;   0xb06c..0xb078  (12 bytes)
DATA_huecos_de_la_nube:
	defb 04ah,05ah,055h,06ch,07ah,073h,08ch,085h,09ah,093h,0ach,0bah	; b06c  JZUlzs......

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_nube: La de los golpes y el aro de los muertos
;   0xb078..0xb0b7  (63 bytes)
DATA_dibujos_de_la_nube:
	defb 00ch,000h,001h,003h,003h,01fh,07fh,0f7h,0e3h,0e3h,0f7h,07fh,01fh,003h,003h,001h	; b078  ................
	defb 000h,0f8h,0feh,087h,073h,0f9h,0fch,0ffh,0ffh,0ffh,0ffh,0fch,0f9h,073h,087h,0feh	; b088  ....s........s..
	defb 0f8h,000h,080h,080h,0ffh,0f0h,0ffh,0ffh,080h,080h,000h,000h,0ffh,000h,0ffh,0ffh	; b098  ................
	defb 000h,000h,0ffh,0ffh,01fh,000h,0ffh,013h,0f9h,0fdh,0ffh,0bfh,0bfh,087h,087h	; b0a8  ...............

; ----------------------------------------------------------------------
; DATOS ultimo_sprite: Linea D0h: no se pintan mas
;   0xb0b7..0xb0bc  (5 bytes)
DATA_ultimo_sprite:
	defb 0d0h,0d0h,0d0h,0d0h,0d0h	; b0b7

; ----------------------------------------------------------------------
; DATOS fichas_del_principio: Veinte cosas: numero y siete datos
;   0xb0bc..0xb15c  (160 bytes)
DATA_fichas_del_principio:
	defb 001h,000h,080h,078h,000h,009h,002h,000h,002h,000h,080h,078h,004h,001h,002h,000h	; b0bc  ...x.......x....
	defb 003h,000h,090h,078h,008h,009h,002h,000h,004h,000h,090h,078h,00ch,001h,002h,000h	; b0cc  ...x.......x....
	defb 020h,001h,000h,000h,078h,003h,000h,000h,021h,001h,000h,000h,07ch,003h,000h,000h	; b0dc   ...x...!...|...
	defb 022h,001h,000h,000h,080h,003h,000h,000h,007h,001h,090h,080h,068h,004h,001h,000h	; b0ec  "...........h...
	defb 008h,001h,0a0h,080h,06ch,004h,001h,000h,009h,001h,090h,040h,070h,006h,001h,000h	; b0fc  ....l......@p...
	defb 00ah,001h,0a0h,040h,074h,006h,001h,000h,00bh,001h,000h,000h,084h,004h,001h,000h	; b10c  ...@t...........
	defb 00ch,001h,000h,000h,088h,004h,001h,000h,005h,001h,000h,000h,0f8h,008h,000h,000h	; b11c  ................
	defb 006h,001h,000h,000h,0fch,008h,000h,000h,014h,001h,000h,000h,0ech,008h,000h,000h	; b12c  ................
	defb 015h,001h,000h,000h,0ech,008h,000h,000h,010h,001h,000h,000h,0f4h,00ch,001h,006h	; b13c  ................
	defb 012h,001h,000h,000h,0f0h,005h,001h,006h,016h,001h,000h,000h,0e8h,009h,000h,000h	; b14c  ................

; ----------------------------------------------------------------------
; DATOS posturas_hacia_la_derecha: Cuatro de cuatro
;   0xb15c..0xb16c  (16 bytes)
DATA_posturas_hacia_la_derecha:
	defb 000h,004h,008h,00ch,010h,014h,018h,01ch,020h,024h,028h,02ch,010h,014h,018h,030h	; b15c  ........ $(,...0

; ----------------------------------------------------------------------
; DATOS posturas_hacia_la_izquierda: Cuatro de cuatro
;   0xb16c..0xb17c  (16 bytes)
DATA_posturas_hacia_la_izquierda:
	defb 034h,038h,03ch,040h,044h,048h,04ch,050h,054h,058h,05ch,060h,044h,048h,04ch,064h	; b16c  48<@DHLPTX\`DHLd

; ----------------------------------------------------------------------
; DATOS posturas_hacia_arriba: Cuatro de cuatro
;   0xb17c..0xb18c  (16 bytes)
DATA_posturas_hacia_arriba:
	defb 098h,09ch,0a0h,0a4h,0a8h,0ach,0b0h,0b4h,0b8h,0bch,0c0h,0c4h,0a8h,0ach,0b0h,0b4h	; b17c  ................

; ----------------------------------------------------------------------
; DATOS posturas_hacia_abajo: Cuatro de cuatro
;   0xb18c..0xb19c  (16 bytes)
DATA_posturas_hacia_abajo:
	defb 0c8h,09ch,0a0h,0a4h,0cch,0ach,0b0h,0b4h,0d0h,0bch,0c0h,0c4h,0cch,0ach,0b0h,0b4h	; b18c  ................

; ----------------------------------------------------------------------
; DATOS por_donde_llegan: Linea y columna de cada paso
;   0xb19c..0xb1aa  (14 bytes)
DATA_por_donde_llegan:
	defb 03ch,088h,044h,078h,054h,074h,064h,078h,07ch,070h,080h,050h,084h,098h	; b19c  <.DxTtdx|p.P..

; ----------------------------------------------------------------------
; DATOS lo_que_no_se_pisa: Los caracteres de las columnas y de las vasijas
;   0xb1aa..0xb1c6  (28 bytes)
DATA_lo_que_no_se_pisa:
	defb 000h,005h,006h,007h,008h,017h,018h,019h,029h,02ah,06dh,06eh,06fh,070h,071h,072h	; b1aa  ........)*mnopqr
	defb 073h,074h,075h,076h,077h,078h,079h,07ah,07bh,07ch,09dh,0ffh	; b1ba  stuvwxyz{|..

; ----------------------------------------------------------------------
; DATOS lo_que_no_se_pisa_al_pegar: Solo la pared
;   0xb1c6..0xb1c8  (2 bytes)
DATA_lo_que_no_se_pisa_al_pegar:
	defb 09dh,0ffh	; b1c6

; ----------------------------------------------------------------------
; DATOS sin_leer: Diez bytes que no lee nadie
;   0xb1c8..0xb1d2  (10 bytes)
DATA_sin_leer:
	defb 0e8h,0c8h,078h,0e0h,088h,018h,030h,078h,020h,088h	; b1c8  ..x...0x .

; ----------------------------------------------------------------------
; DATOS donde_van_las_vasijas: Sesenta sitios
;   0xb1d2..0xb20e  (60 bytes)
DATA_donde_van_las_vasijas:
	defb 000h,003h,03dh,05dh,004h,005h,06eh,03fh,03ch,001h,069h,079h,041h,042h,06fh,00ah	; b1d2  ..=]..n?<.iyABo.
	defb 00eh,059h,082h,009h,053h,054h,086h,065h,02bh,01ah,028h,071h,027h,00ch,0a5h,0c6h	; b1e2  .Y..ST.e+.(q'...
	defb 0f6h,0f2h,09bh,0bah,0c3h,08ah,0a6h,0f3h,0f0h,0f5h,0c4h,09ch,0b9h,0afh,0c2h,0feh	; b1f2  ................
	defb 0fah,0adh,0a4h,0e0h,0cfh,093h,0fch,0f8h,0dch,0cbh,0f7h,0fbh	; b202  ............

; ----------------------------------------------------------------------
; DATOS letrero_player: "PLAYER     READY"
;   0xb20e..0xb21e  (16 bytes)
DATA_letrero_player:
	defb 050h,04ch,041h,059h,045h,052h,09eh,09eh,09eh,09eh,09eh,052h,045h,041h,044h,059h	; b20e  PLAYER.....READY

; ----------------------------------------------------------------------
; DATOS letrero_game_over: "GAME  OVER "
;   0xb21e..0xb22a  (12 bytes)
DATA_letrero_game_over:
	defb 09eh,047h,041h,04dh,045h,09eh,09eh,04fh,056h,045h,052h,09eh	; b21e  .GAME..OVER.

; ----------------------------------------------------------------------
; DATOS rayas_de_la_barra: Los doce caracteres de la derecha del marcador
;   0xb22a..0xb236  (12 bytes)
DATA_rayas_de_la_barra:
	defb 0a0h,0a2h,0a1h,0a0h,0a3h,0a1h,0a0h,0a4h,0a1h,0a0h,0a5h,0a1h	; b22a  ............

; ----------------------------------------------------------------------
; DATOS donde_va_la_llave: Tres sitios: direccion, linea y columna
;   0xb236..0xb242  (12 bytes)
DATA_donde_va_la_llave:
	defb 015h,001h,040h,0a8h,0c3h,000h,030h,018h,04dh,002h,090h,068h	; b236  ..@...0.M..h

; ----------------------------------------------------------------------
; DATOS letreros_del_titulo: "ASCII COPORATION", con la errata; "PRESENTS",
;   "MASS TAEL LTD'S", "KUNG FU MASTER" y "(C)1983 MASS TAEL LTD"
;   0xb242..0xb297  (85 bytes)
DATA_letreros_del_titulo:
	defb 005h,008h,058h,010h,041h,053h,043h,049h,049h,05dh,043h,04fh,050h,04fh,052h,041h	; b242  ..X.ASCII]COPORA
	defb 054h,049h,04fh,04eh,04ch,058h,008h,050h,052h,045h,053h,045h,04eh,054h,053h,089h	; b252  TIONLX.PRESENTS.
	defb 058h,00dh,04dh,041h,053h,053h,05dh,054h,041h,045h,04ch,05dh,04ch,054h,044h,049h	; b262  X.MASS]TAEL]LTDI
	defb 059h,00eh,04bh,055h,04eh,047h,05dh,046h,055h,05dh,04dh,041h,053h,054h,045h,052h	; b272  Y.KUNG]FU]MASTER
	defb 0c7h,05ah,012h,031h,039h,038h,033h,05dh,04dh,041h,053h,053h,05dh,054h,041h,045h	; b282  .Z.1983]MASS]TAE
	defb 04ch,05dh,04ch,054h,044h	; b292

; ----------------------------------------------------------------------
; DATOS letreros_del_menu: Los niveles para uno y para dos
;   0xb297..0xb328  (145 bytes)
DATA_letreros_del_menu:
	defb 008h,04bh,058h,008h,049h,05dh,050h,04ch,041h,059h,045h,052h,0a6h,058h,012h,031h	; b297  .KX.I]PLAYER.X.1
	defb 05dh,05dh,05dh,05dh,050h,052h,041h,043h,054h,049h,043h,045h,05dh,04fh,04eh,04ch	; b2a7  ]]]]PRACTICE]ONL
	defb 059h,0e6h,058h,010h,032h,05dh,05dh,05dh,05dh,04eh,04fh,052h,04dh,041h,04ch,05dh	; b2b7  Y.X.2]]]]NORMAL]
	defb 050h,04ch,041h,059h,026h,059h,011h,033h,05dh,05dh,05dh,05dh,041h,052h,043h,041h	; b2c7  PLAY&Y.3]]]]ARCA
	defb 044h,045h,05dh,04ch,045h,056h,045h,04ch,0cbh,059h,00ah,049h,049h,05dh,050h,04ch	; b2d7  DE]LEVEL.Y.II]PL
	defb 041h,059h,045h,052h,053h,026h,05ah,012h,034h,05dh,05dh,05dh,05dh,050h,052h,041h	; b2e7  AYERS&Z.4]]]]PRA
	defb 043h,054h,049h,043h,045h,05dh,04fh,04eh,04ch,059h,066h,05ah,010h,035h,05dh,05dh	; b2f7  CTICE]ONLYfZ.5]]
	defb 05dh,05dh,04eh,04fh,052h,04dh,041h,04ch,05dh,050h,04ch,041h,059h,0a6h,05ah,011h	; b307  ]]NORMAL]PLAY.Z.
	defb 036h,05dh,05dh,05dh,05dh,041h,052h,043h,041h,044h,045h,05dh,04ch,045h,056h,045h	; b317  6]]]]ARCADE]LEVE
	defb 04ch	; b327

; ----------------------------------------------------------------------
; DATOS letreros_de_las_palancas: "ONE JOYSTICK" y "TWO JOYSTICK"
;   0xb328..0xb352  (42 bytes)
DATA_letreros_de_las_palancas:
	defb 002h,027h,059h,011h,031h,05dh,05dh,05dh,05dh,04fh,04eh,045h,05dh,04ah,04fh,059h	; b328  .'Y.1]]]]ONE]JOY
	defb 053h,054h,049h,043h,04bh,067h,059h,012h,032h,05dh,05dh,05dh,05dh,054h,057h,04fh	; b338  STICKgY.2]]]]TWO
	defb 05dh,04ah,04fh,059h,053h,054h,049h,043h,04bh,053h	; b348  ]JOYSTICKS

; ----------------------------------------------------------------------
; DATOS como_rodear: Ocho grupos de cinco: donde estaba, hacia donde iba y por
;   donde prueba
;   0xb352..0xb37a  (40 bytes)
DATA_como_rodear:
	defb 002h,004h,001h,003h,001h,002h,003h,001h,004h,001h,001h,004h,002h,003h,002h,001h	; b352  ................
	defb 003h,002h,004h,002h,002h,004h,003h,003h,001h,001h,004h,003h,003h,001h,002h,003h	; b362  ................
	defb 004h,004h,001h,001h,003h,004h,004h,002h	; b372  ........

; ----------------------------------------------------------------------
; DATOS como_seguir_rodeando: Cuatro listas de ocho
;   0xb37a..0xb39a  (32 bytes)
DATA_como_seguir_rodeando:
	defb 003h,004h,004h,003h,004h,003h,003h,004h,004h,003h,003h,004h,003h,004h,004h,003h	; b37a  ................
	defb 002h,001h,001h,002h,001h,002h,002h,001h,001h,002h,002h,001h,002h,001h,001h,002h	; b38a  ................

; ----------------------------------------------------------------------
; DATOS huecos_de_los_caracteres: Que lineas son iguales a la de arriba
;   0xb39a..0xb416  (124 bytes)
DATA_huecos_de_los_caracteres:
	defb 00ah,010h,020h,034h,044h,050h,060h,093h,0b2h,0cbh,0d0h,0e3h,00bh,005h,010h,025h	; b39a  .. 4DP`........%
	defb 03ah,035h,04ah,045h,050h,060h,070h,080h,090h,0a3h,0b3h,0cdh,0d1h,0e2h,002h,012h	; b3aa  :5JEP`p.........
	defb 02bh,025h,03dh,044h,0c5h,0dbh,0f0h,074h,0a3h,0bdh,0c3h,0e3h,0fah,005h,020h,080h	; b3ba  +%=D...t...... .
	defb 0ach,0cdh,010h,05dh,06ch,07ah,080h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h,015h,02ah,040h	; b3ca  ...]lz........*@
	defb 050h,060h,070h,080h,090h,0a0h,0b0h,0c0h,050h,060h,070h,080h,090h,0a0h,0b0h,0c0h	; b3da  P`p.....P`p.....
	defb 01ah,025h,03ch,043h,05ch,07ch,08ah,0dah,0eah,0e5h,0fch,00ah,003h,01ch,015h,02ah	; b3ea  .%<C\|.........*
	defb 023h,03ch,04ah,05bh,06bh,074h,084h,0dah,0e0h,0f0h,00bh,005h,01bh,015h,020h,030h	; b3fa  #<J[kt........ 0
	defb 040h,050h,075h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h,004h,023h,034h	; b40a  @Pu.......#4

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_caracteres: Las salas, las vasijas, los ladrillos y las
;   letras
;   0xb416..0xb77b  (869 bytes)
DATA_dibujos_de_los_caracteres:
	defb 0b6h,022h,0ffh,008h,008h,008h,0ffh,000h,000h,0fch,0f0h,0c0h,080h,0e0h,03fh,00fh	; b416  ."............?.
	defb 003h,001h,013h,0c0h,013h,0c0h,0c0h,080h,080h,0c0h,0f0h,0ffh,0ffh,013h,013h,001h	; b426  ................
	defb 001h,003h,00fh,0ffh,0ffh,000h,000h,003h,000h,000h,000h,001h,003h,007h,00fh,01fh	; b436  ................
	defb 03fh,03fh,07fh,0ffh,0ffh,0c3h,080h,0c1h,0c1h,0c1h,0c1h,081h,0c3h,0ffh,07fh,03fh	; b446  ??.............?
	defb 01fh,00fh,00fh,01fh,03fh,07fh,0ffh,0e7h,083h,0a3h,0a1h,0a0h,0a0h,081h,0e7h,0ffh	; b456  ....?...........
	defb 0ffh,0fch,0f0h,0c0h,0ffh,03fh,00fh,003h,0c0h,003h,0d8h,00bh,008h,0c0h,0f0h,0fch	; b466  .....?..........
	defb 0ffh,007h,00fh,03fh,0ffh,0e7h,0e3h,0e1h,000h,0ffh,000h,000h,0ffh,000h,000h,01fh	; b476  ...?............
	defb 00fh,00fh,01fh,03fh,07fh,0c0h,0d0h,0d8h,003h,003h,00bh,0ffh,000h,0ffh,0ffh,000h	; b486  ...?............
	defb 0ffh,0ffh,0ffh,000h,000h,0ffh,07fh,03fh,01fh,00fh,00fh,01fh,000h,07fh,0a1h,0a0h	; b496  .......?........
	defb 081h,0e7h,0ffh,0ffh,000h,0ffh,0e0h,0f0h,0fch,0ffh,000h,000h,0ffh,0ffh,007h,00fh	; b4a6  ................
	defb 03fh,0ffh,000h,000h,0ffh,0ffh,0e0h,0e0h,080h,080h,000h,000h,0ffh,0ffh,013h,013h	; b4b6  ?...............
	defb 001h,001h,000h,000h,0ffh,0ffh,07fh,03fh,01fh,00fh,000h,01fh,03fh,07fh,0a1h,0a0h	; b4c6  .......?....?...
	defb 081h,0e7h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,03fh,07fh,0ffh,0ffh,000h,000h,0ffh	; b4d6  .........?......
	defb 0ffh,0e7h,000h,01ch,022h,026h,02ah,032h,022h,01ch,000h,008h,018h,008h,008h,008h	; b4e6  ...."&*2".......
	defb 008h,01ch,000h,01ch,022h,022h,004h,008h,010h,03eh,000h,03eh,004h,008h,004h,002h	; b4f6  ....""...>.>....
	defb 022h,01ch,000h,004h,00ch,014h,014h,03eh,004h,004h,000h,03eh,020h,03ch,002h,002h	; b506  "......>...> <..
	defb 022h,01ch,000h,00ch,010h,020h,03ch,022h,022h,01ch,000h,03eh,002h,004h,008h,000h	; b516  ".... <""..>....
	defb 01ch,022h,022h,01ch,022h,022h,01ch,000h,01ch,022h,022h,01eh,002h,004h,018h,0ffh	; b526  ."".""..."".....
	defb 0ffh,000h,0ffh,0ffh,000h,000h,0c1h,081h,000h,0ffh,07fh,03fh,000h,00fh,00fh,01fh	; b536  ...........?....
	defb 03fh,07fh,03fh,00fh,003h,000h,000h,001h,003h,007h,000h,000h,0c1h,081h,0e7h,0ffh	; b546  ?.?.............
	defb 000h,0ffh,020h,050h,088h,088h,0f8h,088h,088h,000h,000h,070h,088h,080h,080h,080h	; b556  .. P.......p....
	defb 088h,070h,000h,0f0h,088h,088h,088h,088h,088h,0f0h,000h,0f8h,080h,080h,0f0h,080h	; b566  .p..............
	defb 080h,0f8h,000h,0f8h,080h,080h,0f0h,080h,080h,080h,000h,078h,080h,080h,080h,098h	; b576  ...........x....
	defb 088h,078h,000h,000h,070h,020h,020h,020h,020h,020h,070h,000h,008h,088h,070h,000h	; b586  .x..p     p...p.
	defb 088h,090h,0a0h,0c0h,0a0h,090h,088h,000h,080h,0f8h,000h,088h,0d8h,0a8h,0a8h,088h	; b596  ................
	defb 088h,088h,000h,088h,088h,0c8h,0a8h,098h,088h,088h,000h,070h,088h,088h,088h,088h	; b5a6  ...........p....
	defb 088h,070h,000h,0f0h,088h,088h,0f0h,080h,080h,080h,000h,000h,0f0h,088h,088h,0f0h	; b5b6  .p..............
	defb 0a0h,090h,088h,000h,070h,088h,080h,070h,008h,088h,070h,000h,0f8h,020h,020h,020h	; b5c6  ....p..p..p..   
	defb 020h,020h,020h,000h,088h,070h,000h,088h,050h,020h,000h,088h,0a8h,0a8h,0d8h,088h	; b5d6     ..p..P ......
	defb 000h,000h,088h,088h,050h,020h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h	; b5e6  ....P    .......
	defb 00fh,017h,02fh,04eh,08eh,08fh,087h,083h,0f0h,0f8h,0fch,07eh,07fh,0ffh,080h,081h	; b5f6  ../N.......~....
	defb 041h,020h,010h,00fh,03fh,01fh,00fh,08fh,08eh,00ch,018h,0f0h,000h,000h,000h,000h	; b606  A ..?...........
	defb 000h,000h,000h,000h,000h,0c0h,07fh,03fh,018h,01bh,01bh,01bh,03bh,007h,0feh,0fch	; b616  .......?....;...
	defb 018h,0d8h,0d8h,0d8h,0dch,03fh,01bh,00fh,00dh,01bh,039h,073h,0e0h,0fch,098h,0f0h	; b626  .....?....9s....
	defb 0b0h,0b8h,01ch,00eh,007h,0c0h,060h,030h,018h,018h,010h,019h,03bh,003h,01eh,00ch	; b636  ......`0....;...
	defb 008h,048h,0d8h,0d8h,0dch,03fh,01bh,00fh,00dh,01dh,039h,073h,0e0h,0fch,098h,0f0h	; b646  .H...?....9s....
	defb 0b0h,0b8h,01ch,00eh,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h	; b656  ................
	defb 002h,01ch,060h,088h,09ch,09ch,088h,060h,01ch,002h,002h,001h,000h,0f8h,006h,079h	; b666  ..`....`.......y
	defb 08ch,006h,003h,000h,000h,000h,000h,003h,006h,08ch,079h,006h,0f8h,000h,080h,080h	; b676  ..........y.....
	defb 07fh,00fh,000h,000h,000h,07fh,080h,080h,000h,000h,0ffh,0ffh,000h,000h,000h,0ffh	; b686  ................
	defb 000h,000h,0ffh,000h,000h,000h,000h,0f0h,010h,010h,010h,010h,01fh,000h,0ffh,03dh	; b696  ...............=
	defb 007h,003h,0e1h,0a1h,0bdh,085h,087h,000h,001h,003h,003h,01fh,07fh,0f7h,0e3h,0e3h	; b6a6  ................
	defb 0f7h,07fh,01fh,003h,003h,001h,000h,0f8h,0feh,087h,073h,0f9h,0fch,0ffh,0ffh,0ffh	; b6b6  ..........s.....
	defb 0ffh,0fch,0f9h,073h,087h,0feh,0f8h,000h,080h,080h,0ffh,0f0h,0ffh,0ffh,080h,080h	; b6c6  ...s............
	defb 000h,000h,0ffh,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,01fh,000h,0ffh,013h,0f9h,0fdh	; b6d6  ................
	defb 0ffh,0bfh,0bfh,087h,087h,000h,00ah,000h,002h,008h,000h,020h,090h,040h,020h,000h	; b6e6  ........... .@ .
	defb 002h,009h,004h,000h,000h,050h,000h,0a0h,000h,013h,001h,066h,020h,09bh,008h,0c0h	; b6f6  .....P.....f ...
	defb 0c8h,06ch,060h,00bh,08bh,058h,00bh,003h,008h,008h,060h,008h,081h,0b4h,096h,041h	; b706  .l`..X....`....A
	defb 018h,01ah,000h,008h,04ah,01bh,080h,036h,016h,022h,0ffh,008h,008h,008h,0ffh,0ffh	; b716  ....J..6."......
	defb 0ffh,007h,000h,007h,0e0h,000h,0e0h,0e7h,0e7h,0e7h,0e7h,000h,038h,038h,092h,0feh	; b726  ............88..
	defb 0bah,0bah,010h,0bah,028h,028h,028h,06ch,000h,000h,03ch,018h,018h,018h,018h,03ch	; b736  ....(((l..<....<
	defb 000h,000h,07eh,024h,024h,024h,024h,07eh,000h,000h,000h,000h,000h,000h,000h,000h	; b746  ..~$$$$~........
	defb 005h,003h,003h,001h,080h,000h,078h,0feh,0feh,0ffh,03fh,09fh,007h,007h,001h,000h	; b756  ......x...?.....
	defb 007h,003h,003h,0c0h,000h,04eh,051h,090h,00eh,001h,011h,00eh,000h,03ch,042h,099h	; b766  .....NQ......<B.
	defb 0a1h,0a5h,099h,042h,03ch	; b776

; ----------------------------------------------------------------------
; DATOS colores_de_los_caracteres: Parejas: cuantas lineas y de que color
;   0xb77b..0xb7e6  (107 bytes)
DATA_colores_de_los_caracteres:
	defb 008h,016h,008h,005h,008h,00eh,004h,051h,004h,061h,004h,051h,016h,061h,006h,0e1h	; b77b  .......Q.a.Q.a..
	defb 002h,061h,01eh,0e1h,006h,051h,00bh,0c1h,00fh,0e1h,008h,051h,010h,0e1h,020h,051h	; b78b  .a...Q.....Q.. Q
	defb 090h,0e1h,002h,061h,006h,0e1h,002h,061h,006h,0e1h,028h,0e1h,050h,0f1h,010h,0e1h	; b79b  ...a...a..(.P...
	defb 001h,0c1h,01fh,0e1h,001h,0c1h,007h,0e1h,0f8h,0f1h,068h,013h,040h,0a1h,040h,0d1h	; b7ab  ..........h.@.@.
	defb 060h,0c1h,060h,031h,020h,041h,020h,0d1h,008h,016h,008h,011h,008h,033h,010h,063h	; b7bb  `.`1 A ......3.c
	defb 020h,01fh,010h,013h,010h,01fh,018h,031h,018h,01fh,006h,013h,002h,093h,006h,013h	; b7cb   ......1........
	defb 002h,019h,008h,093h,006h,019h,002h,013h,010h,0f1h,0ffh	; b7db  ...........

; ----------------------------------------------------------------------
; DATOS huecos_del_marcador: Lo mismo que los otros
;   0xb7e6..0xb7f4  (14 bytes)
DATA_huecos_del_marcador:
	defb 002h,013h,020h,030h,040h,061h,070h,082h,0a1h,0b0h,0c0h,0d3h,0e0h,0f0h	; b7e6  .. 0@ap.......

; ----------------------------------------------------------------------
; DATOS marcador: Los dos renglones de arriba
;   0xb7f4..0xb81f  (43 bytes)
DATA_marcador:
	defb 010h,09fh,0a8h,09fh,09fh,09fh,0a6h,09fh,09fh,09fh,09fh,09fh,09fh,0a7h,09fh,09fh	; b7f4  ................
	defb 09fh,09fh,060h,061h,09fh,09fh,09fh,0a9h,09fh,09fh,0b0h,0b1h,09fh,09fh,09fh,09fh	; b804  ..`a............
	defb 062h,063h,09fh,09fh,09fh,09fh,0b2h,0b3h,09fh,09fh,09fh	; b814  bc.........

; ----------------------------------------------------------------------
; DATOS sala_1: Por trozos: un caracter repetido, o varios sueltos
;   0xb81f..0xb94d  (302 bytes)
DATA_sala_1:
	defb 000h,0e2h,001h,000h,000h,0e3h,001h,003h,000h,000h,001h,003h,004h,001h,00ch,001h	; b81f  ................
	defb 001h,001h,013h,014h,0efh,001h,00ch,001h,005h,000h,000h,001h,005h,006h,001h,00dh	; b82f  ................
	defb 001h,001h,010h,015h,016h,0fdh,001h,010h,0fch,001h,010h,0fdh,001h,00ch,0fch,001h	; b83f  ................
	defb 00dh,001h,005h,000h,000h,002h,005h,006h,002h,00dh,002h,002h,011h,020h,021h,0fdh	; b84f  ............. !.
	defb 002h,011h,002h,01ch,002h,002h,011h,0fdh,002h,00dh,002h,01ch,002h,002h,00dh,002h	; b85f  ................
	defb 005h,000h,000h,01dh,005h,006h,01dh,00dh,01dh,01dh,011h,017h,018h,0fdh,01dh,011h	; b86f  ................
	defb 0fch,01dh,011h,0fdh,01dh,00dh,0fch,01dh,00dh,01dh,005h,000h,000h,002h,005h,006h	; b87f  ................
	defb 002h,00dh,002h,002h,012h,017h,018h,0fdh,002h,012h,0fch,002h,011h,0fdh,002h,00dh	; b88f  ................
	defb 0fch,002h,00dh,002h,005h,000h,000h,01dh,005h,006h,01dh,00dh,0fdh,01dh,017h,018h	; b89f  ................
	defb 0f8h,01dh,012h,0fdh,01dh,00dh,0fch,01dh,00dh,01dh,005h,000h,000h,002h,005h,006h	; b8af  ................
	defb 002h,00dh,002h,002h,002h,017h,018h,0f4h,002h,00dh,0fch,002h,00dh,002h,005h,000h	; b8bf  ................
	defb 000h,002h,005h,006h,002h,00dh,00fh,002h,002h,017h,018h,0f4h,002h,00dh,0fch,002h	; b8cf  ................
	defb 00dh,002h,005h,000h,000h,01eh,005h,006h,01eh,00eh,0fdh,01eh,017h,018h,0f4h,01eh	; b8df  ................
	defb 00dh,01fh,0fdh,01eh,00dh,01eh,005h,000h,000h,002h,005h,006h,0fbh,002h,017h,018h	; b8ef  ................
	defb 0f4h,002h,00eh,0fch,002h,00dh,00fh,005h,000h,000h,002h,005h,006h,0fbh,002h,017h	; b8ff  ................
	defb 019h,00fh,0f0h,002h,00eh,002h,005h,000h,000h,002h,005h,006h,0fbh,002h,01ah,01bh	; b90f  ................
	defb 0edh,002h,005h,000h,000h,01eh,005h,006h,009h,0e7h,01eh,005h,000h,000h,002h,005h	; b91f  ................
	defb 006h,00ah,0e7h,002h,005h,000h,000h,002h,007h,008h,00bh,0e7h,002h,005h,000h,000h	; b92f  ................
	defb 0e3h,002h,005h,000h,000h,0e3h,002h,007h,000h,000h,0e2h,002h,000h,0ffh	; b93f  ..............

; ----------------------------------------------------------------------
; DATOS sala_2: Igual
;   0xb94d..0xba7e  (305 bytes)
DATA_sala_2:
	defb 000h,0e2h,001h,000h,000h,004h,0e3h,001h,000h,000h,006h,001h,001h,00ch,001h,001h	; b94d  ................
	defb 013h,014h,0ech,001h,013h,014h,000h,000h,006h,001h,001h,00dh,001h,001h,015h,016h	; b95d  ................
	defb 001h,001h,00ch,001h,010h,0fah,001h,010h,0fdh,001h,00ch,001h,010h,001h,001h,015h	; b96d  ................
	defb 016h,000h,000h,006h,002h,002h,00dh,002h,002h,020h,021h,01ch,002h,00dh,002h,011h	; b97d  ......... !.....
	defb 0fdh,002h,01ch,002h,002h,011h,002h,002h,01ch,00dh,002h,011h,002h,002h,020h,021h	; b98d  .............. !
	defb 000h,000h,006h,022h,022h,00dh,022h,022h,017h,018h,022h,022h,00dh,022h,011h,0fah	; b99d  ..."".""..""."..
	defb 022h,011h,0fdh,022h,00dh,022h,011h,022h,022h,017h,018h,000h,000h,006h,002h,002h	; b9ad  ".."."."".......
	defb 00dh,002h,002h,017h,018h,002h,002h,00dh,002h,012h,0fah,002h,011h,0fdh,002h,00dh	; b9bd  ................
	defb 002h,011h,002h,002h,017h,018h,000h,000h,006h,023h,023h,00dh,023h,023h,017h,018h	; b9cd  .........##.##..
	defb 023h,023h,00dh,025h,0f9h,023h,011h,0fdh,023h,00dh,023h,026h,023h,023h,017h,018h	; b9dd  ##.%.#..#.#&##..
	defb 000h,000h,006h,002h,002h,00dh,002h,002h,017h,018h,002h,002h,00eh,0f8h,002h,012h	; b9ed  ................
	defb 0fdh,002h,00dh,0fch,002h,017h,018h,000h,000h,006h,002h,002h,00dh,002h,002h,017h	; b9fd  ................
	defb 018h,0f1h,002h,00dh,0fch,002h,017h,018h,000h,000h,006h,002h,002h,00dh,002h,002h	; ba0d  ................
	defb 017h,018h,0f1h,002h,00dh,0fch,002h,017h,018h,000h,000h,006h,01eh,01eh,00dh,01eh	; ba1d  ................
	defb 01eh,017h,018h,0f1h,01eh,00dh,01fh,0fdh,01eh,017h,018h,000h,000h,006h,002h,002h	; ba2d  ................
	defb 00dh,00fh,002h,017h,018h,0f1h,002h,00eh,0fch,002h,017h,018h,000h,000h,006h,002h	; ba3d  ................
	defb 002h,00eh,002h,002h,017h,019h,00fh,0edh,002h,017h,019h,000h,000h,006h,0fbh,002h	; ba4d  ................
	defb 01ah,01bh,0ech,002h,01ah,01bh,000h,000h,006h,0e3h,024h,000h,000h,006h,0e3h,002h	; ba5d  ..........$.....
	defb 000h,000h,006h,0e3h,002h,000h,000h,006h,0e3h,002h,000h,000h,006h,0e3h,002h,000h	; ba6d  ................
	defb 0ffh	; ba7d

; ----------------------------------------------------------------------
; DATOS sala_3: Igual
;   0xba7e..0xbbd1  (339 bytes)
DATA_sala_3:
	defb 000h,0e2h,001h,000h,000h,001h,003h,004h,0e5h,001h,000h,000h,001h,005h,006h,001h	; ba7e  ................
	defb 001h,013h,014h,0edh,001h,003h,004h,001h,001h,000h,000h,001h,005h,006h,001h,001h	; ba8e  ................
	defb 015h,016h,001h,001h,00ch,001h,001h,00ch,0fch,001h,010h,0fdh,001h,00ch,0fdh,001h	; ba9e  ................
	defb 010h,005h,006h,001h,001h,000h,000h,03ah,005h,006h,03ah,03ah,020h,021h,03ah,01ch	; baae  .......:..:: !:.
	defb 00dh,03ah,03ah,00dh,03ah,01ch,03ah,01ch,011h,0fdh,03ah,00dh,0fdh,03ah,011h,005h	; babe  .::.:.:...:..:..
	defb 006h,03ah,03ah,000h,000h,002h,005h,006h,002h,002h,017h,018h,002h,002h,00dh,002h	; bace  .::.............
	defb 002h,00dh,0fch,002h,011h,0fdh,002h,00dh,0fdh,002h,011h,005h,006h,002h,002h,000h	; bade  ................
	defb 000h,022h,005h,006h,022h,022h,017h,018h,022h,022h,00dh,022h,022h,00dh,0fch,022h	; baee  ."..""..""."".."
	defb 02ch,0fdh,022h,00dh,0fdh,022h,011h,005h,006h,022h,022h,000h,000h,002h,005h,006h	; bafe  ,.".."..."".....
	defb 002h,002h,017h,018h,002h,002h,00dh,002h,002h,00dh,0f8h,002h,00dh,0fdh,002h,012h	; bb0e  ................
	defb 005h,006h,002h,002h,000h,000h,002h,005h,006h,002h,002h,017h,018h,002h,002h,00dh	; bb1e  ................
	defb 002h,002h,00dh,0f8h,002h,00dh,0fch,002h,005h,006h,002h,002h,000h,000h,03ah,005h	; bb2e  ..............:.
	defb 006h,03ah,03ah,017h,018h,03ah,03ah,00dh,03dh,03ah,00dh,0f8h,03ah,00dh,03dh,0fdh	; bb3e  .::..::.=:..:.=.
	defb 03ah,005h,006h,03ah,03ah,000h,000h,002h,005h,006h,002h,002h,017h,018h,002h,002h	; bb4e  :..::...........
	defb 00eh,002h,002h,00dh,00fh,0f9h,002h,00eh,0fch,002h,005h,006h,002h,002h,000h,000h	; bb5e  ................
	defb 002h,005h,006h,002h,002h,017h,019h,00fh,0fch,002h,00eh,0f3h,002h,005h,006h,002h	; bb6e  ................
	defb 002h,000h,000h,002h,005h,006h,002h,002h,01ah,01bh,0edh,002h,005h,006h,002h,002h	; bb7e  ................
	defb 000h,000h,01eh,005h,006h,0e9h,01eh,005h,006h,01eh,01eh,000h,000h,002h,005h,006h	; bb8e  ................
	defb 0e9h,002h,005h,006h,03eh,002h,000h,000h,002h,005h,006h,0e9h,002h,005h,006h,00ah	; bb9e  ....>...........
	defb 002h,000h,000h,002h,005h,006h,03eh,0eah,002h,007h,008h,00bh,002h,000h,000h,03bh	; bbae  ......>........;
	defb 005h,006h,03fh,0e6h,03bh,000h,000h,002h,007h,008h,00bh,0e6h,002h,000h,000h,0e2h	; bbbe  ..?.;...........
	defb 002h,000h,0ffh	; bbce

; ======================================================================
; CODIGO 0xbbd1..0xbd4f  (382 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; ----------------------------------------------------------------------
toca_las_tres_voces:
	ld a,008h		;bbd1
	ld (0e28bh),a		;bbd3   ; el registro del volumen de esa voz
	ld a,000h		;bbd6
	ld (0e28ch),a		;bbd8   ; el registro del tono, parte fina
	inc a			;bbdb
	ld (0e28dh),a		;bbdc   ; el registro del tono, parte gruesa
	ld a,(0e270h)		;bbdf   ; la voz A
	and a			;bbe2
	jr nz,toca_las_tres_voces_p1		;bbe3
	call calla_la_voz		;bbe5   ; la que toque
	jr voz_B		;bbe8
toca_las_tres_voces_p1:
	call coge_la_voz_A		;bbea   ; a la mesa de trabajo
	call abre_la_voz_A		;bbed   ; tono si, ruido no
	call avanza_la_voz		;bbf0   ; la que esta en la mesa de trabajo
	call deja_la_voz_A		;bbf3   ; en su sitio
voz_B:
	ld a,009h		;bbf6
	ld (0e28bh),a		;bbf8   ; el registro del volumen de esa voz
	ld a,002h		;bbfb
	ld (0e28ch),a		;bbfd   ; el registro del tono, parte fina
	inc a			;bc00
	ld (0e28dh),a		;bc01   ; el registro del tono, parte gruesa
	ld a,(0e279h)		;bc04   ; la voz B
	and a			;bc07
	jr nz,voz_B_p1		;bc08
	call calla_la_voz		;bc0a   ; la que toque
	jr voz_C		;bc0d
voz_B_p1:
	call coge_la_voz_B		;bc0f   ; a la mesa de trabajo
	call abre_la_voz_B		;bc12   ; igual
	call avanza_la_voz		;bc15   ; la que esta en la mesa de trabajo
	call deja_la_voz_B		;bc18   ; en su sitio
voz_C:
	ld a,00ah		;bc1b
	ld (0e28bh),a		;bc1d   ; el registro del volumen de esa voz
	ld a,004h		;bc20
	ld (0e28ch),a		;bc22   ; el registro del tono, parte fina
	inc a			;bc25
	ld (0e28dh),a		;bc26   ; el registro del tono, parte gruesa
	ld a,(0e282h)		;bc29   ; la voz C
	and a			;bc2c
	jr nz,voz_C_p1		;bc2d
	call calla_la_voz		;bc2f   ; la que toque
	ret			;bc32
voz_C_p1:
	call coge_la_voz_C		;bc33   ; a la mesa de trabajo
	call abre_la_voz_C		;bc36   ; igual
	call avanza_la_voz		;bc39   ; la que esta en la mesa de trabajo
	call deja_la_voz_C		;bc3c   ; en su sitio
	ret			;bc3f
avanza_la_voz:		; la que esta en la mesa de trabajo
	ld a,(0e268h)		;bc40   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	dec a			;bc43
	ld (0e268h),a		;bc44   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ret nz			;bc47
	ld a,(0e26ch)		;bc48   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld (0e268h),a		;bc4b   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld a,(0e269h)		;bc4e   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	cp 000h		;bc51   ; ¿se acabo la nota?
	jr z,siguiente_nota		;bc53
	cp 001h		;bc55   ; ¿le queda un cuadro?
	jr nz,cambia_el_volumen		;bc57   ; de la nota que suena
silencio:
	call calla_la_voz		;bc59   ; la que toque
	ld a,(0e269h)		;bc5c   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
cambia_el_volumen:		; de la nota que suena
	dec a			;bc5f
	ld (0e269h),a		;bc60   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld a,(0e26dh)		;bc63   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld b,a			;bc66
	call suma_al_volumen		;bc67   ; hasta 14
	ret			;bc6a
siguiente_nota:
	ld a,(0e26fh)		;bc6b   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld c,a			;bc6e
	ld ix,(0e26ah)		;bc6f   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld a,(ix+000h)		;bc73
	add a,c			;bc76
	sla a		;bc77   ; dos bytes por nota
	ld e,a			;bc79
	ld d,000h		;bc7a
	ld iy,0bd4fh		;bc7c
	add iy,de		;bc80
	ld a,(ix+001h)		;bc82
	ld (0e269h),a		;bc85   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld hl,(0e26ah)		;bc88   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	inc hl			;bc8b
	inc hl			;bc8c
	ld (0e26ah),hl		;bc8d   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld a,(ix+000h)		;bc90
	cp 063h		;bc93   ; fin
	jr nz,nota_o_silencio		;bc95
	ld a,000h		;bc97
	ld (0e267h),a		;bc99   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ret			;bc9c
nota_o_silencio:
	cp 0ffh		;bc9d
	jr z,silencio		;bc9f
	ld a,(0e28ch)		;bca1   ; el registro del tono, parte fina
	ld e,(iy+000h)		;bca4
	call 00093h		;bca7   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0e28dh)		;bcaa   ; el registro del tono, parte gruesa
	ld e,(iy+001h)		;bcad
	call 00093h		;bcb0   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(0e26eh)		;bcb3   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld e,a			;bcb6
	ld a,(0e28bh)		;bcb7   ; el registro del volumen de esa voz
	call 00093h		;bcba   ; BIOS WRTPSG - Writes data to PSG-register
	ld hl,0e269h		;bcbd   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	dec (hl)			;bcc0   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ret			;bcc1
calla_la_voz:		; la que toque
	ld e,000h		;bcc2
	ld a,(0e28bh)		;bcc4   ; el registro del volumen de esa voz
	call 00093h		;bcc7   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;bcca
calla_otras_dos_sin_usar:
	ld hl,0e28bh		;bccb   ; el registro del volumen de esa voz
	ld (hl),008h		;bcce   ; el registro del volumen de esa voz
	ld b,002h		;bcd0
calla_otras_dos_sin_usar_p1:
	call calla_la_voz		;bcd2   ; la que toque
	inc (hl)			;bcd5
	djnz calla_otras_dos_sin_usar_p1		;bcd6
	ret			;bcd8
suma_al_volumen:		; hasta 14
	ld a,(0e28bh)		;bcd9   ; el registro del volumen de esa voz
	call 00096h		;bcdc   ; BIOS RDPSG - Reads value from PSG-register
	and a			;bcdf
	ret z			;bce0
	cp 00eh		;bce1   ; no pasa de 14
	jp p,suma_al_volumen_p2		;bce3
	add a,b			;bce6
	ld e,a			;bce7
suma_al_volumen_p1:
	ld a,(0e28bh)		;bce8   ; el registro del volumen de esa voz
	call 00093h		;bceb   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;bcee
suma_al_volumen_p2:
	ld e,00eh		;bcef
	jr suma_al_volumen_p1		;bcf1
abre_la_voz_A:		; tono si, ruido no
	ld a,007h		;bcf3
	push af			;bcf5
	call 00096h		;bcf6   ; BIOS RDPSG - Reads value from PSG-register
	res 0,a		;bcf9
	set 3,a		;bcfb
	ld e,a			;bcfd
	pop af			;bcfe
	call 00093h		;bcff   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;bd02
abre_la_voz_B:		; igual
	ld a,007h		;bd03
	push af			;bd05
	call 00096h		;bd06   ; BIOS RDPSG - Reads value from PSG-register
	res 1,a		;bd09
	set 4,a		;bd0b
	ld e,a			;bd0d
	pop af			;bd0e
	call 00093h		;bd0f   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;bd12
abre_la_voz_C:		; igual
	ld a,007h		;bd13
	push af			;bd15
	call 00096h		;bd16   ; BIOS RDPSG - Reads value from PSG-register
	res 2,a		;bd19
	set 5,a		;bd1b
	ld e,a			;bd1d
	pop af			;bd1e
	call 00093h		;bd1f   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;bd22
coge_la_voz_A:		; a la mesa de trabajo
	ld hl,0e270h		;bd23   ; la voz A
	jr a_la_mesa_de_trabajo		;bd26   ; nueve bytes
coge_la_voz_B:		; a la mesa de trabajo
	ld hl,0e279h		;bd28   ; la voz B
	jr a_la_mesa_de_trabajo		;bd2b   ; nueve bytes
coge_la_voz_C:		; a la mesa de trabajo
	ld hl,0e282h		;bd2d   ; la voz C
a_la_mesa_de_trabajo:		; nueve bytes
	ld de,0e267h		;bd30   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld bc,00009h		;bd33
	ldir		;bd36   ; 9 bytes
	ret			;bd38
deja_la_voz_A:		; en su sitio
	ld de,0e270h		;bd39   ; la voz A
	jr de_la_mesa_de_trabajo		;bd3c   ; nueve bytes
deja_la_voz_B:		; en su sitio
	ld de,0e279h		;bd3e   ; la voz B
	jr de_la_mesa_de_trabajo		;bd41   ; nueve bytes
deja_la_voz_C:		; en su sitio
	ld de,0e282h		;bd43   ; la voz C
de_la_mesa_de_trabajo:		; nueve bytes
	ld hl,0e267h		;bd46   ; la voz que se toca: si suena, lo que falta, por donde va, su tempo y su volumen
	ld bc,00009h		;bd49
	ldir		;bd4c   ; 9 bytes
	ret			;bd4e

; ----------------------------------------------------------------------
; DATOS notas: 72 notas: seis octavas
;   0xbd4f..0xbddf  (144 bytes)
DATA_notas:
	defb 057h,003h,027h,003h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh,002h	; bd4f  W.'.........].;.
	defb 01bh,002h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h,001h	; bd5f  ............}.h.
	defb 053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,001h,0feh,000h,0f0h,000h,0e2h,000h	; bd6f  S.@.............
	defb 0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh,000h	; bd7f  ................
	defb 087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh,000h,05ah,000h	; bd8f  ....x.q.k.e._.Z.
	defb 055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch,000h,039h,000h	; bd9f  U.P.L.G.C.@.<.9.
	defb 035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,024h,000h	; bdaf  5.2.0.-.*.(.&.$.
	defb 022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h,018h,000h,016h,000h	; bdbf  ". .............
	defb 015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h,00fh,000h,00eh,000h	; bdcf  ................

; ----------------------------------------------------------------------
; DATOS musica_de_perder: Voces A y B
;   0xbddf..0xbdf1  (18 bytes)
DATA_musica_de_perder:
	defb 00ah,001h,000h,003h,0beh,005h,0ffh,00eh,0f9h,00ah,001h,000h,020h,0beh,005h,0ffh	; bddf  ............ ...
	defb 00bh,0f9h	; bdef

; ----------------------------------------------------------------------
; DATOS musica_de_fase_hecha: Voces A y B, y sus notas
;   0xbdf1..0xbe3d  (76 bytes)
DATA_musica_de_fase_hecha:
	defb 008h,001h,000h,011h,0beh,005h,0ffh,00ch,0f9h,008h,001h,000h,02eh,0beh,005h,0ffh	; bdf1  ................
	defb 00ah,0f9h,01dh,002h,01eh,002h,020h,004h,025h,004h,024h,004h,022h,004h,020h,004h	; be01  ...... .%.$.". .
	defb 01dh,002h,01eh,002h,020h,004h,020h,004h,01eh,004h,01bh,004h,019h,008h,063h,019h	; be11  .... . .......c.
	defb 002h,01bh,002h,01dh,004h,020h,004h,020h,004h,01eh,004h,01dh,004h,019h,002h,01bh	; be21  ..... . ........
	defb 002h,01dh,004h,01dh,004h,01bh,004h,018h,004h,014h,008h,063h	; be31  ...........c

; ----------------------------------------------------------------------
; DATOS musica_de_empezar: Voces A y B, y sus notas
;   0xbe3d..0xbee5  (168 bytes)
DATA_musica_de_empezar:
	defb 00eh,001h,000h,04fh,0beh,005h,0feh,00eh,0fch,00eh,001h,000h,09ah,0beh,005h,0feh	; be3d  ...O............
	defb 00bh,0fch,01bh,002h,019h,002h,01bh,008h,01eh,004h,022h,008h,01bh,004h,020h,008h	; be4d  .........."... .
	defb 020h,002h,022h,002h,020h,002h,01eh,002h,020h,002h,022h,002h,020h,002h,01eh,002h	; be5d   .". ... .". ...
	defb 020h,001h,022h,001h,020h,001h,01eh,001h,020h,001h,022h,001h,020h,001h,01eh,001h	; be6d   .". ... .". ...
	defb 020h,001h,022h,001h,020h,001h,01eh,001h,020h,001h,022h,001h,020h,001h,01eh,001h	; be7d   .". ... .". ...
	defb 020h,002h,020h,001h,020h,001h,020h,002h,020h,002h,020h,004h,063h,012h,002h,011h	; be8d   . . . . . .c...
	defb 002h,012h,008h,016h,004h,019h,008h,012h,004h,018h,008h,018h,002h,019h,002h,018h	; be9d  ................
	defb 002h,016h,002h,018h,002h,019h,002h,018h,002h,016h,002h,018h,001h,019h,001h,018h	; bead  ................
	defb 001h,016h,001h,018h,001h,019h,001h,018h,001h,016h,001h,018h,001h,019h,001h,018h	; bebd  ................
	defb 001h,016h,001h,018h,001h,019h,001h,018h,001h,016h,001h,018h,002h,018h,001h,018h	; becd  ................
	defb 001h,018h,002h,018h,002h,018h,004h,063h	; bedd  .......c

; ----------------------------------------------------------------------
; DATOS ruido_de_golpear: Una voz
;   0xbee5..0xbefb  (22 bytes)
DATA_ruido_de_golpear:
	defb 002h,001h,000h,0eeh,0beh,001h,000h,00eh,000h,00ah,002h,00bh,002h,00ah,002h,011h	; bee5  ................
	defb 002h,011h,002h,00bh,002h,063h	; bef5

; ----------------------------------------------------------------------
; DATOS ruido_de_romper: Una voz
;   0xbefb..0xbf19  (30 bytes)
DATA_ruido_de_romper:
	defb 006h,001h,000h,004h,0bfh,001h,004h,00eh,01ch,00ch,002h,00bh,002h,00ah,002h,009h	; befb  ................
	defb 001h,00ch,002h,00bh,002h,00ah,002h,009h,002h,008h,001h,004h,001h,063h	; bf0b  .............c

; ----------------------------------------------------------------------
; DATOS musica_de_morir: Voces A y B
;   0xbf19..0xbf59  (64 bytes)
DATA_musica_de_morir:
	defb 00ch,001h,000h,02bh,0bfh,005h,0ffh,00eh,0f9h,00ch,001h,000h,042h,0bfh,005h,0ffh	; bf19  ...+........B...
	defb 00bh,0f9h,01dh,002h,01ch,004h,01bh,002h,01ah,002h,019h,002h,018h,002h,017h,001h	; bf29  ................
	defb 0ffh,002h,016h,002h,0ffh,004h,015h,002h,063h,014h,002h,013h,004h,012h,002h,011h	; bf39  ........c.......
	defb 002h,010h,002h,00fh,002h,00eh,001h,0ffh,002h,00dh,002h,0ffh,004h,00ch,002h,063h	; bf49  ...............c

; ----------------------------------------------------------------------
; DATOS musica_de_maestro_mas: Una voz
;   0xbf59..0xbf77  (30 bytes)
DATA_musica_de_maestro_mas:
	defb 00ah,001h,000h,062h,0bfh,002h,0ffh,00eh,00ch,005h,003h,006h,003h,007h,003h,007h	; bf59  ...b............
	defb 003h,008h,003h,00ah,003h,00ch,003h,00ch,003h,00ah,003h,008h,003h,063h	; bf69  .............c

; ----------------------------------------------------------------------
; DATOS aviso_de_poco_tiempo: Una voz
;   0xbf77..0xbf85  (14 bytes)
DATA_aviso_de_poco_tiempo:
	defb 004h,001h,000h,080h,0bfh,001h,0ffh,00ch,000h,016h,001h,014h,001h,063h	; bf77  .............c

; ----------------------------------------------------------------------
; DATOS aviso_de_la_llave: Una voz
;   0xbf85..0xbf99  (20 bytes)
DATA_aviso_de_la_llave:
	defb 008h,001h,000h,08eh,0bfh,002h,002h,00ch,00fh,00ah,002h,008h,002h,0ffh,002h,00dh	; bf85  ................
	defb 001h,00fh,002h,063h	; bf95

; ----------------------------------------------------------------------
; DATOS ruido_de_lo_que_vuela: La estrella y el cuchillo
;   0xbf99..0xbfc0  (39 bytes)
DATA_ruido_de_lo_que_vuela:
	defb 006h,001h,000h,0abh,0bfh,001h,000h,00eh,0dch,004h,001h,000h,0abh,0bfh,002h,0fch	; bf99  ................
	defb 00ch,0f4h,02fh,001h,030h,001h,031h,001h,032h,001h,033h,002h,02fh,001h,030h,001h	; bfa9  ../.0.1.2.3./.0.
	defb 031h,001h,032h,001h,033h,002h,063h	; bfb9

; ----------------------------------------------------------------------
; DATOS pasos: De lado, de alto, y al cambiar de sala
;   0xbfc0..0xbff0  (48 bytes)
DATA_pasos:
	defb 004h,001h,000h,0dbh,0bfh,003h,0fdh,00ah,0fah,005h,001h,000h,0dfh,0bfh,003h,0fdh	; bfc0  ................
	defb 00ah,0fdh,006h,001h,000h,0e3h,0bfh,003h,0fdh,00bh,000h,00dh,002h,011h,002h,014h	; bfd0  ................
	defb 002h,011h,002h,00ch,002h,00fh,002h,012h,002h,00fh,002h,014h,002h,00dh,002h,063h	; bfe0  ...............c

; ----------------------------------------------------------------------
; DATOS relleno: Ceros y un FFh
;   0xbff0..0xc000  (16 bytes)
DATA_relleno:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; bff0  ................
