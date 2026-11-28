;factorial for 3
.model small
.stack

.code
main proc
    mov cl, 3
    mov al, 1
    
    top:
    mul cl
    dec cl
    jnz top
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h
    
    mov ah, 4ch
    int 21h
    main endp
end main
    
    