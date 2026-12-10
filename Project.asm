
.model small
.stack 100h

.data

; ==========================================
; MINI FIREWALL MANAGEMENT SYSTEM
; Maximum Rules = 30
; ==========================================

menu db 13,10,'====================================',13,10
     db '      MINI FIREWALL MANAGEMENT',13,10
     db '====================================',13,10
     db '1. Add Firewall Rule',13,10
     db '2. Simulate Network Traffic',13,10
     db '3. Block a Port',13,10
     db '4. Unblock a Port',13,10
     db '5. View Firewall Rules',13,10
     db '6. View Traffic History',13,10
     db '7. Security Statistics',13,10
     db '8. Exit',13,10
     db 'Enter Choice: $'

; Common service ports
; 0 = BLOCK, 1 = ALLOW

rulePorts dw 20,21,22,23,25,53,80,110,123,143
          dw 443,445,465,587,993,995
          dw 1433,3306,3389,5432,8080,8443
          dw 8 dup(0)

ruleAction db 0,0,1,0,1,1,1,1,1,1
           db 1,0,1,1,1,1
           db 0,0,0,0,1,1
           db 8 dup(0)

ruleCount dw 22
maxRules dw 30

; Traffic history
historyPorts dw 30 dup(0)
historyAction db 30 dup(0)
historyCount dw 0

; Statistics
totalRequests dw 0
allowCount dw 0
blockCount dw 0

; Input variables
searchPort dw 0
numValue dw 0
digitValue dw 0
tenValue dw 10
digitCount dw 0
invalidFlag db 0

; IP input buffer
ipInput db 15,0,16 dup(0)

; Messages
msgPort db 13,10,'Enter Port Number: $'
msgIP db 13,10,'Enter Source IP Address: $'
msgAction db 13,10,'1. ALLOW',13,10
          db '2. BLOCK',13,10
          db 'Select Action: $'

msgAdded db 13,10,'Firewall Rule Added Successfully!',13,10,'$'
msgUpdated db 13,10,'Firewall Rule Updated Successfully!',13,10,'$'
msgBlocked db 13,10,'PORT BLOCKED SUCCESSFULLY!',13,10,'$'
msgUnblocked db 13,10,'PORT UNBLOCKED SUCCESSFULLY!',13,10,'$'

msgAllowed db 13,10,'========== REQUEST ALLOWED ==========',13,10,'$'
msgDenied db 13,10,'========== REQUEST BLOCKED ==========',13,10,'$'

msgUnknown db 13,10,'No rule found. Default Policy: BLOCK.',13,10,'$'
msgFull db 13,10,'ERROR: Maximum 30 Rules Reached!',13,10,'$'
msgInvalid db 13,10,'Invalid Input! Try Again.',13,10,'$'
msgEmpty db 13,10,'No Records Found!',13,10,'$'

msgRules db 13,10,'========== FIREWALL RULES ==========',13,10,'$'
msgHistory db 13,10,'========== TRAFFIC HISTORY ==========',13,10,'$'

msgTotal db 13,10,'Total Requests: $'
msgAllow db 13,10,'Allowed Requests: $'
msgBlock db 13,10,'Blocked Requests: $'
msgRuleCount db 13,10,'Total Firewall Rules: $'

msgExit db 13,10,'Firewall System Closed.',13,10,'$'

txtPort db 'Port: $'
txtStatus db ' | Status: $'
txtAllow db 'ALLOW$'
txtBlock db 'BLOCK$'
txtIP db 'Source IP: $'
txtDecision db 'Decision: $'
txtDefault db ' (DEFAULT BLOCK)$'

.code

main proc

    mov ax,@data
    mov ds,ax

mainMenu:

    lea dx,menu
    mov ah,09h
    int 21h

    call ReadNumber
    jc InvalidChoice

    cmp ax,1
    je AddRule

    cmp ax,2
    je SimulateTraffic

    cmp ax,3
    je BlockPort

    cmp ax,4
    je UnblockPort

    cmp ax,5
    je ViewRules

    cmp ax,6
    je ViewHistory

    cmp ax,7
    je Statistics

    cmp ax,8
    je ExitProgram

InvalidChoice:

    lea dx,msgInvalid
    mov ah,09h
    int 21h

    jmp mainMenu

; ==========================================
; 1. ADD FIREWALL RULE
; ==========================================

AddRule:

    lea dx,msgPort
    mov ah,09h
    int 21h

    call ReadNumber
    jc InvalidChoice

    mov searchPort,ax
    call FindRule

    ; Ask for action
    lea dx,msgAction
    mov ah,09h
    int 21h

    call ReadNumber
    jc InvalidChoice

    cmp ax,1
    je AddAllow

    cmp ax,2
    je AddBlock

    jmp InvalidChoice

AddAllow:

    mov al,1
    jmp SaveRule

AddBlock:

    mov al,0

SaveRule:

    ; Existing rule?
    call FindRule

    jnc UpdateExisting

    ; Check capacity
    mov ax,ruleCount
    cmp ax,30
    jae RulesFull

    ; Add new rule
    mov bx,ruleCount
    mov ax,searchPort

    mov si,bx
    shl si,1

    mov rulePorts[si],ax
    mov ruleAction[bx],al

    inc ruleCount

    lea dx,msgAdded
    mov ah,09h
    int 21h

    jmp mainMenu

UpdateExisting:

    ; BX contains rule index
    mov ruleAction[bx],al

    lea dx,msgUpdated
    mov ah,09h
    int 21h

    jmp mainMenu

RulesFull:

    lea dx,msgFull
    mov ah,09h
    int 21h

    jmp mainMenu

; ==========================================
; 2. SIMULATE NETWORK TRAFFIC
; ==========================================

SimulateTraffic:

    ; Get source IP
    lea dx,msgIP
    mov ah,09h
    int 21h

    lea dx,ipInput
    mov ah,0Ah
    int 21h

    ; Add $ at the end of IP string
    lea si,ipInput+2
    xor bx,bx
    mov bl,ipInput+1
    mov byte ptr [si+bx],'$'

    ; Get destination port
    lea dx,msgPort
    mov ah,09h
    int 21h

    call ReadNumber
    jc InvalidChoice

    mov searchPort,ax

    ; Display source IP
    lea dx,txtIP
    mov ah,09h
    int 21h

    lea dx,ipInput+2
    mov ah,09h
    int 21h

    ; Find matching rule
    mov ax,searchPort
    call FindRule

    ; Unknown port = BLOCK
    jc UnknownPort

    ; Check action
    cmp ruleAction[bx],1
    je TrafficAllowed

    jmp TrafficBlocked

UnknownPort:

    lea dx,msgUnknown
    mov ah,09h
    int 21h

    jmp TrafficBlocked

TrafficAllowed:

    lea dx,msgAllowed
    mov ah,09h
    int 21h

    mov al,1
    call SaveTraffic

    jmp mainMenu

TrafficBlocked:

    lea dx,msgDenied
    mov ah,09h
    int 21h

    mov al,0
    call SaveTraffic

    jmp mainMenu

; ==========================================
; SAVE TRAFFIC AND UPDATE STATISTICS
; ==========================================

SaveTraffic:

    ; AL = 1 ALLOW, 0 BLOCK

    inc totalRequests

    cmp al,1
    je SaveAllowed

    inc blockCount
    jmp SaveHistory

SaveAllowed:

    inc allowCount

SaveHistory:

    ; Save only first 30 history records
    mov bx,historyCount
    cmp bx,30
    jae HistoryFull

    mov si,bx
    shl si,1

    mov ax,searchPort
    mov historyPorts[si],ax

    mov historyAction[bx],al

    inc historyCount

HistoryFull:

    ret

; ==========================================
; 3. BLOCK A PORT
; ==========================================

BlockPort:

    lea dx,msgPort
    mov ah,09h
    int 21h

    call ReadNumber
    jc InvalidChoice

    mov searchPort,ax

    call FindRule

    jnc ExistingBlock

    ; Add new BLOCK rule if not found
    mov ax,ruleCount
    cmp ax,30
    jae RulesFull

    mov bx,ruleCount
    mov si,bx
    shl si,1

    mov ax,searchPort
    mov rulePorts[si],ax

    mov ruleAction[bx],0
    inc ruleCount

    jmp BlockSuccess

ExistingBlock:

    mov ruleAction[bx],0

BlockSuccess:

    lea dx,msgBlocked
    mov ah,09h
    int 21h

    jmp mainMenu

; ==========================================
; 4. UNBLOCK A PORT
; ==========================================

UnblockPort:

    lea dx,msgPort
    mov ah,09h
    int 21h

    call ReadNumber
    jc InvalidChoice

    mov searchPort,ax

    call FindRule

    jnc ExistingUnblock

    ; Add new ALLOW rule if not found
    mov ax,ruleCount
    cmp ax,30
    jae RulesFull

    mov bx,ruleCount
    mov si,bx
    shl si,1

    mov ax,searchPort
    mov rulePorts[si],ax

    mov ruleAction[bx],1
    inc ruleCount

    jmp UnblockSuccess

ExistingUnblock:

    mov ruleAction[bx],1

UnblockSuccess:

    lea dx,msgUnblocked
    mov ah,09h
    int 21h

    jmp mainMenu

; ==========================================
; 5. VIEW FIREWALL RULES
; ==========================================

ViewRules:

    lea dx,msgRules
    mov ah,09h
    int 21h

    mov cx,ruleCount
    cmp cx,0
    je NoRules

    mov bx,0
    mov si,0

RuleDisplayLoop:

    lea dx,txtPort
    mov ah,09h
    int 21h

    mov ax,rulePorts[si]
    call PrintNumber

    lea dx,txtStatus
    mov ah,09h
    int 21h

    cmp ruleAction[bx],1
    je DisplayAllow

    lea dx,txtBlock
    mov ah,09h
    int 21h

    jmp NextRule

DisplayAllow:

    lea dx,txtAllow
    mov ah,09h
    int 21h

NextRule:

    call NewLine

    add si,2
    inc bx
    loop RuleDisplayLoop

    jmp mainMenu

NoRules:

    lea dx,msgEmpty
    mov ah,09h
    int 21h

    jmp mainMenu

; ==========================================
; 6. VIEW TRAFFIC HISTORY
; ==========================================

ViewHistory:

    lea dx,msgHistory
    mov ah,09h
    int 21h

    mov cx,historyCount

    cmp cx,0
    je NoHistory

    mov bx,0
    mov si,0

HistoryLoop:

    lea dx,txtPort
    mov ah,09h
    int 21h

    mov ax,historyPorts[si]
    call PrintNumber

    lea dx,txtDecision
    mov ah,09h
    int 21h

    cmp historyAction[bx],1
    je HistoryAllow

    lea dx,txtBlock
    mov ah,09h
    int 21h

    jmp NextHistory

HistoryAllow:

    lea dx,txtAllow
    mov ah,09h
    int 21h

NextHistory:

    call NewLine

    add si,2
    inc bx

    loop HistoryLoop

    jmp mainMenu

NoHistory:

    lea dx,msgEmpty
    mov ah,09h
    int 21h

    jmp mainMenu

; ==========================================
; 7. SECURITY STATISTICS
; ==========================================

Statistics:

    lea dx,msgTotal
    mov ah,09h
    int 21h

    mov ax,totalRequests
    call PrintNumber

    lea dx,msgAllow
    mov ah,09h
    int 21h

    mov ax,allowCount
    call PrintNumber

    lea dx,msgBlock
    mov ah,09h
    int 21h

    mov ax,blockCount
    call PrintNumber

    lea dx,msgRuleCount
    mov ah,09h
    int 21h

    mov ax,ruleCount
    call PrintNumber

    call NewLine

    jmp mainMenu

; ==========================================
; FIND RULE
; Input: AX = Port
; Output: BX = Rule index
; CF = 0 Found, CF = 1 Not Found
; ==========================================

FindRule:

    mov searchPort,ax

    mov bx,0
    mov si,0

FindLoop:

    cmp bx,ruleCount
    jae RuleNotFound

    mov ax,searchPort
    cmp ax,rulePorts[si]
    je RuleFound

    add si,2
    inc bx

    jmp FindLoop

RuleFound:

    clc
    ret

RuleNotFound:

    stc
    ret

; ==========================================
; READ NUMBER
; Accepts digits from 0 to 65535
; Returns AX = Number
; CF = 1 if invalid
; ==========================================

ReadNumber:

    mov numValue,0
    mov digitCount,0
    mov invalidFlag,0

ReadLoop:

    mov ah,01h
    int 21h

    cmp al,13
    je NumberFinished

    cmp al,'0'
    jb BadDigit

    cmp al,'9'
    ja BadDigit

    sub al,'0'

    xor ah,ah
    mov digitValue,ax

    mov ax,numValue
    mov bx,10
    mul bx

    cmp dx,0
    jne BadDigit

    add ax,digitValue
    jc BadDigit

    mov numValue,ax
    inc digitCount

    cmp digitCount,5
    ja BadDigit

    jmp ReadLoop

BadDigit:

    mov invalidFlag,1
    jmp ReadLoop

NumberFinished:

    cmp invalidFlag,1
    je NumberInvalid

    cmp digitCount,0
    je NumberInvalid

    mov ax,numValue
    clc
    ret

NumberInvalid:

    stc
    ret

; ==========================================
; PRINT NUMBER
; Input: AX = Number
; ==========================================

PrintNumber:

    push bx
    push cx
    push dx

    mov bx,10
    mov cx,0

    cmp ax,0
    jne ConvertNumber

    mov dl,'0'
    mov ah,02h
    int 21h

    jmp PrintDone

ConvertNumber:

    xor dx,dx
    div bx

    push dx
    inc cx

    cmp ax,0
    jne ConvertNumber

PrintDigits:

    pop dx

    add dl,'0'

    mov ah,02h
    int 21h

    loop PrintDigits

PrintDone:

    pop dx
    pop cx
    pop bx

    ret

; ==========================================
; NEW LINE
; ==========================================

NewLine:

    mov dl,13
    mov ah,02h
    int 21h

    mov dl,10
    mov ah,02h
    int 21h

    ret

; ==========================================
; EXIT
; ==========================================

ExitProgram:

    lea dx,msgExit
    mov ah,09h
    int 21h

    mov ah,4Ch
    int 21h

main endp
end main
