   
;PRINT SOWROV

.MODEL SMALL
.STACK 100H
.DATA

MSG DB 'SOWROV$'  ; Message to display, terminated with $

.CODE

MAIN PROC
    ; Initialize DS
    MOV AX, @DATA        ; Load data segment address
    MOV DS, AX           ; Initialize DS register
    
    ; Print the message
    LEA DX, MSG          ; Load address of MSG
    MOV AH, 9            ; DOS function: display string
    INT 21H              ; Call DOS interrupt to print the string
    
 
MAIN ENDP
    END MAIN
