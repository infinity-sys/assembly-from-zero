set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
break done
run
x/4xb &buf
x/4xb (char *) &buf + 65532
