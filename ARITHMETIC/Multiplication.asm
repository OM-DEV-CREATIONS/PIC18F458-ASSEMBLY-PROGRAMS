; 8-bit Multiplication using Repeated Addition
; 5 × 4 = 20
; Result stored in 0x30

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW 5
        MOVWF 0x20      ; Multiplicand

        MOVLW 4
        MOVWF 0x21      ; Multiplier

        CLRF 0x30       ; Result

MULT_LOOP:
        MOVF 0x20, W
        ADDWF 0x30, F
        DECFSZ 0x21, F
        GOTO MULT_LOOP

END_LOOP:
        GOTO END_LOOP

        END
