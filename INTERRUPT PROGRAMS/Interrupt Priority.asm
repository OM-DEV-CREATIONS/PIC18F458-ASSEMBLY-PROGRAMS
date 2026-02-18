; Interrupt Priority Demo
; Timer0 = High Priority
; INT1 = Low Priority

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00
        GOTO START

        ORG 0x08            ; High priority vector
HIGH_ISR:
        BTFSS INTCON, TMR0IF
        RETFIE FAST

        BCF INTCON, TMR0IF
        BSF PORTB, 0
        RETFIE FAST

        ORG 0x18            ; Low priority vector
LOW_ISR:
        BTFSS INTCON3, INT1IF
        RETFIE

        BCF INTCON3, INT1IF
        BSF PORTB, 1
        RETFIE

START:
        CLRF TRISB

        BSF RCON, IPEN      ; Enable priority levels

        BSF INTCON2, TMR0IP ; High priority
        BSF INTCON3, INT1IP ; Low priority

        BSF INTCON, TMR0IE
        BSF INTCON3, INT1IE

        BSF INTCON, GIEH
        BSF INTCON, GIEL

MAIN:
        GOTO MAIN

        END
