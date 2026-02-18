; LED Blink using Timer0 overflow

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        BCF TRISB, 0
        CLRF PORTB

        MOVLW b'10000111'   ; Timer0 ON, 16-bit, 1:256
        MOVWF T0CON

MAIN:
        BTFSS INTCON, TMR0IF
        GOTO MAIN

        BCF INTCON, TMR0IF
        MOVLW 0x01
        XORWF PORTB, F
        GOTO MAIN

        END
