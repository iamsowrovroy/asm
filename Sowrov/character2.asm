.model small
.stack 100h
.data
.code
main proc

    mov dl, 't'
    mov ah, 2
    int 21h

    mov dl, 'h'
    mov ah, 2
    int 21h

    mov dl, 'e'
    mov ah, 2
    int 21h

    mov ah, 4Ch
    int 21h
main endp
end main
