; Approximate 0.5-second delay using Timer1
; LED toggles on RB0
; Crystal = 4MHz, prescaler = 1:8

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        BCF TRISB, 0         ; Set RB0 as output
        CLRF PORTB           ; Clear PORTB

        MOVLW b'00110001'    ; T1CON = Timer1 ON, prescaler 1:8
        MOVWF T1CON

MAIN:
        MOVLW 0x0B           ; Load Timer1 high byte
        MOVWF TMR1H
        MOVLW 0xDC           ; Load Timer1 low byte (0x0BDC)
        MOVWF TMR1L

WAIT:
        BTFSS PIR1, TMR1IF   ; Wait until Timer1 overflows
        GOTO WAIT

        BCF PIR1, TMR1IF     ; Clear Timer1 interrupt flag
        MOVLW 0x01
        XORWF PORTB, F       ; Toggle LED
        GOTO MAIN

        END
