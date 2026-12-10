                                                   ;;;LOOP
.model small 
.stack 100h
.data 
msg db "Please enter the number",10,13,"$"
.code
 main proc 
 mov ax, @data
 mov ds, ax
;lea dx, msg
mov dx, offset msg
mov ah,9
int 21h
    
mov dl, 'w' 
 ; 1st rule loop is to assign a label.......like variable 
mov ah,1
int 21h
sub al, 48
xor ah, ah   ;reset operation
mov cx, ax       ; 2nd this is counter of loop

repeat: ;;;start of loop
mov ah,2
int 21h 
loop repeat          ; 3rd is define closing boundary

mov ah,4ch
int 21h
main endp
end main