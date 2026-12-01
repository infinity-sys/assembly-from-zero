set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
break done
run
showhex done al bx ecx rdx
echo (gdb) x/15xb &one\n
x/15xb &one
echo (gdb) x/5dh &nums\n
x/5dh &nums
echo (gdb) x/6cb &stars\n
x/6cb &stars
echo (gdb) x/4cb &msg\n
x/4cb &msg
