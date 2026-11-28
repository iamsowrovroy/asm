.model small
.stack 100h
.data 
msg db "Hello world !$"
newline db, 0dh, 0ah, "$"

.code 
displayMessage macro 
 lea dx, msg 
 mov ah, 09h
 int 21h

 lea dx, newline
 mov 09ah
 int 21h
 endm 
 
 main proc 
 mov ax, @data
 mov ds, ax 
 mov cx, 5
 print
 displayMessage
 print
 loop print 
 mov ah, 4ch 
 int 21h
 