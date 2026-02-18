; Mirror PORTD input to PORTB output

        LIST P=18F458
        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS  ;PIC Configuration: WDT off, Low Voltage Programming off, High-Speed Oscillator


        ORG 0x00

START:
        CLRF TRISD          ; Set PORTD as input
        CLRF TRISB          ; PORTB output

MAIN:
        MOVF PORTD, W
        MOVWF PORTB
        GOTO MAIN

        END
