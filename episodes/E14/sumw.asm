; sumw.asm - sum an array of 5 words: base + i*2
global _start

section .data
nums:   dw 10, 20, 30, 40, 50   ; 5 words, 2 bytes each
N       equ 5                   ; the element count

section .text
_start:
    xor eax, eax                ; sum = 0
    xor ecx, ecx                ; i = 0
top:
    cmp rcx, N                  ; i < N?
    jae done                    ; no: all summed
%ifdef BUG
    movzx edx, word [nums + rcx]    ; bug: scale 1
%else
    movzx edx, word [nums + rcx*2]  ; x = nums[i]
%endif
    add rax, rdx                ; sum += x
    inc rcx                     ; i++
    jmp top                     ; next element
done:
    mov rdi, rax                ; exit status = sum
    mov eax, 60                 ; exit
    syscall
