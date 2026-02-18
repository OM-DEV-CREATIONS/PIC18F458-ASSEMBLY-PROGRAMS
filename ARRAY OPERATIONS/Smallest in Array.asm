; Find Smallest Number in 5-element array
; Result stored in 0x30

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        ; Sample data        MOVLW 12

        MOVWF 0x20
        MOVLW 55
        MOVWF 0x21
        MOVLW 3
        MOVWF 0x22
        MOVLW 99
        MOVWF 0x23
        MOVLW 40
        MOVWF 0x24

        MOVLW 0x20
        MOVWF FSR0L
        CLRF FSR0H

        MOVF POSTINC0, W
        MOVWF 0x30           ; First element as min

        MOVLW 4
        MOVWF 0x31

MIN_LOOP:
        MOVF POSTINC0, W
        CPFSLT 0x30
        GOTO NEXT

        MOVWF 0x30

NEXT:
        DECFSZ 0x31, F
        GOTO MIN_LOOP

END_LOOP:
        GOTO END_LOOP

        END
