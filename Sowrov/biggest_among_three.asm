;largest among three numbers
.model small
.stack 100h
.data
a db ?
b db ?
c db ?

.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 1
    int 21h
    mov a, al
    
    mov ah, 1
    int 21h
    mov b,al
    
    mov ah,1
    int 21h
    mov c, al   
    
    mov bl, a
    
    cmp bl, b
    jng numb    
    
    cmp bl, c
    jng numc
    
    mov dl, a
    jmp display
    
    numb:
    mov bl, b
    cmp bl, c
    jng numc
    
    mov dl, b
    jmp display
    
    numc:
    mov dl, c
    jmp display   
    
    display:    
    mov ah, 2
    int 21h
    
    main endp
end main