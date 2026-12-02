# E14 · Arrays and Strings in Memory

Video: https://youtu.be/K9aukgZaX5o

Build any program (Linux or WSL2; on macOS use the Docker lab from the main README):

```sh
nasm -f elf64 -g -F dwarf reverse.asm -o reverse.o && ld -o reverse reverse.o
./reverse
gdb -q -nx -batch -x reverse.gdb ./reverse     # left, right and the 8 letters on every pass
```

The `.gdb` scripts load `show.py` (in this folder: the E13 commands plus `showhex`, registers in hex,
and `showlr`, the two pointers of reverse.asm). Run them from this folder.

Some programs have a second build, chosen with `-d` when you assemble:

```sh
nasm -f elf64 -g -F dwarf -dX=7 abs.asm -o abs7.o && ld -o abs7 abs7.o            # x = 7
nasm -f elf64 buf.asm -o buf.o && ld -o buf buf.o                               # buffer in .bss
nasm -f elf64 -dDATA buf.asm -o bufd.o && ld -o bufd bufd.o                     # buffer in .data
nasm -f elf64 -g -F dwarf -dBUG sumw.asm -o sumbug.o && ld -o sumbug sumbug.o    # scale 1: the bug
nasm -f elf64 -g -F dwarf -dRO reverse.asm -o revro.o && ld -o revro revro.o     # msg in .rodata
```

## E13 answer: abs(x) with no jump (abs.asm, abs.gdb)

`mov rdx, rax`, `neg rdx` (SF = 1 if -x is negative), `cmovns rax, rdx`. x = -7: RAX = 7, RDX = 7;
x = 7: RAX = 7, RDX = -7. The same four instructions run for both inputs, and both exit with 7.

## The programs (real output, NASM 2.16.03, GNU ld/nm/size 2.44, GDB 16.3, Debian 13 x86-64)

| File | Idea | Real result |
|---|---|---|
| data.asm | `db`, `dw`, `dd`, `dq`, `times`, a string and `mlen equ $ - msg` | `nm -n data`: one 0x402000, two +1, four +3, eight +7, nums +15, stars +25, msg +31, mlen = 4 (absolute). `x/15xb &one`: 11 33 22 77 66 55 44 ff ee dd cc bb aa 99 88 (lowest byte first) |
| buf.asm | a 64 KiB buffer: `resb` in `.bss`, or `times 65536 db 0` in `.data` (`-dDATA`) | file size 4816 bytes (buf) vs 74416 bytes (bufd), both built without `-g` so the sizes do not depend on the folder; `size`: bss 65536 vs data 65536; GDB shows 7, zeros ... 9 |
| sumw.asm | sum of 5 words with `movzx edx, word [nums + rcx*2]` | RAX = 150, exit 150. With `-dBUG` (scale 1): RAX = 12860 = 0x323C, exit 60 |
| reverse.asm | reverse a string in place with two pointers | stressed -> desserts in 4 swaps. With `-dRO` (msg in `.rodata`): Segmentation fault, exit 139 |

GDB units are not NASM sizes: in `x/NFU`, `b` = 1 byte, `h` = 2, `w` = 4 and `g` = 8 bytes,
while a NASM `dw` word is 2 bytes.

## Your turn (answer in E15)

Make an array of 10 quad words with `dq`: 3, 41, 7, 26, 99, 12, 58, 0, 84, 30. Find the largest with a
loop, an index (`[arr + rcx*8]`) and `cmovg`. The exit status should be 99. Check the array in GDB with `x/10gd &arr`.
