; lab - 5 coding example
.model small
.stack 100h
.data
.code
main proc 
    
;;;-------input 1-----------------------------------------------
mov ah,1  ; input will store in AL         
int 21h                                    
mov bl, al                                       
;;;;---nextline----------
mov dl, 10          ; nextline
mov ah,2
int 21h 
mov dl, 13          ; carriage return
mov ah,2
int 21h
;;;-------input 2-----------------------------------------------
mov ah,1  ; input will store in AL         
int 21h                                    
mov bh, al                                       
;;;;---nextline---------
mov dl, 10          ; nextline
mov ah,2
int 21h 
mov dl, 13          ; carriage return
mov ah,2
int 21h

;;;-------input 3-----------------------------------------------
mov ah,1  ; input will store in AL         
int 21h                                    
mov ch, al                                       
;;;;---nextline-------
mov dl, 10          ; nextline
mov ah,2
int 21h 
mov dl, 13          ; carriage return
mov ah,2
int 21h 

;;;-------input 4-----------------------------------------------
mov ah,1  ; input will store in AL         
int 21h                                    
mov cl, al                                       
;;;;---nextline-----------
mov dl, 10          ; nextline
mov ah,2
int 21h 
mov dl, 13          ; carriage return
mov ah,2
int 21h
;;;---------------------------------------------------------  
;;;;print answer in nextlie  
mov dl, 10          ; nextline
mov ah,2
int 21h 
mov dl, 13 ; carriage return
mov ah,2
int 21h
;;-----output 1------------------  
mov dl, cl
mov ah,2
int 21h  

;;;;print answer in nextlie  
mov dl, 10          ; nextline
mov ah,2
int 21h 
mov dl, 13 ; carriage return
mov ah,2
int 21h
;;----------output 2-------------  
mov dl, ch
mov ah,2
int 21h

;;;;---------------Next Line  
mov dl, 10          ; nextline
mov ah,2
int 21h 
mov dl, 13          ; carriage return
mov ah,2
int 21h
;;------------output 3-----------  
mov dl, bh
mov ah,2
int 21h
  
;;;;------------Next Line  
mov dl, 10          ; nextline
mov ah,2
int 21h 
mov dl, 13          ; carriage return
mov ah,2
int 21h
;;------------output 4-----------  
mov dl, bl
mov ah,2
int 21h   
   
mov ah,4ch ; exit()
int 21h
main endp
end main