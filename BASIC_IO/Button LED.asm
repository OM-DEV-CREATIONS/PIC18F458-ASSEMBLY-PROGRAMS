; Button on RA0 controls LED on RB0

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS ;PIC Configuration: WDT off, Low Voltage Programming off, High-Speed Oscillator

        ORG 0x00

START:
        BSF TRISA, 0        ; RA0 input
        BCF TRISB, 0        ; RB0 output

MAIN:
        BTFSC PORTA, 0
        BSF PORTB, 0        ; LED ON
        BTFSS PORTA, 0
        BCF PORTB, 0        ; LED OFF
        GOTO MAIN

        END
