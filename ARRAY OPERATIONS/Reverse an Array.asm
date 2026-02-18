; Reverse 5-element array
; Original		: 0x20–0x24
; Reversed stored at 	: 0x30–0x34

        #include <P18F458.INC>
        CONFIG WDT=OFF, LVP=OFF, OSC=HS

        ORG 0x00

START:
        ; Sample array
        MOVLW 1
        MOVWF 0x20
        MOVLW 2
        MOVWF 0x21
        MOVLW 3
        MOVWF 0x22
        MOVLW 4
        MOVWF 0x23
        MOVLW 5
        MOVWF 0x24

        MOVLW 4
        MOVWF 0x31          ; Index

REV_LOOP:
        MOVLW 0x20
        ADDWF 0x31, W
        MOVWF FSR0L
        CLRF FSR0H

        MOVF INDF0, W
        MOVWF 0x30

        INCF 0x30, F
        DECF 0x31, F
        BTFSS STATUS, Z
        GOTO REV_LOOP

END_LOOP:
        GOTO END_LOOP

        END
