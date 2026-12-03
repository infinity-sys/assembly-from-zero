; maxq.asm — largest of 10 qwords (the E14 exercise)
global _start
section .data
arr: dq 3, 41, 7, 26, 99, 12, 58, 0, 84, 30
n    equ 10

section .text
_start:
    mov rax, [arr]          ; max so far: element 0
    mov ecx, 1              ; i = 1
top:
    cmp rcx, n
    jae done
    mov rdx, [arr + rcx*8]  ; element i
    cmp rdx, rax
    cmovg rax, rdx          ; if greater: keep it
after:
    inc rcx
    jmp top
done:
    mov rdi, rax            ; exit status = the max
    mov eax, 60
    syscall
