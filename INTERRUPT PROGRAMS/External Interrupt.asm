; External Interrupt INT0
; Button on RB0 toggles LED on RB1

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00
        GOTO START

        ORG 0x08            ; High priority interrupt vector
ISR:
        BTFSS INTCON, INT0IF
        RETFIE

        BCF INTCON, INT0IF
        MOVLW 0x02
        XORWF PORTB, F
        RETFIE

START:
        BCF TRISB, 1
        BSF TRISB, 0

        BSF INTCON, INT0IE
        BSF INTCON, GIE

MAIN:
        GOTO MAIN

        END
