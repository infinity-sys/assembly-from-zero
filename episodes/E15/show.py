import gdb
def sreg(r):
    v = int(gdb.parse_and_eval("$" + r)) & 0xFFFFFFFFFFFFFFFF
    return v - (1 << 64) if v >> 63 else v
def ureg(r):
    return int(gdb.parse_and_eval("$" + r)) & 0xFFFFFFFFFFFFFFFF
def memstr(addr, n):
    mem = bytes(gdb.selected_inferior().read_memory(addr, n))
    out = []
    for b in mem:
        if 32 <= b < 127: out.append(chr(b))
        elif b == 0: out.append("\\0")
        elif b == 10: out.append("\\n")
        else: out.append(f"\\x{b:02x}")
    return '"' + "".join(out) + '"'
def df():
    return "DF=1" if ureg("eflags") & 0x400 else "DF=0"
class ShowRegs(gdb.Command):
    """showregs LABEL REG...: registers as signed decimals."""
    def __init__(self): super().__init__("showregs", gdb.COMMAND_USER)
    def invoke(self, arg, tty):
        a = arg.split()
        print(f"{a[0]:<6} " + "  ".join(f"{r.upper()}={sreg(r)}" for r in a[1:]))
class ShowHex(gdb.Command):
    """showhex LABEL REG...: registers in hex."""
    def __init__(self): super().__init__("showhex", gdb.COMMAND_USER)
    def invoke(self, arg, tty):
        a = arg.split()
        print(f"{a[0]:<6} " + "  ".join(f"{r.upper()}=0x{ureg(r):X}" for r in a[1:]))
class ShowPtr(gdb.Command):
    """showptr LABEL SRC DST N: RSI/RDI as offsets, RCX, AL, DF, DST bytes."""
    def __init__(self): super().__init__("showptr", gdb.COMMAND_USER)
    def invoke(self, arg, tty):
        a = arg.split()
        lab, srcn, dstn, n = a[0], a[1], a[2], int(a[3])
        rsi, rdi = ureg("rsi"), ureg("rdi")
        src = int(gdb.parse_and_eval(f"(long)&{srcn}"))
        dst = int(gdb.parse_and_eval(f"(long)&{dstn}"))
        print(f"{lab:<8} RSI={srcn}+{rsi-src}  RDI={dstn}+{rdi-dst}"
              f"  RCX={sreg('rcx')}  {df()}  {dstn}={memstr(dst, n)}")
class ShowDI(gdb.Command):
    """showdi LABEL DST N: RDI as offset, RCX, AL, DF, DST bytes."""
    def __init__(self): super().__init__("showdi", gdb.COMMAND_USER)
    def invoke(self, arg, tty):
        a = arg.split()
        lab, dstn, n = a[0], a[1], int(a[3]) if len(a) > 3 else int(a[2])
        rdi = ureg("rdi")
        dst = int(gdb.parse_and_eval(f"(long)&{dstn}"))
        print(f"{lab:<8} RDI={dstn}+{rdi-dst}  RCX={sreg('rcx')}"
              f"  AL={ureg('al')}  {df()}  {dstn}={memstr(dst, n)}")
class Trace(gdb.Command):
    """trace STOP: print each instruction until label STOP."""
    def __init__(self): super().__init__("trace", gdb.COMMAND_USER)
    def invoke(self, arg, tty):
        stop = int(gdb.parse_and_eval(f"(long)&{arg}"))
        arch = gdb.selected_frame().architecture()
        while True:
            pc = int(gdb.parse_and_eval("$pc"))
            ins = arch.disassemble(pc)[0]["asm"]
            sym = gdb.execute(f"info symbol {pc}", to_string=True).split(" in ")[0]
            print(f"run  {sym:<14} {' '.join(ins.split())}")
            if pc == stop: break
            gdb.execute("stepi", to_string=True)
ShowRegs(); ShowHex(); ShowPtr(); ShowDI(); Trace()
