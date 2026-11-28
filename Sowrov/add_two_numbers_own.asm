.model small
.stack 1000h
.data  
   msg1 db "enter 1st number : $"
   msg2 db 0dh, 0ah, "enter 2nd number: $" 
   msg3 db 0dh, 0ah, "Your Sum is: $"
   
.code
main proc
    mov ax, @data
    mov ds, ax
    ;show msg 1
    lea dx, msg1   
    mov ah, 9
    int 21h
    
    ;iput 1
    mov ah, 1
    int 21h
    mov bl, al
    
     ;mes 2
    lea dx, msg2
    mov ah, 9
    int 21h
     ;input 2
    mov ah, 1
    int 21h 
    mov bh,al 
    
    
    sub bh,48
    sub bl,48 
    
    
    ;msg3
    lea dx, msg3   
    mov ah, 9
    int 21h
    
  
     
    ;sum
    add bh,bl 
    
    add bh,48
    
    mov dl,bh
    mov ah,2
    int 21h
    
    
    main endp
end main