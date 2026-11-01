# Expanded VB6 repair

This snapshot extends the earlier `../vb6-repair/` database with the proven
`__vbaR8Sgn` IAT signature at 0x401064: `short __stdcall(double)`.
The bundled runtime implementation at 0x735086f2 returns the sign in AX and
executes `ret 8`; see `../initial/evidence/vb-r8sgn.asm`.

The square-root call at 0x11173e6 now changes SP from -280 to -272.
`receipts.json` records eleven warning-free decompilations and no manual stack
overrides. The earlier incorrect 63-argument inference was a shared helper type
problem. Changing the type and rebuilding analysis resolved it.

The snapshot contains eighteen corrected IAT types. The repair script is being
extended to additional numeric functions; later runs use separate directories.
An SP-clean decompilation is evidence about analysis consistency, not proof of
the translated formula or validation of all application call sites.
