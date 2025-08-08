cls
nasm -f bin src\boot\boot.asm -o bin\AsOS.bin
qemu-system-x86_64 bin\AsOS.bin