.MODEL SMALL
.STACK 100H

.DATA
PROMPT DB 'Enter your name: $'  ; Prompt message, terminated with $
MSG DB 80 DUP('$')              ; Buffer to store user input
CRLF DB 0DH, 0AH, '$'           ; Newline characters for formatting
OUTPUT DB 'Your name is: $'     ; Output message, terminated with $

.CODE
MAIN PROC
    ; Initialize DS
    MOV AX, @DATA        ; Load data segment address
    MOV DS, AX           ; Initialize DS register

    ; Print the prompt message
    LEA DX, PROMPT       ; Load address of PROMPT
    MOV AH, 9            ; DOS function: display string
    INT 21H              ; Call DOS interrupt to print the string

    ; Read user input
    LEA DX, MSG          ; Load address of MSG
    MOV AH, 0AH          ; DOS function: buffered input
    INT 21H              ; Call DOS interrupt to read input

    ; Print a newline
    LEA DX, CRLF         ; Load address of CRLF
    MOV AH, 9            ; DOS function: display string
    INT 21H              ; Call DOS interrupt to print CRLF

    ; Print the output message
    LEA DX, OUTPUT       ; Load address of OUTPUT
    MOV AH, 9            ; DOS function: display string
    INT 21H              ; Call DOS interrupt to print the string

    ; Print the user's input
    LEA DX, MSG+2        ; Skip the first 2 bytes (length and unused byte)
    MOV AH, 9            ; DOS function: display string
    INT 21H              ; Call DOS interrupt to display the input

    ; Exit the program
    MOV AH, 4CH          ; DOS function: terminate program
    INT 21H              ; Call DOS interrupt to exit

MAIN ENDP
    END MAIN
