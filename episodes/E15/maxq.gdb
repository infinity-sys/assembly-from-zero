set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
break after
commands
  silent
  showregs after rax rcx rdx
  continue
end
break done
starti
printf "x/10gd &arr\n"
x/10gd &arr
continue
showregs done rax rcx
printf "x/10gd &arr\n"
x/10gd &arr
