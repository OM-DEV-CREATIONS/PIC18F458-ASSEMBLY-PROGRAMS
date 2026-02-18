; BCD to Binary Conversion
; Input:
;   0x30 = Tens
;   0x31 = Units
; Output:
;   0x40 = Binary result

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW   4       ; Tens digit
        MOVWF   0x30

        MOVLW   5       ; Units digit
        MOVWF   0x31

        CLRF    0x40    ; Result

        MOVF    0x30, W
        MOVWF   0x41    ; Counter

MULTIPLY:
        MOVLW   10
        ADDWF   0x40, F
        DECFSZ  0x41, F
        GOTO    MULTIPLY

        MOVF    0x31, W
        ADDWF   0x40, F

END_LOOP:
        GOTO    END_LOOP

        END
