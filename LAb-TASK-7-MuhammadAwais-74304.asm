                                   ;;;LOOP
.model small 
.stack 100h
.data 
msg db "Please enter the number: ","$" 
nl db 10,13,"$"
input1 db ? 
.code
 main proc 
 mov ax, @data
 mov ds, ax
;lea dx, msg
mov dx, offset msg
mov ah,9
int 21h 

mov ah,1
int 21h
mov input1,al
add input1,32

lea dx,nl
mov ah,9
int 21h    
 
 ; 1st rule loop is to assign a label.......like variable 
   ;reset operation
mov cx, 26       ; 2nd this is counter of loop 

mov dl,input1
repeat: ;;;start of loop
mov ah,2
int 21h    

add dl,1
loop repeat          ; 3rd is define closing boundary

mov ah,4ch
int 21h
main endp
end main