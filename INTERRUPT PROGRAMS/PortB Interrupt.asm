; PORTB Change Interrupt
; Any change on RB4–RB7 toggles RB0

        #include <P18F458.INC>           
        CONFIG WDT=OFF, LVP=OFF, OSC=HS  ; PIC Configuration: WDT off, Low Voltage Programming off, High-Speed Oscillator


        ORG 0x00                  ; Program start address
        GOTO START                ; Jump to START label

        ORG 0x08                  ; High-priority interrupt vector
ISR:
        BTFSS INTCON, RBIF        ; Check if PORTB Change Interrupt Flag (RBIF) is set
        RETFIE                    ; If not set, return from interrupt

        BCF INTCON, RBIF          ; Clear PORTB Change Interrupt Flag
        MOVLW 0x01                ; Load WREG with 0x01 (bit mask for RB0)
        XORWF PORTB, F            ; Toggle RB0 using XOR
        RETFIE                    ; Return from interrupt

START:
        CLRF TRISB                ; Set all PORTB pins as outputs initially
        BSF TRISB, 4              ; Set RB4 as input
        BSF TRISB, 5              ; Set RB5 as input
        BSF TRISB, 6              ; Set RB6 as input
        BSF TRISB, 7              ; Set RB7 as input

        BSF INTCON, RBIE          ; Enable PORTB Change Interrupt
        BSF INTCON, GIE           ; Enable Global Interrupts

MAIN:
        GOTO MAIN                 ; Infinite loop to keep the program running

        END                       ; End of program
