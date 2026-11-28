.model small
.stack 100h
.data
num dw 7        ; Input number (factorial of 5)
newline db 10, 13, "$"  ; Newline for output

.code
main proc
    mov ax, @data
    mov ds, ax

    call fact   ; Call factorial function

    ; Print result (AX contains factorial)
    call printnum

    ; Exit program
    mov ah, 4Ch
    int 21h
main endp

; -----------------------
; Factorial Function
; -----------------------
fact proc near
    mov ax, num   ; AX = num (starting value)
    mov cx, num   ; CX = num (loop counter)
    dec cx        ; CX = num - 1

factorial_loop:
    mul cx        ; AX = AX * CX
    dec cx        ; Decrement counter
    jnz factorial_loop  ; Repeat if CX != 0
    ret
fact endp

; -----------------------
; Print Number (AX)
; -----------------------
printnum proc near
    push ax
    push bx
    push cx
    push dx

    mov bx, 10   ; Decimal base
    xor cx, cx   ; CX will count digits

next_digit:
    xor dx, dx   ; Clear DX before division
    div bx       ; AX / 10, remainder in DX
    push dx      ; Store remainder (digit)
    inc cx       ; Increase digit count
    test ax, ax  ; Check if AX is zero
    jnz next_digit

print_digits:
    pop dx       ; Get last stored digit
    add dl, '0'  ; Convert to ASCII
    mov ah, 02h  ; DOS print character
    int 21h
    loop print_digits  ; Repeat for all digits

    ; Print newline
    lea dx, newline
    mov ah, 09h
    int 21h

    pop dx
    pop cx
    pop bx
    pop ax
    ret
printnum endp

end main
