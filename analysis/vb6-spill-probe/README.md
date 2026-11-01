# Control-array vtable spill repair

The four residual failures in pass 5 are `0x52e660`, `0x67c320`, `0xb10e80`
and `0xae8180`. Their control-array vtables are saved to private frame words,
then reloaded after numeric helpers overwrite volatile registers.

The solver now tracks four-byte spills below every address-taken local. It
rejects frame-address escape and indexed EBP addressing, and invalidates
partially overwritten words. Positive and negative self-checks are embedded
in the solver. The fixed control-array slot `0x40` removes twelve bytes.

`solver-focused.py` is a copy of the shared solver restricted to these four
procedures; `scope.json` records the original source hash and the only changes.
The focused results are retained separately, then merged with all pass-5 facts
for the repair. Nineteen additional call-site facts change only these four
procedures. The original executable is unchanged.

`results.json` contains fresh decompilation of all four corrected procedures:
no errors and no SP warnings. `validation.json` records the saved database hash.
This focused result is not a complete application certificate. The final
combined database still needs fresh checks of all 3,006 known procedures.
