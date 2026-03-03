[bits 16]

; Função: Espera por uma tecla e retorna em AL
kb_get_char:
    mov ah, 0x00
    int 0x16        ; Interrupção de Teclado da BIOS
    ret

; Função: Lê uma string até o Enter (Buffer em DI)
kb_read_string:
    xor cx, cx      ; Contador de caracteres
.loop:
    call kb_get_char
    
    cmp al, 0x0D    ; Se for Enter
    je .done
    
    cmp al, 0x08    ; Se for Backspace
    je .backspace

    stosb           ; Guarda o caractere em [DI] e incrementa DI
    inc cx
    
    ; Echo: Imprime o caractere na tela
    mov ah, 0x0e
    int 0x10
    jmp .loop

.backspace:
    cmp cx, 0       ; Verifica se o contador está em 0
    je .loop        ; Se estiver, ignore o backspace
    
    dec di          ; Volta uma posição no buffer
    dec cx          ; Diminui o contador de caracteres
    
    ; Apaga o caractere visualmente na tela
    mov ah, 0x0e
    mov al, 0x08    ; Move cursor para trás
    int 0x10
    mov al, ' '     ; Imprime espaço por cima
    int 0x10
    mov al, 0x08    ; Move cursor para trás de novo
    int 0x10
    
    jmp .loop

.done:
    mov al, 0       ; Termina a string com null
    stosb
    ret