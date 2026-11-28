.model small
.stack 100h
.data
    a db "Enter your desired character: $"
    b db 10, 13, "Your pressed character is: $"
.code
main proc 
mov ax, @data
mov ds, ax

lea dx, a
mov ah, 09h
int 21h

mov ah, 1
int 21h

lea dx, b
mov ah, 09h
int 21h

mov dl, al
mov ah, 2
int 21h
mov ah, 4ch 
int 21h
main endp
end main