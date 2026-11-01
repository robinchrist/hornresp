# Completed native chart-phase processing — 2026-11-01

New `hornresp_phase_processing.py` keeps these additions separate from the
previous frozen phase/grid/group-delay gate. Existing APIs are unchanged.
The formerly external rtcRound boundary is now executed using the actual supplied
VB runtime and all six user-supplied OLEAUT32 builds. The separate rounding gate
is5 tests/444 native calls; this phase gate is3 tests/144 native processor calls.

## APIs and binding

`extrapolated_phase(frequencies,phase_degrees,alternate=False)` returns the native
1188838 radians spanning-10 through right+1. First two raw phases seed the series.
Each later sample predicts phase by extending the slope of the two earlier
unwrapped samples against ACTUAL frequency spacing, then adjusts the raw radian
phase by `rtcRound((prediction-raw)/period,0)*period`. period=2*pi normally, pi
when native1188428 is set. Exact scaled ties use the supplied-runtime nearest
53-bit behavior. This is separate from the fixed360-degree118883c phase series;
that original independent loop is also executed and compared in every prefix case.

`excess_phase(frequencies,phase_degrees,spl_db,alternate=False)` runs the recovered
remainder of10fa3b0. It returns `ExcessPhase` with:

- delay_ms: native11873d0, clamped to0..100.
- phase_radians: corrected phase11887bc, starting at native-8.
- band_start/band_stop: inclusive positions in the supplied input arrays.
- squared_sum/centered_absolute_squared_sum: original1188818/1188828 arithmetic
  sums. No UI names or intended statistical normalization are inferred.

For the ordinary branch, find maximum SPL (native initial maximum=-999), lower
first sample above peak-20*log10(4), upper last sample above the same threshold.
The alternate branch tracks the running peak until the FIRST downward drop more
than20*log10(4), using that sample as upper. Strict comparison/order is preserved.
If lower and upper coincide, native increments upper by one. The delay is the
negative extrapolated-phase slope between these endpoints, scaled1000/(2*pi),
clamped0..100. Corrected phase is unwrapped+(delay_ms*2*pi/1000)*frequency.
Both energy sums use this corrected phase over the inclusive selected band.

Inputs must match, be finite and include the native-10/-9 guards; frequencies
must increase and stay positive. Missing/degenerate endpoints that would require
native out-of-array/stale-index fallback raise ValueError. This is an explicit
safe API restriction, not a claim the original routine validates those inputs.
In particular a last-sample-only selected peak cannot increment upper safely.

For root's545-point native grid-10..534, pass `grid[:-1]`, `phase[:-1]`,
`spl[:-1]`: original phase processing ends at right+1=533; frequency534 is the
extra right+2 guard used by group-delay cleanup. Result phase_radians starts at
input position2, native-8. Ordinary normal mode uses alternate=False. Do not
infer the UI meaning of flag1188428 or offer new modes from this parameter.

## Native execution and evidence

`analysis/recovery/runtime-phase/native_oracle.c` reuses existing bounded numeric
VB stubs from root tools/native_oracle.c, with actual supplied rtcRound installed
at import4011c8. Original10fa3b0 calls it normally; it reaches the actual supplied
OLEAUT32 VarRound and contained VarR8Round. Original numeric setup calls the
contained VB PC53 initializer73422869 after FNINIT. This environment is explicit;
no Windows startup claim or unknown installed-DLL claim is made.

Only Windows SEH bookkeeping is replaced: three instructions in10fa3b0 and three
in its original log10 callee10b25e0. No arithmetic, winding, amplitude selection,
phase correction or energy instruction is patched. Bounded Redim/Variant stubs
provide six prepared rows (native-10..-5), including two guard rows, exactly sized
three output series and the column17 saved-chart writes.

Native operations0/1 run original extrapolated+fixed loops and stop after their
last chart store, before amplitude processing. Packet: six supplied increasing
frequencies, six raw phases in degrees. Operation0 ordinary,1 flag1188428 set.
Returns six extrapolated radians then four fixed-unwrapped degrees.
Operations2/3 run the ENTIRE original10fa3b0 and return normally. Packet: six
phases then six SPL values, at prepared frequencies(.8,.9,1,2,3,4). Return delay,
phase-correction coefficient, both native sums, native lower/upper indices, four
corrected phase values. The upper index is measured from the native energy loop's
number of stores, not supplied as a replacement.

Gate covers all six DLLs: eight extrapolation cases per flag, including exact
90/180 ties, nextafter neighbors, both signs and multi-turn differences; eight
full processor cases cover ordinary/alternate peak selection, strict threshold,
flat band, one-point window increment and0/100ms clamps. Native5.1 and5.2/2.40
payloads all agree on these bounded inputs. No broad full-chart Cartesian run.

Reproduce after building the rounding fixture:
`python analysis/recovery/runtime-phase/build.py`
`python analysis/recovery/runtime-phase/validate.py`

Exact original/runtime/source hashes and100-byte input/80-byte output packets are
in validation.json. The original executable/DLL files and sealed IDA DB remain
untouched. Shared root and driver fixtures were not edited for this work.

Additional source-bound PC startup evidence is in
runtime-rounding/fp-control-startup.asm/json: successful DLL process attach reaches
its PC53 initializer through73421c51→734227be→pointer7352d7b4=734227ee→73422869,
before normal application entry. It preserves rounding direction; contained
reset's FNINIT separately establishes nearest. This is static launch binding plus
contained setter execution, not an executed Windows launch.
