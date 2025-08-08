a:
	mov ah, 0x0E
	mov al, 'a'
	int 0x10
	ret

b:
	mov ah, 0x0E
	mov al, 'b'
	int 0x10
	ret

c:
	mov ah, 0x0E
	mov al, 'c'
	int 0x10
	ret

d:
	mov ah, 0x0E
	mov al, 'd'
	int 0x10
	ret

e:
	mov ah, 0x0E
	mov al, 'e'
	int 0x10
	ret

f:
	mov ah, 0x0E
	mov al, 'f'
	int 0x10
	ret

g:
	mov ah, 0x0E
	mov al, 'g'
	int 0x10
	ret

h:
	mov ah, 0x0E
	mov al, 'h'
	int 0x10
	ret

i:
	mov ah, 0x0E
	mov al, 'i'
	int 0x10
	ret

j:
	mov ah, 0x0E
	mov al, 'j'
	int 0x10
	ret

k:
	mov ah, 0x0E
	mov al, 'k'
	int 0x10
	ret

l:
	mov ah, 0x0E
	mov al, 'l'
	int 0x10
	ret

m:
	mov ah, 0x0E
	mov al, 'm'
	int 0x10
	ret

n:
	mov ah, 0x0E
	mov al, 'n'
	int 0x10
	ret

o:
	mov ah, 0x0E
	mov al, 'o'
	int 0x10
	ret

p:
	mov ah, 0x0E
	mov al, 'p'
	int 0x10
	ret

q:
	mov ah, 0x0E
	mov al, 'q'
	int 0x10
	ret

r:
	mov ah, 0x0E
	mov al, 'r'
	int 0x10
	ret

s:
	mov ah, 0x0E
	mov al, 's'
	int 0x10
	ret

t:
	mov ah, 0x0E
	mov al, 't'
	int 0x10
	ret

u:
	mov ah, 0x0E
	mov al, 'u'
	int 0x10
	ret

v:
	mov ah, 0x0E
	mov al, 'v'
	int 0x10
	ret

w:
	mov ah, 0x0E
	mov al, 'w'
	int 0x10
	ret

x:
	mov ah, 0x0E
	mov al, 'x'
	int 0x10
	ret

y:
	mov ah, 0x0E
	mov al, 'y'
	int 0x10
	ret

z:
	mov ah, 0x0E
	mov al, 'z'
	int 0x10
	ret

espacio:
	mov ah, 0x0E
	mov al, ' '
	int 0x10
	ret

enter: 
	mov si, enter_msg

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
	ret

enter_msg db 0x0D, 0x0A, 0