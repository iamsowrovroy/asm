.MODEL SMALL
.DATA
    a db "Enter the first number: $"
    b db 10, 13, "Enter the second number: $"
    c db 10, 13, "The multiplication is: $"
    


.CODE
MAIN PROC
   
    MOV AX, @data
    MOV DS, AX

    
    lea dx, a
    mov ah, 9
    int 21h

   
    mov ah, 1
    int 21h
    sub al, 48         
    mov a, al

   
    lea dx, b
    mov ah, 9
    int 21h

   
    mov ah, 1
    int 21h
    sub al, 48          
       
          
     mul a
     aam  
     
     mov bx, ax
     
    
    lea dx, c
    mov ah, 9
    int 21h



    mov ah,2
    mov dl, bh
    add dl, 48
    int 21h
    
    mov ah, 2        
    mov dl, bl
    add dl, 48
    int 21h          




    
    mov ah, 4Ch
    int 21h

MAIN ENDP
END MAIN
