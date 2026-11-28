.model small
.stack 1000h
.data  
   msg1 db "Enter 1st number: $"
   msg2 db 0dh, 0ah, "Enter 2nd number: $" 
   msg3 db 0dh, 0ah, "Enter 3rd number: $" 
   msg4 db 0dh, 0ah, "Enter 4th number: $" 
   msg5 db 0dh, 0ah, "Your Sum is: $"
   
.code
main proc
    mov ax, @data
    mov ds, ax
    
    ; Show msg1
    lea dx, msg1   
    mov ah, 9
    int 21h
    
    ; Input 1
    mov ah, 1
    int 21h
    mov bl, al
    
    ; Show msg2
    lea dx, msg2
    mov ah, 9
    int 21h
    
    ; Input 2
    mov ah, 1
    int 21h 
    mov bh, al 
    
    ; Show msg3
    lea dx, msg3
    mov ah, 9
    int 21h
    
    ; Input 3
    mov ah, 1
    int 21h
    mov ch, al 
    
    ; Show msg4
    lea dx, msg4
    mov ah, 9
    int 21h
    
    ; Input 4
    mov ah, 1
    int 21h
    mov cl, al 
    
    ; Convert ASCII to numeric
    sub bl, 48
    sub bh, 48 
    sub ch, 48 
    sub cl, 48 
    
    ; Show msg5
    lea dx, msg5   
    mov ah, 9
    int 21h
    
    ; Sum calculation
    add bl, bh 
    add bl, ch
    add bl, cl
    
    ; Convert back to ASCII
    add bl, 48
    
    mov dl, bl
    mov ah, 2
    int 21h
    
    main endp
end main
