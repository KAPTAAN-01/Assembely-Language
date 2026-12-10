.model small
.stack 100h
.data
    msg db 'Enter N (1-9): $'
    N db ?

.code
main proc
    mov ax, @data
    mov ds, ax

    mov dx, offset msg
    mov ah, 9
    int 21h

    mov ah, 1
    int 21h
    sub al, 48
    mov N, al
    call NewLineProc

    
    mov bl, 1
upLoop:
    mov al, N
    cmp bl, al
    jg downStart

    mov cx, 0
    mov cl, bl
    call PrintStars
    inc bl
    jmp upLoop

downStart:
    mov bl, N
    dec bl
downLoop:
    cmp bl, 0
    je done

    mov cx, 0
    mov cl, bl
    call PrintStars
    dec bl
    jmp downLoop

done:
    mov ah, 4ch
    int 21h
main endp

PrintStars proc
    push ax
    push cx
    push dx

    mov dl, '*'
    mov ah, 2
starLoop:
    int 21h
    loop starLoop

    pop dx
    pop cx
    pop ax

    call NewLineProc
    ret
PrintStars endp

NewLineProc proc
    mov dl, 10
    mov ah, 2
    int 21h
    mov dl, 13
    mov ah, 2
    int 21h
    ret
NewLineProc endp

end main