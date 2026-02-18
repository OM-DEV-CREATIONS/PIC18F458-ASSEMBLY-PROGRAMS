; 8-bit Addition with Carry detection

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        CLRF    PORTB
        CLRF    TRISB

        MOVLW   0xF0
        MOVWF   0x20

        MOVLW   0x30
        ADDWF   0x20, W
        MOVWF   0x21

        BTFSC   STATUS, C
        BSF     PORTB, 0      ; Indicate carry

END_LOOP:
        GOTO    END_LOOP

        END
