> Superseded source-option boundary note: this receipt's OD3 capture1169aff is
> an early source/mouth plane, before final driver count/forced/limit/passive
> arithmetic. The unchanged-count result applies only there. Final driver Q
> does change. The earlier pressure labels for OD3 combined phasors are also
> corrected to mouth FLOW. See specialized-source-options.md and its later
> named receipt; this historical receipt itself remains unchanged.

# Topology options and original source continuation — 2026-11-01

This batch finishes bounded options on existing TH, SH, CH, PH and OD3 paths.
It adds no new enclosure family or multiple-entry solver. The original EXE and
sealed databases are read only. Only the private Linux native image is patched.

## TH rear duct

`hornresp_topologies.tapped_horn_load` adds keyword-only
`rear_duct_area_cm2=0`, `rear_duct_length_cm=0`. Areas and lengths are entered
native cm²/cm and must be finite and nonnegative. In original `0x10e4180`,
pass-6 source lines1727–1804, shape flag1187cda=0 selects:

```
if Vrc*Lrc == 0: R = identity
elif Aduct*Lduct == 0: R = Cyl(1000*Vrc/Lrc,Lrc)
else: R = Cyl(Aduct,Lduct) * Cyl(1000*Vrc/Lrc,Lrc)
```

The rear order is duct then chamber. Front order remains chamber then duct.
Global11870c0 is rear duct area and1187534 entered length. The direct matrix
calls add no radiation correction or extra port length. The whole rear path
is bypassed with zero chamber volume or depth. Existing coupled load and
mouth pressure/downstream-impedance normalization remain unchanged.

Operations136–138 accept
`[VrcLitres,Lrc,Vtc,Atc,frontDuctArea,frontDuctLength,f,rearDuctArea,rearDuctLength]`
for TH3/TH4/TH1. They execute the full original entry to coupling capture
return-PC10e8f76. Eighteen calls cover nominal, zero rear duct area/length,
zero rear chamber volume/depth and simultaneous active front path.

Shape flag1187cda is deliberately not exposed: original lines1612–1720 add
a separately shaped segment into the FRONT matrix, using different prepared
meanings for1187ab8/1187554, and then bypass the ordinary rear matrix. It is
not an alternative rear-cylinder profile. Leakage/lumped TH semantics remain
unqualified; do not apply an independent sealed impedance to the coupled sum.

## SH neck

`stubbed_horn_load(..., stub_neck: NativeHornSegment | None = None)` prepends
the neck to the closed stub path. Original `0x112e990` source lines456–533
requires caption29 `Ap2` AND product11870c0*1187534!=0. Caption32 selects
Con/Exp/Par/Cyl (native `Lp` also selects cylinder). A shaped neck runs from
area11870c0 to the entered stub throat11879bc; cylinder uses its own area.
Noncylindrical API necks must end at the stub throat area. None represents
inactive, zero-area or zero-length bypass, since NativeHornSegment itself
requires strictly positive geometry. Stub loading retains entered orientation.

Operation180 packet is `[junction1..4,neckArea,neckLength,f,neckProfile0..3,enabled]`.
Fixed main Con geometry is100/200/400/500, lengths30/25/50; closed Con stub
is150/300/60. Seven original full dispatcher calls cover four neck profiles
at four junctions, and each of the three bypass causes. It captures driver Z
and neck+stub Z. Returned full neck/stub path and main branch state are covered
by pressure continuity and the retained propagation formulas.

## CH chambers and front neck

`compound_horn_load` adds these keyword arguments:

- front_chamber_volume_cm3, front_chamber_area_cm2, front_chamber_lumped;
- front_neck: NativeHornSegment | None;
- rear_chamber_volume_litres, rear_chamber_depth_cm, rear_chamber_lumped.

Defaults retain the old chamber-free paths. Distributed rear chambers require
positive depth when volume is positive. Both active chambers share native
selector1187576, so incompatible lumped booleans are rejected. Front product
Vtc*Atc=0 bypasses BOTH front chamber and neck even for lumped selection.

Original main driver source lines1541–1734 first applies the optional neck
(backward load), then front chamber. Native caption29 `Ap1` activates the neck.
CH accepts Con/Exp/Par/Cyl neck profiles. CH1/CH2/CH3 force a cylinder, even
when another caption is supplied; the API rejects other profiles for them.
Front outward order is chamber then neck then original front horn. Distributed
chambers use Cyl(area,depth); lumped chambers shunt compliance
Vcm3/(rho*c²). The corresponding outgoing flow factor is Zdriver/Zhorn for
lumped mode or original matrix propagation for distributed mode.

For rear type Vented, original lines2954–3993 load the existing rear horn,
then apply the rear cylinder or lumped compliance in lines4079–4137. The rear
horn already supplies its own radiation; this branch does not add the normal
vented-box port. No unrelated rear port or radiation correction is inferred.
The new return fields `front_path_flow_fraction` and `rear_path_flow_fraction`
scale each original HornLoad/OffsetHornLoad state to unit outward driver Q.
Root must multiply those factors once and avoid a second front chamber transform.

Operations200–203 accept
`[Vtc,Atc,neckArea,neckLength,VrcLitres,Lrc,f,frontLumped,rearLumped,neckProfile,enabled]`.
The narrow fixture requires equal native chamber selectors and supplies fixed
Con main geometry100/200/400/500/600, lengths30/25/50/40, space2. It executes
original front dispatcher and driver acoustic prefix. Distributed paths capture
at10de729; lumped paths that jump directly there capture at first10**5 request
(return-PC10de73d), before SI conversion. Thirty-one calls cover all four modes,
both chamber types, inactive/zero front and neck branches, and three shaped
CH necks. Tests compare native front/rear loads and independently verify
lossless power carried by both returned flow fractions. CH mouth/source
composition with those new factors is a component composition, not an original
uninterrupted CH driver-to-mouth execution in this fixture.

## PH source and driver continuation

PH has inline source preparation; it does not call OD3 helper1134990. New
operations190–193 execute original PH entry, original acoustic coupling, inline
source/driver arithmetic and original mouth propagation. Unlike170–173, they
do not inject driver Q or replace a return PC after acoustic coupling.

Packet is
`[f,MmdGrams,Cms,preparedRe,Bl,Rms,LeMillihenries,voltage,Rs,flags,filterMag,filterPhase]`.
Prepared driver area is100cm²; thermal multiplier1. Flags select empirical
Lossy Le(1), complex compliance(2), advanced coil(4), extra series2/parallel3(8)
and infinite-space termination(16). Advanced parameters are
R0=preparedRe,Ls=.0003,Lp=.001,K=.03,Rp=20, complex-loss compliance=.0002.
Main geometry is the same Con geometry as CH; loop is150→split→300→250,
lengths20/25/35, with native interpolation at20/45. Source rounding fixture
only accepts exact-quarter resistance values unchanged by two decimal places;
it makes no claim about actual OLEAUT decimal rounding.

The prepared filter magnitude/phase is supplied after the original entry has
initialized the filter and after acoustic coupling. Filter design is outside
this fixture, but every subsequent inline source/driver operation is original.
Native source voltage, mechanical load and Q are never substituted.

Each mode has seven cases: nominal100Hz, Lossy Le40Hz, complex compliance250Hz,
advanced coil100Hz, combined losses with .6∠.4 filter, extra counts2/3 and
infinite continuation. Twenty-eight calls compare native physical driver Q
and final mouth Q/P against `main_driver_network` composed with
`paraflex_horn_load`. Native captured flows are cm³/s and pressures cgs;
physical driver Q is native Q*1e-6 m³/s. The existing source APIs fully match
these bounded branches, so no duplicate PH source implementation was added.
Forced motion, maximum-output selection, passive filters and other combined
options are not qualified by this continuation receipt.

## OD3 original source

Operation210 uses the same source packet and fixed Con geometry. It restores
the original prologue558bec at1134990 in memory, replacing the older private
acoustic-only `ret52` patch c23400. SEH bookkeeping is neutralized over
1134990..1135b80 like the other native routines; arithmetic is original.
The exact runtime restoration is recorded in `native/od3-source-restore.json`.
Original1167630 executes its actual1134990 source call, acoustic loads and
mouth propagation through capture1169aff, with no source or driver-Q injection.
A prepared filter transfer is supplied after entry initialization, before the
source helper reads it. Outputs are first P/Q, second P/Q and driver Q, cgs.

With driver area Sd in m² and SI coil impedance Ze including Rg, the helper's
native Thevenin pressure is10*Bl*V*H/(Sd*Ze); its series acoustic impedance is
1e-5*(Zm+Bl²/Ze)/Sd². The resulting Q is cm³/s. This is equivalent to
`main_driver_network` for the five qualified unit-count voltage cases:
nominal, Lossy Le, complex compliance, advanced coil, and combined losses/filter.

Two additional calls prove the boundary: extra series2/parallel3 do NOT change
OD3 source/driver/mouth Q. The helper prepares its source before later array
output/display count calculations. The common main driver changes Q for those
counts; do not use that shortcut for nonunit OD3 counts. OD3 forced modes,
maximum output, passive filtering and chart/display semantics remain separate.

## Current focused receipt

`validation-focused.json` records11 tests,124 original-x86 calls,0 failures,
errors or skips, exact80-byte output hex, and source/artifact hashes.
It includes91 new branch cases and33 retained TH chamber/front-duct regressions.
The pass-6 source files, imported Python numerical modules, original EXE and
private fixture/build/image/binaries are bound to this receipt. Source files
are reconstruction evidence; native execution is the arithmetic comparison.
The old18-test/4605-call full receipt and older TH receipts are historical.

Reproduce the focused gate by calling `validate.py` with the selected test
names recorded verbatim in the receipt. No Cartesian expansion, full historical
suite, Windows execution, UI parsing, chart/export path or physical hardware
validation was performed in this batch. Root owns calculator integration and
the next combined validation.
