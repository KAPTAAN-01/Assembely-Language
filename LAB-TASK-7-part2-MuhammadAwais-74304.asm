                                   ;;;LOOP
.model small 
.stack 100h
.data 
msg db "Please enter the number: ","$" 
nl db 10,13,"$"
input1 db ? 
cin db ?

print db "Riphah$"   
coma db ?
.code
 main proc 
 mov ax, @data
 mov ds, ax
;lea dx, msg
mov dx, offset msg
mov ah,9
int 21h  

mov coma,044

mov ah,1
int 21h  
sub al,48
mov cin,al


lea dx,nl
mov ah,9
int 21h    
 
 ; 1st rule loop is to assign a label.......like variable 
   ;reset operation  
   
xor ah, ah   ;reset operation
mov al, cin
mov cx, ax       ; 2nd this is counter of loop 


repeat: ;;;start of loop

mov dx, offset print
mov ah,9
int 21h 

mov dl, coma
mov ah, 2
int 21h  

mov dl,032
mov ah,2
int 21h 
    

loop repeat          ; 3rd is define closing boundary

mov ah,4ch
int 21h
main endp
end main