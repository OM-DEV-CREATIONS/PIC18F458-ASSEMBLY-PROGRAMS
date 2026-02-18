; Exact 1-Second Delay using Timer1 (2 Overflows)
; LED toggles on RB0
; PIC18F458, 4 MHz crystal

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        BCF TRISB, 0            ; Set RB0 as output
        CLRF PORTB              ; Clear PORTB

        ; Timer1 setup
        MOVLW b'00110001'       ; T1CON: Timer1 ON, prescaler = 1:8
        MOVWF T1CON

MAIN:
        			; First Timer1 overflow
        			; Timer1 counts from 0x0000 to 0xFFFF → 65536 counts
        			; Each count = 8 µs → 65536 * 8µs ≈ 0.524 sec
        CLRF TMR1H
        CLRF TMR1L

WAIT1:
        BTFSS PIR1, TMR1IF      ; Wait for Timer1 overflow
        GOTO WAIT1
        BCF PIR1, TMR1IF        ; Clear Timer1 overflow flag

        ; Second Timer1 overflow (to reach ~1 sec)
        CLRF TMR1H
        CLRF TMR1L

WAIT2:
        BTFSS PIR1, TMR1IF
        GOTO WAIT2
        BCF PIR1, TMR1IF

        ; Toggle LED on RB0
        MOVLW 0x01
        XORWF PORTB, F

        GOTO MAIN

        END
