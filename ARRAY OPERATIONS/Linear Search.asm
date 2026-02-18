; Linear Search in 5-element array
; Search value 	 = 33
; If found → RB0 = 1

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        CLRF TRISB
        CLRF PORTB

        ; Array
        MOVLW 10
        MOVWF 0x20
        MOVLW 22
        MOVWF 0x21
        MOVLW 33
        MOVWF 0x22
        MOVLW 44
        MOVWF 0x23
        MOVLW 55
        MOVWF 0x24

        MOVLW 33
        MOVWF 0x30          ; Search key

        MOVLW 0x20
        MOVWF FSR0L
        CLRF FSR0H

        MOVLW 5
        MOVWF 0x31

SEARCH_LOOP:
        MOVF POSTINC0, W
        CPFSEQ 0x30
        GOTO NEXT

        BSF PORTB, 0
        GOTO END_LOOP

NEXT:
        DECFSZ 0x31, F
        GOTO SEARCH_LOOP

END_LOOP:
        GOTO END_LOOP

        END
