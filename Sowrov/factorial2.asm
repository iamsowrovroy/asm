.model small
.stack 100h

.data
    arr db 5 dup(?)   ; Array to store 5 numbers
    prompt db "Enter 5 numbers in array: $"
    after_sort_prompt db "After sorting array: $"

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Print prompt to enter numbers
    mov ah, 09h
    lea dx, prompt
    int 21h

    ; Input loop to read 5 numbers from the user
    mov cx, 5
    lea bx, arr       ; Load the address of the array
    mov ah, 01h

input_loop:
    int 21h           ; Read character from user input
    mov [bx], al      ; Store the input in the array
    inc bx            ; Move to the next element
    loop input_loop   ; Repeat 5 times

    ; Bubble sort logic to sort the array in ascending order
    mov cx, 5         ; Outer loop counter
    dec cx            ; Start with 4 iterations

outer_loop:
    lea bx, arr       ; Load the address of the array
    mov si, 0         ; Inner loop index

inner_loop:
    mov al, [bx + si]        ; Load the current element (arr[i])
    mov dl, [bx + si + 1]    ; Load the next element (arr[i+1])

    cmp al, dl               ; Compare the two elements
    jle no_swap              ; If already in correct order, skip swap

    ; Swap the elements
    mov [bx + si], dl       ; Store the smaller number at the current index
    mov [bx + si + 1], al   ; Store the larger number at the next index

no_swap:
    inc si                   ; Move to the next index
    cmp si, cx               ; Compare index with the outer loop counter
    jl inner_loop            ; Continue inner loop if si < cx

    dec cx                   ; Decrement outer loop counter
    jnz outer_loop           ; Repeat if more passes are needed

    ; Print the newline and carriage return before displaying the sorted array
    mov ah, 02h
    mov dl, 10              ; Line feed (new line)
    int 21h

    mov dl, 13              ; Carriage return
    int 21h

    ; Print the sorted array
    mov ah, 09h
    lea dx, after_sort_prompt
    int 21h

    ; Output the sorted array
    lea bx, arr
    mov cx, 5
output_loop:
    mov dl, [bx]            ; Load the number from the array
    add dl, '0'             ; Convert to ASCII
    mov ah, 02h
    int 21h                 ; Print the number

    mov dl, ' '             ; Print space
    int 21h

    inc bx                  ; Move to the next element
    loop output_loop        ; Continue until all elements are printed

    ; Terminate program
    mov ah, 4Ch
    int 21h

main endp
end main
