                                                 .MODEL SMALL
.STACK 100H
.DATA
MSG1 DB 'Enter first digit : $'
MSG2 DB 0DH,0AH,'Enter second digit: $'
MSG3 DB 0DH,0AH,'Sum = $'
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
    MOV BL,AL       ; first digit save

    ; --- Second digit ---
    LEA DX,MSG2
    MOV AH,9
    INT 21H
    MOV AH,1
    INT 21H
    SUB AL,48
    ; Ab AL = second, BL = first

    ; --- Add + AAA ---
    ADD AL,BL       ; AL = sum
    MOV AH,0        ; AH clear karna lazmi hai
    AAA             ; Decimal adjust
    ; AAA ke baad AH = Tens, AL = Ones
    MOV TENS,AH
    MOV ONES,AL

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

    MOV AH,4CH
    INT 21H
MAIN ENDP
END MAIN