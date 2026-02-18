; Binary to BCD conversion (8-bit) in PIC18F458
; Result stored in 0x30 (tens) and 0x31 (units)

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW   37          ; Example number
        MOVWF   0x20

        CLRF    0x30        ; Tens
        CLRF    0x31        ; Units

CONVERT:
        MOVLW   10
        CPFSLT  0x20
        GOTO    DONE

        MOVLW   10
        SUBWF   0x20, F
        INCF    0x30, F
        GOTO    CONVERT

DONE:
        MOVF    0x20, W
        MOVWF   0x31

END_LOOP:
        GOTO    END_LOOP

        END
