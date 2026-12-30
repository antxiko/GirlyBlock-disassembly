; ==========================================================================
; GIRLY BLOCK - MSX2 (The Links) - banco 6: el mapa y las fotos del taller
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS mapa: 144 filas de 32 casillas. De 0xC0 a 0xDF, el numero de la puerta
;   0x8000..0x9200  (4608 bytes)
DATA_mapa:
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,028h,0dfh,089h,08ah,08bh,08ch,08dh,02ch,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 8000  ????????????(......,????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,08eh,08fh,090h,091h,092h,093h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 8020  ????????????)......-????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,094h,095h,096h,097h,098h,099h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 8040  ????????????)......-????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,09ah,09bh,09ch,09dh,09eh,09fh,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 8060  ????????????)......-????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,0a0h,0a1h,0a2h,0a3h,0a4h,0a5h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 8080  ????????????)......-????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,02ah,0a6h,0a7h,0a8h,0a9h,0aah,0abh,02eh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 80a0  ????????????*.......????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 80c0  ????????????+40..15/????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 80e0  ??????????????)..-??????????????
	defb 03fh,03fh,028h,0dch,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0ddh,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0deh,065h,066h,067h,068h,069h,02ch,03fh,03fh	; 8100  ??(.ABCDE,??(.ABCDE,??(.efghi,??
	defb 03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,06ah,06bh,06ch,06dh,06eh,06fh,02dh,03fh,03fh	; 8120  ??)FGHIJK.??*FGHIJK.??*jklmno-??
	defb 03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,070h,071h,072h,073h,074h,075h,02dh,03fh,03fh	; 8140  ??)LMNOPQ....LMNOPQ....pqrstu-??
	defb 03fh,03fh,029h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,076h,077h,078h,079h,07ah,07bh,02dh,03fh,03fh	; 8160  ??)RSTUVW....RSTUVW....vwxyz{-??
	defb 03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,07ch,07dh,07eh,07fh,080h,081h,02dh,03fh,03fh	; 8180  ??)XYZ[\]3662XYZ[\]3662|}~...-??
	defb 03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,082h,083h,084h,085h,086h,087h,02eh,03fh,03fh	; 81a0  ??*^_`abc.??*^_`abc.??*.......??
	defb 03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh	; 81c0  ??+40..15/??+40..15/??+40..15/??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 81e0  ????)..-??????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,028h,0dah,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0dbh,041h,042h,043h,044h,045h,02ch,03fh,03fh	; 8200  ????)..-????(.ABCDE,??(.ABCDE,??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,046h,047h,048h,049h,04ah,04bh,02dh,03fh,03fh	; 8220  ????)..-????)FGHIJK.??*FGHIJK-??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh	; 8240  ????)..-????)LMNOPQ....LMNOPQ-??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,029h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh	; 8260  ????)..-????)RSTUVW....RSTUVW-??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh	; 8280  ????)..-????)XYZ[\]3662XYZ[\]-??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh	; 82a0  ????)..-????*^_`abc.??*^_`abc.??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh	; 82c0  ????)..-????+40..15/??+40..15/??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 82e0  ????)..-??????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,028h,0d8h,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0d9h,041h,042h,043h,044h,045h,02ch,03fh,03fh	; 8300  ????)..-????(.ABCDE,??(.ABCDE,??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,046h,047h,048h,049h,04ah,04bh,02dh,03fh,03fh	; 8320  ????)..-????)FGHIJK.??*FGHIJK-??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh	; 8340  ????)..-????)LMNOPQ....LMNOPQ-??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,029h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh	; 8360  ????)..-????)RSTUVW....RSTUVW-??
	defb 03fh,03fh,028h,0d7h,041h,042h,043h,044h,045h,02ch,03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh	; 8380  ??(.ABCDE,??)XYZ[\]3662XYZ[\]-??
	defb 03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02dh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh	; 83a0  ??)FGHIJK-??*^_`abc.??*^_`abc.??
	defb 03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh	; 83c0  ??)LMNOPQ-??+40..15/??+40..15/??
	defb 03fh,03fh,029h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 83e0  ??)RSTUVW-????)..-??????)..-????
	defb 03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,028h,0d6h,041h,042h,043h,044h,045h,02ch,03fh,03fh	; 8400  ??)XYZ[\]-????)..-????(.ABCDE,??
	defb 03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02dh,03fh,03fh	; 8420  ??*^_`abc.????)..-????)FGHIJK-??
	defb 03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh	; 8440  ??+40..15/????)..-????)LMNOPQ-??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,029h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh	; 8460  ????)..-??????)..-????)RSTUVW-??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh	; 8480  ????)..-??????)..-????)XYZ[\]-??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh	; 84a0  ????)..-??????)..-????*^_`abc.??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh	; 84c0  ????)..-??????)..-????+40..15/??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 84e0  ????)..-??????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,028h,0d4h,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0d5h,065h,066h,067h,068h,069h,02ch,03fh,03fh	; 8500  ????)..-????(.ABCDE,??(.efghi,??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,02ah,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,06ah,06bh,06ch,06dh,06eh,06fh,02dh,03fh,03fh	; 8520  ????)..-????*FGHIJK.??*jklmno-??
	defb 03fh,03fh,03fh,03fh,029h,000h,011h,004h,005h,004h,005h,004h,005h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,070h,071h,072h,073h,074h,075h,02dh,03fh,03fh	; 8540  ????)........LMNOPQ....pqrstu-??
	defb 03fh,03fh,03fh,03fh,029h,002h,00bh,006h,007h,006h,007h,006h,007h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,076h,077h,078h,079h,07ah,07bh,02dh,03fh,03fh	; 8560  ????)........RSTUVW....vwxyz{-??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,033h,036h,036h,036h,036h,032h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,07ch,07dh,07eh,07fh,080h,081h,02dh,03fh,03fh	; 8580  ????)..366662XYZ[\]3662|}~...-??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,082h,083h,084h,085h,086h,087h,02eh,03fh,03fh	; 85a0  ????)..-????*^_`abc.??*.......??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,036h,036h,036h,036h,036h,02fh,03fh,03fh	; 85c0  ????)..-????+40..15/??+466666/??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 85e0  ????)..-??????)..-??????????????
	defb 03fh,03fh,028h,0d2h,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0d3h,041h,042h,043h,044h,045h,02ch,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 8600  ??(.ABCDE,??(.ABCDE,????????????
	defb 03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 8620  ??)FGHIJK.??*FGHIJK.????????????
	defb 03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,004h,005h,004h,00dh,02ch,03fh,03fh,03fh,03fh	; 8640  ??)LMNOPQ....LMNOPQ........,????
	defb 03fh,03fh,029h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,006h,007h,00eh,00fh,02dh,03fh,03fh,03fh,03fh	; 8660  ??)RSTUVW....RSTUVW........-????
	defb 03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,036h,036h,032h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8680  ??)XYZ[\]3662XYZ[\]366662..-????
	defb 03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,03fh,03fh,02ah,002h,003h,02dh,03fh,03fh,03fh,03fh	; 86a0  ??*^_`abc.??*^_`abc.????*..-????
	defb 03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 86c0  ??+40..15/??+40..15/????)..-????
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 86e0  ????)..-??????)..-??????)..-????
	defb 03fh,03fh,028h,0d0h,065h,066h,067h,068h,069h,02ch,03fh,03fh,028h,0d1h,041h,042h,043h,044h,045h,02ch,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8700  ??(.efghi,??(.ABCDE,????)..-????
	defb 03fh,03fh,029h,06ah,06bh,06ch,06dh,06eh,06fh,02eh,03fh,03fh,02ah,046h,047h,048h,049h,04ah,04bh,02dh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8720  ??)jklmno.??*FGHIJK-????)..-????
	defb 03fh,03fh,029h,070h,071h,072h,073h,074h,075h,004h,005h,004h,005h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8740  ??)pqrstu....LMNOPQ-????)..-????
	defb 03fh,03fh,029h,076h,077h,078h,079h,07ah,07bh,006h,007h,006h,007h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8760  ??)vwxyz{....RSTUVW-????)..-????
	defb 03fh,03fh,029h,07ch,07dh,07eh,07fh,080h,081h,033h,036h,036h,032h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8780  ??)|}~...3662XYZ[\]-????)..-????
	defb 03fh,03fh,02ah,082h,083h,084h,085h,086h,087h,02eh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 87a0  ??*.......??*^_`abc.????)..-????
	defb 03fh,03fh,02bh,034h,036h,036h,036h,036h,036h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 87c0  ??+466666/??+40..15/????)..-????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 87e0  ??????????????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,028h,0ceh,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0cfh,065h,066h,067h,068h,069h,02ch,03fh,03fh	; 8800  ????????????(.ABCDE,??(.efghi,??
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02dh,03fh,03fh,029h,06ah,06bh,06ch,06dh,06eh,06fh,02dh,03fh,03fh	; 8820  ????????????)FGHIJK-??)jklmno-??
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh,029h,070h,071h,072h,073h,074h,075h,02dh,03fh,03fh	; 8840  ????????????)LMNOPQ-??)pqrstu-??
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh,029h,076h,077h,078h,079h,07ah,07bh,02dh,03fh,03fh	; 8860  ????????????)RSTUVW-??)vwxyz{-??
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh,029h,07ch,07dh,07eh,07fh,080h,081h,02dh,03fh,03fh	; 8880  ????????????)XYZ[\]-??)|}~...-??
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,082h,083h,084h,085h,086h,087h,02eh,03fh,03fh	; 88a0  ????????????*^_`abc.??*.......??
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh	; 88c0  ????????????+40..15/??+40..15/??
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 88e0  ??????????????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8900  ??????????????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8920  ??????????????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8940  ??????????????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8960  ??????????????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8980  ??????????????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 89a0  ??????????????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 89c0  ??????????????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 89e0  ??????????????)..-??????)..-????
	defb 03fh,03fh,028h,0cch,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0cdh,065h,066h,067h,068h,069h,02ch,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8a00  ??(.ABCDE,??(.efghi,????)..-????
	defb 03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,06ah,06bh,06ch,06dh,06eh,06fh,02eh,03fh,03fh,03fh,03fh,02ah,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8a20  ??)FGHIJK.??*jklmno.????*..-????
	defb 03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,070h,071h,072h,073h,074h,075h,004h,005h,004h,005h,004h,005h,014h,001h,02dh,03fh,03fh,03fh,03fh	; 8a40  ??)LMNOPQ....pqrstu........-????
	defb 03fh,03fh,029h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,076h,077h,078h,079h,07ah,07bh,006h,007h,006h,007h,006h,007h,00eh,003h,02dh,03fh,03fh,03fh,03fh	; 8a60  ??)RSTUVW....vwxyz{........-????
	defb 03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,07ch,07dh,07eh,07fh,080h,081h,033h,036h,036h,036h,036h,032h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8a80  ??)XYZ[\]3662|}~...366662..-????
	defb 03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,082h,083h,084h,085h,086h,087h,02eh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8aa0  ??*^_`abc.??*.......????)..-????
	defb 03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8ac0  ??+40..15/??+40..15/????)..-????
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8ae0  ????)..-??????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,028h,0cbh,041h,042h,043h,044h,045h,02ch,03fh,03fh	; 8b00  ????)..-??????)..-????(.ABCDE,??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02dh,03fh,03fh	; 8b20  ????)..-??????)..-????)FGHIJK-??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh	; 8b40  ????)..-??????)..-????)LMNOPQ-??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,029h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh	; 8b60  ????)..-??????)..-????)RSTUVW-??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh	; 8b80  ????)..-??????)..-????)XYZ[\]-??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh	; 8ba0  ????)..-??????)..-????*^_`abc.??
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh	; 8bc0  ????)..-??????)..-????+40..15/??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8be0  ????)..-??????)..-??????)..-????
	defb 03fh,03fh,028h,0c9h,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0cah,041h,042h,043h,044h,045h,02ch,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8c00  ??(.ABCDE,??(.ABCDE,????)..-????
	defb 03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,046h,047h,048h,049h,04ah,04bh,02dh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8c20  ??)FGHIJK.??*FGHIJK-????)..-????
	defb 03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8c40  ??)LMNOPQ....LMNOPQ-????)..-????
	defb 03fh,03fh,029h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8c60  ??)RSTUVW....RSTUVW-????)..-????
	defb 03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh,028h,0c8h,041h,042h,043h,044h,045h,02ch,03fh,03fh	; 8c80  ??)XYZ[\]3662XYZ[\]-??(.ABCDE,??
	defb 03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,029h,06ah,047h,048h,049h,04ah,04bh,02dh,03fh,03fh	; 8ca0  ??*^_`abc.??*^_`abc.??)jGHIJK-??
	defb 03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,036h,036h,036h,036h,036h,02fh,03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh	; 8cc0  ??+40..15/??+466666/??)LMNOPQ-??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh	; 8ce0  ????)..-??????????????)RSTUVW-??
	defb 03fh,03fh,028h,0c7h,041h,042h,043h,044h,045h,02ch,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh	; 8d00  ??(.ABCDE,????????????)XYZ[\]-??
	defb 03fh,03fh,029h,06ah,047h,048h,049h,04ah,04bh,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh	; 8d20  ??)jGHIJK-????????????*^_`abc.??
	defb 03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh	; 8d40  ??)LMNOPQ-????????????+40..15/??
	defb 03fh,03fh,029h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8d60  ??)RSTUVW-??????????????)..-????
	defb 03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8d80  ??)XYZ[\]-??????????????)..-????
	defb 03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8da0  ??*^_`abc.??????????????)..-????
	defb 03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8dc0  ??+40..15/??????????????)..-????
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8de0  ????)..-????????????????)..-????
	defb 03fh,03fh,028h,0c4h,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0c5h,065h,066h,067h,068h,069h,02ch,03fh,03fh,028h,0c6h,041h,042h,043h,044h,045h,02ch,03fh,03fh	; 8e00  ??(.ABCDE,??(.efghi,??(.ABCDE,??
	defb 03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,06ah,06bh,06ch,06dh,06eh,06fh,02eh,03fh,03fh,02ah,06ah,047h,048h,049h,04ah,04bh,02dh,03fh,03fh	; 8e20  ??)FGHIJK.??*jklmno.??*jGHIJK-??
	defb 03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,070h,071h,072h,073h,074h,075h,004h,005h,004h,005h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh	; 8e40  ??)LMNOPQ....pqrstu....LMNOPQ-??
	defb 03fh,03fh,029h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,076h,077h,078h,079h,07ah,07bh,006h,007h,006h,007h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh	; 8e60  ??)RSTUVW....vwxyz{....RSTUVW-??
	defb 03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,07ch,07dh,07eh,07fh,080h,081h,033h,036h,036h,032h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh	; 8e80  ??)XYZ[\]3662|}~...3662XYZ[\]-??
	defb 03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,082h,083h,084h,085h,086h,087h,02eh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh	; 8ea0  ??*^_`abc.??*.......??*^_`abc.??
	defb 03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh	; 8ec0  ??+40..15/??+40..15/??+40..15/??
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8ee0  ????)..-??????)..-??????)..-????
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,028h,0c3h,041h,042h,043h,044h,045h,02ch,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8f00  ????)..-????(.ABCDE,????)..-????
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02dh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8f20  ????)..-????)FGHIJK-????)..-????
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8f40  ????)..-????)LMNOPQ-????)..-????
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,029h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8f60  ????)..-????)RSTUVW-????)..-????
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8f80  ????)..-????)XYZ[\]-????)..-????
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8fa0  ????)..-????*^_`abc.????)..-????
	defb 03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh	; 8fc0  ????)..-????+40..15/????)..-????
	defb 03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh	; 8fe0  ????)..-??????)..-??????)..-????
	defb 03fh,03fh,028h,0c0h,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0c1h,041h,042h,043h,044h,045h,02ch,03fh,03fh,028h,0c2h,041h,042h,043h,044h,045h,02ch,03fh,03fh	; 9000  ??(.ABCDE,??(.ABCDE,??(.ABCDE,??
	defb 03fh,03fh,029h,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,046h,047h,048h,049h,04ah,04bh,02eh,03fh,03fh,02ah,046h,047h,048h,049h,04ah,04bh,02dh,03fh,03fh	; 9020  ??)FGHIJK.??*FGHIJK.??*FGHIJK-??
	defb 03fh,03fh,029h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,04ch,04dh,04eh,04fh,050h,051h,004h,005h,004h,005h,04ch,04dh,04eh,04fh,050h,051h,02dh,03fh,03fh	; 9040  ??)LMNOPQ....LMNOPQ....LMNOPQ-??
	defb 03fh,03fh,029h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,052h,053h,054h,055h,056h,057h,006h,007h,006h,007h,052h,053h,054h,055h,056h,057h,02dh,03fh,03fh	; 9060  ??)RSTUVW....RSTUVW....RSTUVW-??
	defb 03fh,03fh,029h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,058h,059h,05ah,05bh,05ch,05dh,033h,036h,036h,032h,058h,059h,05ah,05bh,05ch,05dh,02dh,03fh,03fh	; 9080  ??)XYZ[\]3662XYZ[\]3662XYZ[\]-??
	defb 03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh,02ah,05eh,05fh,060h,061h,062h,063h,02eh,03fh,03fh	; 90a0  ??*^_`abc.??*^_`abc.??*^_`abc.??
	defb 03fh,03fh,02bh,034h,036h,036h,036h,036h,036h,02fh,03fh,03fh,02bh,034h,030h,000h,001h,031h,035h,02fh,03fh,03fh,02bh,034h,036h,036h,036h,036h,036h,02fh,03fh,03fh	; 90c0  ??+466666/??+40..15/??+466666/??
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 90e0  ??????????????)..-??????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 9100  ??????????????)..-??????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 9120  ??????????????)..-??????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 9140  ??????????????)..-??????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 9160  ??????????????)..-??????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 9180  ??????????????)..-??????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 91a0  ??????????????)..-??????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,000h,001h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 91c0  ??????????????)..-??????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,029h,002h,003h,02dh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 91e0  ??????????????)..-??????????????

; ----------------------------------------------------------------------
; DATOS casillas_del_mapa: 172 casillas de 8x8
;   0x9200..0xa780  (5504 bytes)
DATA_casillas_del_mapa:
	defb 044h,044h,044h,044h,044h,044h,055h,055h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h	; 9200  DDDDDDUUDDdDDDdDDDdDDDdDDDdDDDdD
	defb 044h,044h,044h,044h,055h,055h,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h	; 9220  DDDDUUDDDODDDODDDODDDODDDODDDODD
	defb 044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,06fh,0ffh,044h,044h,044h,044h	; 9240  DDdDDDdDDDdDDDdDDDdDDDdDDDo.DDDD
	defb 044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,0ffh,0ffh,044h,044h,044h,044h,044h,044h	; 9260  DODDDODDDODDDODDDODDDODD..DDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,045h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; 9280  DDDDDDDDDDDDDDDDEUUUFDDDFDDDFDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,055h,055h,055h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h	; 92a0  DDDDDDDDDDDDDDDDUUU.DDD.DDD.DDD.
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,0ffh,0ffh,0ffh,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 92c0  FDDDFDDDFDDDF...DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,0ffh,0ffh,0ffh,0f4h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 92e0  DDD.DDD.DDD.....DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,055h,055h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h	; 9300  DDDDDDDDDDDDDDDDDDUUDDdDDDdDDDdD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,055h,055h,055h,054h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h	; 9320  DDDDDDDDDDDDDDDDUUUTDDD.DDD.DDD.
	defb 044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,06fh,0ffh,044h,044h,044h,044h	; 9340  DDdDDDdDDDdDDDdDDDdDDDdDDDo.DDDD
	defb 044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,04fh,0ffh,0f4h,044h,04fh,044h,044h,044h,04fh,044h,044h,0ffh,0ffh,044h,044h,044h,044h,044h,044h	; 9360  DDD.DDD.DDD.DO..DODDDODD..DDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,045h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; 9380  DDDDDDDDDDDDDDDDEUUUFDDDFDDDFDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,055h,055h,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h	; 93a0  DDDDDDDDDDDDDDDDUUDDDODDDODDDODD
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,04fh,0ffh,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,06fh,0ffh,044h,044h,044h,044h	; 93c0  FDDDFDDDFDDDO.dDDDdDDDdDDDo.DDDD
	defb 044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,0ffh,0ffh,044h,044h,044h,044h,044h,044h	; 93e0  DODDDODDDODDDODDDODDDODD..DDDDDD
	defb 044h,044h,044h,044h,044h,044h,055h,055h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h	; 9400  DDDDDDUUDDdDDDdDDDdDDDdDDDdDDDdD
	defb 044h,044h,044h,044h,055h,055h,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,045h,055h,054h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h	; 9420  DDDDUUDDDODDDODDDEUTDDD.DDD.DDD.
	defb 044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,06fh,0ffh,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 9440  DDdDDDdDDDdDDDo.DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,0ffh,0ffh,0ffh,0f4h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 9460  DDD.DDD.DDD.....DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,065h,055h,044h,044h,064h,044h,044h,044h,064h,044h,045h,055h,054h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; 9480  DDDDDDeUDDdDDDdDEUTDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,055h,055h,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h	; 94a0  DDDDUUDDDODDDODDDODDDODDDODDDODD
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,0ffh,0ffh,0ffh,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 94c0  FDDDFDDDFDDDF...DDDDDDDDDDDDDDDD
	defb 044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,0ffh,0ffh,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 94e0  DODDDODDDODD..DDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,055h,055h,044h,044h,064h,044h,044h,044h,064h,044h,045h,055h,064h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; 9500  DDDDDDUUDDdDDDdDEUdDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,055h,055h,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h	; 9520  DDDDUUDDDODDDODDDODDDODDDODDDODD
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,04fh,0ffh,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,06fh,0ffh,044h,044h,044h,044h	; 9540  FDDDFDDDFDDDO.dDDDdDDDdDDDo.DDDD
	defb 044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,0ffh,0ffh,044h,044h,044h,044h,044h,044h	; 9560  DODDDODDDODDDODDDODDDODD..DDDDDD
	defb 044h,044h,044h,044h,044h,044h,055h,055h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h	; 9580  DDDDDDUUDDdDDDdDDDdDDDdDDDdDDDdD
	defb 044h,044h,044h,044h,055h,055h,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,055h,054h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h	; 95a0  DDDDUUDDDODDDODDDOUTDDD.DDD.DDD.
	defb 044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,06fh,0ffh,044h,044h,044h,044h	; 95c0  DDdDDDdDDDdDDDdDDDdDDDdDDDo.DDDD
	defb 044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,04fh,0ffh,0f4h,044h,04fh,044h,044h,044h,04fh,044h,044h,0ffh,0ffh,044h,044h,044h,044h,044h,044h	; 95e0  DDD.DDD.DDD.DO..DODDDODD..DDDDDD
	defb 044h,044h,044h,044h,044h,044h,055h,055h,044h,044h,064h,044h,044h,044h,064h,044h,045h,055h,064h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; 9600  DDDDDDUUDDdDDDdDEUdDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,055h,05fh,044h,044h,044h,04fh,044h,044h,044h,04fh,044h,044h,044h,04fh,055h,054h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h	; 9620  DDDDU_DDDODDDODDDOUTDDD.DDD.DDD.
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,0ffh,0ffh,0ffh,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 9640  FDDDFDDDFDDDF...DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,0ffh,0ffh,0ffh,0f4h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 9660  DDD.DDD.DDD.....DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,045h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; 9680  DDDDDDDDDDDDDDDDEUUUFDDDFDDDFDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,055h,055h,055h,054h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h	; 96a0  DDDDDDDDDDDDDDDDUUUTDDD.DDD.DDD.
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,0ffh,064h,044h,044h,044h,064h,044h,044h,044h,064h,044h,044h,044h,06fh,0ffh,044h,044h,044h,044h	; 96c0  FDDDFDDDFDDDF.dDDDdDDDdDDDo.DDDD
	defb 044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,04fh,0ffh,0f4h,044h,04fh,044h,044h,044h,04fh,044h,044h,0ffh,0ffh,044h,044h,044h,044h,044h,044h	; 96e0  DDD.DDD.DDD.DO..DODDDODD..DDDDDD
	defb 0eah,0eah,0eeh,0eeh,0eah,0aeh,0aah,0efh,0eeh,0eeh,0eeh,0ffh,0eah,0eeh,0efh,0ffh,0eeh,0eeh,0ffh,0ffh,0eeh,0efh,0ffh,0ffh,0eeh,0ffh,0ffh,0ffh,0eeh,0ffh,0ffh,0ffh	; 9700  ................................
	defb 0eeh,0ffh,0f4h,04fh,0eeh,0ffh,04fh,04fh,0eeh,0f4h,0ffh,04fh,0eeh,04fh,0ffh,04fh,0eeh,0ffh,0f4h,04fh,0eeh,0ffh,04fh,04fh,0eeh,0f4h,0ffh,04fh,0eeh,04fh,0ffh,04fh	; 9720  ...O..OO...O.O.O...O..OO...O.O.O
	defb 0eeh,0ffh,0f4h,04fh,0eeh,0ffh,04fh,04fh,0eeh,0f4h,0ffh,04fh,0eeh,04fh,0ffh,04fh,0eeh,0ffh,0f4h,0ffh,0eeh,0ffh,04fh,0ffh,0eeh,0f4h,0ffh,0ffh,0eeh,04fh,0ffh,0ffh	; 9740  ...O..OO...O.O.O......O......O..
	defb 0eeh,0ffh,0ffh,0ffh,0eeh,0ffh,0ffh,0f5h,0eeh,0ffh,0ffh,055h,0eeh,0ffh,0f5h,055h,0eeh,0ffh,055h,055h,0eeh,0f5h,055h,055h,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 9760  ...........U...U..UU..UU........
	defb 0eeh,0eah,0eah,0aeh,06eh,0aeh,0aeh,0eeh,066h,0eeh,0eah,0aeh,066h,06eh,0eeh,0aeh,066h,066h,0eah,0aeh,066h,066h,06eh,0eeh,066h,066h,066h,0eeh,066h,066h,066h,0eeh	; 9780  ....n...f...fn..ff..ffn.fff.fff.
	defb 061h,016h,066h,0eeh,061h,061h,066h,0eeh,061h,066h,016h,0eeh,061h,066h,061h,0eeh,061h,016h,066h,0eeh,061h,061h,066h,0eeh,061h,066h,016h,0eeh,061h,066h,061h,0eeh	; 97a0  a.f.aaf.af..afa.a.f.aaf.af..afa.
	defb 061h,016h,066h,0eeh,061h,061h,066h,0eeh,061h,066h,016h,0eeh,061h,066h,061h,0eeh,066h,016h,066h,0eeh,066h,061h,066h,0eeh,066h,066h,016h,0eeh,066h,066h,061h,0eeh	; 97c0  a.f.aaf.af..afa.f.f.faf.ff..ffa.
	defb 066h,066h,066h,0eeh,056h,066h,066h,0eeh,055h,066h,066h,0eeh,055h,056h,066h,0eeh,055h,055h,066h,0eeh,055h,055h,056h,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 97e0  fff.Vff.Uff.UVf.UUf.UUV.........
	defb 055h,055h,055h,055h,055h,055h,055h,05fh,055h,055h,055h,0ffh,055h,055h,05fh,0ffh,055h,055h,0ffh,0ffh,055h,05fh,0ffh,0ffh,0eeh,0ffh,0ffh,0ffh,0eeh,0ffh,0ffh,0ffh	; 9800  UUUUUUU_UUU.UU_.UU..U_..........
	defb 055h,055h,055h,055h,065h,055h,055h,055h,066h,055h,055h,055h,066h,065h,055h,055h,066h,066h,055h,055h,066h,066h,065h,055h,066h,066h,066h,0eeh,066h,066h,066h,0eeh	; 9820  UUUUeUUUfUUUfeUUffUUffeUfff.fff.
	defb 055h,055h,055h,055h,055h,055h,055h,05fh,055h,055h,055h,0ffh,055h,055h,05fh,0ffh,055h,055h,0ffh,0ffh,055h,05fh,0ffh,0ffh,0eeh,0ffh,0ffh,0ffh,0eeh,0ffh,0ffh,0ffh	; 9840  UUUUUUU_UUU.UU_.UU..U_..........
	defb 055h,055h,055h,055h,065h,055h,055h,056h,066h,055h,055h,056h,066h,065h,055h,056h,066h,066h,055h,056h,066h,066h,065h,056h,066h,066h,066h,0eeh,066h,066h,066h,0eeh	; 9860  UUUUeUUVfUUVfeUVffUVffeVfff.fff.
	defb 055h,055h,055h,055h,055h,056h,066h,066h,055h,056h,055h,056h,055h,056h,055h,056h,055h,056h,055h,056h,055h,056h,055h,056h,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 9880  UUUUUVffUVUVUVUVUVUVUVUV........
	defb 055h,055h,055h,055h,066h,066h,065h,055h,065h,055h,065h,055h,065h,055h,065h,055h,065h,055h,065h,055h,065h,055h,065h,055h,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 98a0  UUUUffeUeUeUeUeUeUeUeUeU........
	defb 055h,055h,055h,055h,066h,066h,066h,066h,055h,056h,055h,056h,055h,056h,055h,056h,055h,056h,055h,056h,055h,056h,055h,056h,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 98c0  UUUUffffUVUVUVUVUVUVUVUV........
	defb 0eeh,0eeh,0aeh,0eeh,0eah,0eah,0eeh,0eah,0aeh,0eah,0eah,0eah,0eeh,0eeh,0aeh,0aeh,0eah,0aeh,0eah,0eah,0eeh,0aah,0aeh,0aah,0aeh,0eah,0eeh,0aeh,0eeh,0aeh,0eah,0eah	; 98e0  ................................
	defb 0eeh,0eeh,0aeh,0eeh,0eah,0eah,0eeh,0eah,0aeh,0eah,0eah,0eah,0eeh,0eeh,0aeh,0aeh,0eah,0aeh,0eah,0eah,0eeh,0aah,0aeh,0aah,0aeh,0eah,0eeh,0aeh,0eeh,0aeh,0eah,0eah	; 9900  ................................
	defb 0eeh,0eeh,0aeh,0eeh,0eah,0eah,0eeh,0eah,0aeh,0eah,0eah,0eah,0eeh,0eeh,0aeh,0aeh,0eah,0aeh,0eah,0eah,0eeh,0aah,0aeh,0aah,0aeh,0eah,0eeh,0aeh,0eeh,0aeh,0eah,0eah	; 9920  ................................
	defb 0eeh,0eeh,0aeh,0eeh,0eah,0eah,0eeh,0eah,0aeh,0eah,0eah,0eah,0eeh,0eeh,0aeh,0aeh,0eah,0aeh,0eah,0eah,0eeh,0aah,0aeh,0aah,0aeh,0eah,0eeh,0aeh,0eeh,0aeh,0eah,0eah	; 9940  ................................
	defb 0eeh,0eeh,0aeh,0eeh,0eah,0eah,0eeh,0eah,0aeh,0eah,0eah,0eah,0eeh,0eeh,0aeh,0aeh,0eah,0aeh,0eah,0eah,0eeh,0aah,0aeh,0aah,0aeh,0eah,0eeh,0aeh,0eeh,0aeh,0eah,0eah	; 9960  ................................
	defb 0eeh,0eeh,0aeh,0eeh,0eah,0eah,0eeh,0eah,0aeh,0eah,0eah,0eah,0eeh,0eeh,0aeh,0aeh,0eah,0aeh,0eah,0eah,0eeh,0aah,0aeh,0aah,0aeh,0eah,0eeh,0aeh,0eeh,0aeh,0eah,0eah	; 9980  ................................
	defb 0eeh,0eeh,0aeh,0eeh,0eah,0eah,0eeh,0eah,0aeh,0eah,0eah,0eah,0eeh,0eeh,0aeh,0aeh,0eah,0aeh,0eah,0eah,0eeh,0aah,0aeh,0aah,0aeh,0eah,0eeh,0aeh,0eeh,0aeh,0eah,0eah	; 99a0  ................................
	defb 0eeh,0eeh,0aeh,0eeh,0eah,0eah,0eeh,0eah,0aeh,0eah,0eah,0eah,0eeh,0eeh,0aeh,0aeh,0eah,0aeh,0eah,0eah,0eeh,0aah,0aeh,0aah,0aeh,0eah,0eeh,0aeh,0eeh,0aeh,0eah,0eah	; 99c0  ................................
	defb 0eeh,0eeh,0aeh,0eeh,0eah,0eah,0eeh,0eah,0aeh,0eah,0eah,0eah,0eeh,0eeh,0aeh,0aeh,0eah,0aeh,0eah,0eah,0eeh,0aah,0aeh,0aah,0aeh,0eah,0eeh,0aeh,0eeh,0aeh,0eah,0eah	; 99e0  ................................
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; 9a00  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 9a20  DDDDUUUUDDDDDDDDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,04fh,0ffh,04fh,0ffh,0f1h,011h,0f1h,011h,01fh,0ffh	; 9a40  DDDDUUUUDDDDDDDDDDDDDDO.O.......
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,044h,044h,011h,011h,0ffh,0f4h,0f4h,0f1h,011h,01fh	; 9a60  DDDDUUUUDDDDDDDDDDDD..DD........
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,044h,044h,044h	; 9a80  DDDDUUUUDDDDDDDDDDDDDDDDDDDD.DDD
	defb 044h,044h,044h,044h,055h,055h,055h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h	; 9aa0  DDDDUUU.DDD.DDD.DDD.DDD.DDD.DDD.
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,04fh,046h,044h,044h,04fh,046h,044h,044h,0ffh	; 9ac0  FDDDFDDDFDDDFDDDFDDDFDDOFDDOFDD.
	defb 044h,044h,044h,0f1h,044h,044h,0ffh,01fh,044h,0ffh,011h,0ffh,04fh,0ffh,01fh,0ffh,0ffh,0f1h,0ffh,0f1h,0ffh,011h,0ffh,04fh,0f6h,018h,084h,0f4h,0f1h,088h,08fh,044h	; 9ae0  DDD.DD..D...O..........O.......D
	defb 011h,0ffh,0f1h,011h,0ffh,011h,011h,088h,0f1h,018h,0ffh,0ffh,011h,08fh,0f9h,099h,011h,088h,099h,099h,011h,088h,089h,099h,0f1h,011h,088h,088h,04fh,044h,011h,011h	; 9b00  ............................OD..
	defb 011h,014h,0ffh,011h,088h,011h,011h,04fh,099h,088h,081h,015h,099h,099h,098h,011h,099h,099h,088h,011h,099h,098h,088h,011h,088h,088h,011h,016h,011h,011h,056h,066h	; 9b20  .......O......................Vf
	defb 011h,0ffh,044h,044h,041h,011h,0f4h,044h,044h,015h,0ffh,044h,065h,041h,054h,0f5h,016h,055h,01fh,04fh,065h,065h,011h,0f4h,066h,051h,081h,045h,065h,061h,015h,05fh	; 9b40  ..DDA..DD..DeAT..U.Oee..fQ.Eea._
	defb 044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,0f5h,044h,044h,0f4h,0f5h,044h,044h,0f4h,04fh,054h,044h,0f4h	; 9b60  DDD.DDD.DDD.DDD.DDD..DD..DD.OTD.
	defb 046h,044h,044h,0ffh,046h,044h,041h,0f6h,046h,044h,0f1h,0f8h,046h,044h,0f1h,068h,046h,044h,0f5h,081h,046h,04fh,0ffh,018h,046h,04fh,0ffh,051h,046h,04fh,0ffh,0f5h	; 9b80  FDD.FDA.FD..FD.hFD..FO..FO.QFO..
	defb 068h,01fh,011h,04fh,018h,0f4h,041h,018h,011h,0ffh,044h,081h,01fh,0f4h,04fh,044h,08fh,04fh,044h,044h,0ffh,0f4h,0f4h,0f6h,0ffh,04fh,044h,046h,014h,0f4h,04fh,061h	; 9ba0  h..O..A...D...OD.ODD.....ODF..Oa
	defb 0f4h,045h,044h,045h,044h,0f4h,045h,044h,018h,081h,044h,045h,088h,081h,018h,018h,068h,011h,018h,018h,018h,01fh,0ffh,0f4h,018h,08fh,044h,054h,081h,01fh,044h,044h	; 9bc0  .EDED.ED..DE....h.........DT..DD
	defb 065h,065h,065h,065h,054h,056h,056h,056h,045h,065h,018h,011h,018h,081h,011h,081h,011h,018h,01fh,065h,05fh,05fh,055h,055h,045h,045h,045h,065h,044h,054h,055h,055h	; 9be0  eeeeTVVVEe.........e__UUEEEeDTUU
	defb 066h,018h,065h,044h,011h,011h,0f6h,054h,011h,088h,01fh,056h,056h,011h,081h,0f5h,056h,058h,081h,0f6h,065h,061h,018h,01fh,056h,056h,018h,01fh,065h,066h,081h,081h	; 9c00  f.eD...T...VV...VX..ea..VV..ef..
	defb 05fh,054h,044h,0f4h,04fh,015h,044h,0f4h,055h,015h,044h,0f4h,065h,014h,054h,0f4h,051h,0f4h,054h,0f4h,061h,044h,054h,0f4h,01fh,0f4h,055h,0f4h,01fh,046h,055h,0f4h	; 9c20  _TD.O.D.U.D.e.T.Q.T.aDT...U..FU.
	defb 046h,04fh,0ffh,0f4h,046h,04fh,0ffh,0ffh,046h,04fh,0ffh,0f4h,046h,04fh,0ffh,04fh,046h,04fh,0f4h,0f4h,046h,04fh,0ffh,04fh,046h,04fh,0f4h,0f4h,046h,044h,0ffh,04fh	; 9c40  FO..FO..FO..FO.OFO..FO.OFO..FD.O
	defb 051h,01fh,044h,061h,045h,081h,086h,018h,0f4h,051h,081h,018h,044h,0f5h,045h,011h,0f4h,044h,044h,0f1h,044h,04fh,04fh,045h,04fh,044h,044h,044h,044h,0f4h,0f4h,044h	; 9c60  Q.DaE....Q..D.E..DD.DOOEODDDD..D
	defb 088h,0f4h,044h,045h,011h,0f4h,045h,044h,081h,0f4h,044h,044h,088h,014h,054h,045h,011h,018h,011h,011h,051h,081h,011h,011h,045h,061h,054h,051h,055h,061h,045h,054h	; 9c80  ..DE..ED..DD..TE....Q...EaTQUaET
	defb 045h,045h,045h,056h,044h,054h,055h,055h,045h,045h,045h,065h,044h,054h,058h,018h,011h,011h,018h,011h,011h,011h,011h,0ffh,014h,055h,01fh,0f5h,055h,055h,01fh,055h	; 9ca0  EEEVDTUUEEEeDTX..........U..UU.U
	defb 056h,056h,018h,081h,055h,061h,081h,01fh,018h,011h,01fh,0f4h,011h,08fh,0f4h,066h,08fh,0f5h,056h,056h,0f5h,055h,065h,056h,055h,065h,055h,065h,065h,055h,056h,056h	; 9cc0  VV..Ua.........f..VV.UeVUeUeeUVV
	defb 0f4h,055h,055h,0f4h,066h,065h,055h,0f4h,056h,066h,055h,0f4h,066h,065h,055h,0f4h,056h,066h,065h,0f4h,065h,066h,055h,0f4h,066h,066h,064h,0f4h,066h,066h,054h,0f4h	; 9ce0  .UU.feU.VfU.feU.Vfe.efU.ffd.ffT.
	defb 046h,044h,0ffh,0f4h,046h,044h,04fh,04fh,046h,044h,044h,0f4h,046h,044h,044h,04fh,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; 9d00  FD..FDOOFDD.FDDOFDDDFDDDFDDDFDDD
	defb 0f4h,044h,044h,045h,04fh,04fh,044h,054h,0f4h,044h,045h,045h,0f4h,0f4h,054h,054h,04fh,0f4h,044h,045h,044h,04fh,0f5h,044h,044h,044h,04fh,0f5h,044h,044h,044h,04fh	; 9d20  .DDEOODT.DEE..TTO.DEDO.DDDO.DDDO
	defb 045h,061h,045h,055h,056h,011h,055h,055h,046h,011h,045h,055h,056h,011h,055h,051h,046h,011h,011h,011h,056h,011h,055h,055h,046h,015h,055h,055h,0f6h,015h,055h,044h	; 9d40  EaEUV.UUF.EUV.UQF...V.UUF.UU..UD
	defb 055h,055h,01fh,055h,055h,055h,011h,045h,055h,055h,011h,0f5h,015h,055h,011h,045h,011h,011h,011h,0f5h,055h,055h,011h,0f5h,055h,044h,041h,0f5h,044h,044h,041h,0f5h	; 9d60  UU.UUU.EUU...U.E....UU..UDA.DDA.
	defb 055h,065h,065h,065h,055h,055h,056h,056h,055h,055h,065h,065h,055h,055h,056h,056h,055h,065h,055h,065h,055h,055h,064h,055h,055h,064h,055h,055h,054h,055h,055h,055h	; 9d80  UeeeUUVVUUeeUUVVUeUeUUdUUdUUTUUU
	defb 066h,066h,055h,0f4h,065h,065h,055h,0f4h,066h,055h,055h,0f4h,065h,055h,055h,0f4h,055h,055h,055h,0f4h,055h,055h,055h,0f4h,055h,055h,055h,0f4h,055h,055h,055h,0f4h	; 9da0  ffU.eeU.fUU.eUU.UUU.UUU.UUU.UUU.
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,0ffh,0ffh,0ffh,044h,044h,044h,044h	; 9dc0  FDDDFDDDFDDDFDDDFDDDFDDDF...DDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; 9de0  DDDDDDDDDDDDDDDDDDDDDDDD....DDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; 9e00  DDDDDDDDDDDDDDDDDDDDDDDD....DDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; 9e20  DDDDDDDDDDDDDDDDDDDDDDDD....DDDD
	defb 045h,055h,055h,055h,044h,044h,054h,055h,044h,044h,044h,045h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; 9e40  EUUUDDTUDDDEDDDDDDDDDDDD....DDDD
	defb 055h,055h,055h,0f4h,055h,055h,055h,0f4h,045h,055h,055h,0f4h,044h,044h,055h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,0ffh,0ffh,0ffh,0f4h,044h,044h,044h,044h	; 9e60  UUU.UUU.EUU.DDU.DDD.DDD.....DDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; 9e80  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 9ea0  DDDDUUUUDDDDDDDDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,04fh,0ffh,04fh,0ffh,0f1h,011h,0f1h,011h,01fh,0ffh	; 9ec0  DDDDUUUUDDDDDDDDDDDDDDO.O.......
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,044h,044h,011h,011h,0ffh,0f4h,0f4h,0f1h,011h,01fh	; 9ee0  DDDDUUUUDDDDDDDDDDDD..DD........
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,044h,044h,044h	; 9f00  DDDDUUUUDDDDDDDDDDDDDDDDDDDD.DDD
	defb 044h,044h,044h,044h,055h,055h,055h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h	; 9f20  DDDDUUU.DDD.DDD.DDD.DDD.DDD.DDD.
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,04fh,046h,044h,044h,04fh,046h,044h,044h,0ffh	; 9f40  FDDDFDDDFDDDFDDDFDDDFDDOFDDOFDD.
	defb 044h,044h,044h,0f1h,044h,044h,0ffh,01fh,044h,0ffh,011h,0ffh,04fh,0ffh,01fh,0ffh,0ffh,0f1h,0ffh,0f1h,0ffh,011h,0ffh,04fh,0ffh,011h,014h,0f4h,0ffh,041h,01fh,044h	; 9f60  DDD.DD..D...O..........O.....A.D
	defb 011h,0ffh,0f1h,011h,0ffh,011h,011h,077h,0f1h,017h,0ffh,0ffh,011h,07fh,0f2h,022h,011h,077h,022h,022h,011h,077h,072h,022h,0f1h,011h,077h,077h,04fh,044h,011h,011h	; 9f80  .......w.......".w"".wr"..wwOD..
	defb 011h,014h,0ffh,011h,077h,011h,011h,04fh,022h,077h,071h,015h,022h,022h,027h,011h,022h,022h,077h,011h,022h,027h,077h,011h,077h,077h,011h,016h,011h,011h,056h,066h	; 9fa0  ....w..O"wq.""'.""w."'w.ww....Vf
	defb 011h,0ffh,044h,044h,041h,011h,0f4h,044h,044h,015h,0ffh,044h,065h,041h,054h,0f5h,016h,055h,01fh,04fh,065h,065h,011h,0f4h,066h,051h,011h,045h,065h,061h,015h,05fh	; 9fc0  ..DDA..DD..DeAT..U.Oee..fQ.Eea._
	defb 044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,0f5h,044h,044h,0f4h,0f5h,044h,044h,0f4h,04fh,054h,044h,0f4h	; 9fe0  DDD.DDD.DDD.DDD.DDD..DD..DD.OTD.
	defb 046h,044h,044h,0ffh,046h,044h,041h,0ffh,046h,044h,041h,0ffh,046h,044h,011h,0ffh,046h,044h,011h,01fh,046h,044h,011h,01fh,046h,041h,01fh,011h,046h,041h,0ffh,017h	; a000  FDD.FDA.FDA.FD..FD..FD..FA..FA..
	defb 04fh,04fh,011h,04fh,0ffh,0f4h,041h,011h,0ffh,04fh,041h,011h,0f4h,0f4h,041h,012h,04fh,04fh,011h,022h,0ffh,0f4h,011h,022h,0ffh,04fh,012h,022h,014h,0f1h,012h,022h	; a020  OO.O..A..OA...A.OO."...".O."..."
	defb 0f4h,045h,044h,045h,044h,0f4h,045h,044h,011h,011h,044h,045h,011h,011h,011h,011h,022h,021h,011h,011h,022h,022h,022h,022h,027h,0f2h,022h,027h,027h,072h,022h,077h	; a040  .EDED.ED..DE...."!..""""'."''r"w
	defb 065h,065h,065h,065h,054h,056h,056h,056h,045h,065h,011h,011h,011h,011h,011h,011h,011h,011h,012h,027h,022h,022h,022h,027h,07fh,022h,022h,022h,0ffh,072h,022h,022h	; a060  eeeeTVVVEe.........'"""'.""".r""
	defb 066h,011h,065h,044h,011h,015h,066h,054h,011h,016h,056h,056h,022h,016h,065h,065h,0f2h,011h,066h,066h,072h,021h,066h,064h,022h,021h,016h,066h,022h,022h,016h,061h	; a080  f.eD..fT..VV".ee..ffr!fd"!.f"".a
	defb 05fh,054h,044h,0f4h,04fh,015h,044h,0f4h,055h,015h,044h,0f4h,065h,015h,054h,0f4h,051h,011h,054h,0f4h,061h,051h,054h,0f4h,011h,065h,015h,0f4h,072h,016h,055h,0f4h	; a0a0  _TD.O.D.U.D.e.T.Q.T.aQT..e..r.U.
	defb 046h,041h,0f1h,017h,046h,04fh,0f1h,077h,046h,04fh,0f1h,072h,046h,04fh,0f1h,072h,046h,04fh,04fh,017h,046h,04fh,0ffh,012h,046h,04fh,0f4h,0f1h,046h,04fh,0ffh,04fh	; a0c0  FA..FO.wFO.rFO.rFOO.FO..FO..FO.O
	defb 071h,011h,012h,022h,077h,071h,012h,022h,017h,077h,071h,011h,011h,017h,072h,011h,017h,011h,021h,0f1h,017h,017h,011h,045h,071h,017h,014h,0f4h,011h,071h,014h,044h	; a0e0  q.."wq.".wq...r...!....Eq....q.D
	defb 022h,022h,022h,077h,022h,027h,0f2h,027h,022h,027h,072h,022h,011h,012h,022h,022h,011h,011h,011h,011h,051h,011h,011h,011h,045h,061h,054h,051h,055h,061h,045h,054h	; a100  """w"'.'"'r"..""....Q...EaTQUaET
	defb 0ffh,072h,027h,0f2h,077h,022h,027h,072h,022h,022h,022h,022h,022h,022h,021h,011h,011h,011h,011h,011h,011h,011h,011h,01fh,014h,055h,01fh,0f5h,055h,055h,01fh,055h	; a120  .r'.w"'r""""""!..........U..UU.U
	defb 022h,022h,011h,017h,022h,021h,017h,021h,011h,017h,017h,021h,011h,077h,021h,072h,01fh,017h,021h,077h,0f5h,017h,072h,017h,055h,061h,072h,017h,056h,051h,072h,011h	; a140  "".."!.!...!.w!r..!w..r.Uar.VQr.
	defb 072h,015h,055h,0f4h,071h,016h,055h,0f4h,071h,015h,065h,0f4h,017h,016h,055h,0f4h,021h,0f5h,065h,0f4h,011h,0f6h,055h,0f4h,01fh,066h,064h,0f4h,0f6h,066h,054h,0f4h	; a160  r.U.q.U.q.e...U.!.e...U..fd..fT.
	defb 046h,044h,0f4h,0f4h,046h,044h,04fh,04fh,046h,044h,044h,0f4h,046h,044h,044h,04fh,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; a180  FD..FDOOFDD.FDDOFDDDFDDDFDDDFDDD
	defb 0f1h,011h,0f4h,045h,04fh,041h,044h,054h,0f4h,0f4h,0f5h,045h,0f4h,044h,054h,054h,04fh,0f4h,044h,045h,044h,04fh,0f5h,044h,044h,044h,04fh,0f5h,044h,044h,044h,04fh	; a1a0  ...EOADT...E.DTTO.DEDO.DDDO.DDDO
	defb 045h,061h,045h,055h,056h,011h,055h,055h,046h,011h,045h,055h,056h,011h,055h,051h,046h,011h,011h,011h,056h,011h,055h,055h,046h,015h,055h,055h,0f6h,015h,055h,054h	; a1c0  EaEUV.UUF.EUV.UQF...V.UUF.UU..UT
	defb 055h,055h,01fh,055h,055h,055h,011h,045h,055h,055h,011h,0f5h,015h,055h,011h,045h,011h,011h,011h,0f5h,055h,055h,011h,0f5h,055h,044h,041h,0f5h,044h,044h,041h,0f5h	; a1e0  UU.UUU.EUU...U.E....UU..UDA.DDA.
	defb 065h,056h,011h,01fh,055h,065h,01fh,0f6h,055h,055h,065h,065h,055h,056h,056h,056h,056h,055h,066h,065h,055h,056h,065h,055h,065h,065h,055h,055h,055h,055h,055h,055h	; a200  eV..Ue..UUeeUVVVVUfeUVeUeeUUUUUU
	defb 066h,066h,055h,0f4h,056h,065h,055h,0f4h,066h,055h,055h,0f4h,065h,055h,055h,0f4h,055h,055h,055h,0f4h,055h,055h,055h,0f4h,055h,055h,055h,0f4h,055h,055h,055h,0f4h	; a220  ffU.VeU.fUU.eUU.UUU.UUU.UUU.UUU.
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,0ffh,0ffh,0ffh,044h,044h,044h,044h	; a240  FDDDFDDDFDDDFDDDFDDDFDDDF...DDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; a260  DDDDDDDDDDDDDDDDDDDDDDDD....DDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; a280  DDDDDDDDDDDDDDDDDDDDDDDD....DDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; a2a0  DDDDDDDDDDDDDDDDDDDDDDDD....DDDD
	defb 055h,055h,055h,055h,045h,045h,045h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; a2c0  UUUUEEEUDDDDDDDDDDDDDDDD....DDDD
	defb 055h,055h,055h,0f4h,055h,055h,055h,0f4h,054h,055h,055h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,0ffh,0ffh,0ffh,0f4h,044h,044h,044h,044h	; a2e0  UUU.UUU.TUU.DDD.DDD.DDD.....DDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; a300  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a320  DDDDUUUUDDDDDDDDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,041h,011h,041h,011h,01fh,0ffh	; a340  DDDDUUUUDDDDDDDDDDDDDDDDDDA.A...
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,011h,011h,044h,044h,0f4h,0f1h,011h,014h	; a360  DDDDUUUUDDDDDDDDDDDDDDDD..DD....
	defb 044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a380  DDDDUUUUDDDDDDDDDDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,055h,055h,055h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h	; a3a0  DDDDUUU.DDD.DDD.DDD.DDD.DDD.DDD.
	defb 046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; a3c0  FDDDFDDDFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,041h,044h,044h,044h,01fh,044h,044h,011h,0ffh,044h,044h,01fh,0ffh,044h,041h,0ffh,0f1h,044h,011h,0ffh,04fh,041h,011h,014h,0f4h,011h,014h,01fh,044h	; a3e0  DDDADDD.DD..DD..DA..D..OA......D
	defb 011h,0ffh,0f1h,011h,0ffh,011h,011h,0cch,0f1h,01ch,0ffh,0ffh,011h,0cfh,0fdh,0ddh,011h,0cch,0ddh,0ddh,011h,0cch,0cdh,0ddh,0f1h,011h,0cch,0cch,04fh,044h,011h,011h	; a400  ............................OD..
	defb 011h,014h,0ffh,011h,0cch,011h,011h,04fh,0ddh,0cch,0c1h,015h,0ddh,0ddh,0dch,011h,0ddh,0ddh,0cch,011h,0ddh,0dch,0cch,011h,0cch,0cch,011h,016h,011h,011h,056h,066h	; a420  .......O......................Vf
	defb 014h,044h,044h,044h,041h,044h,044h,044h,044h,011h,044h,044h,065h,041h,044h,044h,016h,055h,014h,044h,065h,065h,014h,044h,066h,051h,011h,044h,065h,061h,011h,014h	; a440  .DDDADDDD.DDeADD.U.Dee.DfQ.Dea..
	defb 044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h	; a460  DDD.DDD.DDD.DDD.DDD.DDD.DDD.DDD.
	defb 046h,044h,044h,041h,046h,044h,054h,011h,046h,044h,051h,044h,046h,045h,014h,011h,046h,044h,014h,0f4h,046h,041h,041h,011h,046h,051h,016h,041h,046h,051h,06fh,015h	; a480  FDDAFDT.FDQDFE..FD..FAA.FQ.AFQo.
	defb 014h,014h,011h,066h,041h,014h,051h,011h,011h,011h,044h,011h,011h,051h,014h,044h,014h,041h,011h,044h,014h,066h,011h,014h,014h,046h,041h,011h,011h,045h,066h,051h	; a4a0  ...fA.Q...D..Q.D.A.D.f...FA..EfQ
	defb 0f4h,045h,044h,045h,044h,0f4h,045h,044h,011h,011h,044h,045h,011h,011h,011h,011h,044h,041h,011h,011h,044h,044h,044h,044h,044h,044h,066h,011h,014h,046h,011h,0ddh	; a4c0  .EDED.ED..DE....DA..DDDDDDf..F..
	defb 065h,065h,065h,065h,054h,056h,056h,056h,045h,065h,011h,011h,011h,011h,011h,011h,011h,011h,015h,065h,054h,054h,055h,055h,011h,044h,045h,065h,0ddh,011h,045h,051h	; a4e0  eeeeTVVVEe.........eTTUU.DEe..EQ
	defb 066h,011h,061h,061h,011h,015h,061h,016h,011h,066h,011h,011h,056h,061h,015h,011h,056h,011h,016h,061h,061h,011h,066h,061h,011h,016h,066h,061h,015h,066h,056h,011h	; a500  f.aa..a..f..Va..V..aa.fa..fa.fV.
	defb 014h,044h,044h,0f4h,011h,044h,044h,0f4h,064h,014h,044h,0f4h,011h,041h,044h,0f4h,066h,041h,044h,0f4h,011h,014h,014h,0f4h,016h,061h,014h,0f4h,061h,056h,014h,0f4h	; a520  .DD..DD.d.D..AD.fAD......a..aV..
	defb 046h,051h,011h,055h,046h,051h,06fh,055h,046h,056h,015h,0f5h,046h,056h,015h,011h,046h,056h,061h,05fh,046h,056h,061h,055h,046h,046h,066h,011h,046h,045h,066h,01fh	; a540  FQ.UFQoUFV..FV..FVa_FVaUFFf.FEf.
	defb 051h,014h,045h,061h,015h,051h,016h,051h,015h,055h,011h,011h,055h,011h,015h,041h,055h,015h,015h,0f1h,0f1h,055h,015h,051h,015h,055h,016h,055h,055h,011h,051h,065h	; a560  Q.Ea.Q.Q.U..U..AU....U.Q.U.UU.Qe
	defb 014h,061h,01dh,0ddh,014h,061h,0ddh,0ffh,046h,011h,0dch,0ffh,046h,011h,0ddh,0ddh,046h,011h,0dch,0ddh,044h,041h,01ch,0cch,014h,061h,011h,0cch,041h,044h,011h,011h	; a580  .a...a..F...F...F...DA...a..AD..
	defb 0ddh,0d1h,014h,051h,0ddh,0ddh,01fh,051h,0ddh,0cdh,011h,045h,0ddh,0cdh,011h,054h,0ddh,0cch,011h,0f6h,0cch,0c1h,01fh,055h,0cch,011h,01fh,061h,011h,011h,0f5h,015h	; a5a0  ...Q...Q...E...T.......U...a....
	defb 016h,056h,051h,016h,015h,061h,015h,061h,011h,011h,055h,061h,014h,051h,011h,064h,01fh,051h,051h,064h,015h,051h,056h,015h,055h,061h,056h,061h,056h,015h,011h,055h	; a5c0  .VQ..a.a..Ua.Q.d.QQd.QV.UaVaV..U
	defb 065h,011h,014h,0f4h,064h,066h,014h,0f4h,046h,061h,064h,0f4h,011h,061h,064h,0f4h,056h,016h,064h,0f4h,066h,016h,064h,0f4h,011h,066h,064h,0f4h,0f1h,066h,064h,0f4h	; a5e0  e...df..Fad..ad.V.d.f.d..fd..fd.
	defb 046h,044h,066h,061h,046h,044h,046h,061h,046h,044h,044h,061h,046h,044h,044h,041h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,011h	; a600  FDfaFDFaFDDaFDDAFDDDFDDDFDDDFDD.
	defb 0f1h,055h,051h,056h,01fh,0f5h,014h,015h,056h,051h,0f6h,015h,065h,061h,0f6h,061h,016h,01fh,056h,015h,041h,0f5h,066h,015h,01fh,045h,061h,016h,0f4h,056h,061h,064h	; a620  .UQV....VQ..ea.a..V.A.f..Ea..Vad
	defb 051h,044h,054h,011h,051h,015h,045h,04fh,05fh,011h,054h,065h,054h,041h,011h,045h,0f4h,011h,011h,011h,0f4h,011h,044h,044h,0f4h,014h,044h,044h,04fh,014h,044h,044h	; a640  QDT.Q.EO_.TeTA.E......DD..DDO.DD
	defb 011h,0ffh,065h,015h,0ffh,066h,051h,015h,065h,066h,011h,0f5h,056h,011h,014h,046h,011h,011h,011h,0f5h,044h,044h,011h,0f5h,044h,044h,041h,0f5h,044h,044h,041h,0f6h	; a660  ..e..fQ.ef..V..F....DD..DDA.DDA.
	defb 065h,015h,055h,01fh,061h,061h,05fh,0f1h,061h,056h,015h,065h,01fh,055h,016h,056h,061h,0f4h,061h,061h,061h,0ffh,056h,016h,061h,01fh,0f4h,051h,054h,014h,0ffh,055h	; a680  e.U.aa_.aV.e.U.Va.aaa.V.a..QT..U
	defb 016h,066h,044h,0f4h,016h,066h,044h,0f4h,016h,064h,044h,0f4h,016h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,064h,044h,044h,0f4h,011h,044h,044h,0f4h	; a6a0  .fD..fD..dD..DD.DDD.DDD.dDD..DD.
	defb 046h,044h,041h,0ffh,046h,044h,044h,016h,046h,044h,044h,041h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,0ffh,0ffh,0ffh,044h,044h,044h,044h	; a6c0  FDA.FDD.FDDAFDDDFDDDFDDDF...DDDD
	defb 055h,066h,016h,044h,066h,011h,064h,044h,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; a6e0  Uf.Df.dD.DDDDDDDDDDDDDDD....DDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; a700  DDDDDDDDDDDDDDDDDDDDDDDD....DDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; a720  DDDDDDDDDDDDDDDDDDDDDDDD....DDDD
	defb 044h,041h,044h,0ffh,044h,044h,011h,044h,044h,044h,044h,011h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,0ffh,0ffh,0ffh,0ffh,044h,044h,044h,044h	; a740  DAD.DD.DDDD.DDDDDDDDDDDD....DDDD
	defb 0f4h,014h,044h,0f4h,041h,044h,044h,0f4h,014h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,044h,044h,044h,0f4h,0ffh,0ffh,0ffh,0f4h,044h,044h,044h,044h	; a760  ..D.ADD..DD.DDD.DDD.DDD.....DDDD

; ----------------------------------------------------------------------
; DATOS casillas_en_blanco: Ceros
;   0xa780..0xaa00  (640 bytes)
DATA_casillas_en_blanco:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a780  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a790  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a800  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a810  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a820  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a830  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a840  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a850  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a860  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a870  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a880  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a890  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a900  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a910  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a920  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a930  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a940  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a950  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a960  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a970  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a980  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a990  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9f0  ................

; ----------------------------------------------------------------------
; DATOS casillas_de_las_puertas: 32 veces la misma esquina de edificio: el
;   numero no se ve
;   0xaa00..0xae00  (1024 bytes)
DATA_casillas_de_las_puertas:
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; aa00  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; aa20  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; aa40  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; aa60  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; aa80  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; aaa0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; aac0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; aae0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ab00  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ab20  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ab40  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ab60  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ab80  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; aba0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; abc0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; abe0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ac00  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ac20  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ac40  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ac60  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ac80  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; aca0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; acc0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ace0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ad00  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ad20  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ad40  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ad60  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ad80  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ada0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; adc0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD
	defb 044h,044h,044h,044h,046h,055h,055h,055h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h,046h,044h,044h,044h	; ade0  DDDDFUUUFDDDFDDDFDDDFDDDFDDDFDDD

; ----------------------------------------------------------------------
; DATOS relleno: A 0xFF
;   0xae00..0xb000  (512 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aea0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aed0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aef0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af00  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af10  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af20  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af30  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af40  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af50  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af60  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afa0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aff0  ................

; ----------------------------------------------------------------------
; DATOS fotos_de_piernas: Cuatro dibujos de 32x16 a cuatro bits, para el
;   taller
;   0xb000..0xb400  (1024 bytes)
DATA_fotos_de_piernas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,050h,000h,000h,005h,042h,000h,000h,004h,042h	; b000  .......................P...B...B
	defb 000h,000h,005h,040h,000h,050h,054h,044h,005h,040h,004h,040h,054h,044h,002h,040h,044h,044h,020h,020h,054h,042h,042h,002h,004h,024h,042h,020h,002h,042h,022h,000h	; b020  ...@.PTD.@.@TD.@DD  TBB..$B .B".
	defb 004h,050h,000h,000h,044h,045h,005h,000h,004h,040h,004h,050h,004h,020h,044h,045h,002h,002h,044h,044h,020h,024h,024h,045h,002h,024h,042h,040h,000h,022h,024h,020h	; b040  .P..DE...@.P. DE..DD $$E.$B@."$ 
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,000h,024h,050h,000h,000h,024h,040h,000h,000h	; b060  ........................$P..$@..
	defb 000h,000h,004h,040h,000h,000h,050h,004h,000h,000h,044h,042h,000h,000h,054h,024h,000h,000h,000h,000h,000h,000h,054h,022h,000h,054h,042h,024h,054h,042h,022h,022h	; b080  ...@..P...DB..T$......T".TB$TB""
	defb 040h,000h,000h,000h,022h,042h,020h,000h,024h,022h,000h,000h,024h,020h,000h,000h,042h,020h,050h,000h,002h,020h,042h,000h,020h,005h,022h,000h,020h,054h,022h,000h	; b0a0  @..."B .$"..$ ..B P.. B. .". T".
	defb 000h,000h,000h,004h,000h,002h,024h,022h,000h,000h,022h,042h,000h,000h,002h,042h,000h,005h,002h,024h,000h,024h,002h,020h,000h,022h,050h,002h,000h,022h,045h,002h	; b0c0  ......$".."B...B...$.$. ."P.."E.
	defb 004h,040h,000h,000h,040h,005h,000h,000h,024h,044h,000h,000h,042h,045h,000h,000h,000h,000h,000h,000h,022h,045h,000h,000h,042h,024h,045h,000h,022h,022h,024h,045h	; b0e0  .@..@...$D..BE......"E..B$E.""$E
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,043h,000h,000h,034h,033h,000h,043h,043h,035h,004h,033h,035h,054h,043h,033h,035h,044h	; b100  ...............C..43.CC5.35TC35D
	defb 000h,000h,005h,044h,005h,054h,044h,054h,040h,033h,033h,045h,030h,054h,033h,035h,035h,035h,044h,043h,044h,043h,044h,033h,054h,045h,030h,053h,044h,033h,004h,055h	; b120  ...D.TDT@33E0T3555DCDCD3TE0SD3.U
	defb 044h,050h,000h,000h,045h,044h,045h,050h,054h,033h,033h,004h,053h,033h,045h,003h,034h,044h,053h,053h,033h,044h,034h,044h,035h,003h,054h,045h,055h,040h,033h,044h	; b140  DP..EDEPT33.S3E.4DSS3D4D5.TEU@3D
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,034h,000h,000h,000h,033h,043h,000h,000h,053h,034h,034h,000h,045h,053h,033h,040h,044h,053h,033h,034h	; b160  ............4...3C..S44.ES3@DS34
	defb 043h,030h,034h,054h,033h,033h,053h,044h,003h,033h,000h,034h,040h,033h,054h,003h,043h,030h,054h,040h,033h,030h,044h,000h,030h,000h,040h,000h,033h,000h,044h,000h	; b180  C04T33SD.3.4@3T.C0T@30D.0.@.3.D.
	defb 044h,053h,004h,045h,043h,030h,034h,045h,053h,000h,034h,004h,030h,000h,043h,005h,000h,000h,004h,004h,000h,000h,000h,044h,000h,000h,000h,003h,000h,000h,000h,003h	; b1a0  DS.EC04ES.4.0.C........D........
	defb 054h,040h,035h,044h,054h,043h,003h,034h,040h,043h,000h,035h,050h,034h,000h,003h,040h,040h,000h,000h,044h,000h,000h,000h,030h,000h,000h,000h,030h,000h,000h,000h	; b1c0  T@5DTC.4@C.5P4..@@..D...0...0...
	defb 045h,043h,003h,034h,044h,035h,033h,033h,043h,000h,033h,030h,030h,045h,033h,004h,004h,045h,003h,034h,000h,044h,003h,033h,000h,004h,000h,003h,000h,044h,000h,033h	; b1e0  EC.4D533C.300E3..E.4.D.3.....D.3
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,054h,000h,005h,050h,024h,005h,054h,040h,002h,054h,044h,044h,050h,024h,044h,044h,045h,042h,022h,022h,044h	; b200  ...........T..P$.T@.TDDP$DDEB""D
	defb 000h,040h,044h,055h,055h,040h,044h,000h,044h,050h,044h,000h,044h,055h,004h,040h,024h,044h,050h,044h,002h,044h,045h,004h,050h,024h,044h,050h,040h,002h,044h,045h	; b220  .@DUU@D.DPD.DU.@$DPD.DE.P$DP@.DE
	defb 055h,044h,004h,000h,000h,044h,004h,055h,000h,044h,005h,044h,004h,040h,055h,044h,044h,005h,044h,042h,040h,054h,044h,020h,005h,044h,042h,005h,054h,044h,020h,004h	; b240  UD...D.U.D.D.@UDD.DB@TD .DB.TD .
	defb 000h,000h,000h,000h,000h,000h,000h,000h,045h,040h,000h,000h,042h,005h,050h,000h,020h,004h,045h,050h,005h,044h,044h,045h,054h,044h,044h,042h,044h,022h,022h,024h	; b260  ........E@..B.P. .EP.DDETDDBD""$
	defb 040h,000h,000h,000h,042h,022h,022h,022h,042h,022h,022h,022h,042h,044h,044h,044h,002h,022h,022h,022h,002h,022h,022h,022h,002h,044h,044h,044h,002h,022h,022h,022h	; b280  @...B"""B"""BDDD.""".""".DDD."""
	defb 044h,000h,022h,022h,004h,050h,000h,000h,020h,045h,000h,000h,042h,004h,044h,044h,022h,000h,000h,000h,022h,002h,022h,022h,042h,002h,020h,000h,022h,002h,000h,000h	; b2a0  D."".P.. E..B.DD"...".""B. ."...
	defb 022h,022h,000h,044h,000h,000h,005h,040h,000h,000h,054h,002h,044h,044h,040h,024h,000h,000h,000h,022h,022h,022h,020h,022h,000h,002h,020h,024h,000h,000h,020h,022h	; b2c0  "".D...@..T.DD@$...""" ".. $.. "
	defb 000h,000h,000h,004h,022h,022h,022h,024h,022h,022h,022h,024h,044h,044h,044h,024h,022h,022h,022h,020h,022h,022h,022h,020h,044h,044h,044h,020h,022h,022h,022h,020h	; b2e0  ...."""$"""$DDD$""" """ DDD """ 
	defb 000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,000h,054h,000h,000h,043h,033h,000h,055h,043h,033h,005h,044h,044h,035h,054h,043h,033h,054h,054h,033h,043h,050h	; b300  ...........T..C3.UC3.DD5TC3TT3CP
	defb 005h,040h,005h,054h,044h,033h,054h,055h,043h,054h,034h,045h,035h,044h,043h,045h,054h,044h,043h,044h,044h,044h,043h,034h,004h,044h,034h,034h,000h,043h,043h,034h	; b320  .@.TD3TUCT4E5DCETDCDDDC4.D44.CC4
	defb 045h,050h,004h,050h,055h,045h,033h,044h,054h,043h,045h,034h,054h,034h,044h,053h,044h,034h,044h,045h,043h,034h,044h,044h,043h,043h,044h,040h,043h,034h,034h,000h	; b340  EP.PUE3DTCE4T4DSD4DEC4DDCCD@C44.
	defb 000h,000h,000h,000h,050h,000h,000h,000h,045h,000h,000h,000h,033h,034h,000h,000h,033h,034h,055h,000h,053h,044h,044h,050h,045h,033h,034h,045h,005h,034h,033h,045h	; b360  ....P...E...34..34U.SDDPE34E.43E
	defb 000h,035h,033h,044h,003h,053h,043h,034h,005h,044h,033h,033h,000h,043h,043h,033h,000h,004h,034h,033h,000h,000h,044h,030h,000h,000h,003h,033h,000h,000h,000h,034h	; b380  .53D.SC4.D33.CC3..43..D0...3...4
	defb 000h,004h,033h,034h,040h,000h,033h,004h,044h,003h,030h,030h,004h,033h,003h,003h,003h,000h,033h,030h,034h,033h,043h,043h,040h,004h,044h,034h,000h,000h,000h,044h	; b3a0  ..34@.3.D.00.3....3043CC@.D4...D
	defb 043h,033h,040h,000h,040h,033h,000h,004h,003h,003h,030h,044h,030h,030h,033h,040h,003h,033h,000h,030h,034h,034h,033h,043h,043h,044h,040h,004h,044h,000h,000h,000h	; b3c0  C3@.@3....0D003@.3.0443CCD@.D...
	defb 044h,033h,053h,000h,043h,034h,035h,030h,033h,033h,044h,050h,033h,034h,034h,000h,033h,043h,040h,000h,003h,044h,000h,000h,033h,030h,000h,000h,043h,000h,000h,000h	; b3e0  D3S.C45033DP344.3C@..D..30..C...

; ----------------------------------------------------------------------
; DATOS fotos_de_cuerpos: Cuatro dibujos de 32x16 a cuatro bits, para el
;   taller
;   0xb400..0xb800  (1024 bytes)
DATA_fotos_de_cuerpos:
	defb 000h,054h,044h,000h,005h,045h,045h,044h,044h,054h,054h,054h,024h,044h,045h,045h,022h,044h,044h,054h,002h,024h,022h,022h,000h,022h,024h,044h,000h,002h,024h,044h	; b400  .TD..EEDDTTT$DEE"DDT.$""."$D..$D
	defb 000h,000h,045h,004h,000h,045h,020h,045h,044h,024h,004h,000h,042h,042h,002h,004h,024h,042h,004h,000h,024h,022h,004h,004h,024h,042h,002h,004h,022h,022h,002h,000h	; b420  ..E..E ED$..BB..$B..$"..$B..""..
	defb 040h,054h,000h,000h,054h,002h,054h,000h,000h,040h,042h,044h,040h,020h,024h,024h,000h,040h,024h,042h,040h,040h,022h,042h,040h,020h,024h,042h,000h,020h,022h,022h	; b440  @T..T.T..@BD@ $$.@$B@@"B@ $B. ""
	defb 000h,044h,045h,000h,044h,054h,054h,050h,045h,045h,045h,044h,054h,054h,044h,042h,045h,044h,044h,022h,022h,022h,042h,020h,044h,042h,022h,000h,044h,042h,020h,000h	; b460  .DE.DTTPEEEDTTDBEDD"""B DB".DB .
	defb 000h,000h,022h,042h,000h,000h,002h,022h,000h,000h,000h,025h,000h,000h,000h,002h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b480  .."B..."...%....................
	defb 022h,042h,002h,045h,054h,024h,020h,022h,044h,042h,052h,000h,044h,042h,054h,045h,024h,042h,040h,000h,022h,022h,020h,024h,000h,022h,020h,022h,000h,002h,020h,022h	; b4a0  "B.ET$ "DBR.DBTE$B@."" $." ".. "
	defb 054h,020h,024h,022h,022h,002h,042h,045h,000h,025h,024h,044h,054h,045h,024h,044h,000h,004h,024h,042h,042h,002h,022h,022h,022h,002h,022h,000h,022h,002h,020h,000h	; b4c0  T $"".BE.%$DTE$D..$BB.""".".". .
	defb 024h,022h,000h,000h,022h,020h,000h,000h,052h,000h,000h,000h,020h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e0  $".." ..R... ... ...............
	defb 000h,053h,050h,000h,005h,034h,045h,050h,053h,044h,044h,045h,054h,034h,034h,054h,033h,043h,044h,044h,033h,034h,034h,044h,000h,033h,043h,043h,000h,003h,033h,034h	; b500  .SP..4EPSDDET44T3CDD344D.3CC..34
	defb 000h,004h,000h,005h,000h,004h,000h,005h,050h,000h,040h,035h,045h,050h,033h,044h,054h,053h,003h,044h,045h,034h,003h,004h,045h,034h,003h,004h,043h,054h,040h,040h	; b520  ........P.@5EP3DTS.DE4..E4..CT@@
	defb 050h,000h,040h,000h,050h,000h,040h,000h,053h,004h,000h,005h,044h,033h,005h,054h,044h,030h,035h,045h,040h,030h,043h,054h,040h,030h,043h,054h,004h,004h,045h,034h	; b540  P.@.P.@.S...D3.TD05E@0CT@0CT..E4
	defb 000h,005h,035h,000h,005h,054h,043h,050h,054h,044h,044h,035h,045h,043h,043h,045h,044h,044h,034h,033h,044h,043h,043h,033h,034h,034h,033h,000h,043h,033h,030h,000h	; b560  ..5..TCPTDD5ECCEDD43DCC3443.C30.
	defb 000h,000h,033h,043h,000h,000h,003h,033h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b580  ..3C...3........................
	defb 033h,054h,030h,030h,035h,053h,044h,003h,053h,043h,044h,030h,054h,044h,033h,055h,003h,043h,040h,000h,000h,034h,030h,054h,000h,000h,030h,035h,000h,000h,000h,033h	; b5a0  3T005SD.SCD0TD3U.C@..40T..05...3
	defb 003h,003h,045h,033h,030h,044h,035h,053h,003h,044h,034h,035h,055h,033h,044h,045h,000h,004h,034h,030h,045h,003h,043h,000h,053h,003h,000h,000h,033h,000h,000h,000h	; b5c0  ..E30D5S.D45U3DE..40E.C.S...3...
	defb 034h,033h,000h,000h,033h,030h,000h,000h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e0  43..30..0.......................
	defb 005h,054h,050h,000h,052h,024h,044h,050h,054h,042h,044h,052h,022h,044h,024h,044h,000h,024h,024h,044h,000h,002h,052h,044h,000h,000h,052h,044h,000h,000h,002h,042h	; b600  .TP.R$DPTBDR"D$D.$$D..RD..RD...B
	defb 000h,000h,050h,005h,000h,005h,040h,054h,000h,054h,005h,040h,025h,054h,002h,040h,022h,044h,004h,044h,042h,044h,002h,004h,042h,044h,002h,004h,022h,022h,000h,040h	; b620  ..P...@T.T.@%T.@"D.DBD..BD.."".@
	defb 050h,005h,000h,000h,045h,004h,050h,000h,004h,050h,045h,000h,004h,020h,045h,052h,044h,040h,044h,022h,040h,020h,044h,024h,040h,020h,044h,024h,004h,000h,022h,022h	; b640  P...E.P..PE.. ERD@D"@ D$@ D$..""
	defb 000h,005h,045h,050h,005h,044h,042h,025h,025h,044h,024h,045h,044h,042h,044h,022h,044h,042h,042h,000h,044h,025h,020h,000h,044h,025h,000h,000h,024h,020h,000h,000h	; b660  ..EP.DB%%D$EDBD"DBB.D% .D%..$ ..
	defb 000h,000h,002h,024h,000h,000h,000h,024h,000h,000h,000h,022h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b680  ...$...$..."....................
	defb 055h,052h,000h,024h,054h,052h,020h,002h,054h,045h,044h,000h,044h,044h,024h,044h,025h,042h,000h,000h,002h,054h,002h,054h,002h,024h,002h,045h,000h,002h,020h,022h	; b6a0  UR.$TR .TED.DD$D%B...T.T.$.E.. "
	defb 042h,000h,025h,055h,020h,002h,025h,045h,000h,044h,054h,045h,044h,042h,044h,044h,000h,000h,024h,052h,045h,020h,045h,020h,054h,020h,042h,020h,022h,002h,020h,000h	; b6c0  B.%U .%E.DTEDBDD..$RE E T B ". .
	defb 042h,020h,000h,000h,042h,000h,000h,000h,022h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6e0  B ..B..."... ...................
	defb 005h,055h,054h,050h,054h,044h,044h,045h,054h,044h,044h,044h,043h,033h,034h,044h,004h,043h,033h,044h,054h,044h,033h,034h,054h,040h,003h,035h,054h,000h,003h,053h	; b700  .UTPTDDETDDDC34D.C3DTD34T@.5T..S
	defb 000h,000h,000h,045h,000h,000h,004h,050h,050h,040h,044h,050h,045h,040h,044h,040h,054h,040h,030h,040h,054h,040h,040h,044h,034h,040h,030h,004h,045h,040h,034h,004h	; b720  ...E...PP@DPE@D@T@0@T@@D4@0.E@4.
	defb 054h,000h,000h,000h,005h,040h,000h,000h,005h,044h,004h,005h,004h,044h,004h,054h,004h,003h,004h,045h,044h,004h,004h,045h,040h,003h,004h,043h,040h,043h,004h,054h	; b740  T....@...D...D.T...ED..E@..C@C.T
	defb 005h,045h,055h,050h,054h,044h,044h,045h,044h,044h,044h,045h,044h,043h,033h,034h,044h,033h,034h,040h,043h,033h,044h,045h,053h,030h,004h,045h,035h,030h,000h,045h	; b760  .EUPTDDEDDDEDC34D34@C3DES0.E50.E
	defb 040h,000h,005h,043h,000h,000h,005h,043h,000h,000h,000h,054h,000h,000h,000h,054h,000h,000h,000h,003h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; b780  @..C...C...T...T................
	defb 044h,054h,003h,044h,034h,045h,040h,034h,034h,044h,050h,034h,033h,044h,054h,004h,043h,034h,045h,003h,034h,033h,035h,003h,043h,044h,044h,050h,000h,033h,000h,000h	; b7a0  DT.D4E@44DP43DT.C4E.435.CDDP.3..
	defb 044h,030h,045h,044h,043h,004h,054h,043h,043h,005h,044h,043h,040h,045h,044h,033h,030h,054h,043h,034h,030h,053h,033h,043h,005h,044h,044h,034h,000h,000h,033h,000h	; b7c0  D0EDC.TCC.DC@ED30TC40S3C.DD4..3.
	defb 034h,050h,000h,004h,034h,050h,000h,000h,045h,000h,000h,000h,045h,000h,000h,000h,030h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e0  4P..4P..E...E...0...@...........

; ----------------------------------------------------------------------
; DATOS fotos_de_armas: Cuatro dibujos de 32x16 a cuatro bits, para el taller
;   0xb800..0xbc00  (1024 bytes)
DATA_fotos_de_armas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,052h,055h,055h,055h,042h,044h,044h,044h,042h	; b800  .......................RUUUBDDDB
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h	; b820  ................DDDDUUUUDDDDDDDD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,052h,044h,044h,005h,042h,055h,055h,002h,042h,044h,044h,002h	; b840  ................@...RDD.BUU.BDD.
	defb 000h,005h,050h,000h,000h,005h,044h,000h,000h,050h,044h,040h,005h,045h,004h,042h,054h,054h,040h,024h,045h,044h,024h,000h,054h,042h,040h,000h,004h,024h,000h,000h	; b860  ..P...D..PD@.E.BTT@$ED$.TB@..$..
	defb 000h,000h,005h,042h,000h,000h,005h,042h,055h,055h,054h,042h,044h,044h,042h,042h,000h,000h,000h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b880  ...B...BUUTBDDBB..."............
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,022h,022h,022h,022h,044h,044h,044h,044h,022h,022h,022h,022h,000h,000h,000h,000h,000h,000h,000h,000h	; b8a0  DDDDDDDDDDDD""""DDDD""""........
	defb 042h,044h,044h,002h,042h,044h,044h,002h,042h,022h,022h,000h,022h,044h,044h,004h,042h,022h,022h,004h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8c0  BDD.BDD.B""."DD.B"". ...........
	defb 020h,040h,020h,000h,020h,002h,050h,000h,004h,045h,020h,000h,054h,052h,000h,000h,025h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8e0   @ . .P..E .TR..% ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,000h,044h,005h,055h,002h,055h,054h,044h,002h,044h,044h,044h,002h,002h	; b900  .................D.D.U.UTD.DDD..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,044h,044h,044h,055h,055h,055h,055h,044h,044h,044h,044h,044h,044h,044h,044h	; b920  ................DDDDUUUUDDDDDDDD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,052h,044h,000h,005h,042h,055h,000h,002h,042h,044h,050h,022h	; b940  ................@...RD..BU..BDP"
	defb 000h,005h,050h,000h,000h,005h,044h,000h,000h,050h,044h,040h,005h,045h,004h,042h,054h,054h,040h,024h,045h,044h,024h,000h,054h,042h,040h,000h,024h,024h,000h,000h	; b960  ..P...D..PD@.E.BTT@$ED$.TB@.$$..
	defb 044h,044h,002h,020h,022h,044h,002h,020h,044h,022h,002h,020h,022h,044h,002h,020h,002h,022h,002h,020h,000h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b980  DD. "D. D". "D. .". ."..........
	defb 044h,044h,044h,044h,044h,044h,044h,044h,042h,022h,022h,022h,044h,044h,044h,044h,022h,022h,022h,022h,022h,022h,022h,022h,000h,000h,000h,000h,000h,000h,000h,000h	; b9a0  DDDDDDDDB"""DDDD""""""""........
	defb 042h,044h,045h,052h,042h,044h,044h,045h,022h,022h,024h,024h,042h,044h,042h,022h,022h,022h,022h,022h,022h,022h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9c0  BDERBDDE""$$BDB"""""""".........
	defb 025h,055h,050h,000h,054h,044h,020h,000h,044h,022h,020h,000h,022h,022h,000h,000h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9e0  %UP.TD .D" ."".."...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,000h,000h,054h,042h	; ba00  ...........................U..TB
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,045h,044h,044h,022h,022h,024h,022h,000h,000h,022h	; ba20  .....................UEDD""$".."
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,042h,000h,055h,040h,020h,005h,044h,040h,005h,044h,042h,024h	; ba40  ....................B.U@ .D@.DB$
	defb 000h,005h,000h,000h,000h,005h,040h,000h,000h,054h,022h,000h,005h,044h,022h,020h,054h,042h,022h,024h,054h,022h,022h,040h,044h,022h,024h,000h,002h,024h,040h,000h	; ba60  ......@..T"..D" TB"$T""@D"$..$@.
	defb 050h,000h,052h,020h,024h,000h,000h,000h,022h,045h,000h,000h,002h,022h,044h,055h,000h,022h,022h,024h,000h,000h,022h,022h,000h,000h,000h,002h,000h,000h,000h,000h	; ba80  P.R $..."E..."DU.""$..""........
	defb 000h,000h,000h,000h,000h,000h,000h,005h,000h,000h,055h,044h,055h,054h,044h,044h,044h,000h,022h,022h,022h,020h,000h,000h,022h,022h,022h,022h,000h,000h,000h,002h	; baa0  ..........UDUTDDD.""" ..""""....
	defb 054h,042h,022h,044h,042h,022h,044h,020h,044h,044h,042h,000h,022h,022h,020h,000h,020h,000h,000h,000h,000h,000h,000h,042h,024h,024h,044h,022h,022h,022h,022h,020h	; bac0  TB"DB"D DDB."" . ......B$$D"""" 
	defb 020h,040h,000h,000h,022h,000h,004h,040h,002h,024h,042h,020h,000h,002h,022h,000h,042h,022h,020h,000h,022h,020h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h	; bae0   @.."..@.$B ..".B" ." .. .......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,044h,020h,055h,005h,055h,042h,004h,055h,054h,044h,020h,055h,044h,044h,020h	; bb00  .................D U.UB.UTD UDD 
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,044h,000h,000h,044h,022h,044h,044h,042h,022h,022h,020h,022h,022h,022h,005h,000h,000h,000h,054h	; bb20  ............UD..D"DDB"" """....T
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,055h,050h,055h,055h,044h,040h,054h,044h,042h,022h,044h,042h,022h,022h	; bb40  ..................UPUUD@TDB"DB""
	defb 000h,000h,050h,000h,000h,005h,054h,000h,000h,055h,044h,040h,005h,054h,042h,022h,055h,044h,022h,022h,045h,042h,022h,024h,004h,042h,022h,040h,002h,022h,024h,040h	; bb60  ..P...T..UD@.TB"UD""EB"$.B"@."$@
	defb 025h,044h,042h,020h,002h,044h,022h,000h,000h,022h,020h,005h,005h,000h,005h,044h,004h,044h,044h,042h,000h,042h,022h,022h,000h,000h,042h,022h,000h,000h,000h,022h	; bb80  %DB .D".." ....D.DDB.B""..B"..."
	defb 000h,055h,044h,044h,054h,044h,044h,042h,044h,044h,042h,022h,044h,042h,022h,054h,022h,022h,024h,022h,022h,054h,042h,020h,024h,042h,020h,000h,022h,020h,000h,000h	; bba0  .UDDTDDBDDB"DB"T""$""TB $B ." ..
	defb 042h,022h,055h,044h,022h,054h,044h,044h,055h,044h,022h,024h,044h,022h,022h,022h,022h,022h,022h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbc0  B"UD"TDDUD"$D"""""""............
	defb 020h,024h,040h,000h,042h,000h,000h,000h,042h,022h,000h,000h,024h,022h,000h,000h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbe0   $@.B...B"..$".."...............

; ----------------------------------------------------------------------
; DATOS fotos_de_opciones: Cuatro dibujos de 32x16 a cuatro bits, para el
;   taller
;   0xbc00..0xc000  (1024 bytes)
DATA_fotos_de_opciones:
	defb 005h,055h,055h,055h,054h,044h,044h,044h,044h,044h,044h,044h,024h,044h,044h,044h,022h,022h,022h,022h,002h,022h,022h,022h,000h,000h,000h,000h,000h,000h,022h,022h	; bc00  .UUUTDDDDDDD$DDD""""."""......""
	defb 055h,050h,000h,000h,044h,045h,000h,005h,044h,044h,050h,055h,044h,042h,020h,054h,022h,022h,005h,044h,022h,020h,005h,004h,000h,005h,045h,004h,055h,044h,045h,004h	; bc20  UP..DE..DDPUDB T"".D" ....E.UDE.
	defb 000h,000h,005h,055h,050h,000h,054h,044h,055h,005h,044h,044h,045h,002h,024h,044h,044h,050h,022h,022h,040h,050h,002h,022h,040h,054h,050h,000h,040h,054h,044h,055h	; bc40  ...UP.TDU.DDE.$DDP""@P."@TP.@TDU
	defb 055h,055h,055h,050h,044h,044h,044h,045h,044h,044h,044h,044h,044h,044h,044h,042h,022h,022h,022h,022h,022h,022h,022h,020h,000h,000h,000h,000h,022h,022h,000h,000h	; bc60  UUUPDDDEDDDDDDDB""""""" ....""..
	defb 000h,000h,022h,025h,000h,000h,002h,054h,000h,000h,005h,044h,000h,000h,054h,044h,000h,000h,044h,044h,000h,000h,004h,042h,000h,000h,000h,024h,000h,000h,000h,002h	; bc80  .."%...T...D..TD..DD...B...$....
	defb 044h,044h,025h,040h,044h,042h,044h,040h,044h,024h,020h,040h,042h,042h,020h,020h,024h,022h,002h,040h,042h,020h,020h,024h,022h,002h,020h,022h,020h,002h,022h,002h	; bca0  DD%@DBD@D$ @BB  $".@B  $". " .".
	defb 004h,052h,044h,044h,004h,044h,024h,044h,004h,002h,042h,044h,002h,002h,024h,024h,004h,020h,022h,042h,042h,002h,002h,024h,022h,002h,020h,022h,020h,022h,020h,002h	; bcc0  .RDD.D$D..BD..$$. "BB..$". " " .
	defb 052h,022h,000h,000h,045h,020h,000h,000h,044h,050h,000h,000h,044h,045h,000h,000h,044h,044h,000h,000h,024h,040h,000h,000h,042h,000h,000h,000h,020h,000h,000h,000h	; bce0  R"..E ..DP..DE..DD..$@..B... ...
	defb 000h,055h,055h,055h,005h,044h,044h,044h,054h,033h,033h,034h,044h,000h,000h,003h,000h,055h,055h,053h,005h,044h,044h,043h,004h,044h,044h,043h,004h,044h,044h,043h	; bd00  .UUU.DDDT334D....UUS.DDC.DDC.DDC
	defb 055h,050h,004h,055h,044h,040h,045h,044h,044h,040h,054h,044h,044h,040h,054h,044h,044h,040h,044h,044h,044h,040h,054h,043h,044h,040h,044h,033h,044h,030h,044h,030h	; bd20  UP.UD@EDD@TDD@TDD@DDD@TCD@D3D0D0
	defb 055h,040h,005h,055h,044h,054h,004h,044h,044h,045h,004h,044h,044h,045h,004h,044h,044h,044h,004h,044h,034h,045h,004h,044h,033h,044h,004h,044h,003h,044h,003h,044h	; bd40  U@.UDT.DDE.DDE.DDD.D4E.D3D.D.D.D
	defb 055h,055h,055h,000h,044h,044h,044h,050h,043h,033h,033h,045h,030h,000h,000h,044h,035h,055h,055h,000h,034h,044h,044h,050h,034h,044h,044h,040h,034h,044h,044h,040h	; bd60  UUU.DDDPC33E0..D5UU.4DDP4DD@4DD@
	defb 003h,033h,033h,033h,000h,033h,033h,033h,000h,000h,000h,000h,000h,000h,033h,033h,000h,000h,033h,033h,000h,000h,003h,033h,000h,000h,000h,003h,000h,000h,000h,000h	; bd80  .333.333......33..33...3........
	defb 044h,040h,044h,030h,034h,043h,004h,030h,004h,045h,030h,033h,030h,054h,040h,000h,030h,004h,044h,045h,033h,000h,044h,044h,033h,030h,034h,044h,033h,033h,003h,044h	; bda0  D@D04C.0.E030T@.0.DE3.DD304D33.D
	defb 003h,044h,004h,044h,003h,040h,034h,043h,033h,003h,054h,040h,000h,004h,045h,003h,054h,044h,040h,003h,044h,044h,000h,033h,044h,043h,003h,033h,044h,030h,033h,033h	; bdc0  .D.D.@4C3.T@..E.TD@.DD.3DC.3D033
	defb 033h,033h,033h,030h,033h,033h,033h,000h,000h,000h,000h,000h,033h,033h,000h,000h,033h,033h,000h,000h,033h,030h,000h,000h,030h,000h,000h,000h,000h,000h,000h,000h	; bde0  3330333.....33..33..30..0.......
	defb 005h,055h,055h,055h,054h,044h,044h,044h,044h,044h,044h,033h,044h,044h,043h,044h,033h,033h,034h,044h,003h,033h,045h,044h,000h,000h,054h,044h,000h,004h,054h,044h	; be00  .UUUTDDDDDD3DDCD334D.3ED..TD..TD
	defb 000h,000h,055h,055h,040h,055h,054h,044h,033h,054h,044h,000h,043h,034h,044h,004h,043h,033h,034h,004h,034h,035h,043h,044h,034h,034h,053h,044h,043h,040h,045h,034h	; be20  ..UU@UTD3TD.C4D.C34.45CD44SDC@E4
	defb 055h,055h,000h,000h,044h,045h,055h,004h,000h,044h,045h,033h,040h,044h,043h,034h,040h,043h,033h,034h,044h,034h,053h,043h,044h,035h,043h,043h,043h,054h,004h,034h	; be40  UU..DEU..DE3@DC4@C34D4SCD5CCCT.4
	defb 055h,055h,055h,050h,044h,044h,044h,045h,033h,044h,044h,044h,044h,034h,044h,044h,044h,043h,033h,033h,044h,054h,033h,030h,044h,045h,000h,000h,044h,045h,040h,000h	; be60  UUUPDDDE3DDDD4DDDC33DT30DE..DE@.
	defb 000h,004h,044h,044h,000h,005h,044h,044h,000h,003h,044h,044h,000h,004h,034h,044h,000h,005h,043h,044h,000h,004h,043h,044h,000h,005h,043h,044h,000h,005h,043h,044h	; be80  ..DD..DD..DD..4D..CD..CD..CD..CD
	defb 043h,040h,045h,043h,043h,040h,045h,044h,043h,040h,045h,044h,044h,030h,044h,044h,043h,030h,035h,044h,033h,030h,033h,044h,033h,030h,033h,034h,033h,030h,000h,004h	; bea0  C@ECC@EDC@EDD0DDC05D303D303430..
	defb 034h,054h,004h,034h,044h,054h,004h,034h,044h,054h,004h,034h,044h,044h,003h,044h,044h,053h,003h,034h,044h,033h,003h,033h,043h,033h,003h,033h,040h,000h,003h,033h	; bec0  4T.4DT.4DT.4DD.DDS.4D3.3C3.3@..3
	defb 044h,044h,040h,000h,044h,044h,050h,000h,044h,044h,030h,000h,044h,043h,040h,000h,044h,034h,050h,000h,044h,034h,040h,000h,044h,034h,050h,000h,044h,034h,050h,000h	; bee0  DD@.DDP.DD0.DC@.D4P.D4@.D4P.D4P.
	defb 000h,000h,000h,022h,000h,000h,024h,042h,000h,002h,040h,000h,000h,024h,024h,022h,002h,042h,044h,044h,025h,050h,000h,004h,024h,004h,044h,040h,055h,005h,000h,050h	; bf00  ..."..$B..@..$$".BDD%P..$.D@U..P
	defb 022h,022h,022h,022h,042h,022h,024h,044h,000h,004h,042h,022h,040h,000h,000h,042h,044h,000h,000h,000h,055h,055h,050h,000h,044h,044h,044h,044h,055h,055h,055h,055h	; bf20  """"B"$D..B"@..BD...UUP.DDDDUUUU
	defb 000h,000h,000h,000h,022h,000h,000h,000h,044h,024h,020h,000h,022h,042h,042h,042h,000h,000h,044h,022h,000h,000h,000h,004h,040h,000h,000h,000h,055h,055h,000h,000h	; bf40  ...."...D$ ."BBB..D"....@...UU..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,022h,000h,000h,000h,044h,024h,020h,000h,022h,042h,024h,020h,005h,044h,045h,045h,000h,000h,055h,055h	; bf60  ............"...D$ ."B$ .DEE..UU
	defb 055h,005h,000h,050h,024h,004h,044h,040h,025h,050h,000h,004h,002h,042h,044h,044h,000h,024h,024h,022h,000h,002h,040h,000h,000h,000h,024h,042h,000h,000h,000h,022h	; bf80  U..P$.D@%P...BDD.$$"..@...$B..."
	defb 055h,055h,055h,055h,044h,044h,044h,044h,055h,055h,050h,000h,044h,000h,000h,000h,040h,000h,000h,042h,000h,004h,042h,022h,042h,022h,024h,044h,022h,022h,022h,022h	; bfa0  UUUUDDDDUUP.D...@..B..B"B"$D""""
	defb 055h,055h,000h,000h,040h,000h,000h,000h,000h,000h,000h,004h,000h,000h,044h,022h,022h,042h,042h,042h,044h,024h,020h,000h,022h,000h,000h,000h,000h,000h,000h,000h	; bfc0  UU..@.........D""BBBD$ .".......
	defb 000h,000h,055h,055h,005h,044h,045h,045h,022h,042h,024h,020h,044h,024h,020h,000h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfe0  ..UU.DEE"B$ D$ ."...............
