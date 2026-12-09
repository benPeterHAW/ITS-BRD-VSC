Sieb:

Alle Elemente im Feld (Sieb) werden auf Primzahl == true (0x11) gesetzt;
Start bei Pirmzahl i = 2 ;
Berechnung aller Vielfachen der Zahl i;
	Alle Vielfachen werden auf Primzahl == false (0x00) gesetzt (Feldindex i - 1, da wir die Zahl i dem Index des i-ten Elements zuweisen wollen);
Weiter zur nächsten Zahl ++i;
	Sollte diese auf Primzahl == false stehen, dann zur nächsten Zahl gehen (mit cmp vergleichen);
	Sollte diese auf Primzahl == true stehen, dann Berechnung aller Vielfachen der Zahl i und diese werden auf Primzahl == false gesetzt;


Abspeichern:

Alle Elemente mit Primzahl == true in ein neues Feld speichern. 

Speichernutzung:
Start bei 0x200000c und dann + 1000 Adressen
Fill 1000, 11, 1 --> 1000 Elemente mit HEX 0x11 als Wahrheitswert und entsprechend 1 Byte Speicherplatzbelegung
Zähler:
int i = R0;
int j = R1;
Speicheradresse holen für Feld (ldr =):
R2;
Wert abholen (ldrb):
R3;
Verändern Wahrheitswert zu false:
0x11 << LSB #8

JAVA:

int max = 1000;
boolean[] primzahlen = new boolean[max+1];
Arrays.fill(primzahlen, true);
for(int i = 2; i * i <= max; i++) in Register wie weiter unten
{
	if(primzahlen[i])

	{	for(int j = i * i; j <= max; j += i)
		{
			primzahlen[j] = false;
		}
}	{