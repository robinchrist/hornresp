# Phase and piston caller recovery — 2026-11-01

Completed bounded partial work; no Windows/Wine execution, sealed DB access,
original executable writes, impulse/spectrogram or new horn topology.

## Stable APIs and root integration

`hornresp_phase.frequency_grid(scale=10)` returns545 frequencies spanning native
indices-10..534. Position11 is native1, first logarithmic chart sample. Positions0
and1 are .8/.9*scale/10; positions2..10 are1..9*scale/10; native1..532 are
scale*10**((i-1)/161); final guard samples are20000/20000.1*scale/10.

`phase_outputs(Q, drive_reference=1+0j)` returns(display degrees, reference radians).
Native front phase is phase(i*Q)-phase(source), corrected once by signed2π only
if abs>π. Source is main locals1268/1235: ordinary voltage mode uses unfiltered
input voltage plus zero imaginary part; forced/passive branches must pass their
actual recovered main reference. Filter phase already remains in propagated Q.
Do not divide Q by filtered voltage before calling this function.

For combined output, use front_Q-rear_Q in the original native signed pair
convention and pass zero_phase_reference=filter_phase. The combined branch alone
replaces reference radians with filter phase when the calculated phase is exactly
zero; displayed degrees remain zero. The original front and combined main blocks
execute under native operations72 and73, including original phase helper, wrap,
zero fallback and degrees conversion. Raw native front/rear are physical Q with
positive common unit scaling (main uses cm³/s); phase is invariant under that
scaling. Root must preserve the existing rear-flow polarity binding.

Rear-only main branch is source traced but NOT added as an automatic calculator
binding: native flag1187662 selects phase(i*rear_Q) versus phase(-i*rear_Q).
Avoid assuming one rear polarity for every topology.

`group_delay(f, phase_callback, scale)` retains its existing native differencing
quirks. The callback can now return `phase_outputs` directly when its flow and
source conventions match the native front/combined branch.

`clean_group_delay(samples)` takes native-10..right+2, returning the same span.
It sequentially updates positions2..len-2 (native-8..right+1). Threshold is strict:
abs((d[i]+d[i-1])+d[i+1]-3*d[i-2]) < abs(d[i]-d[i-2])*1.2000000000000002
and abs(d[i]-d[i-2])>50. Earlier replacements affect later iterations. This
column6 cleanup is separate from group-delay differencing.

`unwrap_phase(samples)` takes native-10..right+1 and returns native-8..right+1.
It compares each raw degree sample against the previous raw sample. Jumps>180
increment winding; jumps<-180 decrement it; output is raw-360*winding. Exact180
boundaries do not change winding, and720 changes winding only once. This is the
specific native fixed360 chart series, not generic nearest-branch unwrap.

`hornresp_directivity.directivity_grid(space)` returns native defaults:
.5 =>(41,1);1 =>(60,2);2 or4 =>(90,2).
`piston_output(f,Sd,c,angle=0,radiation_mode=2,rear_port_area_cm2=None)` binds
these defaults to the existing piston kernel. Sd and Ap use cm², c uses cm/s.
It chooses Sd global1187950 unless a vented caller's Ap global1188534 is supplied,
matching flag1187728. These are diaphragm and rear-port areas, NOT horn-mouth
area. Native generic caller9ba6a0 chooses this kernel for L12; horn profiles have
separate kernels. Cosine is a separate combined-output branch gated by11873e0.
The returned dB correction adds to power-reference SPL, not local mouth pressure.
Angular defaults/area meaning are source traced; arithmetic kernels are native
qualified. Do not claim this wrapper executes the entire COM/UI caller.

## Validation and fixture state

`validation.json` records10 passing tests,166 native calls, exact12-double input
packets,80-byte output packets, source/fixture hashes and known limits. Seven new
tests cover grid endpoints/scales, sequential cleanup and strict boundaries,
fixed360 unwrap boundaries, front/combined upstream phase, caller angular defaults
and both area branches. Three existing tests recheck group-delay/cosine/piston.
No tolerance changes or removed historical cases.

New native operations69 cleanup(full original10f2cb0),70 fixed360 unwrap(original
10fa925..10faaba),71 frequency grid(original7aff60..7b0534),72 front main phase
(original10e242f..10e25f1),73 combined main phase(original10e1baa..10e1dc8 joined
to shared conversion tail). Original blocks run with prepared zeroed frame slots
and bounded SAFEARRAY descriptors; exit hooks prevent unrelated processing.
The scoped frequency-grid power runtime stub uses x87 exponent arithmetic; it is
not a supplied original VB6 runtime implementation. Native grid loop/order and
stores execute. Existing numerical Variant stubs retain the same limitation.
The root builder adds three SEH replacements for cleanup (total197). Exit-hook
bytes are in analysis/native-oracle/phase-pipeline-exits.json. Fixture is frozen
and root has been told it may run combined validation.

## Exact remaining boundary

0x10fa3b0 FIRST computes a different phase series by extrapolating the two earlier
unwrapped radian samples against actual frequency spacing, then adding an integer
multiple of π (flag1188428 true) or2π (false). That integer comes from rtcRound at
10fa85f. Actual rtcRound delegates to unavailable OLEAUT32 VarRound; the existing
thermal investigation already established this boundary. We do not substitute
Python round or label this extrapolated series native validated. Subsequent
excess-phase/time-offset processing depends on that series and remains excluded.
This does not affect the independently executed fixed360 loop at10fa925.

Primary saved sources: pass6/0079a390.c lines7760..7895 and8920..8991;
010f2cb0.c;010fa3b0.c;010d8070.c lines5099..5211 and5498..5532;
0111b8f0.c;009ba6a0.c. No IDA database was opened.
