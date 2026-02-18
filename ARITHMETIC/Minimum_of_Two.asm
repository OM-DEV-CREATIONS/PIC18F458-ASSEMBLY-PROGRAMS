; Find Minimum of Two Numbers
; Result stored in 0x30

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW 25
        MOVWF 0x20

        MOVLW 40
        MOVWF 0x21

        MOVF 0x21, W
        CPFSLT 0x20
        GOTO SECOND_IS_MIN

FIRST_IS_MIN:
        MOVF 0x20, W
        MOVWF 0x30
        GOTO END

SECOND_IS_MIN:
        MOVF 0x21, W
        MOVWF 0x30

END:
        GOTO END

        END
