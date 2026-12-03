; slen.asm — strlen with repne scasb
global _start
section .data
msg: db "Hello", 0

section .text
_start:
    mov rdi, msg            ; start of the string
    xor al, al              ; AL = 0, the terminator
    mov rcx, -1             ; a very large count
    cld                     ; walk addresses forward
before:
    nop                     ; landing place for a breakpoint
    repne scasb             ; scan until [RDI] equals AL
after:
    not rcx                 ; bytes scanned, including the 0
    dec rcx                 ; length without the 0
done:
    mov rdi, rcx            ; exit status = the length
    mov eax, 60
    syscall
