set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
run
x/i $pc
showhex fault rsi
