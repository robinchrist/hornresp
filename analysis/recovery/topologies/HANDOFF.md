# TH/TH1 front expansion completion — 2026-11-01

Current front-expansion API and exact original guard/coupling evidence:
[th-front-expansion.md](th-front-expansion.md). Keywordfront_expansion is an
optional NativeHornSegment appended after chamber and neck. It requires both
front components active, Con/Exp/Par throat=Ap1, Cyl own area=Ap2, and no rear
geometry because native shaped mode disables its rear path. Root must apply
the returned coupled load/ratios once, with no second chamber transform.

Original setup guard is executed, not substituted: six independent zero-field
bypasses plus caption/profile gates are checked. Twelve nominal profile/layout
cases and retained TH regressions pass. Named focused receipt:
validation-th-front-expansion.json,10 tests/109 native calls. Seven added
specialized count-limit phase cases confirm source reference uses systemcurrent
in maximum-output branches. Previous named receipts remain historical and
unchanged. Topology fixture/API are stable; root owns calculator integration.

The following source-option and prior checkpoints remain for provenance.

---

# Specialized source option and phase continuation — 2026-11-01

Current evidence is [specialized-source-options.md](specialized-source-options.md).
New source options close PH/OD3 forced, five maximum-output constraints and both
passive filters using existing main_driver_network. OD3 has distinct early mouth
and final driver planes; counts change FINAL driver Q while early mouth states
stay fixed. The former unchanged-count observation was an early capture only.
OD3 combined correlation reads signed mouth FLOW phases, not local pressures;
root must pass Q fields to ripole_radiation_pressure. Full original pressure/phase
continuations qualify this corrected binding. General main rear-only phase uses
negative outward rear Q for current open-main paths; OD3 rear remains signed+.

New named receipt: validation-specialized-source-options.json,7 tests/143 native
calls, no failures/errors/skips. The previous validation-options-source.json and
all historical receipts remain unchanged. See the new evidence record for exact
packets/flags/captures and bounded scope. Subsequent paragraphs are historical.

---

# Existing topology options and source continuation — 2026-11-01

Ready for root integration. Owned implementation/tests/private fixture are
stable; no additional oracle rebuild is planned. Full API, source/global/control
bindings, native packet formats, equations, capture boundaries and remaining
limits are in [options-source-boundary.md](options-source-boundary.md).

Delivered:

- TH/TH1 rear_duct_area_cm2/rear_duct_length_cm. Rear order duct then chamber;
  whole rear path bypasses when Vrc*Lrc=0. Front remains chamber then duct.
- SH optional stub_neck NativeHornSegment; Con/Exp/Par/Cyl. Shaped neck mouth
  must match the stub entered throat. None maps inactive/zero geometry bypass.
- CH front chamber, front_neck and rear chamber parameters. Both chambers must
  share lumped/distributed selection if active. Only CH accepts shaped necks;
  CH1/CH2/CH3 force Cyl. Native Vtc*Atc=0 bypasses both front chamber and neck.
  New front_path_flow_fraction/rear_path_flow_fraction scale original paths;
  root must apply once and skip the generic second front-chamber transform.
- PH original source/driver continuation190–193 matches main_driver_network
  for voltage drive, advanced coil, empirical Lossy Le, complex compliance,
  prepared filter transfer, extra series2/parallel3 and infinite continuation.
- OD3 original source1134990 restored at operation210. Unit-count voltage
  source/driver/mouth outputs match existing main driver for the five bounded
  coil/compliance/filter branches. Extra counts do NOT affect native OD3 Q,
  so nonunit additional OD3 count scaling must be rejected pending exact display
  semantics. No duplicate specialized source implementation was needed.

Focused validation:11 tests/124 original calls, no failures/errors/skips;
91 new branch cases plus33 retained TH chamber/duct regressions. Named receipt:
`validation-options-source.json`; latest focused copy: `validation-focused.json`.
Exact80-byte outputs and original/pass6/Python/fixture/binary hashes are recorded.
No Cartesian grid expansion or full historical suite rerun. Older receipts
remain preserved and should not be described as current whole-tree gates.

Original acoustic/source/driver arithmetic runs in new PH/OD3 operations.
Prepared filter transfers are supplied across an explicit filter boundary;
quarter-ohm prepared resistance inputs make the narrow rounding stub an identity.
Actual VB6/OLEAUT rounding, source-dependent thermal preparation, forced modes,
limits/passive filters, later SPL/charts/UI, and unknown combined options are
not newly qualified. TH shape1187cda has different prepared geometry semantics
and remains excluded. No original EXE/database writes, cleanup or Wine.

Root owns hornresp.py/tests/test_calculator*.py and shared docs/combined gate.
The following sections are historical checkpoints.

---

# Bounded TH distributed rear chamber — 2026-11-01

Ready for root integration; this bounded capability ends here.

`tapped_horn_load` adds keyword-only `rear_chamber_volume_litres=0` and
`rear_chamber_depth_cm=0`. The native rear cylinder has depth Lrc and area
1000*Vrc/Lrc. Either zero input bypasses it. API inputs must be finite and
nonnegative. Prepared native global1187AB8 is cm³; original setup converts
the litre UI input before calculating1187100=preparedVolume/Lrc.

Rear orientation is SECOND HORN ENTRY toward REAR DRIVER FACE. For unit Q:
`[Qinter-Qmouth,Pinter]*R=[1,-Zsecond_face]` and
`Qmouth=Pinter/Zdownstream`. The API now computes its mouth ratio from this
pressure; -Zsecond/Zdownstream and Qinter-1 only work with identity rear path.
Returned driver Z remains the sum of coupled face loads. Root must bind an
explicit distributed rear depth, not append an independent sealed/lumped
load using the current RearChamber convenience API.

Focused gate passed6 tests /33 original calls in0.307s:

```
python3 analysis/recovery/topologies/validate.py TopologyInvariants TopologyNativeTests.test_tapped_distributed_front_chamber_prefix TopologyNativeTests.test_tapped_front_duct_chamber_order_and_bypasses TopologyNativeTests.test_tapped_distributed_rear_chamber_and_front_composition
```

Current source/binary/input/output receipt: `validation-focused.json`.
Preserved earlier front-duct21-call receipt: `validation-th-front-duct.json`.
Older chamber-only and18/4605 historical receipts remain unchanged. Native
operations133/134/135 capture original0x10e4180 through0x10e8f76 for TH3,
TH4 and TH1. Twelve new cases cover nominal/both zero bypasses/front+rear
composition; retained front checks supply21 calls. The focused run was
repeated after correcting prepared-volume fixture units; outputs unchanged.
No Cartesian grids or full historical suite were run.

Remaining separately: rear duct/port, shape flag1187cda, leakage/lumped
alternatives, and later original source/driver/SPL/UI execution. No shared
files edited. Root owns calculator integration and validation.

---

# Bounded TH front duct capability — 2026-11-01

Ready for root integration; this bounded task ends here.

`tapped_horn_load` adds `front_duct_area_cm2=0` and
`front_duct_length_cm=0`, both keyword-only, finite and nonnegative. With an
active front chamber, its native path matrix is CHAMBER * DUCT. Duct area
or length0 bypasses only the duct; Vtc or Atc0 bypasses the whole front path,
including an otherwise nonzero duct. Duct geometry is native field29 area
and field32 entered length, copied directly by0x79a390.0x10e4180 adds no
radiation or extra port/end correction. Root must not add the rear-port
correction or apply another front-chamber transform to returned driver Z.

Focused gate:

```
python3 analysis/recovery/topologies/build_native.py
python3 analysis/recovery/topologies/validate.py TopologyInvariants TopologyNativeTests.test_tapped_distributed_front_chamber_prefix TopologyNativeTests.test_tapped_front_duct_chamber_order_and_bypasses
```

Passed5 tests /21 original calls in0.279s, no errors/failures/skips. New
operations126/127/128 cover TH3/TH4/TH1, taking Vtc/Atc/Aduct/Lduct/f and
executing the original entry through0x10e8f76. Twelve cases cover nominal
chamber+duct order, each duct zero-product bypass and whole-path Vtc0 bypass.
Nine previous chamber calls remain in the focused regression.

Current source-bound receipt: `validation-focused.json`. Prior chamber
receipt preserved as `validation-th-front-chamber.json`. Historical18/4605
receipts remain unchanged. No full historical suite or extra grids rerun.

Rear chamber/rear duct, special shape flag1187cda, and later original
source/driver/SPL/UI execution remain separate. No shared files edited.
Root owns calculator integration and its tests. See equations.md for exact
native global/call bindings and the matrix/state equations.

---

# Bounded TH front-chamber capability — 2026-11-01

Ready for root integration; this bounded task ends here.

API: `tapped_horn_load(..., front_chamber_volume_cm3=Vtc,
front_chamber_area_cm2=Atc)` supports a distributed cylindrical front chamber
for TH with3/4 segments and TH1 with4. Zero Vtc OR Atc bypasses it exactly.
Both arguments are keyword-only; defaults preserve existing callers. Root
must reject rear chambers and lumped front options for this branch, pass
Vtc/Atc into the topology, and avoid applying the chamber a second time.
Returned driver Z and mouth ratios already contain the coupled front path.

Focused verification:

```
python3 analysis/recovery/topologies/build_native.py
python3 analysis/recovery/topologies/validate.py TopologyInvariants TopologyNativeTests.test_tapped_distributed_front_chamber_prefix
```

Passed4 tests /9 original-x86 calls, no failures/errors/skips. Native123/124/125
execute original TH3/TH4/TH1 through0x10e8f76 with Vtc800/Atc160 nominal and
Vtc0/Atc0 boundary cases. Full source/binary/input/output receipt is
`validation-focused.json`. The earlier18/4605 full receipt is unchanged in
`validation.json` and copied as `validation-checkpoint-18-4605.json`; its hashes
are historical after this change. No full historical suite was rerun.

The native prefix compares both face loads and inter-entry P/Q. Later native
source/driver/SPL/UI paths and optional rear chamber or ducts remain open.
The driver agent confirmed the component binding; no shared/agent-owned
files were changed. Root owns calculator integration and its tests.

---

# Final Sol checkpoint — stopped at root request, 2026-11-01

No further investigation, fixture rebuild or expanded grid will be started.
The already-running independent loop profile/Cyl grid had completed when
polled after the stop message:18 tests,4605 original calls, all passed.
`validation.json` was automatically refreshed by that completed run and is
current for its source/binary hashes. The earlier17/3069 checkpoint described
below is historical; the public numerical APIs did not change after it.

Completed last extension: native PH selectors independently vary main profile
Con/Exp/Par and both auxiliary captions Con/Exp/Par/Cyl. Existing selector0/1/2
retains identical profiles. For independent captions use
`selector=mainId+3*(1+firstLoopId+4*lastLoopId)` (loopId0..3, Cyl=3).
Both operations160–163 and170–173 accept this selector.768 extra load cases
and768 extra mouth continuations passed. Cyl first loop piece is areaS28;
second is areaS29; Cyl last loop piece is areaS30, preserving the native area
substitutions even when these entered areas differ. All three pieces can
therefore be supplied explicitly to the existing Python PH API.

Stable integration APIs are `sampled_horn_response`, `ripole_horn_load`,
`ripole_radiation_pressure`, `compound_horn_load`, and `paraflex_horn_load`.
The root has exact packet layouts and normalization. PH mouth output/power
uses its explicit native reference fields: infinite PH skips main segment4
forward propagation, unlike generic horn_load's finite reference-plane state.
OD3 combined phase uses signed mouth PRESSURE, not flow; front=second,
rear=first. Dedicated helper preserves the absence of the generic equality
cancellation sentinel.

Unfinished: multiple entry, optional TH/SH/CH chamber/duct/neck paths, complete
caller sampled/loss routing, and full PH driver/output/options/Windows app
parity. Parent owns integration and shared files; no shared files changed.
No cleanup, original-PE changes or sealed database access occurred.

---

# Active PH and OD3 output checkpoint — 2026-11-01

Current detailed validation.json:17 tests,3069 original calls, no errors,
failures or skips. This supersedes earlier checkpoint counts below.

- `ripole_radiation_pressure` implements the dedicated OD3 combined output
  formula using signed cylinder PRESSURE phasors. First mouth=rear,
  second=front. The ordinary combined helper uses different sign/sentinel
  semantics and must not be substituted. Native op142 separately validates
  this original block in450 cases. Packet and equation details are in
  equations.md. The root has the stable API and packet layouts.
- `paraflex_horn_load(mainSegments4, loopSegments3, f, mode="PH1", space=2,
  c=34400, rho=.001205, infinite=False)` now supplies PH1–PH4 driver/face
  loads and explicit normalized mouth Q/P plus entry-flow fraction.
  Loop piece orientation is native fields28→derivedDriverArea→29→30,
  lengths31/32/33. The first two pieces must be derived from the same native
  profile split. See equations.md for Con/Exp/Par interpolation.
- PH native operations160–163 qualify720 load cases;170–173 qualify700
  successful-domain unit-driver mouth continuations. Contracting infinite
  Par returns native NaNs and raises Python ValueError (20 checked cases).
  Infinite PH reports the input of main segment4, skipping its forward
  matrix; explicit mouth fields retain this native convention.
- PH continuation helpers inject1e-6 m³/s Q then let the original scale to
  unit cgs Q, bypassing only driver/source physics by a documented return-PC
  intervention. They do not qualify full PH driver/UI/SPL/options.
- PH loops with Cyl or independently mixed loop/main profiles, optional TH
  chambers/ducts, SH necks, CH chambers/ducts/forward prefix and multiple entry
  remain open. Root owns calculator integration. No shared files edited.

---

# Active Sol replacement checkpoint — 2026-11-01

Work resumed by the requested GPT-6.1 Sol replacement. The earlier stop
checkpoint below is historical and has been superseded for sampled/OD3 APIs
and validation receipts.

New APIs/qualification:

- `sampled_horn_response(reverseAreas, reverseLengths, forwardAreas,
  forwardLengths, f, referenceS1, c=34400, rho=.001205)` returns
  `SampledHornResponse` with rounded/rescaled throat load and normalized
  forward Q/P states including the initial state. Length arguments omit native
  index0; caller supplies the profile sampler lengths[1:]. Reverse and forward
  grid sizes must match. Native operation106 supplies different arrays;
  36 cases passed.
- `RipoleHornLoad` now exposes signed
  `first_mouth_volume_velocity_ratio`,
  `first_mouth_pressure_per_driver_volume_velocity`, and analogous second
  mouth fields. Original OD3 uses cylinders for propagation at segment1 throat
  area and segment4 mouth area, preserving conical loading. Do not take mouth
  states from the conical `*_radiating_path` objects. Native operation141
  captures P1/Q1/P2/Q2 and driver Q through0x1169aff,45 cases passed.
- Private operation141 uses the same geometry packet as140. At the existing
  load-capture hook0x1168ecb it sets source voltage=Za+Zb and series source
  impedance=0 to make original driver Q=1. Source-preparation remains bypassed;
  later charts, source physics and normalization are outside the prefix.
- Detailed `validation.json` is now current:15 tests,1199 original-x86 calls,
  zero errors/failures/skips. It hashes source/tests, both private C files,
  build/validation scripts, original PE, image/helpers/executables and patch
  receipts. `handoff-sha256.json` below remains the old historical stop hash
  list; use validation.json for the current tested numerical checkpoint.

Next: PH1–4 dedicated solvers and options; CH output prefixes and chamber/duct
options; multiple-entry; native caller sampling/loss routing. Root owns public
calculator integration and will use the stable sampled/OD3 APIs above.

---

# Topology handoff — user-requested stop, 2026-11-01

New investigation and implementation stopped at the user's request. No PH
experiments were started. All current source, tests, private binaries and
notes are preserved. No original executable or sealed IDA database was changed.

## Completed callable APIs

`hornresp_topologies.py` provides:

- `NativeHornSegment`: native cm²/cm geometry, analytic Con/Exp/Par/Bes/Hyp/Cyl.
- `segment_transfer`, `lossless_hyperbolic_transfer`,
  `infinite_hyperbolic_impedance`: native matrices/load, including cutoff branches.
- `horn_load`: serial finite/infinite loading and forward [Q,P] states.
- `sampled_horn_load`: supplied reverse samples, fixed factor2 mouth load,
  area0/referenceS1 rescale, separate twelve-place component rounding.
- `offset_horn_load`: OD/OD1/OD2 with reverse closed branch and mouth branch.
- `tapped_horn_load`: TH/TH1 coupled faces, no chamber/duct matrices; returns
  summed driver load, face loads and normalized branch/inter-entry states.
- `stubbed_horn_load`: SH1–4 direct closed stub; returned main states are after
  branch-flow subtraction at the selected attachment.
- `ripole_horn_load`: OD3 two independent opposite-face parallel networks;
  loads and branch entry-flow fractions only are native-qualified.
- `compound_horn_load`: CH/CH1/CH2/CH3, four entered segments, rear type None,
  no front/rear chambers or ducts. Returns front/rear/summed impedances and paths.

Units, normalization, native fields, matrix convention, equations and limits
are in `equations.md`. Mode-by-mode status is in `coverage.csv`. The parent
owns `hornresp.py` integration and its tests; these were not edited here.

## Passing validation and exact receipt limits

The last completed command was:

```sh
python3 -m unittest discover -s tests -p test_topologies.py
```

It passed **13 tests in 11.602 seconds**. This run includes expanded CH grids
for Con/Exp/Par (540 native prefix executions), OD3 (45), and the previous
533-call grids. The deterministic test loops therefore specify1118 native
executions, but that final command did not serialize per-call records.

The existing detailed **`validation.json` is an older checkpoint:11 tests,
533 native calls, zero errors/failures/skips**. It predates OD3 and CH and its
source hashes consequently do not match the final source. Do not label it the
final full receipt. Regenerating it was deliberately left for resume because
the stop instruction prohibited further experiments. The current source and
artifact hashes are saved separately in `handoff-sha256.json`.

Reproduction after resume:

```sh
python3 analysis/recovery/topologies/build_native.py
python3 analysis/recovery/topologies/validate.py
```

The private oracle remains runnable. It executes original x86 arithmetic with
narrow numeric VB6 helpers and immutable numeric input controls. It does not
qualify Windows startup, full COM/UI, parsing, charts, physical behavior or VB6
rounding ties. Native Par Bessel approximation determinant errors are preserved.

## Native operations and packet layouts

All operations consume the private `<I12d` binary request and return10 doubles.
See `tests/test_topologies.py` for complete executable packets.

- 100/101/102: Hyp matrix/load/forward from `0x10fb840/270/560`.
- 103/104: full sampled load/forward loops `0x10bffc0/0x10d73a0`, one-to-three
  supplied pieces. Both use the same sample arrays in the current fixture.
- 105: infinite Hyp `0x10c70c0`.
- 110: complete three-piece `0x10c0d20`; mode0/1/2 serial/OD/OD1,
  Con/Exp/Par, finite or native space0 infinite.
- 111: four-piece Con dispatcher; modes0/1/2/3 serial/OD/OD1/OD2.
- 120/121/122: original TH3/TH4/TH1 entry0x10e4180 through0x10e8f76.
  Captures z1,z2,P,Q in the first8 output doubles.
- 130/131/132: SH Con/Exp/Par: `[SHnumber,areas4,lengths3,f,stubS1,stubS2,stubL]`.
  Spacefactor2 fixed; absent main lengths padded0. First output pair driverZ.
- 140: OD3: `[0,areas5,lengths4,f,space]`. Captures Za,Zb,ZradA,ZradB.
  It executes0x1167630 through0x1168ecb. Driver-source preparation0x1134990
  is bypassed before its unused outputs; patch is explicit in
  `native/od3-source-bypass.json`. Adjacent areas are shared in this fixture;
  the Python API permits independent entered end areas.
- 150–153: CH/CH1/CH2/CH3:
  `[profile_id,areas5,lengths4,f,space]`, profile0=Con,1=Exp,2=Par.
  Executes full0x10c0d20 then0x10d8070 through0x10de729. First output pair
  frontZ, second pair rearZ. This profile selector in input0 was added after
  the initial parent message describing it as0-only.

CH prefix uses rear string0x457efc at global11878dc, zero front Vtc/Atc,
zero filter/loss options. Captured frame offsets are front0xb0/0x294,
rear0x590/0x1f0. OD3 captures0x4f0/0x80,0x304/0x5f0,0x314/0x600,0x284/0x580.
TH captures0xe0/0x3f4,0x860/0x2d0,0xa0/0x810,0x130/0x890. The numeric copy
helper stops only at the selected original return-PC, after the store.

## Work in progress / next steps

1. Regenerate detailed validation receipt; parent can integrate CH and OD3
   electrical/mechanical loading using the stable APIs above.
2. OD3 mouth-output binding remains unqualified. Original0x1167630 loads with
   conical routines but later propagates with cylinders using first/fourth
   mouth areas. Do not substitute Python conical path mouth states and call
   them original OD3 output parity. First-face physical pressure has negative
   driver-Q polarity, second positive. Coherent mouth-pressure combination is
   also not yet reconstructed.
3. Sampled forward binding: profile agent's `acoustic_profile_samples` now
   supplies true8360/8364 reverse arrays and8358/835c forward arrays. The latter
   were initially called `display_*`, but are acoustic forward samples, not
   the40point plot exporter. Forward area0=S1 and lengths are unmodified axial
   steps; reverse samples include angle/wavefront correction. Native0x10d73a0
   uses8358/835c with count11872d0. The native input load rescales reverseZ by
   reversearea0/S1 and rounds12 places. Caller0x10d8070 passes physicaldriverQ
   converted to cm³/s and cgs frontZ to0x10b3460; entry initializes Q and P=QZ.
   Remaining: finish checking the single-profile caller branch and add an
   explicit different-array response API/native fixture. No such API was added.
4. PH1–4 and multiple entry remain unimplemented. Authoritative0x116e580
   dispatcher: word118841e→1167630 OD3; dword11876b8>0 orword11871b4→1135b80
   multiple driver/entry; dword1188428→10e4180 TH/TH1; word1187cee then selector
   dword1188420=1/2/3/4→1140b20/1149590/1151c20/115ac70. Otherwise frontload
   10c0d20 then driver10d8070. This establishes mode inventory only.
5. Optional SH neck11870c0/1187534, TH chamber/duct matrices, CH front/rear
   chamber options and variable segment counts, distributed loss integration,
   infinite special-profile routing, and exact VB decimal ties remain open.

## Source and changed files

Native pseudocode: `analysis/vb6-current/pass-6/fresh-check-20261101T045317Z/worker-*`.
Core functions used:10c0d20,10b3460,10bffc0,10d73a0,10d8070,10e4180,
112e990,11308b0,1166650,1167630,116e580 and segment/radiation callees.
Original PE SHA-256:
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
Sealed Hornresp.i64 was never opened.

Owned additions/changes:

- `hornresp_topologies.py`, `tests/test_topologies.py`.
- `analysis/recovery/topologies/README.md`, `equations.md`, `coverage.csv`,
  `HANDOFF.md`, `handoff-sha256.json`.
- Private `native_oracle.c`, `native_oracle_host.c`, `build_native.py`,
  `validate.py`, detailed older `validation.json`, and built `native/*`.

The private host now emits helper failure diagnostics on stderr. These are
fixture diagnostics only. No shared harness, existing baseline module,
parent integration file, user artifact, original PE or IDA database was edited.
