set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
break before
break after
starti
continue
showdi before buf 8
printf "x/8cb &buf\n"
x/8cb &buf
continue
showdi after buf 8
printf "x/8cb &buf\n"
x/8cb &buf
