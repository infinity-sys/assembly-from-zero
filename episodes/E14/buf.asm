; buf.asm - 64 KiB of zeros: in .bss, or (-dDATA) in .data
SIZE    equ 65536               ; 64 KiB
global _start

%ifdef DATA
section .data
buf:    times SIZE db 0         ; zeros stored in the file
%else
section .bss
buf:    resb SIZE               ; zeros at run time
%endif

section .text
_start:
    mov byte [buf], 7           ; the first byte
    mov byte [buf + SIZE - 1], 9  ; the last byte
done:
    mov eax, 60                 ; exit
    xor edi, edi                ; status 0
    syscall
