                                               ; Compare two digits and find greater number

.model small
.stack 100h

.data

msg1 DB 'Enter first number: $'
msg2 DB 'Enter second number: $'

greater DB ' is greater than $'
less DB ' is less than $'
equal DB 'Both numbers are equal$'

nl DB 0Dh,0Ah,'$'

.code

main proc

mov ax, @data
mov ds, ax

; Print first message

mov dx, offset msg1
mov ah, 9
int 21h

; Input first number

mov ah, 1
int 21h

sub al, 30h
mov bl, al

; Next line

lea dx, nl
mov ah, 9
int 21h

; Print second message

mov dx, offset msg2
mov ah, 9
int 21h

; Input second number

mov ah, 1
int 21h

sub al, 30h
mov bh, al

; Next line

lea dx, nl
mov ah, 9
int 21h

; Compare numbers

cmp bl, bh

jg first_greater
jl second_greater
je numbers_equal


first_greater:

; Display first number

mov dl, bl
add dl, 30h
mov ah, 2
int 21h

; Display message

mov dx, offset greater
mov ah, 9
int 21h

; Display second number

mov dl, bh
add dl, 30h
mov ah, 2
int 21h

jmp exit


second_greater:

; Display first number

mov dl, bl
add dl, 30h
mov ah, 2
int 21h

; Display message

mov dx, offset less
mov ah, 9
int 21h

; Display second number

mov dl, bh
add dl, 30h
mov ah, 2
int 21h

jmp exit


numbers_equal:

mov dx, offset equal
mov ah, 9
int 21h

jmp exit


exit:

mov ah, 4Ch
int 21h

main endp
end main