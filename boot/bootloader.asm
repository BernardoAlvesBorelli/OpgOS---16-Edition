[bits 16]
[org 0x7c00]

KERNEL_OFFSET equ 0x1000 ; Local onde estará o início do kernel

start:
    ; Configura segmentos e pilha
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00 ; Pilha vai para baixo

    ; Salva o dispositivo de boot já definido pela BIOS
    mov [BOOT_DRIVE], dl

    ; Mensagem de carregamento
    mov si, msg_loading
    call print_string

    ; Carrega o Kernel do disco
    call load_kernel

    ; Vai pro início do kernel
    jmp KERNEL_OFFSET:0000

    jmp $ ; Trava se der algum erro

%include "boot/print.asm"

load_kernel:
    mov [RETRY_COUNT], byte 3 ; Tenta 3 vezes
.retry:
    mov ah, 0x02    ; Função de ler setores
    mov al, 5       ; Quantidade de setores (agora o arquivo tem 10KB, então cabe)
    mov ch, 0x00    ; Cilindro 0
    mov dh, 0x00    ; Cabeça 0
    mov cl, 0x02    ; Começa no setor 2
    mov dl, [BOOT_DRIVE]
    
    ; ES:BX = 0x1000:0000
    mov bx, KERNEL_OFFSET 
    mov es, bx
    xor bx, bx
    
    int 0x13        ; BIOS Disk Interrupt
    
    jnc .done       ; Se não houver erro (Carry Flag limpa), termina
    
    ; Se deu erro, reseta o sistema de disco e tenta de novo
    xor ax, ax
    int 0x13
    dec byte [RETRY_COUNT]
    jnz .retry

    jmp disk_error  ; Se zerou as tentativas, erro fatal

.done:
    ret

disk_error:
    mov si, msg_error
    call print_string
    jmp $

BOOT_DRIVE db 0
RETRY_COUNT db 0
msg_loading db "Carregando sistema...", 13, 10, 0
msg_error   db "Erro ao ler disco!", 0

times 510-($-$$) db 0
dw 0xaa55