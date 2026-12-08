; memcmp.asm: the E15 exercise (0 = equal)
global _start
section .data
s1: db "hello"
%ifdef EQ
s2: db "hello"
%else
s2: db "helLo"
%endif
n   equ 5

section .text
_start:
    mov rsi, s1
    mov rdi, s2
    mov ecx, n
    cld                 ; DF = 0: forward
before:
    nop                 ; landing place for a breakpoint
    repe cmpsb          ; compare while equal and RCX is not 0
after:
    je equal            ; ZF = 1: all 5 bytes matched
    mov rax, rsi
    sub rax, s1         ; RSI is one past the mismatch
    mov rdi, rax        ; so this is the 1-based index
    jmp done
equal:
    xor edi, edi        ; equal: exit status 0
done:
    mov eax, 60
    syscall
