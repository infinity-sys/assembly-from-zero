; ntcount.asm: open, read, close, count
global _start
section .data
%ifdef MISSING
path: db "nope.txt", 0
%else
path: db "poem.txt", 0
%endif

section .bss
buf: resb 4096

section .text
_start:
    mov eax, 2          ; syscall 2: open
    mov rdi, path       ; a file name ending in 0
    xor esi, esi        ; flags 0: read only
    syscall             ; RAX = fd, or minus an error number
opened:
    test rax, rax
    js fail             ; negative: open failed
    mov r12, rax        ; keep the fd
    mov eax, 0          ; syscall 0: read
    mov rdi, r12
    mov rsi, buf
    mov edx, 4096
    syscall             ; RAX = bytes read
got:
    mov r13, rax        ; r13 = how many bytes we have
    mov eax, 3          ; syscall 3: close
    mov rdi, r12
    syscall
    xor ecx, ecx        ; i = 0
    xor r8d, r8d        ; lines = 0
    xor r9d, r9d        ; words = 0
    xor r10d, r10d      ; inside a word? 0 = no
top:
    cmp rcx, r13
    jae counted         ; all bytes seen
    movzx eax, byte [buf + rcx]
    cmp al, 10          ; a newline?
    jne notnl
    inc r8              ; one more line
notnl:
    cmp al, ' '
    jbe space           ; space, newline, tab: not part of a word
    test r10, r10
    jnz next            ; already inside a word
    inc r9              ; a new word starts here
    mov r10d, 1
    jmp next
space:
    xor r10d, r10d      ; outside a word
next:
    inc rcx
    jmp top
counted:
%ifdef WORDS
    mov rdi, r9         ; exit status = words
%else
    mov rdi, r8         ; exit status = lines
%endif
done:
    mov eax, 60
    syscall
fail:
    mov edi, 1          ; exit status 1
    jmp done
