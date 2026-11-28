.model small
.stack 100h

.code 
main PROC
    mov cx, 26
    mov ah, 02h
    mov dl, 'a'
    l1:
    int 21h
    inc dl
    loop l1
    mov ah, 4ch
    int 21h
main ENDP
end main