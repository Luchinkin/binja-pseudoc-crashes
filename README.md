# binja-pseudoc-crashes

Two small Windows programs that Binary Ninja 6.0.10905 analyses normally and then exits on when a function is shown as Pseudo C. Both programs run and exit, and neither is malformed. Medium Level IL and High Level IL show both functions.

Write-up: [The IL Was Fine](https://stackwalk.ing/blog/the-il-was-fine).

| Sample | Pseudo C result | Cause |
|---|---|---|
| `probe.cpp` | Access violation `0xc0000005` in `lang_pseudoc.dll` | A 32-bit read of a register that holds an import cuts the address of the import slot to 32 bits: `0x140002000` becomes `0x40002000`. No symbol exists at that address, and [`pseudoc.cpp`](https://github.com/Vector35/binaryninja-api/blob/775c3b5eed8598217b20e1087afe7aa092a9b4b1/lang/c/pseudoc.cpp#L3197-L3200) calls `GetType()` on the missing symbol one line before it checks for null. |
| `deep.cpp` | Stack overflow `0xc00000fd` | A loop unrolled into 2,048 comparisons becomes one condition of 2,048 `&&` terms. The expression printer calls itself for each operand and has no depth limit. |

## Build

From an x64 Native Tools Command Prompt, with `clang-cl` on `PATH`:

```bat
lib /nologo /def:msvcrt.def /machine:x64 /out:msvcrt_data.lib
cl /nologo /O2 /GS- probe.cpp /link /NODEFAULTLIB /ENTRY:entry /SUBSYSTEM:CONSOLE msvcrt_data.lib
clang-cl /nologo /O2 /GS- deep.cpp /link /NODEFAULTLIB /ENTRY:entry /SUBSYSTEM:CONSOLE
```

`msvcrt.def` becomes an import library for `_environ`, a variable that `msvcrt.dll` exports. `deep.cpp` needs clang for `#pragma clang loop unroll(full)`.

The instructions depend on the compiler. The write-up was measured with MSVC 14.43 and clang 23.1.

## Reproduce

1. Open `probe.exe` or `deep.exe` in Binary Ninja 6.0.10905 on Windows.
2. Go to the function at `0x140001000`. It is `below_limit` in `probe.cpp` and `check` in `deep.cpp`.
3. Switch the view to Pseudo C.

The Binary Ninja process ends, so save other work first.

## Variants

`variants/` holds the hand-assembled test binaries behind the tables in the write-up. Every function is exported, so Binary Ninja shows it by name.

```bat
cd variants
set OPTS=/nologo /NODEFAULTLIB /ENTRY:entry /SUBSYSTEM:CONSOLE
lib /nologo /def:fake.def /machine:x64 /out:fake.lib
ml64 /nologo /c imp.asm noimp.asm cond.asm shapes.asm
link %OPTS% /DEF:imp_exports.def imp.obj fake.lib /OUT:imp.exe
link %OPTS% /DEF:imp_exports.def /BASE:0x400000 /DYNAMICBASE:NO /FIXED imp.obj fake.lib /OUT:imp_lowbase.exe
link %OPTS% /DEF:noimp_exports.def noimp.obj /OUT:noimp.exe
link %OPTS% /DEF:cond_exports.def cond.obj /OUT:cond.exe
link %OPTS% /DEF:shapes_exports.def shapes.obj /OUT:shapes.exe
```

| Source | Output | Contents |
|---|---|---|
| `imp.asm`, `fake.def` | `imp.exe` | One function per instruction. Each loads an import slot into a register and then reads all or part of that register. The import comes from a DLL that does not exist, and its slot is at `0x140002008`. Reads of 32, 16 or 8 bits end in the crash. Reads of 64 bits do not. |
| | `imp_lowbase.exe` | The same code linked at `0x400000`, with the slot at `0x402008`. Cutting that address to 32 bits changes nothing, so only the 16-bit and 8-bit reads crash. |
| `noimp.asm` | `noimp.exe` | The same instructions against ordinary pointers, in a file without an import directory. Nothing crashes until an `ImportAddressSymbol` is defined at `0x140003008`, the pointer that `data_sbb` and `data_add` read. |
| `cond.asm` | `cond.exe` | `cond_N` is one condition of 2 × N terms. `cond_750` is shown as Pseudo C. `cond_1000` overflows the stack. |
| `shapes.asm` | `shapes.exe` | Long chains of loads, arithmetic and comparisons, and a struct initializer. |
