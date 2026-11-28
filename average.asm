.model small
.stack 100h
.data
    msg1 db "Enter a number: $"
    msg2 db "The average is: $"
    newline db 10, 13, "$"   ; Newline for output
    sum dw 0                 ; To store the sum of numbers
    num db 0                 ; Temporary space for user input
    avg db 0                 ; Space to store average

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Initialize sum to 0
    xor ax, ax
    mov word ptr sum, ax

    ; Loop to get 5 numbers from user
    mov cx, 5      ; We will take 5 inputs

get_input:
    ; Prompt user for input
    lea dx, msg1
    mov ah, 09h
    int 21h

    ; Read user input (multiple characters to handle multi-digit input)
    xor bx, bx      ; BX will store the full number (multiplied by 10 on each digit)
    lea dx, num
    mov ah, 01h

get_digit:
    int 21h         ; Get one character from user input
    cmp al, 0Dh     ; Check for Enter key (Carriage Return)
    je done_input   ; If Enter is pressed, end input
    sub al, '0'     ; Convert ASCII to integer
    mov ah, 0       ; Clear AH before multiplying BX by 10
    mov cx, bx      ; Copy BX into CX
    mov bx, 10
    mul bx          ; AX = AX * 10
    add ax, cx      ; Add previous value to AX (to accumulate the number)
    mov bx, ax      ; Store back the result into BX (full number)
    jmp get_digit

done_input:
    ; Add the number to the sum
    mov ax, bx      ; Move the number from BX to AX
    add word ptr sum, ax

    ; Print a newline after every input
    lea dx, newline
    mov ah, 09h
    int 21h

    ; Repeat for the next number
    loop get_input

    ; Now we have the sum of the 5 numbers in the sum variable
    ; Calculate the average by dividing the sum by 5
    mov ax, word ptr sum
    mov cx, 5
    xor dx, dx
    div cx          ; AX = sum / 5, quotient in AL (average), remainder in AH

    ; Store the average for later use
    mov [avg], al

    ; Print the message "The average is:"
    lea dx, msg2
    mov ah, 09h
    int 21h

    ; Print the average result (average in AL)
    lea dx, avg
    mov al, [avg]     ; Load the average to AL
    add al, '0'       ; Convert the result back to ASCII
    mov dl, al
    mov ah, 02h
    int 21h

    ; Print newline after the average
    lea dx, newline
    mov ah, 09h
    int 21h

    ; Exit program
    mov ah, 4Ch
    int 21h
main endp
end main
