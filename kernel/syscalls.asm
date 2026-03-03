[bits 16]

; Handler da Syscall (int 0x30)
syscall_handler:
    pusha                ; Salva AX, CX, DX, BX, SP, BP, SI, DI
    mov bp, sp           ; BP aponta para o topo da pilha

    ; Mapeamento da pilha (pusha):
    ; [bp+14] = AX original
    ; [bp+12] = CX original
    ; [bp+10] = DX original
    ; [bp+8]  = BX original
    ; [bp+6]  = SP original
    ; [bp+4]  = BP original
    ; [bp+2]  = SI original
    ; [bp+0]  = DI original

    cmp ah, 0x00
    je .sys_print_string
    cmp ah, 0x01
    je .sys_clear_screen
    cmp ah, 0x02
    je .sys_move_cursor
    cmp ah, 0x03
    je .sys_get_char
    cmp ah, 0x04
    je .sys_print_char
    cmp ah, 0x05
    je .sys_read_string
    cmp ah, 0x06
    je .sys_strcmp
    cmp ah, 0x07
    je .sys_clear_color
    cmp ah, 0x08
    je .sys_get_ram
    cmp ah, 0x09
    je .sys_itoa
    cmp ah, 0x0A
    je .sys_reboot

    jmp .end

.sys_print_string:
    mov si, [bp + 2]    ; Recupera SI (ponteiro da string)
    call vid_print_string
    jmp .end

.sys_clear_screen:
    call vid_clear_screen
    jmp .end

.sys_move_cursor:
    mov dx, [bp + 10]   ; Recupera DX (DH=linha, DL=coluna)
    call vid_move_cursor
    jmp .end

.sys_get_char:
    call kb_get_char
    mov [bp + 14], ax    ; Retorna a tecla no AX da pilha
    jmp .end

.sys_print_char:
    mov ax, [bp + 14]   ; Recupera AX (caractere em AL)
    call vid_print_char
    jmp .end

.sys_read_string:
    mov di, [bp + 0]    ; Recupera DI (buffer de destino)
    call kb_read_string
    jmp .end

.sys_strcmp:
    mov si, [bp + 2]    ; Recupera SI
    mov di, [bp + 0]    ; Recupera DI
    call strcmp
    mov [bp + 14], ax    ; Retorna resultado (0 ou 1) no AX da pilha
    jmp .end

.sys_clear_color:
    mov bx, [bp + 8]    ; Recupera BX (cor em BL)
    call vid_clear_screen_color
    jmp .end

.sys_get_ram:
    int 0x12            ; Chama BIOS para RAM
    mov [bp + 14], ax    ; Retorna valor em AX da pilha
    jmp .end

.sys_itoa:
    mov ax, [bp + 8]   ; <--- Alterado: Recupera o número que enviamos via BX
    mov di, [bp + 0]   ; Recupera o buffer em DI
    call int_to_string
    jmp .end

.sys_reboot:
    jmp 0xFFFF:0000     ; Reset da BIOS (Far Jump para o vetor de boot)

.end:
    popa
    iret

; Instala a interrupção 0x30 na Tabela de Vetores de Interrupção (IVT)
install_syscalls:
    cli
    push es
    xor ax, ax
    mov es, ax
    
    ; Endereço na IVT: 0x30 * 4 = 0xC0
    mov word [es:0x30*4], syscall_handler ; Offset
    mov [es:0x30*4+2], cs                 ; Segmento (Kernel)
    
    pop es
    sti
    ret