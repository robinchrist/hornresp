# Profile geometry recovery

## Current finite material continuation

The retained three lossy Par disagreements are resolved without changing their
cases or tolerances. `losses-finish-validation.json` records17 passing tests and
572 original-x86 calls, including the full360-case partial-material exploration,
exact cancellation-input primitive checks,26 numeric normal filling callers,
and19 public `horn_load` caller checks including six Par cases.
`normal_filled_segment_transfer` now accepts finite normal Con, Exp and Par.
Positive entered Tal fills from the mouth, negative from the throat;0 is empty
and either signed100 is full. The new14 Par caller cases preserve the existing
normal tolerance3e-11relative/2e-13absolute. Source/input/output hashes and raw
packets are retained; all recorded source/binary hashes matched after the gate.

See `evidence/loss-arithmetic-resolution.md` for the corrected explanation:
native propagation preparation, x87 Bessel trig, separate Y0 scaling and final
Par matrix arithmetic ordering all matter. The old failure/attribution files
remain historical evidence. The native singular zero-denominator packet stays
an explicitly matching exception. Reproduce with:

```
python analysis/recovery/profiles/validate_losses_finish.py
```

The private fixture is stable, with238 scoped SEH patches and its existing
prefix stops. This is finite normal numeric caller qualification, not full
Windows/VB6 runtime, filled-driver application or other-topology filling.

## Driver conversion continuation

`hornresp_driver_conversion.py` now exposes ordinary E-M/T-S numeric field APIs
with actual-runtime-qualified scientific Cms preparation and decimal rounds.
The inverse computes Qts from rounded Qes/Qms and preserves final unrounded
Mms derived from rounded Fs. Its five-test/48-call receipt retains exact primary
rounded fields and2e-12relative/2e-14absolute for unrounded intermediates.
Existing explicit-prepared `_numeric` APIs are unchanged. See
`DRIVER-CONVERSION.md` for units, original calls and the exact oa2k formatter /
prepared enUS/deDE numeric locale boundary. The separate runtime-formatting
fixture also qualifies integer temperature preparation (literal0),135 original
formatting/coercion calls total. Six profile-image SEH replacements cover only
the calculator methods; filling arithmetic and profile fixtures are unchanged.

Target: Hornresp 60.60 executable SHA-256
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
Readable implementation: `hornresp_profiles.py`. The original sealed IDA database
was not opened or changed. Original decompilations and decoded executable bytes
are retained under `evidence/`.

## Implemented and qualified

- `profile_radius`, `profile_area`: Con, Exp, Par, Bes, Hyp, Obl, Rad, Sph, Tra,
  plus the forward branch of the discrete Lec profile.
- `profile_coordinates`: original 40-interval display/export grid. Lec includes
  the returning lip, and therefore can have more than 41 points.
- `le_cleach_profile`: original discrete Lec construction, including slopes,
  native one-based mouth/max-axial/max-radius indices, and tangent angle.
- `le_cleach_export`: original interpolation of that curve, taking the actual
  UI length explicitly. This is a display/export array, not solver sampling.
- `profile_volume`: all ten profiles, unrounded litres plus the possibly changed
  length. Tra changes length; the other profiles preserve the supplied length.
- `segment_volume`: the separate Con/Exp/Par/Hyp volume core used by the Hypex
  approximation schematic. It shares the same recovered expressions.

Areas are cm², lengths/radii cm, frequencies Hz, sound speed cm/s. Parameters
follow the supplied help: Bes m; Hyp/Lec T; Obl throat half-angle in degrees;
Rad radius in cm; Sph T. Native special values are m=0/1/2/99999 and T=99999.99.
The numerical core takes already-converted numbers, not VB string inputs.

`validation.json` records 10 passing test methods and 2,423 isolated original-x86
invocations, each with inputs and outputs and implementation/harness hashes.
Nine analytic export profiles cover 26 parameter sets at every sampled point.
Lec construction covers eight area/angle cases; Lec interpolation covers twelve
area/T combinations at all export points using the same two-decimal input length.
The central all-profile volume dispatcher covers 37 cases. The tests retain
normal 2e-12 tolerances for the analytic coordinate exporter, 2e-10 for accumulated
Lec construction/interpolation, and 2e-11 for volumes. These do not establish
full Windows/VB6 UI or application chart parity.

Reproduce:

```
python3 analysis/recovery/profiles/build_native_oracle.py
python3 analysis/recovery/profiles/validate_profiles.py
```

The private fixture copies the established numeric VB harness, installs fixed
numeric control values and captures only profile outputs. Arithmetic instructions
in the original procedures are unmodified; the private loaded image removes SEH
bookkeeping. SAFEARRAY storage is bounded to the selected cases. Graphical line
calls in the auxiliary Hypex schematic fixture are inert. Shared harness sources,
binaries, manifests, and root documentation were not edited.

## Native coordinate equations

The complete exporter is `0xFF51B0..0xFF8E60`. It reads `txtHp(6)` for L,
`lblHp(6)` for profile, `txtHp(7)` for cutoff and `txtHp(11)` for parameter.
S1/S2 globals are `0x11879BC/0x11879CC`, Bes exponent `0x1187330`, and sound
speed `0x1187024`. Output arrays are `0x1188638/0x118863C` (x/radius).
The step is L/40; index*step is clamped only if greater than L and the loop
ends on exact equality. Binary64 rounding can cause an extra clamped endpoint.

Let r1=sqrt(S1/pi), r2=sqrt(S2/pi).

- Con: `r=r1+(r2-r1)*x/L`.
- Par: `r=sqrt((S1+(S2-S1)*x/L)/pi)`.
- Exp: `r=sqrt(S1*exp(x*ln(S2/S1)/L)/pi)`.
- Bes: `origin=L/((S2/S1)^(1/m)-1)`;
  `r=r1*(1+x/origin)^(m/2)`.
- Hyp: a=T+1, b=-sqrt(4*S2/S1), c=1-T,
  `rate=ln((-b+sqrt(b*b-4*a*c))/(2*a))/L`;
  `r=sqrt((S1/4)*((1+T)*exp(rate*x)+(1-T)*exp(-rate*x))^2/pi)`.
  The conical T sentinel is tested before these expressions.
- Obl: AT=parameter*pi/180; compute CA from
  `tan(CA)^2=(S2-S1-2*sqrt(S1*pi)*L*tan(AT))/(pi*L^2)`;
  `r=sqrt(x^2*tan(CA)^2+(r1+2*x*tan(AT))*r1)`.
- Rad: half-chord h=sqrt((r2-r1)^2+L^2)/2,
  d=sqrt(R^2-h^2), cx=L/2-d*(r2-r1)/(2*h),
  cy=(r1+r2)/2+d*L/(2*h);
  `r=cy-sqrt(R^2-(x-cx)^2)`. Exact endpoints override the calculated radius.
  The native branch can initially contract; no monotonicity correction is added.
- Sph: rate=4*pi*fc/c, sphere radius=4*T/rate,
  sag=R-sqrt(R^2-r1^2). Bisect y between x and ln(1/(rate*sag))/rate,
  seeking `y+sag-sag*exp(rate*y)-x=0`, stopping at absolute residual <1e-6.
  `r=sqrt(2*R*sag*exp(rate*y)-sag^2*exp(2*rate*y))`.
- Tra: floor `pi*(c/(2*pi*fc))^2` to hundredths and derive R from that area.
  Define `F(r)=R*ln((R+sqrt(R^2-r^2))/r)-sqrt(R^2-r^2)`.
  Bisect area from S1 to maximum area for `F(r1)-F(sqrt(area/pi))=x`,
  stopping at area-bracket width <1e-5. The throat point is overridden to r1.

Sph/Tra exporter radius at L is NOT forced to supplied S2. The cutoff and length
must represent a consistent design if S2 is expected at the end. Sph's x=0
radius is also the converged solution, not an exact r1 override.

## Le Cleac'h construction

`0x10C7FA0..0x10C9C40` takes S1, S2, fc, T and a mutable mouth tangent angle.
The binding is explicit in `0x1003220`, where the `Lec` label selects the call
and controls 4,5,7,11 supply S1,S2,fc,T. The algorithm creates slope/x/radius
SAFEARRAYs at `0x1188640/44/48`. It is an original numerical construction,
not a replacement textbook formula.

Set rate=2*pi*fc/c and step=c/(2000*fc). Evaluate the Hyp area function at arc
positions 0, step, 2*step. Differences between its derived radii initialize
the first two angle increments. Then at each step compare the new Hyp area
with `(2*sqrt(previous_area)-sqrt(earlier_area))^2`. Divide the area correction
by `2*pi*predicted_radius` and then by step to advance the tangent angle.
Advance x and radius by step*cos(angle), step*sin(angle). The predicted radius
is `r[n-3]+3*(r[n-1]-r[n-2])`.

The body tracks largest axial and radial coordinates and stops after the radius
ceases increasing. If S2=0 it instead stops at the requested tangent angle.
It selects the first radius strictly greater than sqrt(S2/pi), and retains
both the maximum-x point and selected mouth when the profile bends backward.
`le_cleach_profile` returns all of these distinct indices rather than flattening
or deleting the lip. Native angle update and axis branches are preserved.

## Volumes

The central dispatcher `0x10EECE0..0x10F2A80` is called by `0x979700` and other
schematics. Arguments are S1,S2,L,fc,profile,T-or-R,AT,output. Results are litres.
The last original operation formats the output to three decimal places; Python
and the fixture expose the numeric value just before that display formatting.

Con/Par/Exp use their analytic integrals, including Exp's exact equal-area
fallback. Hyp computes both the analytic integral and cone volume and selects
the smaller. For T>100 it instead compares cone volume with a radius-midpoint
sum using max(1,floor(L/integration_step)) intervals. The global step is supplied
explicitly through the Python option; the default 1 matches the fixture, not a
claim about every application mode. T=99999.99 dispatches directly to cone.

Bes integrates the actual power law. The original substitutes -0.999999999
when m equals -1; Python preserves the resulting cancellation rather than
substituting a logarithmic integral. Bes special values use established profile
selection rules. Lec sums `dx*pi*((r[n]+r[n-1])/2)^2` only as far as the earlier
of the selected mouth and maximum-x point, exactly as its native volume body.
Obl integrates its quadratic area polynomial. Rad preserves the original
circle-segment antiderivative and recovered `complex_phase` branch convention.

Sph and Tra use 1000 radius-midpoint intervals. Sph's bisection stops on bracket
width <1e-6 here, unlike the coordinate exporter. Tra first derives its length
from the rounded maximum area and formats length to two decimals, then recomputes
the unrounded maximum radius and bisects radius (not area) to width <1e-6.
Both distinctions affect results and are retained.

## Explicit limits and open work

- The output formatter and general VB Variant/string coercion are not recovered.
  The Tra two-decimal helper uses numeric rounding; decimal tie behavior remains
  unverified against the actual VB runtime. Test inputs avoid those ties.
- `evidence/le-cleach-interpolation-boundary.json` records a known material
  mismatch for an unrounded internal endpoint supplied as UI length. Tiny x87
  versus libm differences change a strict point-lookup branch; the original can
  retain the preceding radius. This is NOT hidden behind a loose tolerance.
  The passing Lec export grid uses identical two-decimal lengths on both sides.
- Iterative Python routines bound iteration count and raise on nonconvergence;
  this safety bound is not a claim that the original aborts the same way.
- Acoustic discretization is a separate routine, `0x8A5E60`, which writes areas
  and lengths to `0x1188360/64`. Its count and curved-wavefront corrections are
  being traced. The 40-interval display grid must not be substituted for it.
- Distributed propagation losses, parameter calculators, and the complete
  application solver are not qualified by these profile results.


## Actual acoustic sampling (0x8A5E60)

`hornresp_profile_losses.acoustic_profile_samples` generates the separate arrays
0x1188360 (acoustic area) and 0x1188364 (acoustic interval length), together with
forward acoustic arrays 0x1188358/5C (consumer0x10D73A0). It supports Bes, curved Exp/Hyp, Obl, Rad, Sph, Tra,
and Lec. Con/Par and Exp/Hyp with the wavefront option off bypass this routine;
Bes m=0 leaves its radius array unpopulated and is rejected explicitly.
The numeric input named `grid_parameter` is 0x1187750; its UI identity is not
established. Count is 100 if that parameter exceeds .5, otherwise nearest-even
integer 1.25*L, clamped to at least100, or2000 if L>1600. Obl with L*fc/c>4
instead uses min(2000,nearest-even integer2*L). Step is L/count.

For native Ang multiplier A (zero becomes4), scale each geometric radius by
sqrt(2/A). Starting q=0, accumulate
`q_next=q+sqrt(step^2+(scaled_radius-previous_scaled_radius)^2)-step`.
For wavefront correction w, actual area is
`pi*(scaled_radius^2+(q_next*w)^2)` and interval length is
`step+(q_next-q)*w`. Initial area is S1*2/A, and initial length is zero.
The independent forward acoustic arrays remain pi*r^2 and step.

- Bes/Sph/Tra: w=1 when the wavefront flag is enabled, otherwise0.
- Hyp/Exp: w=1 if T<1 else1/T; Exp substitutes T=1.
- Rad: native recomputes 0x118784C as
  `R*min(r2-r1,L)/((r2-r1)^2+L^2)`, then w=1 if this is below1,
  else its reciprocal. Disabled wavefront flag sets w=0.
- Obl: w=0 regardless of the flag.
- Lec: uses the same discrete curve but an inclusive next-x comparison,
  overrides final radius from the selected forward endpoint, and changes S2
  accordingly. For returned tangent angle a>90, first multiply effective Ang
  by `2*cosh(acosh(8)*(1-(a-90)/90)^1.833)/16`. Its w follows the flag.
- Tra uses the unrounded cutoff-derived maximum radius, unlike the exporter's
  hundredth-area quantization.

Ang=0 Obl first substitutes a virtual mouth area99999.99 and derives coverage
`asin(sqrt(S1*pi)*fc/(.2*c))`, then solves the Obl quadratic for length. It
computes count/step, and may subsequently bisect a longer length until its mouth
tangent reaches .99*coverage (length-bracket width1e-5). **The already-computed
sampling step remains unchanged.** It restores the original S2 on return.
Returned `length` can therefore differ materially from sum of returned
`lengths`; downstream solvers must use the actual arrays.

The 665 new isolated calls cover eight finite profiles, both supported wavefront
states, radiation multipliers4/2/.5, integer-count boundaries, coarse-grid
selection, high-cutoff Obl override, Rad correction above/below1, and infinite
Obl including its second length search. Tolerance is2e-10 relative/absolute.
This establishes actual solver-node generation, independently of the40-point
exporter. It does not itself establish full-network or pressure/flow chart parity.
`sampled_horn_load` must receive these arrays, retaining original S1 as its
reference area and its own native factor2/scaling/rounding behavior.


## Material propagation preparation

`segment_material_propagation(frequency, airflow_resistivities, *, sound_speed,
density, density_si)` returns seven wavenumbers and seven characteristic
impedances corresponding to native array indices1..7. It reuses
`hornresp_losses.propagation_values`, with zero resistivity taking the explicit
lossless branch. Original0xC05FB0 executes through0xC0722F in fixture106;
84 new calls cover seven entries, three material vectors, four frequencies.
The overall enable flag is a caller responsibility: native leaves the arrays
unchanged if disabled. Partial filling placement is not implemented here.
See HANDOFF.md for static material bindings, qualification hash caveat, and
remaining integration work.

## GPT-6.1 Sol continuation: joined sampling and numeric filling

`joined-validation.json` retains **177 passing original-x86 chains** through
0x8A5E60 → 0x10BFFC0 → 0x10D73A0. These execute the full native sampler grids,
reverse load, fixed-angle mouth termination, S1 normalization, 12-place load
rounding, and distinct forward arrays in one process. The Python composition
uses `acoustic_profile_samples` and `sampled_horn_response`; the original starts
forward propagation at Q=1, P=rounded throat impedance. Tested: all eight
sampled profile families; Exp/Hyp variants; Ang4,2,.5; supported wavefront
states; Lec lip correction; and infinite Obl's preserved sampling step after
length changes. Frequencies are25,200,1500Hz. Comparison tolerance is2e-9;
this includes accumulated profile construction and propagation arithmetic.
It establishes acoustic sampler/load/forward composition, before driver or UI
binding. Run the focused test with:

```
python3 -m unittest discover -s tests -p test_profiles_acoustic.py -k joined_original -v
```

Private operation109 takes the operation105 packet, with input7 interpreted as
frequency instead of a selected node. Outputs are Zre,Zim,Qre,Qim,Pre,Pim,
count,mouth_area,returned_length,input_length. The private builder now removes
220 scoped SEH instructions; the two existing arithmetic-prefix stops remain.
No shared builder or shared oracle was changed.

`partial_filling_geometry(profile,first_area,second_area,L,native_tal)` restores
0xDF99B0's numeric split and selected volume before its final three-decimal
round. Returned values are boundary area, length array0x11888CC,
length array0x11888E8, and unrounded selected litres. Let
`selected_length=(100-abs(native_tal))*L/100`. For negative native Tal, evaluate
the Con/Exp/Par profile from first_area toward second_area at selected_length;
for nonnegative native Tal evaluate from second_area toward first_area instead.
The native length arrays are respectively selected_length and its complement
for negative Tal, and the complement followed by selected_length otherwise.
The volume integrates the selected endpoint portion with the native Con,
Exp or Par arithmetic, including Exp's equal-area fallback.

`material_segment_matrices(...,frequency,Fr,native_tal=0)` restores the joined
material law and the separate0x1165F30 reverse-load /0x11667F0 forward-state
paths. It returns **two matrices**, in that order. For the helper's explicit
argument convention, the reverse and forward paths place the stored lengths
in different positions; do not replace these with a generic single matrix.
Native Tal0 denotes full material. Fr0 or abs(nativeTal)=100 disables filling.
That enable guard is explicit in0xF39590, not inferred from a UI description.
Each active piece uses the existing recovered complex Con/Exp/Par matrix;
each air piece retains the separate real-wavenumber Exp/Par path. Par's material
path has a conical small-slope fallback that its air path does not have.

The filling test retains its complete360-case exploration plus63 split/volume
calls and five disabled/empty-filling checks. **It is not yet a passing new
qualification:** three Par numerical disagreements remain, and a fourth case
hits a native zero denominator that Python also raises as ZeroDivisionError.
The full packets, native and Python outputs, and reductions to original
complex Par matrices and Bessel arguments are retained in
`evidence/partial-filling-parabolic-failures.json`. The numerical disagreements
remain runnable in `test_joined_partial_material_propagation`; tolerances have
not been widened to conceal them. Root owns the shared complex-Bessel/matrix
investigation.

The native control-to-display conversion is visible in0xF0C290: nonzero entered
signed percent p becomes sign(p)*100-p, and zero becomes100. However, the
application caller's orientation of first_area/second_area when preparing the
split has not been bound. The numeric API therefore exposes `native_tal`
explicitly and makes no claim that supplying a UI Tal1 value directly is valid.
The help's compound horn2 reversal is not substituted for caller evidence.
Full application filling convenience and material propagation on sampled special
profiles remain unqualified; these procedures dispatch Con/Exp/Par only.

## Qualified normal serial Con/Exp filling binding

`normal_filled_segment_transfer(profile,S1,S2,L,frequency,Fr,*,tal_percent=100,
 sound_speed=34400,density=.001205,density_si=1.205)` returns one native2x2
matrix, suitable for `transform_impedance` and `propagate_pair`. Areas arecm²,
lengthcm, frequencyHz, Fr ismks rayls/m. The supported scope is a finite normal
serial Con or Exp segment. `tal_percent_to_native(p)` exposes its entry binding.
Inputs are integer entered percentages from-100 to100; fractional-input VB
rounding, general string parsing, Par and other profile bindings are rejected
or outside this API. Fr0 and enteredTal0 select the original lossless path.
Either signed100 selects full material.

The actual normal caller resolves the earlier mixed-direction ambiguity:

- frmSpeaker0xD7B130 receives the entered percentage. After its integer-input
  round, nonzero p stores `100*sign(p)-p`; zero stores100. Native stores the
  numeric text at0xD7B743. The dedicated test executes this original key handler
  with fixed, valid integer numeric-string helpers and captures the clear-input
  callback before unrelated UI work.
- frmSpeaker0xE761C0 at0xE762F3 calls private slot3504 (0xDF99B0), passing
  object+1424,+1432,+1568 as S1,S2,L for segment1. The fixture executes the actual
  preparation caller and returns control at its following segment2 call.
  S1 is also bound by the saved control metadata's hsbS1 getter948 and the
  object+1424 accesses in0xD4A000; the second area is object+1432.
- The complete normal-load caller0xDD2F30 executes its original four-entry Fr
  preparation and finite serial load. Its normal segment1 tail calls0x1165810
  with S1,S2,L in that order. Its inactive segment2–4 labels are L23/L34/L45.
- The normal forward branch of0xDD5830 uses0x11667F0 with the same S1,S2,L.
  The fixture then invokes that original forward helper from Q=1,P=throatZ.
  This proves the same matrix works for the recovered normal load and forward
  propagation. It does not run the complete driver/UI forward caller.
- The segment-enable guard is explicitly in frmSpeaker0xDA86D0: positive Fr,
  abs(nativeTal)!=100, and the relevant normal-mode branch enabled. The fixture
  fixes that ordinary finite mode and supplies the proven per-segment guard.

**Observed sign differs from the supplied help:** with S1=100,S2=1000,L=100,
entered+40 stores+60, boundaryarea527.7893276880823, air length60, and material
at the mouth for40cm. Entered-40 stores-60, boundaryarea347.7893276880822,
and material at the throat for40cm. This is the outcome of the original entry,
preparation and normal solver callers, rather than a placement inferred from
help. The API's `tal_percent` preserves this exact numeric entry convention.

`normal-filling-validation.json` records **two passing focused tests and12
original caller chains**, with every input/output and source/harness hashes.
The cases cover both signs, empty and full filling, Con and Exp, expanding and
contracting Con, plus Fr0. Tolerances are3e-11relative and2e-13absolute. A separate
physical-section regression confirms each material piece's actual end; the
propagated mouth P/Q also recovers the native mouth termination. Reproduce with:

```
python3 analysis/recovery/profiles/validate_normal_filling.py
```

Private operation110 inputs are
`[kind(Con0/Exp1),S1,S2,L,enteredTal,frequency,Fr,0,0,0,0,0]`.
Outputs are `[nativeTal,boundary,length11888CC,length11888E8,Zre,Zim,Qre,Qim,Pre,Pim]`.
The private build now has232 scoped SEH replacements; the existing prefix stops
and earlier fixtures remain. No shared root file or numerical helper was edited.
The earlier360-case mixed-direction Par investigation and its three numerical
failures remain intact and deferred. No historical grid was rerun for this gate.
Compound/reversed branches, general UI coercion and full Windows behavior remain
outside this focused qualification.

## Finite normal horn-load integration

`hornresp_topologies.HornFilling(airflow_resistivity_mks, tal_percent=100)`
retains the entered integer Tal convention above. `horn_load(...,
fillings=[HornFilling(10000, -40), None, ...])` supplies one entry per segment.
Only finite normal Con/Exp entries accept filling; unsupported profiles and
infinite continuation raise even when that entry would disable material.
`None` keeps the existing lossless segment dispatch, including other profiles.
The existing HornLoad junction impedances and pressure/flow states retain
losses without changing existing lossless calls. Density in SI is derived as
1000 times the supplied native density when preparing material propagation.

`filled-horns-validation.json` records four passing focused tests, zero skips,
and13 original operation110 chains, at3e-11relative/2e-13absolute. It includes
empty/full/both-sign filling, Fr0, contracting Con, equal-area Exp, and a mixed
serial Con/Exp/air-Cyl composition with an explicit terminal. Dissipation is
asserted across the two filled segments, with constant power across the air
segment. The existing two normal binding tests also pass. No deferred Par grid
was rerun or modified. Reproduce the integration check with:

```
python3 -m unittest discover -s tests -p test_filled_horns.py -v
```

Power reporting must distinguish the driver input from the finite mouth.
The saved main source `worker-3/010d8070.c` in
`analysis/vb6-current/pass-6/fresh-check-20261101T045317Z` writes global11877A4
as `Re(front_load)*(Sd*speed)^2` at lines4909–4916, before the forward
`10B3460` call at5004. The subsequent output branches at5050,5086,5385 and5483
consume that global; the saved `worker-2/010b3460.c` has no write to it.
This is static source evidence for the recovered main input-power reference,
not a new native qualification of the full filled driver/UI path. With filling,
that reference exceeds the transmitted mouth power. The latter is available as
`Re(Pmouth*conj(Qmouth))` from the actual mouth state; use consistent RMS units.
