                                                                 ; lab - 5 coding example
.model small
.stack 100h
.data
.code
main proc
mov ah,1  ; input will store in AL         ;;;; ah=1, al=0, dl=0
int 21h                        ;;;; ah=1, al=3, dl=0
mov bl, al                    ;;;; ah=1, al=3, dl=3      
;;;;---nextline----------------------------------------------
mov dl, 10          ; nextline
mov ah,2
int 21h 
mov dl, 13 ; carriage return
mov ah,2
int 21h
;;;---------------------------------------------------------
mov ah,1  ; input will store in AL ;;;; ah=1, al=3, dl=3
int 21h                         ;;;; ah=1, al=2, dl=3
sub bl,al      ; 
add bl,48     
;;;;print answer in nextlie  
mov dl, 10          ; nextline
mov ah,2
int 21h 
mov dl, 13 ; carriage return
mov ah,2
int 21h
;;-----------------------  
mov dl, bl
mov ah,2
int 21h    

mov ah,4ch ; exit()
int 21h
main endp
end main