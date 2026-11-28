.model small
.data
en db 'Enter a number: $'
n dw 0
un db 13, 10, 'You entered: $'

.code 
main proc
    ; Display the prompt message
    mov dx, offset en
    mov ah, 9
    int 21h
    
    ; Initialize the number to 0
    mov n, 0
    mov bl, 10   ; base 10 for the number input
    
input:
    ; Take input character
    mov ah, 1
    int 21h
    cmp al, 13   ; Check for Enter key (ASCII 13)
    je next      ; If Enter is pressed, jump to next step
    sub al, 30h  ; Convert from ASCII to integer
    mov ah, 0
    mov cx, ax   ; Store the current input digit
    mov ax, n    ; Load current number
    mul bl       ; Multiply current number by 10
    add ax, cx   ; Add the new digit to the number
    mov n, ax    ; Store the result back to 'n'
    jmp input    ; Repeat input loop
    
next:
    ; Display the message "You entered: "
    lea dx, un
    mov ah, 9
    int 21h
    
    ; Prepare to display the number in 'n'
    mov ax, n    ; Load the number to display
    mov dx, 0    ; Clear dx for division
    mov bx, 10   ; Base 10 for decimal number
    mov cx, 0    ; Digit counter
    
    ; Loop to divide the number and get each digit
l1:
    div bx       ; Divide AX by 10, result in AX, remainder in DX
    push dx      ; Save remainder (digit) on stack
    mov dx, 0    ; Clear DX for next division
    inc cx       ; Increment the digit counter
    cmp ax, 0    ; Check if there are more digits
    jne l1       ; If not, continue to print the digits
    
    ; Display the digits in reverse order
    mov ah, 2    ; Function to display a character
l2:
    pop dx       ; Pop the digit from stack
    add dl, 48   ; Convert digit to ASCII
    int 21h      ; Display the character
    loop l2      ; Repeat for all digits
    
    ret
main endp 
end main
