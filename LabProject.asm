Include Irvine32.inc
.data
matA    DWORD 9 DUP(?)
matB    DWORD 9 DUP(?)
result  DWORD 9 DUP(?)
num     DWORD ?

row     DWORD ?
col     DWORD ?
k       DWORD ?
sum     DWORD ?

heading BYTE "===== 3x3 MATRIX CALCULATOR =====",0
askA    BYTE "Enter Matrix A (9 numbers):",0
askB    BYTE "Enter Matrix B (9 numbers):",0

row1    BYTE "Enter Row 1 (3 numbers):",0
row2    BYTE "Enter Row 2 (3 numbers):",0
row3    BYTE "Enter Row 3 (3 numbers):",0

menuText BYTE "1. Addition",0dh,0ah
         BYTE "2. Subtraction",0dh,0ah
         BYTE "3. Multiplication",0dh,0ah
         BYTE "4. Scalar Multiplication",0dh,0ah
         BYTE "0. Exit",0dh,0ah
         BYTE "Enter your choice: ",0

askNum  BYTE "Enter scalar value: ",0
resText BYTE "Result Matrix:",0
wrong   BYTE "Invalid choice!",0
gap     BYTE " ",0

.code
main PROC
    mov edx, OFFSET heading
    call WriteString
    call Crlf

    mov edx, OFFSET askA
    call WriteString
    call Crlf

    push OFFSET matA
    call ReadMatrix

    mov edx, OFFSET askB
    call WriteString
    call Crlf

    push OFFSET matB
    call ReadMatrix

menuTop:
    call Crlf
    mov edx, OFFSET menuText
    call WriteString
    call ReadInt

    cmp eax, 0
    je quit
    cmp eax, 1
    je doAdd
    cmp eax, 2
    je doSub
    cmp eax, 3
    je doMul
    cmp eax, 4
    je doScalar

    mov edx, OFFSET wrong
    call WriteString
    call Crlf
    jmp menuTop

doAdd:
    push OFFSET result
    push OFFSET matB
    push OFFSET matA
    call AddMatrix
    jmp showResult

doSub:
    push OFFSET result
    push OFFSET matB
    push OFFSET matA
    call SubMatrix
    jmp showResult

doMul:
    call MulMatrix
    jmp showResult

doScalar:
    mov edx, OFFSET askNum
    call WriteString
    call ReadInt
    mov num, eax

    push OFFSET result
    push num
    push OFFSET matA
    call ScalarMatrix

showResult:
    call Crlf
    mov edx, OFFSET resText
    call WriteString
    call Crlf

    push OFFSET result
    call DisplayMatrix
    jmp menuTop

quit:
    exit
main ENDP

ReadMatrix PROC
    pop eax
    pop esi
    push eax

    mov edx, OFFSET row1
    call WriteString
    call Crlf

    mov ecx, 3
readRow1:
    call ReadInt
    mov [esi], eax
    add esi, 4
    loop readRow1

    mov edx, OFFSET row2
    call WriteString
    call Crlf

    mov ecx, 3
readRow2:
    call ReadInt
    mov [esi], eax
    add esi, 4
    loop readRow2

    mov edx, OFFSET row3
    call WriteString
    call Crlf

    mov ecx, 3
readRow3:
    call ReadInt
    mov [esi], eax
    add esi, 4
    loop readRow3

    ret
ReadMatrix ENDP

DisplayMatrix PROC
    pop eax
    pop esi
    push eax

    mov edx, OFFSET gap
    mov ecx, 9
    mov ebx, 0

printNext:
    mov eax, [esi]
    call WriteInt
    call WriteString
    add esi, 4

    inc ebx
    cmp ebx, 3
    jne sameLine

    call Crlf
    mov ebx, 0

sameLine:
    loop printNext
    ret
DisplayMatrix ENDP

AddMatrix PROC
    pop eax
    pop esi
    pop edi
    pop ebx
    push eax

    mov ecx, 9

addNext:
    mov eax, [esi]
    add eax, [edi]
    mov [ebx], eax

    add esi, 4
    add edi, 4
    add ebx, 4

    loop addNext
    ret
AddMatrix ENDP

SubMatrix PROC
    pop eax
    pop esi
    pop edi
    pop ebx
    push eax

    mov ecx, 9

subNext:
    mov eax, [esi]
    sub eax, [edi]
    mov [ebx], eax

    add esi, 4
    add edi, 4
    add ebx, 4

    loop subNext
    ret
SubMatrix ENDP

MulMatrix PROC
    mov row, 0

rowLoop:
    mov col, 0

colLoop:
    mov sum, 0
    mov k, 0

kLoop:
    mov eax, row
    add eax, eax
    add eax, row
    add eax, k
    add eax, eax
    add eax, eax

    mov esi, OFFSET matA
    add esi, eax

    mov eax, k
    add eax, eax
    add eax, k
    add eax, col
    add eax, eax
    add eax, eax

    mov edi, OFFSET matB
    add edi, eax

    mov eax, [esi]
    mov ebx, [edi]
    mul ebx
    add sum, eax

    inc k
    cmp k, 3
    jl kLoop

    mov eax, row
    add eax, eax
    add eax, row
    add eax, col
    add eax, eax
    add eax, eax

    mov edi, OFFSET result
    add edi, eax

    mov eax, sum
    mov [edi], eax

    inc col
    cmp col, 3
    jl colLoop

    inc row
    cmp row, 3
    jl rowLoop

    ret
MulMatrix ENDP

ScalarMatrix PROC
    pop eax
    pop esi
    pop ebx
    pop edi
    push eax

    mov ecx, 9

scaleNext:
    mov eax, [esi]
    mul ebx
    mov [edi], eax

    add esi, 4
    add edi, 4

    loop scaleNext
    ret
ScalarMatrix ENDP

END main