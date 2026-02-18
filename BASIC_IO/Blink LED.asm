; LED Blink on RB0

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS ; PIC Configuration: WDT off, Low Voltage Programming off, High-Speed Oscillator

        ORG 0x00

START:
        CLRF TRISB          ; PORTB as output
        CLRF PORTB

MAIN:
        BSF PORTB, 0        ; LED ON
        CALL DELAY
        BCF PORTB, 0        ; LED OFF
        CALL DELAY
        GOTO MAIN

DELAY:
        MOVLW 0xFF
        MOVWF 0x20
D1:     MOVLW 0xFF
        MOVWF 0x21
D2:     DECFSZ 0x21, F
        GOTO D2
        DECFSZ 0x20, F
        GOTO D1
        RETURN

        END
