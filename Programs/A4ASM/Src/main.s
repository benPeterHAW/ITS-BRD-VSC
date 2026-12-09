;************************************************
;* Beginn der globalen Daten *
;************************************************
                   AREA MyData, DATA, align = 2
ConstMax	   		EQU 1000
ConstTrue			EQU 0x1
ConstFalse			EQU 0x0

Sieb				FILL ConstMax+1, ConstTrue, 1 ; Achtung 0 und 1 müssen ignoriert werden, da FALSE sein müsste
Primzahlen			FILL ConstMax/2, 0xFFFF, 2

;***********************************************
;* Beginn des Programms *
;************************************************
    AREA |.text|, CODE, READONLY, ALIGN = 2
; ----- S t a r t des Hauptprogramms -----
                EXPORT main
                EXTERN initITSboard

main            PROC
                bl    initITSboard                  ; HW Initialisieren

;Äußerer For-loop				
				ldr   r5,=Sieb						; Adresse des Feldes "Sieb" "laden" --> Offset -1, damit Index stimmt (bspw. Zahl 2 Index 1)
				mov   r10,ConstFalse				; #0x0 als Markierung für "keine Primzahl"
for_01												; Äußerer For-loop
                mov   r4,#2                         ; Schleifenzähler startet bei konstantem Wert (i=2)
until_01
				mul   r6,r4,r4                      ; Abbruchbedingung II Wert r4 quadriert (i*i)
				cmp   r6,ConstMax					; Vergleiche Abbruchbedingung I mit Abbruchbedingung II (i*i mit 1000)
                bhi   enddo_01						; Wenn r4 > Konstante, dann das Sieben beenden und zum Abspeichern springen
if_01

				ldrb  r8,[r5,r4]					; Inhalt an Index r4 aus r5 (durch Offset Index 1 des Feldes Sieb) 
				cmp   r8,ConstFalse					; Vergleiche ob dieser Wert == FALSE (Keine Primzahl)
				beq   endif_01						; Wenn r8 == 0x0, dann in endif_01 springen
then_01
;Innerer For-loop
for_02	
				mov   r9,r6							; Schleifenzähler startet bei r6 (j = i*i)

until_02
				cmp   r9,ConstMax					; Vergleiche r9 mit Abbruchbedingung II (j mit 1000)
				bhi   enddo_02						; Wenn r9 > Konstante, dann weiter zur Inkrementierung von r4
do_02
				
				strb  r10,[r5,r9] 					; Speichern von r10 an Index r9 (Offset durch r5 berücksichtigt)
step_02
				add   r9,r4							; Inkrementieren r 9 mit r4 (j += i)
				b     until_02						; Nächste Iteration im Inneren Foor-loop
enddo_02
endif_01
step_01
				add   r4,#1							; Inkrementieren r4 mit 1 (i++)
				b     until_01						; Nächste Iteration im Äußeren Foor-loop

enddo_01
;Abspeichern der Primzahlen
for_03
				mov   r4,#2							; Schleifenzähler startet bei konstantem Wert (i=2)
				ldr   r6,=Primzahlen				; Adresse des Feldes "Sieb" "Primzahlen"
				mov   r0,#0

until_03
				cmp   r4,ConstMax					; Vergleiche r4 mit Abbruchbedingung I 
				bhi   enddo_03						; Wenn alle Zahlen geprüft, dann an das Ende des Programms springen
if_02
				ldrb  r8,[r5,r4]					; Inhalt aus r5 laden und anschließend	
				cmp   r8,ConstFalse					; Vergleiche r8 mit 0x0 (keine Primzahl)
				beq   endif_02						; Wenn gleich, dann if verlassen (Inkrementierung r4) 
then_02
				strh  r4,[r6],#2					; r4 als Halbwort in Feld Primzahlen speichern und anschlißend Adresse um Index 2 (2 byte) erhöhen
				add   r0,#1
endif_02
step_03	
				add   r4,#1							; r4 inkrementieren
				b     until_03						; Nächste Iteration im Äußeren Foor-loop
enddo_03		b .
                ENDP
                END