; ntecho.asm: read stdin, write stdout
global _start
section .bss
buf: resb 64

section .text
_start:
    mov eax, 0          ; syscall 0: read
    mov edi, 0          ; fd 0: stdin
    mov rsi, buf        ; where the bytes go
    mov edx, 64         ; at most 64 bytes
    syscall             ; RAX = bytes read (0 = end of input)
got:
    mov rdx, rax        ; write exactly that many bytes
    mov eax, 1          ; syscall 1: write
    mov edi, 1          ; fd 1: stdout
    mov rsi, buf
    syscall
done:
    xor edi, edi        ; exit status 0
    mov eax, 60
    syscall
