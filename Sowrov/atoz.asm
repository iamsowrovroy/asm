;a to z alphabet print
.model small
.stack 100h

.code
main proc
    mov cx, 26            ; Set loop counter for 26 characters (A-Z)
    mov ah, 02h           ; DOS function to display a character
    mov dl, 'A'           ; Load the ASCII value of 'A' into DL

l1:
    int 21h               ; Call DOS interrupt to print the character in DL
    inc dl                ; Move to the next character (B, C, D, ...)
    loop l1               ; Decrement CX and repeat the loop if CX != 0

    mov ah, 4Ch           ; DOS function to terminate the program
    int 21h               ; Exit the program

main endp
end main
