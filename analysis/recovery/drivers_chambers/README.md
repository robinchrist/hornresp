# Driver and chamber arithmetic recovery

Target Hornresp 60.60 EXE SHA-256 `7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
The readable implementations are `hornresp_drivers.py` and `hornresp_chambers.py`.
This is original-x86 arithmetic validation, not application/Wine or UI/export validation.

Rebuild the saved private harness with `python3 analysis/recovery/drivers_chambers/build_native_oracle.py`.
Run `python3 analysis/recovery/drivers_chambers/validate.py` for the source/input/output-bound receipt.
`prepare_oracle.py` refreshes the private harness snapshot from shared tools; it is a development step,
not needed to reproduce the saved snapshot. No shared binary, database or tool is modified.

## Source and native fixture boundaries

| Feature | Original range / procedure | Native fixture |
|---|---|---|
| Piston + cylinder port + lumped compliance/leakage + driver + electrical model + voltage drive + power/SPL | Entire `0xa1feb0..0xa21b60` | 100–103; complete procedure runs |
| Arbitrary acoustic front/rear loads, same driver/output calculation | Entry through `0xa200e9`, resume `0xa20868` | 104–107; explicit acoustic-preparation bypass |
| Velocity/acceleration drive magnitude | Same post-load procedure | 108–115 |
| Passive radiator mechanical/radiation load | `0x10db9c7..0x10dbbeb` | 120; synthetic initialized frame, original arithmetic block |
| Two count-scaling stages and dual coil adjustment | `0xa1e61a..0xa1e9f9` | 121; original block |
| Port corrections before decimal rounding | `0xa1f022..0xa1f1a8` | 122; original block; supplied radius |
| Tapped horn mutual-load elimination | `0x10e8404..0x10e8f76` | 123–126; original block, three supplied native real matrices |
| Empirical Lossy Le force-factor multiplier | `0xa1e9f9..0xa1ebb3` | 127; original block |
| Distributed lined rear chamber | `0x10db568..0x10db967` | 128; supplied prepared chamber globals |
| Distributed/lumped front chamber | `0x10d90b2..0x10d90e3` / `0x10d8e06..0x10d9090` | 129/130; original blocks and cylinder callee |
| Combined front/rear pressure, spacing and exact cancellation | `0x10e13e1..0x10e1990` | 131; original branch and original phase helper |
| Lined chamber geometry and resistance preparation | `0x7acd72..0x7ad96d` | 132; original arithmetic and accepted-geometry guard |
| Distributed/lumped Unlined rear chamber | `0x10db376..0x10db4df` | 133/134; original branch |

For 104–115 the private mapped image replaces the five bytes at `0xa200e9` with
`e9 7a 07 00 00`, jumping to `0xa20868`. At the preceding original numeric
move, the fixture initializes the four local cgs load Variants:
front R/X at `[ebp-0x80]` / `[ebp-0x170]`, rear R/X at `[ebp-0x290]` / `[ebp-0x100]`.
No arithmetic in the resumed driver/output block is replaced. Fixture code
records intermediate native mechanical/electrical impedance, pressure and flow
at their original numeric moves, in addition to original returned SPL/global power/speed.
This proves composition with an external load only at that numeric boundary.

Original instructions are saved separately in `a1feb0.asm`, `a1dac0.asm`,
`10d8070.asm`, `10e4180.asm`. The original complete fresh pseudocode is in
`analysis/vb6-current/pass-6/fresh-check-20261101T045317Z/worker-*`.
`5d1130.asm` is retained as investigation evidence; it is not part of these tests.

## Units and driver calculation

The loader `0xa1dac0` binds main-form input fields 20–26 to Sd, Cms, Mmd, Re,
Bl, Rms, Le. It converts Mmd grams to kg and Le mH to H. Input fields 1/2
supply drive/source resistance. `0xa1feb0` multiplies Sd cm² by `1e-4`, converts
both acoustic loads from g/(cm⁴*s) to SI by `1e5`, and reflects their SUM by Sd².
For omega=2*pi*f and `Za=Sd_SI²*(Zfront+Zrear)*1e5`:

```
Zm = Rms + i*(omega*Mmd_kg - 1/(omega*Cms)) + Za
Zmotional = Bl² / Zm
Ze = Re + i*omega*Le_H + Zmotional
I = voltage / (Ze + source_resistance)
Q = (I*Zmotional)*Sd_SI/Bl
v = Q/Sd_SI
```

Complex division in `0xa1feb0` uses the previously recovered zero-component
adjustment. The readable functions preserve it for motional/electrical/current
divisions. Acoustic shunt reciprocal calculations do not add that adjustment.
Displacement `v/(i*omega)` is a derived output identity, not an output read from
this particular native fixture. Forced-motion modes validate speed/power/SPL;
the chosen real reference phase for forced motion is an API convention.

The complex-compliance flag `0x118862e` replaces the mechanical terms by:

```
R = Rbase + 1/[omega*(Cms²/Closs+Closs)]
X = omega*Mmd_kg - 1/[omega*(Closs²/Cms+Cms)]
```

Closs is at `0x118861c`; Rbase is `0x11885fc`. Both Cms and Closs have compliance
units. The advanced electrical flag `0x118862c` replaces the bare coil by:

```
Zcoil = R0+i*omega*Ls + 1/[1/Rp - i/(omega*Lp) + 1/((1+i)*K*sqrt(omega/2))]
```

The SI globals are R0 `0x118855c`, Ls `0x118857c`, Lp `0x118859c`, K `0x11885bc`,
Rp `0x11885dc`. The separate simple Lossy Le flag `0x1187532`, when Le>0,
uses `clamp(.7234-.07820000000000001*ln(Le_mH/Re),.5,1)` as a multiplier of Bl.
That multiplier is explicitly present in main solvers `0x10d8070`/`0x10e4180`;
`0xa1feb0` itself uses the supplied Bl without it.

Native voltage drive is mode 1; mode 2 fixes speed to the drive magnitude;
mode 3 fixes speed to magnitude/omega. The native max-power/excursion-limited
branch was not recovered here. For the independent-front-radiator path:

```
Power_front = (Sd_SI*abs(v))² * Re(Zfront_SI)
pressure = sqrt(rho_SI*c_SI*Power_front/(pi*space_factor))
SPL = 20*log10(pressure/20e-6)
```

Nonpositive pressure and SPL below -200 use -990. The native path's reference
spreading calculation is preserved. This front-power formula must not be used
as a tapped-horn mouth-output formula: coupled faces can exchange power and a
single face's resistance can be negative.

## Chambers, ports and passive radiators

`0xa1dac0` computes `Cac=volume_cm3/(rho_cgs*c_cgs²)` at `0x118717c`.
The complete `0xa1feb0` fixture validates:

```
Zport = cylindrical input transform of original piston radiation
Zchamber = 1/(1/Zport+i*omega*Cac)
if leakage_resistance>0: Zchamber = 1/(1/Zchamber+1/leakage_resistance)
```

The negative/zero leakage values explicitly disable that branch. `0x10d8070`
contains the Unlined lumped sealed case `-i/(omega*Cac)` and distributed case
`-i*rho*c/(A*tan(k*depth))`, both now run in original native blocks. If the
computed tangent is exactly zero the native arithmetic substitutes `1e-36`.
Python libm versus x87 FPTAN parity is NOT claimed at tube poles: an exploratory
50-cm-depth grid hit exact mathematical multiples of pi and showed huge
relative differences (including reactance sign) from tiny tangent errors.
The saved regular grid uses depths 47/63/91 cm, unchanged 2e-12 tolerance.

The port correction block computes radius=sqrt(area/pi), uses space=4 if the
supplied space factor equals zero, and calculates:

```
radiation_length = [8/(3*pi)]*sqrt(2/space)*radius
extra_length = pi*.1952*sqrt(2/space)*radius if enabled else 0
```

The application rounds extra_length to two decimals before storing it at
`0x11872dc`. `port_end_corrections` returns BEFORE that call. The radiation
length is used in tuning estimates and must not be added again to the exact
piston radiation in `cylindrical_port_load`. Passing an already selected/rounded
`added_length` to that port function models its explicit native length addition.

The passive radiator block uses total PR area, mass, Cms and Rms, adds
`count*added_mass_g/1000` to the mass, and returns:

```
Zpr = Zpiston(total_area) + [Rms+i*(omega*Mkg-1/(omega*Cms))]/Sd_SI²*1e-5
```

Count scaling in `0x79a390` multiplies area/mass/Rms by count and divides Cms by
count. The fixture supplies those aggregate globals and runs the complete
mechanical/radiation arithmetic. PR UI fields 29/30/32/33 are traced in that
setup routine; count/added-mass UI parsing is not executed.

## Count scaling and tapped coupling

`scale_driver_parameters` retains two distinct native scaling stages. Counts
`0x11874a4/0x118749c` scale Cms/Mmd/Re/Bl/Rms/Le while leaving Sd unchanged.
Counts `0x1187960/0x1187704` then also scale Sd. UI names are intentionally not
inferred merely from these formulas. Mode `0x11871e0==1` first doubles Bl/Re/Le;
mode 2 halves Re/Le. The original block is executed for the native test grid.

`coupled_tap_loads` records the exact native elimination in readable complex
arithmetic. Each supplied native coefficient tuple `(A,B,C,D)` means the matrix
`((A,i*B),(i*C,D))`. Local bindings at the original output boundary:

| Output | Real Variant | Imaginary Variant |
|---|---|---|
| first face load z1 | ebp-0xe0 | ebp-0x3f4 |
| second face load z2 | ebp-0x860 | ebp-0x2d0 |
| intermediate P | ebp-0xa0 | ebp-0x810 |
| intermediate Q | ebp-0x130 | ebp-0x890 |

With L=inter-entry matrix, M=front path, R=rear path and branch loads Zl/Zr:

```
a = Dl-i*Bl/Zl; b = -Al/Zl+i*Cl
c = Dr-i*Br/Zr; d = -Ar/Zr+i*Cr
u = a*Dm-Bl*Cm; v = i*(a*Bm+Bl*Am)
w = b*Dm+i*Al*Cm; t = i*b*Bm+Al*Am
z1 = (1-v*d-t*Ar)/(u*d+w*Ar)
P = u*z1+v; Q = w*z1+t
z2 = -c*P-i*Br*Q
```

The driver sees `(z1+z2)*Sd_SI²*1e5`. Individual z1/z2 are not independent
radiation terminations. Geometry dispatch and mouth-flow composition are owned
by the topology reconstruction; its whole-prefix comparisons provide the
stronger geometry binding, distinct from this arbitrary-matrix block grid.

## Remaining boundaries

No UI Variant/string coercion, decimal formatting/rounding, full-application
chart export, thermal compression, maximum-SPL drive limiter, complete UI chamber
dispatch, complete multi-speaker array radiation, or all main-solver
mode combinations are claimed by this component receipt. Main-solver Re thermal
scaling includes a decimal-round step absent from this numeric core. Existing
static E-M/T-S calculator notes at `0x5cfda0/0x5d1130` are not silently promoted
to native validation here. All database files and original inputs are untouched.


## Front and lined chamber additions

`front_chamber_load` receives Vtc in **cm3** (global1187acc) and Atc in cm2
(1187118). Distributed length is Vtc/Atc (1187564), with original cylinder
transform `0x10c01f0`. Lumped compliance is Vtc/(rho*c²), shunted across the
incoming horn load. Zero area/volume bypasses the chamber. Main caller flags
118728a, 11876a4, 11873e0 and label32='Cmp' also bypass, and must be resolved
by the topology caller. The numeric fixtures enter after these UI decisions.

`lined_chamber_parameters` runs the accepted distributed geometry equations
from `0x79a390` (saved `lined-setup.asm`). For V=litres*1000, L=depth, t=lining
thickness, A=V/L, r=max(sqrt(A/pi)-t,0), l=max(L-2t,0), h=(L-l)/2:

```
aperture_radius = min(r, sqrt(Sd/pi))
Vlining = V - pi*(l*r² + h*aperture_radius²)
a = V/(1.4*Vlining)
normalization = 1+a+a²
Rlining = (Fr/1000*t)/(3*Vlining/t)
shape = (L/3)*sqrt(pi/Sd)*(Sd/A)² + 8/(3*pi)*(1-Sd/A)
```

The native Fr field is exposed without inventing an unverified display unit.
The distributed guard rejects Vlining==V or t>=L. The fixture keeps accepted
geometries and executes the guard as well. Its numeric runtime stub implements
the original adj_fsqrt helper using x87 FSQRT; no recovered arithmetic is replaced.
The shape term is retained because the setup writes it, although the recovered
Lined frequency block below does not consume it.

`lined_chamber_load` uses the prepared Cac, Rlining and normalization. For
f0=c/(20*t), blend=clamp((f-f0)/(f0*(3 if118728a else1)),0,1):

```
Rlow = Rlining / ((omega*Cac*Rlining)² + normalization)
Xlow = -rho*c/(A*tan(k*L))
Zlined = (1-blend)*(Rlow+i*Xlow) + blend*Zpiston(Sd,space=2)
```

The same exact-zero tangent adjustment and pole limitation apply. The alternate
lumped Lined branch uses pure Cac, as Unlined does. Compound geometry UI binding
and complete connected lined-system outputs are separate from these components.

## Combined radiation and main-caller boundary

`combined_radiation_pressure` is the original main output pressure block. Inputs
are two already-calculated mouth powers (W), consistently scaled complex mouth
flows and mouth spacing in cm. Front phase=phase(i*Qfront), rear phase=phase(-i*Qrear).
Each pressure is sqrt(rhoSI*cSI*Power/(pi*space_factor)). With delta=frontPhase-rearPhase:

```
correlation = cos(delta)
if spacing!=0: correlation *= sin(k*spacing)/(k*spacing)
p = sqrt(abs(pfront²+prear²+2*pfront*prear*correlation))
```

An exact native equality Qfront==Qrear with zero spacing selects the -990 dB
cancellation branch, irrespective of supplied powers; the API returns zero Pa
for it. The fixture executes that equality branch as well as both spacing paths.
Power preparation, phase versus drive, array scaling and complete output dispatch
are not inferred from this pressure block.

The main `0x10d8070` solver differs from `0xa1feb0`: main thermal resistance uses
`rtcRound(global1187a34*Re,2)` before adding motional impedance, and similarly
rounds advanced-coil R0. The full main driver path also uses the empirical Bl
factor. Its input power is current-magnitude² times electrical resistance;
acoustic output power includes the additional counts1187970*1187714. These
caller semantics remain explicitly separate from the validated A1feb0 core.


## Main driver prefix qualification (Sol continuation, 2026-11-01)

`main_driver_network` restores original `0x10de729..0x10e122d` after acoustic
loads are prepared and before `0x10b3460` transports the two face flows. The
private fixture supplies those load Variants at ebp-0xb0/-0x294 (front) and
-0x590/-0x1f0 (rear), area in m² at -0x274, empirical Bl multiplier at -0x4b0,
and the native inductance exponent 1 at -0x3a0. No arithmetic in this range is
replaced. The `rtcRound` runtime boundary accepts only already-prepared exact
hundredths from 0 through 1000 ohm and copies them unchanged. A volatile-double
store in that guard removes x87 excess precision before checking equality.
It does not implement or establish actual VB rounding of unprepared resistance.

For additional counts Ns=1187970, Np=1187714 and filter response H:

```
Bl_effective = Bl * empirical_multiplier
Zm = Rms + i*(omega*Mmd_kg - 1/(omega*Cms)) + (Zfront+Zrear)*1e5*Sd_SI²
Zmotional = Bl_effective²/Zm
Zunit = Zcoil + Zmotional
Zsystem = Zunit*Ns/Np
Isystem = voltage*H/(Zsystem+Rg)
Ibranch = Isystem/Np
Q = Ibranch*Zmotional*Sd_SI/Bl_effective
v = Q/Sd_SI
excursion_peak_mm = sqrt(2)*abs(v)/omega*1000
Pinput = abs(Isystem)²*Re(Zsystem)
Vterminal = abs(Zsystem)*abs(Isystem)
Pfront = abs(Q)²*Re(Zfront*1e5)
Prear = abs(Q)²*Re(Zrear*1e5)
if Rleak>0: Prear -= abs(Q*Zrear*1e5)²/(Rleak*1e5)
Ptotal = (Pfront+Prear)*Ns*Np
```

The complex-compliance branch is the same equation documented above. The
advanced main coil uses explicit complex divisions; it does not apply the
separate A1feb0 helper's zero-component perturbation. Zero Lp, K or Rp therefore
remains singular. Filter H binds magnitude11889a8 and phase11889e0, with the
passive network flag disabled. Thermal multiplier is one; the caller provides
prepared Re (and prepared advanced R0).

Operations140–155 capture Zm, Zsystem, Ibranch, Q (native cm³/s), Pinput and
Vterminal. Operations156–171 select the same16 flag combinations but capture
Pfront, Prear, speed, peak excursion, abs(Isystem), Vterminal, Pinput, Q and
restored Rleak. Operations172–187 repeat with Rleak=.05 in native acoustic units.
Modes use `(operation-140)%16`: bit0 complex compliance .0002; bit1 advanced
coil (Re,.0003,.001,.03,20); bit2 Ns2/Np3; bit3 H=.6*exp(.4i), Bl multiplier.73.
Flow comparisons convert native cm³/s to API m³/s before using the unchanged
2e-12 relative / 2e-14 absolute comparison. Raw native packets retain cm³/s.
The expanded prepared-Re grid includes .01,.25,3.25,6,6.01,6.99,20,999.99 ohm.

Not yet qualified by this prefix: limiting, thermal resistance preparation,
passive electrical impedance transformation, full topology dispatch or
application output. The PR branch multiplies corrected Prear by
`Re(Zpiston_PR)/Re(Zmechanical_plus_radiation_PR)`, accepted through
`rear_radiation_fraction` and validated below. Native total acoustic power adds both faces then multiplies
Ns*Np; combined pressure uses those counted face powers and the existing phase
function's opposite rear-face sign.


## Main forced motion and passive-radiator output

Additional operations188–203 execute native drive mode2 (velocity),204–219
mode3 (acceleration), and220–235 the PR rear-power adjustment with supplied
native radiation resistance. Flag bits retain the prior meaning. The PR fixture
supplies radiation resistance.2 at ebp-0x160 and total PR resistance.5 at
-0x1d0; original arithmetic multiplies corrected rear power by their ratio.4.
This separately proves the power-factor binding; full PR geometry composition
must supply the actual piston/total PR resistances.

Forced mode sets `v=drive` (velocity) or `v=drive/omega` (acceleration), real Q,
and branch current `Ibranch=Zm*v/Bl_effective`. The original display current
and electrical input power use this branch current directly even when Np>1;
`MainDriverResponse.system_current` retains that native display value in forced
modes. Native electrical power is then `abs(Ibranch)²*Re(Zsystem)`, and terminal
voltage is `abs(Ibranch)*abs(Zsystem)`. Filters do not modify forced motion.
The native output grid tests all16 flag combinations for these three groups
at10/100/1000Hz over three load pairs (432 additional native invocations).

## Rear chamber output transport

`rear_chamber_output` executes the arithmetic represented by original
`0x10b6367..0x10b64f3`. Given driver flow Q and pressure P=Q*Zrear:

```
Qafter_leak = Q-P/Rleak if Rleak>0 else Q
lumped: Qport = Qafter_leak-i*omega*Cac*P; Pport=P
otherwise: (Qport,Pport)=cylinder(A=V/depth,L=depth)*(Qafter_leak,P)
```

API driver flow is m³/s, supplied driver load is native cgs, and output is
(flow m³/s, pressure Pa). The implementation keeps intermediate pressure as
`Q_SI*Z_cgs`, so all native matrix/reciprocal operations retain consistent
scales, then multiplies pressure by1e5 at return. This returns the port or PR
throat state. A PR uses it directly; a port subsequently propagates through its
cylinder and added length.

Private operations240/241 enter original0x10b6367 after the caller's Vented
string decision. They initialize the four pointer arguments at ebp+0x30..0x3c
and globals omega, Cac, area, depth, Rleak, density and sound speed. Original
arithmetic performs both leakage components, then lumped compliance (capture
at original last-copy return0x10b64d2), or original0x10fca10 cylinder output
(capture at original last-copy return0x10fcc61). Only cylinder Windows SEH
instructions are replaced, with their addresses recorded in seh-patches.json.
No COM, string dispatch or subsequent port/UI branches run.432 native cases
cover six frequencies,three volume/depth pairs,three independent Q/P pairs,
four leakage settings including negative bypass,and both chamber types.


## Maximum-output drive constraints

`DriveLimits` binds the five prepared native maximum-output values in original
`0x10df893..0x10e031b`. They limit **branch** RMS current before main output
calculation, with Zunit the prepared driver electrical impedance, Ns/Np the
additional array counts, and Nd the product of the two prior count stages:

```
I1 = sqrt(Pmax/(Ns*Np*Re(Zunit)))       # global1188468
I2 = Vmax/(Ns*abs(Zunit))              # global11884b4
I3 = Imax/Np                          # global118842c
I4 = sqrt(Pdriver_max*Nd/Re(Zunit))    # global1187794
vmax = omega*Xmax_mm/(sqrt(2)*1000)    # global1187be0
I5 = vmax/sqrt(Re(Zmotional)/Re(Zm))
```

Disabled constraints become exactly1e99. Native comparison order selects the
first minimum, including exact ties. The selected index1..5 is global118844c.
The max-output branch ignores voltage magnitude, filter amplitude/phase and
ordinary forced-motion mode. It establishes real motion phase:

```
Ibranch_magnitude = min(I1,I2,I3,I4,I5)
v = sqrt(Re(Zmotional)/Re(Zm))*Ibranch_magnitude
Q = Sd_SI*v
Ibranch = Zm*v/Bl_effective
Isystem = Np*Ibranch
```

Main power, voltage, face powers and excursion then follow the previously
qualified equations. Unlike ordinary forced motion, this branch reports the
actual counted system current. `MainDriverResponse.branch_current_limits`
returns the five substituted candidates; `limiting_constraint` returns the
native index. DriveLimits validates nonnegative finite supplied thresholds
and positive finite Nd. These are prepared numeric thresholds; UI field
coercion, enable-button state and its overall limiter flag are not executed.

Private ops250–457 run the entire same main prefix with limiter flag1188450,
local candidate-array pointer at ebp-0x2d0, and enable array11884a8 supplied.
The13 groups of16 mode combinations use: baseline all enabled; each threshold
made small in turn; all disabled; each enabled alone; all zero (exact five-way
tie). Bit2 sets prior-stage counts2/3 and3/2 (Nd36), independently of additional
main counts2/3. The fixture captures all five post-enable candidates, selected
index, reported system current magnitude, input W, terminal V and peak mm.
The original disabled sentinel's runtime power helper is supplied solely for
10**99. No native constraint/selection/drive arithmetic is replaced.


## Passive filter binding in the actual main solver

`main_driver_network` now accepts `passive_branches` (the existing four-branch
root filter API) or `le_cleach_components` (the existing twelve-slot API).
These two modes and externally supplied active `filter_response` are mutually
exclusive. Passive binding is currently voltage-drive only. The original calls
`0x1121f10` or `0x1124680` on Zunit, **before** additional Ns/Np scaling:

```
(abs(H),phase(H),Zi) = passive_network(f,Zunit,Rg)
Zsystem = Zunit*Ns/Np
Iload_system = voltage*H/Zsystem
Ibranch = Iload_system/Np
```

H already includes source resistance, so main does not add Rg again in this
current denominator. `input_electrical_impedance` returns Zi (not count-scaled),
matching the original electrical impedance display. The original main still
uses driver-load current and Zsystem for its input-power/terminal-voltage
globals: `abs(Iload_system)²*Re(Zsystem)` and `abs(Iload_system)*abs(Zsystem)`.
Those globals therefore do not include passive resistor dissipation or represent
the full network's source current. The API retains those native semantics.
Root's complete passive network procedures remain the single implementation.

Private ops470–565 execute the actual original passive callees inside the main
prefix. Six groups of16 mode combinations cover ladder(all components),
Le Cleac'h(all), ladder(bypass), Le Cleac'h(bypass), ladder(mixed internal S/P,
one missing component per branch), Le Cleac'h(partial components). Bit3
sets the empirical Bl multiplier.73; the passive callee overwrites its supplied
initial H as the original does. Captures bind Zi, H magnitude/phase, branch
complex current, complex Q, driver input W and terminal V.960 original-main
calls span five frequencies and two acoustic load pairs. The root filter source
hash is now included in the component receipt because this path calls it.
Forced-motion/passive combinations are rejected explicitly; original UI mode
selection and filter enable wiring are not inferred from this numeric prefix.


## Focused thermal preparation (bounded continuation)

`thermal_resistance_multiplier(temperature_c=None)` implements the numeric
block at original0x83c4cc..0x83c656. Disabled/empty input gives1; enabled input
uses the exact stored binary-double coefficients0.00393 and0.0000006:

```
delta = temperature_c - 20
multiplier = (1 + .00393*delta) + 6e-7*delta**2
unrounded_Re = Re_at_20C * multiplier
unrounded_R0 = R0_at_20C * multiplier
```

`thermal_driver_resistance(reference_resistance, temperature_c=None)` exposes
that last multiplication for either simple Re or advanced R0. Its return is
explicitly BEFORE the application's rtcRound(product,2). Original main
0x10df309..0x10df330 performs the advanced-R0 multiplication and round call;
0x10df402..0x10df429 does the simple Re path. No rounding is approximated, and
`main_driver_network` retains its prepared two-decimal input requirement.
Automatic arbitrary-temperature hot resistance remains blocked at that existing
rounding boundary; the proven multiplier/product can be displayed or combined
with independently supplied prepared resistance. No main-driver signature changed.

Enabled20°C and disabled input both produce multiplier1 but different native
mode flags: enabled sets word1187a6c=-1; disabled clears it. This preparation
block also clears maximum-output flag1188450. Original main0x10d832b onward
bypasses active-filter preparation when1187a6c is nonzero; callers resolving
native UI behavior must retain that distinction. The two Python helpers are
pure calculations and do not mutate caller modes.

The UI has a preceding rtcVarFromFormatVar step using literal"0" at0x4521a8
and stores that prepared value in1187a5c before this block. Its formatting ties
and input coercion are not recovered here. Whole-degree temperatures avoid
that unproved fractional-input boundary; the Python arithmetic accepts already
prepared numeric temperature. Original input-caption text identifies degrees
Celsius. There is no generic copper/aluminium coefficient substitution.

Private ops570(simple coil)/571(advanced coil) run the actual original thermal
block, substituting only the caller's already-decided empty/nonempty comparison
at returnPC0x83c54c. After original stores global multiplier, the fixture
continues through the existing main driver prefix with fixed nonsingular
mechanical/acoustic parameters and stops in a capture stub at the original
rtcRound call, before rounding. Outputs are multiplier, original unrounded
resistance product, thermal-mode flag and cleared maximum-output flag. Original
thermal and main multiplication instructions remain unchanged. Only the prior
numeric runtime stubs are used; this does not execute Windows/UI formatting.

`thermal-validation.json`/`.txt` is a separate focused source-bound receipt:
3 tests,10 original-x86 calls covering disabled input,enabled20°C,0°C,120°C,
both Re/R0 paths and19/21°C simple-coil neighbours. It also checks rejection of
nonfinite temperature/reference resistance and negative reference resistance.
Run `python analysis/recovery/drivers_chambers/validate_thermal.py` to reproduce.
The historical24-test/7066-call receipt is preserved unchanged and does not
claim to qualify the newly extended source/binary. No historical suite rerun.


## Normal vented rear output completion (bounded continuation)

`vented_rear_output(frequency, driver_flow, driver_load, volume_litres,
port_area_cm2, port_length_cm, port_added_length_cm=0, depth_cm=0,
lumped=True, leakage_resistance=0, ...)` returns `(Qmouth_m3_s, Pmouth_Pa)`.
It reuses `rear_chamber_output`, then the existing cylinder matrix:

```
Pdriver_native_scaled = Qdriver_SI * Zrear_cgs
Qafter_leak = Qdriver_SI-Pdriver_native_scaled/Rleak if Rleak>0 else Qdriver_SI
lumped: Qport = Qafter_leak-i*omega*Cac*Pdriver_native_scaled
         Pport_native_scaled = Pdriver_native_scaled
otherwise: (Qport,Pport_native_scaled) = Mchamber*(Qafter_leak,Pdriver_native_scaled)
(Qmouth,Pmouth_native_scaled) = Mport*(Qport,Pport_native_scaled)
Pmouth_Pa = Pmouth_native_scaled*1e5
```

`Mport` uses area=Ap and length=`port_length_cm+port_added_length_cm`.
The added length is already selected/prepared (zero when disabled), matching
original forward addition0x10b88f2..0x10b890f. Its decimal rounding is not
reconstructed here. The radiation-length estimate8/(3*pi)*sqrt(2/space)*radius
is not added again: it is already represented by the exact piston termination.
The supplied driver load must have been calculated with the same leakage,
chamber and effective port length. Positive leakage subtracts p/Rleak before
chamber transport; zero/negative leakage bypasses that branch.

Flow and pressure retain the native outward rear propagation convention.
There is no extra rear-face negation in this API. Mouth acoustic power is
`Re(Pmouth_Pa*conj(Qmouth_m3_s))` for RMS values, with no one-half factor.
On these lossless chamber/port paths it equals the original driver's corrected
rear power after leakage subtraction. For ordinary additional array counts,
multiply per-face powers by Ns*Np before reference radiation pressure:

```
pfront = sqrt(rho_SI*c_SI*Pfront_counted/(pi*space_factor))
prear  = sqrt(rho_SI*c_SI*Prear_counted/(pi*space_factor))
```

Existing `combined_radiation_pressure` uses phase(i*Qfront) and
phase(-i*Qrear), plus the native spacing sinc correlation. Pass the new rear
mouth flow directly. It supplies the opposite rear-face sign itself. Its exact
Qfront==Qrear/zero-spacing cancellation branch remains as already documented.
The returned pressure is the power-based reference RMS magnitude, distinct
from complex local mouth pressure.

Private ops580(lumped)/581(distributed) extend the prior rear-output fixture
without replacing arithmetic. They enter original0x10b6367, execute leakage
and chamber transfer, take the original normal-port branch with flags1188410,
1188412,1188414,1188416 and PR1187728 cleared, perform its stored-length addition,
and call original cylinder0x10fca10 at0x10b890f. Capture is the final original
numeric move at0x10fcc61 (the first cylinder for lumped, second for distributed).
The two native chart-output arrays are initialized for the intervening numeric
stores. Their display coercion is not a public output claim; no COM code runs.

`vented-validation.json/txt`: **2 focused tests /20 original-x86 calls, all
passed**. Seven compositions cover nominal lumped output, positive leakage,
negative leakage bypass, zero port length, prepared2.25cm added length,
distributed chamber and distributed+leakage+added length. Each starts with the
original main driver's Q and corrected face powers, then compares original
normal-vented caller Q/P with the new API. Independent piston termination and
power-conservation identities are also checked. A nominal leakage case composes
front-only,rear-only,combined and spaced pressure from original pressure block
operation131; the full UI radiation selector is not executed.

Run `python analysis/recovery/drivers_chambers/validate_vented.py` for this
focused receipt. Thermal and24/7066 checkpoints remain historical, unchanged;
no full historical suite rerun or PR/DBR/ABC work was added in this continuation.

## Two-decimal thermal resistance: external runtime boundary

The bounded rounding follow-up recovered the missing pointer binding, but did
not recover actual rounding results. `thermal-rounding-runtime-boundary.asm`
and `.json` preserve the exact-byte-checked static evidence and input hashes.
Main calls at0x10df32a (advanced R0) and0x10df423 (simple Re) use rtcRound via
IAT0x4011c8 after the existing proven thermal multiplication. The supplied
Msvbvm60.dll's rtcRound export0x73502ffd calls pointer0x7352fe5c at0x73503023
for an ordinary numeric Variant. Initializer0x7342f8d1 obtains the module handle
for literal `oleaut32.dll`;0x7342fcf5 resolves literal `VarRound` with
GetProcAddress and0x7342fcf9 stores that function pointer. The rounding numeric
implementation therefore belongs to external OLEAUT32, not this VB6 wrapper.

No original OLEAUT32.dll was supplied in `analysis/initial/extracted` or
`analysis/runtime`. Existing `prepared_round` only accepts prepared hundredths
and copies them; `thermal_round_capture` stops before the round. Replacing
either with Python round, a local implementation or Wine VarRound would not
prove original runtime behavior at ties or their neighboring binary values.
No such substitution, fixture rebuild or extra grid was performed. Existing
focused thermal tests still pass:3 tests /10 original-x86 pre-round calls.

`thermal_driver_resistance` remains explicitly unrounded, and
`main_driver_network` still requires independently prepared two-decimal Re/R0.
Fractional-degree UI formatting remains outside the established boundary.
Resume requires actual original-runtime VarRound evidence before selecting a
rounding algorithm; then check representative ties, adjacent binary values and
normal resistance values on both coil paths, without historical grid reruns.
