org 0x7C00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax

    ; Leer 3 sectores adicionales (sectores 2, 3, 4)
    mov ah, 0x02
    mov al, 3
    mov ch, 0
    mov cl, 2
    mov dh, 0
    mov dl, 0x80
    mov bx, 0x7E00
    int 0x13
    jc disk_error

    jmp 0x0000:0x7E00   ; Saltar al código extendido

disk_error:
    mov si, error_msg
print_error:
    lodsb
    cmp al, 0
    je halt
    mov ah, 0x0E
    int 0x10
    jmp print_error

halt:
    hlt
    jmp halt

error_msg db 'Error al leer sectores', 0

times 510-($-$$) db 0
dw 0xAA55

; --- Relleno hasta el offset 0x7E00 ---
times 0x7E00 - 0x7C00 - ($-$$) db 0

kernel_start:
    jmp kernel_main
    
done:
    hlt
    jmp done

%include "src/kernel/kernel.asm"

times 2048-($-$$) db 0   ; Rellenar hasta 4 sectores
