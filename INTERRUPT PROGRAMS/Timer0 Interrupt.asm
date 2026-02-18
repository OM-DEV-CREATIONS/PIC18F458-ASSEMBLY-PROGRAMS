; Timer0 Interrupt LED Blink

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00
        GOTO START

        ORG 0x08
ISR:
        BTFSS INTCON, TMR0IF
        RETFIE

        BCF INTCON, TMR0IF
        MOVLW 0x01
        XORWF PORTB, F
        RETFIE

START:
        BCF TRISB, 0
        MOVLW b'10000111'
        MOVWF T0CON

        BSF INTCON, TMR0IE
        BSF INTCON, GIE

MAIN:
        GOTO MAIN

        END
