.model small
.stack 100h

.data
    str1 db "Enter the string which you want to reverse: $"
    str3 db 13,10,"The reverse order string is: $"
    buffer db 100    ; Reserve space for up to 100 characters

.code
main proc
    ; Initialize the data segment
    mov ax, @data
    mov ds, ax

    ; Display prompt message
    mov ah, 09h
    lea dx, str1
    int 21h

    ; Read user input
    lea si, buffer      ; SI points to the buffer
    mov cx, 0           ; Clear character counter (CX)

pushin:
    mov ah, 01h         ; DOS function to read a character
    int 21h             ; Call DOS interrupt to read character
    mov bl, al          ; Store the input character in BL
    
    cmp bl, 0Dh         ; Check if the character is Enter (0Dh = CR)
    je newline          ; If Enter is pressed, jump to newline handling
    
    mov [si], al        ; Store the character in the buffer
    inc si              ; Move the pointer to the next buffer location
    inc cx              ; Increment character counter
    jmp pushin          ; Loop to read more characters

newline:
    ; Print a newline (Carriage Return + Line Feed)
    mov ah, 02h         ; DOS function to print a character
    mov dl, 0Dh         ; Carriage Return (CR)
    int 21h
    mov dl, 0Ah         ; Line Feed (LF)
    int 21h

    ; Display the reverse order string message
    mov ah, 09h
    lea dx, str3
    int 21h

    ; Print the stored characters in reverse order
    lea si, buffer      ; Reload the buffer pointer
    add si, cx          ; Move SI to the end of the buffer (after last character)
    dec si              ; Step back one byte to point to the last character

print_reverse_loop:
    mov al, [si]        ; Load character from buffer
    or al, al           ; Check if it's null (end of string)
    jz done             ; If null, end loop
    
    mov dl, al          ; Load character into DL for printing
    mov ah, 02h         ; DOS function to print a character
    int 21h
    dec si              ; Move backward to the previous character in the buffer
    loop print_reverse_loop  ; Loop through characters in reverse order

done:
    ; Exit the program
    mov ah, 4Ch         ; DOS function to terminate the program
    int 21h

main endp
end main
