[bits 16]
[org 0x0000]

start:
    mov ax, cs
    mov ds, ax
    mov es, ax

    call install_syscalls

    ; Limpa a tela antes de começar
    mov ah, 0x01
    int 0x30

    ; Bem-vindo inicial
    mov ah, 0x00
    mov si, msg_boot
    int 0x30

    ; Inicia o Shell
    jmp shell_start

; Includes de drivers e sistemas
%include "drivers/video.asm"
%include "drivers/keyboard.asm"
%include "libs/string.asm"
%include "kernel/syscalls.asm"
%include "kernel/shell.asm"

msg_boot db "OpgOS 16-bit esta pronto.", 13, 10, 0