.model small
.stack 100h
.data
    arr DW '1','2','3','4' 

    arr2 DW 1,2,3,4  
    
    newLine DB 10,13,'$'

.code
main proc
    mov ax, @data
    mov ds, AX

    mov si, offset arr
    mov cx, 4
print1:
    mov dx, [si]    ; DW hai is liye pura DX lena hai, DB nahi
    mov ah, 02h
    int 21h
    add si, 2       ; DW ka 1 element = 2 byte, is liye ADD 2
    loop print1

    mov si, offset arr2
    add si, 6       ; Last element par jao, 0,2,4,6 = 6 par last hai
    mov cx, 4 
    
    lea dx, newLine
mov ah, 09h
int 21h  
    
print2:
    mov dx, [si]    ; DW se value nikali
    add dl, 48      ; 1 number ko '1' character banana
    mov ah, 02h
    int 21h
    sub si, 2       ; Reverse ke liye peeche jao, SUB 2
    loop print2

    mov ah,4ch
    int 21h
main endp
end main