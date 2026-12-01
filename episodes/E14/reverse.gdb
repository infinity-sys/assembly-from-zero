set pagination off
set style enabled off
set disassembly-flavor intel
source show.py
break top
run
set $n = 0
while $rsi < $rdi
  eval "showlr pass%d", $n
  set $n = $n + 1
  continue
end
showlr stop
break done
continue
