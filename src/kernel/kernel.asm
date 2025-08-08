kernel_main:	
	mov ah, 0x0E
	mov al, 'A'
	int 0x10
	call s
	mov ah, 0x0E
	mov al, 'O'
	int 0x10
	mov al, 'S'
	int 0x10
	call espacio
	call a
	call r
	call r
	call a
	call n
	call c
	call a
	call d
	call o
	call espacio
	call c
	call o
	call r
	call r
	call e
	call c
	call t
	call a
	call m
	call e
	call n
	call t
	call e
	call enter
	call enter
	mov ah, 0x0E
	mov al, '>'
	int 0x10
	mov al, ''
	int 0x10
	call detectar_tecla
	jmp $


%include "src/drivers/vga/vga.asm"
%include "src/drivers/keyboard/keyboard.asm"