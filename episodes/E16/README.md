# E16 · Reading Input and Files: read, open, close

Video: VIDEO_LINK_PLACEHOLDER

Build any program (Linux or WSL2; on macOS use the Docker lab from the main README):

```sh
nasm -f elf64 -g -F dwarf ntcount.asm -o ntcount.o && ld -o ntcount ntcount.o
./ntcount; echo $?
gdb -q -nx -batch -x ntcount.gdb ./ntcount   # fd, bytes read, lines and words
```

Builds used in the video: `-dEQ` for memcmp (s2 = "hello"), `-dWORDS` for ntcount
(exit status = words) and `-dMISSING` for ntcount (opens `nope.txt`, which does not exist).
The `.gdb` scripts load `show.py` (in this folder). Run them from this folder, next to
`poem.txt` and `hello.txt`.

## E15 answer: memcmp of two 5-byte strings (memcmp.asm, memcmp.gdb)

`repe cmpsb` on `"hello"` and `"helLo"`. After the compare RSI = s1+4, RDI = s2+4, RCX = 1,
ZF = 0. RSI is already one past the mismatch, so `RSI - s1` = 4 is the 1-based index:
exit status 4. With `-dEQ`: RSI = s1+5, RCX = 0, ZF = 1, exit status 0.

## The system calls

| RAX | call | RDI | RSI | RDX | returns in RAX |
|---|---|---|---|---|---|
| 0 | read | fd | buffer | count | bytes read, 0 = end of input |
| 1 | write | fd | buffer | count | bytes written |
| 2 | open | path (ends in a 0 byte) | flags (0 = read only) | | a new fd |
| 3 | close | fd | | | 0 |
| 60 | exit | status | | | |

fd 0 = stdin, fd 1 = stdout, fd 2 = stderr. An error comes back as a negative number:
-2 = -ENOENT (No such file or directory).

## The programs (real output, NASM 2.16.03, GNU ld 2.44, GDB 16.3, Debian 13 x86-64)

| File | Idea | Real result |
|---|---|---|
| ntecho.asm | `read(0, buf, 64)`, then `write(1, buf, RAX)` | input hello.txt: RAX = 6, buf = 104 101 108 108 111 10. input /dev/null: RAX = 0. `echo hello \| ./ntecho` prints `hello`, exit 0 |
| ntcount.asm | open poem.txt, read, close, count lines and words | open returns fd 3, read returns 41, R8 = 4 lines, R9 = 11 words. Exit 4; `-dWORDS` exits 11. `wc -l -w -c poem.txt` prints `4 11 41` |
| ntcount.asm `-dMISSING` | open nope.txt | open returns RAX = -2, `js fail`, exit status 1 |

## Your turn (answer in E17)

When open fails, write `ntcount: no such file` and a newline to stderr (fd 2), then exit
with the error number as the status (`neg rax` turns -2 into 2). For nope.txt the exit
status should be 2; for poem.txt it should still be 4.
