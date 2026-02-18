; 8-bit Subtraction
; Result stored in 0x30
; Borrow indicated on RB0

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        CLRF TRISB
        CLRF PORTB

        MOVLW 50
        MOVWF 0x20

        MOVLW 30
        SUBWF 0x20, W       ; W = 50 - 30
        MOVWF 0x30

        BTFSS STATUS, C     ; If borrow
        BSF PORTB, 0

END_LOOP:
        GOTO END_LOOP

        END
