; 2's Complement
; Result stored in 0x30

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW 0x3C
        MOVWF 0x20

        COMF 0x20, F        ; 1's complement
        INCF 0x20, W        ; Add 1 to 1's complement to get 2's complement
        MOVWF 0x30

END_LOOP:
        GOTO END_LOOP

        END
