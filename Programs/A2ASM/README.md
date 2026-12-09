    ldr     R0,=VariableA   ; load register --> Pointer zu der Adresse
    Anw01: Lade in Register R0 die Speicheradresse der VariableA
    R0= 0x2000000c; R2= 0x4; R3= 0x8; 0x2000000c= 0xef; 0x2000000d= 0xbe;
    
    ldrb    R2,[R0]         ; load register BYTE -> Nur 1 Byte (das erste) aus der Pointer Adresse laden anstatt alle 4BYTES
    Anw02 -- Lade in Register R2 das erste Byte (0xef) aus der Adresse in R0 
    R0= 0x2000000c; R2= 0xef; R3= 0x8; 0x2000000c= 0xef; 0x2000000d= 0xbe;

    ldrb    R3,[R0,#1]      ; load register BYTE -> Nur 1 Byte anstatt 4
    Anw03 -- Lade in Register R3 das zweite Byte (0xbe) aus der Adresse in R0
    R0= 0x2000000c; R2= 0xef; R3= 0xbe; 0x2000000c= 0xef; 0x2000000d= 0xbe;

    lsl     R2, #8          ; Bit shift left --> BITS werden nach links geshifted
    Anw04 -- Links Shift um 8 Bits 0xef00
    R0= 0x2000000c; R2= 0xef00; R3= 0xbe; 0x2000000c= 0xef; 0x2000000d= 0xbe;

    orr     R2, R3          ; OR Operator -> stores immer 1 außer bei 0 && 0
    Anw05 -- FÜhre ein OR aus R2 || R3 und speichert es in R2
    R0= 0x2000000c; R2= 0xefbe; R3= 0xbe; 0x2000000c= 0xef; 0x2000000d= 0xbe;

    strh    R2,[R0]         ; Store Register HALFWORD 2 BYTES, da sonst 1 WORT gespeichert werden würde und 2 Adressen mit 00 überschrieben
    Anw06 -- Übergibt Wert aus R2 in die Speicheradresse in R0 
    R0= 0x2000000c; R2= 0xefbe; R3= 0xbe; 0x2000000c= 0xbe; 0x2000000d= 0xef;

    Little Endian: Adressen laufen von links nach rechts. Least Significant Byte (LSB) liegt auf der kleinsten Adresse (also ganz links) --> BYTE swapping Aus 0xFEAF wird also 0xAFFE (Niederwertige BYTE 0xFE auf Hochwertige Adresse und Hochwertige BYTE 0xAF auf niederwertige Adresse)

