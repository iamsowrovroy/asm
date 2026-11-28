TITLE ODD OR EVEN PROGRAM

.MODEL SMALL
.STACK 100H
.DATA

PROMPT DB 'Enter a number: $'    ; Prompt message
RESULT_ODD DB 13, 10,'The number is ODD.$'
RESULT_EVEN DB 13, 10,'The number is EVEN.$'
NUMBER DW ?                      ; Variable to store the input number

.CODE

MAIN PROC
    ; Initialize data segment
    MOV AX, @DATA
    MOV DS, AX

    ; Display prompt
    LEA DX, PROMPT
    MOV AH, 9
    INT 21H

    ; Read the number from the user
    MOV AH, 1                   ; DOS function: read character
    INT 21H
    SUB AL, '0'                 ; Convert ASCII to integer
    MOV NUMBER, AX              ; Store input in NUMBER

    ; Check if the number is even or odd
    MOV AX, NUMBER              ; Load the number
    AND AL, 1                   ; Check the least significant bit
    JNZ IS_ODD                  ; If LSB is 1, it's odd

    ; Number is even
    LEA DX, RESULT_EVEN
    JMP DISPLAY_RESULT

IS_ODD:
    ; Number is odd
    LEA DX, RESULT_ODD

DISPLAY_RESULT:
    ; Display result
    MOV AH, 9
    INT 21H

    ; DOS exit
    MOV AH, 4CH                 ; DOS function: terminate program
    INT 21H

MAIN ENDP
    END MAIN