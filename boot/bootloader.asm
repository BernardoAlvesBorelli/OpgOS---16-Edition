[bits 16]
[org 0x7c00] ; Onde o BIOS carrega

start:
    ; Limpa os registradores de segmento
    xor ax, ax
    mov ds, ax
    mov es, ax
    
    ; Mostra o bem vindo
    mov si, msg_welcome
    call print_string

    ; Loop pra não travar essa bomba
    jmp $

print_string:
    mov ah, 0x0e ; Função de imprimir caractere
.loop:
    lodsb ; Coloca o caractere do próximo índice do string em si
    cmp al, 0 ; Verifica se está no ultimo caractere, o que sempre termina com 0
    je .done
    int 0x10 ; Chama a interrupção de vídeo
    jmp .loop
.done:
    ret

msg_welcome db "Bem vindo ao OpgOS - 16 Edition", 13, 10, 0

times 510-($-$$) db 0
dw 0xaa55