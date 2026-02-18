; 8-bit Division using Repeated Subtraction
; 20 / 4
; Quotient  -> 0x30
; Remainder -> 0x31

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW 20
        MOVWF 0x20      ; Dividend

        MOVLW 4
        MOVWF 0x21      ; Divisor

        CLRF 0x30       ; Quotient

DIV_LOOP:
        MOVF 0x21, W
        SUBWF 0x20, F
        BTFSS STATUS, C
        GOTO DONE

        INCF 0x30, F
        GOTO DIV_LOOP

DONE:
        MOVF 0x21, W
        ADDWF 0x20, F   ; Restore remainder
        MOVF 0x20, W
        MOVWF 0x31

END_LOOP:
        GOTO END_LOOP

        END
