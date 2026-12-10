
; Input numbers in array and calculate sum

.model small
.stack 100h

.data
arr DB 20 DUP(0)
SUM DW 0
count DB 0

msg DB 'Please Enter the length of array: $'
msg2 DB 'Enter the Numbers: $'
msg3 DB 'The sum of these numbers is stored in SUM: $'
msg4 DB 'SUM IS: $'

nl DB 0Dh,0Ah,'$'

.code
main proc

mov ax, @data
mov ds, ax

; Print message

mov dx, offset msg
mov ah, 9
int 21h

; Input array length

mov ah, 1
int 21h

sub al, 30h
mov count, al
mov cl, al
mov ch, 0

; Next line

lea dx, nl
mov ah, 9
int 21h

; Print input message

mov dx, offset msg2
mov ah, 9
int 21h
           
lea dx, nl
mov ah, 9
int 21h
           
           
; Input numbers in array

mov si, offset arr
mov cl, count
mov ch, 0

inputA:

mov ah, 1
int 21h

sub al, 30h
mov [si], al

inc si

lea dx, nl
mov ah, 9
int 21h

loop inputA

; Add array elements

mov si, offset arr
mov cl, count
mov ch, 0
mov bx, 0

addA:

mov al, [si]
mov ah, 0
add bx, ax

inc si
loop addA

; Store result in SUM

mov SUM, bx

; Print result message

mov dx, offset msg3
mov ah, 9
int 21h

lea dx, nl
mov ah, 9
int 21h

; Print SUM IS

mov dx, offset msg4
mov ah, 9
int 21h

; Display SUM

mov ax, SUM
mov bl, 10
div bl

mov bh, ah

; Display tens digit

mov dl, al
add dl, 30h
mov ah, 2
int 21h

; Display ones digit

mov dl, bh
add dl, 30h
mov ah, 2
int 21h

; Exit program

mov ah, 4Ch
int 21h

main endp
end main
