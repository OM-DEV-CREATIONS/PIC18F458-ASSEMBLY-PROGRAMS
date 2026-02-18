; Toggle LED using XOR

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS  ;PIC Configuration: WDT off, Low Voltage Programming off, High-Speed Oscillator


        ORG 0x00

START:
        BCF TRISB, 0
        CLRF PORTB

MAIN:
        CALL DELAY
        MOVLW 0x01
        XORWF PORTB, F      ; Toggle RB0
        GOTO MAIN

DELAY:
        MOVLW 0xFF
        MOVWF 0x20
D1:     DECFSZ 0x20, F
        GOTO D1
        RETURN

        END
