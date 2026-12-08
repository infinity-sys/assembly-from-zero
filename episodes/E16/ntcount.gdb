set pagination off
set style enabled off
source show.py
break opened
break got
break counted
run
showregs opened rax
continue
showregs got rax
continue
showregs counted r8 r9
