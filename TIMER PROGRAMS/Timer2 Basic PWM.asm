; Basic PWM using Timer2 and CCP1
; Output on RC2

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        BCF TRISC, 2          ; CCP1 output

        MOVLW 0x0F
        MOVWF PR2              ; PWM period

        MOVLW b'00001100'      ; PWM mode
        MOVWF CCP1CON

        MOVLW 0x07
        MOVWF T2CON            ; Timer2 ON

        MOVLW 0x08             ; Duty cycle
        MOVWF CCPR1L

MAIN:
        GOTO MAIN

        END
