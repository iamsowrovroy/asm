.MODEL SMALL
.STACK 100H
.DATA

MSG DB 'Hello World!$'

.CODE

MAIN PROC
    ; Initialize DS
    MOV AX, @DATA       ; Load data segment address
    MOV DS, AX          ; Initialize DS register
    
    ; Display the message "Hello World!"
    LEA DX, MSG         ; Load address of MSG into DX
    MOV AH, 9           ; AH = 9 (DOS function for printing a string)
    INT 21H             ; Call DOS interrupt to display the string
        ; Call DOS interrupt to terminate the program

MAIN ENDP
END MAIN
