;   Checks parity of a number stored in WREG.
;   If even parity → PORTB = 0x01
;   If odd parity  → PORTB = 0x00
        
	#include <P18F458.INC>
        CONFIG  WDT=OFF, LVP=OFF, OSC=HS  ;PIC Configuration: WDT off, Low Voltage Programming off, High-Speed Oscillator


        ORG 0x00

START:
        CLRF    PORTB
        CLRF    TRISB      ; Set PORTB as output

        MOVLW   0x35       ; Test number (00110101)
        MOVWF   0x20       ; Store in RAM location 0x20

        CLRF    0x21       ; Bit counter
        MOVLW   8
        MOVWF   0x22       ; Loop counter

; Count number of 1s

COUNT_LOOP:
        RRCF    0x20, F
        BTFSC   STATUS, C
        INCF    0x21, F

        DECFSZ  0x22, F
        GOTO    COUNT_LOOP

; Check parity

        MOVF    0x21, W
        ANDLW   0x01       ; Check LSB

        BZ      EVEN_PARITY

ODD_PARITY:
        CLRF    PORTB
        GOTO    END

EVEN_PARITY:
        MOVLW   0x01
        MOVWF   PORTB

END:
        GOTO    END

        END
