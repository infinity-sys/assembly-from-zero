set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
break before
break after
break done
starti
continue
showdi before msg 6
showhex before rcx
printf "x/6cb &msg\n"
x/6cb &msg
continue
showdi after msg 6
showhex after rcx
showregs after rcx
continue
showregs done rcx
