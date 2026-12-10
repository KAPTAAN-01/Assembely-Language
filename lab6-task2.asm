;SAMPLE CODE-1
;;variable....
.model small
.stack 100h
.data   ;..... variables are defined in this section 
;creating variable.... initialize, declare
;;; int msg; int msg = 5;
input1 db ?
input2 db ? 
input3 db ?
 
txt1 db "  Please enter the first number: $"
txt2 db "  Please enter the Second number: $" 
txt3 db "  Please enter the Third number: $"
txt4 db "  Input : $"

nl db 10,13,"$" 

.code
main proc
    ;get refernce of DATA SECTION using the following code...
mov ax, @data  
mov ds, ax  

lea dx, txt1
mov ah,9
int 21h              ;;input 1

mov ah,1
int 21h
mov input1,al  

 
lea dx,nl
mov ah,9
int 21h
lea dx,nl
mov ah,9
int 21h
 
lea dx, txt2
mov ah,9
int 21h
                       ;;input 2
mov ah,1
int 21h
mov input2,al

lea dx,nl
mov ah,9
int 21h
lea dx,nl
mov ah,9
int 21h          
          
lea dx, txt3
mov ah,9
int 21h

mov ah,1                  ;input 3
int 21h
mov input3,al
              
              
lea dx,nl
mov ah,9
int 21h             ;next line
lea dx,nl
mov ah,9
int 21h

              
lea dx,txt4
mov ah,9               ;tab space
int 21h  

mov dl, input1
mov ah,2
int 21h

mov dl,9
mov ah,2
int 21h

mov dl, input2
mov ah,2
int 21h 

mov dl,9
mov ah,2
int 21h

mov dl, input3
mov ah,2
int 21h
             

mov ah,4ch
int 21h
main endp
end main
