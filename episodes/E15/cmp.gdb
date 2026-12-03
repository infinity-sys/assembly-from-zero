set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
break before
break after
break done
starti
continue
showptr before a b 3
printf "x/3cb &a\n"
x/3cb &a
printf "x/3cb &b\n"
x/3cb &b
continue
showptr after a b 3
printf "ZF = %d\n", ($eflags & 0x40) != 0
p $eflags
continue
showregs done rdi
