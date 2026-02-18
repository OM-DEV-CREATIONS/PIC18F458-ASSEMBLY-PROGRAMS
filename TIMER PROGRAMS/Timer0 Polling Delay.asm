; Timer0 Delay using Polling

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        CLRF TRISB
        CLRF PORTB

        MOVLW b'00000111'    ; Timer0 ON, 1:256 prescaler
        MOVWF T0CON

MAIN:
        CLRF TMR0L
        CLRF TMR0H

WAIT:
        BTFSS INTCON, TMR0IF
        GOTO WAIT

        BCF INTCON, TMR0IF
        BSF PORTB, 0
        CALL SHORT_DELAY
        BCF PORTB, 0
        GOTO MAIN

SHORT_DELAY:
        MOVLW 0xFF
        MOVWF 0x20
D1:     DECFSZ 0x20, F
        GOTO D1
        RETURN

        END
