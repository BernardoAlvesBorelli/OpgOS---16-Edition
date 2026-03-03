[bits 16]

; Limpa a tela com cor (BL = Atributo de cor)
vid_clear_screen_color:
    mov ax, 0x0600      ; AH 06 = Scroll up, AL 0 = Limpar tudo
    mov cx, 0x0000      ; Canto superior esquerdo (0,0)
    mov dx, 0x184F      ; Canto inferior direito (24,79)
    mov bh, bl          ; Atributo de cor em BH
    int 0x10
    
    ; Reseta cursor para 0,0
    mov ah, 0x02
    mov bh, 0x00
    mov dx, 0x0000
    int 0x10
    ret

; Função legada para manter compatibilidade (limpa com cinza/preto)
vid_clear_screen:
    mov bl, 0x07
    call vid_clear_screen_color
    ret

vid_print_char:
    mov ah, 0x0e
    mov bh, 0x00
    int 0x10
    ret

vid_move_cursor:
    mov ah, 0x02
    mov bh, 0x00
    int 0x10
    ret

vid_print_string:
    mov ah, 0x0e
.loop:
    lodsb
    cmp al, 0
    je .done
    int 0x10
    jmp .loop
.done:
    ret