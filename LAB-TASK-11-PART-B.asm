.model small
.stack 100h

.data
PRICES DW 120, 250, 75, 300, 410
TOTAL DW 0
AVERAGE DW 0

msg1 DB 'The prices are: $'
msg2 DB 'Total Sum is: $'
msg3 DB 'Average is: $'
nl DB 0Dh, 0Ah, '$'
space DB ' $'

.code
main proc
    mov ax, @data
    mov ds, ax

    
    mov dx, offset msg1
    mov ah, 9
    int 21h

    mov si, offset PRICES
    mov cx, 5

printPrices:
    mov ax, [si]
    call PrintNum

    mov dx, offset space
    mov ah, 9
    int 21h

    add si, 2
    loop printPrices

    call NewLine

    
    mov si, offset PRICES
    mov cx, 5
    xor bx, bx

addLoop:
    mov ax, [si]
    add bx, ax
    add si, 2
    loop addLoop

    mov TOTAL, bx

    mov dx, offset msg2
    mov ah, 9
    int 21h

    mov ax, TOTAL
    call PrintNum

    call NewLine

    
    mov ax, TOTAL
    xor dx, dx
    mov bx, 5
    div bx
    mov AVERAGE, ax

    mov dx, offset msg3
    mov ah, 9
    int 21h

    mov ax, AVERAGE
    call PrintNum

    mov ah, 4Ch
    int 21h
main endp


NewLine proc
    lea dx, nl
    mov ah, 9
    int 21h
    ret
NewLine endp


PrintNum proc
    push ax
    push bx
    push cx
    push dx

    xor cx, cx
    mov bx, 10

getDigits:
    xor dx, dx
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne getDigits

printDigits:
    pop dx
    add dl, 30h
    mov ah, 2
    int 21h
    loop printDigits

    pop dx
    pop cx
    pop bx
    pop ax
    ret
PrintNum endp

end main