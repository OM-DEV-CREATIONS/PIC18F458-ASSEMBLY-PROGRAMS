; Sum of 5 numbers stored from 0x20 onwards
; Result stored in 0x30

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        ; Initialize array
        MOVLW 10
        MOVWF 0x20
        MOVLW 20
        MOVWF 0x21
        MOVLW 30
        MOVWF 0x22
        MOVLW 40
        MOVWF 0x23
        MOVLW 50
        MOVWF 0x24

        CLRF 0x30            ; Sum = 0
        MOVLW 5
        MOVWF 0x31           ; Counter

        MOVLW 0x20
        MOVWF FSR0L
        CLRF FSR0H

SUM_LOOP:
        MOVF POSTINC0, W
        ADDWF 0x30, F
        DECFSZ 0x31, F
        GOTO SUM_LOOP

END_LOOP:
        GOTO END_LOOP

        END
