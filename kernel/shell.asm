[bits 16]

shell_start:
    mov ah, 0x00
    mov si, prompt_msg
    int 0x30

    mov ah, 0x05
    mov di, shell_buffer    
    int 0x30

    mov ah, 0x00
    mov si, newline
    int 0x30

    ; Comparações de comandos
    mov ah, 0x06
    mov si, shell_buffer
    mov di, cmd_clear
    int 0x30
    cmp ax, 0
    je .do_clear

    mov ah, 0x06
    mov si, shell_buffer
    mov di, cmd_help
    int 0x30
    cmp ax, 0
    je .do_help

    mov ah, 0x06
    mov si, shell_buffer
    mov di, cmd_info
    int 0x30
    cmp ax, 0
    je .do_info

    mov ah, 0x06
    mov si, shell_buffer
    mov di, cmd_reboot
    int 0x30
    cmp ax, 0
    je .do_reboot

    mov ah, 0x00
    mov si, msg_unknown
    int 0x30
    jmp shell_start

.do_clear:
    mov ah, 0x01
    int 0x30
    jmp shell_start

.do_help:
    mov ah, 0x00
    mov si, msg_help_text
    int 0x30
    jmp shell_start

.do_reboot:
    mov ah, 0x0A            ; Syscall Reboot
    int 0x30

.do_info:
    mov ah, 0x08            ; Syscall Pega RAM
    int 0x30
    ; O valor da RAM agora está em AX
    
    mov bx, ax              ; <--- ADICIONE ISSO: Passa o valor para BX
    mov di, shell_buffer
    mov ah, 0x09            ; Syscall itoa (agora lê de BX)
    int 0x30
    
    mov ah, 0x00
    mov si, msg_ram_is
    int 0x30
    mov si, shell_buffer
    int 0x30
    mov si, msg_kb
    int 0x30
    jmp shell_start

; Dados do Shell
prompt_msg     db "dd1:/ > ", 0
newline        db 13, 10, 0
cmd_clear      db "clear", 0
cmd_help       db "help", 0
cmd_info       db "info", 0
cmd_reboot     db "reboot", 0        ; Novo comando
msg_unknown    db "Comando invalido! Digite 'help'.", 13, 10, 0
msg_help_text  db "Comandos disponiveis: clear, help, info, reboot", 13, 10, 0
msg_ram_is     db "Memoria RAM Convencional: ", 0
msg_kb         db " KB", 13, 10, 0
shell_buffer   times 64 db 0