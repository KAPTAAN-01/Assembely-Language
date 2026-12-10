; Find Largest and Smallest Number of an 8-bit Array

.model small
.stack 100h

.data

arr DB 5 DUP(0)

msg1 DB 'Enter 5 numbers: $'
msg2 DB 'Array    : $'
msg3 DB 'Largest  : $'
msg4 DB 'Smallest : $'

nl DB 0Dh,0Ah,'$'

.code

main proc

mov ax, @data
mov ds, ax

; message 1

mov dx, offset msg1
mov ah, 9
int 21h

; Input numbers

mov si, offset arr
mov cx, 5

inputArray:

mov ah, 1
int 21h

sub al, 30h
mov [si], al

inc si



mov dl, 032
mov ah, 2
int 21h

loop inputArray

 
lea dx, nl
mov ah, 9
int 21h
           
; Display array           
mov dx, offset msg2
mov ah, 9
int 21h

mov si, offset arr
mov cx, 5

displayArray:

mov dl, [si]
add dl, 30h
mov ah, 2
int 21h


mov dL, 032
mov ah, 2
int 21h

inc si

loop displayArray




lea dx, nl
mov ah, 9
int 21h


; Find largest number

mov si, offset arr

mov al, [si]
mov bl, al

inc si
mov cx, 4

findLargest:

mov al, [si]

cmp al, bl
jbe skipLargest       ;SKIPS IF BL IS EQUAL OR SMALLER

mov bl, al

skipLargest:

inc si
loop findLargest

;DISPLAY LARGEST

mov dx, offset msg3
mov ah, 9
int 21h

mov dl, bl
add dl, 48
mov ah, 2
int 21h


lea dx, nl
mov ah, 9
int 21h


; FIND SMALLEST

mov si, offset arr

mov al, [si]
mov bl, al

inc si
mov cx, 4

findSmallest:

mov al, [si]

cmp al, bl
jae skipSmallest        ;SKIPS IF BL IS EQUAL OR GREATER

mov bl, al

skipSmallest:

inc si
loop findSmallest


; DISPLAY SMALLEST

mov dx, offset msg4
mov ah, 9
int 21h

mov dl, bl
add dl, 48
mov ah, 2
int 21h


mov ah, 4Ch
int 21h

main endp
end main