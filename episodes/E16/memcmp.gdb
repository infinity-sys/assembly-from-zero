set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
break before
break after
break done
starti
continue
showptr before s1 s2 5
continue
showptr after s1 s2 5
printf "ZF = %d\n", ($eflags & 0x40) != 0
continue
showregs done rdi
