;SAMPLE CODE-1
;;variable....
.model small
.stack 100h
.data   ;..... variables are defined in this section 
;creating variable.... initialize, declare
;;; int msg; int msg = 5;
msg DB '4'
msg1 DB ? 
 

txt2 db "The Sum of both number is: $"

nl db 10,13,"$" 
spc db "  $"
.code
main proc
    ;get refernce of DATA SECTION using the following code...
mov ax, @data  
mov ds, ax  

mov msg1, '3' 
 
lea dx, spc
mov ah,9           
int 21h  

mov dl, msg
mov ah, 2
int 21h
mov dl, " "       ;print 4+9
mov ah,2           
int 21h 
mov dl, 43 
mov ah, 2
int 21h
mov dl, " "       
mov ah,2           
int 21h
mov dl, msg1
mov ah, 2
int 21h


lea dx, nl
mov ah,9            ; service routine for printing a series of characters
int 21h
lea dx, nl
mov ah,9            ; service routine for printing a series of characters
int 21h


 

lea dx, spc
mov ah,9           
int 21h  
                  ;print the sum of numbers
lea dx, txt2
mov ah,9           
int 21h 
 
mov dl, msg
add dl, msg1
sub dl, 48    

mov ah,2       ; output
int 21h
mov ah,4ch
int 21h
main endp
end main
