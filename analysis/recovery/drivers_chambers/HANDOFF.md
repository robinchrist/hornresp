# Bounded thermal-rounding follow-up: evidence-only — 2026-11-01

Stopped at the explicitly authorized external-runtime boundary. No driver API,
test code, C fixture, binary or historical receipt changed in this follow-up.
New `thermal-rounding-runtime-boundary.asm/json` bind exact original bytes and
hashes to the recovered rtcRound target: Msvbvm60.dll initializer resolves
OLEAUT32 `VarRound` via GetProcAddress and stores it at0x7352fe5c. rtcRound's
ordinary numeric path delegates there. This goes beyond the prior unresolved
zero-pointer observation without inventing arithmetic semantics.

Original OLEAUT32.dll is absent from the supplied extracted/runtime trees.
Actual two-decimal tie/neighbor results cannot be established by the existing
prepared-value fixture or pre-round capture. No replacement runtime, Python
rounding implementation, fixture rebuild or extra grid was added. Public
thermal resistance remains the proven unrounded product; prepared Re/R0 is
still required by main_driver_network. Prior fractional-degree UI boundary
also remains explicit. The existing focused thermal tests were rerun directly:
3 tests passed /10 original-x86 pre-round calls; historical receipts preserved.

Root can integrate existing vented output against the unchanged private binary.
Resume rounding only with actual original VarRound evidence, using bounded ties,
adjacent binary values and normal Re/R0 samples. No original/DB writes or cleanup.

---

# Bounded normal-vented rear output complete — 2026-11-01

Completed the requested chamber→cylindrical-port mouth output and radiation
binding, then stopped. Root owns calculator integration; no further scope added.

New API in hornresp_chambers.py:
`vented_rear_output(frequency, driver_flow_m3_s, driver_load_cgs,
volume_litres, port_area_cm2, port_length_cm, port_added_length_cm=0,
depth_cm=0, lumped=True, leakage_resistance=0, ...)` → `(Qmouth_m3_s,Pmouth_Pa)`.
It composes the existing rear_chamber_output and cylinder propagation helpers.
Existing signatures and driver/chamber APIs are unchanged.

Focused `vented-validation.json/txt`: **2 tests /20 original-x86 calls,
complete=true**. Seven original main→normal-vented caller compositions cover
leakage positive/zero/negative bypass,zero port length,prepared added length,
lumped/distributed chambers. Four original pressure-block compositions cover
front-only,rear-only,combined and spaced reference pressure. Piston termination
and native rear-power conservation identities also pass.

Integration rules:
- Pass the same driver-side acoustic load, chamber geometry, leakage and selected
  effective length used for input loading. Added length is already prepared;
  zero when disabled. No radiation-length estimate is added a second time.
- Output Q/P use outward rear propagation with no rear-face sign inversion.
  Pass Qrear directly to combined_radiation_pressure; it uses phase(-i*Qrear).
- RMS mouth power is Re(Pmouth*conj(Qmouth)), no one-half factor, and equals
  native corrected rear power on these lossless paths. Count per-face powers
  by additional Ns*Np before reference pressure when relevant.
- Reference radiation pressure is distinct from complex local mouth pressure.

Private ops580/581 run actual0x10b3460 leakage/chamber/normal port continuation
and original0x10fca10, capturing its final move. README.md gives all boundaries
and initialized caller globals. Private binary is stable. Rebuilt once; no
historical suite or extra Cartesian grid ran. Existing thermal and24/7066 receipt
files were preserved; they do not claim current extended-tree qualification.

No PR/DBR/ABC expansion, shared-tool edits, original/DB writes or cleanup.
Topology agent owns TH/TH1 rear chamber coupling and made no chamber edits.

---

# Bounded thermal-preparation completion — 2026-11-01

Completed the single resumed deliverable and stopped without expanding scope.
New APIs in hornresp_drivers.py: `thermal_resistance_multiplier(T=None)` and
`thermal_driver_resistance(Re_or_R0, T=None)`. Existing signatures unchanged.

Focused proof: thermal-validation.json/txt, **3 tests /10 original-x86 calls,
complete=true**. No full historical suite was rerun. checkpoint-24-7066.json/txt
and validation.json/txt remain preserved as historical qualification.

Formula: `(1+.00393*(T-20)) + 6e-7*(T-20)**2`; None gives1. The resistance API
returns the actual **unrounded** thermal product, captured at original main
rtcRound entry for simple Re and advanced R0. Prepared two-decimal resistance
is still required by main_driver_network; automatic hot resistance beyond this
boundary remains unproved and was not guessed. Whole-degree temperature is the
safe public boundary because the preceding native UI formats temperature with
literal"0"; fractional-degree formatting ties were not recovered.

Native mode binding: enabled temperature sets1187a6c=-1, including exactly20°C;
disabled clears it. This preparation block clears maximum-output flag1188450.
Main entry uses nonzero1187a6c to bypass active-filter preparation. Helpers are
pure numeric calculations; root owns mode handling and calculator integration.

Private oracle rebuilt once for this continuation, then only focused tests ran.
Ops570/571, fixture boundary, equations and limitations are documented at the
end of README.md; raw original arithmetic is thermal-preparation.asm. Current
private fixture/binary is stable. No shared tools, chamber module or databases
were changed. No E-M/T-S tools or general VB rounding work was performed.

---

# Drivers/chambers Sol checkpoint — stopped at root request

Date: 2026-11-01. Root relayed the user's speed/usage concern and instructed no
new grids, rebuilds or investigation. Work stopped; this is the resume handoff.

## Completed and frozen

`validation.json` / `validation.txt` and frozen `checkpoint-24-7066.json/txt`:
**24 tests, 7,066 original-x86 calls, complete=true**, no failures/errors/skips.
Earlier checkpoints20/4858 and22/6106 are retained separately. Source, fixture,
binary and original EXE hashes are recorded in each receipt. The current gate
includes the root `hornresp_filters.py` source hash used by passive composition.
The manifest additionally binds the owned source/equation/raw-assembly files.
No shared tools, IDA databases, original binaries or unrelated files changed.

Completed additions since the historical handoff below:

- Main `0x10de729..0x10e122d` voltage prefix:2,560 calls across16 loss/filter/count
  combinations,five frequencies,eight prepared Re values andfour acoustic pairs.
- Main output grid:720 calls covering power,leakage,speed,peak excursion,current,
  terminal V,forced velocity/acceleration and supplied PR radiation fraction.
- Rear chamber output:432 calls through original0x10b6367 and actual cylinder
  propagation,covering leakage and lumped/distributed rear transport.
- Maximum-output limiter:1,248 main-prefix calls covering five candidate limits,
  independent enable flags,each dominant constraint,Nd36 count scaling,all-off
  1e99 sentinel and exact first-minimum tie selection.
- Passive ladder / Le Cleac'h main binding:960 main-prefix calls with original
  passive subcalls,full/bypassed/partial component sets andall16 flag combinations.
- Prior1,146 original-x86 component calls remain passing.

## APIs ready for root integration

`main_driver_network` preserves its existing arguments and appends:
`drive_mode`, `rear_radiation_fraction`, `drive_limits`, `passive_branches`,
`le_cleach_components`. All normal/forced/limited output fields are SI.
`MainDriverResponse` adds `limiting_constraint`, `branch_current_limits` and
`input_electrical_impedance` (native displayed passive Zi or normal system Z).

`DriveLimits(input_power, terminal_voltage, source_current, driver_power,
peak_displacement_mm, driver_count)` uses optional thresholds; None disables.
`driver_count` is the product of BOTH prior count stages, distinct from the
additional Ns/Np arguments. Limit ties select the first index1..5.

`rear_chamber_output(frequency, driver_flow_m3_s, driver_load_cgs,
volume_litres, depth_cm=0, lumped=True, leakage_resistance=0, ...)` returns
(flow m3/s, pressure Pa) at the port/PR throat. Propagate a port afterward; a
PR uses that throat flow directly. Its power fraction is
Re(PR piston load)/Re(PR mechanical-plus-radiation load), applied AFTER leakage
subtraction by main_driver_network.

Passive modes are mutually exclusive with each other and nonidentity active
filter_response; passive forced motion is explicitly rejected. Native passive
H includes Rg; main therefore divides by Zsystem without adding Rg again.
The passive calculation loads Zunit BEFORE additional Ns/Np scaling. Displayed
Zi is unscaled; native main current/power/V still represent the driver load,
not whole-network source current or passive resistor dissipation.

Ordinary forced modes preserve native display current/power referenced to branch
current even when Np>1. Maximum-output mode reports counted system current.
Original main advanced coil uses explicit divisions; zero Lp/K/Rp stays singular,
rather than A1feb0's independent zero-component adjustment.

## Fixture state and limits

Private fixture is stable. Rebuild ONLY when root confirms no combined gate:
`python analysis/recovery/drivers_chambers/build_native_oracle.py`.
Run owned gate: `python analysis/recovery/drivers_chambers/validate.py`.
These were last completed before this stop; no further tests/rebuilds planned.
`prepare_oracle.py` is a development refresh from shared tools; the saved private
C/builder are self-contained for reproducibility. README.md documents operation
ranges and original instruction boundaries. Native raw Q remains cm3/s in
receipts; main tests convert it to API m3/s before unchanged2e-12/2e-14 checks.

Re/R0 still require prepared two-decimal values. `prepared_round` admits only
exact already-prepared hundredths0..1000 and copies unchanged; it does NOT
implement real VB rounding. No full app/Wine/UI/coercion or thermal parity claim.
Cylinder poles retain the prior x87/libm limitation.

## Deferred thermal / rounding lead (read-only only)

Root canceled this next investigation before any implementation/native work.
Clean exports0083c030.c show thermal multiplier preparation around global1187a34,
using two numeric constants and terms in temperature minus20; coefficients and
operand order are not yet qualified.0083b450.c disables it by restoring one.
Do not infer a temperature coefficient from generic copper values.

The supplied `analysis/initial/extracted/Msvbvm60.dll` is available, SHA256
1b7f3f75584e1a2322981cf9e49c255fae244b2292fdb776ba0ead4f3d4a619e.
Its exported rtcRound is0x73502ffd (image base0x73420000). For an ordinary
numeric Variant it calls through pointer0x7352fe5c, which is zero in the disk
image and initialized at runtime. The wrapper alone does not establish actual
rounding semantics. No runtime DLL was mapped/executed; only read/disassembly.
System Wine oleaut32 exists but is not original Windows-runtime evidence.

Root owns calculator integration and shared docs/tests/tools. Topology Sol
qualified OD3 output polarity/cylinder differences; CH forward-output native
prefix remained separate pending work when last coordinated.

---

# Historical stopped-agent handoff (retained context)

# Driver/chamber recovery handoff — stopped at user request

Date: 2026-11-01. Original Hornresp 60.60 EXE SHA256:
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
No IDA databases or shared tools were modified by this agent.

## Completed checkpoint

Readable modules: `hornresp_drivers.py`, `hornresp_chambers.py`.

Completed driver APIs: mechanical_impedance, voice_coil_impedance,
driver_network, scale_driver_parameters, lossy_inductance_factor,
combined_radiation_pressure.

Completed chamber APIs: chamber_compliance, chamber_load,
cylindrical_port_load, sealed_chamber_load, passive_radiator_load,
port_end_corrections (before VB rounding), coupled_tap_loads,
lined_chamber_load, front_chamber_load, lined_chamber_parameters,
distributed_closed_chamber_load.

`validation.json` and `validation.txt` record **16 tests, 1146 original-x86
numeric invocations, all passed**, relative tolerance 2e-12 / absolute 2e-14.
This receipt was made BEFORE the final in-progress main driver extension below.
Its source/binary hashes are the exact earlier checkpoint, not the current
modified module/harness hashes. The individual call inputs and outputs remain
preserved in that receipt. No final full-suite run was performed after extension.

Checkpoint coverage:
- 312 driver calls: complete A1feb0 piston/port/chamber/driver/output and
  explicit arbitrary-load boundary, voltage/velocity/acceleration modes.
- 48 parameter-count/dual-coil scaling calls.
- 162 passive radiator calls.
- 30 pre-round port-correction calls.
- 192 tapped coupling block calls.
- 48 empirical Lossy Le multiplier calls.
- 108 distributed lined chamber calls.
- 90 distributed/lumped front chamber calls.
- 72 combined radiation pressure/cancellation/spacing calls.
- 54 lined geometry/resistance preparation calls.
- 30 distributed/lumped Unlined rear chamber calls.

Topology agent independently integrated and validated TH geometry and CH rear
geometry using full original prefixes. CH None rear mapping is CH/CH1=last
segment, CH2=last two serial segments, CH3=last segment in parallel with a
reversed closed third segment. That evidence belongs to topology recovery.

## In progress at stop: main driver arithmetic

`main_driver_network` and frozen `MainDriverResponse` were added to
hornresp_drivers.py. Private fixture ops140–155 were added, built, and run for
**one smoke only**, operation140. This was immediately before the parent's stop
message arrived; no further experiments were run after that message.

The synthetic frame enters original0x10de729, after acoustic loads are prepared,
and captures at numeric-copy returnPC0x10e122d, before horn propagation10b3460.
Original arithmetic executes throughout. Locals supplied:
- front load cgs: ebp-0xb0 / ebp-0x294
- rear load cgs: ebp-0x590 / ebp-0x1f0
- Sd SI: ebp-0x274
- empirical Bl multiplier: ebp-0x4b0
- inductance exponent1: ebp-0x3a0

Output ten doubles: Zm real/imag; system Ze real/imag; branch current real/imag;
Q real/imag **cm3/s**; electrical input power W; terminal voltage magnitude V.
Capture offsets: 0x4a0,0x3c0,0x450,0x4c0,0x2f0,0x264,0x1b0,0x3b0;
last two globals1187d18 and1187cf8.

Smoke input, outputs and Python response are saved in main-driver-smoke.json.
It used f100,Sd500,Mmd80,Cms.0003,Re6,Bl15,Rms2,Le.5,
Zfront=.01+.02i,Zrear=.004-.01i,V2.83,Rg.1 and no extra array/filter/loss flags.
All printed corresponding values agree to displayed floating precision.
This is **not a completed native grid**, and the additional count, filter,
complex-compliance and advanced-coil fixture variants remain untested.

Modes140–155 use bits of operation-140:
- bit0 complex compliance .0002
- bit1 advanced coil=(Re,.0003,.001,.03,20)
- bit2 additional array series2/parallel3
- bit3 filter magnitude.6/phase.4 radians and Bl multiplier.73

The `prepared_round` runtime stub accepts ONLY positive quarter-ohm values
<=1000, digits2, then copies unchanged. This is a deliberately restricted
prepared resistance boundary; it does not establish actual VB rtcRound parity.
The fixture supplies thermal multiplier1. Input layout remains the 12-value
arbitrary-load layout of ops104–107. No test method was added for140–155 yet.

The new readable function currently uses existing voice_coil_impedance for
advanced coil; review/test its zero-component behavior against original main
explicit divisions before claiming all-branch parity. Its voltage-drive path
excludes passive/Le Cleach network impedance transformation, forced motion,
thermal preparation and maximum-SPL limiting. It returns pressure-independent
mechanical/electrical/flow/power results.

## Important limitations and next steps

- Main0x10d8070 uses rtcRound(1187a34*Re,2), similarly advanced R0. A1feb0 does
  not establish those caller semantics. Use explicitly prepared resistance.
- Main additional array counts1187970/1187714 differ from the two earlier
  driver parameter scaling stages. New main API reflects this distinction;
  only the single-count smoke is checked so far.
- Actual filter binding uses amplitude11889a8/phase11889e0; filter functions
  were recovered by parent. Test new bit3 main prefix before composition.
- Lined/Unlined tangent poles have x87/libm divergence. Original exactly-zero
  tangent substitutes1e-36. Regular grids pass unchanged tolerance; parity at
  exact mathematical poles is explicitly NOT claimed.
- Lined setup Fr display unit is not inferred; arithmetic retains Fr/1000.
- Port extra correction API returns pre-round value; VB rounding unverified.
- No full application/Wine, UI coercion/formatting, thermal model, maximum-SPL
  limiter, full array radiation, or complete all-mode composition claim.
- E-M/T-S calculators5cfda0/5d1130 remain static notes/investigative assembly.

On resumption: inspect current hashes and this handoff; add a focused native
main-driver grid to tests/test_drivers_native.py, cover140–155 against the new
API with nonsingular loads and prepared quarter-ohm resistances, inspect any
main-caller differences, then regenerate validation receipt/manifest and let
parent integrate current/flow/filter/count binding. Do not silently treat the
older1146-call receipt as covering the new main implementation.

## Files owned/changed

- hornresp_drivers.py
- hornresp_chambers.py
- tests/test_drivers_native.py
- tests/test_chambers.py
- analysis/recovery/drivers_chambers/** including private harness/build files,
  native artifacts, raw disassemblies, README equations, validation receipt,
  main-driver-smoke.json, HANDOFF.md, and manifest.json.

Rebuild saved private snapshot:
`python analysis/recovery/drivers_chambers/build_native_oracle.py`.
Run completed component tests/record calls:
`python analysis/recovery/drivers_chambers/validate.py`.
These commands were NOT rerun after the stop. prepare_oracle.py refreshes from
shared tools and is a development step; saved private snapshot is sufficient
for reproducibility. Never rebuild shared native binaries concurrently.
