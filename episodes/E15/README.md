# E15 · String Instructions: rep movsb, stosb, scasb, cmpsb

Video: https://youtu.be/Xe9vnc-B2-0

Build any program (Linux or WSL2; on macOS use the Docker lab from the main README):

```sh
nasm -f elf64 -g -F dwarf copy.asm -o copy.o && ld -o copy copy.o
./copy
gdb -q -nx -batch -x copy.gdb ./copy     # RSI, RDI, RCX and dst, before and after
```

The `.gdb` scripts load `show.py` (in this folder: the E14 commands plus `showptr` and
`showdi`, which print RSI/RDI as offsets, RCX, and a memory snippet). Run them from this folder.

A `nop` sits just before each `rep` so a breakpoint can land there. A breakpoint on a `rep`
string instruction itself would stop after every byte.

## E14 answer: the largest of 10 qwords (maxq.asm, maxq.gdb)

`mov rax, [arr]`, then a loop with `[arr + rcx*8]` and `cmovg rax, rdx`.
The array is `3, 41, 7, 26, 99, 12, 58, 0, 84, 30`. RAX becomes 41, then 99, and stays 99.
`x/10gd &arr` shows the ten values. The exit status is 99.

## The programs (real output, NASM 2.16.03, GNU ld 2.44, GDB 16.3, Debian 13 x86-64)

| File | Idea | Real result |
|---|---|---|
| copy.asm | `rep movsb` copies 5 bytes, `src "Hello"` to `dst "?????"`, after `cld` | before: RSI=src+0, RDI=dst+0, RCX=5, DF=0, dst="?????". after: RSI=src+5, RDI=dst+5, RCX=0, dst="Hello". The program prints `Hello` and exits 0 |
| fill.asm | `rep stosb` fills 8 bytes with AL = `'*'` (42) | before: RDI=buf+0, RCX=8, AL=42, DF=0, buf="........". after: RDI=buf+8, RCX=0, buf="********". The program prints `********` and exits 0 |
| slen.asm | `strlen` with `repne scasb` on `"Hello", 0` | before: RDI=msg+0, RCX=-1 = 0xFFFFFFFFFFFFFFFF, AL=0. after the scan: RDI=msg+6, RCX=-7 = 0xFFFFFFFFFFFFFFF9. `not rcx` then `dec rcx` leaves RCX = 5. Exit status 5 |
| cmp.asm | `repe cmpsb` on `"cat"` and `"car"` | before: RSI=a+0, RDI=b+0, RCX=3. after: RSI=a+3, RDI=b+3, RCX=0, ZF=0, eflags = [ IF ]. Exit status 1 |

The direction flag (DF) is cleared with `cld` in every program, so addresses walk forward.

## Your turn (answer in E16)

Compare these two 5-byte strings with `repe cmpsb`: `db "hello"` and `db "helLo"`.
Exit with 0 if they are equal. If they differ, exit with the 1-based index of the first
difference. For these two, the exit status should be 4. Also try the second string as
`"hello"`: the exit status should be 0. After `repe cmpsb`, RSI and RDI have already
stepped past the mismatch (or past the end). Use `cld`.
