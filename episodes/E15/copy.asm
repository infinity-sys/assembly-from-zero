; copy.asm — copy src to dst with rep movsb
global _start
section .data
src: db "Hello"
len  equ $ - src
dst: db "?????", 10

section .text
_start:
    mov rsi, src            ; source pointer
    mov rdi, dst            ; destination pointer
    mov ecx, len            ; how many bytes
    cld                     ; walk addresses forward
before:
    nop                     ; landing place for a breakpoint
    rep movsb               ; copy RCX bytes, src -> dst
after:
    mov eax, 1              ; write
    mov edi, 1
    mov rsi, dst
    mov edx, len + 1
    syscall
    xor edi, edi
    mov eax, 60
    syscall
