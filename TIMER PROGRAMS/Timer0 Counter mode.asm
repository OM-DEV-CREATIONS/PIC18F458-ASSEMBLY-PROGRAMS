; Timer0 as Counter (External clock on T0CKI)
; Count gets displayed on PORTB

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        CLRF TRISB
        MOVLW b'10100000'     ; Counter mode, external clock
        MOVWF T0CON

MAIN:
        MOVF TMR0L, W
        MOVWF PORTB
        GOTO MAIN

        END
