# Topology assembly recovered from Hornresp 60.60

This is reconstruction of the supplied executable, SHA-256
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
All addresses are image virtual addresses. Fresh pseudocode is under
`analysis/vb6-current/pass-6/fresh-check-20261101T045317Z/worker-*`.
The Python implementation is `hornresp_topologies.py`. The independent native
fixture, build script, tests and receipts are in this folder. The sealed IDA
database was not opened or changed.

## Native fields, dimensions, and conventions

| Native location | Meaning recovered in callers |
|---|---|
| `0x1187320` | Frequency, Hz |
| `0x1187760` | Pi, initialized as `4*atan(1)` |
| `0x1187adc` | Angular frequency, `2*pi*f` |
| `0x11874a8` | Wavenumber, `2*pi*f/c`, cm^-1 |
| `0x1187024` | Sound speed, cm/s |
| `0x1187044` | Density, g/cm^3 |
| `0x11879bc`, `0x11879cc`, `0x11874f0` | Current segment input/output areas, cm², and length, cm |
| `0x118783c`, `0x1187bc0` | Real and imaginary acoustic load, g/(cm^4 s) |
| `0x118787c`, `0x1187bd0` | A normalized branch load; its branch can differ from the final total load in offset modes |
| `0x1187330` | Bes area exponent; special values 0, 1, 2 and 99999 dispatch to cylinder, parabola, cone and exponential |
| `0x1187094` | Numeric radiation-space factor, not a steradian value |
| `0x1188360`, `0x1188364`, `0x11872d0` | Sampled profile areas, lengths and segment count for reverse loading |
| `0x1188358`, `0x118835c` | Sampled geometry used by forward propagation |

The first instructions of `0x10c0d20` load Pi, double it, multiply frequency,
then divide by sound speed. This is direct instruction evidence for frequency
to wavenumber conversion. `0xa28a10` reads the first three characters of input
field 0: zero selects factor 4, otherwise the parsed numeric value is used;
it then divides that factor by `0x1187714 * 0x1187970`. Those count bindings
are not generalized by this module. The public `space_factor` is already the
native helper argument.

In the input-control array, each horn segment uses fields
`4+4*i`, `5+4*i`, `6+4*i` for its two areas and length. Its profile caption is
at `6+4*i`. The first four segment captions compare with the native strings
`Con`, `Exp`, and `Par`. Single analytic profiles additionally use Bes/Hyp and
the sampled-profile fallbacks described below.

Let the native complex matrix be

```
        [ A  B ]
    M = [ C  D ]
```

The native lossless routines store the imaginary parts of B and C as real
coefficient outputs. Our matrix API represents those outputs as complex
numbers, so a native real coefficient `b` becomes `1j*b`.

Reverse loading is `Zin=(A*Zout-B)/(D-C*Zout)`. Forward propagation uses the
row vector `[Qout,Pout]=[Qin,Pin]*M`, hence
`Qout=A*Qin+C*Pin`, `Pout=B*Qin+D*Pin`. Q is volume velocity, not cone velocity.
This is traced in `0x10bfcd0`, `0x10c0550`, `0x10f55e0`, `0x10d70c0`,
`0x10d74c0`, and `0x10f7290` and compared with native execution.

`horn_load` sets Qin=1 at the throat and Pin=Zthroat. Its volume-velocity
array therefore contains Qboundary/Qthroat; its pressure array contains
Pboundary/Qthroat. Multiplying by physical throat flow in cm³/s yields pressure
in dyn/cm²; one dyn/cm² is 0.1 Pa. A driver volume velocity in m³/s must first
be multiplied by 1e6. Input impedance in this module converts to SI by 1e5.

## Serial and sampled profiles

For finite loading, the mouth load is `0x10d78c0` piston radiation, then the
segments run from mouth to throat. For an infinite horn, the last segment uses
the corresponding infinite-load procedure; earlier segments still transform
that load. Full `0x10c0d20` native calls verify this ordering, including three-
and four-segment finite paths and three-segment infinite paths.

The sampled fallback `0x10bffc0` always uses radiation factor 2, then runs
conical transforms in descending index order. It multiplies the result by
`area[0]/reference_S1`, and applies `rtcRound(component,12)` separately to each
component. `sampled_horn_load` reproduces that calculation for supplied native
area/length arrays. It does not choose the sampling grid. Python `round` and
the fixture's round-to-even arithmetic do not qualify VB6 decimal tie behavior;
the grid checks establish agreement away from those unresolved rounding ties.
The corresponding forward conical loop `0x10d73a0` iterates in ascending order.

For the other single-profile branches, `0x10c0d20` selects `0x10bffc0` for
several high-flare/geometry cases. It also gates the direct Bes matrix on an
angle field <45 and |exponent|<50. The public analytic helper does not model
these UI gates. Native acoustic sampling is a separate recovery requirement;
the geometry export's 40 display samples must not be substituted for that grid.

## Hyperbolic-exponential matrix and infinite load

`0x10fb840` implements the Hyp matrix with T parameter. Set

```
r = S2/S1
m = log((sqrt(r)+sqrt(r-1+T*T))/(1+T))/L
s = sinh(m*L), h = cosh(m*L)
g = h+T*s, e = s+T*h
q = sqrt(abs(k*k-m*m))
```

Above cutoff use `u=sin(qL)`, `v=cos(qL)`, and `q2=+q*q`;
below cutoff use `u=sinh(qL)`, `v=cosh(qL)`, `q2=-q*q`. Then

```
A  = g*v-m*e*u/q
B0 = k*g*u/q
C0 = ((T*(m*m+q2)*s+(T*T*m*m+q2)*h)*u/q
      -m*(T*T-1)*s*v)/k
D0 = g*(v+T*m*u/q)
B  = -i*rho*c/S2*B0
C  = -i*S1/(rho*c)*C0
D  = S1/S2*D0
```

Equal areas dispatch to cylinder. Exact `k==abs(m)` has its own finite branch
in the implementation and native tests. The T=1 matrix matches the recovered
exponential matrix. The native matrix, load wrapper `0x10fb270`, and forward
wrapper `0x10fb560` are all executed separately in the private oracle.

The infinite Hyp procedure `0x10c70c0` takes `r=fc/f`, denominator
`d=1-(1-T*T)*r*r`; if d is exactly zero it recomputes r with f+0.1 Hz.
For r>1 it uses `(0, T*r-sqrt(r*r-1))/d`; otherwise
`(sqrt(1-r*r), T*r)/d`. The result scales by rho*c/S1. Its UI read is replaced
only by a narrow immutable fixture supplying T; all arithmetic is original.

## OD / OD1 / OD2

The input load dispatcher `0x10c0d20` places the driver at S2/S3/S4. The
mouth-facing path is evaluated normally. The upstream path reverses both the
segment order and each segment's end areas, then terminates the original S1
end with the exact native sentinel `1e99+i*1e99`. The two loads combine as
`Zdriver=Zm*Zclosed/(Zm+Zclosed)`.

Both branch input pressures equal Zdriver for unit total driver Q. The branch
flow fractions are `Zclosed/(Zm+Zclosed)` toward the mouth and
`Zm/(Zm+Zclosed)` toward the closed end. These fractions sum to one. The
native normalized-load globals retain a downstream branch value in this path;
they must not be mislabeled as normalized total driver impedance.

The fixture executes the entire original `0x10c0d20`, including its original
profile/branch selection, with immutable already-parsed input fields. This
verifies OD/OD1/OD2 load assembly for Con/Exp/Par and cylindrical pieces.
OD3 is a Ripole mode and is not an alias of these closed-end offset paths.

## TH / TH1

The caller is `0x10e4180`, not `0x10d8070`. Three-segment TH has entries at
S2 and S3; four-segment TH has entries at S2 and S4. Four-segment TH1 retains
entries at S2 and S3. The first segment is reversed and closed as above.
The inter-entry matrix is L23 for three-segment TH and TH1, or L23*L34 for
four-segment TH. The mouth-facing path is L34, L45, or L34+L45 respectively.

`hornresp_chambers.coupled_tap_loads` transcribes the original elimination
block `0x10e8404..0x10e8f76`. `tapped_horn_load` binds these geometry branches
with identity front/rear chamber matrices. For unit driver flow, its first
face load z1 is the first entry pressure, and second face load z2 is minus the
second entry pressure. The driver sees z1+z2. Either face's real part can be
negative because the two faces are coupled; neither is an independent radiator.

The upstream branch flow is z1/Zupstream. Inter-entry input flow is
1-z1/Zupstream. Mouth-path input flow is -z2/Zdownstream; it equals the
inter-entry output flow minus one. This provides the physical mouth flow for
SPL calculation, separately from the driver's summed acoustic impedance.

The private oracle also starts at the original `0x10e4180` entry and captures
the original z1/z2/P/Q after the last coupling store. Thus the native tests
include geometry read/binding, reverse closed loading, mouth loading, matrix
composition and coupling, not only the isolated coupling formula. Filter,
chamber and duct options are disabled in this fixture; chart generation and
later driver-output code are outside its capture boundary.

## SH1 / SH2 / SH3 / SH4

`0x112e990`, called from `0x10c0d20`, first loads the stub from fields 16/17/18
against the native closed sentinel. It preserves the stub's entered end-area
order. The main mouth load is evaluated and propagated backward, inserting
the stub in parallel at S1, S2, S3 or S4 for SH1, SH2, SH3 or SH4 respectively.
Global `0x11886dc` records the one-to-three main-segment count. The optional
stub-neck path (`0x11870c0`, `0x1187534`) is not in the current Python API.

Forward propagation removes `Pjunction/Zstub` from the main volume velocity
at that junction. Pressure is continuous. Returned main state arrays are
after this flow subtraction, so their last entry is the radiating mouth flow.

## Validation limits

`validation.json` records exact native inputs, outputs, return statuses and
source/binary hashes. No Windows startup, physical hardware, full VB6 runtime,
chart export, or general COM behavior is asserted. Getter fixtures supply
numeric values directly; they do not test parsing or UI units. Native lossless
parabolic matrices inherit Bessel approximation determinant error, so ideal
power-conservation checks must account for that approximation rather than
loosening direct native-comparison tolerances.

PH1–PH4, compound chamber options, multiple entry, and the full
sampled geometry/loss/distributed option matrix remain separately tracked in
`coverage.csv`. They are not counted as supported merely because their
constituent segment formulas exist.


## OD3 / Ripole acoustic loading

`0x1167630` always uses conical load routines for four entered segments.
First branch reverses segment1 toward radiating S1. Second branch loads
segment2 forward against the closed sentinel. Their parallel load is Za.
Third branch reverses segment3 against the closed sentinel; fourth branch
loads segment4 forward to radiating S8. Their parallel load is Zb. The driver
sees Za+Zb; physical first-face pressure is -Za*Qdriver and second-face pressure
is +Zb*Qdriver. Mouth-branch input flows are -Za*Qdriver/ZradA and
+Zb*Qdriver/ZradB. Segments may have separately entered end areas.

The fixture executes the original entry through the last Zb store at
`0x1168ecb`. It bypasses unrelated driver-source preparation `0x1134990`
with an explicitly recorded private `ret 52` patch, before any source result
is consumed. Forty-five cases verify both face loads and radiating branch
loads. Native output propagation uses cylinders even though loading uses cones.
For first-mouth area S1, length L12 and second-mouth area S8, length L45:

```
Qa_in = -Za / ZradA; Pa_in = -Za
Qb_in = +Zb / ZradB; Pb_in = +Zb
[Qa_out, Pa_out] = [Qa_in, Pa_in] * Cyl(S1, L12)
[Qb_out, Pb_out] = [Qb_in, Pb_in] * Cyl(S8, L45)
```

These signed fields are explicit on `RipoleHornLoad`; the conical branch
objects remain available for loading and are not the native mouth outputs.
Operation141 continues the original routine through `0x1169aff`, after all
eight mouth P/Q component stores. At `0x1168ecb` its numeric-copy helper injects
the source voltage as Za+Zb and source series impedance as0, making the original
driver-flow calculation exactly1. It then captures first P/Q, second P/Q and
driver Q. Forty-five cases qualify this arithmetic binding. Driver source
preparation and later output normalization/charts remain outside this prefix.

## CH / CH1 / CH2 / CH3 without chambers or ducts

`compound_horn_load` binds four entered segments. CH uses three front serial
segments and one rear segment. CH1 uses the same allocation with front entry
at S2. CH2 uses two front segments with entry S2 and two rear serial segments.
CH3 uses two front segments with entry S2, and a rear offset pair: segment3
reversed toward its closed end in parallel with radiating segment4. Driver
load is the independent front and rear impedances summed. Front/rear returned
paths use their own outward flow convention; rear physical flow is opposite
front driver flow.

Operations150–153 execute the original full front dispatcher `0x10c0d20`
and then driver prefix `0x10d8070` through return-PC `0x10de729`, capturing
front and rear acoustic loads before SI conversion. Rear type is native
`None` (string0x457efc); front chamber/duct inputs and loss options are zero.
The latest completed grid covers Con/Exp/Par, four modes, three geometries,
five frequencies and three space factors:540 original executions. These are
not complete chamber/duct or reduced-main-segment-count qualifications.

## Distinct sampled reverse and forward grids

`sampled_horn_response` consumes reverse arrays8360/8364 and distinct forward
arrays8358/835c. Length inputs omit native index0; areas retain all count+1
entries. The reverse load retains fixed space factor2, reversearea0/referenceS1
scaling and separate twelve-place component rounding. The initial state is
Q=1 and P=the rounded load; every forward step uses geometric areas and axial
lengths. These states must not be forced to satisfy the reverse mouth load,
because the two grids represent different geometric planes/corrections.

`0x10d8070` converts the physical driver flow to cm³/s and front load to cgs,
then calls `0x10b3460`. Its entry copies the driver flow to rawslots6/7 and
sets rawslots8/9 to Q*Z using complex multiplication. Single-profile sampled
branches call `0x10d73a0` at pseudocode lines6649 and6750. That loop reads
8358/835c, count11872d0 and applies conical forward steps in ascending order.

Operation106 executes the original reverse loop then original forward loop,
with independent supplied arrays and rounded initial P. Its packet is
`[reverseAreas3, reverseLengths2, forwardAreas3, forwardLengths2, k, S1]`.
Thirty-six cases cover expansion, contraction, equal areas, six wavenumbers
and two reference areas. This qualifies array binding and arithmetic; profile
sampling generation is validated separately by the profile module. Decimal
ties still use the explicitly limited numeric rounding stub.

## OD3 native front/rear combined output

`0x1167630` binds global11877A4 to SECOND face Zb.real times squared physical
driver flow after SI conversion, and global11877B4 to FIRST face Za.real times
squared flow. Selector1187CF4=1 chooses the second/front output,2 the first/rear,
and3 combined. The already signed cylinder output pressure phasors are
Pfirst and Psecond; the combined correlation uses their phases, not mouth Q:

```
scale = rhoSI*cSI/(pi*space)
pfirst = sqrt(scale*firstPowerW)
psecond = sqrt(scale*secondPowerW)
delta = phase(i*Psecond)-phase(i*Pfirst)
correlation = cos(delta)
if spacing != 0: correlation *= sin(k*spacing)/(k*spacing)
pCombinedPa = sqrt(abs(pfirst²+psecond²+2*pfirst*psecond*correlation))
```

Unlike the normal main solver's combined block, OD3 does not short-circuit
exact opposite pressure phasors to a cancellation sentinel. Unequal powers
must still produce nonzero combined output. `ripole_radiation_pressure` keeps
this distinction. Operation142 uses a private synthetic frame to execute
original0x116cbdf through the first combined-pressure store, before logarithms,
phase versus drive, charts or later display code. Its packet is
`[f, firstPowerW, secondPowerW, PfirstRe, PfirstIm, PsecondRe, PsecondIm,
space, spacingCm, cCmPerS, rhoGcgs]`.450 cases verify phases on axes and at zero,
spacing, powers and opposite phasors. Source physics and power preparation
are supplied inputs, not qualified by this block alone.

## PH1–PH4 coupled loop network

`paraflex_horn_load` recovers acoustic arithmetic from dedicated original
entries1140b20,1149590,1151c20,115ac70. Main segments M1–M4 use native fields
4–18. Three auxiliary loop pieces L1–L3 correspond to fields28–33: L1 runs
from S28 to driver area Sd at length31, L2 from Sd to S29 at length32, and L3
from S29 to S30 at length33. Their lengths/areas use cm/cm². The first two
pieces share one profile;0x1148ff0 interpolates Sd at t=L31/(L31+L32):

```
Con: Sd = (sqrt(S28)+(sqrt(S29)-sqrt(S28))*t)²
Exp: Sd = S28*(S29/S28)**t
Par: Sd = S28+(S29-S28)*t
```

The Python topology API receives all three explicit loop pieces; UI geometry
splitting is therefore supplied by the caller. Native Cy substitutions are now qualified: L1 is a cylinder at S28, L2
at S29 and L3 at S30, even when those entered areas differ. A bar below means reverse segment
end areas/direction. Define closed loads using the native1e99+i*1e99 sentinel:

```
Zmain = load(bar(M1), closed)
Zloop = load(bar(L1), closed)
Zmouth = finite/infinite load(M4)
Tmain = matrix(M2)*matrix(M3)
```

Matrix orientation remains row [Q,P]. For PH1/PH2 select two matrices and loads:

| Mode | T1 | T2 | Zleft | Zright | Zref |
| --- | --- | --- | --- | --- | --- |
| PH1 | Tmain | matrix(bar(L3))*matrix(bar(L2)) | Zmain | Zmouth | Zloop |
| PH2 | matrix(L2)*matrix(L3) | Tmain | Zloop | Zmain | Zmouth |

For T1=((a,b),(c,d)), T2=((e,f),(g,h)):

```
u=d-b/Zleft; v=c-a/Zleft; w=h-f/Zright; x=g-e/Zright
p=u*w+f*v; q=b*w+f*a
r=u*x+e*v; s=b*x+e*a
```

PH3/PH4 use three matrices: T1=matrix(L3) always, with:

| Mode | T2 | T3 | Zleft | Zright | Zref |
| --- | --- | --- | --- | --- | --- |
| PH3 | Tmain | matrix(bar(L2)) | Zmain | Zmouth | Zloop |
| PH4 | matrix(L2) | Tmain | Zloop | Zmain | Zmouth |

For T1=((a,b),(c,d)), T2=((e,f),(g,h)), T3=((j,l),(m,n)):

```
u=c-d/Zleft; v=a-b/Zleft; w=g-h/Zright; x=e-f/Zright
y=h*n+l*w; z=n*f+l*x
p=d*y+u*z; q=b*y+v*z
y=h*m+j*w; z=f*m+j*x
r=d*y+u*z; s=b*y+v*z
```

Every PH mode then solves the same pair of driver face loads:

```
Zfirst = (s-q/Zref-1)/(p/Zref-r)
Zsecond = -q-Zfirst*p
Zdriver = Zfirst+Zsecond
```

These coupled loads are not independently radiated powers. Native mouth-entry
pressure per driver Q is b+Zfirst*u for PH1, -Zsecond for PH2/PH4, and
(h*b+f*v)+Zfirst*(d*h+f*u) for PH3. Divide by Zmouth for mouth-entry Q, then
propagate through M4 in finite space. Infinite PH skips M4 propagation and
reports its input reference plane. Use the explicit mouth fields on
ParaflexHornLoad; its mouth_path object's last plane remains the generic
analytic continuation reference convention.

Operations160–163 run the full original acoustic prefixes, preserving original
geometry interpolation and segment dispatch. Their12-double request is the
same as CH: `[profileId, mainAreas5, mainLengths4, f, space]`; profile0/1/2 is
Con/Exp/Par and supplied loop inputs are fixed to S28=150,S29=300,S30=250,
lengths20/25/35. Prefix capture PCs11448ab,114d333,115633c,115fa76 contain
Zfirst and Zsecond before SI conversion.720 original calls cover four modes,
three profiles, three main geometries, five frequencies, finite spaces1/2/4
and infinite space0. In20 contracting infinite Par cases the original produces
NaNs from negative-argument Bessel Y; Python raises ValueError. This failure
domain is explicit, not a supported finite result.

Operations170–173 follow those same original acoustic prefixes, then inject
physical driver Q=1e-6 m³/s and resume original mouth-binding blocks at
1146e39,114f8c1,115885e,1161f98. The original code multiplies by1e6, giving
unit cgs Q. The numeric-copy hook changes its return PC to bypass source/driver
arithmetic only; no topology or forward-propagation equation is substituted.
It captures final Q/P when the next original power helper requests10**-7.
700 successful-domain continuations qualify the explicit mouth fields. These
prefixes do not qualify PH driver/filter/source physics or subsequent SPL,
phase, chart, loss-option and full-app behavior.

The final completed PH extension qualifies independently mixed main/auxiliary
profiles. Native selector values0/1/2 preserve identical Con/Exp/Par; values
`mainId+3*(1+firstLoopId+4*lastLoopId)` independently select both auxiliary
captions (loopId0=Con,1=Exp,2=Par,3=Cyl).768 additional load-prefix and768
mouth-continuation cases passed with three main profiles,16 auxiliary caption
pairs, four PH modes, two frequencies and two finite space factors. These
complete the18-test/4605-call receipt; no further work followed the stop request.

## Bounded TH/TH1 distributed front-chamber branch

The0x10e4180 entry builds the optional front path before loading/coupling:
if global1187118 (Atc) times1187acc (Vtc) is zero, use identity. Otherwise,
with front duct product1187544*11870f0=0,0x10ca1e0 receives area1187118 and
length1187564=Vtc/Atc. This is a distributed cylinder, not the main solver's
optional lumped compliance. The rear chamber product1187554*1187ab8=0
selects the identity rear path. These exact conditions are supplied by
operations123/124/125 for TH with3/4 segments and TH1 with4, respectively.

`tapped_horn_load` exposes keyword arguments `front_chamber_volume_cm3` and
`front_chamber_area_cm2`. Both default0 and must be finite/nonnegative. Define
F=Cyl(Atc,Vtc/Atc), or identity on either zero input, and use F as front_path
in the already recovered `coupled_tap_loads` elimination. For unit driver Q:

```
[Qfront,Pfront] = [1,Zfirst] * F
Qclosed = Pfront/Zupstream
[Qmiddle,Pmiddle] = [Qfront-Qclosed,Pfront]
```

Propagate that state through the main inter-entry matrices. The second/rear
path remains identity, so Pmiddle_end=-Zsecond and
Qmouth_entry=-Zsecond/Zdownstream=Qmiddle_end-1. Returned driver load is
Zfirst+Zsecond and all mouth ratios already include the coupled front chamber.
Do not apply a separate front_chamber_load to that combined driver load.
`first_face_load` now means the pressure before F; inter-entry states begin
after F, preserving its previous meaning when F is identity.

Native packet123 is `[Vtc, areas4, lengths3, f, Atc, 0, profileId]`;
124/125 are `[Vtc, areas5, lengths4, f, Atc]`, profileCon. Space factor2 is
fixed. All execute original0x10e4180 through capturePC0x10e8f76, comparing
Zfirst/Zsecond and the final inter-entry P/Q pair. Nine calls cover one
nominal Vtc800/Atc160 plus Vtc0 and Atc0 boundaries for each layout. The
focused receipt records4 tests and9 original calls with no errors/skips.
This qualifies the full entry-to-coupling binding; later native driver/SPL/UI
paths were not executed. Rear chambers, either duct, alternative chamber
shapes and lumped-front convenience remain outside this branch.

## Bounded TH/TH1 front duct and composition order

The0x10e4180 front path now includes its optional cylindrical duct. Global
11870f0 is duct area in cm² and1187544 entered duct length in cm. Original
setup0x79a390 copies input field29 into11870f0 and field32 into1187544
(export lines5157/5178). There is no extra radiation/end-correction term in
this TH path:0x10ca1e0 receives those two globals directly. In particular,
the rear-port helper's11872dc correction must not be added here.

Native branch order is significant:

```
if Vtc*Atc == 0:
    F = identity                       # also bypasses any entered duct
else:
    F = Cyl(Atc, Vtc/Atc)
    if Aduct*Lduct != 0:
        F = F * Cyl(Aduct, Lduct)       # chamber first, then duct
```

Both scalar products are native bypass conditions. `tapped_horn_load` exposes
`front_duct_area_cm2` and `front_duct_length_cm`, keyword-only and default0;
finite/nonnegative geometry is required. Coupling and downstream state
propagation use the same combined F, so returned driver load, branch flows
and mouth ratios already include this path. Rear chamber/duct remains
identity. An independent duct without an active Vtc/Atc chamber has no effect
in this recovered native branch.

New operations126/127/128 select TH3/TH4/TH1 and accept
`[Vtc, Atc, Aduct, enteredLduct, f]`. Main Con areas are
100/200/400/500/600 and lengths30/25/50/40 (truncate for TH3); space factor2.
The entire original0x10e4180 entry runs through coupling capture0x10e8f76,
comparing both face impedances and the final inter-entry P/Q pair. Twelve
calls cover nominal noncommuting cylinder areas (Vtc800,Atc160,Aduct75,L12),
zero duct area, zero duct length and zero Vtc for all three layouts. Combined
with the retained chamber checks and invariants, the focused gate passes
5 tests /21 original calls. No historical Cartesian grids or full suite were
rerun. This is entry-to-coupling qualification, not later driver/UI parity.

## Bounded TH/TH1 distributed rear chamber

With native shape flag1187cda=0,0x10e4180 selects the identity rear path if
prepared volume1187ab8 times depth1187554 is zero. Otherwise, with rear duct
product11870c0*1187534=0, it builds0x10ca1e0(area1187100,depth1187554).
Prepared1187ab8 is cm³: setup0x79a390 line4690 multiplies the litre UI branch
by1000, while line4714 reads the already-cm³ alternative. At6695 setup sets
1187100=1187ab8/1187554.

`tapped_horn_load` accepts public `rear_chamber_volume_litres=0` and
`rear_chamber_depth_cm=0`, both finite/nonnegative. The recovered rear matrix
is R=Cyl(1000*Vrc/Lrc,Lrc) or identity on either zero input. Pass its native
(A,B,C,D) components into `coupled_tap_loads` as rear_path; do not add an
independent sealed chamber impedance to the summed driver load.

The rear path's positive direction is from the SECOND HORN ENTRY toward the
rear driver face. For unit driver volume velocity, the native normalization
is:

```
Qmouth_entry = Pinter_end/Zdownstream
Qinto_rear = Qinter_end-Qmouth_entry
[Qinto_rear,Pinter_end] * R = [1,-Zsecond_face]
```

Consequently neither -Zsecond_face/Zdownstream nor Qinter_end-1 is a valid
mouth-flow shortcut with an active rear chamber. The API retains both face
loads and inter-entry states but computes its mouth_path_flow_fraction from
Pinter_end/Zdownstream, which also preserves the identity-rear result.
Generic horn mouth propagation multiplies that ratio afterward. The driver
mechanical load remains Zfirst_face+Zsecond_face.

Operations133/134/135 execute original TH3/TH4/TH1 from entry through coupling
capture0x10e8f76. Packet:
`[rearVolumeLitres, rearDepthCm, frontVtc, frontAtc, frontDuctArea,
frontDuctEnteredLength, f]`; fixed Con main geometry/space2 matches126–128.
The fixture supplies prepared cm³ volume, area1000*Vrc/Lrc, zero rear duct
and shape flag0. Twelve native calls cover3litre/20cm rear nominal, zero
volume, zero depth, and simultaneous Vtc800/Atc160/front duct75/12. Tests
compare both driver face loads and final inter-entry P/Q, then check the
rear orientation identity above. Including retained front regressions,
`validation-focused.json` records6 tests /33 calls with no failure/skip.
Previous21-call front-duct receipt is `validation-th-front-duct.json`.
No full historical suite rerun, later driver/UI execution, rear duct/port,
leakage/lumped alternative, or special-shape branch is claimed here.


## Existing topology option/source completion — 2026-11-01

See [options-source-boundary.md](options-source-boundary.md) for the complete
source-address/input/output/bypass record and focused reproduction cases.

TH rear matrix is R=Duct*Chamber, with either zero rear chamber volume/depth
bypassing BOTH. Front remains F=Chamber*Duct. SH prepends a shaped neck to the
closed stub before inserting its combined impedance at the selected junction.

CH source-to-horn order is front chamber, front neck, original front horn;
rear chamber precedes original rear horn in its own outward convention.
For a distributed matrix M, Zdriver=transform(M,Zhorn), and outward horn flow
factor is the Q component of `[1,Zdriver]*M`. For lumped compliance C,
Zdriver=1/(1/Zhorn+i*omega*C) and the flow factor is Zdriver/Zhorn.
Root multiplies the existing path mouth states by these factors once.

PH original inline source/driver and OD3 actual1134990 helper now continue
through mouth states without injected driver Q. The existing main driver
matches bounded voltage-drive coil/compliance/filter branches. PH extra counts
and infinite source/mouth branches are additionally qualified. OD3 prepares
its acoustic source before later count handling: extra series2/parallel3
leave native Q unchanged and must not use common-main Q scaling. Complete
scope and exact source/capture boundaries are in the linked evidence record.


## Corrected OD3 flow binding and later source options — 2026-11-01

The earlier OD3 combined subsection mislabeled frame6e0/1f0 and3a0/680 as
pressure. They are signed first/second MOUTH FLOW. Use
`delta=phase(i*Qsecond)-phase(i*Qfirst)` in the same pressure/power correlation.
Native actual combined phase uses`phase(i*(Qfirst+Qsecond))-phase(Vreference)`.
`ripole_radiation_pressure` now names its inputs accordingly. Older synthetic
block arithmetic did not qualify the physical identity of supplied phasors.

Native OD3 later driver/count/forced/limit/passive arithmetic changes final Q,
but retains earlier source-based mouth fields. Original capture1169aff was
before those options; new116bfd6 is after them. Compute final main source with
requested options and early mouth source with unit-count ordinary voltage,
no limits/passive and the same Rg, losses and prepared active transfer. PH mouth
states instead follow final Q. Detailed original-entry source/pressure/phase
qualification is in [specialized-source-options.md](specialized-source-options.md).
General open-main rear-only phase negates its outward rear Q; the different
1187662 branch is statically bound to the excluded first-horn'Clo'caption.


## TH shaped front expansion — 2026-11-01

Original setup1187cda guard requires all six fields28..33 positive, caption29Ap1
and fixed profile31 notLrc. In this mode field28 is Ap2 area, stored as1000*Ap2;
it is not rear chamber volume. Original10e4180 constructs
`F=Cyl(Atc,Vtc/Atc)*Cyl(Ap1,Lp1)*Shape(Ap1,Ap2,L31)` and R=identity.
Con/Exp/Par retain both areas; native Cyl uses only Ap2. The existing coupled
elimination and mouth pressure/downstream-load ratio consume this complete F.
The optional front_expansion NativeHornSegment API enforces activefrontpaths,
matching noncylindrical throat and no independent rear options. Original setup
guard and full coupling qualification: [th-front-expansion.md](th-front-expansion.md).
