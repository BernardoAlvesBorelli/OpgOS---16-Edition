[bits 16]

; Compara strings (SI e DI) -> AX=0 se igual
strcmp:
.loop:
    mov al, [si]
    mov bl, [di]
    cmp al, bl
    jne .not_equal
    cmp al, 0
    je .equal
    inc si
    inc di
    jmp .loop
.not_equal:
    mov ax, 1
    ret
.equal:
    xor ax, ax
    ret

; Converte número em AX para string em DI
int_to_string:
    pusha
    mov bx, 10          ; Divisor
    mov cx, 0           ; Contador de dígitos
.divide:
    xor dx, dx
    div bx              ; AX / 10, resto em DX
    push dx             ; Guarda o dígito
    inc cx
    test ax, ax
    jnz .divide         ; Se AX não for 0, continua
.pop_digits:
    pop dx
    add dl, '0'         ; Converte para ASCII
    mov [di], dl
    inc di
    loop .pop_digits
    mov [di], byte 0    ; Null terminator
    popa
    ret