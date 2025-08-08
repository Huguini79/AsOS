detectar_tecla:
	mov ah, 0x00
	int 0x16
	cmp ah, 0x1E
	je scancode_a
	cmp ah, 0x30
	je scancode_b
	cmp ah, 0x2E
	je scancode_c
	cmp ah, 0x20
	je scancode_d
	cmp ah, 0x12
	je scancode_e
	cmp ah, 0x21
	je scancode_f
	cmp ah, 0x22
	je scancode_g
	cmp ah, 0x23
	je scancode_h
	cmp ah, 0x17
	je scancode_i
	cmp ah, 0x24
	je scancode_j
	cmp ah, 0x25
	je scancode_k
	cmp ah, 0x26
	je scancode_l
	cmp ah, 0x32
	je scancode_m
	cmp ah, 0x31
	je scancode_n
	cmp ah, 0x18
	je scancode_o
	cmp ah, 0x19
	je scancode_p
	cmp ah, 0x10
	je scancode_q
	cmp ah, 0x13
	je scancode_r
	cmp ah, 0x1F
	je scancode_s
	cmp ah, 0x14
	je scancode_t
	cmp ah, 0x16
	je scancode_u
	cmp ah, 0x2F
	je scancode_v
	cmp ah, 0x11
	je scancode_w
	cmp ah, 0x2D
	je scancode_x
	cmp ah, 0x15
	je scancode_y
	cmp ah, 0x2C
	je scancode_z
	cmp ah, 0x39
	je scancode_espacio
	cmp ah, 0x1C
	je scancode_enter
	int 0x10
	jmp detectar_tecla
	
scancode_a:
	mov ah, 0x0E
	mov al, 'a'
	int 0x10
	jmp detectar_tecla

scancode_b:
	mov ah, 0x0E
	mov al, 'b'
	int 0x10
	jmp detectar_tecla
scancode_c:
	mov ah, 0x0E
	mov al, 'c'
	int 0x10
	jmp detectar_tecla

scancode_d:
	mov ah, 0x0E
	mov al, 'd'
	int 0x10
	jmp detectar_tecla

scancode_e:
	mov ah, 0x0E
	mov al, 'e'
	int 0x10
	jmp detectar_tecla

scancode_f:
	mov ah, 0x0E
	mov al, 'f'
	int 0x10
	jmp detectar_tecla

scancode_g:
	mov ah, 0x0E
	mov al, 'g'
	int 0x10
	jmp detectar_tecla

scancode_h:
	mov ah, 0x0E
	mov al, 'h'
	int 0x10
	jmp detectar_tecla

scancode_i:
	mov ah, 0x0E
	mov al, 'i'
	int 0x10
	jmp detectar_tecla

scancode_j:
	mov ah, 0x0E
	mov al, 'j'
	int 0x10
	jmp detectar_tecla

scancode_k:
	mov ah, 0x0E
	mov al, 'k'
	int 0x10
	jmp detectar_tecla

scancode_l:
	mov ah, 0x0E
	mov al, 'l'
	int 0x10
	jmp detectar_tecla

scancode_m:
	mov ah, 0x0E
	mov al, 'm'
	int 0x10
	jmp detectar_tecla

scancode_n:
	mov ah, 0x0E
	mov al, 'n'
	int 0x10
	jmp detectar_tecla

scancode_o:
	mov ah, 0x0E
	mov al, 'o'
	int 0x10
	jmp detectar_tecla

scancode_p:
	mov ah, 0x0E
	mov al, 'p'
	int 0x10
	jmp detectar_tecla

scancode_q:
	mov ah, 0x0E
	mov al, 'q'
	int 0x10
	jmp detectar_tecla

scancode_r:
	mov ah, 0x0E
	mov al, 'r'
	int 0x10
	jmp detectar_tecla

scancode_s:
	mov ah, 0x0E
	mov al, 's'
	int 0x10
	jmp detectar_tecla

scancode_t:
	mov ah, 0x0E
	mov al, 't'
	int 0x10
	jmp detectar_tecla

scancode_u:
	mov ah, 0x0E
	mov al, 'u'
	int 0x10
	jmp detectar_tecla

scancode_v:
	mov ah, 0x0E
	mov al, 'v'
	int 0x10
	jmp detectar_tecla

scancode_w:
	mov ah, 0x0E
	mov al, 'w'
	int 0x10
	jmp detectar_tecla

scancode_x:
	mov ah, 0x0E
	mov al, 'x'
	int 0x10
	jmp detectar_tecla

scancode_y:
	mov ah, 0x0E
	mov al, 'y'
	int 0x10
	jmp detectar_tecla

scancode_z:
	mov ah, 0x0E
	mov al, 'z'
	int 0x10
	jmp detectar_tecla

scancode_espacio:
	mov ah, 0x0E
	mov al, ''
	int 0x10
	jmp detectar_tecla

scancode_enter:
	mov si, enter_msg_scancode

.next_char:
    lodsb
    cmp al, 0
    je .fin
    mov ah, 0x0E
    int 0x10
    jmp .next_char
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00
    int 0x10

.fin:
	jmp detectar_tecla

enter_msg_scancode db 0x0D, 0x0A, '> ', 0