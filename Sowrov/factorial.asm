.model small
.stack 100h

.data
    num dw 04h          ; Store the number whose factorial is to be computed (5)
    msg db 'Factorial of 4 is: $' ; Message to print

.code
main proc
    ; Initialize data segment
    mov ax, @data
    mov ds, ax
    
    ; Print the message
    mov ah, 09h          ; DOS interrupt to print string
    lea dx, msg          ; Load address of message into dx
    int 21h              ; Call DOS interrupt to print string

    ; Call fact procedure to compute the factorial
    call fact
    ; Store the result in num
    mov num, ax
    
    ; Convert result (in ax) to ASCII and print
    call print_num

    ; Exit the program
    mov ah, 4Ch          ; DOS interrupt to terminate the program
    int 21h              ; Call DOS interrupt to exit the program
main endp

fact proc near
    ; Factorial calculation
    mov ax, num          ; Load number (5) into ax
    mov cx, ax           ; Copy number to cx for loop control
    dec cx               ; Decrement cx by 1, to start the loop from (num - 1)

    ; Start of the loop to calculate factorial
again:
    mul cx                ; Multiply ax by cx (ax = ax * cx)
    dec cx                ; Decrement cx
    jnz again             ; If cx is not zero, repeat the loop

    ret
fact endp

print_num proc near
    ; Print the number stored in ax (Factorial result)
    ; First, convert the number in ax to ASCII and print it.
    ; We assume the result fits in a single byte (for small factorials like 5!)

    ; Convert ax to a character (ASCII)
    add ax, 30h           ; Convert to ASCII by adding '0' (30h)
    
    mov dl, al            ; Store the result in dl for printing
    mov ah, 02h           ; DOS interrupt for printing a single character
    int 21h               ; Call DOS interrupt to print the character

    ret
print_num endp

end main
