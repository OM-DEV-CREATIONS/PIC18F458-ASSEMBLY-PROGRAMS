; Gray to Binary Conversion
; Binary MSB = Gray MSB
; Next bits: Binary(n) = Binary(n+1) XOR Gray(n)

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW 0x0F          ; Example Gray input
        MOVWF 0x20          ; Store Gray code

        MOVF 0x20, W
        MOVWF 0x30          ; Binary result initial = Gray

        MOVLW 7
        MOVWF 0x21          ; Loop counter

CONVERT:
        RRCF 0x30, F
        MOVF 0x30, W
        XORWF 0x20, W
        MOVWF 0x30
        DECFSZ 0x21, F
        GOTO CONVERT

END_LOOP:
        GOTO END_LOOP

        END
