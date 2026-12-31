; ==========================================================================
; Gang Master - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", sin INIT ni nada mas que la direccion del programa en
;   BASIC, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,000h,000h,000h,000h,000h,000h,012h,080h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS donde_la_firma: 0xBF90: donde esta la marca "ASCII-MSX". No lo lee
;   nadie
;   0x8010..0x8012  (2 bytes)
DATA_donde_la_firma:
	defb 090h,0bfh	; 8010

; ----------------------------------------------------------------------
; DATOS cero_del_basic: El cero que el BASIC exige delante del programa
;   0x8012..0x8013  (1 bytes)
DATA_cero_del_basic:
	defb 000h	; 8012

; ===== EL PROGRAMA EN BASIC: 294 lineas. En texto, src/gangmaster.bas =====
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0
;
; LAS VARIABLES
;   A    un byte del dibujo, o hacia donde va la palanca
;   A$   el texto que se escribe, o las fichas del intento
;   A1$  el primer texto de la prueba; en 3510 guarda el intento
;   A2$  el texto que dice que abrir
;   AS   no es una variable: es el AS de OPEN
;   B    las fichas que estan, pero en otro sitio
;   B$   una letra del texto, o el intento sin tocar
;   BF   no es una variable: es el BF de LINE
;   C    un color
;   CL   los ocho colores, y el de una ficha
;   CU   donde esta cada mancha de la portada
;   D$   las ordenes que dibujan cada clase de ficha
;   DK   que puerta se ha abierto
;   DL   el color de la ficha de la segunda columna
;   DN   la puerta buena
;   DO   el color que ensena, por su numero
;   F    donde se dibuja la ficha: columna
;   G    donde se dibuja la ficha: fila
;   H    las fichas que estan en su sitio
;   HA   la mano: 1 vacia, 2 con ficha
;   HH   que intento es
;   HS   lo deprisa que va la mano
;   HX   la columna de fichas
;   HY   la fila de fichas
;   I    un contador
;   J    un contador
;   K    un contador
;   M    lo que les falta por entrar a las letras, o un punto
;   MI   en que casilla se suelta; -1, Ok
;   MX   donde va cada ficha: columna
;   MY   donde va cada ficha: fila
;   N    un punto del dibujo
;   O    la letra O puesta en vez de un cero. Nadie le da valor, asi que vale cero
;   OK   1 si se ha sacado la prueba
;   P    la ficha que lleva la mano, de 1 a 8
;   P$   la misma, en letra
;   PP   que clase de ficha: billete, llave, bombilla...
;   Q    cuantas fichas tiene la respuesta; en la portada, un color
;   Q$   la respuesta
;   QQ$  la respuesta, guardada mientras se cuentan las pistas
;   R    una ficha al azar, o un radio
;   S    un punto del dibujo
;   SM   que letra de la portada
;   SP   su sprite
;   ST   con que se juega: 0 cursores, 1 y 2 joysticks; en la portada, de cuanto en cuanto entran
;   T    un punto del dibujo
;   TT   donde empieza cada fila de lingotes
;   U    el ultimo punto: columna
;   V    el ultimo punto: fila
;   W    por donde va el dibujo en la ROM
;   X    la mano: columna
;   Y    la mano: fila
;   Z    la segunda columna de fichas

programa:

; ===== EL ARRANQUE Y LA PORTADA =====
; La fecha y la hora en que el autor guardo el programa: 2 de octubre de 1983, a las 15:15
l10:
	defw l10_fin,10		;8013   10
	defb 03ah,08fh,0e6h,038h,033h,02eh,031h,030h,02eh,030h,032h,02fh,031h,035h,03ah,031h,035h	;8017   '83.10.02/15:15
	defb 000h	;8028
l10_fin:
; Pantalla grafica, sprites de 16 x 16 al doble y sin clic en las teclas; las listas y 400 letras para textos
l20:
	defw l20_fin,20		;8029   20
	defb 0c5h,013h,02ch,014h,02ch,011h,02ch,013h,02ch,012h,03ah	;802d   SCREEN2,3,0,2,1:
	defb 086h,044h,024h,028h,018h,029h,02ch,043h,04ch,028h,019h,029h,02ch,058h,028h,018h,029h,02ch,04dh,059h,028h,018h,029h,02ch	;8038   DIMD$(7),CL(8),X(7),MY(7),CU(10):
	defb 043h,055h,028h,00fh,00ah,029h,03ah	;8050
	defb 092h,01ch,090h,001h,03ah	;8057   CLEAR400:
	defb 0bdh,00fh,00fh,02ch,00fh,00eh,02ch,00fh,00eh	;805c   COLOR15,14,14
	defb 000h	;8065
l20_fin:
; Abre la pantalla para escribir en ella, carga los dibujos y el marco, y desde aqui un disparo empieza la partida
l40:
	defw l40_fin,40		;8066   40
	defb 09fh,03ah	;806a   CLS:
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,020h,023h,012h,03ah	;806c   OPEN "GRP:" AS #1:
	defb 08dh,00dh,005h,0a8h,03ah	;807b   GOSUB5160:
	defb 08dh,00dh,096h,0a3h,03ah	;8080   GOSUB4140:
	defb 095h,0ffh,0a3h,08dh,00eh,04eh,011h,02ch,00eh,058h,011h,02ch,00eh,062h,011h,03ah	;8085   ONSTRIGGOSUB4430,4440,4450:
	defb 0ffh,0a3h,028h,011h,029h,095h,03ah	;8095   STRIG(0)ON:
	defb 0ffh,0a3h,028h,012h,029h,095h,03ah	;809c   STRIG(1)ON:
	defb 0ffh,0a3h,028h,013h,029h,095h	;80a3   STRIG(2)ON
	defb 000h	;80a9
l40_fin:
; La portada entera, con sus tiros, y otra vez, hasta que alguien aprieta
l45:
	defw l45_fin,45		;80aa   45
	defb 08dh,00dh,078h,0a8h,03ah	;80ae   GOSUB5190:
	defb 0c2h,028h,00fh,012h,02ch,00fh,0a0h,029h,03ah	;80b3   PSET(18,160):
	defb 091h,023h,012h,02ch,022h,048h,049h,054h,020h,042h,055h,054h,054h,04fh,04eh,02fh,053h,050h,041h,043h,045h,020h,04bh,045h	;80bc   PRINT#1,"HIT BUTTON/SPACE KEY":
	defb 059h,022h,03ah	;80d4
	defb 082h,049h,0efh,011h,0d9h,019h,03ah	;80d7   FORI=0TO8:
	defb 0b3h,0c7h,049h,02ch,028h,011h,02ch,00fh,0d1h,029h,02ch,011h,02ch,011h,03ah	;80de   PUTSPRITEI,(0,209),0,0:
	defb 083h,03ah	;80ed   NEXT:
	defb 089h,00dh,0a9h,080h	;80ef   GOTO45
	defb 000h	;80f3
l45_fin:
; Ya no mira los disparos. Los ocho colores de las fichas estan en B70D
l70:
	defw l70_fin,70		;80f4   70
	defb 0ffh,0a3h,028h,011h,029h,0ebh,03ah	;80f8   STRIG(0)OFF:
	defb 0ffh,0a3h,028h,012h,029h,0ebh,03ah	;80ff   STRIG(1)OFF:
	defb 0ffh,0a3h,028h,013h,029h,0ebh,03ah	;8106   STRIG(2)OFF:
	defb 0c5h,02ch,013h,03ah	;810d   SCREEN,2:
	defb 0c4h,018h,02ch,00fh,03fh,03ah	;8111   SOUND7,63:
	defb 057h,0efh,00ch,00dh,0b7h,03ah	;8117   W=&HB70D:
	defb 082h,049h,0efh,012h,0d9h,019h,03ah	;811d   FORI=1TO8:
	defb 043h,04ch,028h,049h,029h,0efh,0ffh,097h,028h,057h,0f1h,049h,0f2h,012h,029h,03ah	;8124   CL(I)=PEEK(W+I-1):
	defb 083h,03ah	;8134   NEXT:
	defb 057h,0efh,057h,0f1h,019h	;8136   W=W+8
	defb 000h	;813b
l70_fin:
; El azar sale del reloj. Vuelve a cargar los dibujos
l150:
	defw l150_fin,150		;813c   150
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;8140   A=RND(-TIME):
	defb 08dh,00dh,005h,0a8h	;8149   GOSUB5160
	defb 000h	;814d
l150_fin:

; ===== 1. EL GUARDA =====
; Limpia y dibuja la entrada del banco y al guarda
l170:
	defw l170_fin,170		;814e   170
	defb 08dh,00dh,0fbh,0a4h,03ah	;8152   GOSUB4310:
	defb 057h,0efh,00ch,015h,0b7h,03ah	;8157   W=&HB715:
	defb 08dh,00dh,0e4h,0a5h	;815d   GOSUB4480
	defb 000h	;8161
l170_fin:
; El letrero del banco
l174:
	defw l174_fin,174		;8162   174
	defb 0c2h,028h,00fh,028h,02ch,019h,029h,02ch,00fh,00fh,03ah	;8166   PSET(40,8),15:
	defb 091h,023h,012h,02ch,022h,042h,041h,04eh,04bh,020h,04fh,046h,020h,04dh,041h,053h,054h,045h,052h,022h	;8171   PRINT#1,"BANK OF MASTER"
	defb 000h	;8185
l174_fin:
; "Oh, hay un guarda. Dice algo"
l175:
	defw l175_fin,175		;8186   175
	defb 041h,024h,0efh,022h,095h,0f4h,03fh,02fh,099h,092h,0ebh,0deh,092h,0fdh,02fh,096h,0deh,092h,0f9h,0a1h,02fh,02fh,0e5h,0e6h	;818a   A$="おや?/けいひ゛いん/か゛いる。//なにかいって/るそ゛":
	defb 096h,092h,08fh,0e3h,02fh,0f9h,09fh,0deh,022h,03ah	;81a2
	defb 08dh,020h,00dh,02ch,0b1h,03ah	;81ac   GOSUB 7000:
	defb 08dh,00dh,056h,0a5h	;81b2   GOSUB4380
	defb 000h	;81b6
l175_fin:

; ===== 1. EL GUARDA: DOS FICHAS, CUATRO INTENTOS =====
; El cartel
l260:
	defw l260_fin,260		;81b7   260
	defb 08dh,00dh,0fbh,0a4h,03ah	;81bb   GOSUB4310:
	defb 0afh,028h,00fh,028h,02ch,00fh,020h,029h,0f2h,028h,00fh,090h,02ch,00fh,0a6h,029h,02ch,00fh,00bh,02ch,042h,046h,03ah	;81c0   LINE(40,32)-(144,166),11,BF:
	defb 0afh,028h,00fh,031h,02ch,00fh,028h,029h,0f2h,028h,00fh,087h,02ch,00fh,046h,029h,02ch,017h,02ch,042h,046h,03ah	;81d7   LINE(49,40)-(135,70),6,BF:
	defb 0c2h,028h,00fh,038h,02ch,00fh,037h,029h,02ch,017h,03ah	;81ed   PSET(56,55),6:
	defb 091h,023h,012h,02ch,022h,048h,069h,074h,020h,026h,020h,042h,06ch,06fh,077h,022h	;81f8   PRINT#1,"Hit & Blow"
	defb 000h	;8208
l260_fin:
; Los cuatro renglones
l270:
	defw l270_fin,270		;8209   270
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;820d   FORI=0TO3:
	defb 0afh,028h,00fh,040h,02ch,049h,0f3h,00fh,010h,0f1h,00fh,050h,029h,0f2h,028h,00fh,077h,02ch,049h,0f3h,00fh,010h,0f1h,00fh	;8214   LINE(64,I*16+80)-(119,I*16+96),1,B
	defb 060h,029h,02ch,012h,02ch,042h	;822c
	defb 000h	;8232
l270_fin:
; Y sus numeros
l280:
	defw l280_fin,280		;8233   280
	defb 0c2h,028h,00fh,02fh,02ch,049h,0f3h,00fh,010h,0f1h,00fh,058h,029h,02ch,00fh,00bh,03ah	;8237   PSET(47,I*16+88),11:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;8248   PRINT#1,I+1:
	defb 083h	;8250   NEXT
	defb 000h	;8251
l280_fin:
; H y B, las dos pistas
l290:
	defw l290_fin,290		;8252   290
	defb 0c2h,028h,00fh,050h,02ch,00fh,048h,029h,02ch,00fh,00bh,03ah	;8256   PSET(80,72),11:
	defb 091h,023h,012h,02ch,022h,048h,020h,042h,022h	;8262   PRINT#1,"H B"
	defb 000h	;826b
l290_fin:
; "¿Jugamos a Hit & Blow?"
l300:
	defw l300_fin,300		;826c   300
	defb 041h,024h,0efh,022h,048h,069h,074h,020h,026h,02fh,020h,020h,042h,06ch,06fh,077h,02fh,02fh,0f4h,0f7h,0e5h,092h,096h,03fh	;8270   A$="Hit &/  Blow//やらないか?":
	defb 022h,03ah	;8288
	defb 08dh,020h,00dh,02ch,0b1h	;828a   GOSUB 7000
	defb 000h	;828f
l300_fin:
; Dos fichas distintas de las ocho, con forma de bombilla; las dos funciones dicen donde va cada una
l330:
	defw l330_fin,330		;8290   330
	defb 051h,0efh,013h,03ah	;8294   Q=2:
	defb 08dh,00dh,090h,0a4h,03ah	;8298   GOSUB4270:
	defb 050h,050h,0efh,014h,03ah	;829d   PP=3:
	defb 08dh,00dh,010h,0a4h,03ah	;82a2   GOSUB4230:
	defb 04fh,04bh,0efh,011h,03ah	;82a7   OK=0:
	defb 058h,0efh,00fh,0c0h,03ah	;82ac   X=192:
	defb 059h,0efh,00fh,088h,03ah	;82b1   Y=136:
	defb 097h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0efh,049h,0f3h,00fh,028h,0f1h,00fh,018h,03ah	;82b6   DEFFNMX(HH,I)=I*40+24:
	defb 097h,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,0efh,048h,048h,0f3h,00fh,010h,0f1h,00fh,040h	;82c9   DEFFNMY(HH,I)=HH*16+64
	defb 000h	;82dc
l330_fin:
; Cada intento: pone las fichas
l340:
	defw l340_fin,340		;82dd   340
	defb 082h,048h,048h,0efh,012h,0d9h,015h,03ah	;82e1   FORHH=1TO4:
	defb 08dh,00dh,015h,09eh	;82e9   GOSUB3480
	defb 000h	;82ed
l340_fin:
; Las pistas: H, en su sitio; B, esta pero en otro sitio
l350:
	defw l350_fin,350		;82ee   350
	defb 08dh,00dh,085h,09fh,03ah	;82f2   GOSUB3560:
	defb 0c2h,028h,00fh,031h,02ch,048h,048h,0f3h,00fh,010h,0f1h,00fh,048h,029h,02ch,00fh,00bh,03ah	;82f7   PSET(49,HH*16+72),11:
	defb 091h,023h,012h,02ch,022h,020h,020h,020h,022h,03bh,048h,03ah	;8309   PRINT#1,"   ";H:
	defb 0c2h,028h,00fh,058h,02ch,048h,048h,0f3h,00fh,010h,0f1h,00fh,048h,029h,02ch,011h,03ah	;8315   PSET(88,HH*16+72),0:
	defb 091h,023h,012h,02ch,042h	;8326   PRINT#1,B
	defb 000h	;832b
l350_fin:
; Las dos en su sitio
l360:
	defw l360_fin,360		;832c   360
	defb 08bh,048h,0efh,013h,0dah	;8330   IFH=2THEN
	defb 04fh,04bh,0efh,012h,03ah	;8335   OK=1:
	defb 048h,048h,0efh,015h	;833a   HH=4
	defb 000h	;833e
l360_fin:
; Si no lo ha sacado: "No sabes hacer ni algo tan facil..."
l370:
	defw l370_fin,370		;833f   370
	defb 083h,03ah	;8343   NEXT:
	defb 08bh,04fh,04bh,0f0h,0eeh,012h,0dah	;8345   IFOK<>1THEN
	defb 020h,041h,024h,0efh,022h,09ah,0fdh,0e5h,020h,096h,0fdh,0e0h,0fdh,0e5h,0f3h,0e9h,0f3h,02fh,0e3h,0deh,097h,0e5h,092h,0e5h	;834c    A$="こんな かんたんなものも/て゛きないなんて...":
	defb 0fdh,0e3h,02eh,02eh,02eh,022h,03ah	;8364
	defb 089h,020h,00dh,039h,09dh	;836b   GOTO 3420
	defb 000h	;8370
l370_fin:
; La musica, limpia el cuadro del texto y esconde la mano
l390:
	defw l390_fin,390		;8371   390
	defb 08dh,00dh,024h,0a3h,03ah	;8375   GOSUB4110:
	defb 08dh,00dh,02ch,0a5h,03ah	;837a   GOSUB4330:
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h	;837f   PUTSPRITE0,(0,208),0,0
	defb 000h	;838d
l390_fin:

; ===== 2. LA EMPLEADA: TRES FICHAS, SEIS INTENTOS =====
; Dibuja a la empleada con los brazos en alto
l420:
	defw l420_fin,420		;838e   420
	defb 08dh,00dh,0fbh,0a4h,03ah	;8392   GOSUB4310:
	defb 057h,0efh,00ch,0b6h,0b7h,03ah	;8397   W=&HB7B6:
	defb 08dh,00dh,0e4h,0a5h	;839d   GOSUB4480
	defb 000h	;83a1
l420_fin:
; "¡Aaah! ¡Si me ganas a Hit & Blow, no llamo a nadie!"
l430:
	defw l430_fin,430		;83a2   430
	defb 041h,024h,0efh,022h,097h,08ch,0b0h,0b0h,0b0h,021h,02fh,048h,049h,054h,020h,026h,02fh,020h,042h,06ch,06fh,077h,0e6h,02fh	;83a6   A$="きゃーーー!/HIT &/ Blowに/かてたら/ひとはよは゛/ないわ!":
	defb 096h,0e3h,0e0h,0f7h,02fh,0ebh,0e4h,0eah,0f6h,0eah,0deh,02fh,0e5h,092h,0fch,021h,022h,03ah	;83be
	defb 08dh,020h,00dh,02ch,0b1h,03ah	;83d0   GOSUB 7000:
	defb 08dh,020h,00dh,056h,0a5h	;83d6   GOSUB 4380
	defb 000h	;83db
l430_fin:
; El cartel
l520:
	defw l520_fin,520		;83dc   520
	defb 08dh,00dh,0fbh,0a4h,03ah	;83e0   GOSUB4310:
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0c0h,029h,02ch,013h,02ch,042h,046h,03ah	;83e5   LINE(0,0)-(184,192),2,BF:
	defb 0afh,028h,00fh,028h,02ch,019h,029h,0f2h,028h,00fh,098h,02ch,00fh,0a7h,029h,02ch,018h,02ch,042h,046h,03ah	;83f9   LINE(40,8)-(152,167),7,BF:
	defb 0afh,028h,00fh,038h,02ch,00fh,010h,029h,0f2h,028h,00fh,088h,02ch,00fh,02eh,029h,02ch,00fh,00bh,02ch,042h,046h,03ah	;840e   LINE(56,16)-(136,46),11,BF:
	defb 0c2h,028h,00fh,039h,02ch,00fh,01eh,029h,02ch,00fh,00bh,03ah	;8425   PSET(57,30),11:
	defb 091h,023h,012h,02ch,022h,048h,069h,074h,020h,026h,020h,042h,06ch,06fh,077h,022h	;8431   PRINT#1,"Hit & Blow"
	defb 000h	;8441
l520_fin:
; Los seis renglones
l530:
	defw l530_fin,530		;8442   530
	defb 082h,059h,0efh,011h,0d9h,016h,03ah	;8446   FORY=0TO5:
	defb 0afh,028h,00fh,040h,02ch,059h,0f3h,00fh,010h,0f1h,00fh,038h,029h,0f2h,028h,00fh,080h,02ch,059h,0f3h,00fh,010h,0f1h,00fh	;844d   LINE(64,Y*16+56)-(128,Y*16+72),1,B:
	defb 048h,029h,02ch,012h,02ch,042h,03ah	;8465
	defb 0c2h,028h,00fh,030h,02ch,059h,0f3h,00fh,010h,0f1h,00fh,040h,029h,02ch,018h,03ah	;846c   PSET(48,Y*16+64),7:
	defb 091h,023h,012h,02ch,059h,0f1h,012h,03ah	;847c   PRINT#1,Y+1:
	defb 083h	;8484   NEXT
	defb 000h	;8485
l530_fin:
; H y B
l540:
	defw l540_fin,540		;8486   540
	defb 0c2h,028h,00fh,050h,02ch,00fh,030h,029h,02ch,018h,03ah	;848a   PSET(80,48),7:
	defb 091h,023h,012h,02ch,022h,048h,020h,020h,042h,022h	;8495   PRINT#1,"H  B"
	defb 000h	;849f
l540_fin:
; Tres fichas, billetes de un dolar
l550:
	defw l550_fin,550		;84a0   550
	defb 051h,0efh,014h,03ah	;84a4   Q=3:
	defb 08dh,00dh,090h,0a4h,03ah	;84a8   GOSUB4270:
	defb 050h,050h,0efh,012h,03ah	;84ad   PP=1:
	defb 08dh,00dh,010h,0a4h,03ah	;84b2   GOSUB4230:
	defb 04fh,04bh,0efh,011h,03ah	;84b7   OK=0:
	defb 058h,0efh,00fh,0c0h,03ah	;84bc   X=192:
	defb 059h,0efh,00fh,088h,03ah	;84c1   Y=136:
	defb 097h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0efh,049h,0f3h,00fh,018h,0f1h,00fh,028h,03ah	;84c6   DEFFNMX(HH,I)=I*24+40:
	defb 097h,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,0efh,048h,048h,0f3h,00fh,010h,0f1h,00fh,028h	;84d9   DEFFNMY(HH,I)=HH*16+40
	defb 000h	;84ec
l550_fin:
; Cada intento
l560:
	defw l560_fin,560		;84ed   560
	defb 082h,048h,048h,0efh,012h,0d9h,017h,03ah	;84f1   FORHH=1TO6:
	defb 08dh,00dh,015h,09eh	;84f9   GOSUB3480
	defb 000h	;84fd
l560_fin:
; Las pistas
l570:
	defw l570_fin,570		;84fe   570
	defb 08dh,00dh,085h,09fh,03ah	;8502   GOSUB3560:
	defb 0c2h,028h,00fh,031h,02ch,048h,048h,0f3h,00fh,010h,0f1h,00fh,030h,029h,02ch,018h,03ah	;8507   PSET(49,HH*16+48),7:
	defb 091h,023h,012h,02ch,022h,020h,020h,020h,022h,03bh,048h,03bh,042h	;8518   PRINT#1,"   ";H;B
	defb 000h	;8525
l570_fin:
; Las tres en su sitio
l580:
	defw l580_fin,580		;8526   580
	defb 08bh,048h,0efh,014h,0dah	;852a   IFH=3THEN
	defb 04fh,04bh,0efh,012h,03ah	;852f   OK=1:
	defb 048h,048h,0efh,017h	;8534   HH=6
	defb 000h	;8538
l580_fin:
; Si no: "No sabes ni hacer esto. Guarda, aqui hay alguien un poco raro"
l590:
	defw l590_fin,590		;8539   590
	defb 083h,03ah	;853d   NEXT:
	defb 08bh,04fh,04bh,0f0h,0eeh,012h,0dah	;853f   IFOK<>1THEN
	defb 020h,041h,024h,0efh,022h,09ah,0fdh,0e5h,0f3h,0e9h,0f3h,0e3h,0deh,097h,0e5h,092h,0e5h,0fdh,0e3h,02fh,0b6h,0deh,02dh,0c4h	;8546    A$="こんなものもて゛きないなんて/カ゛-ト゛マンさんちよっとあやしい/ひとか゛いるんて゛す。":
	defb 0deh,0cfh,0ddh,09bh,0fdh,0e1h,0f6h,08fh,0e4h,091h,0f4h,09ch,092h,02fh,0ebh,0e4h,096h,0deh,092h,0f9h,0fdh,0e3h,0deh,09dh	;855e
	defb 0a1h,022h,03ah	;8576
	defb 089h,020h,00dh,039h,09dh	;8579   GOTO 3420
	defb 000h	;857e
l590_fin:
; La musica
l610:
	defw l610_fin,610		;857f   610
	defb 08dh,00dh,024h,0a3h,03ah	;8583   GOSUB4110:
	defb 08dh,00dh,02ch,0a5h,03ah	;8588   GOSUB4330:
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h	;858d   PUTSPRITE0,(0,208),0,0
	defb 000h	;859b
l610_fin:

; ===== 3. LA REJA: TRES FICHAS, CINCO INTENTOS =====
; El poste de en medio y las barras
l630:
	defw l630_fin,630		;859c   630
	defb 08dh,00dh,0fbh,0a4h,03ah	;85a0   GOSUB4310:
	defb 0afh,028h,00fh,058h,02ch,011h,029h,0f2h,028h,00fh,060h,02ch,00fh,0c0h,029h,02ch,012h,02ch,042h,046h,03ah	;85a5   LINE(88,0)-(96,192),1,BF:
	defb 082h,049h,0efh,011h,0d9h,015h,03ah	;85ba   FORI=0TO4:
	defb 0afh,028h,049h,0f3h,00fh,010h,0f1h,019h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,019h,02ch,00fh,0c0h,029h,02ch	;85c1   LINE(I*16+8,0)-(I*16+8,192),1
	defb 012h	;85d9
	defb 000h	;85da
l630_fin:
; Las otras barras
l640:
	defw l640_fin,640		;85db   640
	defb 0afh,028h,049h,0f3h,00fh,010h,0f1h,00fh,070h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,070h,02ch,00fh,0c0h	;85df   LINE(I*16+112,0)-(I*16+112,192),1:
	defb 029h,02ch,012h,03ah	;85f7
	defb 083h,03ah	;85fb   NEXT:
	defb 082h,049h,0efh,011h,0d9h,017h,03ah	;85fd   FORI=0TO6:
	defb 0afh,028h,011h,02ch,049h,0f3h,00fh,018h,0f1h,00fh,018h,029h,0f2h,028h,00fh,0b8h,02ch,049h,0f3h,00fh,018h,0f1h,00fh,018h	;8604   LINE(0,I*24+24)-(184,I*24+24),1:
	defb 029h,02ch,012h,03ah	;861c
	defb 083h	;8620   NEXT
	defb 000h	;8621
l640_fin:
; El letrero "Camara acorazada" y el tirador
l650:
	defw l650_fin,650		;8622   650
	defb 0afh,028h,00fh,040h,02ch,00fh,010h,029h,0f2h,028h,00fh,078h,02ch,00fh,028h,029h,02ch,017h,02ch,042h,046h,03ah	;8626   LINE(64,16)-(120,40),6,BF:
	defb 0afh,028h,00fh,060h,02ch,00fh,048h,029h,0f2h,028h,00fh,068h,02ch,00fh,060h,029h,02ch,019h,02ch,042h,046h,03ah	;863c   LINE(96,72)-(104,96),8,BF:
	defb 0c2h,028h,00fh,048h,02ch,00fh,018h,029h,02ch,017h,03ah	;8652   PSET(72,24),6:
	defb 091h,023h,012h,02ch,022h,097h,0fdh,09ah,09ch,0e2h,022h	;865d   PRINT#1,"きんこしつ"
	defb 000h	;8668
l650_fin:
; "¡Ah! Por fin la entrada de la camara"
l660:
	defw l660_fin,660		;8669   660
	defb 041h,024h,0efh,022h,020h,095h,08fh,020h,021h,021h,02fh,0f4h,08fh,0e4h,097h,0fdh,09ah,02fh,09ch,0e2h,0e9h,092h,0f8h,02fh	;866d   A$=" おっ !!/やっときんこ/しつのいり/く゛ちにきた":
	defb 098h,0deh,0e1h,0e6h,097h,0e0h,022h,03ah	;8685
	defb 08dh,020h,00dh,02ch,0b1h,03ah	;868d   GOSUB 7000:
	defb 08dh,020h,00dh,056h,0a5h	;8693   GOSUB 4380
	defb 000h	;8698
l660_fin:
; La cerradura, de cerca
l730:
	defw l730_fin,730		;8699   730
	defb 08dh,00dh,0fbh,0a4h,03ah	;869d   GOSUB4310:
	defb 0afh,028h,00fh,018h,02ch,011h,029h,0f2h,028h,00fh,028h,02ch,00fh,0c0h,029h,02ch,017h,02ch,042h,046h,03ah	;86a2   LINE(24,0)-(40,192),6,BF:
	defb 0afh,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,090h,02ch,00fh,0c0h,029h,02ch,017h,02ch,042h,046h	;86b7   LINE(128,0)-(144,192),6,BF
	defb 000h	;86cb
l730_fin:
; La cerradura, de cerca
l740:
	defw l740_fin,740		;86cc   740
	defb 0afh,028h,011h,02ch,00fh,020h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,030h,029h,02ch,017h,02ch,042h,046h,03ah	;86d0   LINE(0,32)-(184,48),6,BF:
	defb 0afh,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,090h,029h,02ch,017h,02ch,042h,046h	;86e5   LINE(0,128)-(184,144),6,BF
	defb 000h	;86f9
l740_fin:
; El cartel
l750:
	defw l750_fin,750		;86fa   750
	defb 0afh,028h,00fh,028h,02ch,019h,029h,0f2h,028h,00fh,098h,02ch,00fh,0a0h,029h,02ch,00fh,00bh,02ch,042h,046h,03ah	;86fe   LINE(40,8)-(152,160),11,BF:
	defb 0afh,028h,00fh,038h,02ch,00fh,010h,029h,0f2h,028h,00fh,088h,02ch,00fh,02dh,029h,02ch,018h,02ch,042h,046h,03ah	;8714   LINE(56,16)-(136,45),7,BF:
	defb 0c2h,028h,00fh,039h,02ch,00fh,01eh,029h,02ch,018h,03ah	;872a   PSET(57,30),7:
	defb 091h,023h,012h,02ch,022h,048h,069h,074h,020h,026h,020h,042h,06ch,06fh,077h,022h	;8735   PRINT#1,"Hit & Blow"
	defb 000h	;8745
l750_fin:
; Los cinco renglones, y H y B
l760:
	defw l760_fin,760		;8746   760
	defb 082h,049h,0efh,012h,0d9h,016h,03ah	;874a   FORI=1TO5:
	defb 0afh,028h,00fh,040h,02ch,049h,0f3h,00fh,010h,0f1h,00fh,028h,029h,0f2h,028h,00fh,080h,02ch,049h,0f3h,00fh,010h,0f1h,00fh	;8751   LINE(64,I*16+40)-(128,I*16+56),1,B:
	defb 038h,029h,02ch,012h,02ch,042h,03ah	;8769
	defb 0c2h,028h,00fh,030h,02ch,049h,0f3h,00fh,010h,0f1h,00fh,030h,029h,02ch,00fh,00bh,03ah	;8770   PSET(48,I*16+48),11:
	defb 091h,023h,012h,02ch,049h,03ah	;8781   PRINT#1,I:
	defb 083h,03ah	;8787   NEXT:
	defb 0c2h,028h,00fh,050h,02ch,00fh,030h,029h,02ch,00fh,00eh,03ah	;8789   PSET(80,48),14:
	defb 091h,023h,012h,02ch,022h,048h,020h,020h,042h,022h	;8795   PRINT#1,"H  B"
	defb 000h	;879f
l760_fin:
; "Es una cerradura de Hit & Blow"
l765:
	defw l765_fin,765		;87a0   765
	defb 041h,024h,0efh,022h,048h,069h,074h,020h,026h,02fh,042h,06ch,06fh,077h,0e9h,02fh,096h,097h,0deh,0e0h,0deh,022h,03ah	;87a4   A$="Hit &/Blowの/かき゛た゛":
	defb 08dh,00dh,02ch,0b1h	;87bb   GOSUB7000
	defb 000h	;87bf
l765_fin:
; Tres fichas, llaves
l770:
	defw l770_fin,770		;87c0   770
	defb 051h,0efh,014h,03ah	;87c4   Q=3:
	defb 08dh,00dh,090h,0a4h,03ah	;87c8   GOSUB4270:
	defb 050h,050h,0efh,013h,03ah	;87cd   PP=2:
	defb 08dh,00dh,010h,0a4h,03ah	;87d2   GOSUB4230:
	defb 04fh,04bh,0efh,011h,03ah	;87d7   OK=0:
	defb 058h,0efh,00fh,0c0h,03ah	;87dc   X=192:
	defb 059h,0efh,00fh,088h,03ah	;87e1   Y=136:
	defb 097h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0efh,049h,0f3h,00fh,018h,0f1h,00fh,028h,03ah	;87e6   DEFFNMX(HH,I)=I*24+40:
	defb 097h,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,0efh,048h,048h,0f3h,00fh,010h,0f1h,00fh,028h	;87f9   DEFFNMY(HH,I)=HH*16+40
	defb 000h	;880c
l770_fin:
; Cada intento
l780:
	defw l780_fin,780		;880d   780
	defb 082h,048h,048h,0efh,012h,0d9h,016h,03ah	;8811   FORHH=1TO5:
	defb 08dh,00dh,015h,09eh	;8819   GOSUB3480
	defb 000h	;881d
l780_fin:
; Las pistas
l790:
	defw l790_fin,790		;881e   790
	defb 08dh,00dh,085h,09fh,03ah	;8822   GOSUB3560:
	defb 0c2h,028h,00fh,031h,02ch,048h,048h,0f3h,00fh,010h,0f1h,00fh,030h,029h,02ch,00fh,00ah,03ah	;8827   PSET(49,HH*16+48),10:
	defb 091h,023h,012h,02ch,022h,020h,020h,020h,022h,048h,03bh,042h	;8839   PRINT#1,"   "H;B
	defb 000h	;8845
l790_fin:
; Las tres en su sitio
l800:
	defw l800_fin,800		;8846   800
	defb 08bh,048h,0efh,014h,0dah	;884a   IFH=3THEN
	defb 04fh,04bh,0efh,012h,03ah	;884f   OK=1:
	defb 048h,048h,0efh,016h	;8854   HH=5
	defb 000h	;8858
l800_fin:
; Si no: "¡Al ladron! ¡Al ladron!"
l810:
	defw l810_fin,810		;8859   810
	defb 083h,03ah	;885d   NEXT:
	defb 08bh,04fh,04bh,0f0h,0eeh,012h,0dah	;885f   IFOK<>1THEN
	defb 020h,041h,024h,0efh,022h,02fh,0c4h,0deh,0dbh,0ceh,0deh,0b3h,0c0h,0deh,0a7h,0b0h,0b0h,0b0h,020h,02fh,0c4h,0deh,0dbh,0ceh	;8866    A$="/ト゛ロホ゛ウタ゛ァーーー /ト゛ロホ゛ウタ゛ァーーー":
	defb 0deh,0b3h,0c0h,0deh,0a7h,0b0h,0b0h,0b0h,022h,03ah	;887e
	defb 089h,020h,00dh,039h,09dh	;8888   GOTO 3420
	defb 000h	;888d
l810_fin:
; La musica
l830:
	defw l830_fin,830		;888e   830
	defb 08dh,00dh,024h,0a3h,03ah	;8892   GOSUB4110:
	defb 08dh,00dh,02ch,0a5h,03ah	;8897   GOSUB4330:
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h	;889c   PUTSPRITE0,(0,208),0,0
	defb 000h	;88aa
l830_fin:

; ===== 4. LA ALARMA: CUATRO FICHAS, CUATRO INTENTOS =====
; El pasillo
l850:
	defw l850_fin,850		;88ab   850
	defb 08dh,00dh,0fbh,0a4h,03ah	;88af   GOSUB4310:
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0c0h,029h,02ch,00fh,00ch,02ch,042h,03ah	;88b4   LINE(0,0)-(184,192),12,B:
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,040h,02ch,00fh,038h,029h,02ch,00fh,00ch,03ah	;88c8   LINE(0,0)-(64,56),12:
	defb 0afh,028h,00fh,040h,02ch,00fh,038h,029h,0f2h,028h,00fh,040h,02ch,00fh,068h,029h,02ch,00fh,00ch,03ah	;88da   LINE(64,56)-(64,104),12:
	defb 0afh,028h,00fh,040h,02ch,00fh,068h,029h,0f2h,028h,011h,02ch,00fh,0b0h,029h,02ch,00fh,00ch,03ah	;88ee   LINE(64,104)-(0,176),12:
	defb 0bfh,028h,016h,02ch,00fh,032h,029h,02ch,00fh,00ch	;8901   PAINT(5,50),12
	defb 000h	;890b
l850_fin:
; El pasillo
l860:
	defw l860_fin,860		;890c   860
	defb 0afh,028h,00fh,0b8h,02ch,011h,029h,0f2h,028h,00fh,078h,02ch,00fh,038h,029h,02ch,00fh,00ch,03ah	;8910   LINE(184,0)-(120,56),12:
	defb 0afh,028h,00fh,078h,02ch,00fh,038h,029h,0f2h,028h,00fh,078h,02ch,00fh,068h,029h,02ch,00fh,00ch,03ah	;8923   LINE(120,56)-(120,104),12:
	defb 0afh,028h,00fh,078h,02ch,00fh,068h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0b0h,029h,02ch,00fh,00ch,03ah	;8937   LINE(120,104)-(184,176),12:
	defb 0bfh,028h,00fh,08ch,02ch,00fh,032h,029h,02ch,00fh,00ch	;894b   PAINT(140,50),12
	defb 000h	;8956
l860_fin:
; El fondo
l870:
	defw l870_fin,870		;8957   870
	defb 0afh,028h,00fh,040h,02ch,00fh,038h,029h,0f2h,028h,00fh,077h,02ch,00fh,068h,029h,02ch,00fh,00eh,02ch,042h,046h	;895b   LINE(64,56)-(119,104),14,BF
	defb 000h	;8971
l870_fin:
; Los cuatro rayos y las cuatro columnas
l880:
	defw l880_fin,880		;8972   880
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;8976   FORI=0TO3:
	defb 0afh,028h,00fh,020h,02ch,049h,0f3h,00fh,010h,0f1h,00fh,038h,029h,0f2h,028h,00fh,08fh,02ch,049h,0f3h,00fh,010h,0f1h,00fh	;897d   LINE(32,I*16+56)-(143,I*16+56),9:
	defb 038h,029h,02ch,01ah,03ah	;8995
	defb 0afh,028h,049h,0f3h,00fh,010h,0f1h,00fh,038h,02ch,00fh,070h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,048h,02ch,00fh	;899a   LINE(I*16+56,112)-(I*16+72,176),1,B
	defb 0b0h,029h,02ch,012h,02ch,042h	;89b2
	defb 000h	;89b8
l880_fin:
; La cuarta columna y los numeros
l890:
	defw l890_fin,890		;89b9   890
	defb 0afh,028h,049h,0f3h,00fh,010h,0f1h,00fh,038h,02ch,00fh,070h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,048h,02ch,00fh	;89bd   LINE(I*16+56,112)-(I*16+72,176),1,B:
	defb 0b0h,029h,02ch,012h,02ch,042h,03ah	;89d5
	defb 0c2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,038h,02ch,00fh,069h,029h,02ch,00fh,00eh,03ah	;89dc   PSET(I*16+56,105),14:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;89ed   PRINT#1,I+1:
	defb 083h	;89f5   NEXT
	defb 000h	;89f6
l890_fin:
; "¡Una alarma de infrarrojos!"
l895:
	defw l895_fin,895		;89f7   895
	defb 041h,024h,0efh,022h,09eh,097h,096h,0deh,092h,09eh,02fh,0fdh,099h,092h,0eeh,093h,097h,02fh,0e0h,0deh,021h,022h,03ah	;89fb   A$="せきか゛いせ/んけいほうき/た゛!":
	defb 08dh,00dh,02ch,0b1h	;8a12   GOSUB7000
	defb 000h	;8a16
l895_fin:
; H y B, de cada columna
l900:
	defw l900_fin,900		;8a17   900
	defb 0c2h,028h,00fh,038h,02ch,00fh,0b1h,029h,02ch,018h,03ah	;8a1b   PSET(56,177),7:
	defb 091h,023h,012h,02ch,022h,048h,042h,048h,042h,048h,042h,048h,042h,022h	;8a26   PRINT#1,"HBHBHBHB"
	defb 000h	;8a34
l900_fin:
; Cuatro fichas, bombillas
l910:
	defw l910_fin,910		;8a35   910
	defb 051h,0efh,015h,03ah	;8a39   Q=4:
	defb 08dh,00dh,090h,0a4h,03ah	;8a3d   GOSUB4270:
	defb 050h,050h,0efh,016h,03ah	;8a42   PP=5:
	defb 08dh,00dh,010h,0a4h,03ah	;8a47   GOSUB4230:
	defb 04fh,04bh,0efh,011h,03ah	;8a4c   OK=0:
	defb 058h,0efh,00fh,0c0h,03ah	;8a51   X=192:
	defb 059h,0efh,00fh,088h,03ah	;8a56   Y=136:
	defb 097h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0efh,048h,048h,0f3h,00fh,010h,0f1h,00fh,028h,03ah	;8a5b   DEFFNMX(HH,I)=HH*16+40:
	defb 097h,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,0efh,049h,0f3h,00fh,010h,0f1h,00fh,060h	;8a6f   DEFFNMY(HH,I)=I*16+96
	defb 000h	;8a81
l910_fin:
; Cada intento
l920:
	defw l920_fin,920		;8a82   920
	defb 082h,048h,048h,0efh,012h,0d9h,015h,03ah	;8a86   FORHH=1TO4:
	defb 08dh,00dh,015h,09eh	;8a8e   GOSUB3480
	defb 000h	;8a92
l920_fin:
; Las pistas
l930:
	defw l930_fin,930		;8a93   930
	defb 08dh,00dh,085h,09fh,03ah	;8a97   GOSUB3560:
	defb 0c2h,028h,048h,048h,0f3h,00fh,010h,0f1h,00fh,020h,02ch,00fh,0b8h,029h,02ch,018h,03ah	;8a9c   PSET(HH*16+32,184),7:
	defb 091h,023h,012h,02ch,048h,03ah	;8aad   PRINT#1,H:
	defb 0c2h,028h,048h,048h,0f3h,00fh,010h,0f1h,00fh,028h,02ch,00fh,0b8h,029h,02ch,018h,03ah	;8ab3   PSET(HH*16+40,184),7:
	defb 091h,023h,012h,02ch,042h	;8ac4   PRINT#1,B
	defb 000h	;8ac9
l930_fin:
; Las cuatro en su sitio
l940:
	defw l940_fin,940		;8aca   940
	defb 08bh,048h,0efh,015h,0dah	;8ace   IFH=4THEN
	defb 04fh,04bh,0efh,012h,03ah	;8ad3   OK=1:
	defb 048h,048h,0efh,015h	;8ad8   HH=4
	defb 000h	;8adc
l940_fin:
; Si no: "¡Al ladron!"
l950:
	defw l950_fin,950		;8add   950
	defb 083h,03ah	;8ae1   NEXT:
	defb 08bh,04fh,04bh,0f0h,0eeh,012h,0dah	;8ae3   IFOK<>1THEN
	defb 020h,041h,024h,0efh,022h,0c4h,0deh,0dbh,0ceh,0deh,0b3h,0c0h,0deh,0a7h,0b0h,0b0h,0b0h,022h,03ah	;8aea    A$="ト゛ロホ゛ウタ゛ァーーー":
	defb 089h,020h,00dh,039h,09dh	;8afd   GOTO 3420
	defb 000h	;8b02
l950_fin:
; La musica
l970:
	defw l970_fin,970		;8b03   970
	defb 08dh,00dh,024h,0a3h,03ah	;8b07   GOSUB4110:
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h	;8b0c   PUTSPRITE0,(0,208),0,0
	defb 000h	;8b1a
l970_fin:

; ===== 5. LAS CUATRO PUERTAS =====
; El pasillo libre
l990:
	defw l990_fin,990		;8b1b   990
	defb 08dh,00dh,0fbh,0a4h,03ah	;8b1f   GOSUB4310:
	defb 057h,0efh,00ch,0cbh,0beh,03ah	;8b24   W=&HBECB:
	defb 08dh,00dh,0e4h,0a5h	;8b2a   GOSUB4480
	defb 000h	;8b2e
l990_fin:
; "Oh, un pasillo nuevo"
l1020:
	defw l1020_fin,1020		;8b2f   1020
	defb 041h,024h,0efh,022h,095h,0f4h,020h,03fh,02fh,091h,0e0h,0f7h,09ch,092h,02fh,0f0h,0e1h,096h,0deh,091h,0f9h,022h,03ah	;8b33   A$="おや ?/あたらしい/みちか゛ある":
	defb 08dh,020h,00dh,02ch,0b1h,03ah	;8b4a   GOSUB 7000:
	defb 08dh,020h,00dh,056h,0a5h	;8b50   GOSUB 4380
	defb 000h	;8b55
l1020_fin:
; La pared y el suelo
l1090:
	defw l1090_fin,1090		;8b56   1090
	defb 08dh,00dh,0fbh,0a4h,03ah	;8b5a   GOSUB4310:
	defb 0afh,028h,011h,02ch,00fh,018h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,068h,029h,02ch,00fh,00bh,02ch,042h,046h,03ah	;8b5f   LINE(0,24)-(184,104),11,BF:
	defb 0afh,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,078h,029h,02ch,00fh,00ch,02ch,042h,046h	;8b75   LINE(0,104)-(184,120),12,BF
	defb 000h	;8b8a
l1090_fin:
; La pared y el suelo
l1100:
	defw l1100_fin,1100		;8b8b   1100
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0c0h,029h,02ch,00fh,00dh,02ch,042h,046h	;8b8f   LINE(0,120)-(184,192),13,BF
	defb 000h	;8ba4
l1100_fin:
; Las cuatro puertas y su numero
l1110:
	defw l1110_fin,1110		;8ba5   1110
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;8ba9   FORI=0TO3:
	defb 0afh,028h,049h,0f3h,00fh,028h,0f1h,00fh,010h,02ch,00fh,038h,029h,0f2h,028h,049h,0f3h,00fh,028h,0f1h,00fh,030h,02ch,00fh	;8bb0   LINE(I*40+16,56)-(I*40+48,104),14,BF:
	defb 068h,029h,02ch,00fh,00eh,02ch,042h,046h,03ah	;8bc8
	defb 0bdh,012h,03ah	;8bd1   COLOR1:
	defb 0c2h,028h,049h,0f3h,00fh,028h,0f1h,00fh,010h,02ch,00fh,040h,029h,02ch,00fh,00eh,03ah	;8bd4   PSET(I*40+16,64),14:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;8be5   PRINT#1,I+1:
	defb 083h,03ah	;8bed   NEXT:
	defb 0bdh,00fh,00fh	;8bef   COLOR15
	defb 000h	;8bf2
l1110_fin:
; Que puerta señala la mano
l1114:
	defw l1114_fin,1114		;8bf3   1114
	defb 097h,0deh,041h,0efh,058h,0eeh,049h,0f3h,00fh,028h,0f1h,00fh,010h,0f6h,058h,0f0h,049h,0f3h,00fh,028h,0f1h,00fh,030h,0f6h	;8bf7   DEFFNA=X>I*40+16ANDX<I*40+48ANDY>56ANDY<104
	defb 059h,0eeh,00fh,038h,0f6h,059h,0f0h,00fh,068h	;8c0f
	defb 000h	;8c18
l1114_fin:
; "Hay muchas puertas" y "Abre la puerta de este color". La prueba es la rutina de abajo; luego, a los armarios
l1115:
	defw l1115_fin,1115		;8c19   1115
	defb 050h,050h,0efh,013h,03ah	;8c1d   PP=2:
	defb 043h,0efh,00fh,00dh,03ah	;8c22   C=13:
	defb 041h,031h,024h,0efh,022h,0e4h,0ebh,0deh,0f7h,096h,0deh,02fh,0e0h,098h,09bh,0fdh,091h,0f9h,022h,03ah	;8c27   A1$="とひ゛らか゛/たくさんある":
	defb 041h,032h,024h,0efh,022h,020h,020h,020h,020h,09ah,0e9h,02fh,092h,0fbh,0e9h,0e4h,0ebh,0deh,02fh,0f7h,086h,091h,099h,0fbh	;8c3b   A2$="    この/いろのとひ゛/らをあけろ":
	defb 022h,03ah	;8c53
	defb 08dh,00dh,063h,08ch,03ah	;8c55   GOSUB1120:
	defb 08dh,00dh,024h,0a3h,03ah	;8c5a   GOSUB4110:
	defb 089h,00dh,0e9h,08eh	;8c5f   GOTO1420
	defb 000h	;8c63
l1115_fin:

puertas:
; Cuatro renglones a la izquierda
l1120:
	defw l1120_fin,1120		;8c64   1120
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;8c68   FORI=0TO3:
	defb 0afh,028h,00fh,010h,02ch,049h,0f3h,00fh,010h,0f1h,00fh,078h,029h,0f2h,028h,00fh,050h,02ch,049h,0f3h,00fh,010h,0f1h,00fh	;8c6f   LINE(16,I*16+120)-(80,I*16+136),1,B:
	defb 088h,029h,02ch,012h,02ch,042h,03ah	;8c87
	defb 0c3h,028h,011h,02ch,049h,0f3h,00fh,010h,0f1h,00fh,07ch,029h,02ch,043h,03ah	;8c8e   PRESET(0,I*16+124),C:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;8c9d   PRINT#1,I+1:
	defb 083h	;8ca5   NEXT
	defb 000h	;8ca6
l1120_fin:
; Cinco cuadros pequenos para las pistas
l1130:
	defw l1130_fin,1130		;8ca7   1130
	defb 082h,049h,0efh,011h,0d9h,015h,03ah	;8cab   FORI=0TO4:
	defb 0afh,028h,00fh,078h,02ch,049h,0f3h,019h,0f1h,00fh,090h,029h,0f2h,028h,00fh,098h,02ch,049h,0f3h,019h,0f1h,00fh,098h,029h	;8cb2   LINE(120,I*8+144)-(152,I*8+152),1,B:
	defb 02ch,012h,02ch,042h,03ah	;8cca
	defb 0c3h,028h,00fh,068h,02ch,049h,0f3h,019h,0f1h,00fh,090h,029h,02ch,043h,03ah	;8ccf   PRESET(104,I*8+144),C:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;8cde   PRINT#1,I+1:
	defb 083h	;8ce6   NEXT
	defb 000h	;8ce7
l1130_fin:
; Y el quinto renglon
l1140:
	defw l1140_fin,1140		;8ce8   1140
	defb 0afh,028h,00fh,068h,02ch,00fh,078h,029h,0f2h,028h,00fh,0a8h,02ch,00fh,088h,029h,02ch,012h,02ch,042h,03ah	;8cec   LINE(104,120)-(168,136),1,B:
	defb 0c2h,028h,00fh,060h,02ch,00fh,07ch,029h,02ch,00fh,00dh,03ah	;8d01   PSET(96,124),13:
	defb 091h,023h,012h,02ch,022h,035h,022h	;8d0d   PRINT#1,"5"
	defb 000h	;8d14
l1140_fin:
; Cuatro fichas. DN es la puerta buena, y DO, el color de la ficha que va en ese sitio
l1145:
	defw l1145_fin,1145		;8d15   1145
	defb 051h,0efh,015h,03ah	;8d19   Q=4:
	defb 08dh,00dh,090h,0a4h,03ah	;8d1d   GOSUB4270:
	defb 044h,04eh,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h,03ah	;8d22   DN=INT(RND(1)*4+1):
	defb 044h,04fh,0efh,0ffh,094h,028h,0ffh,083h,028h,051h,024h,02ch,044h,04eh,02ch,012h,029h,029h,03ah	;8d33   DO=VAL(MID$(Q$,DN,1)):
	defb 08dh,00dh,010h,0a4h,03ah	;8d46   GOSUB4230:
	defb 058h,0efh,00fh,0c0h,03ah	;8d4b   X=192:
	defb 059h,0efh,00fh,088h,03ah	;8d50   Y=136:
	defb 097h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0efh,049h,0f3h,00fh,010h,0f2h,028h,048h,048h,0efh,016h,029h,0f3h,00fh	;8d55   DEFFNMX(HH,I)=I*16-(HH=5)*88:
	defb 058h,03ah	;8d6d
	defb 097h,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,0efh,048h,048h,0f3h,00fh,010h,0f1h,00fh,068h,0f1h,028h,048h,048h,0efh	;8d6f   DEFFNMY(HH,I)=HH*16+104+(HH=5)*64
	defb 016h,029h,0f3h,00fh,040h	;8d87
	defb 000h	;8d8c
l1145_fin:
; El texto de esta prueba
l1150:
	defw l1150_fin,1150		;8d8d   1150
	defb 041h,024h,0efh,041h,031h,024h,03ah	;8d91   A$=A1$:
	defb 08dh,020h,00dh,02ch,0b1h	;8d98   GOSUB 7000
	defb 000h	;8d9d
l1150_fin:
; Cinco intentos
l1180:
	defw l1180_fin,1180		;8d9e   1180
	defb 082h,048h,048h,0efh,012h,0d9h,016h,03ah	;8da2   FORHH=1TO5:
	defb 08dh,00dh,015h,09eh	;8daa   GOSUB3480
	defb 000h	;8dae
l1180_fin:
; Las pistas, con letras H y B
l1190:
	defw l1190_fin,1190		;8daf   1190
	defb 08dh,00dh,085h,09fh,03ah	;8db3   GOSUB3560:
	defb 0c2h,028h,00fh,07ah,02ch,048h,048h,0f3h,019h,0f1h,00fh,089h,029h,02ch,043h,03ah	;8db8   PSET(122,HH*8+137),C:
	defb 091h,023h,012h,02ch,0e3h,028h,048h,02ch,022h,048h,022h,029h,03bh,0e3h,028h,042h,02ch,022h,042h,022h,029h	;8dc8   PRINT#1,STRING$(H,"H");STRING$(B,"B")
	defb 000h	;8ddd
l1190_fin:
; Si lo saca, deja de probar. Si no lo saca, sigue igual: le toca adivinar
l1200:
	defw l1200_fin,1200		;8dde   1200
	defb 08bh,048h,0efh,015h,0dah	;8de2   IFH=4THEN
	defb 048h,048h,0efh,016h	;8de7   HH=5
	defb 000h	;8deb
l1200_fin:
; Si lo saca, deja de probar. Si no lo saca, sigue igual: le toca adivinar
l1210:
	defw l1210_fin,1210		;8dec   1210
	defb 083h	;8df0   NEXT
	defb 000h	;8df1
l1210_fin:
; Limpia el cuadro del texto
l1220:
	defw l1220_fin,1220		;8df2   1220
	defb 08dh,00dh,02ch,0a5h	;8df6   GOSUB4330
	defb 000h	;8dfa
l1220_fin:
; Ensena un color: hay que abrir la que ocupa el sitio de ese color
l1230:
	defw l1230_fin,1230		;8dfb   1230
	defb 0afh,028h,00fh,0c8h,02ch,00fh,01fh,029h,0f2h,028h,00fh,0d8h,02ch,00fh,025h,029h,02ch,043h,04ch,028h,044h,04fh,029h,02ch	;8dff   LINE(200,31)-(216,37),CL(DO),BF
	defb 042h,046h	;8e17
	defb 000h	;8e19
l1230_fin:
; "Abre la de este color"
l1240:
	defw l1240_fin,1240		;8e1a   1240
	defb 041h,024h,0efh,041h,032h,024h,03ah	;8e1e   A$=A2$:
	defb 08dh,020h,00dh,02ch,0b1h	;8e25   GOSUB 7000
	defb 000h	;8e2a
l1240_fin:
; La mano
l1290:
	defw l1290_fin,1290		;8e2b   1290
	defb 08dh,00dh,0f7h,0a2h	;8e2f   GOSUB3990
	defb 000h	;8e33
l1290_fin:
; En cual ha apretado
l1300:
	defw l1300_fin,1300		;8e34   1300
	defb 044h,04bh,0efh,011h,03ah	;8e38   DK=0:
	defb 082h,049h,0efh,011h,0d9h,014h	;8e3d   FORI=0TO3
	defb 000h	;8e43
l1300_fin:
; En ninguna: sigue
l1311:
	defw l1311_fin,1311		;8e44   1311
	defb 08bh,0deh,041h,0dah	;8e48   IFFNATHEN
	defb 020h,044h,04bh,0efh,049h,0f1h,012h	;8e4c    DK=I+1
	defb 000h	;8e53
l1311_fin:
; En ninguna: sigue
l1320:
	defw l1320_fin,1320		;8e54   1320
	defb 083h,03ah	;8e58   NEXT:
	defb 08bh,044h,04bh,0efh,011h,0dah	;8e5a   IFDK=0THEN
	defb 00dh,02ah,08eh	;8e60   1290
	defb 000h	;8e63
l1320_fin:
; Esconde la mano
l1330:
	defw l1330_fin,1330		;8e64   1330
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h	;8e68   PUTSPRITE0,(0,208),0,0
	defb 000h	;8e76
l1330_fin:
; La buena
l1340:
	defw l1340_fin,1340		;8e77   1340
	defb 08bh,044h,04bh,0efh,044h,04eh,0dah	;8e7b   IFDK=DNTHEN
	defb 08eh	;8e82   RETURN
	defb 000h	;8e83
l1340_fin:
; La mala: el calabozo
l1350:
	defw l1350_fin,1350		;8e84   1350
	defb 08dh,00dh,0fbh,0a4h,03ah	;8e88   GOSUB4310:
	defb 057h,0efh,00ch,004h,0bfh,03ah	;8e8d   W=&HBF04:
	defb 08dh,00dh,0e4h,0a5h	;8e93   GOSUB4480
	defb 000h	;8e97
l1350_fin:
; La ventana, con barrotes
l1390:
	defw l1390_fin,1390		;8e98   1390
	defb 082h,049h,0efh,011h,0d9h,016h,03ah	;8e9c   FORI=0TO5:
	defb 0afh,028h,049h,0f3h,019h,0f1h,00fh,048h,02ch,00fh,030h,029h,0f2h,028h,049h,0f3h,019h,0f1h,00fh,050h,02ch,00fh,048h,029h	;8ea3   LINE(I*8+72,48)-(I*8+80,72),1,B:
	defb 02ch,012h,02ch,042h,03ah	;8ebb
	defb 083h,03ah	;8ec0   NEXT:
	defb 08dh,00dh,056h,0a5h	;8ec2   GOSUB4380
	defb 000h	;8ec6
l1390_fin:
; "Te han atrapado"
l1400:
	defw l1400_fin,1400		;8ec7   1400
	defb 041h,024h,0efh,022h,020h,091h,0e5h,0e0h,0eah,0a4h,0e2h,096h,0efh,08fh,0e3h,09ch,0efh,092h,02fh,0efh,09ch,0e0h,0a1h,022h	;8ecb   A$=" あなたは、つかまってしまい/ました。":
	defb 03ah	;8ee3
	defb 089h,020h,00dh,039h,09dh	;8ee4   GOTO 3420
	defb 000h	;8ee9
l1400_fin:

; ===== 6. LOS ARMARIOS =====
; La habitacion
l1420:
	defw l1420_fin,1420		;8eea   1420
	defb 08dh,00dh,0fbh,0a4h,03ah	;8eee   GOSUB4310:
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,018h,02ch,00fh,018h,029h,02ch,017h,03ah	;8ef3   LINE(0,0)-(24,24),6:
	defb 0afh,028h,00fh,0b8h,02ch,011h,029h,0f2h,028h,00fh,0a0h,02ch,00fh,018h,029h,02ch,017h	;8f04   LINE(184,0)-(160,24),6
	defb 000h	;8f15
l1420_fin:
; La habitacion
l1430:
	defw l1430_fin,1430		;8f16   1430
	defb 0afh,028h,00fh,018h,02ch,00fh,018h,029h,0f2h,028h,00fh,0a0h,02ch,00fh,078h,029h,02ch,00fh,00bh,02ch,042h,046h,03ah	;8f1a   LINE(24,24)-(160,120),11,BF:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0c0h,029h,02ch,01ah,02ch,042h,046h	;8f31   LINE(0,120)-(184,192),9,BF
	defb 000h	;8f45
l1430_fin:
; Los cuatro armarios y su numero
l1440:
	defw l1440_fin,1440		;8f46   1440
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;8f4a   FORI=0TO3:
	defb 0afh,028h,00fh,011h,0f2h,028h,049h,0fbh,013h,0f0h,0eeh,011h,029h,0f3h,00fh,028h,02ch,00fh,021h,0f2h,028h,049h,0eeh,012h	;8f51   LINE(17-(IMOD2<>0)*40,33-(I>1)*40)-(55-(IMOD2<>0)*40,71-(I>1)*40),5,BF:
	defb 029h,0f3h,00fh,028h,029h,0f2h,028h,00fh,037h,0f2h,028h,049h,0fbh,013h,0f0h,0eeh,011h,029h,0f3h,00fh,028h,02ch,00fh,047h	;8f69
	defb 0f2h,028h,049h,0eeh,012h,029h,0f3h,00fh,028h,029h,02ch,016h,02ch,042h,046h,03ah	;8f81
	defb 0bdh,012h,03ah	;8f91   COLOR1:
	defb 0c2h,028h,00fh,018h,0f2h,028h,049h,0fbh,013h,0f0h,0eeh,011h,029h,0f3h,00fh,028h,02ch,00fh,038h,0f2h,028h,049h,0eeh,012h	;8f94   PSET(24-(IMOD2<>0)*40,56-(I>1)*40),5:
	defb 029h,0f3h,00fh,028h,029h,02ch,016h,03ah	;8fac
	defb 091h,023h,012h,02ch,049h,0f1h,012h	;8fb4   PRINT#1,I+1
	defb 000h	;8fbb
l1440_fin:
; Los cuatro intentos
l1450:
	defw l1450_fin,1450		;8fbc   1450
	defb 0afh,028h,00fh,010h,0f2h,028h,049h,0fbh,013h,0f0h,0eeh,011h,029h,0f3h,00fh,028h,02ch,00fh,078h,0f2h,028h,049h,0eeh,012h	;8fc0   LINE(16-(IMOD2<>0)*40,120-(I>1)*32)-(48-(IMOD2<>0)*40,152-(I>1)*32),1,B:
	defb 029h,0f3h,00fh,020h,029h,0f2h,028h,00fh,030h,0f2h,028h,049h,0fbh,013h,0f0h,0eeh,011h,029h,0f3h,00fh,028h,02ch,00fh,098h	;8fd8
	defb 0f2h,028h,049h,0eeh,012h,029h,0f3h,00fh,020h,029h,02ch,012h,02ch,042h,03ah	;8ff0
	defb 0c2h,028h,0f2h,028h,049h,0fbh,013h,0f0h,0eeh,011h,029h,0f3h,00fh,02ah,02ch,00fh,084h,0f2h,028h,049h,0eeh,012h,029h,0f3h	;8fff   PSET(-(IMOD2<>0)*42,132-(I>1)*32),9:
	defb 00fh,020h,029h,02ch,01ah,03ah	;9017
	defb 091h,023h,012h,02ch,049h,0f1h,012h	;901d   PRINT#1,I+1
	defb 000h	;9024
l1450_fin:
; Y los cuadros de las pistas
l1460:
	defw l1460_fin,1460		;9025   1460
	defb 0afh,028h,00fh,078h,02ch,049h,0f3h,019h,0f1h,00fh,090h,029h,0f2h,028h,00fh,098h,02ch,049h,0f3h,019h,0f1h,00fh,098h,029h	;9029   LINE(120,I*8+144)-(152,I*8+152),1,B:
	defb 02ch,012h,02ch,042h,03ah	;9041
	defb 0c2h,028h,00fh,068h,02ch,049h,0f3h,019h,0f1h,00fh,090h,029h,02ch,01ah,03ah	;9046   PSET(104,I*8+144),9:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;9055   PRINT#1,I+1:
	defb 083h	;905d   NEXT
	defb 000h	;905e
l1460_fin:
; "¡Oh, armarios!"
l1470:
	defw l1470_fin,1470		;905f   1470
	defb 041h,024h,0efh,022h,020h,095h,095h,08fh,021h,02fh,0dbh,0afh,0b6h,0b0h,0e0h,0deh,022h,03ah	;9063   A$=" おおっ!/ロッカーた゛":
	defb 08dh,00dh,02ch,0b1h	;9075   GOSUB7000
	defb 000h	;9079
l1470_fin:
; Cuatro fichas, llaves; DN, el armario bueno
l1490:
	defw l1490_fin,1490		;907a   1490
	defb 051h,0efh,015h,03ah	;907e   Q=4:
	defb 08dh,00dh,090h,0a4h,03ah	;9082   GOSUB4270:
	defb 044h,04eh,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h,03ah	;9087   DN=INT(RND(1)*4+1):
	defb 044h,04fh,0efh,0ffh,094h,028h,0ffh,083h,028h,051h,024h,02ch,044h,04eh,02ch,012h,029h,029h,03ah	;9098   DO=VAL(MID$(Q$,DN,1)):
	defb 050h,050h,0efh,013h,03ah	;90ab   PP=2:
	defb 08dh,00dh,010h,0a4h,03ah	;90b0   GOSUB4230:
	defb 058h,0efh,00fh,0c0h,03ah	;90b5   X=192:
	defb 059h,0efh,00fh,088h,03ah	;90ba   Y=136:
	defb 097h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0efh,00fh,010h,0f2h,028h,049h,0fbh,013h,0efh,011h,029h,0f3h,00fh,010h	;90bf   DEFFNMX(HH,I)=16-(IMOD2=0)*16-(HHMOD2=0)*40:
	defb 0f2h,028h,048h,048h,0fbh,013h,0efh,011h,029h,0f3h,00fh,028h,03ah	;90d7
	defb 097h,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,0efh,00fh,078h,0f2h,028h,049h,0eeh,013h,029h,0f3h,00fh,010h,0f2h,028h	;90e4   DEFFNMY(HH,I)=120-(I>2)*16-(HH>2)*32
	defb 048h,048h,0eeh,013h,029h,0f3h,00fh,020h	;90fc
	defb 000h	;9104
l1490_fin:
; Cuatro intentos
l1500:
	defw l1500_fin,1500		;9105   1500
	defb 082h,048h,048h,0efh,012h,0d9h,015h,03ah	;9109   FORHH=1TO4:
	defb 08dh,00dh,015h,09eh	;9111   GOSUB3480
	defb 000h	;9115
l1500_fin:
; Las pistas
l1510:
	defw l1510_fin,1510		;9116   1510
	defb 08dh,00dh,085h,09fh,03ah	;911a   GOSUB3560:
	defb 0c2h,028h,00fh,07ah,02ch,048h,048h,0f3h,019h,0f1h,00fh,089h,029h,02ch,01ah,03ah	;911f   PSET(122,HH*8+137),9:
	defb 091h,023h,012h,02ch,0e3h,028h,048h,02ch,022h,048h,022h,029h,03bh,0e3h,028h,042h,02ch,022h,042h,022h,029h	;912f   PRINT#1,STRING$(H,"H");STRING$(B,"B")
	defb 000h	;9144
l1510_fin:
; Si lo saca, deja de probar
l1520:
	defw l1520_fin,1520		;9145   1520
	defb 08bh,048h,0efh,015h,0dah	;9149   IFH=4THEN
	defb 048h,048h,0efh,015h	;914e   HH=4
	defb 000h	;9152
l1520_fin:
; Si lo saca, deja de probar
l1530:
	defw l1530_fin,1530		;9153   1530
	defb 083h	;9157   NEXT
	defb 000h	;9158
l1530_fin:
; Limpia el cuadro del texto
l1540:
	defw l1540_fin,1540		;9159   1540
	defb 08dh,00dh,02ch,0a5h	;915d   GOSUB4330
	defb 000h	;9161
l1540_fin:
; Ensena el color
l1550:
	defw l1550_fin,1550		;9162   1550
	defb 0afh,028h,00fh,0c8h,02ch,00fh,01fh,029h,0f2h,028h,00fh,0d8h,02ch,00fh,025h,029h,02ch,043h,04ch,028h,044h,04fh,029h,02ch	;9166   LINE(200,31)-(216,37),CL(DO),BF
	defb 042h,046h	;917e
	defb 000h	;9180
l1550_fin:
; "Abre el armario de este color"
l1560:
	defw l1560_fin,1560		;9181   1560
	defb 041h,024h,0efh,022h,020h,020h,020h,020h,09ah,0e9h,02fh,092h,0fbh,0e9h,0dbh,0afh,0b6h,02fh,0b0h,086h,091h,099h,0fbh,021h	;9185   A$="    この/いろのロッカ/ーをあけろ!":
	defb 022h,03ah	;919d
	defb 08dh,020h,00dh,02ch,0b1h	;919f   GOSUB 7000
	defb 000h	;91a4
l1560_fin:
; La mano
l1600:
	defw l1600_fin,1600		;91a5   1600
	defb 08dh,00dh,0f7h,0a2h	;91a9   GOSUB3990
	defb 000h	;91ad
l1600_fin:
; En que armario ha apretado
l1610:
	defw l1610_fin,1610		;91ae   1610
	defb 044h,04bh,0efh,011h,03ah	;91b2   DK=0:
	defb 082h,049h,0efh,011h,0d9h,014h	;91b7   FORI=0TO3
	defb 000h	;91bd
l1610_fin:
; En que armario ha apretado
l1620:
	defw l1620_fin,1620		;91be   1620
	defb 08bh,058h,0eeh,00fh,010h,0f2h,028h,049h,0fbh,013h,0f0h,0eeh,011h,029h,0f3h,00fh,028h,0f6h,058h,0f0h,00fh,037h,0f2h,028h	;91c2   IFX>16-(IMOD2<>0)*40ANDX<55-(IMOD2<>0)*40ANDY>32-(I>1)*40ANDY<71-(I>1)*40THEN
	defb 049h,0fbh,013h,0f0h,0eeh,011h,029h,0f3h,00fh,028h,0f6h,059h,0eeh,00fh,020h,0f2h,028h,049h,0eeh,012h,029h,0f3h,00fh,028h	;91da
	defb 0f6h,059h,0f0h,00fh,047h,0f2h,028h,049h,0eeh,012h,029h,0f3h,00fh,028h,0dah	;91f2
	defb 044h,04bh,0efh,049h,0f1h,012h	;9201   DK=I+1
	defb 000h	;9207
l1620_fin:
; En que armario ha apretado
l1630:
	defw l1630_fin,1630		;9208   1630
	defb 083h,03ah	;920c   NEXT:
	defb 08bh,044h,04bh,0efh,011h,0dah	;920e   IFDK=0THEN
	defb 00dh,0a4h,091h	;9214   1600
	defb 000h	;9217
l1630_fin:
; Esconde la mano
l1640:
	defw l1640_fin,1640		;9218   1640
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h	;921c   PUTSPRITE0,(0,208),0,0
	defb 000h	;922a
l1640_fin:
; El malo: "¿Que estas abriendo? La llave esta en otro sitio"
l1650:
	defw l1650_fin,1650		;922b   1650
	defb 08bh,044h,04bh,0f0h,0eeh,044h,04eh,0dah	;922f   IFDK<>DNTHEN
	defb 03ah	;9237   :
	defb 08dh,00dh,0fbh,0a4h,03ah	;9238   GOSUB4310:
	defb 057h,0efh,00ch,024h,0b8h,03ah	;923d   W=&HB824:
	defb 08dh,00dh,0e4h,0a5h,03ah	;9243   GOSUB4480:
	defb 08dh,00dh,056h,0a5h,03ah	;9248   GOSUB4380:
	defb 041h,024h,0efh,022h,0e4h,0deh,09ah,086h,020h,091h,099h,0e3h,020h,092h,0f9h,0fdh,0e0h,0deh,02fh,0e1h,096h,0deh,093h,0e4h	;924d   A$="と゛こを あけて いるんた゛/ちか゛うところに かき゛は あるんた゛":
	defb 09ah,0fbh,0e6h,020h,096h,097h,0deh,0eah,020h,091h,0f9h,0fdh,0e0h,0deh,022h,03ah	;9265
	defb 089h,020h,00dh,039h,09dh	;9275   GOTO 3420
	defb 000h	;927a
l1650_fin:

; ===== 7. LAS CAJAS DE LAS LLAVES =====
; La musica y la habitacion
l1680:
	defw l1680_fin,1680		;927b   1680
	defb 08dh,00dh,024h,0a3h,03ah	;927f   GOSUB4110:
	defb 08dh,00dh,0fbh,0a4h,03ah	;9284   GOSUB4310:
	defb 0afh,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,098h,02ch,00fh,078h,029h,02ch,014h,02ch,042h,046h,03ah	;9289   LINE(16,16)-(152,120),3,BF:
	defb 0afh,028h,00fh,098h,02ch,00fh,010h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,078h,029h,02ch,01ah,02ch,042h,046h	;929f   LINE(152,16)-(184,120),9,BF
	defb 000h	;92b4
l1680_fin:
; El lado
l1690:
	defw l1690_fin,1690		;92b5   1690
	defb 0afh,028h,00fh,098h,02ch,00fh,010h,029h,0f2h,028h,00fh,0b8h,02ch,011h,029h,02ch,01ah,03ah	;92b9   LINE(152,16)-(184,0),9:
	defb 0afh,028h,00fh,0b8h,02ch,011h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,010h,029h,02ch,01ah,03ah	;92cb   LINE(184,0)-(184,16),9:
	defb 0bfh,028h,00fh,0aah,02ch,00fh,00eh,029h,02ch,01ah,03ah	;92dd   PAINT(170,14),9:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0c0h,029h,02ch,00fh,00bh,02ch,042h,046h	;92e8   LINE(0,120)-(184,192),11,BF
	defb 000h	;92fd
l1690_fin:
; Las cuatro cajas
l1700:
	defw l1700_fin,1700		;92fe   1700
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;9302   FORI=0TO3:
	defb 0afh,028h,049h,0f3h,00fh,020h,0f1h,00fh,018h,02ch,00fh,028h,029h,0f2h,028h,049h,0f3h,00fh,020h,0f1h,00fh,02bh,02ch,00fh	;9309   LINE(I*32+24,40)-(I*32+43,88),4,BF:
	defb 058h,029h,02ch,015h,02ch,042h,046h,03ah	;9321
	defb 0bdh,00fh,00fh,03ah	;9329   COLOR15:
	defb 0c2h,028h,049h,0f3h,00fh,020h,0f1h,00fh,018h,02ch,00fh,038h,029h,02ch,015h,03ah	;932d   PSET(I*32+24,56),4:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;933d   PRINT#1,I+1:
	defb 083h	;9345   NEXT
	defb 000h	;9346
l1700_fin:
; Que caja señala la mano
l1704:
	defw l1704_fin,1704		;9347   1704
	defb 097h,020h,0deh,041h,0efh,058h,0eeh,049h,0f3h,00fh,020h,0f1h,00fh,016h,0f6h,058h,0f0h,049h,0f3h,00fh,020h,0f1h,00fh,02fh	;934b   DEF FNA=X>I*32+22ANDX<I*32+47ANDY>40ANDY<88
	defb 0f6h,059h,0eeh,00fh,028h,0f6h,059h,0f0h,00fh,058h	;9363
	defb 000h	;936d
l1704_fin:
; "Hay cajas de llaves". La misma rutina que las puertas
l1705:
	defw l1705_fin,1705		;936e   1705
	defb 050h,050h,0efh,015h,03ah	;9372   PP=4:
	defb 043h,0efh,00fh,00bh,03ah	;9377   C=11:
	defb 041h,031h,024h,0efh,022h,096h,097h,0deh,0e9h,0eah,09ah,02fh,096h,0deh,091h,0f9h,022h,03ah	;937c   A1$="かき゛のはこ/か゛ある":
	defb 041h,032h,024h,0efh,022h,020h,020h,020h,020h,09ah,0e9h,02fh,092h,0fbh,0e9h,0eah,09ah,086h,02fh,091h,099h,0fbh,022h,03ah	;938e   A2$="    この/いろのはこを/あけろ":
	defb 08dh,00dh,063h,08ch,03ah	;93a6   GOSUB1120:
	defb 08dh,00dh,024h,0a3h	;93ab   GOSUB4110
	defb 000h	;93af
l1705_fin:

; ===== 8. LA CAJA FUERTE =====
; Dibuja la caja fuerte
l1940:
	defw l1940_fin,1940		;93b0   1940
	defb 08dh,00dh,0fbh,0a4h,03ah	;93b4   GOSUB4310:
	defb 057h,0efh,00ch,065h,0beh,03ah	;93b9   W=&HBE65:
	defb 08dh,00dh,0e4h,0a5h	;93bf   GOSUB4480
	defb 000h	;93c3
l1940_fin:
; "¡Por fin estoy delante de la caja fuerte!"
l1980:
	defw l1980_fin,1980		;93c4   1980
	defb 041h,024h,0efh,022h,0e2h,092h,0e6h,02fh,097h,0fdh,09ah,0e9h,02fh,0efh,094h,0efh,0e3h,0deh,02fh,097h,0e0h,09fh,0deh,021h	;93c8   A$="ついに/きんこの/まえまて゛/きたそ゛!":
	defb 022h,03ah	;93e0
	defb 08dh,00dh,02ch,0b1h,03ah	;93e2   GOSUB7000:
	defb 08dh,00dh,056h,0a5h	;93e7   GOSUB4380
	defb 000h	;93eb
l1980_fin:
; La placa
l2020:
	defw l2020_fin,2020		;93ec   2020
	defb 08dh,00dh,0fbh,0a4h,03ah	;93f0   GOSUB4310:
	defb 0afh,028h,00fh,018h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a0h,02ch,00fh,078h,029h,02ch,016h,02ch,042h,046h	;93f5   LINE(24,16)-(160,120),5,BF
	defb 000h	;940a
l2020_fin:
; Las letras KEY
l2030:
	defw l2030_fin,2030		;940b   2030
	defb 057h,0efh,00ch,0b9h,0bah,03ah	;940f   W=&HBAB9:
	defb 08dh,00dh,0e4h,0a5h	;9415   GOSUB4480
	defb 000h	;9419
l2030_fin:
; Los cuatro huecos
l2040:
	defw l2040_fin,2040		;941a   2040
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;941e   FORI=0TO3:
	defb 0afh,028h,049h,0f3h,00fh,020h,0f1h,00fh,020h,02ch,00fh,048h,029h,0f2h,028h,049h,0f3h,00fh,020h,0f1h,00fh,038h,02ch,00fh	;9425   LINE(I*32+32,72)-(I*32+56,112),11,BF:
	defb 070h,029h,02ch,00fh,00bh,02ch,042h,046h,03ah	;943d
	defb 0bdh,012h,03ah	;9446   COLOR1:
	defb 0c2h,028h,049h,0f3h,00fh,020h,0f1h,00fh,020h,02ch,00fh,058h,029h,02ch,00fh,00bh,03ah	;9449   PSET(I*32+32,88),11:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;945a   PRINT#1,I+1:
	defb 083h,03ah	;9462   NEXT:
	defb 0bdh,00fh,00fh	;9464   COLOR15
	defb 000h	;9467
l2040_fin:
; Que hueco señala la mano
l2044:
	defw l2044_fin,2044		;9468   2044
	defb 097h,0deh,041h,0efh,058h,0eeh,049h,0f3h,00fh,020h,0f1h,00fh,01ch,0f6h,058h,0f0h,049h,0f3h,00fh,020h,0f1h,00fh,037h,0f6h	;946c   DEFFNA=X>I*32+28ANDX<I*32+55ANDY>72ANDY<112
	defb 059h,0eeh,00fh,048h,0f6h,059h,0f0h,00fh,070h	;9484
	defb 000h	;948d
l2044_fin:
; "Es la llave de la caja" y "Mete la llave de este color". La misma rutina
l2045:
	defw l2045_fin,2045		;948e   2045
	defb 050h,050h,0efh,015h,03ah	;9492   PP=4:
	defb 043h,0efh,00fh,00eh,03ah	;9497   C=14:
	defb 041h,031h,024h,0efh,022h,097h,0fdh,09ah,0e9h,02fh,096h,097h,0deh,0e0h,0deh,022h,03ah	;949c   A1$="きんこの/かき゛た゛":
	defb 041h,032h,024h,0efh,022h,020h,020h,020h,020h,09ah,0e9h,02fh,092h,0fbh,0e9h,096h,097h,0deh,02fh,086h,092h,0fah,0fbh,022h	;94ad   A2$="    この/いろのかき゛/をいれろ":
	defb 03ah	;94c5
	defb 08dh,00dh,063h,08ch,03ah	;94c6   GOSUB1120:
	defb 08dh,00dh,024h,0a3h	;94cb   GOSUB4110
	defb 000h	;94cf
l2045_fin:

; ===== EL ORO =====
; Diez lingotes, en cuatro filas, cada uno de un amarillo al azar
l2280:
	defw l2280_fin,2280		;94d0   2280
	defb 08dh,00dh,0fbh,0a4h,03ah	;94d4   GOSUB4310:
	defb 0afh,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0c0h,029h,02ch,00fh,00ch,02ch,042h,046h,03ah	;94d9   LINE(0,160)-(184,192),12,BF:
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;94ef   FORI=0TO3:
	defb 082h,04ah,0efh,011h,0d9h,049h,03ah	;94f6   FORJ=0TOI:
	defb 054h,054h,0efh,00fh,017h,0f3h,028h,014h,0f2h,049h,029h,03ah	;94fd   TT=23*(3-I):
	defb 058h,0efh,054h,054h,0f1h,04ah,0f3h,00fh,02eh,03ah	;9509   X=TT+J*46:
	defb 059h,0efh,049h,0f3h,00fh,018h,0f1h,00fh,040h,03ah	;9513   Y=I*24+64:
	defb 043h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,013h,029h,0f1h,00fh,00ah,03ah	;951d   C=INT(RND(1)*2)+10:
	defb 0afh,028h,058h,0f1h,019h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,026h,02ch,059h,029h,02ch,043h,03ah	;952e   LINE(X+8,Y)-(X+38,Y),C:
	defb 0afh,028h,058h,0f1h,00fh,026h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,02dh,02ch,059h,0f1h,00fh,017h,029h,02ch,043h,03ah	;9542   LINE(X+38,Y)-(X+45,Y+23),C:
	defb 0afh,028h,058h,0f1h,00fh,02dh,02ch,059h,0f1h,00fh,017h,029h,0f2h,028h,058h,02ch,059h,0f1h,00fh,017h,029h,02ch,043h,03ah	;955a   LINE(X+45,Y+23)-(X,Y+23),C:
	defb 0afh,028h,058h,02ch,059h,0f1h,00fh,017h,029h,0f2h,028h,058h,0f1h,019h,02ch,059h,029h,02ch,043h	;9572   LINE(X,Y+23)-(X+8,Y),C
	defb 000h	;9585
l2280_fin:
; Los rellena
l2310:
	defw l2310_fin,2310		;9586   2310
	defb 0bfh,028h,058h,0f1h,00fh,014h,02ch,059h,0f1h,00fh,00ah,029h,02ch,043h,03ah	;958a   PAINT(X+20,Y+10),C:
	defb 083h,03ah	;9599   NEXT:
	defb 083h	;959b   NEXT
	defb 000h	;959c
l2310_fin:
; "¡Bien! ¡O-oro! Ahora solo queda robar un coche y huir"
l2320:
	defw l2320_fin,2320		;959d   2320
	defb 041h,024h,0efh,022h,0f4h,08fh,0e0h,021h,02fh,097h,0a4h,097h,0fdh,0e0h,0deh,02fh,091h,0e4h,0eah,098h,0f9h,0efh,02fh,086h	;95a1   A$="やった!/き、きんた゛/あとはくるま/をぬすんて゛/にけ゛るのみ":
	defb 0e7h,09dh,0fdh,0e3h,0deh,02fh,0e6h,099h,0deh,0f9h,0e9h,0f0h,022h,03ah	;95b9
	defb 08dh,00dh,02ch,0b1h,03ah	;95c7   GOSUB7000:
	defb 08dh,00dh,056h,0a5h	;95cc   GOSUB4380
	defb 000h	;95d0
l2320_fin:

; ===== 9. EL COCHE: CINCO FICHAS, SEIS INTENTOS =====
; Dibuja el coche
l2400:
	defw l2400_fin,2400		;95d1   2400
	defb 08dh,00dh,0fbh,0a4h,03ah	;95d5   GOSUB4310:
	defb 057h,0efh,00ch,0a2h,0b8h,03ah	;95da   W=&HB8A2:
	defb 08dh,00dh,0e4h,0a5h	;95e0   GOSUB4480
	defb 000h	;95e4
l2400_fin:
; "Oh, huyamos en ese coche"
l2410:
	defw l2410_fin,2410		;95e5   2410
	defb 041h,024h,0efh,022h,020h,095h,08fh,020h,091h,0e9h,02fh,098h,0f9h,0efh,0e3h,0deh,02fh,0e6h,099h,0deh,0f6h,093h,022h,03ah	;95e9   A$=" おっ あの/くるまて゛/にけ゛よう":
	defb 08dh,00dh,02ch,0b1h,03ah	;9601   GOSUB7000:
	defb 08dh,00dh,056h,0a5h	;9606   GOSUB4380
	defb 000h	;960a
l2410_fin:
; El coche, de cerca
l2490:
	defw l2490_fin,2490		;960b   2490
	defb 08dh,00dh,0fbh,0a4h,03ah	;960f   GOSUB4310:
	defb 057h,0efh,00ch,03dh,0bfh,03ah	;9614   W=&HBF3D:
	defb 08dh,00dh,0e4h,0a5h	;961a   GOSUB4480
	defb 000h	;961e
l2490_fin:
; Los seis renglones, en dos columnas
l2540:
	defw l2540_fin,2540		;961f   2540
	defb 082h,049h,0efh,011h,0d9h,016h,03ah	;9623   FORI=0TO5:
	defb 0afh,028h,019h,0f2h,028h,049h,0eeh,013h,029h,0f3h,00fh,060h,02ch,049h,0f3h,00fh,010h,0f1h,00fh,088h,0f1h,028h,049h,0eeh	;962a   LINE(8-(I>2)*96,I*16+136+(I>2)*48)-STEP(80,16),1,B:
	defb 013h,029h,0f3h,00fh,030h,029h,0f2h,0dch,028h,00fh,050h,02ch,00fh,010h,029h,02ch,012h,02ch,042h,03ah	;9642
	defb 0c2h,028h,0f2h,028h,049h,0eeh,013h,029h,0f3h,00fh,060h,02ch,049h,0f3h,00fh,010h,0f1h,00fh,08ch,0f1h,028h,049h,0eeh,013h	;9656   PSET(-(I>2)*96,I*16+140+(I>2)*48),5:
	defb 029h,0f3h,00fh,030h,029h,02ch,016h,03ah	;966e
	defb 091h,023h,012h,02ch,0ffh,082h,028h,0ffh,093h,028h,049h,0f1h,012h,029h,02ch,012h,029h,03ah	;9676   PRINT#1,RIGHT$(STR$(I+1),1):
	defb 083h	;9688   NEXT
	defb 000h	;9689
l2540_fin:
; Los cuadros de las pistas
l2550:
	defw l2550_fin,2550		;968a   2550
	defb 082h,049h,0efh,011h,0d9h,016h,03ah	;968e   FORI=0TO5:
	defb 0afh,028h,00fh,020h,02ch,049h,0f3h,019h,0f1h,00fh,048h,029h,0f2h,0dch,028h,00fh,028h,02ch,019h,029h,02ch,012h,02ch,042h	;9695   LINE(32,I*8+72)-STEP(40,8),1,B:
	defb 03ah	;96ad
	defb 0c2h,028h,00fh,010h,02ch,049h,0f3h,019h,0f1h,00fh,048h,029h,02ch,01ah,03ah	;96ae   PSET(16,I*8+72),9:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;96bd   PRINT#1,I+1:
	defb 083h	;96c5   NEXT
	defb 000h	;96c6
l2550_fin:
; "¡Bien! Una llave asi la abro"
l2560:
	defw l2560_fin,2560		;96c7   2560
	defb 041h,024h,0efh,022h,0f6h,09ch,021h,09ah,0fdh,0e5h,02fh,096h,097h,0deh,0e5h,0f7h,02fh,091h,098h,09fh,0deh,022h,03ah	;96cb   A$="よし!こんな/かき゛なら/あくそ゛":
	defb 08dh,00dh,02ch,0b1h	;96e2   GOSUB7000
	defb 000h	;96e6
l2560_fin:
; Cinco fichas, llaves de coche
l2590:
	defw l2590_fin,2590		;96e7   2590
	defb 051h,0efh,016h,03ah	;96eb   Q=5:
	defb 08dh,00dh,090h,0a4h,03ah	;96ef   GOSUB4270:
	defb 050h,050h,0efh,018h,03ah	;96f4   PP=7:
	defb 08dh,00dh,010h,0a4h,03ah	;96f9   GOSUB4230:
	defb 04fh,04bh,0efh,011h,03ah	;96fe   OK=0:
	defb 058h,0efh,00fh,0c0h,03ah	;9703   X=192:
	defb 059h,0efh,00fh,088h,03ah	;9708   Y=136:
	defb 097h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0efh,049h,0f3h,00fh,010h,0f2h,019h,0f2h,028h,048h,048h,0eeh,014h,029h	;970d   DEFFNMX(HH,I)=I*16-8-(HH>3)*96:
	defb 0f3h,00fh,060h,03ah	;9725
	defb 097h,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,0efh,048h,048h,0f3h,00fh,010h,0f1h,00fh,078h,0f1h,028h,048h,048h,0eeh	;9729   DEFFNMY(HH,I)=HH*16+120+(HH>3)*48
	defb 014h,029h,0f3h,00fh,030h	;9741
	defb 000h	;9746
l2590_fin:
; Cada intento
l2600:
	defw l2600_fin,2600		;9747   2600
	defb 082h,048h,048h,0efh,012h,0d9h,017h,03ah	;974b   FORHH=1TO6:
	defb 08dh,00dh,015h,09eh	;9753   GOSUB3480
	defb 000h	;9757
l2600_fin:
; Las pistas
l2610:
	defw l2610_fin,2610		;9758   2610
	defb 08dh,00dh,085h,09fh,03ah	;975c   GOSUB3560:
	defb 0c2h,028h,00fh,022h,02ch,048h,048h,0f3h,019h,0f1h,00fh,041h,029h,02ch,01ah,03ah	;9761   PSET(34,HH*8+65),9:
	defb 091h,023h,012h,02ch,0e3h,028h,048h,02ch,022h,048h,022h,029h,03bh,0e3h,028h,042h,02ch,022h,042h,022h,029h	;9771   PRINT#1,STRING$(H,"H");STRING$(B,"B")
	defb 000h	;9786
l2610_fin:
; Las cinco en su sitio
l2620:
	defw l2620_fin,2620		;9787   2620
	defb 08bh,048h,0efh,016h,0dah	;978b   IFH=5THEN
	defb 04fh,04bh,0efh,012h,03ah	;9790   OK=1:
	defb 048h,048h,0efh,017h	;9795   HH=6
	defb 000h	;9799
l2620_fin:
; Si no: "Te han detenido por robar un coche"
l2630:
	defw l2630_fin,2630		;979a   2630
	defb 083h,03ah	;979e   NEXT:
	defb 08bh,04fh,04bh,0f0h,0eeh,012h,0dah	;97a0   IFOK<>1THEN
	defb 03ah	;97a7   :
	defb 041h,024h,0efh,022h,098h,0f9h,0efh,0e9h,020h,09eh,08fh,0e4h,093h,0e3h,0deh,02fh,0e0h,092h,0eeh,09bh,0fah,0efh,09ch,0e0h	;97a8   A$="くるまの せっとうて゛/たいほされました。":
	defb 0a1h,022h,03ah	;97c0
	defb 089h,020h,00dh,039h,09dh	;97c3   GOTO 3420
	defb 000h	;97c8
l2630_fin:
; La musica
l2660:
	defw l2660_fin,2660		;97c9   2660
	defb 08dh,00dh,024h,0a3h,03ah	;97cd   GOSUB4110:
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h	;97d2   PUTSPRITE0,(0,208),0,0
	defb 000h	;97e0
l2660_fin:

; ===== 10. EL PEAJE: SEIS FICHAS, SIETE INTENTOS =====
; Dibuja al hombre del peaje
l2680:
	defw l2680_fin,2680		;97e1   2680
	defb 08dh,00dh,0fbh,0a4h,03ah	;97e5   GOSUB4310:
	defb 057h,0efh,00ch,0f6h,0b8h,03ah	;97ea   W=&HB8F6:
	defb 08dh,00dh,0e4h,0a5h	;97f0   GOSUB4480
	defb 000h	;97f4
l2680_fin:
; "¡Muy bien! Si sabes hacer esto, te dejo pasar a la autopista"
l2690:
	defw l2690_fin,2690		;97f5   2690
	defb 041h,024h,0efh,022h,0f6h,02dh,09ch,021h,02fh,09ah,0fah,096h,0deh,02fh,0e3h,0deh,097h,0fah,0eah,0deh,02fh,0cah,0b2h,0b3h	;97f9   A$="よ-し!/これか゛/て゛きれは゛/ハイウェイに/とおして/やろう":
	defb 0aah,0b2h,0e6h,02fh,0e4h,095h,09ch,0e3h,02fh,0f4h,0fbh,093h,022h,03ah	;9811
	defb 08dh,020h,00dh,02ch,0b1h,03ah	;981f   GOSUB 7000:
	defb 08dh,00dh,056h,0a5h	;9825   GOSUB4380
	defb 000h	;9829
l2690_fin:
; El cartel "Airport Line"
l2770:
	defw l2770_fin,2770		;982a   2770
	defb 08dh,00dh,0fbh,0a4h,03ah	;982e   GOSUB4310:
	defb 0afh,028h,00fh,010h,02ch,011h,029h,0f2h,028h,00fh,0b0h,02ch,00fh,0c0h,029h,02ch,00fh,00bh,02ch,042h,046h,03ah	;9833   LINE(16,0)-(176,192),11,BF:
	defb 0c2h,028h,00fh,030h,02ch,00fh,01eh,029h,02ch,00fh,00bh,03ah	;9849   PSET(48,30),11:
	defb 091h,023h,012h,02ch,022h,041h,069h,072h,070h,06fh,072h,074h,020h,04ch,069h,06eh,065h,022h	;9855   PRINT#1,"Airport Line"
	defb 000h	;9867
l2770_fin:
; Los siete renglones
l2800:
	defw l2800_fin,2800		;9868   2800
	defb 082h,049h,0efh,011h,0d9h,017h,03ah	;986c   FORI=0TO6:
	defb 0afh,028h,00fh,018h,02ch,049h,0f3h,00fh,010h,0f1h,00fh,030h,029h,0f2h,0dch,028h,00fh,060h,02ch,00fh,010h,029h,02ch,012h	;9873   LINE(24,I*16+48)-STEP(96,16),1,B:
	defb 02ch,042h,03ah	;988b
	defb 0afh,028h,00fh,07ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,030h,029h,0f2h,0dch,028h,00fh,030h,02ch,019h,029h,02ch,012h,02ch	;988e   LINE(122,I*16+48)-STEP(48,8),1,B:
	defb 042h,03ah	;98a6
	defb 0c2h,028h,01ah,02ch,049h,0f3h,00fh,010h,0f1h,00fh,038h,029h,02ch,00fh,00eh,03ah	;98a8   PSET(9,I*16+56),14:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;98b8   PRINT#1,I+1:
	defb 083h	;98c0   NEXT
	defb 000h	;98c1
l2800_fin:
; "Parece que si no hago esto no paso"
l2810:
	defw l2810_fin,2810		;98c2   2810
	defb 041h,024h,0efh,022h,09ah,0fah,086h,02fh,0f4h,0f7h,0e5h,092h,0e4h,02fh,0e4h,095h,0fah,0e5h,092h,02fh,0f0h,0e0h,092h,0e0h	;98c6   A$="これを/やらないと/とおれない/みたいた゛な":
	defb 0deh,0e5h,022h,03ah	;98de
	defb 08dh,00dh,02ch,0b1h	;98e2   GOSUB7000
	defb 000h	;98e6
l2810_fin:
; Seis fichas, monedas de diez centavos
l2850:
	defw l2850_fin,2850		;98e7   2850
	defb 051h,0efh,017h,03ah	;98eb   Q=6:
	defb 08dh,00dh,090h,0a4h,03ah	;98ef   GOSUB4270:
	defb 050h,050h,0efh,017h,03ah	;98f4   PP=6:
	defb 08dh,00dh,010h,0a4h,03ah	;98f9   GOSUB4230:
	defb 04fh,04bh,0efh,011h,03ah	;98fe   OK=0:
	defb 058h,0efh,00fh,0c0h,03ah	;9903   X=192:
	defb 059h,0efh,00fh,088h,03ah	;9908   Y=136:
	defb 097h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0efh,049h,0f3h,00fh,010h,0f1h,019h,03ah	;990d   DEFFNMX(HH,I)=I*16+8:
	defb 097h,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,0efh,048h,048h,0f3h,00fh,010h,0f1h,00fh,020h	;991f   DEFFNMY(HH,I)=HH*16+32
	defb 000h	;9932
l2850_fin:
; Cada intento
l2860:
	defw l2860_fin,2860		;9933   2860
	defb 082h,048h,048h,0efh,012h,0d9h,018h,03ah	;9937   FORHH=1TO7:
	defb 08dh,00dh,015h,09eh	;993f   GOSUB3480
	defb 000h	;9943
l2860_fin:
; Las pistas
l2870:
	defw l2870_fin,2870		;9944   2870
	defb 08dh,00dh,085h,09fh,03ah	;9948   GOSUB3560:
	defb 0c2h,028h,00fh,07ch,02ch,048h,048h,0f3h,00fh,010h,0f1h,00fh,021h,029h,02ch,012h,03ah	;994d   PSET(124,HH*16+33),1:
	defb 0bdh,020h,012h,03ah	;995e   COLOR 1:
	defb 091h,023h,012h,02ch,0e3h,028h,048h,02ch,022h,048h,022h,029h,03bh,0e3h,028h,042h,02ch,022h,042h,022h,029h	;9962   PRINT#1,STRING$(H,"H");STRING$(B,"B")
	defb 000h	;9977
l2870_fin:
; Las seis en su sitio
l2880:
	defw l2880_fin,2880		;9978   2880
	defb 08bh,048h,0efh,017h,0dah	;997c   IFH=6THEN
	defb 04fh,04bh,0efh,012h,03ah	;9981   OK=1:
	defb 048h,048h,0efh,018h	;9986   HH=7
	defb 000h	;998a
l2880_fin:
; Si no: "¡Al que no sabe hacer esto no lo dejo pasar!"
l2890:
	defw l2890_fin,2890		;998b   2890
	defb 083h,03ah	;998f   NEXT:
	defb 08bh,04fh,04bh,0f0h,0eeh,012h,0dah	;9991   IFOK<>1THEN
	defb 020h,041h,024h,0efh,022h,09ah,0fah,096h,0deh,0e3h,0deh,097h,0e5h,092h,020h,0f4h,0e2h,086h,02fh,0e4h,095h,09dh,0fch,099h	;9998    A$="これか゛て゛きない やつを/とおすわけにはいかない!":
	defb 0e6h,0eah,092h,096h,0e5h,092h,021h,022h,03ah	;99b0
	defb 089h,020h,00dh,039h,09dh	;99b9   GOTO 3420
	defb 000h	;99be
l2890_fin:
; La musica
l2920:
	defw l2920_fin,2920		;99bf   2920
	defb 08dh,00dh,024h,0a3h,03ah	;99c3   GOSUB4110:
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h	;99c8   PUTSPRITE0,(0,208),0,0
	defb 000h	;99d6
l2920_fin:

; ===== 11. EL AEROPUERTO: SIETE FICHAS, OCHO INTENTOS =====
; La carretera
l2940:
	defw l2940_fin,2940		;99d7   2940
	defb 08dh,00dh,0fbh,0a4h,03ah	;99db   GOSUB4310:
	defb 057h,0efh,00ch,00eh,0beh,03ah	;99e0   W=&HBE0E:
	defb 08dh,00dh,0e4h,0a5h	;99e6   GOSUB4480
	defb 000h	;99ea
l2940_fin:
; "Por fin he llegado al aeropuerto"
l2980:
	defw l2980_fin,2980		;99eb   2980
	defb 041h,024h,0efh,022h,0f4h,08fh,0e4h,0ebh,09ah,093h,02fh,09ch,0deh,08eh,093h,0e6h,02fh,097h,0e0h,09fh,0deh,022h,03ah	;99ef   A$="やっとひこう/し゛ょうに/きたそ゛":
	defb 08dh,00dh,02ch,0b1h,03ah	;9a06   GOSUB7000:
	defb 08dh,00dh,056h,0a5h	;9a0b   GOSUB4380
	defb 000h	;9a0f
l2980_fin:
; Dibuja a la azafata
l3050:
	defw l3050_fin,3050		;9a10   3050
	defb 08dh,00dh,0fbh,0a4h,03ah	;9a14   GOSUB4310:
	defb 057h,0efh,00ch,067h,0b9h,03ah	;9a19   W=&HB967:
	defb 08dh,00dh,0e4h,0a5h	;9a1f   GOSUB4480
	defb 000h	;9a23
l3050_fin:
; "Una persona para Nueva York, ¿verdad? Entonces, esto..."
l3060:
	defw l3060_fin,3060		;9a24   3060
	defb 041h,024h,0efh,022h,04eh,065h,077h,02fh,020h,020h,059h,06fh,072h,06bh,02fh,0efh,0e3h,0deh,095h,0ebh,0e4h,02fh,0f8h,09bh	;9a28   A$="New/  York/まて゛おひと/りさまて゛す/ね、て゛はこ/れを...":
	defb 0efh,0e3h,0deh,09dh,02fh,0e8h,0a4h,0e3h,0deh,0eah,09ah,02fh,0fah,086h,02eh,02eh,02eh,022h,03ah	;9a40
	defb 08dh,00dh,02ch,0b1h,03ah	;9a53   GOSUB7000:
	defb 08dh,00dh,056h,0a5h	;9a58   GOSUB4380
	defb 000h	;9a5c
l3060_fin:
; El billete, de MASTER LAND a NEW YORK
l3140:
	defw l3140_fin,3140		;9a5d   3140
	defb 08dh,00dh,0fbh,0a4h,03ah	;9a61   GOSUB4310:
	defb 057h,0efh,00ch,07ch,0bfh,03ah	;9a66   W=&HBF7C:
	defb 08dh,00dh,0e4h,0a5h,03ah	;9a6c   GOSUB4480:
	defb 0c2h,028h,00fh,010h,02ch,00fh,010h,029h,02ch,018h,03ah	;9a71   PSET(16,16),7:
	defb 091h,023h,012h,02ch,022h,04dh,041h,053h,054h,045h,052h,020h,04ch,041h,04eh,044h,022h,03ah	;9a7c   PRINT#1,"MASTER LAND":
	defb 0c2h,028h,00fh,016h,02ch,00fh,040h,029h,02ch,018h,03ah	;9a8e   PSET(22,64),7:
	defb 091h,023h,012h,02ch,022h,04eh,045h,057h,020h,059h,04fh,052h,04bh,022h	;9a99   PRINT#1,"NEW YORK"
	defb 000h	;9aa7
l3140_fin:
; Los siete sitios
l3160:
	defw l3160_fin,3160		;9aa8   3160
	defb 082h,049h,0efh,011h,0d9h,017h,03ah	;9aac   FORI=0TO6:
	defb 0afh,028h,049h,0f3h,00fh,018h,0f1h,00fh,010h,0f1h,028h,049h,0eeh,014h,029h,0f3h,00fh,058h,02ch,00fh,068h,0f2h,028h,049h	;9ab3   LINE(I*24+16+(I>3)*88,104-(I>3)*40)-STEP(16,16),14,BF:
	defb 0eeh,014h,029h,0f3h,00fh,028h,029h,0f2h,0dch,028h,00fh,010h,02ch,00fh,010h,029h,02ch,00fh,00eh,02ch,042h,046h,03ah	;9acb
	defb 083h	;9ae2   NEXT
	defb 000h	;9ae3
l3160_fin:
; Los ocho cuadros de las pistas
l3170:
	defw l3170_fin,3170		;9ae4   3170
	defb 0bdh,012h,03ah	;9ae8   COLOR1:
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;9aeb   FORI=0TO7:
	defb 0afh,028h,00fh,07fh,02ch,049h,0f3h,00fh,018h,0f1h,017h,029h,0f2h,028h,00fh,0b7h,02ch,049h,0f3h,00fh,018h,0f1h,00fh,016h	;9af2   LINE(127,I*24+6)-(183,I*24+22),1,B:
	defb 029h,02ch,012h,02ch,042h,03ah	;9b0a
	defb 0c2h,028h,00fh,070h,02ch,049h,0f3h,00fh,018h,0f1h,00fh,00ch,029h,02ch,01ah,03ah	;9b10   PSET(112,I*24+12),9:
	defb 091h,023h,012h,02ch,049h,0f1h,012h,03ah	;9b20   PRINT#1,I+1:
	defb 083h	;9b28   NEXT
	defb 000h	;9b29
l3170_fin:
; "Ponga el dinero encima del billete"
l3180:
	defw l3180_fin,3180		;9b2a   3180
	defb 041h,024h,0efh,022h,0c1h,0b9h,0afh,0c4h,0e9h,02fh,020h,020h,020h,093h,094h,0e6h,02fh,095h,096h,0e8h,086h,02fh,095h,092h	;9b2e   A$="チケットの/   うえに/おかねを/おいてくた゛/さい":
	defb 0e3h,098h,0e0h,0deh,02fh,09bh,092h,022h,03ah	;9b46
	defb 08dh,00dh,02ch,0b1h	;9b4f   GOSUB7000
	defb 000h	;9b53
l3180_fin:
; Siete fichas, billetes de un dolar
l3210:
	defw l3210_fin,3210		;9b54   3210
	defb 051h,0efh,018h,03ah	;9b58   Q=7:
	defb 08dh,00dh,090h,0a4h,03ah	;9b5c   GOSUB4270:
	defb 050h,050h,0efh,012h,03ah	;9b61   PP=1:
	defb 08dh,00dh,010h,0a4h,03ah	;9b66   GOSUB4230:
	defb 04fh,04bh,0efh,011h,03ah	;9b6b   OK=0:
	defb 058h,0efh,00fh,0c0h,03ah	;9b70   X=192:
	defb 059h,0efh,00fh,088h,03ah	;9b75   Y=136:
	defb 097h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0efh,049h,0f3h,00fh,018h,0f2h,019h,0f1h,028h,049h,0eeh,015h,029h,0f3h	;9b7a   DEFFNMX(HH,I)=I*24-8+(I>4)*88:
	defb 00fh,058h,03ah	;9b92
	defb 097h,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,0efh,00fh,068h,0f2h,028h,049h,0eeh,015h,029h,0f3h,00fh,028h	;9b95   DEFFNMY(HH,I)=104-(I>4)*40
	defb 000h	;9bab
l3210_fin:
; Cada intento
l3220:
	defw l3220_fin,3220		;9bac   3220
	defb 082h,048h,048h,0efh,012h,0d9h,019h,03ah	;9bb0   FORHH=1TO8:
	defb 08dh,00dh,015h,09eh	;9bb8   GOSUB3480
	defb 000h	;9bbc
l3220_fin:
; Las pistas
l3230:
	defw l3230_fin,3230		;9bbd   3230
	defb 042h,024h,0efh,041h,024h,03ah	;9bc1   B$=A$:
	defb 08dh,00dh,085h,09fh,03ah	;9bc7   GOSUB3560:
	defb 0c2h,028h,00fh,080h,02ch,048h,048h,0f3h,00fh,018h,0f2h,012h,029h,02ch,012h,03ah	;9bcc   PSET(128,HH*24-1),1:
	defb 091h,023h,012h,02ch,0e3h,028h,048h,02ch,022h,048h,022h,029h,03bh,0e3h,028h,042h,02ch,022h,042h,022h,029h	;9bdc   PRINT#1,STRING$(H,"H");STRING$(B,"B")
	defb 000h	;9bf1
l3230_fin:
; Borra las fichas del billete y las deja apuntadas al lado, como puntos de color
l3240:
	defw l3240_fin,3240		;9bf2   3240
	defb 082h,049h,0efh,012h,0d9h,018h,03ah	;9bf6   FORI=1TO7:
	defb 0afh,028h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,02ch,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,029h,0f2h,0dch	;9bfd   LINE(FNMX(HH,I),FNMY(HH,I))-STEP(16,16),14,BF:
	defb 028h,00fh,010h,02ch,00fh,010h,029h,02ch,00fh,00eh,02ch,042h,046h,03ah	;9c15
	defb 0c2h,028h,00fh,078h,0f1h,049h,0f3h,019h,02ch,048h,048h,0f3h,00fh,018h,0f2h,00fh,00eh,029h,02ch,011h,03ah	;9c23   PSET(120+I*8,HH*24-14),0:
	defb 0bdh,043h,04ch,028h,0ffh,094h,028h,0ffh,083h,028h,042h,024h,02ch,049h,02ch,012h,029h,029h,029h,03ah	;9c38   COLORCL(VAL(MID$(B$,I,1))):
	defb 091h,023h,012h,02ch,022h,085h,022h,03ah	;9c4c   PRINT#1,"●":
	defb 083h,03ah	;9c54   NEXT:
	defb 0bdh,00fh,00fh	;9c56   COLOR15
	defb 000h	;9c59
l3240_fin:
; Las siete en su sitio
l3250:
	defw l3250_fin,3250		;9c5a   3250
	defb 08bh,048h,0efh,018h,0dah	;9c5e   IFH=7THEN
	defb 04fh,04bh,0efh,012h,03ah	;9c63   OK=1:
	defb 048h,048h,0efh,019h	;9c68   HH=8
	defb 000h	;9c6c
l3250_fin:
; Si no: "¡A quien no sabe hacer esto no le podemos vender el billete!"
l3260:
	defw l3260_fin,3260		;9c6d   3260
	defb 083h,03ah	;9c71   NEXT:
	defb 08bh,04fh,04bh,0f0h,0eeh,012h,0dah	;9c73   IFOK<>1THEN
	defb 041h,024h,0efh,022h,09ah,0fah,096h,0deh,0e3h,0deh,097h,0e5h,092h,0ebh,0e4h,0e6h,0eah,02fh,09ah,093h,098h,093h,099h,0fdh	;9c7a   A$="これか゛て゛きないひとには/こうくうけんは うるわけには/いきません!":
	defb 0eah,020h,093h,0f9h,0fch,099h,0e6h,0eah,02fh,092h,097h,0efh,09eh,0fdh,021h,022h,03ah	;9c92
	defb 089h,00dh,039h,09dh	;9ca3   GOTO3420
	defb 000h	;9ca7
l3260_fin:
; La musica
l3290:
	defw l3290_fin,3290		;9ca8   3290
	defb 08dh,00dh,024h,0a3h,03ah	;9cac   GOSUB4110:
	defb 08dh,00dh,0fbh,0a4h,03ah	;9cb1   GOSUB4310:
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h	;9cb6   PUTSPRITE0,(0,208),0,0
	defb 000h	;9cc4
l3290_fin:

; ===== EL FINAL =====
; Dibuja el avion
l3310:
	defw l3310_fin,3310		;9cc5   3310
	defb 057h,0efh,00ch,0bch,0bdh,03ah	;9cc9   W=&HBDBC:
	defb 08dh,00dh,0e4h,0a5h,03ah	;9ccf   GOSUB4480:
	defb 08dh,00dh,056h,0a5h	;9cd4   GOSUB4380
	defb 000h	;9cd8
l3310_fin:
; "¡Enhorabuena! Has cumplido tu mision. Enseguida te espera otro trabajo. Sigue asi..."
l3360:
	defw l3360_fin,3360		;9cd9   3360
	defb 041h,024h,0efh,022h,043h,04fh,04eh,047h,052h,041h,054h,055h,04ch,041h,054h,049h,04fh,04eh,053h,021h,02fh,0f0h,09ah,0deh	;9cdd   A$="CONGRATULATIONS!/みこ゛と しめいを はたしたな。/すく゛ つき゛のしこ゛とか゛/ひかえている。/こんこ゛も このちょうして゛/か゛んは゛ってくれたまえ..."
	defb 0e4h,020h,09ch,0f2h,092h,086h,020h,0eah,0e0h,09ch,0e0h,0e5h,0a1h,02fh,09dh,098h,0deh,020h,0e2h,097h,0deh,0e9h,09ch,09ah	;9cf5
	defb 0deh,0e4h,096h,0deh,02fh,0ebh,096h,094h,0e3h,092h,0f9h,0a1h,02fh,09ah,0fdh,09ah,0deh,0f3h,020h,09ah,0e9h,0e1h,08eh,093h	;9d0d
	defb 09ch,0e3h,0deh,02fh,096h,0deh,0fdh,0eah,0deh,08fh,0e3h,098h,0fah,0e0h,0efh,094h,02eh,02eh,02eh,022h	;9d25
	defb 000h	;9d39
l3360_fin:
; Escribe el texto letra a letra: la barra cambia de renglon
l3420:
	defw l3420_fin,3420		;9d3a   3420
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h,03ah	;9d3e   PUTSPRITE0,(0,208),0,0:
	defb 08dh,00dh,0fbh,0a4h,03ah	;9d4d   GOSUB4310:
	defb 058h,0efh,00fh,010h,03ah	;9d52   X=16:
	defb 059h,0efh,00fh,028h,03ah	;9d57   Y=40:
	defb 082h,049h,0efh,012h,0d9h,0ffh,092h,028h,041h,024h,029h,03ah	;9d5c   FORI=1TOLEN(A$):
	defb 042h,024h,0efh,0ffh,083h,028h,041h,024h,02ch,049h,02ch,012h,029h,03ah	;9d68   B$=MID$(A$,I,1):
	defb 08bh,042h,024h,0efh,022h,02fh,022h,0dah	;9d76   IFB$="/"THEN
	defb 059h,0efh,059h,0f1h,00fh,010h,03ah	;9d7e   Y=Y+16:
	defb 058h,0efh,00fh,010h,03ah	;9d85   X=16:
	defb 03ah,0a1h,020h,0c2h,028h,058h,02ch,059h,029h,02ch,00fh,00eh,03ah	;9d8a   ELSE PSET(X,Y),14:
	defb 091h,023h,012h,02ch,042h,024h,03ah	;9d97   PRINT#1,B$:
	defb 058h,0efh,058h,0f1h,01ah,03ah	;9d9e   X=X+9:
	defb 000h	;9da4
l3420_fin:
; Espera a que se apriete
l3430:
	defw l3430_fin,3430		;9da5   3430
	defb 083h,03ah	;9da9   NEXT:
	defb 08dh,00dh,056h,0a5h,03ah	;9dab   GOSUB4380:
	defb 08dh,00dh,0fbh,0a4h	;9db0   GOSUB4310
	defb 000h	;9db4
l3430_fin:
; GAME OVER, tambien si se ha ganado
l3440:
	defw l3440_fin,3440		;9db5   3440
	defb 0c2h,028h,00fh,028h,02ch,00fh,050h,029h,02ch,011h,03ah	;9db9   PSET(40,80),0:
	defb 091h,023h,012h,02ch,022h,02dh,02dh,020h,047h,041h,04dh,045h,020h,04fh,056h,045h,052h,020h,02dh,02dh,022h	;9dc4   PRINT#1,"-- GAME OVER --"
	defb 000h	;9dd9
l3440_fin:
; GAME OVER, tambien si se ha ganado
l3450:
	defw l3450_fin,3450		;9dda   3450
	defb 0c2h,028h,00fh,014h,02ch,00fh,064h,029h,02ch,011h,03ah	;9dde   PSET(20,100),0:
	defb 091h,023h,012h,02ch,022h,048h,049h,054h,020h,042h,055h,054h,054h,04fh,04eh,020h,054h,04fh,020h,053h,054h,041h,052h,054h	;9de9   PRINT#1,"HIT BUTTON TO START"
	defb 022h	;9e01
	defb 000h	;9e02
l3450_fin:
; Un disparo, y vuelve a empezar desde la portada
l3460:
	defw l3460_fin,3460		;9e03   3460
	defb 08bh,0ffh,0a3h,028h,053h,054h,029h,0dah	;9e07   IFSTRIG(ST)THEN
	defb 08ah	;9e0f   RUN
	defb 03ah,0a1h,00dh,002h,09eh	;9e10   ELSE3460
	defb 000h	;9e15
l3460_fin:

; ===== PONER LAS FICHAS DE UN INTENTO =====

pone_fichas:
; El intento, vacio, y las casillas
l3480:
	defw l3480_fin,3480		;9e16   3480
	defb 041h,024h,0efh,0e3h,028h,051h,02ch,022h,020h,022h,029h,03ah	;9e1a   A$=STRING$(Q," "):
	defb 082h,049h,0efh,012h,0d9h,051h,03ah	;9e26   FORI=1TOQ:
	defb 0afh,028h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0f1h,012h,02ch,0deh,04dh,059h,028h,048h,048h,02ch,049h,029h,0f1h	;9e2d   LINE(FNMX(HH,I)+1,FNMY(HH,I)+1)-(FNMX(HH,I)+15,FNMY(HH,I)+15),1,B:
	defb 012h,029h,0f2h,028h,0deh,04dh,058h,028h,048h,048h,02ch,049h,029h,0f1h,00fh,00fh,02ch,0deh,04dh,059h,028h,048h,048h,02ch	;9e45
	defb 049h,029h,0f1h,00fh,00fh,029h,02ch,012h,02ch,042h,03ah	;9e5d
	defb 083h	;9e68   NEXT
	defb 000h	;9e69
l3480_fin:
; Si ya no queda ninguna vacia, pregunta "¿Esta bien esta combinacion?" y saca el Ok
l3510:
	defw l3510_fin,3510		;9e6a   3510
	defb 08bh,0e5h,028h,041h,024h,02ch,022h,020h,022h,029h,0efh,011h,020h,0dah	;9e6e   IFINSTR(A$," ")=0 THEN
	defb 020h,0afh,028h,00fh,0c3h,02ch,00fh,018h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,06eh,029h,02ch,00fh,00eh,02ch,042h,046h,03ah	;9e7c    LINE(195,24)-(247,110),14,BF:
	defb 041h,031h,024h,0efh,041h,024h,03ah	;9e94   A1$=A$:
	defb 041h,024h,0efh,022h,02fh,09ah,0e9h,098h,0f0h,091h,0fch,02fh,09eh,0e3h,0deh,0f6h,0fbh,09ch,02fh,092h,0e3h,0deh,09dh,096h	;9e9b   A$="/このくみあわ/せて゛よろし/いて゛すか?":
	defb 03fh,022h,03ah	;9eb3
	defb 08dh,00dh,02ch,0b1h,03ah	;9eb6   GOSUB7000:
	defb 0afh,028h,00fh,0c8h,02ch,00fh,05ah,029h,0f2h,028h,00fh,0f3h,02ch,00fh,06ch,029h,02ch,01ah,02ch,042h,046h,03ah	;9ebb   LINE(200,90)-(243,108),9,BF:
	defb 0c2h,028h,00fh,0cdh,02ch,00fh,061h,029h,02ch,01ah,03ah	;9ed1   PSET(205,97),9:
	defb 091h,023h,012h,02ch,022h,04fh,06bh,022h,03ah	;9edc   PRINT#1,"Ok":
	defb 058h,0efh,00fh,0e0h,03ah	;9ee5   X=224:
	defb 059h,0efh,00fh,05bh,03ah	;9eea   Y=91:
	defb 041h,024h,0efh,041h,031h,024h	;9eef   A$=A1$
	defb 000h	;9ef5
l3510_fin:
; Coge una ficha, o aprieta Ok; la lleva a su casilla y la dibuja alli
l3515:
	defw l3515_fin,3515		;9ef6   3515
	defb 08dh,00dh,07dh,0a0h,03ah	;9efa   GOSUB3620:
	defb 08bh,04dh,049h,0efh,0f2h,012h,0dah	;9eff   IFMI=-1THEN
	defb 00dh,067h,09fh	;9f06   3530
	defb 03ah,0a1h,08dh,00dh,0c3h,0a1h,03ah	;9f09   ELSEGOSUB3820:
	defb 08bh,04dh,049h,0efh,011h,0dah	;9f10   IFMI=0THEN
	defb 00dh,069h,09eh	;9f16   3510
	defb 03ah,0a1h,043h,0efh,043h,04ch,028h,050h,029h,03ah	;9f19   ELSEC=CL(P):
	defb 0afh,028h,046h,02ch,047h,029h,0f2h,0dch,028h,00fh,00fh,02ch,00fh,00fh,029h,02ch,012h,02ch,042h,046h,03ah	;9f23   LINE(F,G)-STEP(15,15),1,BF:
	defb 0beh,022h,043h,03dh,043h,03bh,042h,04dh,03dh,046h,03bh,02ch,03dh,047h,03bh,058h,044h,024h,028h,050h,050h,029h,03bh,022h	;9f38   DRAW"C=C;BM=F;,=G;XD$(PP);"
	defb 000h	;9f50
l3515_fin:
; La apunta en el intento
l3520:
	defw l3520_fin,3520		;9f51   3520
	defb 0ffh,083h,028h,041h,024h,02ch,04dh,049h,029h,0efh,050h,024h,03ah	;9f55   MID$(A$,MI)=P$:
	defb 089h,020h,00dh,069h,09eh	;9f62   GOTO 3510
	defb 000h	;9f67
l3520_fin:
; Ok vale solo si no falta ninguna
l3530:
	defw l3530_fin,3530		;9f68   3530
	defb 08bh,0e5h,028h,041h,024h,02ch,022h,020h,022h,029h,0efh,011h,0dah	;9f6c   IFINSTR(A$," ")=0THEN
	defb 020h,08eh	;9f79    RETURN
	defb 000h	;9f7b
l3530_fin:
; A por otra
l3540:
	defw l3540_fin,3540		;9f7c   3540
	defb 089h,020h,00dh,069h,09eh	;9f80   GOTO 3510
	defb 000h	;9f85
l3540_fin:

pistas:
; Limpia el cuadro del texto y prepara la cuenta
l3560:
	defw l3560_fin,3560		;9f86   3560
	defb 0afh,028h,00fh,0c3h,02ch,00fh,018h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,06eh,029h,02ch,00fh,00eh,02ch,042h,046h,03ah	;9f8a   LINE(195,24)-(247,110),14,BF:
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0d0h,029h,02ch,011h,02ch,011h,03ah	;9fa1   PUTSPRITE0,(0,208),0,0:
	defb 058h,0efh,00fh,0c0h,03ah	;9fb0   X=192:
	defb 059h,0efh,00fh,088h,03ah	;9fb5   Y=136:
	defb 048h,0efh,011h,03ah	;9fba   H=0:
	defb 042h,0efh,011h,03ah	;9fbe   B=0:
	defb 051h,051h,024h,0efh,051h,024h,03ah	;9fc2   QQ$=Q$:
	defb 082h,049h,0efh,012h,0d9h,0ffh,092h,028h,051h,024h,029h	;9fc9   FORI=1TOLEN(Q$)
	defb 000h	;9fd4
l3560_fin:
; Las que estan en su sitio: una H cada una, y se tachan
l3561:
	defw l3561_fin,3561		;9fd5   3561
	defb 08bh,0ffh,083h,028h,051h,024h,02ch,049h,02ch,012h,029h,0efh,0ffh,083h,028h,041h,024h,02ch,049h,02ch,012h,029h,0dah	;9fd9   IFMID$(Q$,I,1)=MID$(A$,I,1)THEN
	defb 048h,0efh,048h,0f1h,012h,03ah	;9ff0   H=H+1:
	defb 0ffh,083h,028h,051h,024h,02ch,049h,02ch,012h,029h,0efh,022h,041h,022h,03ah	;9ff6   MID$(Q$,I,1)="A":
	defb 0ffh,083h,028h,041h,024h,02ch,049h,02ch,012h,029h,0efh,022h,042h,022h	;a005   MID$(A$,I,1)="B"
	defb 000h	;a013
l3561_fin:
; Las que estan en su sitio: una H cada una, y se tachan
l3562:
	defw l3562_fin,3562		;a014   3562
	defb 083h	;a018   NEXT
	defb 000h	;a019
l3562_fin:
; Las demas
l3563:
	defw l3563_fin,3563		;a01a   3563
	defb 082h,049h,0efh,012h,0d9h,0ffh,092h,028h,051h,024h,029h	;a01e   FORI=1TOLEN(Q$)
	defb 000h	;a029
l3563_fin:
; ¿Esta en otro sitio?
l3570:
	defw l3570_fin,3570		;a02a   3570
	defb 041h,0efh,0e5h,028h,051h,024h,02ch,0ffh,083h,028h,041h,024h,02ch,049h,02ch,012h,029h,029h	;a02e   A=INSTR(Q$,MID$(A$,I,1))
	defb 000h	;a040
l3570_fin:
; Una B, y tambien se tachan
l3580:
	defw l3580_fin,3580		;a041   3580
	defb 08bh,041h,0f0h,0eeh,011h,0dah	;a045   IFA<>0THEN
	defb 042h,0efh,042h,0f1h,012h,03ah	;a04b   B=B+1:
	defb 0ffh,083h,028h,041h,024h,02ch,049h,02ch,012h,029h,0efh,022h,043h,022h,03ah	;a051   MID$(A$,I,1)="C":
	defb 0ffh,083h,028h,051h,024h,02ch,041h,02ch,012h,029h,0efh,022h,044h,022h	;a060   MID$(Q$,A,1)="D"
	defb 000h	;a06e
l3580_fin:
; Deja la respuesta como estaba
l3600:
	defw l3600_fin,3600		;a06f   3600
	defb 083h,03ah	;a073   NEXT:
	defb 051h,024h,0efh,051h,051h,024h,03ah	;a075   Q$=QQ$:
	defb 08eh	;a07c   RETURN
	defb 000h	;a07d
l3600_fin:

coge_ficha:
; Ninguna todavia
l3620:
	defw l3620_fin,3620		;a07e   3620
	defb 050h,0efh,011h,03ah	;a082   P=0:
	defb 04dh,049h,0efh,012h	;a086   MI=1
	defb 000h	;a08a
l3620_fin:
; La mano abierta, y la mueve hasta que se aprieta
l3630:
	defw l3630_fin,3630		;a08b   3630
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,012h,02ch,018h,03ah	;a08f   PUTSPRITE0,(X,Y),1,7:
	defb 0b3h,0c7h,012h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh,02ch,019h,03ah	;a09d   PUTSPRITE1,(X,Y),15,8:
	defb 048h,041h,0efh,012h,03ah	;a0ac   HA=1:
	defb 08dh,020h,00dh,04eh,0afh	;a0b1   GOSUB 6630
	defb 000h	;a0b6
l3630_fin:
; La mano se cierra, en dos dibujos
l3750:
	defw l3750_fin,3750		;a0b7   3750
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,012h,02ch,01ah,03ah	;a0bb   PUTSPRITE0,(X,Y),1,9:
	defb 0b3h,0c7h,012h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh,02ch,00fh,00ah,03ah	;a0c9   PUTSPRITE1,(X,Y),15,10:
	defb 082h,049h,0efh,011h,0d9h,00fh,014h,03ah	;a0d9   FORI=0TO20:
	defb 083h	;a0e1   NEXT
	defb 000h	;a0e2
l3750_fin:
; La mano se cierra, en dos dibujos
l3760:
	defw l3760_fin,3760		;a0e3   3760
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,012h,02ch,00fh,00bh,03ah	;a0e7   PUTSPRITE0,(X,Y),1,11:
	defb 0b3h,0c7h,012h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh,02ch,00fh,00ch	;a0f6   PUTSPRITE1,(X,Y),15,12
	defb 000h	;a105
l3760_fin:
; Encima de Ok
l3765:
	defw l3765_fin,3765		;a106   3765
	defb 08bh,058h,0eeh,00fh,0beh,0f6h,058h,0f0h,00fh,0fah,0f6h,059h,0eeh,00fh,050h,0f6h,059h,0f0h,00fh,06bh,0dah	;a10a   IFX>190ANDX<250ANDY>80ANDY<107THEN
	defb 04dh,049h,0efh,0f2h,012h,03ah	;a11f   MI=-1:
	defb 08eh	;a125   RETURN
	defb 000h	;a126
l3765_fin:
; Demasiado arriba
l3767:
	defw l3767_fin,3767		;a127   3767
	defb 08bh,059h,0f0h,00fh,07ch,0dah	;a12b   IFY<124THEN
	defb 00dh,08ah,0a0h	;a131   3630
	defb 000h	;a134
l3767_fin:
; Que fila y que columna de fichas
l3770:
	defw l3770_fin,3770		;a135   3770
	defb 048h,059h,0efh,028h,059h,0f1h,015h,029h,0fch,00fh,010h,0f2h,019h,03ah	;a139   HY=(Y+4)\16-8:
	defb 08bh,058h,0f0h,00fh,0f8h,0f6h,058h,0eeh,00fh,0e0h,0dah	;a147   IFX<248ANDX>224THEN
	defb 048h,058h,0efh,012h	;a152   HX=1
	defb 03ah,0a1h,08bh,058h,0f0h,00fh,0d8h,0f6h,058h,0eeh,00fh,0c0h,0dah	;a156   ELSEIFX<216ANDX>192THEN
	defb 048h,058h,0efh,011h	;a163   HX=0
	defb 03ah,0a1h,00dh,08ah,0a0h	;a167   ELSE3630
	defb 000h	;a16c
l3770_fin:
; La ficha, de 1 a 8, y tres notas
l3780:
	defw l3780_fin,3780		;a16d   3780
	defb 050h,0efh,048h,059h,0f1h,048h,058h,0f3h,015h,0f1h,012h,03ah	;a171   P=HY+HX*4+1:
	defb 08bh,050h,0eeh,019h,0f7h,050h,0f0h,012h,0dah	;a17d   IFP>8ORP<1THEN
	defb 00dh,08ah,0a0h	;a186   3630
	defb 03ah,0a1h,050h,024h,0efh,0ffh,096h,028h,00ch,030h,000h,0f1h,050h,029h,03ah	;a189   ELSEP$=CHR$(&H30+P):
	defb 0c4h,018h,02ch,00fh,038h,03ah	;a198   SOUND7,56:
	defb 0c1h,022h,076h,031h,035h,074h,031h,032h,030h,06ch,036h,034h,06fh,037h,063h,065h,067h,022h,03ah	;a19e   PLAY"v15t120l64o7ceg":
	defb 082h,049h,0efh,011h,0d9h,00fh,028h,03ah	;a1b1   FORI=0TO40:
	defb 08eh	;a1b9   RETURN
	defb 000h	;a1ba
l3780_fin:
; No se llega
l3800:
	defw l3800_fin,3800		;a1bb   3800
	defb 089h,00dh,08ah,0a0h	;a1bf   GOTO3630
	defb 000h	;a1c3
l3800_fin:

lleva_ficha:
; La mano lleva la ficha
l3820:
	defw l3820_fin,3820		;a1c4   3820
	defb 048h,041h,0efh,013h,03ah	;a1c8   HA=2:
	defb 08dh,020h,00dh,04eh,0afh	;a1cd   GOSUB 6630
	defb 000h	;a1d2
l3820_fin:
; Desde la primera casilla
l3940:
	defw l3940_fin,3940		;a1d3   3940
	defb 04dh,049h,0efh,012h	;a1d7   MI=1
	defb 000h	;a1db
l3940_fin:
; Esta sobre esta: la suelta, tres notas y la mano vuelve a su sitio
l3950:
	defw l3950_fin,3950		;a1dc   3950
	defb 08bh,058h,0eeh,0deh,04dh,058h,028h,048h,048h,02ch,04dh,049h,029h,0f2h,015h,020h,0f6h,020h,058h,0f0h,0deh,04dh,058h,028h	;a1e0   IFX>FNMX(HH,MI)-4 AND X<FNMX(HH,MI)+4 AND Y>FNMY(HH,MI)-4 AND Y<FNMY(HH,MI)+4 THEN
	defb 048h,048h,02ch,04dh,049h,029h,0f1h,015h,020h,0f6h,020h,059h,0eeh,0deh,04dh,059h,028h,048h,048h,02ch,04dh,049h,029h,0f2h	;a1f8
	defb 015h,020h,0f6h,020h,059h,0f0h,0deh,04dh,059h,028h,048h,048h,02ch,04dh,049h,029h,0f1h,015h,020h,0dah	;a210
	defb 046h,0efh,0deh,04dh,058h,028h,048h,048h,02ch,04dh,049h,029h,03ah	;a224   F=FNMX(HH,MI):
	defb 047h,0efh,0deh,04dh,059h,028h,048h,048h,02ch,04dh,049h,029h,03ah	;a231   G=FNMY(HH,MI):
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,012h,02ch,018h,03ah	;a23e   PUTSPRITE0,(X,Y),1,7:
	defb 0b3h,0c7h,012h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh,02ch,019h,03ah	;a24c   PUTSPRITE1,(X,Y),15,8:
	defb 0b3h,0c7h,013h,02ch,028h,011h,02ch,00fh,0d1h,029h,02ch,011h,02ch,011h,03ah	;a25b   PUTSPRITE2,(0,209),0,0:
	defb 0b3h,0c7h,014h,02ch,028h,011h,02ch,00fh,0d1h,029h,02ch,011h,02ch,011h,03ah	;a26a   PUTSPRITE3,(0,209),0,0:
	defb 0c1h,022h,067h,065h,063h,022h,03ah	;a279   PLAY"gec":
	defb 058h,0efh,00fh,0c0h,03ah	;a280   X=192:
	defb 059h,0efh,00fh,088h,03ah	;a285   Y=136:
	defb 08eh	;a28a   RETURN
	defb 000h	;a28b
l3950_fin:
; La siguiente
l3960:
	defw l3960_fin,3960		;a28c   3960
	defb 04dh,049h,0efh,04dh,049h,0f1h,012h,03ah	;a290   MI=MI+1:
	defb 08bh,04dh,049h,0f0h,0efh,051h,0dah	;a298   IFMI<=QTHEN
	defb 00dh,0dbh,0a1h	;a29f   3950
	defb 000h	;a2a2
l3960_fin:
; Sobre ninguna: la ficha se pierde
l3970:
	defw l3970_fin,3970		;a2a3   3970
	defb 0b3h,0c7h,013h,02ch,028h,011h,02ch,00fh,0d1h,029h,02ch,011h,02ch,011h,03ah	;a2a7   PUTSPRITE2,(0,209),0,0:
	defb 0b3h,0c7h,014h,02ch,028h,011h,02ch,00fh,0d1h,029h,02ch,011h,02ch,011h,03ah	;a2b6   PUTSPRITE3,(0,209),0,0:
	defb 043h,028h,050h,029h,0efh,011h,03ah	;a2c5   C(P)=0:
	defb 050h,024h,0efh,022h,022h,03ah	;a2cc   P$="":
	defb 04dh,049h,0efh,011h,03ah	;a2d2   MI=0:
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,012h,02ch,00fh,00bh,03ah	;a2d7   PUTSPRITE0,(X,Y),1,11:
	defb 0b3h,0c7h,012h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh,02ch,00fh,00ch,03ah	;a2e6   PUTSPRITE1,(X,Y),15,12:
	defb 08eh	;a2f6   RETURN
	defb 000h	;a2f7
l3970_fin:

senala:
; La mano abierta, hasta que se aprieta
l3990:
	defw l3990_fin,3990		;a2f8   3990
	defb 048h,041h,0efh,012h,03ah	;a2fc   HA=1:
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,012h,02ch,018h,03ah	;a301   PUTSPRITE0,(X,Y),1,7:
	defb 0b3h,0c7h,012h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh,02ch,019h,03ah	;a30f   PUTSPRITE1,(X,Y),15,8:
	defb 08dh,00dh,04eh,0afh,03ah	;a31e   GOSUB6630:
	defb 08eh	;a323   RETURN
	defb 000h	;a324
l3990_fin:

musica_bien:
; La musica de prueba superada, a tres voces
l4110:
	defw l4110_fin,4110		;a325   4110
	defb 041h,024h,0efh,022h,06fh,033h,053h,031h,04dh,034h,035h,030h,030h,054h,031h,036h,030h,04ch,038h,022h,03ah	;a329   A$="o3S1M4500T160L8":
	defb 0c1h,020h,041h,024h,02ch,041h,024h,02ch,041h,024h	;a33e   PLAY A$,A$,A$
	defb 000h	;a348
l4110_fin:
; La musica de prueba superada, a tres voces
l4115:
	defw l4115_fin,4115		;a349   4115
	defb 0c1h,022h,043h,033h,043h,043h,033h,043h,043h,033h,043h,043h,033h,043h,044h,033h,044h,045h,031h,022h,02ch,022h,052h,033h	;a34d   PLAY"C3CC3CC3CC3CD3DE1","R3R8E3EE3EF3FG3GG1","O4R3R8R3R8G3GA3AB3BO5C1"
	defb 052h,038h,045h,033h,045h,045h,033h,045h,046h,033h,046h,047h,033h,047h,047h,031h,022h,02ch,022h,04fh,034h,052h,033h,052h	;a365
	defb 038h,052h,033h,052h,038h,047h,033h,047h,041h,033h,041h,042h,033h,042h,04fh,035h,043h,031h,022h	;a37d
	defb 000h	;a390
l4115_fin:
; Vuelve
l4120:
	defw l4120_fin,4120		;a391   4120
	defb 08eh	;a395   RETURN
	defb 000h	;a396
l4120_fin:

; ===== EL MARCO =====

marco:
; El cuadro grande
l4140:
	defw l4140_fin,4140		;a397   4140
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0c0h,029h,02ch,00fh,00fh,02ch,042h	;a39b   LINE(0,0)-(184,192),15,B
	defb 000h	;a3ae
l4140_fin:
; Las letras GANG MASTER de la esquina
l4150:
	defw l4150_fin,4150		;a3af   4150
	defb 057h,0efh,00ch,059h,0bah,03ah	;a3b3   W=&HBA59:
	defb 08dh,00dh,0e4h,0a5h	;a3b9   GOSUB4480
	defb 000h	;a3bd
l4150_fin:

cuadro_de_texto:
; El borde azul
l4170:
	defw l4170_fin,4170		;a3be   4170
	defb 0afh,028h,00fh,0c2h,02ch,00fh,017h,029h,0f2h,028h,00fh,0f8h,02ch,00fh,06fh,029h,02ch,015h,02ch,042h	;a3c2   LINE(194,23)-(248,111),4,B
	defb 000h	;a3d6
l4170_fin:
; Las dos columnas de las fichas
l4180:
	defw l4180_fin,4180		;a3d7   4180
	defb 049h,0efh,012h,03ah	;a3db   I=1:
	defb 0afh,028h,00fh,0c8h,02ch,00fh,080h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,0c0h,029h,02ch,012h,02ch,042h,046h,03ah	;a3df   LINE(200,128)-(215,192),1,BF:
	defb 0afh,028h,00fh,0e8h,02ch,00fh,080h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,0c0h,029h,02ch,012h,02ch,042h,046h	;a3f5   LINE(232,128)-(247,192),1,BF
	defb 000h	;a40a
l4180_fin:
; Vuelve
l4210:
	defw l4210_fin,4210		;a40b   4210
	defb 08eh	;a40f   RETURN
	defb 000h	;a410
l4210_fin:

dibuja_fichas:
; Las ocho fichas, dos por fila
l4230:
	defw l4230_fin,4230		;a411   4230
	defb 082h,043h,0efh,012h,0d9h,015h,03ah	;a415   FORC=1TO4:
	defb 043h,04ch,0efh,043h,04ch,028h,043h,029h,03ah	;a41c   CL=CL(C):
	defb 044h,04ch,0efh,043h,04ch,028h,043h,0f1h,015h,029h,03ah	;a425   DL=CL(C+4):
	defb 058h,0efh,00fh,0c8h,03ah	;a430   X=200:
	defb 05ah,0efh,00fh,0e8h,03ah	;a435   Z=232:
	defb 059h,0efh,043h,0f3h,00fh,010h,0f1h,00fh,070h,03ah	;a43a   Y=C*16+112:
	defb 000h	;a444
l4230_fin:
; Las dibuja con las ordenes de D$
l4240:
	defw l4240_fin,4240		;a445   4240
	defb 044h,024h,0efh,044h,024h,028h,050h,050h,029h,03ah	;a449   D$=D$(PP):
	defb 0beh,022h,043h,03dh,043h,04ch,03bh,042h,04dh,03dh,058h,03bh,02ch,03dh,059h,03bh,058h,044h,024h,03bh,022h,03ah	;a453   DRAW"C=CL;BM=X;,=Y;XD$;":
	defb 0beh,022h,043h,03dh,044h,04ch,03bh,042h,04dh,03dh,05ah,03bh,02ch,03dh,059h,03bh,058h,044h,024h,028h,050h,050h,029h,03bh	;a469   DRAW"C=DL;BM=Z;,=Y;XD$(PP);":
	defb 022h,03ah	;a481
	defb 049h,0efh,049h,0f1h,013h,03ah	;a483   I=I+2:
	defb 083h	;a489   NEXT
	defb 000h	;a48a
l4240_fin:
; Vuelve
l4250:
	defw l4250_fin,4250		;a48b   4250
	defb 08eh	;a48f   RETURN
	defb 000h	;a490
l4250_fin:

respuesta:
; Q fichas al azar
l4270:
	defw l4270_fin,4270		;a491   4270
	defb 051h,024h,0efh,022h,022h,03ah	;a495   Q$="":
	defb 082h,049h,0efh,012h,0d9h,051h	;a49b   FORI=1TOQ
	defb 000h	;a4a1
l4270_fin:
; Ninguna repetida
l4280:
	defw l4280_fin,4280		;a4a2   4280
	defb 052h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,019h,029h,0f1h,012h,03ah	;a4a6   R=INT(RND(1)*8)+1:
	defb 08bh,043h,028h,052h,029h,0f0h,0eeh,012h,0dah	;a4b6   IFC(R)<>1THEN
	defb 051h,024h,0efh,051h,024h,0f1h,0ffh,083h,028h,022h,031h,032h,033h,034h,035h,036h,037h,038h,022h,02ch,052h,02ch,012h,029h	;a4bf   Q$=Q$+MID$("12345678",R,1):
	defb 03ah	;a4d7
	defb 043h,028h,052h,029h,0efh,012h	;a4d8   C(R)=1
	defb 03ah,0a1h,00dh,0a1h,0a4h	;a4de   ELSE4280
	defb 000h	;a4e3
l4280_fin:
; Olvida cuales han salido
l4290:
	defw l4290_fin,4290		;a4e4   4290
	defb 083h,03ah	;a4e8   NEXT:
	defb 082h,049h,0efh,012h,0d9h,019h,03ah	;a4ea   FORI=1TO8:
	defb 043h,028h,049h,029h,0efh,011h,03ah	;a4f1   C(I)=0:
	defb 083h,03ah	;a4f8   NEXT:
	defb 08eh	;a4fa   RETURN
	defb 000h	;a4fb
l4290_fin:

limpia:
; El cuadro grande, en gris
l4310:
	defw l4310_fin,4310		;a4fc   4310
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0b8h,02ch,00fh,0c0h,029h,02ch,00fh,00fh,02ch,042h	;a500   LINE(0,0)-(184,192),15,B
	defb 000h	;a513
l4310_fin:
; El cuadro grande, en gris
l4320:
	defw l4320_fin,4320		;a514   4320
	defb 0afh,028h,012h,02ch,012h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,0beh,029h,02ch,00fh,00eh,02ch,042h,046h	;a518   LINE(1,1)-(183,190),14,BF
	defb 000h	;a52c
l4320_fin:

limpia_texto:
; El cuadro del texto
l4330:
	defw l4330_fin,4330		;a52d   4330
	defb 0afh,028h,00fh,0c3h,02ch,00fh,018h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,06eh,029h,02ch,00fh,00eh,02ch,042h,046h	;a531   LINE(195,24)-(247,110),14,BF
	defb 000h	;a547
l4330_fin:
; Su borde
l4350:
	defw l4350_fin,4350		;a548   4350
	defb 08dh,00dh,0bdh,0a3h	;a54c   GOSUB4170
	defb 000h	;a550
l4350_fin:
; Vuelve
l4360:
	defw l4360_fin,4360		;a551   4360
	defb 08eh	;a555   RETURN
	defb 000h	;a556
l4360_fin:

espera_disparo:
; HIT KEY o HIT BUTTON. Compara con la letra O, y no con un cero, pero esa variable vale cero y sale bien
l4380:
	defw l4380_fin,4380		;a557   4380
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,05eh,029h,02ch,018h,03ah	;a55b   PSET(200,94),7:
	defb 0bdh,00fh,00fh,03ah	;a566   COLOR15:
	defb 091h,023h,012h,02ch,022h,048h,049h,054h,022h,03ah	;a56a   PRINT#1,"HIT":
	defb 08bh,053h,054h,0efh,04fh,0dah	;a574   IFST=OTHEN
	defb 0c2h,028h,00fh,0deh,02ch,00fh,066h,029h,02ch,018h,03ah	;a57a   PSET(222,102),7:
	defb 091h,023h,012h,02ch,022h,04bh,045h,059h,022h	;a585   PRINT#1,"KEY"
	defb 03ah,0a1h,0c2h,028h,00fh,0c8h,02ch,00fh,066h,029h,02ch,018h,03ah	;a58e   ELSEPSET(200,102),7:
	defb 091h,023h,012h,02ch,022h,042h,055h,054h,054h,04fh,04eh,022h	;a59b   PRINT#1,"BUTTON"
	defb 000h	;a5a7
l4380_fin:
; Hasta que se apriete
l4400:
	defw l4400_fin,4400		;a5a8   4400
	defb 08bh,0ffh,0a3h,028h,053h,054h,029h,0dah	;a5ac   IFSTRIG(ST)THEN
	defb 08eh	;a5b4   RETURN
	defb 03ah,0a1h,00dh,0a7h,0a5h	;a5b5   ELSE4400
	defb 000h	;a5ba
l4400_fin:

empieza_teclado:
; Con el espacio: se juega con los cursores
l4430:
	defw l4430_fin,4430		;a5bb   4430
	defb 053h,054h,0efh,011h,03ah	;a5bf   ST=0:
	defb 08eh,00dh,0f3h,080h	;a5c4   RETURN70
	defb 000h	;a5c8
l4430_fin:

empieza_joystick_1:
; Con el boton 1
l4440:
	defw l4440_fin,4440		;a5c9   4440
	defb 053h,054h,0efh,012h,03ah	;a5cd   ST=1:
	defb 08eh,00dh,0f3h,080h	;a5d2   RETURN70
	defb 000h	;a5d6
l4440_fin:

empieza_joystick_2:
; Con el boton 2
l4450:
	defw l4450_fin,4450		;a5d7   4450
	defb 053h,054h,0efh,013h,03ah	;a5db   ST=2:
	defb 08eh,00dh,0f3h,080h	;a5e0   RETURN70
	defb 000h	;a5e4
l4450_fin:

; ===== LOS DIBUJOS =====

dibuja_guion:
; Los dibujos son guiones de bytes desde W. De 200 a 206, una orden; 255, el final; menos de 200, otra raya desde el ultimo punto
l4480:
	defw l4480_fin,4480		;a5e5   4480
	defb 041h,0efh,0ffh,097h,028h,057h,029h,03ah	;a5e9   A=PEEK(W):
	defb 057h,0efh,057h,0f1h,012h,03ah	;a5f1   W=W+1:
	defb 08bh,041h,0eeh,00fh,0feh,0dah	;a5f7   IFA>254THEN
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h,03ah	;a5fd   A=RND(-TIME):
	defb 0bdh,00fh,00fh,03ah	;a606   COLOR15:
	defb 08eh	;a60a   RETURN
	defb 03ah,0a1h,08bh,041h,0f0h,00fh,0c8h,0f7h,041h,0eeh,00fh,0ceh,0dah	;a60b   ELSEIFA<200ORA>206THEN
	defb 00dh,0d4h,0a7h	;a618   4570
	defb 03ah,0a1h,095h,041h,0f2h,00fh,0c7h,08dh,00dh,043h,0a6h,02ch,00dh,091h,0a6h,02ch,00dh,0deh,0a6h,02ch,00dh,00fh,0a7h,02ch	;a61b   ELSEONA-199GOSUB4490,4500,4510,4520,4530,4540,4550:
	defb 00dh,04ch,0a7h,02ch,00dh,063h,0a7h,02ch,00dh,089h,0a7h,03ah	;a633
	defb 089h,00dh,0e4h,0a5h	;a63f   GOTO4480
	defb 000h	;a643
l4480_fin:

guion_caja_llena:
; 200: una caja llena
l4490:
	defw l4490_fin,4490		;a644   4490
	defb 058h,0efh,0ffh,097h,028h,057h,029h,03ah	;a648   X=PEEK(W):
	defb 059h,0efh,0ffh,097h,028h,057h,0f1h,012h,029h,03ah	;a650   Y=PEEK(W+1):
	defb 053h,0efh,0ffh,097h,028h,057h,0f1h,013h,029h,03ah	;a65a   S=PEEK(W+2):
	defb 054h,0efh,0ffh,097h,028h,057h,0f1h,014h,029h,03ah	;a664   T=PEEK(W+3):
	defb 043h,0efh,0ffh,097h,028h,057h,0f1h,015h,029h,03ah	;a66e   C=PEEK(W+4):
	defb 057h,0efh,057h,0f1h,016h,03ah	;a678   W=W+5:
	defb 0afh,028h,058h,02ch,059h,029h,0f2h,028h,053h,02ch,054h,029h,02ch,043h,02ch,042h,046h,03ah	;a67e   LINE(X,Y)-(S,T),C,BF:
	defb 08eh	;a690   RETURN
	defb 000h	;a691
l4490_fin:

guion_caja:
; 201: una caja
l4500:
	defw l4500_fin,4500		;a692   4500
	defb 058h,0efh,0ffh,097h,028h,057h,029h,03ah	;a696   X=PEEK(W):
	defb 059h,0efh,0ffh,097h,028h,057h,0f1h,012h,029h,03ah	;a69e   Y=PEEK(W+1):
	defb 053h,0efh,0ffh,097h,028h,057h,0f1h,013h,029h,03ah	;a6a8   S=PEEK(W+2):
	defb 054h,0efh,0ffh,097h,028h,057h,0f1h,014h,029h,03ah	;a6b2   T=PEEK(W+3):
	defb 043h,0efh,0ffh,097h,028h,057h,0f1h,015h,029h,03ah	;a6bc   C=PEEK(W+4):
	defb 057h,0efh,057h,0f1h,016h,03ah	;a6c6   W=W+5:
	defb 0afh,028h,058h,02ch,059h,029h,0f2h,028h,053h,02ch,054h,029h,02ch,043h,02ch,042h,03ah	;a6cc   LINE(X,Y)-(S,T),C,B:
	defb 08eh	;a6dd   RETURN
	defb 000h	;a6de
l4500_fin:

guion_rellena:
; 202: rellena
l4510:
	defw l4510_fin,4510		;a6df   4510
	defb 058h,0efh,0ffh,097h,028h,057h,029h,03ah	;a6e3   X=PEEK(W):
	defb 059h,0efh,0ffh,097h,028h,057h,0f1h,012h,029h,03ah	;a6eb   Y=PEEK(W+1):
	defb 043h,0efh,0ffh,097h,028h,057h,0f1h,013h,029h,03ah	;a6f5   C=PEEK(W+2):
	defb 057h,0efh,057h,0f1h,014h,03ah	;a6ff   W=W+3:
	defb 0bfh,028h,058h,02ch,059h,029h,02ch,043h,03ah	;a705   PAINT(X,Y),C:
	defb 08eh	;a70e   RETURN
	defb 000h	;a70f
l4510_fin:

guion_circulo:
; 203: un circulo
l4520:
	defw l4520_fin,4520		;a710   4520
	defb 058h,0efh,0ffh,097h,028h,057h,029h,03ah	;a714   X=PEEK(W):
	defb 059h,0efh,0ffh,097h,028h,057h,0f1h,012h,029h,03ah	;a71c   Y=PEEK(W+1):
	defb 052h,0efh,0ffh,097h,028h,057h,0f1h,013h,029h,03ah	;a726   R=PEEK(W+2):
	defb 043h,0efh,0ffh,097h,028h,057h,0f1h,014h,029h,03ah	;a730   C=PEEK(W+3):
	defb 057h,0efh,057h,0f1h,015h,03ah	;a73a   W=W+4:
	defb 0bch,028h,058h,02ch,059h,029h,02ch,052h,02ch,043h,03ah	;a740   CIRCLE(X,Y),R,C:
	defb 08eh	;a74b   RETURN
	defb 000h	;a74c
l4520_fin:

guion_color:
; 204: el color
l4530:
	defw l4530_fin,4530		;a74d   4530
	defb 043h,0efh,0ffh,097h,028h,057h,029h,03ah	;a751   C=PEEK(W):
	defb 057h,0efh,057h,0f1h,012h,03ah	;a759   W=W+1:
	defb 0bdh,043h,03ah	;a75f   COLORC:
	defb 08eh	;a762   RETURN
	defb 000h	;a763
l4530_fin:

guion_punto:
; 205: desde que punto
l4540:
	defw l4540_fin,4540		;a764   4540
	defb 058h,0efh,0ffh,097h,028h,057h,029h,03ah	;a768   X=PEEK(W):
	defb 059h,0efh,0ffh,097h,028h,057h,0f1h,012h,029h,03ah	;a770   Y=PEEK(W+1):
	defb 057h,0efh,057h,0f1h,013h,03ah	;a77a   W=W+2:
	defb 055h,0efh,058h,03ah	;a780   U=X:
	defb 056h,0efh,059h,03ah	;a784   V=Y:
	defb 08eh	;a788   RETURN
	defb 000h	;a789
l4540_fin:

guion_raya:
; 206: una raya suelta
l4550:
	defw l4550_fin,4550		;a78a   4550
	defb 058h,0efh,0ffh,097h,028h,057h,029h,03ah	;a78e   X=PEEK(W):
	defb 059h,0efh,0ffh,097h,028h,057h,0f1h,012h,029h,03ah	;a796   Y=PEEK(W+1):
	defb 04eh,0efh,0ffh,097h,028h,057h,0f1h,013h,029h,03ah	;a7a0   N=PEEK(W+2):
	defb 04dh,0efh,0ffh,097h,028h,057h,0f1h,014h,029h,03ah	;a7aa   M=PEEK(W+3):
	defb 043h,0efh,0ffh,097h,028h,057h,0f1h,015h,029h,03ah	;a7b4   C=PEEK(W+4):
	defb 057h,0efh,057h,0f1h,016h,03ah	;a7be   W=W+5:
	defb 0afh,028h,058h,02ch,059h,029h,0f2h,028h,04eh,02ch,04dh,029h,02ch,043h,03ah	;a7c4   LINE(X,Y)-(N,M),C:
	defb 08eh	;a7d3   RETURN
	defb 000h	;a7d4
l4550_fin:
; Una raya desde el ultimo punto hasta este
l4570:
	defw l4570_fin,4570		;a7d5   4570
	defb 042h,0efh,0ffh,097h,028h,057h,029h,03ah	;a7d9   B=PEEK(W):
	defb 057h,0efh,057h,0f1h,012h,03ah	;a7e1   W=W+1:
	defb 0afh,028h,055h,02ch,056h,029h,0f2h,028h,041h,02ch,042h,029h,03ah	;a7e7   LINE(U,V)-(A,B):
	defb 055h,0efh,041h,03ah	;a7f4   U=A:
	defb 056h,0efh,042h	;a7f8   V=B
	defb 000h	;a7fb
l4570_fin:
; Lo siguiente
l4580:
	defw l4580_fin,4580		;a7fc   4580
	defb 089h,020h,00dh,0e4h,0a5h	;a800   GOTO 4480
	defb 000h	;a805
l4580_fin:

carga_dibujos:
; Los veintidos sprites, de la ROM
l5160:
	defw l5160_fin,5160		;a806   5160
	defb 057h,0efh,00ch,0fch,0bah,03ah	;a80a   W=&HBAFC:
	defb 082h,049h,0efh,011h,0d9h,00fh,015h,03ah	;a810   FORI=0TO21:
	defb 041h,024h,0efh,022h,022h,03ah	;a818   A$="":
	defb 082h,04ah,0efh,011h,0d9h,00fh,01fh,03ah	;a81e   FORJ=0TO31:
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,0ffh,097h,028h,057h,029h,029h,03ah	;a826   A$=A$+CHR$(PEEK(W)):
	defb 057h,0efh,057h,0f1h,012h,03ah	;a836   W=W+1:
	defb 083h,03ah	;a83c   NEXT:
	defb 0c7h,024h,028h,049h,029h,0efh,041h,024h,03ah	;a83e   SPRITE$(I)=A$:
	defb 083h	;a847   NEXT
	defb 000h	;a848
l5160_fin:
; Y uno macizo, para tapar
l5170:
	defw l5170_fin,5170		;a849   5170
	defb 0c7h,024h,028h,00fh,016h,029h,0efh,0e3h,028h,00fh,020h,02ch,00fh,0ffh,029h	;a84d   SPRITE$(22)=STRING$(32,255)
	defb 000h	;a85c
l5170_fin:
; Los siete dibujos de fichas
l5180:
	defw l5180_fin,5180		;a85d   5180
	defb 08ch,020h,00eh,076h,016h,03ah	;a861   RESTORE 5750:
	defb 082h,049h,0efh,012h,0d9h,018h,03ah	;a867   FORI=1TO7:
	defb 087h,044h,024h,028h,049h,029h,03ah	;a86e   READD$(I):
	defb 083h,03ah	;a875   NEXT:
	defb 08eh	;a877   RETURN
	defb 000h	;a878
l5180_fin:

; ===== LA PORTADA, POR DENTRO =====

portada:
; Cuatro puntos de partida al azar
l5190:
	defw l5190_fin,5190		;a879   5190
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;a87d   FORI=0TO3:
	defb 043h,055h,028h,049h,029h,0efh,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,00fh,01eh,03ah	;a884   CU(I)=RND(1)*100+30:
	defb 083h	;a896   NEXT
	defb 000h	;a897
l5190_fin:
; El ruido
l5200:
	defw l5200_fin,5200		;a898   5200
	defb 0c4h,011h,02ch,00fh,01eh,03ah	;a89c   SOUND0,30:
	defb 0c4h,012h,02ch,011h,03ah	;a8a2   SOUND1,0:
	defb 0c4h,017h,02ch,00fh,00fh,03ah	;a8a7   SOUND6,15:
	defb 0c4h,018h,02ch,00fh,0f6h,03ah	;a8ad   SOUND7,246:
	defb 0c4h,019h,02ch,00fh,00fh	;a8b3   SOUND8,15
	defb 000h	;a8b8
l5200_fin:
; El dibujo del fondo
l5210:
	defw l5210_fin,5210		;a8b9   5210
	defb 057h,0efh,00ch,0b5h,0b9h,03ah	;a8bd   W=&HB9B5:
	defb 08dh,00dh,0e4h,0a5h	;a8c3   GOSUB4480
	defb 000h	;a8c7
l5210_fin:
; Cuatro parejas de manchas que cruzan
l5220:
	defw l5220_fin,5220		;a8c8   5220
	defb 082h,049h,0efh,011h,0d9h,00fh,032h,03ah	;a8cc   FORI=0TO50:
	defb 0c4h,00fh,00dh,02ch,011h,03ah	;a8d4   SOUND13,0:
	defb 082h,04ah,0efh,011h,0d9h,014h,03ah	;a8da   FORJ=0TO3:
	defb 043h,055h,028h,04ah,029h,0efh,043h,055h,028h,04ah,029h,0f2h,012h,03ah	;a8e1   CU(J)=CU(J)-1:
	defb 08bh,043h,055h,028h,04ah,029h,0f0h,00fh,010h,0dah	;a8ef   IFCU(J)<16THEN
	defb 043h,055h,028h,04ah,029h,0efh,00fh,078h	;a8f9   CU(J)=120
	defb 000h	;a901
l5220_fin:
; Las mueve, y luego las esconde
l5230:
	defw l5230_fin,5230		;a902   5230
	defb 0b3h,0c7h,04ah,0f1h,019h,02ch,028h,043h,055h,028h,04ah,029h,02ch,04ah,0f3h,00fh,014h,0f1h,00fh,028h,029h,02ch,00fh,00fh	;a906   PUTSPRITEJ+8,(CU(J),J*20+40),15+(JMOD2=0),20:
	defb 0f1h,028h,04ah,0fbh,013h,0efh,011h,029h,02ch,00fh,014h,03ah	;a91e
	defb 0b3h,0c7h,04ah,0f1h,00fh,00eh,02ch,028h,043h,055h,028h,04ah,029h,0f1h,00fh,014h,02ch,04ah,0f3h,00fh,014h,0f1h,00fh,028h	;a92a   PUTSPRITEJ+14,(CU(J)+20,J*20+40),15+(JMOD2=0),21:
	defb 029h,02ch,00fh,00fh,0f1h,028h,04ah,0fbh,013h,0efh,011h,029h,02ch,00fh,015h,03ah	;a942
	defb 083h,03ah	;a952   NEXT:
	defb 083h,03ah	;a954   NEXT:
	defb 082h,049h,0efh,019h,0d9h,00fh,016h,03ah	;a956   FORI=8TO22:
	defb 0b3h,0c7h,049h,02ch,028h,011h,02ch,00fh,0d1h,029h,02ch,011h,02ch,011h,03ah	;a95e   PUTSPRITEI,(0,209),0,0:
	defb 083h	;a96d   NEXT
	defb 000h	;a96e
l5230_fin:
; Las letras de GANG, de una en una
l5240:
	defw l5240_fin,5240		;a96f   5240
	defb 053h,04dh,0efh,011h,03ah	;a973   SM=0:
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;a978   FORI=0TO3:
	defb 058h,0efh,049h,0f3h,00fh,020h,0f1h,00fh,020h,03ah	;a97f   X=I*32+32:
	defb 059h,0efh,00fh,018h,03ah	;a989   Y=24:
	defb 053h,050h,0efh,00fh,00dh,0f1h,049h,03ah	;a98e   SP=13+I:
	defb 08bh,049h,0efh,014h,0dah	;a996   IFI=3THEN
	defb 053h,050h,0efh,00fh,00dh	;a99b   SP=13
	defb 000h	;a9a0
l5240_fin:
; Cada una entra desde ocho lados
l5250:
	defw l5250_fin,5250		;a9a1   5250
	defb 053h,054h,0efh,013h,03ah	;a9a5   ST=2:
	defb 051h,0efh,012h,03ah	;a9aa   Q=1:
	defb 08dh,00dh,0c5h,0abh,03ah	;a9ae   GOSUB5410:
	defb 053h,04dh,0efh,053h,04dh,0f1h,012h,03ah	;a9b3   SM=SM+1:
	defb 083h	;a9bb   NEXT
	defb 000h	;a9bc
l5250_fin:
; Las de MASTER
l5260:
	defw l5260_fin,5260		;a9bd   5260
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;a9c1   FORI=0TO3:
	defb 058h,0efh,049h,0f3h,00fh,020h,0f1h,00fh,020h,03ah	;a9c8   X=I*32+32:
	defb 059h,0efh,00fh,068h,03ah	;a9d2   Y=104:
	defb 053h,050h,0efh,049h,0f1h,00fh,010h	;a9d7   SP=I+16
	defb 000h	;a9de
l5260_fin:
; Las de MASTER
l5270:
	defw l5270_fin,5270		;a9df   5270
	defb 08dh,00dh,0c5h,0abh,03ah	;a9e3   GOSUB5410:
	defb 053h,04dh,0efh,053h,04dh,0f1h,012h,03ah	;a9e8   SM=SM+1:
	defb 083h	;a9f0   NEXT
	defb 000h	;a9f1
l5270_fin:
; El tiro en el centro
l5280:
	defw l5280_fin,5280		;a9f2   5280
	defb 053h,054h,0efh,00fh,00ch,03ah	;a9f6   ST=12:
	defb 051h,0efh,00fh,00fh,03ah	;a9fc   Q=15:
	defb 053h,04dh,0efh,01ah,03ah	;aa01   SM=9:
	defb 053h,050h,0efh,00fh,015h,03ah	;aa06   SP=21:
	defb 058h,0efh,00fh,050h,03ah	;aa0c   X=80:
	defb 059h,0efh,00fh,040h,03ah	;aa11   Y=64:
	defb 08dh,00dh,0c5h,0abh,03ah	;aa16   GOSUB5410:
	defb 051h,0efh,012h	;aa1b   Q=1
	defb 000h	;aa1e
l5280_fin:
; Esconde lo que sobra
l5290:
	defw l5290_fin,5290		;aa1f   5290
	defb 082h,049h,0efh,01ah,0d9h,00fh,01fh,03ah	;aa23   FORI=9TO31:
	defb 0b3h,0c7h,049h,02ch,028h,011h,02ch,00fh,0d1h,029h,02ch,011h,02ch,011h,03ah	;aa2b   PUTSPRITEI,(0,209),0,0:
	defb 083h	;aa3a   NEXT
	defb 000h	;aa3b
l5290_fin:
; El agujero y las grietas del cristal
l5300:
	defw l5300_fin,5300		;aa3c   5300
	defb 0bch,028h,00fh,060h,02ch,00fh,050h,029h,02ch,015h,02ch,00fh,00fh,03ah	;aa40   CIRCLE(96,80),4,15:
	defb 0beh,022h,042h,04dh,039h,036h,02ch,037h,036h,055h,038h,045h,038h,047h,034h,048h,034h,042h,04dh,031h,030h,030h,02ch,037h	;aa4e   DRAW"BM96,76U8E8G4H4BM100,76E4U8D8G2R12BM100,80R4F8H4E4BM100,84F4D8U4R8BM96,84D4G8E4F4"
	defb 036h,045h,034h,055h,038h,044h,038h,047h,032h,052h,031h,032h,042h,04dh,031h,030h,030h,02ch,038h,030h,052h,034h,046h,038h	;aa66
	defb 048h,034h,045h,034h,042h,04dh,031h,030h,030h,02ch,038h,034h,046h,034h,044h,038h,055h,034h,052h,038h,042h,04dh,039h,036h	;aa7e
	defb 02ch,038h,034h,044h,034h,047h,038h,045h,034h,046h,034h,022h	;aa96
	defb 000h	;aaa2
l5300_fin:
; El agujero y las grietas del cristal
l5310:
	defw l5310_fin,5310		;aaa3   5310
	defb 0beh,022h,042h,04dh,039h,032h,02ch,038h,034h,047h,034h,04ch,038h,052h,034h,044h,034h,042h,04dh,039h,032h,02ch,038h,030h	;aaa7   DRAW"BM92,84G4L8R4D4BM92,80L8H10F10R4G4BM92,76H4U8D4L8"
	defb 04ch,038h,048h,031h,030h,046h,031h,030h,052h,034h,047h,034h,042h,04dh,039h,032h,02ch,037h,036h,048h,034h,055h,038h,044h	;aabf
	defb 034h,04ch,038h,022h	;aad7
	defb 000h	;aadb
l5310_fin:
; El copyright
l5320:
	defw l5320_fin,5320		;aadc   5320
	defb 0bdh,012h,03ah	;aae0   COLOR1:
	defb 0c2h,028h,00fh,01ch,02ch,00fh,08ch,029h,02ch,016h,03ah	;aae3   PSET(28,140),5:
	defb 091h,023h,012h,02ch,022h,028h,043h,029h,020h,031h,039h,038h,033h,020h,042h,059h,020h,041h,053h,043h,049h,049h,022h	;aaee   PRINT#1,"(C) 1983 BY ASCII"
	defb 000h	;ab05
l5320_fin:
; S. SHIGEMATSU, el autor
l5330:
	defw l5330_fin,5330		;ab06   5330
	defb 0c2h,028h,00fh,038h,02ch,00fh,094h,029h,02ch,016h,03ah	;ab0a   PSET(56,148),5:
	defb 091h,023h,012h,02ch,022h,053h,02eh,053h,048h,049h,047h,045h,04dh,041h,054h,053h,055h,022h,03ah	;ab15   PRINT#1,"S.SHIGEMATSU":
	defb 0bdh,00fh,00fh	;ab28   COLOR15
	defb 000h	;ab2b
l5330_fin:
; Diez veces, las ocho letras
l5340:
	defw l5340_fin,5340		;ab2c   5340
	defb 082h,04ah,0efh,011h,0d9h,01ah,03ah	;ab30   FORJ=0TO9:
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;ab37   FORI=0TO7:
	defb 053h,050h,0efh,049h,0f1h,00fh,00dh,03ah	;ab3e   SP=I+13:
	defb 08bh,049h,0efh,014h,0dah	;ab46   IFI=3THEN
	defb 053h,050h,0efh,00fh,00dh	;ab4b   SP=13
	defb 000h	;ab50
l5340_fin:
; Donde va cada una
l5350:
	defw l5350_fin,5350		;ab51   5350
	defb 08bh,049h,0f0h,015h,0dah	;ab55   IFI<4THEN
	defb 058h,0efh,049h,0f3h,00fh,020h,0f1h,00fh,020h,03ah	;ab5a   X=I*32+32:
	defb 059h,0efh,00fh,018h	;ab64   Y=24
	defb 000h	;ab68
l5350_fin:
; Donde va cada una
l5360:
	defw l5360_fin,5360		;ab69   5360
	defb 08bh,049h,0eeh,014h,0dah	;ab6d   IFI>3THEN
	defb 058h,0efh,028h,049h,0f2h,015h,029h,0f3h,00fh,020h,0f1h,00fh,020h,03ah	;ab72   X=(I-4)*32+32:
	defb 059h,0efh,00fh,068h,03ah	;ab80   Y=104:
	defb 053h,050h,0efh,053h,050h,0f2h,012h	;ab85   SP=SP-1
	defb 000h	;ab8c
l5360_fin:
; En blanco
l5370:
	defw l5370_fin,5370		;ab8d   5370
	defb 0b3h,0c7h,049h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh	;ab91   PUTSPRITEI,(X,Y),15
	defb 000h	;ab9d
l5370_fin:
; Un momento
l5380:
	defw l5380_fin,5380		;ab9e   5380
	defb 082h,04bh,0efh,011h,0d9h,00fh,014h,03ah	;aba2   FORK=0TO20:
	defb 083h	;abaa   NEXT
	defb 000h	;abab
l5380_fin:
; Y en negro
l5390:
	defw l5390_fin,5390		;abac   5390
	defb 0b3h,0c7h,049h,02ch,028h,058h,02ch,059h,029h,02ch,051h,03ah	;abb0   PUTSPRITEI,(X,Y),Q:
	defb 083h,03ah	;abbc   NEXT:
	defb 083h	;abbe   NEXT
	defb 000h	;abbf
l5390_fin:
; Vuelve
l5400:
	defw l5400_fin,5400		;abc0   5400
	defb 08eh	;abc4   RETURN
	defb 000h	;abc5
l5400_fin:

letra_que_entra:
; El ruido de un tiro
l5410:
	defw l5410_fin,5410		;abc6   5410
	defb 0c4h,017h,02ch,016h,03ah	;abca   SOUND6,5:
	defb 0c4h,018h,02ch,00fh,0f7h,03ah	;abcf   SOUND7,247:
	defb 0c4h,019h,02ch,00fh,010h,03ah	;abd5   SOUND8,16:
	defb 0c4h,00fh,00bh,02ch,011h,03ah	;abdb   SOUND11,0:
	defb 0c4h,00fh,00ch,02ch,00fh,014h,03ah	;abe1   SOUND12,20:
	defb 0c4h,00fh,00dh,02ch,011h	;abe8   SOUND13,0
	defb 000h	;abed
l5410_fin:
; Se acercan desde 32 puntos
l5420:
	defw l5420_fin,5420		;abee   5420
	defb 082h,04dh,0efh,00fh,020h,0d9h,011h,0dch,0f2h,053h,054h	;abf2   FORM=32TO0STEP-ST
	defb 000h	;abfd
l5420_fin:
; Los nueve cuadros
l5430:
	defw l5430_fin,5430		;abfe   5430
	defb 0b3h,0c7h,01ah,02ch,028h,058h,02ch,059h,029h,02ch,051h,02ch,00fh,016h	;ac02   PUTSPRITE9,(X,Y),Q,22
	defb 000h	;ac10
l5430_fin:
; Los nueve cuadros
l5440:
	defw l5440_fin,5440		;ac11   5440
	defb 0b3h,0c7h,00fh,00ah,02ch,028h,058h,0f2h,04dh,02ch,059h,0f2h,04dh,029h,02ch,051h,02ch,00fh,016h	;ac15   PUTSPRITE10,(X-M,Y-M),Q,22
	defb 000h	;ac28
l5440_fin:
; Los nueve cuadros
l5450:
	defw l5450_fin,5450		;ac29   5450
	defb 0b3h,0c7h,00fh,00bh,02ch,028h,058h,02ch,059h,0f2h,04dh,029h,02ch,051h,02ch,00fh,016h	;ac2d   PUTSPRITE11,(X,Y-M),Q,22
	defb 000h	;ac3e
l5450_fin:
; Los nueve cuadros
l5460:
	defw l5460_fin,5460		;ac3f   5460
	defb 0b3h,0c7h,00fh,00ch,02ch,028h,058h,0f1h,04dh,02ch,059h,0f2h,04dh,029h,02ch,051h,02ch,00fh,016h	;ac43   PUTSPRITE12,(X+M,Y-M),Q,22
	defb 000h	;ac56
l5460_fin:
; Los nueve cuadros
l5470:
	defw l5470_fin,5470		;ac57   5470
	defb 0b3h,0c7h,00fh,00dh,02ch,028h,058h,0f1h,04dh,02ch,059h,029h,02ch,051h,02ch,00fh,016h	;ac5b   PUTSPRITE13,(X+M,Y),Q,22
	defb 000h	;ac6c
l5470_fin:
; Los nueve cuadros
l5480:
	defw l5480_fin,5480		;ac6d   5480
	defb 0b3h,0c7h,00fh,00eh,02ch,028h,058h,0f1h,04dh,02ch,059h,0f1h,04dh,029h,02ch,051h,02ch,00fh,016h	;ac71   PUTSPRITE14,(X+M,Y+M),Q,22
	defb 000h	;ac84
l5480_fin:
; Los nueve cuadros
l5490:
	defw l5490_fin,5490		;ac85   5490
	defb 0b3h,0c7h,00fh,00fh,02ch,028h,058h,02ch,059h,0f1h,04dh,029h,02ch,051h,02ch,00fh,016h	;ac89   PUTSPRITE15,(X,Y+M),Q,22
	defb 000h	;ac9a
l5490_fin:
; Los nueve cuadros
l5500:
	defw l5500_fin,5500		;ac9b   5500
	defb 0b3h,0c7h,00fh,010h,02ch,028h,058h,0f2h,04dh,02ch,059h,0f1h,04dh,029h,02ch,051h,02ch,00fh,016h	;ac9f   PUTSPRITE16,(X-M,Y+M),Q,22
	defb 000h	;acb2
l5500_fin:
; Los nueve cuadros
l5510:
	defw l5510_fin,5510		;acb3   5510
	defb 0b3h,0c7h,00fh,011h,02ch,028h,058h,0f2h,04dh,02ch,059h,029h,02ch,051h,02ch,00fh,016h	;acb7   PUTSPRITE17,(X-M,Y),Q,22
	defb 000h	;acc8
l5510_fin:
; Y en su sitio, la letra
l5520:
	defw l5520_fin,5520		;acc9   5520
	defb 083h,03ah	;accd   NEXT:
	defb 0b3h,0c7h,053h,04dh,02ch,028h,058h,02ch,059h,029h,02ch,051h,02ch,053h,050h,03ah	;accf   PUTSPRITESM,(X,Y),Q,SP:
	defb 08eh	;acdf   RETURN
	defb 000h	;ace0
l5520_fin:

; ===== LOS DIBUJOS DE LAS FICHAS, PARA DRAW =====
; El billete de un dolar
l5750:
	defw l5750_fin,5750		;ace1   5750
	defb 084h,022h,042h,044h,033h,044h,031h,030h,052h,055h,031h,030h,052h,044h,032h,045h,055h,052h,032h,044h,038h,052h,032h,048h	;ace5   DATA"BD3D10RU10RD2EUR2D8R2HURFRULHLU5RD2FDRULHEURDERDEDRUR2DLGR2DLGHLDRFERD6L8UR2FER2UHLURDFRU2D4L8UGL3HEU4ED4"
	defb 055h,052h,046h,052h,055h,04ch,048h,04ch,055h,035h,052h,044h,032h,046h,044h,052h,055h,04ch,048h,045h,055h,052h,044h,045h	;acfd
	defb 052h,044h,045h,044h,052h,055h,052h,032h,044h,04ch,047h,052h,032h,044h,04ch,047h,048h,04ch,044h,052h,046h,045h,052h,044h	;ad15
	defb 036h,04ch,038h,055h,052h,032h,046h,045h,052h,032h,055h,048h,04ch,055h,052h,044h,046h,052h,055h,032h,044h,034h,04ch,038h	;ad2d
	defb 055h,047h,04ch,033h,048h,045h,055h,034h,045h,044h,034h,022h	;ad45
	defb 000h	;ad51
l5750_fin:
; La llave
l5760:
	defw l5760_fin,5760		;ad52   5760
	defb 084h,022h,042h,052h,037h,044h,038h,04ch,047h,04ch,044h,035h,052h,032h,044h,052h,033h,055h,052h,032h,055h,035h,04ch,048h	;ad56   DATA"BR7D8LGLD5R2DR3UR2U5LHD2RD3LUL3DLU3RDR3HLURU4R2UL2U2R3UL3U"
	defb 044h,032h,052h,044h,033h,04ch,055h,04ch,033h,044h,04ch,055h,033h,052h,044h,052h,033h,048h,04ch,055h,052h,055h,034h,052h	;ad6e
	defb 032h,055h,04ch,032h,055h,032h,052h,033h,055h,04ch,033h,055h,022h	;ad86
	defb 000h	;ad93
l5760_fin:
; La bombilla
l5770:
	defw l5770_fin,5770		;ad94   5770
	defb 084h,022h,042h,052h,035h,047h,033h,044h,035h,046h,032h,052h,032h,044h,035h,052h,033h,055h,035h,052h,032h,045h,032h,055h	;ad98   DATA"BR5G3D5F2R2D5R3U5R2E2U5H3L4G3D5FR3D5RU5RE2UEU2H2L4G2D5R5EUEU2HL4GD4R4UEU2L4D3R2EUL2DR"
	defb 035h,048h,033h,04ch,034h,047h,033h,044h,035h,046h,052h,033h,044h,035h,052h,055h,035h,052h,045h,032h,055h,045h,055h,032h	;adb0
	defb 048h,032h,04ch,034h,047h,032h,044h,035h,052h,035h,045h,055h,045h,055h,032h,048h,04ch,034h,047h,044h,034h,052h,034h,055h	;adc8
	defb 045h,055h,032h,04ch,034h,044h,033h,052h,032h,045h,055h,04ch,032h,044h,052h,022h	;ade0
	defb 000h	;adf0
l5770_fin:
; La tarjeta KEY
l5780:
	defw l5780_fin,5780		;adf1   5780
	defb 084h,022h,042h,052h,032h,044h,031h,035h,052h,055h,034h,052h,055h,032h,045h,048h,055h,032h,04ch,055h,035h,052h,044h,034h	;adf5   DATA"BR2D15RU4RU2EHU2LU5RD4F2D4G2DFDRUHUED2RFDRU2LHURDRU2HEHEUL3ULU4RDER2DRD3LFGD3RD2R2D4RU15L3FRD4U3LD6FD"
	defb 046h,032h,044h,034h,047h,032h,044h,046h,044h,052h,055h,048h,055h,045h,044h,032h,052h,046h,044h,052h,055h,032h,04ch,048h	;ae0d
	defb 055h,052h,044h,052h,055h,032h,048h,045h,048h,045h,055h,04ch,033h,055h,04ch,055h,034h,052h,044h,045h,052h,032h,044h,052h	;ae25
	defb 044h,033h,04ch,046h,047h,044h,033h,052h,044h,032h,052h,032h,044h,034h,052h,055h,031h,035h,04ch,033h,046h,052h,044h,034h	;ae3d
	defb 055h,033h,04ch,044h,036h,046h,044h,022h	;ae55
	defb 000h	;ae5d
l5780_fin:
; El ojo de la alarma
l5790:
	defw l5790_fin,5790		;ae5e   5790
	defb 084h,022h,042h,044h,034h,044h,037h,046h,034h,052h,037h,045h,034h,055h,037h,048h,034h,04ch,037h,047h,033h,052h,042h,052h	;ae62   DATA"BD4D7F4R7E4U7H4L7G3RBRBDD7FR7EU7HL7D8R7U7L6D6R5U5L4D2BD2FRE2UH"
	defb 042h,044h,044h,037h,046h,052h,037h,045h,055h,037h,048h,04ch,037h,044h,038h,052h,037h,055h,037h,04ch,036h,044h,036h,052h	;ae7a
	defb 035h,055h,035h,04ch,034h,044h,032h,042h,044h,032h,046h,052h,045h,032h,055h,048h,022h	;ae92
	defb 000h	;aea3
l5790_fin:
; La moneda de diez centavos
l5800:
	defw l5800_fin,5800		;aea4   5800
	defb 084h,022h,042h,044h,034h,044h,037h,046h,034h,052h,037h,045h,034h,055h,037h,048h,034h,04ch,037h,047h,033h,044h,038h,046h	;aea8   DATA"BD4D7F4R7E4U7H4L7G3D8F3R7E3U7H3L7G2D8F2R7E2U7H2L7GD3FD5R7HLU3RFDRU2BUU3HL2FRD3L2EUGBLU2LD6LGEU2HU4R"
	defb 033h,052h,037h,045h,033h,055h,037h,048h,033h,04ch,037h,047h,032h,044h,038h,046h,032h,052h,037h,045h,032h,055h,037h,048h	;aec0
	defb 032h,04ch,037h,047h,044h,033h,046h,044h,035h,052h,037h,048h,04ch,055h,033h,052h,046h,044h,052h,055h,032h,042h,055h,055h	;aed8
	defb 033h,048h,04ch,032h,046h,052h,044h,033h,04ch,032h,045h,055h,047h,042h,04ch,055h,032h,04ch,044h,036h,04ch,047h,045h,055h	;aef0
	defb 032h,048h,055h,034h,052h,022h	;af08
	defb 000h	;af0e
l5800_fin:
; La llave del coche
l5810:
	defw l5810_fin,5810		;af0f   5810
	defb 084h,022h,042h,052h,035h,042h,046h,031h,044h,036h,047h,032h,044h,035h,046h,052h,035h,045h,055h,035h,048h,04ch,034h,044h	;af13   DATA"BR5BF1D6G2D5FR5EU5HL4DLD5FR3EU5L4D3R3U2L2DRU3R1U4LEULEHL"
	defb 04ch,044h,035h,046h,052h,033h,045h,055h,035h,04ch,034h,044h,033h,052h,033h,055h,032h,04ch,032h,044h,052h,055h,033h,052h	;af2b
	defb 031h,055h,034h,04ch,045h,055h,04ch,045h,048h,04ch,022h	;af43
	defb 000h	;af4e
l5810_fin:

; ===== LA MANO =====

mueve_mano:
; La palanca con que se empezo
l6630:
	defw l6630_fin,6630		;af4f   6630
	defb 041h,0efh,0ffh,0a2h,028h,053h,054h,029h	;af53   A=STICK(ST)
	defb 000h	;af5b
l6630_fin:
; El disparo
l6635:
	defw l6635_fin,6635		;af5c   6635
	defb 08bh,020h,0ffh,0a3h,028h,053h,054h,029h,020h,0dah	;af60   IF STRIG(ST) THEN
	defb 020h,00dh,014h,0b1h	;af6a    6800
	defb 000h	;af6e
l6635_fin:
; Las ocho direcciones. Al soltar, la velocidad vuelve a uno
l6640:
	defw l6640_fin,6640		;af6f   6640
	defb 08bh,020h,041h,0efh,012h,020h,0dah	;af73   IF A=1 THEN
	defb 020h,059h,0efh,059h,0f2h,048h,053h,020h	;af7a    Y=Y-HS 
	defb 03ah,0a1h,08bh,020h,041h,0efh,014h,020h,0dah	;af82   ELSEIF A=3 THEN
	defb 020h,058h,0efh,058h,0f1h,048h,053h,020h	;af8b    X=X+HS 
	defb 03ah,0a1h,08bh,020h,041h,0efh,016h,020h,0dah	;af93   ELSEIF A=5 THEN
	defb 020h,059h,0efh,059h,0f1h,048h,053h,020h	;af9c    Y=Y+HS 
	defb 03ah,0a1h,08bh,020h,041h,0efh,018h,020h,0dah	;afa4   ELSEIF A=7 THEN
	defb 020h,058h,0efh,058h,0f2h,048h,053h,020h	;afad    X=X-HS 
	defb 03ah,0a1h,08bh,020h,041h,0efh,013h,020h,0dah	;afb5   ELSEIF A=2 THEN
	defb 020h,058h,0efh,058h,0f1h,048h,053h,03ah	;afbe    X=X+HS:
	defb 059h,0efh,059h,0f2h,048h,053h,020h	;afc6   Y=Y-HS 
	defb 03ah,0a1h,08bh,020h,041h,0efh,015h,020h,0dah	;afcd   ELSEIF A=4 THEN
	defb 020h,058h,0efh,058h,0f1h,048h,053h,03ah	;afd6    X=X+HS:
	defb 059h,0efh,059h,0f1h,048h,053h,020h	;afde   Y=Y+HS 
	defb 03ah,0a1h,08bh,020h,041h,0efh,017h,020h,0dah	;afe5   ELSEIF A=6 THEN
	defb 020h,058h,0efh,058h,0f2h,048h,053h,03ah	;afee    X=X-HS:
	defb 059h,0efh,059h,0f1h,048h,053h,020h	;aff6   Y=Y+HS 
	defb 03ah,0a1h,08bh,020h,041h,0efh,019h,020h,0dah	;affd   ELSEIF A=8 THEN
	defb 020h,058h,0efh,058h,0f2h,048h,053h,03ah	;b006    X=X-HS:
	defb 059h,0efh,059h,0f2h,048h,053h,020h	;b00e   Y=Y-HS 
	defb 03ah,0a1h,020h,048h,053h,0efh,012h,03ah	;b015   ELSE HS=1:
	defb 089h,00dh,04eh,0afh	;b01d   GOTO6630
	defb 000h	;b021
l6640_fin:
; No se sale de la pantalla
l6650:
	defw l6650_fin,6650		;b022   6650
	defb 08bh,020h,058h,0eeh,00fh,0f0h,020h,0dah	;b026   IF X>240 THEN
	defb 020h,058h,0efh,00fh,0f0h,03ah	;b02e    X=240:
	defb 048h,053h,0efh,012h,020h	;b034   HS=1 
	defb 03ah,0a1h,08bh,020h,058h,0f0h,011h,020h,0dah	;b039   ELSEIF X<0 THEN
	defb 020h,058h,0efh,011h,03ah	;b042    X=0:
	defb 048h,053h,0efh,012h	;b047   HS=1
	defb 000h	;b04b
l6650_fin:
; No se sale de la pantalla
l6660:
	defw l6660_fin,6660		;b04c   6660
	defb 08bh,020h,059h,0eeh,00fh,0afh,020h,0dah	;b050   IF Y>175 THEN
	defb 020h,059h,0efh,00fh,0afh,03ah	;b058    Y=175:
	defb 048h,053h,0efh,012h,020h	;b05e   HS=1 
	defb 03ah,0a1h,08bh,020h,059h,0f0h,011h,020h,0dah	;b063   ELSEIF Y<0 THEN
	defb 020h,059h,0efh,011h,03ah	;b06c    Y=0:
	defb 048h,053h,0efh,012h	;b071   HS=1
	defb 000h	;b075
l6660_fin:
; Cada vez, medio punto mas deprisa
l6670:
	defw l6670_fin,6670		;b076   6670
	defb 048h,053h,0efh,048h,053h,020h,0f1h,020h,01dh,040h,050h,000h,000h	;b07a   HS=HS + .5
	defb 000h	;b087
l6670_fin:
; La mano abierta: dos sprites, negro y blanco
l6680:
	defw l6680_fin,6680		;b088   6680
	defb 08bh,020h,048h,041h,0efh,012h,020h,0dah	;b08c   IF HA=1 THEN
	defb 020h,0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,012h,02ch,018h,03ah	;b094    PUTSPRITE0,(X,Y),1,7:
	defb 0b3h,020h,0c7h,012h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh,02ch,019h	;b0a3   PUT SPRITE1,(X,Y),15,8
	defb 000h	;b0b2
l6680_fin:
; La mano cerrada, con la ficha debajo
l6690:
	defw l6690_fin,6690		;b0b3   6690
	defb 08bh,020h,048h,041h,0efh,013h,020h,0dah	;b0b7   IF HA=2 THEN
	defb 020h,0b3h,0c7h,011h,02ch,028h,058h,0f1h,014h,02ch,059h,0f1h,015h,029h,02ch,012h,02ch,00fh,00bh,03ah	;b0bf    PUTSPRITE0,(X+3,Y+4),1,11:
	defb 0b3h,020h,0c7h,012h,02ch,028h,058h,0f1h,014h,02ch,059h,0f1h,015h,029h,02ch,00fh,00fh,02ch,00fh,00ch,03ah	;b0d3   PUT SPRITE1,(X+3,Y+4),15,12:
	defb 0b3h,0c7h,013h,02ch,028h,058h,02ch,059h,029h,02ch,043h,04ch,028h,050h,029h,02ch,050h,050h,0f2h,012h,03ah	;b0e8   PUTSPRITE2,(X,Y),CL(P),PP-1:
	defb 0b3h,0c7h,014h,02ch,028h,058h,02ch,059h,029h,02ch,012h,02ch,00fh,016h	;b0fd   PUTSPRITE3,(X,Y),1,22
	defb 000h	;b10b
l6690_fin:
; Otra vez
l6700:
	defw l6700_fin,6700		;b10c   6700
	defb 089h,00dh,04eh,0afh	;b110   GOTO6630
	defb 000h	;b114
l6700_fin:
; Espera a que se suelte
l6800:
	defw l6800_fin,6800		;b115   6800
	defb 08bh,020h,0ffh,0a3h,028h,053h,054h,029h,020h,0dah	;b119   IF STRIG(ST) THEN
	defb 020h,00dh,014h,0b1h,020h	;b123    6800 
	defb 03ah,0a1h,020h,08eh	;b128   ELSE RETURN
	defb 000h	;b12c
l6800_fin:

; ===== LOS TEXTOS =====

escribe:
; Desde el primer renglon
l7000:
	defw l7000_fin,7000		;b12d   7000
	defb 04ah,0efh,011h	;b131   J=0
	defb 000h	;b134
l7000_fin:
; Hasta la barra
l7010:
	defw l7010_fin,7010		;b135   7010
	defb 049h,0efh,0e5h,028h,041h,024h,02ch,022h,02fh,022h,029h	;b139   I=INSTR(A$,"/")
	defb 000h	;b144
l7010_fin:
; No hay mas barras. Otra vez la letra O por un cero
l7020:
	defw l7020_fin,7020		;b145   7020
	defb 08bh,020h,049h,0efh,04fh,020h,0dah	;b149   IF I=O THEN
	defb 020h,00dh,0a7h,0b1h	;b150    7080
	defb 000h	;b154
l7020_fin:
; Un renglon
l7030:
	defw l7030_fin,7030		;b155   7030
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,01eh,0f1h,04ah,0f3h,01ah,029h,02ch,00fh,00eh	;b159   PSET(200,30+J*9),14
	defb 000h	;b168
l7030_fin:
; Un renglon
l7040:
	defw l7040_fin,7040		;b169   7040
	defb 0bdh,020h,012h,03ah	;b16d   COLOR 1:
	defb 091h,023h,012h,02ch,0ffh,083h,028h,041h,024h,02ch,012h,02ch,049h,0f2h,012h,029h	;b171   PRINT#1,MID$(A$,1,I-1)
	defb 000h	;b181
l7040_fin:
; Lo que queda
l7050:
	defw l7050_fin,7050		;b182   7050
	defb 041h,024h,0efh,0ffh,083h,028h,041h,024h,02ch,049h,0f1h,012h,029h	;b186   A$=MID$(A$,I+1)
	defb 000h	;b193
l7050_fin:
; El siguiente
l7060:
	defw l7060_fin,7060		;b194   7060
	defb 04ah,0efh,04ah,0f1h,012h	;b198   J=J+1
	defb 000h	;b19d
l7060_fin:
; El siguiente
l7070:
	defw l7070_fin,7070		;b19e   7070
	defb 089h,020h,00dh,034h,0b1h	;b1a2   GOTO 7010
	defb 000h	;b1a7
l7070_fin:
; El ultimo
l7080:
	defw l7080_fin,7080		;b1a8   7080
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,01eh,0f1h,04ah,0f3h,01ah,029h,02ch,00fh,00eh	;b1ac   PSET(200,30+J*9),14
	defb 000h	;b1bb
l7080_fin:
; El ultimo
l7090:
	defw l7090_fin,7090		;b1bc   7090
	defb 091h,023h,012h,02ch,041h,024h	;b1c0   PRINT#1,A$
	defb 000h	;b1c6
l7090_fin:
; Vuelve
l7100:
	defw l7100_fin,7100		;b1c7   7100
	defb 08eh	;b1cb   RETURN
	defb 000h	;b1cc
l7100_fin:

; No hay mas lineas
	defw 00000h		;b1cd

; ----------------------------------------------------------------------
; DATOS variables_del_autor: Restos de las variables del BASIC de la ultima
;   vez que el autor lo probo. No los lee nadie
;   0xb1cf..0xb340  (369 bytes)
DATA_variables_del_autor:
	defb 000h,091h,023h,012h,02ch,041h,024h,000h,0ddh,0b1h,0bch,01bh,08eh,000h,000h,000h	; b1cf  ..#.,A$.........
	defb 000h,01bh,0bch,01bh,08eh,000h,000h,000h,000h,02ch,00eh,000h,0f6h,0b1h,0b2h,01bh	; b1df  .........,......
	defb 091h,023h,012h,02ch,041h,024h,000h,0fch,0b1h,0bch,01bh,08eh,000h,000h,000h,000h	; b1ef  .#.,A$..........
	defb 02ch,00fh,00eh,000h,00eh,0b2h,0b2h,01bh,091h,023h,012h,02ch,041h,024h,000h,014h	; b1ff  ,........#.,A$..
	defb 0b2h,0bch,01bh,08eh,000h,000h,000h,000h,008h,04ah,045h,000h,000h,000h,000h,000h	; b20f  .........JE.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,056h,000h,042h,042h,000h,000h,000h	; b21f  .........V.BB...
	defb 000h,000h,000h,008h,053h,054h,000h,000h,000h,000h,000h,000h,000h,000h,003h,044h	; b22f  ....ST.........D
	defb 000h,024h,000h,001h,00bh,000h,000h,000h,000h,069h,0f6h,0ach,03ah,067h,0adh,055h	; b23f  .$.......i..:g.U
	defb 0a9h,0adh,065h,006h,0aeh,03eh,073h,0aeh,063h,0b9h,0aeh,038h,024h,0afh,000h,000h	; b24f  ..e..>s.c..8$...
	defb 000h,000h,000h,000h,000h,000h,000h,008h,043h,055h,05bh,000h,001h,00bh,000h,043h	; b25f  ........CU[....C
	defb 011h,012h,045h,086h,081h,066h,092h,042h,080h,036h,086h,055h,085h,023h,001h,042h	; b26f  ..E..f.B.6.U.#.B
	defb 046h,083h,027h,036h,030h,050h,040h,043h,012h,067h,014h,012h,043h,036h,058h,000h	; b27f  F.'60P@C.g..C6X.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b28f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b29f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,008h,043h,04ch,05bh,000h,001h,00bh,000h,000h	; b2bf  ........CL[.....
	defb 000h,000h,000h,000h,000h,000h,000h,042h,049h,000h,000h,000h,000h,000h,000h,042h	; b2cf  .......BI......B
	defb 055h,000h,000h,000h,000h,000h,000h,042h,050h,000h,000h,000h,000h,000h,000h,042h	; b2df  U......BP......B
	defb 044h,000h,000h,000h,000h,000h,000h,042h,049h,000h,000h,000h,000h,000h,000h,042h	; b2ef  D......BI......B
	defb 051h,000h,000h,000h,000h,000h,000h,042h,053h,000h,000h,000h,000h,000h,000h,042h	; b2ff  Q......BS......B
	defb 044h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b30f  D...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b32f  ................
	defb 062h	; b33f

; ----------------------------------------------------------------------
; DATOS trozo_de_otro_juego: Un trozo del programa BASIC de Golf Game, tambien
;   de ASCII: los mapas de sus hoyos, en lineas DATA. No lo lee nadie
;   0xb340..0xb700  (960 bytes)
DATA_trozo_de_otro_juego:
	defb 0b3h,090h,015h,084h,020h,033h,033h,033h,033h,036h,036h,036h,033h,037h,033h,033h	; b340  .... 33336663733
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,037h,037h,033h,033h,033h,033h	; b350  3333333333773333
	defb 033h,000h,085h,0b3h,09ah,015h,084h,020h,033h,033h,033h,036h,036h,036h,033h,033h	; b360  3...... 33366633
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b370  3333333333333333
	defb 033h,033h,033h,033h,000h,09fh,0b3h,0a4h,015h,084h,020h,033h,02ch,031h,037h,030h	; b380  3333...... 3,170
	defb 02ch,038h,034h,02ch,031h,031h,039h,02ch,032h,030h,02ch,031h,031h,039h,000h,0c2h	; b390  ,84,119,20,119..
	defb 0b3h,0aeh,015h,084h,020h,033h,033h,033h,037h,037h,037h,037h,037h,033h,033h,033h	; b3a0  .... 33377777333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b3b0  3333333333333333
	defb 033h,000h,0e5h,0b3h,0b8h,015h,084h,020h,033h,033h,033h,033h,033h,033h,033h,033h	; b3c0  3...... 33333333
	defb 033h,033h,033h,033h,033h,033h,037h,037h,033h,033h,033h,033h,033h,033h,033h,033h	; b3d0  3333337733333333
	defb 033h,033h,033h,033h,000h,008h,0b4h,0c2h,015h,084h,020h,033h,033h,033h,033h,031h	; b3e0  3333...... 33331
	defb 031h,031h,031h,033h,034h,033h,033h,033h,037h,037h,037h,033h,033h,033h,033h,033h	; b3f0  1113433377733333
	defb 033h,033h,033h,033h,033h,033h,033h,000h,02bh,0b4h,0cch,015h,084h,020h,032h,033h	; b400  3333333.+.... 23
	defb 031h,031h,031h,031h,036h,031h,033h,034h,034h,033h,033h,033h,033h,037h,037h,033h	; b410  1111613443333773
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,000h,04eh,0b4h,0d6h,015h,084h	; b420  3333333333.N....
	defb 020h,032h,033h,031h,031h,031h,036h,036h,030h,035h,030h,034h,034h,034h,033h,033h	; b430   231116605044433
	defb 033h,037h,037h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,000h,071h,0b4h	; b440  3773333333333.q.
	defb 0e0h,015h,084h,020h,032h,033h,031h,031h,031h,036h,036h,030h,030h,030h,034h,034h	; b450  ... 231116600044
	defb 033h,033h,033h,033h,033h,037h,037h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b460  3333377333333333
	defb 000h,094h,0b4h,0eah,015h,084h,020h,033h,033h,033h,033h,031h,036h,036h,030h,030h	; b470  ...... 333316600
	defb 030h,034h,034h,033h,033h,033h,033h,033h,033h,037h,037h,033h,033h,033h,033h,033h	; b480  0443333337733333
	defb 033h,033h,033h,000h,0b7h,0b4h,0f4h,015h,084h,020h,033h,033h,033h,033h,033h,036h	; b490  333...... 333336
	defb 036h,036h,036h,033h,034h,033h,033h,033h,033h,033h,033h,033h,037h,037h,037h,037h	; b4a0  6663433333337777
	defb 033h,033h,033h,033h,033h,033h,000h,0dah,0b4h,0feh,015h,084h,020h,033h,033h,037h	; b4b0  333333...... 337
	defb 033h,033h,033h,036h,036h,036h,033h,033h,033h,033h,033h,033h,033h,037h,037h,037h	; b4c0  3336663333333777
	defb 037h,037h,033h,033h,033h,033h,033h,033h,033h,000h,0fdh,0b4h,008h,016h,084h,020h	; b4d0  773333333...... 
	defb 033h,033h,033h,037h,037h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,037h	; b4e0  3337733333333337
	defb 037h,037h,037h,033h,033h,033h,033h,033h,033h,033h,033h,033h,000h,020h,0b5h,012h	; b4f0  777333333333. ..
	defb 016h,084h,020h,033h,033h,033h,033h,037h,037h,037h,033h,033h,033h,033h,033h,033h	; b500  .. 3333777333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,000h	; b510  333333333333333.
	defb 043h,0b5h,01ch,016h,084h,020h,033h,033h,033h,033h,033h,033h,037h,037h,037h,037h	; b520  C.... 3333337777
	defb 037h,037h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b530  7733333333333333
	defb 033h,033h,000h,05dh,0b5h,026h,016h,084h,020h,035h,02ch,034h,035h,030h,02ch,032h	; b540  33.].&.. 5,450,2
	defb 032h,038h,02ch,038h,037h,02ch,032h,030h,02ch,031h,036h,037h,000h,080h,0b5h,030h	; b550  28,87,20,167...0
	defb 016h,084h,020h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b560  .. 3333333333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,037h,037h,037h,033h,030h,035h,030h,000h	; b570  333333337773050.
	defb 0a3h,0b5h,03ah,016h,084h,020h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b580  ..:.. 3333333333
	defb 033h,033h,036h,036h,036h,036h,033h,033h,033h,033h,037h,033h,033h,033h,037h,030h	; b590  3366663333733370
	defb 030h,030h,000h,0c6h,0b5h,044h,016h,084h,020h,033h,033h,033h,033h,033h,033h,033h	; b5a0  00...D.. 3333333
	defb 033h,033h,033h,033h,033h,036h,036h,036h,036h,036h,033h,037h,037h,033h,033h,033h	; b5b0  3333366666377333
	defb 031h,031h,031h,031h,034h,000h,0e9h,0b5h,04eh,016h,084h,020h,033h,033h,033h,033h	; b5c0  11114...N.. 3333
	defb 033h,033h,037h,033h,033h,033h,036h,036h,036h,036h,036h,036h,033h,037h,037h,033h	; b5d0  3373336666663773
	defb 033h,031h,031h,031h,031h,031h,034h,034h,000h,00ch,0b6h,058h,016h,084h,020h,033h	; b5e0  31111144...X.. 3
	defb 033h,033h,033h,033h,037h,033h,033h,033h,036h,036h,036h,036h,036h,036h,033h,033h	; b5f0  3333733366666633
	defb 033h,037h,031h,031h,031h,031h,031h,031h,031h,034h,034h,000h,02fh,0b6h,062h,016h	; b600  37111111144./.b.
	defb 084h,020h,033h,033h,033h,033h,037h,033h,033h,033h,033h,033h,036h,036h,036h,036h	; b610  . 33337333336666
	defb 033h,033h,031h,037h,031h,031h,031h,031h,031h,031h,033h,033h,033h,033h,000h,052h	; b620  33171111113333.R
	defb 0b6h,06ch,016h,084h,020h,033h,033h,033h,037h,033h,033h,033h,033h,033h,033h,033h	; b630  .l.. 33373333333
	defb 031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,033h,033h,033h,033h,033h	; b640  1111111111133333
	defb 033h,000h,075h,0b6h,076h,016h,084h,020h,033h,033h,033h,037h,033h,033h,033h,031h	; b650  3.u.v.. 33373331
	defb 031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,033h,033h,033h	; b660  1111111111111333
	defb 033h,037h,037h,033h,000h,098h,0b6h,080h,016h,084h,020h,033h,033h,033h,033h,031h	; b670  3773...... 33331
	defb 031h,031h,031h,031h,031h,031h,031h,034h,034h,031h,031h,031h,031h,033h,033h,033h	; b680  1111111441111333
	defb 033h,037h,037h,033h,033h,033h,033h,000h,0bbh,0b6h,08ah,016h,084h,020h,032h,033h	; b690  3773333...... 23
	defb 031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,034h,034h,034h,033h,033h,033h	; b6a0  1111111111444333
	defb 033h,037h,037h,037h,033h,033h,033h,033h,033h,033h,000h,0deh,0b6h,094h,016h,084h	; b6b0  3777333333......
	defb 020h,032h,033h,031h,031h,031h,031h,031h,031h,033h,033h,033h,033h,033h,034h,034h	; b6c0   231111113333344
	defb 033h,037h,037h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,000h,001h,0b7h	; b6d0  3773333333333...
	defb 09eh,016h,084h,020h,032h,033h,033h,031h,031h,033h,033h,033h,033h,033h,033h,033h	; b6e0  ... 233113333333
	defb 033h,033h,033h,037h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b6f0  3337333333333333

; ----------------------------------------------------------------------
; DATOS colores_viejos: Trece colores en otro orden. No los lee nadie
;   0xb700..0xb70d  (13 bytes)
DATA_colores_viejos:
	defb 00fh,00eh,00bh,00ah,009h,008h,003h,002h,00ch,005h,004h,00dh,006h	; b700  .............

; ----------------------------------------------------------------------
; DATOS colores_fichas: Los ocho colores de las fichas
;   0xb70d..0xb715  (8 bytes)
DATA_colores_fichas:
	defb 00fh,00ah,009h,006h,00dh,00ch,007h,004h	; b70d  ........

; ----------------------------------------------------------------------
; DATOS guion_guarda: La entrada del banco y el guarda
;   0xb715..0xb7b6  (161 bytes)
DATA_guion_guarda:
	defb 0c8h,000h,000h,0b8h,018h,008h,0c8h,000h,018h,030h,088h,003h,0cch,006h,0cdh,000h	; b715  .........0......
	defb 088h,030h,088h,018h,0c0h,000h,0c0h,000h,088h,0cah,008h,090h,006h,0c8h,090h,018h	; b725  .0..............
	defb 0b8h,050h,003h,0c8h,098h,050h,0b8h,070h,003h,0c8h,0a8h,070h,0b8h,088h,003h,0c8h	; b735  .P...P.p...p....
	defb 0a8h,088h,0b8h,0a0h,006h,0cdh,0a9h,0a0h,09ah,0a0h,0a8h,0c0h,0b8h,0c0h,0b8h,088h	; b745  ................
	defb 0cah,0b0h,0a8h,006h,0c8h,078h,050h,098h,058h,001h,0c8h,078h,058h,098h,068h,00ah	; b755  .....xP.X..xX.h.
	defb 0cdh,078h,068h,0cch,00ah,088h,070h,098h,068h,0cah,088h,06bh,00ah,0c8h,070h,070h	; b765  .xh...p.h..k..pp
	defb 0a0h,080h,004h,0c8h,078h,080h,098h,098h,004h,0cdh,070h,070h,0cch,004h,068h,098h	; b775  ....x.....pp..h.
	defb 070h,098h,076h,080h,098h,080h,09eh,09fh,0a8h,09fh,0a0h,070h,0cah,070h,088h,004h	; b785  p.v........p.p..
	defb 0cah,09eh,088h,004h,0c8h,078h,098h,097h,0c0h,00dh,0cdh,088h,0a0h,0cch,001h,088h	; b795  .....x..........
	defb 0c0h,0c8h,060h,098h,06fh,0b0h,00bh,0cdh,060h,018h,060h,088h,067h,088h,030h,088h	; b7a5  ..`.o...`.`.g.0.
	defb 0ffh	; b7b5

; ----------------------------------------------------------------------
; DATOS guion_empleada: La empleada con los brazos en alto
;   0xb7b6..0xb824  (110 bytes)
DATA_guion_empleada:
	defb 0c8h,000h,088h,0b8h,0c0h,002h,0c8h,038h,060h,080h,087h,004h,0cdh,038h,078h,0cch	; b7b6  .......8`....8x.
	defb 004h,012h,030h,024h,030h,037h,058h,037h,060h,080h,060h,080h,058h,094h,030h,0a4h	; b7c6  ..0$07X7`.`.X.0.
	defb 030h,080h,078h,0cah,028h,048h,004h,0cah,090h,048h,004h,0cch,006h,0cdh,038h,060h	; b7d6  0.x.(H...H....8`
	defb 03ch,024h,048h,018h,070h,018h,07ch,024h,080h,060h,070h,060h,070h,028h,048h,028h	; b7e6  <$H.p.|$.`p`p(H(
	defb 048h,060h,038h,060h,0cah,05ch,020h,006h,0c8h,048h,028h,070h,058h,00ah,0cch,00ah	; b7f6  H`8`.\ ..H(pX...
	defb 0cdh,049h,058h,05ch,060h,070h,058h,0cah,05ch,05ch,00ah,0cbh,01ch,028h,008h,00ah	; b806  .IX\`pX.\\...(..
	defb 0cbh,09ch,028h,008h,00ah,0cah,01ch,028h,00ah,0cah,09ch,028h,00ah,0ffh	; b816  ..(....(...(..

; ----------------------------------------------------------------------
; DATOS guion_armario_malo: La escena del armario equivocado
;   0xb824..0xb8a2  (126 bytes)
DATA_guion_armario_malo:
	defb 0c9h,018h,018h,08fh,0a8h,001h,0cch,00ah,0cdh,090h,018h,090h,0a8h,0b0h,0b8h,0b0h	; b824  ................
	defb 008h,090h,018h,0cah,0a0h,058h,00ah,0c8h,038h,018h,078h,028h,001h,0c8h,038h,028h	; b834  .....X..8.x(..8(
	defb 078h,048h,00ah,0cdh,038h,048h,038h,050h,054h,058h,078h,048h,0cah,050h,050h,00ah	; b844  xH..8H8PTXxH.PP.
	defb 0c8h,078h,040h,08eh,0a7h,004h,0c8h,038h,058h,078h,080h,004h,0c8h,038h,080h,078h	; b854  .x@....8Xx...8.x
	defb 0a7h,004h,0cch,004h,0cdh,053h,059h,037h,050h,037h,040h,028h,048h,018h,080h,027h	; b864  .....SY7P7@(H..'
	defb 090h,038h,090h,0cah,030h,050h,004h,0cdh,054h,058h,07bh,048h,0cah,070h,050h,004h	; b874  .8..0P..TX{H.pP.
	defb 0cbh,030h,088h,008h,001h,0cah,030h,088h,001h,0c8h,02ch,090h,034h,0a0h,001h,0cdh	; b884  .0....0...,.4...
	defb 038h,060h,0cch,001h,030h,080h,0cdh,090h,078h,078h,090h,090h,0a8h,0ffh	; b894  8`..0...xx....

; ----------------------------------------------------------------------
; DATOS guion_coche: El coche
;   0xb8a2..0xb8f6  (84 bytes)
DATA_guion_coche:
	defb 0c8h,000h,0a0h,0b8h,0c0h,006h,0cch,009h,0cdh,008h,098h,008h,080h,040h,070h,048h	; b8a2  .............@pH
	defb 058h,088h,058h,090h,070h,0b0h,078h,0b0h,090h,0a0h,098h,098h,088h,077h,088h,077h	; b8b2  X.X.p.x......w.w
	defb 098h,048h,098h,040h,088h,01fh,088h,01fh,098h,008h,098h,0cah,018h,088h,009h,0c8h	; b8c2  .H.@............
	defb 048h,060h,068h,070h,004h,0c8h,070h,060h,086h,06fh,004h,0c8h,060h,080h,069h,087h	; b8d2  H`hp..p`.o..`.i.
	defb 00bh,0cbh,031h,094h,00bh,001h,0cbh,088h,094h,00bh,001h,0cah,031h,094h,001h,0cah	; b8e2  ..1.........1...
	defb 089h,094h,001h,0ffh	; b8f2

; ----------------------------------------------------------------------
; DATOS guion_peaje: El hombre del peaje
;   0xb8f6..0xb967  (113 bytes)
DATA_guion_peaje:
	defb 0c9h,000h,000h,0b8h,0c0h,009h,0cch,009h,0cdh,000h,010h,018h,018h,000h,090h,0cdh	; b8f6  ................
	defb 0b8h,0b0h,002h,0b0h,020h,018h,0b8h,018h,0cah,008h,008h,009h,0c8h,058h,028h,080h	; b906  .... ........X(.
	defb 030h,004h,0c8h,058h,030h,080h,050h,00ah,0cch,003h,0c8h,058h,050h,088h,0b0h,003h	; b916  0..X0.P....XP...
	defb 0c8h,080h,048h,098h,078h,003h,0c8h,048h,048h,058h,0b0h,003h,0cdh,048h,048h,028h	; b926  ..H.x..HHX...HH(
	defb 068h,030h,078h,048h,078h,098h,048h,0a0h,078h,088h,090h,0cah,038h,068h,003h,0cah	; b936  h0xHx.H.x...8h..
	defb 090h,080h,003h,0cch,001h,0cdh,040h,060h,048h,078h,0cdh,087h,060h,087h,090h,0cch	; b946  ......@`Hx..`...
	defb 00bh,0cdh,028h,078h,018h,0a8h,050h,0a8h,050h,078h,028h,078h,0cah,038h,090h,00bh	; b956  ..(x..P.Px(x.8..
	defb 0ffh	; b966

; ----------------------------------------------------------------------
; DATOS guion_azafata: La azafata
;   0xb967..0xb9b5  (78 bytes)
DATA_guion_azafata:
	defb 0c8h,040h,040h,070h,058h,004h,0c8h,000h,0a8h,0b8h,0c0h,002h,0cch,006h,0cdh,038h	; b967  .@@pX..........8
	defb 08eh,040h,058h,070h,058h,078h,08eh,068h,090h,068h,060h,041h,060h,040h,090h,038h	; b977  .@XpXx.h.h`A`@.8
	defb 08eh,0cah,054h,05ch,006h,0c8h,040h,060h,068h,088h,00ah,0cch,00ah,0cdh,040h,088h	; b987  ..T\..@`h.....@.
	defb 050h,090h,068h,088h,0cah,050h,08ch,00ah,0c8h,038h,098h,078h,0a8h,004h,0cch,004h	; b997  P.h..P...8.x....
	defb 0cdh,038h,098h,048h,090h,060h,090h,078h,098h,0cah,050h,094h,004h,0ffh	; b9a7  .8.H.`.x..P...

; ----------------------------------------------------------------------
; DATOS guion_portada: El fondo de la portada
;   0xb9b5..0xba59  (164 bytes)
DATA_guion_portada:
	defb 0c8h,000h,000h,0b8h,0c0h,007h,0c9h,000h,000h,0b8h,0c0h,00fh,0c9h,007h,007h,0b0h	; b9b5  ................
	defb 0b8h,00fh,0cah,001h,001h,00fh,0c8h,008h,008h,00fh,0b7h,001h,0c8h,010h,0b0h,0afh	; b9c5  ................
	defb 0b7h,001h,0c8h,010h,040h,0afh,0afh,005h,0cch,002h,0cdh,028h,058h,020h,060h,028h	; b9d5  ....@......(X `(
	defb 068h,040h,070h,048h,06ah,040h,07ch,050h,080h,088h,080h,0a0h,076h,09eh,06eh,088h	; b9e5  h@pHj@|P....v.n.
	defb 064h,07ch,052h,078h,050h,028h,058h,0cah,030h,060h,002h,0cch,006h,0cdh,030h,060h	; b9f5  d|RxP(X.0`....0`
	defb 03ch,050h,044h,058h,050h,050h,05ch,05ah,068h,050h,078h,05eh,030h,060h,0cah,03ch	; ba05  <PDXPP\ZhPx^0`.<
	defb 05ah,006h,0cdh,068h,060h,07eh,058h,080h,062h,078h,062h,080h,066h,084h,064h,08ah	; ba15  Z..h`~X.bxb.f.d.
	defb 06ch,098h,074h,084h,075h,088h,070h,078h,070h,07ch,068h,06ch,068h,075h,060h,068h	; ba25  l.t.u.pxp|hlhu`h
	defb 060h,0cah,078h,064h,006h,0cdh,048h,074h,0cch,003h,040h,07ch,068h,078h,06ch,074h	; ba35  `.xd..Ht..@|hxlt
	defb 058h,068h,03ch,068h,038h,06ch,048h,074h,0cah,058h,070h,003h,0cch,005h,0cdh,038h	; ba45  Xh<h8lHt.Xp....8
	defb 078h,068h,068h,0ffh	; ba55

; ----------------------------------------------------------------------
; DATOS guion_gang_master: Las letras de la esquina
;   0xba59..0xbab9  (96 bytes)
DATA_guion_gang_master:
	defb 0cch,001h,0cdh,0d0h,000h,0c4h,000h,0c0h,010h,0d0h,010h,0d0h,008h,0c7h,008h,0cdh	; ba59  ................
	defb 0d1h,007h,0d5h,000h,0d5h,007h,0d8h,007h,0d8h,000h,0deh,007h,0deh,000h,0e4h,000h	; ba69  ................
	defb 0e0h,000h,0e0h,007h,0e8h,007h,0e6h,004h,0e3h,004h,0cdh,0d4h,010h,0d4h,009h,0d8h	; ba79  ................
	defb 00bh,0dch,009h,0dch,010h,0e0h,009h,0e0h,010h,0e6h,010h,0e6h,00bh,0e2h,00bh,0e2h	; ba89  ................
	defb 009h,0eeh,009h,0e8h,009h,0e8h,010h,0e8h,009h,0ebh,009h,0ebh,00ch,0eeh,00ch,0ebh	; ba99  ................
	defb 00ch,0ebh,010h,0f0h,010h,0f0h,000h,0f6h,000h,0fah,006h,0f6h,008h,0fah,010h,0ffh	; baa9  ................

; ----------------------------------------------------------------------
; DATOS guion_key: Las letras KEY
;   0xbab9..0xbafc  (67 bytes)
DATA_guion_key:
	defb 0c8h,030h,018h,037h,03fh,009h,0c8h,038h,028h,03fh,02fh,009h,0c8h,040h,018h,047h	; bab9  .0.7?..8(?/..@.G
	defb 027h,009h,0c8h,040h,030h,047h,03fh,009h,0c8h,050h,018h,057h,03fh,009h,0c8h,058h	; bac9  '..@0G?..P.W?..X
	defb 018h,068h,01fh,009h,0c8h,058h,028h,067h,02fh,009h,0c8h,058h,038h,067h,03fh,009h	; bad9  .h...X(g/..X8g?.
	defb 0c8h,070h,018h,077h,02fh,009h,0c8h,080h,018h,087h,02fh,009h,0c8h,078h,030h,07fh	; bae9  .p.w/...../..x0.
	defb 03fh,009h,0ffh	; baf9

; ----------------------------------------------------------------------
; DATOS sprites: Veintidos sprites: las fichas, la mano abierta y cerrada, las
;   letras de la portada y las manchas
;   0xbafc..0xbdbc  (704 bytes)
DATA_sprites:
	defb 000h,000h,000h,0ffh,0f7h,0e7h,0d6h,0f6h,0f7h,0f7h,0f6h,0f7h,0c3h,0ffh,000h,000h	; bafc  ................
	defb 000h,000h,000h,0ffh,0dfh,007h,0dbh,0dfh,007h,0dbh,0dbh,007h,0dfh,0ffh,000h,000h	; bb0c  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,003h,00fh,00fh,00fh,00fh,00eh,00eh,003h	; bb1c  ................
	defb 080h,0f0h,0f0h,0c0h,0e0h,0e0h,080h,080h,0c0h,0f0h,0f0h,0f0h,0f0h,070h,070h,0c0h	; bb2c  .............pp.
	defb 007h,00fh,01fh,03fh,03fh,03fh,03fh,03fh,03fh,01fh,00fh,003h,003h,003h,003h,003h	; bb3c  ...??????.......
	defb 0e0h,0f0h,0f8h,0fch,0fch,0fch,0f4h,0f4h,0ech,0d8h,0f0h,0c0h,0c0h,0c0h,0c0h,0c0h	; bb4c  ................
	defb 03fh,03eh,03ch,03ch,03eh,03fh,02ah,02ah,026h,02ah,02ah,03fh,03fh,03fh,036h,036h	; bb5c  ?><<>?**&**???66
	defb 0fch,07ch,03ch,03ch,07ch,0fch,054h,0d4h,054h,0ech,06ch,0fch,0fch,0cch,0cch,0cch	; bb6c  .|<<|.T.T.l.....
	defb 00fh,010h,023h,04fh,09fh,09fh,0beh,0bch,0bch,0beh,09fh,09fh,04fh,023h,010h,00fh	; bb7c  ..#O........O#..
	defb 0f0h,008h,0c4h,0f2h,0f9h,0f9h,07dh,03dh,03dh,07dh,0f9h,0f9h,0f2h,0c4h,008h,0f0h	; bb8c  ......}==}......
	defb 007h,01fh,03fh,076h,075h,0f5h,0f5h,0edh,0ebh,0ebh,0ebh,06ch,07fh,03fh,01fh,007h	; bb9c  ..?vu......l.?..
	defb 0e0h,0f8h,0fch,07eh,0beh,0bfh,0bfh,07fh,067h,05fh,05fh,0e6h,0feh,0fch,0f8h,0e0h	; bbac  ...~....g__.....
	defb 001h,002h,002h,002h,002h,002h,002h,002h,006h,00fh,00fh,00fh,00fh,00ch,00ch,007h	; bbbc  ................
	defb 080h,040h,0c0h,0c0h,040h,0c0h,040h,040h,060h,0f0h,0f0h,0f0h,0f0h,030h,030h,0e0h	; bbcc  .@..@.@@`....00.
	defb 001h,01ah,026h,026h,022h,012h,012h,012h,0c8h,0a8h,098h,040h,020h,020h,010h,01fh	; bbdc  ..&&"......@  ..
	defb 080h,058h,068h,06bh,06dh,06dh,06dh,04dh,001h,001h,001h,002h,002h,004h,004h,0fch	; bbec  .XhkmmmM........
	defb 001h,01bh,03fh,03fh,03fh,01fh,01fh,01fh,0cfh,0efh,0ffh,07fh,03fh,03fh,01fh,01fh	; bbfc  ..???.......??..
	defb 080h,0d8h,0f8h,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fch,0fch,0fch	; bc0c  ................
	defb 003h,034h,04ch,046h,026h,016h,016h,012h,068h,0b8h,098h,040h,020h,020h,010h,01fh	; bc1c  .4LF&...h..@  ..
	defb 040h,0ach,092h,0dah,0d9h,0d5h,0d4h,099h,001h,001h,001h,002h,002h,004h,004h,0fch	; bc2c  @...............
	defb 003h,037h,07fh,07fh,03fh,01fh,01fh,01fh,06fh,0ffh,0ffh,07fh,03fh,03fh,01fh,01fh	; bc3c  .7..?...o...??..
	defb 040h,0ech,0feh,0feh,0ffh,0f7h,0f7h,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fch,0fch,0fch	; bc4c  @...............
	defb 000h,000h,003h,01ch,022h,032h,032h,012h,072h,090h,090h,090h,040h,040h,020h,01fh	; bc5c  ...."22.r...@@ .
	defb 000h,000h,080h,070h,04eh,049h,069h,06dh,06dh,001h,001h,001h,002h,002h,004h,0fch	; bc6c  ...pNIimm.......
	defb 000h,000h,003h,01fh,03fh,03fh,03fh,01fh,07fh,0ffh,0ffh,0ffh,07fh,07fh,03fh,01fh	; bc7c  ....???.......?.
	defb 000h,000h,080h,0f0h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0fch,0fch	; bc8c  ................
	defb 01fh,03fh,07fh,07fh,07fh,07eh,07ch,07dh,07dh,07dh,07ch,07eh,07fh,07fh,03fh,01fh	; bc9c  .?...~|}}}|~..?.
	defb 0fch,0feh,0ffh,0ffh,0ffh,01fh,000h,0ffh,0ffh,0ffh,01fh,03fh,0ffh,0ffh,0feh,0fch	; bcac  ...........?....
	defb 01fh,03fh,07fh,07fh,07fh,07fh,07eh,07eh,07eh,07fh,07fh,07fh,07fh,07fh,07eh,07eh	; bcbc  .?....~~~.....~~
	defb 0fch,0feh,0ffh,0ffh,0ffh,07fh,03fh,03fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,03fh	; bccc  ......???.....??
	defb 07eh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07eh,07eh,07eh	; bcdc  ~............~~~
	defb 03fh,03fh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03fh	; bcec  ??.............?
	defb 0fch,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0f7h,0f7h,0f3h,0f3h,0f3h	; bcfc  ................
	defb 077h,0efh,0dfh,0dfh,0dfh,0dfh,0deh,0deh,0deh,0dfh,0dfh,0dfh,0dfh,09fh,09fh,09eh	; bd0c  w...............
	defb 0f8h,0fch,0fdh,0fbh,0fbh,03bh,01bh,01dh,01eh,0feh,0fch,0fbh,0fbh,0fbh,0fbh,00bh	; bd1c  .....;..........
	defb 07dh,0fdh,0fdh,0fdh,0fdh,0e0h,0fch,0feh,0ffh,07fh,00fh,0ffh,0ffh,0ffh,0feh,0fch	; bd2c  }...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,01fh,01fh,01fh,01fh,09fh,09fh,09fh,09fh,01fh,01fh,01fh	; bd3c  ................
	defb 0bfh,0bfh,0bfh,0bfh,0bfh,03eh,03fh,03fh,03fh,03fh,03eh,03fh,03fh,03fh,03fh,03fh	; bd4c  .....>????>?????
	defb 0f7h,0f7h,0f7h,0f7h,0f7h,007h,0f7h,0f7h,0f7h,0f7h,007h,0f7h,0f7h,0f7h,0f7h,0f7h	; bd5c  ................
	defb 0fch,0feh,0ffh,08fh,087h,087h,08fh,0ffh,0feh,0fch,0fch,0beh,09fh,08fh,08fh,08fh	; bd6c  ................
	defb 000h,000h,000h,003h,03fh,07fh,0ffh,03fh,00fh,007h,001h,000h,000h,000h,000h,000h	; bd7c  ....?..?........
	defb 000h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,003h,000h,000h,000h	; bd8c  ..?.............
	defb 000h,038h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,000h,000h,000h	; bd9c  .8..............
	defb 000h,000h,000h,0c0h,0f0h,0fch,0feh,0ffh,0fch,0f8h,0f0h,000h,000h,000h,000h,000h	; bdac  ................

; ----------------------------------------------------------------------
; DATOS guion_avion: El avion
;   0xbdbc..0xbe0e  (82 bytes)
DATA_guion_avion:
	defb 0c8h,000h,000h,0b7h,090h,007h,0c9h,000h,090h,0b8h,0c0h,00fh,0ceh,010h,048h,0a0h	; bdbc  ..............H.
	defb 048h,00eh,0ceh,058h,046h,058h,020h,00eh,0cbh,058h,048h,010h,00eh,0cah,058h,047h	; bdcc  H..XFX ..XH...XG
	defb 00eh,0cbh,02ch,04eh,005h,001h,0cah,02ch,04eh,001h,0cbh,084h,04eh,005h,001h,0cah	; bddc  ..,N...,N...N...
	defb 084h,04eh,001h,0ceh,028h,060h,008h,088h,00eh,0ceh,040h,060h,030h,088h,00eh,0ceh	; bdec  .N..(`....@`0...
	defb 058h,060h,05ch,088h,00eh,0ceh,070h,060h,080h,088h,00eh,0ceh,088h,060h,0a8h,088h	; bdfc  X`\...p`.....`..
	defb 00eh,0ffh	; be0c

; ----------------------------------------------------------------------
; DATOS guion_carretera: La carretera del aeropuerto
;   0xbe0e..0xbe65  (87 bytes)
DATA_guion_carretera:
	defb 0c8h,000h,058h,0b8h,0c0h,00ch,0c9h,000h,000h,0b8h,0c0h,00eh,0ceh,000h,098h,058h	; be0e  ..X............X
	defb 058h,00eh,0ceh,060h,058h,0b8h,098h,00eh,0ceh,058h,058h,060h,058h,00eh,0cah,058h	; be1e  X..`X....XX`X..X
	defb 0aah,00eh,0c8h,048h,080h,070h,087h,009h,0ceh,048h,080h,050h,078h,009h,0ceh,050h	; be2e  ...H.p...H.Px..P
	defb 078h,068h,078h,009h,0ceh,068h,078h,070h,080h,009h,0cah,058h,07ch,009h,0c8h,04ah	; be3e  xhx..hxp...X|..J
	defb 088h,052h,090h,001h,0c8h,066h,088h,06eh,090h,001h,0ceh,008h,038h,018h,040h,00eh	; be4e  .R...f.n....8.@.
	defb 0ceh,015h,03eh,018h,039h,00eh,0ffh	; be5e

; ----------------------------------------------------------------------
; DATOS guion_caja_fuerte: La caja fuerte
;   0xbe65..0xbecb  (102 bytes)
DATA_guion_caja_fuerte:
	defb 0c9h,000h,000h,0b8h,0c0h,001h,0ceh,018h,018h,018h,0a8h,001h,0ceh,000h,000h,018h	; be65  ................
	defb 018h,001h,0ceh,018h,0a8h,000h,0c0h,001h,0cah,00ah,064h,001h,0ceh,0b8h,000h,0a0h	; be75  ..........d.....
	defb 018h,001h,0ceh,0a0h,018h,0a0h,0a8h,001h,0ceh,0a0h,0a8h,0b8h,0c0h,001h,0cah,0aeh	; be85  ................
	defb 064h,001h,0ceh,018h,018h,0a0h,018h,001h,0ceh,018h,0a8h,0a0h,0a8h,001h,0cbh,05ch	; be95  d..............\
	defb 060h,040h,00ah,0cah,05ch,060h,00ah,0cbh,05ch,060h,030h,001h,0cbh,05ch,060h,020h	; bea5  `@..\`..\`0..\` 
	defb 001h,0cbh,05ch,060h,010h,00fh,0cbh,05ch,060h,00ch,00fh,0cah,06ah,060h,00fh,0c8h	; beb5  ..\`...\`...j`..
	defb 059h,05bh,060h,065h,005h,0ffh	; bec5

; ----------------------------------------------------------------------
; DATOS guion_pasillo: El pasillo
;   0xbecb..0xbf04  (57 bytes)
DATA_guion_pasillo:
	defb 0c9h,000h,000h,0b8h,0c0h,00ch,0ceh,000h,000h,02fh,020h,00ch,0ceh,02fh,020h,02fh	; becb  ........./ ../ /
	defb 0a0h,00ch,0ceh,02fh,0a0h,000h,0c0h,00ch,0cah,00ah,064h,00ch,0ceh,0b8h,000h,088h	; bedb  .../......d.....
	defb 020h,00ch,0ceh,088h,020h,088h,0a0h,00ch,0ceh,088h,0a0h,0b8h,0c0h,00ch,0cah,096h	; beeb   ... ...........
	defb 064h,00ch,0c8h,030h,030h,087h,090h,00eh,0ffh	; befb  d..00....

; ----------------------------------------------------------------------
; DATOS guion_calabozo: El calabozo
;   0xbf04..0xbf3d  (57 bytes)
DATA_guion_calabozo:
	defb 0c9h,000h,000h,0b8h,0c0h,001h,0ceh,000h,000h,018h,018h,001h,0ceh,018h,018h,018h	; bf04  ................
	defb 0a8h,001h,0ceh,018h,0a8h,000h,0c0h,001h,0cah,00ah,064h,001h,0ceh,0b8h,000h,0a0h	; bf14  ..........d.....
	defb 018h,001h,0ceh,0a0h,018h,0a0h,0a8h,001h,0ceh,0a0h,0a8h,0b8h,0c0h,001h,0cah,0aah	; bf24  ................
	defb 064h,001h,0c8h,018h,018h,0a0h,0a8h,00ch,0ffh	; bf34  d........

; ----------------------------------------------------------------------
; DATOS guion_coche_de_cerca: El coche, de cerca
;   0xbf3d..0xbf7c  (63 bytes)
DATA_guion_coche_de_cerca:
	defb 0c8h,000h,038h,0b8h,080h,009h,0ceh,008h,038h,020h,000h,009h,0ceh,020h,000h,018h	; bf3d  ..8.....8 ... ..
	defb 000h,009h,0ceh,018h,000h,000h,038h,009h,0cah,018h,008h,009h,0ceh,028h,038h,030h	; bf4d  ......8......(80
	defb 038h,001h,0ceh,030h,038h,028h,020h,001h,0ceh,028h,020h,020h,020h,001h,0ceh,020h	; bf5d  8..08( ..(   .. 
	defb 020h,028h,038h,001h,0cah,025h,024h,001h,0c8h,000h,080h,0b8h,0c0h,005h,0ffh	; bf6d   (8..%$........

; ----------------------------------------------------------------------
; DATOS guion_billete: El billete de avion
;   0xbf7c..0xbf89  (13 bytes)
DATA_guion_billete:
	defb 0c9h,000h,000h,0b8h,0c0h,001h,0c8h,008h,008h,070h,0b8h,009h,0ffh	; bf7c  .........p...

; ----------------------------------------------------------------------
; DATOS hueco_1: Relleno
;   0xbf89..0xbf90  (7 bytes)
DATA_hueco_1:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bf89

; ----------------------------------------------------------------------
; DATOS firma: "ASCII-MSX". No la lee nadie
;   0xbf90..0xbf99  (9 bytes)
DATA_firma:
	defb 041h,053h,043h,049h,049h,02dh,04dh,053h,058h	; bf90  ASCII-MSX

; ----------------------------------------------------------------------
; DATOS hueco_2: Restos y relleno
;   0xbf99..0xc000  (103 bytes)
DATA_hueco_2:
	defb 011h,04dh,00bh,000h,00dh,000h,030h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf99  .M....0.........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfa9  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfb9  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfc9  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfd9  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfe9  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bff9
