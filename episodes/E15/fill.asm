; fill.asm — fill a buffer with '*' using rep stosb
global _start
section .data
buf: db "........", 10       ; 8 dots, then a newline
n    equ 8

section .text
_start:
    mov rdi, buf            ; destination pointer
    mov al, '*'             ; the byte to store
    mov ecx, n              ; how many bytes
    cld                     ; walk addresses forward
before:
    nop                     ; landing place for a breakpoint
    rep stosb               ; store AL, RCX times
after:
    mov eax, 1              ; write
    mov edi, 1
    mov rsi, buf
    mov edx, n + 1
    syscall
    xor edi, edi
    mov eax, 60
    syscall
