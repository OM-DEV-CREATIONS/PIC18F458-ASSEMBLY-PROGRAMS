; Find Maximum of Two Numbers
; Result is stored in 0x30

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW   25
        MOVWF   0x20

        MOVLW   40
        MOVWF   0x21

        MOVF    0x21, W
        CPFSGT  0x20
        GOTO    SECOND_IS_MAX

FIRST_IS_MAX:
        MOVF    0x20, W
        MOVWF   0x30
        GOTO    END

SECOND_IS_MAX:
        MOVF    0x21, W
        MOVWF   0x30

END:
        GOTO    END

        END

