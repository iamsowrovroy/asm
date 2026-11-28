.model small
.stack 100h
.data
    buffer db 10, ?, 10 dup('$')  ; Buffer: Max 10 chars, 2nd byte stores count, rest for input
    msg db 13,10, "Enter a string: $"  ; Message to prompt user

.code
main proc
    mov ax, @data  ; Initialize data segment
    mov ds, ax

    ; Print message
    lea dx, msg
    mov ah, 9
    int 21h

    ; Take string input
    lea dx, buffer  ; Load buffer address
    mov ah, 0Ah     ; Function 10 - Buffered input
    int 21h

    ; Print new line
    mov dl, 13      ; Carriage return
    mov ah, 2
    int 21h
    mov dl, 10      ; Line feed
    int 21h

    ; Print entered string
    lea dx, buffer+2  ; Skip first 2 bytes (Max size, Length used)
    mov ah, 9
    int 21h

    ; Exit program
    mov ah, 4Ch
    int 21h

main endp
end main
