; cmp.asm — compare two 3-byte strings with repe cmpsb
global _start
section .data
a: db "cat"
b: db "car"
n  equ 3

section .text
_start:
    mov rsi, a              ; first string
    mov rdi, b              ; second string
    mov ecx, n              ; how many bytes
    cld                     ; walk addresses forward
before:
    nop                     ; landing place for a breakpoint
    repe cmpsb              ; until a mismatch or RCX=0
after:
    mov edi, 1              ; not equal (default)
    jne done                ; ZF = 0: they differed
    xor edi, edi            ; ZF = 1: they matched
done:
    mov eax, 60
    syscall
