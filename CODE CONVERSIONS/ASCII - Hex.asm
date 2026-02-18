; ASCII to Hex Conversion
; Input	 : ASCII in 0x20
; Output : Hex in 0x30

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW 'A'       ; Example ASCII
        MOVWF 0x20

        MOVF 0x20, W
        SUBLW 0x39
        BTFSC STATUS, C
        GOTO DIGIT

        MOVF 0x20, W
        ADDLW -0x37
        MOVWF 0x30
        GOTO END_LOOP

DIGIT:
        MOVF 0x20, W
        ADDLW -0x30
        MOVWF 0x30

END_LOOP:
        GOTO END_LOOP

        END
