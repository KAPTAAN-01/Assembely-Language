;;lab 4 demo task
;;reserve memory for whole program
;.model small   ; memory for code<=64KB and for data <=64 KB
;.stack 100h
;.data
;;all variables will declared / initialized here,   
;.code ; code section starts from here
;main proc  ; main functions starting point
;mov ah,1          ; input-1
;int 21h  ;;;; the input will be strored in AL as ascii
;;move input one in BL
;mov bh,al
;mov ah,1         ;input-2
;int 21h  ;;;; the input will be strored in AL as ascii
;add bh,al 
;;;;;;;output;;;;   we need to put the ascii of number in DL (DX)  
;mov dl, bh ; store ascii of 5 in DL 
;sub dl, 48
;mov ah, 2
;int 21h  
;;;;another output 
;mov dl, 'Z'
;mov ah,2
;int 21h
;
;mov ah, 4ch  ; ; ; service routine, it works like special buitin function
;int 21h
;main endp   ; end of main function
;end main   ; code section / program ends here 


;;;Task 1 ;;;;;;;;;; 

.model small
.stack 100h
.data
.code
main proc 
    
  ; mov ah,1    ;input 1
;   int 21h
   mov bh,3  
   
   mov ah,1  ;input 2
   int 21h
   
   add bh,al 
   
   mov dl,bh 
  ; sub dl, 48      
   mov ah,2
   int 21h
  


  mov ah, 4ch
  int 21h
main endp
end main
          
;;; Task 2 ;;;;  

;.model small
;.stack 100h
;.data
;.code
;main proc 
;    
;   mov ah,1    ;input 1
;   int 21h
;   mov bh,al  
;   
;   mov ah,1  ;input 2
;   int 21h  
;   mov bl,al
;            
;   sub bh,bl
;             
;              
;   mov ah,1  ;input 3
;   int 21h
;  
;   add bh,al
;    
;   
;   mov dl,bh       
;   mov ah,2
;   int 21h
;  
;
;
;  mov ah, 4ch
;  int 21h
;main endp
;end main
;


 ;; task 3;;;
;.model small
;.stack 100h
;.data
;.code
;main proc 
;    
;   mov ah,1    ;input 1
;   int 21h
;   mov bh,al
;   
;   sub bh,32  
;   
;    
;   
;   mov dl,bh       
;   mov ah,2
;   int 21h
;  
;
;
;  mov ah, 4ch
;  int 21h
;main endp
;end main
    