                                                     ; Compare two digits using CMP and JE/JNE

.model small
.stack 100h

.data

msg1 DB 'Enter first number: $'
msg2 DB 'Enter second number: $'
msg3 DB 'Numbers are equal$'
msg4 DB 'Numbers are not equal$'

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

je equal

jne not_equal

equal:

mov dx, offset msg3
mov ah, 9
int 21h

jmp exit

not_equal:

mov dx, offset msg4
mov ah, 9
int 21h

exit:

mov ah, 4Ch
int 21h

main endp
end main