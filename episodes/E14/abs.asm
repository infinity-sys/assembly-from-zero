; abs.asm - E13 your turn: abs(x) with no jump at all
%ifndef X
%define X -7            ; x = -7 unless the build says
%endif
global _start

section .text
_start:
    mov rax, X          ; rax = x
    mov rdx, rax        ; rdx = x, a copy
    neg rdx             ; rdx = -x, SF = 1 if -x < 0
    cmovns rax, rdx     ; SF = 0: -x not negative, take it
done:
    mov rdi, rax        ; exit status = abs(x)
    mov eax, 60         ; exit
    syscall
