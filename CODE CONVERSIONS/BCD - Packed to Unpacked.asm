; Packed BCD to Unpacked BCD
; Input: 0x20 (e.g., 0x45)
; Output:
;   0x30 = Tens
;   0x31 = Units

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW 0x45
        MOVWF 0x20

        MOVF 0x20, W
        ANDLW 0x0F
        MOVWF 0x31        ; Units

        SWAPF 0x20, W
        ANDLW 0x0F
        MOVWF 0x30        ; Tens

END_LOOP:
        GOTO END_LOOP

        END
