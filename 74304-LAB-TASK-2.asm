.model small
.stack 100h

.data
    msg1 db 'Enter first digit : $'
    msg2 db 'Enter second digit: $'
    msg3 db 'Sum = $'
    msg4 db 'Difference = $'

    N1 db ?
    N2 db ?

PRINT macro s
    call NewLineProc
    mov dx, offset s
    mov ah, 9
    int 21h
endm

ADDNUM macro a, b
    mov al, a
    sub al, 48

    mov bl, b
    sub bl, 48

    add al, bl
    aam                ;USED TO SPLIT VALUES LIKE 14 WHICH ARE GREATER THAN 9

    mov cl, al

    cmp ah, 0
    je ONES

    mov dl, ah
    add dl, 48
    mov ah, 2
    int 21h

ONES:
    mov dl, cl
    add dl, 48  
    mov ah, 2
    int 21h

endm

SUBNUM macro a, b
    mov al, a
    mov bl, b

    cmp al, bl
    jae FIRSTBIG

    sub bl, al
    mov cl, bl

    mov dl, '-'
    mov ah, 2
    int 21h

    mov dl, cl
    add dl, 48
    jmp FINISH

FIRSTBIG:
    sub al, bl
    mov dl, al
    add dl, 48 
   

FINISH: 
 mov ah, 2
 int 21h
 
endm

.code

main proc
    mov ax, @data
    mov ds, ax

    PRINT msg1
    mov ah, 1
    int 21h
    mov N1, al

    PRINT msg2
    mov ah, 1
    int 21h
    mov N2, al

    PRINT msg3
    ADDNUM N1, N2
    
    PRINT msg4
    SUBNUM N1, N2
    

    mov ah, 4ch
    int 21h
main endp

NewLineProc proc
    mov dl, 13
    mov ah, 2
    int 21h

    mov dl, 10
    mov ah, 2
    int 21h

    ret
NewLineProc endp

end main