.model small
.stack 1000h
.data  
   msg1 db "Enter your desired : $"
   msg2 db 0dh, 0ah, "Your enter value is: $"
   
.code
main proc
    mov ax, @data
    mov ds, ax
    
    lea dx, msg1   
    mov ah, 9
    int 21h
    
    
    mov ah, 1
    int 21h
    mov bl, al
    
    
    lea dx, msg2
    mov ah, 9
    int 21h
    
    mov ah, 2
    mov dl, bl
    int 21h
    
    main endp
end main