; reverse.asm - reverse a string in place, then print it
global _start

%ifdef RO
section .rodata             ; read-only data: try -dRO
%else
section .data               ; read-write data
%endif
msg:    db "stressed", 10   ; 8 letters + newline
len     equ $ - msg - 1     ; 8: the letters only

section .text
_start:
    mov rsi, msg            ; left = the first letter
    lea rdi, [msg + len - 1]    ; right = the last letter
top:
    cmp rsi, rdi            ; left below right?
    jae done                ; no: they met, stop
    mov al, [rsi]           ; al = *left
    mov bl, [rdi]           ; bl = *right
    mov [rsi], bl           ; *left = bl
    mov [rdi], al           ; *right = al
    inc rsi                 ; left++
    dec rdi                 ; right--
    jmp top                 ; the next pair
done:
    mov eax, 1              ; syscall 1 = write
    mov edi, 1              ; fd 1 = stdout
    mov rsi, msg            ; the text
    mov edx, len + 1        ; 9 bytes, with the newline
    syscall
    mov eax, 60             ; exit
    xor edi, edi            ; status 0
    syscall
