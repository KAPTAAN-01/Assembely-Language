                                 .MODEL SMALL
.STACK 100H
.DATA
MSG1 DB 'Enter first digit : $'
MSG2 DB 0DH,0AH,'Enter second digit: $'
MSG3 DB 0DH,0AH,'Product = $'
MSG4 DB 0DH,0AH,'Quotient = $'
MSG5 DB 0DH,0AH,'Remainder = $'
TENS DB ?
ONES DB ?
.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX

    ; --- First digit ---
    LEA DX,MSG1
    MOV AH,9
    INT 21H
    MOV AH,1
    INT 21H
    SUB AL,48
    MOV BL,AL       ; first digit BL me save

    ; --- Second digit ---
    LEA DX,MSG2
    MOV AH,9
    INT 21H
    MOV AH,1
    INT 21H
    SUB AL,48
    ; Ab AL = second, BL = first

    ; --- Multiply ---
    MUL BL          ; AX = AL * BL
    ; AX after MUL = Product, e.g 7*8=56

    ; --- Product ko 2 digits me toro ---
    MOV BL,10
    DIV BL          ; AL = Tens, AH = Ones
    MOV TENS,AL
    MOV ONES,AH

    LEA DX,MSG3
    MOV AH,9
    INT 21H
    MOV DL,TENS
    ADD DL,48
    MOV AH,2
    INT 21H
    MOV DL,ONES
    ADD DL,48
    MOV AH,2
    INT 21H

    ; --- 85 / 4 ---
    MOV AL,85
    MOV AH,0
    MOV BL,4
    DIV BL          ; AL = 21 Quotient, AH = 1 Remainder
    MOV BH,AH       ; Remainder save
    MOV AH,0
    MOV BL,10
    DIV BL          ; AL = Tens of 21, AH = Ones of 21
    MOV TENS,AL
    MOV ONES,AH

    LEA DX,MSG4
    MOV AH,9
    INT 21H
    MOV DL,TENS
    ADD DL,48
    MOV AH,2
    INT 21H
    MOV DL,ONES
    ADD DL,48
    MOV AH,2
    INT 21H

    LEA DX,MSG5
    MOV AH,9
    INT 21H
    MOV DL,BH
    ADD DL,48
    MOV AH,2
    INT 21H

    MOV AH,4CH
    INT 21H
MAIN ENDP
END MAIN