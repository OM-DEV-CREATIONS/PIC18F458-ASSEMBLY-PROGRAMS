; XOR Operation
; Result stored in 0x30

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW 0x55
        MOVWF 0x20

        MOVLW 0xAA
        XORWF 0x20, W
        MOVWF 0x30

END_LOOP:
        GOTO END_LOOP

        END
