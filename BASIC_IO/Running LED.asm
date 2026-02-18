; Running LED on PORTB
; PIC18F458


        LIST P=18F458
        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS  ;PIC Configuration: WDT off, Low Voltage Programming off, High-Speed Oscillator


        ORG 0x00

START:
        CLRF    TRISB      ; PORTB as output
        MOVLW   0x01
        MOVWF   PORTB

MAIN:
        CALL    DELAY
        RLCF    PORTB, F
        BTFSC   STATUS, C
        MOVLW   0x01
        BTFSC   STATUS, C
        MOVWF   PORTB
        GOTO    MAIN

;--------------------------------
DELAY:
        MOVLW   0xFF
        MOVWF   0x20
D1:     MOVLW   0xFF
        MOVWF   0x21
D2:     DECFSZ  0x21, F
        GOTO    D2
        DECFSZ  0x20, F
        GOTO    D1
        RETURN

        END
