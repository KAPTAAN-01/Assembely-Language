.model small
.stack 100h
.data
    str1 db 'Riphah International University$'
    str2 db 'Islamabad Campus$'
    str3 db 'Computer Organization and Assembly Language$'

.code
main proc
mov ax, @data
mov ds, ax  

call DrawLine

    mov dx, offset str1
    call ShowString

    mov dx, offset str2
    call ShowString

    mov dx, offset str3
    call ShowString

    call DrawLine

    mov ah, 4ch
    int 21h
main endp

;  NewLine procedure
NewLine proc
    mov dl, 10
    mov ah, 2
    int 21h
    mov dl, 13
    mov ah, 2
    int 21h
    ret
NewLine endp  

;print lines
ShowString proc
   
    push dx

    mov ah, 9
    int 21h

    pop dx
   

    call NewLine
    ret
ShowString endp    



DrawLine proc
    push cx
    
    mov cx, 30     ;its 30 to print 30 dashes
    mov dl, '-'
    mov ah, 2

printDash:
    int 21h
    loop printDash

    
    pop cx

    call NewLine
    ret
DrawLine endp  



end main