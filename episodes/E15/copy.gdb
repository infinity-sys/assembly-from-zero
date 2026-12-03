set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
break before
break after
starti
continue
showptr before src dst 5
printf "x/5cb &src\n"
x/5cb &src
printf "x/5cb &dst\n"
x/5cb &dst
continue
showptr after src dst 5
printf "x/5cb &dst\n"
x/5cb &dst
