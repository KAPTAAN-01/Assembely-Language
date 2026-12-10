
.model small
.stack 100h

.data

; ==========================================
; MINI FIREWALL MANAGEMENT SYSTEM
; Maximum Rules = 30
; ==========================================

menu db 13,10,'========== MINI FIREWALL MANAGEMENT ==========',13,10
     db '1.Add Port Rule       2.Simulate Traffic',13,10
     db '3.Block Port          4.Unblock Port',13,10
     db '5.View Port Rules     6.Traffic History',13,10
     db '7.Statistics          8.Server Management',13,10
     db '9.Exit',13,10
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
selectedAction db 0       ; Preserves ALLOW/BLOCK decision
displayIndex dw 0         ; Current record index for two-column display

; IP input buffers
ipInput db 15,0,16 dup(0)
destIPInput db 15,0,16 dup(0)

; Server/IP firewall table (maximum 10 entries)
; Status: 0 = ALLOW, 1 = BLOCK
serverCount dw 6
maxServers dw 10
serverStatus db 0,0,0,0,0,0,4 dup(0)
serverIPLen db 7,7,14,13,12,12,4 dup(0)
serverIPs db '8.8.8.8$',8 dup('$')
         db '8.8.4.4$',8 dup('$')
         db '172.217.76.136$',1 dup('$')
         db '157.240.13.14$',2 dup('$')
         db '199.103.25.8$',3 dup('$')
         db '157.240.2.35$',3 dup('$')
         db 64 dup('$')
serverNames db 'Google DNS$',1 dup('$')
            db 'Google DNS2$'
            db 'YouTube$',4 dup('$')
            db 'Instagram$',2 dup('$')
            db 'TikTok CDN$',1 dup('$')
            db 'Facebook$',3 dup('$')
            db 48 dup('$')

; Messages
msgPort db 13,10,'Enter Port Number: $'
msgIP db 13,10,'Enter Source IP Address: $'
msgDestIP db 13,10,'Enter Destination Server IP: $'
msgServerMenu db 13,10,'====== SERVER IP MANAGEMENT ======',13,10
              db '1.Block Server IP     2.Unblock Server IP',13,10
              db '3.View Server Rules   4.Return to Main Menu',13,10
              db 'Enter Choice: $'
msgServerIP db 13,10,'Enter Server IP Address: $'
msgServerBlocked db 13,10,'SERVER IP BLOCKED SUCCESSFULLY!',13,10,'$'
msgServerUnblocked db 13,10,'SERVER IP UNBLOCKED SUCCESSFULLY!',13,10,'$'
msgServerNotFound db 13,10,'Server IP not found in rules.',13,10,'$'
msgInvalidServerIP db 13,10,'Invalid IP: enter an IP address first.',13,10,'$'
msgServerFull db 13,10,'ERROR: Maximum 10 Server IP Rules Reached!',13,10,'$'
msgServerRules db 13,10,'========== SERVER IP RULES ==========',13,10,'$'
msgServerBlockedHit db 13,10,'Destination server IP is BLOCKED!',13,10,'$'
msgServerAllowedHit db 13,10,'Destination server IP is not blocked.',13,10,'$'
txtServerIP db 'IP: $'
txtServerColon db ': $'
txtServerBracketOpen db ' [ $'
txtServerBracketClose db ']$'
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
txtComma db ', $'
txtStatus db ' | Status: $'

; Service names for common ports
svcFTPData db 'FTP$'
svcFTP db 'FTP$'
svcSSH db 'SSH$'
svcTelnet db 'Telnet$'
svcSMTP db 'SMTP$'
svcDNS db 'DNS$'
svcHTTP db 'HTTP$'
svcPOP3 db 'POP3$'
svcNTP db 'NTP$'
svcIMAP db 'IMAP$'
svcHTTPS db 'HTTPS$'
svcSMB db 'SMB$'
svcSMTPS db 'SMTPS$'
svcSubmission db 'SMTP-Sub$'
svcIMAPS db 'IMAPS$'
svcPOP3S db 'POP3S$'
svcMSSQL db 'MS-SQL$'
svcMySQL db 'MySQL$'
svcRDP db 'RDP$'
svcPostgreSQL db 'PostgreSQL$'
svcHTTPAlt db 'HTTP-Alt$'
svcHTTPSAlt db 'HTTPS-Alt$'
svcCustom db 'Custom/Unknown$'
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
    je ServerManagement

    cmp ax,9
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

    mov selectedAction,1
    jmp SaveRule

AddBlock:

    mov selectedAction,0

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
    mov al,selectedAction
    mov ruleAction[bx],al

    inc ruleCount

    lea dx,msgAdded
    mov ah,09h
    int 21h

    jmp mainMenu

UpdateExisting:

    ; BX contains rule index
    mov al,selectedAction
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

    ; Get destination server IP
    lea dx,msgDestIP
    mov ah,09h
    int 21h

    lea dx,destIPInput
    mov ah,0Ah
    int 21h

    ; Get destination port
    lea dx,msgPort
    mov ah,09h
    int 21h

    call ReadNumber
    jc InvalidChoice

    mov searchPort,ax

    ; Check whether destination IP is in the blocked server table
    call FindServerIP
    jc ContinuePortCheck
    cmp serverStatus[bx],1
    je ServerIPBlocked

ContinuePortCheck:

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

ServerIPBlocked:

    lea dx,msgServerBlockedHit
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
    mov selectedAction,al

    inc totalRequests

    cmp selectedAction,1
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

    mov al,selectedAction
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
; Show all current rules in two columns.
; No page breaks and no extra blank records.
; ==========================================

ViewRules:

    call ClearScreen

    lea dx,msgRules
    mov ah,09h
    int 21h

    ; Show only the first six traditional port rules.
    mov displayIndex,0

RuleDisplayLoop:
    mov bx,displayIndex
    cmp bx,6
    jae PortRulesDisplayDone
    cmp bx,ruleCount
    jae PortRulesDisplayDone

    call PrintRuleEntry

    mov bx,displayIndex
    inc bx
    cmp bx,6
    jae RuleLeftOnly
    cmp bx,ruleCount
    jae RuleLeftOnly

    mov ah,02h
    mov dl,' '
    int 21h
    mov dl,' '
    int 21h
    mov dl,' '
    int 21h
    mov dl,' '
    int 21h

    call PrintRuleEntry

RuleLeftOnly:
    call NewLine
    add displayIndex,2
    jmp RuleDisplayLoop

PortRulesDisplayDone:

    call NewLine
    lea dx,msgServerRules
    mov ah,09h
    int 21h

    ; Show six default server entries in two columns.
    mov displayIndex,0

ServerDisplayLoop:
    mov bx,displayIndex
    cmp bx,6
    jae CombinedRulesDisplayDone
    cmp bx,serverCount
    jae CombinedRulesDisplayDone

    call PrintServerEntry

    mov bx,displayIndex
    inc bx
    cmp bx,6
    jae ServerLeftOnly
    cmp bx,serverCount
    jae ServerLeftOnly

    mov ah,02h
    mov dl,' '
    int 21h
    mov dl,' '
    int 21h
    mov dl,' '
    int 21h
    mov dl,' '
    int 21h

    call PrintServerEntry

ServerLeftOnly:
    call NewLine
    add displayIndex,2
    jmp ServerDisplayLoop

CombinedRulesDisplayDone:
    jmp mainMenu

; ==========================================
; 6. VIEW TRAFFIC HISTORY
; Show all saved records in two columns.
; No page breaks and no extra blank records.
; ==========================================

ViewHistory:

    call ClearScreen

    lea dx,msgHistory
    mov ah,09h
    int 21h

    cmp historyCount,0
    je NoHistory

    mov displayIndex,0

HistoryDisplayLoop:
    mov bx,displayIndex
    cmp bx,historyCount
    jae HistoryDisplayDone

    ; LEFT COLUMN
    call PrintHistoryEntry

    ; RIGHT COLUMN - print only if another record exists
    mov bx,displayIndex
    inc bx
    cmp bx,historyCount
    jae HistoryLeftOnly

    mov ah,02h
    mov dl,' '
    int 21h
    mov dl,' '
    int 21h
    mov dl,' '
    int 21h
    mov dl,' '
    int 21h

    call PrintHistoryEntry

HistoryLeftOnly:
    call NewLine
    add displayIndex,2
    jmp HistoryDisplayLoop

HistoryDisplayDone:
    ; Menu is printed immediately below the complete history list.
    jmp mainMenu

NoHistory:
    lea dx,msgEmpty
    mov ah,09h
    int 21h
    jmp mainMenu

; ==========================================
; 8. SERVER IP MANAGEMENT
; Default IPs are sample endpoints for simulation.
; They are not complete platform IP ranges.
; ==========================================

ServerManagement:

ServerMenuLoop:
    lea dx,msgServerMenu
    mov ah,09h
    int 21h

    call ReadNumber
    jc InvalidChoice

    cmp ax,1
    je BlockServerIP
    cmp ax,2
    je UnblockServerIP
    cmp ax,3
    je ViewServerRules
    cmp ax,4
    je mainMenu
    jmp InvalidChoice

BlockServerIP:
    lea dx,msgServerIP
    mov ah,09h
    int 21h

    lea dx,destIPInput
    mov ah,0Ah
    int 21h

    cmp destIPInput+1,0
    je InvalidServerIP

    call FindServerIP
    jnc BlockExistingServer

    ; Add a new custom server IP
    mov ax,serverCount
    cmp ax,10
    jae ServerRulesFull

    mov bx,serverCount
    mov serverStatus[bx],1

    mov al,destIPInput+1
    mov serverIPLen[bx],al

    ; Copy the entered IP into its 16-byte slot
    mov ax,bx
    mov si,16
    mul si
    mov di,ax
    lea si,destIPInput+2
    lea di,serverIPs
    add di,ax
    xor cx,cx
    mov cl,destIPInput+1
CopyCustomIP:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop CopyCustomIP
    mov byte ptr [di],'$'

    ; Store generic label for manually added IP
    mov ax,bx
    mov si,12
    mul si
    mov di,ax
    lea di,serverNames
    add di,ax
    mov byte ptr [di],'C'
    mov byte ptr [di+1],'u'
    mov byte ptr [di+2],'s'
    mov byte ptr [di+3],'t'
    mov byte ptr [di+4],'o'
    mov byte ptr [di+5],'m'
    mov byte ptr [di+6],'$'

    inc serverCount
    jmp ServerBlockSuccess

BlockExistingServer:
    mov serverStatus[bx],1

ServerBlockSuccess:
    lea dx,msgServerBlocked
    mov ah,09h
    int 21h
    jmp ServerMenuLoop

UnblockServerIP:
    lea dx,msgServerIP
    mov ah,09h
    int 21h

    lea dx,destIPInput
    mov ah,0Ah
    int 21h

    cmp destIPInput+1,0
    je InvalidServerIP

    call FindServerIP
    jc ServerIPNotFound

    mov serverStatus[bx],0
    lea dx,msgServerUnblocked
    mov ah,09h
    int 21h
    jmp ServerMenuLoop

InvalidServerIP:
    lea dx,msgInvalidServerIP
    mov ah,09h
    int 21h
    jmp ServerMenuLoop

ServerIPNotFound:
    lea dx,msgServerNotFound
    mov ah,09h
    int 21h
    jmp ServerMenuLoop

ServerRulesFull:
    lea dx,msgServerFull
    mov ah,09h
    int 21h
    jmp ServerMenuLoop

ViewServerRules:
    call ClearScreen
    lea dx,msgServerRules
    mov ah,09h
    int 21h

    xor bx,bx

ServerViewLoop:
    cmp bx,serverCount
    jae ServerViewDone

    ; Print server name from fixed 12-byte slot
    push bx
    mov ax,bx
    mov si,12
    mul si
    lea dx,serverNames
    add dx,ax
    mov ah,09h
    int 21h

    lea dx,txtServerIP
    mov ah,09h
    int 21h

    pop bx
    push bx
    mov ax,bx
    mov si,16
    mul si
    lea dx,serverIPs
    add dx,ax
    mov ah,09h
    int 21h

    lea dx,txtStatus
    mov ah,09h
    int 21h

    pop bx
    cmp serverStatus[bx],1
    jne ServerPrintAllow
    lea dx,txtBlock
    mov ah,09h
    int 21h
    jmp ServerPrintNext

ServerPrintAllow:
    lea dx,txtAllow
    mov ah,09h
    int 21h

ServerPrintNext:
    call NewLine
    inc bx
    jmp ServerViewLoop

ServerViewDone:
    jmp ServerMenuLoop

; ==========================================
; FIND SERVER IP
; Input: destIPInput from DOS buffered input
; Output: BX = matching index, CF=0 found
;         CF=1 if not found
; ==========================================

FindServerIP:
    xor bx,bx

FindServerLoop:
    cmp bx,serverCount
    jae ServerNotFound

    mov al,destIPInput+1
    cmp al,serverIPLen[bx]
    jne NextServerIP

    ; Compare entered IP with the current fixed-size IP slot
    push bx
    mov ax,bx
    mov si,16
    mul si
    lea di,serverIPs
    add di,ax
    lea si,destIPInput+2
    xor cx,cx
    mov cl,destIPInput+1
CompareServerIP:
    mov al,[si]
    cmp al,[di]
    jne ServerIPDifferent
    inc si
    inc di
    loop CompareServerIP
    pop bx
    jmp ServerFound

ServerIPDifferent:
    pop bx

NextServerIP:
    inc bx
    jmp FindServerLoop

ServerFound:
    clc
    ret

ServerNotFound:
    stc
    ret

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
; DISPLAY ONE FIREWALL RULE
; Input: BX = rule index
; ==========================================

PrintRuleEntry:
    push ax
    push bx
    push si

    mov si,bx
    shl si,1

    lea dx,txtPort
    mov ah,09h
    int 21h

    mov ax,rulePorts[si]
    call PrintNumber

    lea dx,txtComma
    mov ah,09h
    int 21h

    mov ax,rulePorts[si]
    call PrintServiceName

    lea dx,txtStatus
    mov ah,09h
    int 21h

    cmp ruleAction[bx],1
    je RuleEntryAllow

    lea dx,txtBlock
    mov ah,09h
    int 21h
    jmp RuleEntryDone

RuleEntryAllow:
    lea dx,txtAllow
    mov ah,09h
    int 21h

RuleEntryDone:
    pop si
    pop bx
    pop ax
    ret

; ==========================================
; DISPLAY ONE SERVER RULE (COMPACT FORMAT)
; Input: BX = server index
; ==========================================

PrintServerEntry:
    push ax
    push bx
    push si

    ; Print server name (12-byte fixed slot)
    mov ax,bx
    mov si,12
    mul si
    lea dx,serverNames
    add dx,ax
    mov ah,09h
    int 21h

    lea dx,txtServerColon
    mov ah,09h
    int 21h

    ; Print server IP (16-byte fixed slot)
    mov ax,bx
    mov si,16
    mul si
    lea dx,serverIPs
    add dx,ax
    mov ah,09h
    int 21h

    lea dx,txtServerBracketOpen
    mov ah,09h
    int 21h

    cmp serverStatus[bx],1
    jne ServerEntryAllow
    lea dx,txtBlock
    mov ah,09h
    int 21h
    jmp ServerEntryClose

ServerEntryAllow:
    lea dx,txtAllow
    mov ah,09h
    int 21h

ServerEntryClose:
    lea dx,txtServerBracketClose
    mov ah,09h
    int 21h

    pop si
    pop bx
    pop ax
    ret

; ==========================================
; DISPLAY ONE TRAFFIC HISTORY RECORD
; Input: BX = history index
; ==========================================

PrintHistoryEntry:
    push ax
    push bx
    push si

    mov si,bx
    shl si,1

    lea dx,txtPort
    mov ah,09h
    int 21h

    mov ax,historyPorts[si]
    call PrintNumber

    lea dx,txtComma
    mov ah,09h
    int 21h

    mov ax,historyPorts[si]
    call PrintServiceName

    lea dx,txtDecision
    mov ah,09h
    int 21h

    cmp historyAction[bx],1
    je HistoryEntryAllow

    lea dx,txtBlock
    mov ah,09h
    int 21h
    jmp HistoryEntryDone

HistoryEntryAllow:
    lea dx,txtAllow
    mov ah,09h
    int 21h

HistoryEntryDone:
    pop si
    pop bx
    pop ax
    ret

; ==========================================
; PRINT SERVICE NAME FOR A PORT
; Input: AX = Port number
; ==========================================

PrintServiceName:
    cmp ax,20
    jne ServiceCheck1
    lea dx,svcFTPData
    jmp PrintService
ServiceCheck1:
    cmp ax,21
    jne ServiceCheck2
    lea dx,svcFTP
    jmp PrintService
ServiceCheck2:
    cmp ax,22
    jne ServiceCheck3
    lea dx,svcSSH
    jmp PrintService
ServiceCheck3:
    cmp ax,23
    jne ServiceCheck4
    lea dx,svcTelnet
    jmp PrintService
ServiceCheck4:
    cmp ax,25
    jne ServiceCheck5
    lea dx,svcSMTP
    jmp PrintService
ServiceCheck5:
    cmp ax,53
    jne ServiceCheck6
    lea dx,svcDNS
    jmp PrintService
ServiceCheck6:
    cmp ax,80
    jne ServiceCheck7
    lea dx,svcHTTP
    jmp PrintService
ServiceCheck7:
    cmp ax,110
    jne ServiceCheck8
    lea dx,svcPOP3
    jmp PrintService
ServiceCheck8:
    cmp ax,123
    jne ServiceCheck9
    lea dx,svcNTP
    jmp PrintService
ServiceCheck9:
    cmp ax,143
    jne ServiceCheck10
    lea dx,svcIMAP
    jmp PrintService
ServiceCheck10:
    cmp ax,443
    jne ServiceCheck11
    lea dx,svcHTTPS
    jmp PrintService
ServiceCheck11:
    cmp ax,445
    jne ServiceCheck12
    lea dx,svcSMB
    jmp PrintService
ServiceCheck12:
    cmp ax,465
    jne ServiceCheck13
    lea dx,svcSMTPS
    jmp PrintService
ServiceCheck13:
    cmp ax,587
    jne ServiceCheck14
    lea dx,svcSubmission
    jmp PrintService
ServiceCheck14:
    cmp ax,993
    jne ServiceCheck15
    lea dx,svcIMAPS
    jmp PrintService
ServiceCheck15:
    cmp ax,995
    jne ServiceCheck16
    lea dx,svcPOP3S
    jmp PrintService
ServiceCheck16:
    cmp ax,1433
    jne ServiceCheck17
    lea dx,svcMSSQL
    jmp PrintService
ServiceCheck17:
    cmp ax,3306
    jne ServiceCheck18
    lea dx,svcMySQL
    jmp PrintService
ServiceCheck18:
    cmp ax,3389
    jne ServiceCheck19
    lea dx,svcRDP
    jmp PrintService
ServiceCheck19:
    cmp ax,5432
    jne ServiceCheck20
    lea dx,svcPostgreSQL
    jmp PrintService
ServiceCheck20:
    cmp ax,8080
    jne ServiceCheck21
    lea dx,svcHTTPAlt
    jmp PrintService
ServiceCheck21:
    cmp ax,8443
    jne ServiceUnknown
    lea dx,svcHTTPSAlt
    jmp PrintService
ServiceUnknown:
    lea dx,svcCustom
PrintService:
    mov ah,09h
    int 21h
    ret

; ==========================================
; CLEAR DOS TEXT SCREEN BEFORE FULL LIST DISPLAY
; Used to make room for all records and the menu.
; ==========================================

ClearScreen:
    mov ax,0600h
    mov bh,07h
    mov cx,0000h
    mov dx,184Fh
    int 10h

    mov ah,02h
    mov bh,00h
    mov dx,0000h
    int 10h
    ret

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
