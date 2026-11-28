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
| `0x6e4ee0` Memory displacement | TXT, CSV | Six places first, then 2/3. TXT uses a decimal point and fixed-width fields. CSV uses locale punctuation and variable widths. |

The main File → Export actions `0x7fd3f0`, `0x7fd4f0`, `0x7fd5f0`,
and `0x7fd6f0` open frmTransfer. Its selection handler at `0xf81100`
dispatches All Charts, SPL, Ze, and Za through slots 1884, 1892,
1896, and 1908. The separate frmMain method `0xa1c750` writes the
automatic tab-delimited TXT file called by the calculation handler
`0x79a390` through slot 2752. It uses the same physical chart columns
and Print File row descriptor as the manual All Charts export.

The original chart array stores reactance in column 0 and resistance
in column 1. The All Charts writer prints them under the physical Ra
and Xa headings, in that order. All Charts and Za clip only the normalized
reactance to signed 990 before computing magnitude. Za passes resistance
as the real component and the clipped reactance as the imaginary
component to its phase helper.

WPhase uses native column 8, the saved wrapped phase. UPhase uses the
fixed-winding unwrapped phase from `0x118883c`. CPhase reads column 5,
which the standard chart initializes to the wrapped phase and the
original phase-alignment callback can replace. The portable export uses
the standard chart's CPhase. SPL + Phase also prints the wrapped column
8. An inactive SPL cell becomes eight spaces in All Charts, and SPL +
Phase omits the whole row.

The live SPL and Za files place the text at the right
edge of eight characters. The Ze writer uses the same native width pattern. The isolated formatter preserves the same
numeric substring and has a different padding direction. DI uses its
separate selection and formatting path through vtable offset 1888 and
thunk `0x423d85`. It reads column 15 of `0x118874c` after `0x827040`
sets `0x1188754`. The isolated DI fixture checks eight-character
frequency padding and nine-character DI padding. Decimal-comma CSV uses
a semicolon.

## Verification

Run `python analysis/recovery/chart-export/build.py` after preparing the
profile PE image. Run `python -m unittest discover -s tests -p test_chart_export.py`.
The fixture enters the five original writers immediately before their
header call and stops at FileClose. It supplies two-row prepared Variant
arrays, angular control state, print delimiter and fixed locale. The
original row loops, component selection, native phase helper, formatting
and Microsoft VB6 Print File runtime worker all execute in the mapped
copies. The adapter supplies Variant/COM and file IO at the boundaries.
Tests compare headers, numeric fields, selected rows, both locales,
angular masks, over-width truncation, decimal ties and impedance
saturation. The packet uses the original physical array positions.
The narrow-writer comparison aligns the oracle's numeric substrings
using the live application padding. A separate 10 Hz directivity
workflow verifies the 20 kHz last sample.

Full-file integration tests load the original default record and its
original All Charts file, `../dat/native-default-acoustic.txt`. They also
compare the complete `native-room-included.txt` produced with room gain
(20 Hz, −3 dB), (100 Hz, 6 dB), (1000 Hz, 0 dB), and (5000 Hz, −2 dB).
Two further live files compare all 533 SPL and Za rows for the original
tapped-horn record in `../dat/examples/TH.txt`. All four comparisons
match bytes, including phase winding, masks, alignment and line endings.

## Memory displacement

`export_displacement_chart(sweep)` takes the prepared main diaphragm values.
`export_displacement_chart(dual_offset_chart, driver=0)` selects the first
diaphragm in a Dual Offset TL chart. Select `driver=1` for the second. Pass a
Multiple Entry chart from `wizard.chart('displacement', entry=...)` to
export its selected driver. The calculator shortcut is
`export_chart_data(sweep, 'displacement')`.

The dedicated Memory writer uses the literal header `Xd (mm)` without the
trailing space from All Charts. The Loudspeaker Wizard writer at `0x6e4ee0`
calls its displacement refresh method at virtual slot 2148, then exports
the prepared trace at form offset 1216. Its chart frequency factor can
force a final frequency of 200 times the effective grid base. The BC/BP
family handlers, including `0xbe47a0`, `0xe12e40`, `0xe14750` and
`0xf6ef60`, use the same TXT and CSV fields and can shorten their chart at
2 kHz. The portable writer uses the frequencies in the prepared source.
The separate Windows chart-range controls remain part of the source chart
workflow.

Operation 9 enters each original TXT/CSV writer branch before the heading
and stops at FileClose, supplying the selected displacement SAFEARRAY and
two-row bounds. Tests cover regenerated log-frequency rows, the explicit
upper frequency branch, both locales, sub-resolution values and width
overflow. Full typed main and dual-offset calculator workflows verify the
selected trace and last exported row.
