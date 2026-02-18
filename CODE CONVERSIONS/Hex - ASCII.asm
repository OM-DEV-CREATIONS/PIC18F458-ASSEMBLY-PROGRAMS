; Convert Hex digit (0–F) to ASCII
; Input: 0x20
; Output: 0x30

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        MOVLW 0x0A      ; Example: A
        MOVWF 0x20

        MOVF 0x20, W
        ADDLW 0x30
        MOVWF 0x30

        MOVLW 0x3A
        CPFSLT 0x30
        GOTO LETTER

        GOTO DONE

LETTER:
        MOVLW 0x07
        ADDWF 0x30, F

DONE:
        GOTO DONE

        END
