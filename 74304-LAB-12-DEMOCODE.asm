sample task
.model small
.stack 100h
.data
.code
addNum macro al, bl
add al, bl 
push ax
mov bp,sp
call displayNum    
endm      
main proc
mov ah,1
int 21h
mov bl, 4

addNum al, bl  ;call the macro   
jmp exit
main endp
displayNum proc
call nextline
push ax
push dx   
mov dx, [bp]
mov ah,2
int 21h
ret    
displayNum endp

nextline proc
    mov dl, 10
    mov ah,2
    int 21h
     mov dl, 13
    mov ah,2
    int 21h
    ret
nextline endp    
exit:
mov ah,4ch
int 21h
end main