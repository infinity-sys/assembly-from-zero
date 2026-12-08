set pagination off
set style enabled off
source show.py
break got
run < hello.txt
showregs got rax
printf "x/6cb &buf\n"
x/6cb &buf
kill
run < /dev/null
showregs got rax
