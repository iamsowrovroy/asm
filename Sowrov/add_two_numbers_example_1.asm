.model small 
.data
str1 db "Enter first number: $"
str2 db 13,10,"Enter second number: $"
str3 db 13,10,"The sum is: $"
.code

main:  ; Correct label definition

    ; Initialize data segment
    mov ax, @data
    mov ds, ax

    ; Prompt for the first number
    lea dx, str1
    mov ah, 9
    int 21h
    mov ah, 1      ; Read a single character from the user
    int 21h
    mov bl, al     ; Store first input in BL (ASCII)

    ; Prompt for the second number
    lea dx, str2
    mov ah, 9
    int 21h
    mov ah, 1      ; Read second number
    int 21h
    mov bh, al     ; Store second input in BH (ASCII)

    ; Convert the characters to integers (subtract ASCII '0' from each)
    sub bh, 48
    sub bl, 48

    ; Display the result prompt
    lea dx, str3
    mov ah, 9
    int 21h   

    ; Add the two numbers
    add bh, bl     ; Add the two numbers

    ; Convert the result back to ASCII
    add bh, 48     ; Convert sum back to ASCII

    ; Print the result
    mov dl, bh
    mov ah, 2      ; Output character
    int 21h

    ; Exit program
    mov ah, 4Ch
    int 21h

end main  ; Correctly end the procedure
