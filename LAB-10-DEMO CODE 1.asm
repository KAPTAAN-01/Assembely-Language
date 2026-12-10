                                                 ; program print value 1,2,3,4 using array without loop
.model small
.stack 100h
.data
arr DB '1','2','3','4' 
arr2 DW 1,2,3,4
.code
main proc
mov ax, @data
mov ds, ax
mov si, offset arr ; 
mov dx, [si]
mov ah,2
int 21h
Mov dx, [si+1]

mov ah,2
int 21h

Mov dx, [si+2]

mov ah,2
int 21h

Mov dx, [si+3]

mov ah,2
int 21h	 
mov ah,4ch
int 21h
main endp
end main


