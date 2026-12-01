; data.asm - data of every size, laid out in memory
global _start

section .data
one:    db 0x11                 ; 1 byte
two:    dw 0x2233               ; 2 bytes: a word
four:   dd 0x44556677           ; 4 bytes: a double word
eight:  dq 0x8899AABBCCDDEEFF   ; 8 bytes: a quad word
nums:   dw 10, 20, 30, 40, 50   ; 5 words = 10 bytes
stars:  times 6 db '*'          ; 6 bytes, all '*'
msg:    db "Hi!", 10            ; 3 letters + newline
mlen    equ $ - msg             ; 4 = bytes since msg

section .text
_start:
    mov al, [one]       ; 1 byte
    mov bx, [two]       ; 2 bytes
    mov ecx, [four]     ; 4 bytes
    mov rdx, [eight]    ; 8 bytes
done:
    mov eax, 60         ; exit
    xor edi, edi        ; status 0
    syscall
