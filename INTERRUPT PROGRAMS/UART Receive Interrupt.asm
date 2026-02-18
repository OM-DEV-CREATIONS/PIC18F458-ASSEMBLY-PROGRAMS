; UART Receive Interrupt
; Received byte displayed on PORTB

        #include <P18F458.INC>      
        CONFIG WDT=OFF, LVP=OFF, OSC=HS ;PIC Configuration: WDT off, Low Voltage Programming off, High-Speed Oscillator

        ORG 0x00                  ; Program start address
        GOTO START                ; Jump to START label

        ORG 0x08                  ; High-priority interrupt vector
ISR:
        BTFSS PIR1, RCIF          ; Check if UART Receive Interrupt Flag (RCIF) is set
        RETFIE                    ; If not set, return from interrupt

        MOVF RCREG, W             ; Read received byte from UART Receive Register into WREG
        MOVWF PORTB               ; Display the received byte on PORTB
        RETFIE                    ; Return from interrupt and restore previous state

START:
        CLRF TRISB                ; Set all PORTB pins as outputs

; UART initialization
        MOVLW 25                  ; Load SPBRG with baud rate value for ~9600 bps (assuming 4 MHz clock)
        MOVWF SPBRG
        BSF TXSTA, BRGH           ; High Baud Rate Select bit
        BSF RCSTA, SPEN           ; Enable Serial Port
        BSF RCSTA, CREN           ; Enable Continuous Receive

; Enable UART Receive Interrupt
        BSF PIE1, RCIE            ; Enable UART Receive Interrupt
        BSF INTCON, PEIE          ; Enable Peripheral Interrupts
        BSF INTCON, GIE           ; Enable Global Interrupts

MAIN:
        GOTO MAIN                 ; Infinite loop to keep the program running

        END                       ; End of program
