set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
x/10xb &nums
break top
run
while $rcx < 5
  showregs top rcx rax
  continue
end
showregs top rcx rax
break done
continue
showregs done rax rdi
showhex done rax
