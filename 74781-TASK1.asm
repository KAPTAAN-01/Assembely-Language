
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
mov cx, 4    ; counter for array print with loop
printA: 
mov dx, [si+3]
mov ah,2
int 21h           
DEC si    ;dec, inc ;;;increment and decrement
loop printA


mov ah,4ch
int 21h
main endp
end main