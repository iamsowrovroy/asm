.MODEL SMALL
.STACK 100H
.DATA

CR EQU 0DH
LF EQU 0AH

MSG1 DB 'Character A: $'
MSG2 DB 'Character B: $'

.CODE

MAIN PROC
    ; Initialize DS
    MOV AX, @DATA       ; Load data segment address
    MOV DS, AX          ; Initialize DS register

    ; Print 'Character A:'
    LEA DX, MSG1        ; Load address of MSG1
    MOV AH, 9           ; DOS function to display string
    INT 21H             ; Call DOS interrupt

    ; Load 'A' into DL and display it
    MOV DL, 'A'         ; Put 'A' into DL
    MOV AH, 2           ; DOS function to display a character
    INT 21H             ; Display 'A'

    ; New line
    MOV AH, 2           ; DOS function to move to next line
    MOV DL, CR
    INT 21H
    MOV DL, LF
    INT 21H

    ; Print 'Character B:'
    LEA DX, MSG2        ; Load address of MSG2
    MOV AH, 9           ; DOS function to display string
    INT 21H             ; Call DOS interrupt

    ; Load 'B' into DL and display it
    MOV DL, 'B'         ; Put 'B' into DL
    MOV AH, 2           ; DOS function to display a character
    INT 21H             ; Display 'B'

    ; Exit program
    MOV AH, 4CH         ; DOS function to exit program
    INT 21H             ; Exit

MAIN ENDP
END MAIN
