; Binary to Gray Code
; Gray = Binary XOR (Binary >> 1)

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW   0x0F
        MOVWF   0x20        ; Binary input

        MOVF    0x20, W
        MOVWF   0x21

        RRCF    0x21, F     ; Shift right
        MOVF    0x21, W
        XORWF   0x20, W

        MOVWF   0x30        ; Gray result

END_LOOP:
        GOTO    END_LOOP

        END
