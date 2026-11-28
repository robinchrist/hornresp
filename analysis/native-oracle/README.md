# Isolated native arithmetic validation

Build with `python3 tools/build_native_oracle.py`; run
`python3 tools/validate_native.py`. GCC with i386 code generation, binutils,
Linux x86-64 and compatibility-mode execution are required. Python dependencies
are standard-library only.

The harness maps the supplied PE sections at their preferred addresses and
executes selected original routines in 32-bit compatibility mode. Its 64-bit
host performs file I/O and process exit. No Windows initialization or 32-bit
Linux system calls are used. The source EXE is unchanged and its SHA-256 is
checked before building:
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.

`seh-patches.json` records every replacement of Windows FS exception-chain
bookkeeping in the private loaded image (194 replacements in the main grid).
Arithmetic instructions are retained. Numeric replacements implement only
the exercised VB6 helper paths: numeric Variants, by-reference unwrapping,
arithmetic, copies, comparisons, sign, squares, positive-base real powers and
the observed constant powers, numeric Boolean operations, fixed numerical
arrays, numeric floor and the traced bounded recurrence/Struve loops. General
Variant coercion, aliasing, allocation, exceptions and cleanup are not emulated.
Unimplemented imports fail the process; they cannot silently return success.

The internal propagation and impedance arrays are fixture inputs at index zero.
Pi is initialized to the value recovered from `4*atan(1)`. The legacy x87
compatibility-division flag is zero. Thus comparisons validate the selected
numeric paths, not caller-side array construction or UI units.

The binary request is little-endian `<I12d`: operation followed by twelve numeric
slots. Response `<10d` contains eight output slots followed by input slots 2
and 3 after execution, exposing complex-division denominator mutation.

| Operation | Routine | Inputs |
|---|---|---|
| 0 / 1 | Complex cos / sin | real, imaginary |
| 2 / 3 | Real cosh / sinh | x |
| 4 | Cylindrical transfer | S, L, k.real, k.imag, Z.real, Z.imag |
| 5 / 6 | Complex multiply real / imaginary | a.real, a.imag, b.real, b.imag |
| 7 / 8 | Complex divide real / imaginary | a.real, a.imag, b.real, b.imag |
| 9 | Exponential transfer | S1, S2, L, k.real, k.imag, Z.real, Z.imag |
| 10 | Complex square root | real, imaginary |
| 11 | Conical transfer | S1, S2, L, k.real, k.imag, Z.real, Z.imag |
| 12 | Complex magnitude | real, imaginary |
| 13 | Complex logarithm | real, imaginary |
| 14 | Complex real power | real, imaginary, exponent |
| 15 | Complex J0, J1, Y0, Y1 | real, imaginary |
| 16 | Parabolic transfer | S1, S2, L, k.real, k.imag, Z.real, Z.imag |
| 17 / 18 / 19 | Cone / exponential / parabolic load update | preceding geometry and k/Z, load.real, load.imag |
| 20 / 21 / 22 | Cone / exponential / parabolic pair propagation | preceding geometry and k/Z, first.real, first.imag, second.real, second.imag |
| 23 | Propagation-array preparation prefix | frequency, c, rho, global 0x1187054, material field, enabled |
| 24 | Real base-10 logarithm | x |
| 25 | Logarithmic recurrence estimate | order, x; outputs value and adjusted order |
| 26 | Recurrence starting-order search | x, decimal target |
| 27 | Degrees to radians | degrees; native x87 return |
| 28 | Four-component matrix application | vector[4], replacement row[4], row index; other rows are identity |
| 29 | Two-angle orientation matrix | first degrees, second degrees, output row index |
| 30 | Recurrence start for requested order | x, order, decimal target; outputs start and adjusted input order |
| 31 | Stored biquad response | internal frequency, b0/b1/b2, a0/a1/a2, array index (0–2); outputs real/imaginary |
| 32 / 33 | Native inverse sine / cosine branches | x |
| 34 | Real J1 approximation | x |
| 35 / 36 | Cosine / piston directivity | frequency, area A, area B, c, area selector, angle, maximum angle, integration step, radiation mode |
| 37 | Scaled Struve H1 | x |
| 38 | Piston radiation impedance | area, space factor, wavenumber, c, rho |
| 39 / 40 / 47 | Infinite cone / exponential / parabolic load | S1, S2, L, k, c, rho |
| 41 / 42 / 43 / 48 | Lossless cylinder / cone / exponential / parabolic matrix | S1, S2, L, k, c, rho; outputs A, Im(B), Im(C), D |
| 44 / 45 / 46 | Real J0 / Y0 / Y1 | x |
| 49 / 50 / 51 | Lossless cone / exponential / parabolic load update | S1, S2, L, k, c, rho, load.real, load.imag |
| 52 | Quadrant-corrected complex phase | real, imaginary; result in radians |
| 53 | Real gamma approximation | x |
| 54 | Fractional-order J/Y sequence | order, x, selected index; outputs J at 0/1/floor(order)/selected, then the four Y values |
| 55 | Infinite power-law load | S1, S2, L, area exponent, k, c, rho |
| 56 | Finite power-law matrix | S1, S2, L, area exponent, k, c, rho |
| 57 | Finite power-law load update | Matrix inputs then load real/imaginary |
| 58 | Power-law pair propagation | Matrix inputs then two complex values |
| 59 | Linkwitz circuit response | Frequency, C1/C2/C3 in F, R1/R2/R3 in ohms |
| 60 | Six-band equalizer | Frequency, active/zero masks, first kind/value, Linkwitz flag |
| 61 | Default Linkwitz component design | Natural/target frequency, natural/target Q |
| 62 | Six-band coefficient writer | Kind, frequency, Q, gain; first-band coefficients |
| 63 | Coefficient writer then response | Kind, design frequency, Q, gain, evaluation frequency |
| 64 | Complete active crossover response | Frequency, mode, HP/LP cutoff, HP/LP order or Q, enable |
| 65 | Original active coefficient initializer | Order, table column; nine coefficients |
| 66 | Complete passive ladder response | Frequency, load R/X, source R, connection/enable masks, R/C/L scales, voltage |
| 67 | Complete Le Cleac'h passive response | Frequency, load R/X, source R, component mask, R/C/L scales, voltage |
| 68 | Group-delay differencing | Frequency, native scale, two display phases in degrees, two reference phases in radians |

Operation 23 executes only 0xaee890–0xaefa66. `prefix-stop.json` records a six-byte
jump inserted at 0xaefa66 to capture k/Z array element 2 before the first COM
method call. Two arrays allocated but not used within this prefix are no-ops in
the harness. The rest of that large procedure is not executed by this test.

Numeric-path failures use exit 90 (unsupported Variant), 91 (unimplemented
import), 92 (unsupported integer conversion), 93 (zero divisor), 94 (unsupported power),
95 (unsupported fixed-array operation), 96 (unsupported loop bounds)
or 97 (unknown operation). These are harness diagnostics, not VB6 error codes.

`validation.json` records every invocation and hashes the relevant executable,
private image, helper and host binaries, build sources and Python translations.
`test-report.txt` records the unittest result. Comparisons use relative 2e-12
and absolute 2e-14 tolerances on the documented finite grids; this is not a
bit-exact claim about x87 versus Python/libm rounding. The propagation prefix
uses a separately documented 1e-11 relative tolerance: its inline x87
sqrt-minus-one expression amplifies intermediate rounding. `rounding-study.json`
records a 4.83e-12 discrepancy; retaining extended precision in just those roots
reduces the discrepancy to 4.83e-15. Other grids retain their original tolerance.
Whole-application exports,
all topologies, coercion/error semantics and large or singular inputs remain
outside this validation.

The geometry routines at `0x10b0970`, `0x10b0a30` and `0x10b0bb0` need no SEH
patches or numeric Variant helpers. Their original x87 arithmetic executes
directly. Operation 29 returns one row per request because the response packet
holds ten doubles. The four rows and their orthogonality are checked separately.

Directivity fixtures use a zero-based 181-element numeric Variant array and
integer angles through 180 degrees. Outputs are the corrected level, the
native unit flag, then pattern samples at 0, 1, 30, 60, 90 and the maximum angle.
The grid covers both area selectors, radiation modes 0 and 4, and 90/180-degree
integration limits. The native cm/s and cm² units are explicit; area-selector UI bindings and
input coercion are not established.

The gamma fixture has a fixed 27-element coefficient array (indices 1–26 are
initialized by original instructions). Its integer conversion accepts only
exact nonnegative values through 170. This extends the fixture for the traced
gamma loops; it does not emulate general VB6 conversion or allocation.

The fractional-order fixture uses two 64-element numeric Variant arrays,
zero-based one-dimensional indexing, and integer loops with bounds -1..512
and step +/-1. It also admits the native 10^-100 seed. The power-law caller
uses two verified Redim calls with flags 2176, element size 16, type 12 and
lower bound zero; no general array allocator is implemented.

`bessel-sequence-rounding.json` documents a one-ULP x87 double-rounding
difference in x*x immediately below x=12. One explicitly identified test has
relative tolerance 1e-11 (measured maximum 6.583e-12); all other sequence tests
use the ordinary tolerance. Substituting the measured native square in an
in-memory translation reproduces all four initial J/Y outputs exactly.

The equalizer fixture supplies two seven-element local Variant arrays and six
fixed, distinct biquad coefficient sets. Its numeric helpers support Boolean
Variants, Boolean OR and the native by-reference 32-bit loop index. This is not
general VB6 array, object or conversion support. Operation 60 uses the fixed
Linkwitz components from the differential test, with explicit on/off state.

Operation 61 exposes the default Linkwitz design core with two fixed numeric
object fields. Its round helper accepts only exact integer/half-integer natural
frequencies and integer/quarter-integer Q, unchanged by the requested one/two
decimal rounding. Other inputs fail explicitly; VB6 rounding is not emulated.

## Current combined receipt

[Validation receipt](validation.json) includes the discovered test count, failures,
errors, skips, per-oracle call counts, requests, responses and SHA256 hashes.
[The integration handoff](../recovery/calculator.md#current-integration-gate)
records the verified totals and previous checkpoints.
[Verbose test report](test-report.txt)

Successful fixed-size requests record the full input and output bytes plus
decoded numeric values. Nonfinite values are represented as strings in JSON.
The variable-length time-domain requests record the header, byte counts and
SHA256 of the entire request and reply. Their chart samples are reproducible
from the fixture tests. The November 1 checkout resolved the three former
lossy Parabolic discrepancies at their original tolerances.
