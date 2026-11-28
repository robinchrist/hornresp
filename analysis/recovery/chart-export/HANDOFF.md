# Main chart exports

The typed main chart writer in `hornresp_chart_export.py` emits ASCII with
Windows CRLF. It takes a calculated `HornSweep` for All Charts, SPL, Ze or
Za, or the `DirectivityCurve` from `calculate_directivity(...).directivity_index(...)`
for the Directivity Index. The array boundary is native index 1 through
right+1 inclusive, which gives 533 records at either frequency range.
File-format names accept the optional leading dot.

| Original writer | File formats | Precision and spacing |
| --- | --- | --- |
| `0xfc74d0` All Charts | TXT, CSV | Six places in all 16 cells, then locale punctuation. One blank line after the heading. |
| `0xfc8fb0` SPL | TXT, FRD | Six places first, then two. Decimal point and tab in both locales. |
| `0xfc9890` Ze | TXT, ZMA | Six places first, then two. Decimal point and tab in both locales. |
| `0xfcb840` Za | TXT, CSV | Six places first, then 2/3/2. TXT uses decimal point and tab. CSV uses the locale decimal and delimiter. |
| `0xfc8880` DI | TXT, CSV | Six places first, then 2/4. Both formats preserve decimal locale. |

The first four methods dispatch through frmTransfer. The DI command goes
through vtable offset 1888 and thunk `0x423d85`. Its writer reads column 15
of `118874c` after `0x827040` sets `1188754` and prints the literal heading
`Freq (hertz)` and `DI`. The VB string pattern left-aligns text shorter than
its width and keeps the rightmost eight characters for SPL, Ze and Za TXT
and rightmost nine characters for the DI value. In DI CSV it preserves that
padding. Decimal-comma CSV uses a semicolon.

All Charts heading labels and row ordering come from the original pushes
at `0xfc7778` and `0xfc85b5`. The field under Ra is the reactance, and the
field under Xa is the resistance. The written phase fields under WPhase,
UPhase and CPhase contain native column 8, separately stored `118883c`, and
column 5 in that order. `0x10fa3b0` computes `118883c` as the negative of
the fixed-winding unwrapped phase. The SPL writer also prints column 8
under the WPhase heading. Za exports the normalized magnitude under the
heading `Za (ohms)` and calls the phase helper with the normalized
reactance as the real argument. All Charts and Za clip only the normalized
resistance to signed 990. The optional export visibility mask consumes one
Boolean per export row. An inactive SPL cell becomes eight spaces in All
Charts and its entire row is omitted in the SPL writer.

## Verification

Run `python analysis/recovery/chart-export/build.py` after preparing the
profile PE image. Run `python -m unittest discover -s tests -p test_chart_export.py`.
The fixture enters the five original writers immediately before their
header call and stops at FileClose. It supplies two-row prepared Variant
arrays, angular control state, print delimiter and fixed locale. The
original row loops, component selection, native phase helper, formatting
and Microsoft VB6 Print File runtime worker all execute in the mapped
copies. The adapter supplies Variant/COM and file IO at the boundaries.
Tests compare complete header and selected file rows across the 1 Hz
calculator workflow, both locales, angular masks, over-width truncation,
decimal ties and impedance saturation. A separate 10 Hz directivity
workflow verifies the 20 kHz last sample.
