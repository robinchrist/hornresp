# Completed partial-recovery batch — 2026-11-01

User scope: finish already-partially-recovered points using GPT-6.1 Sol high
subagents. Do not start items from the wholly missing list. Root owns shared
calculator wiring and integration. Notify the user whenever a tracked point
changes status. This batch is complete; the full application is not.

## Final validation

`python tools/validate_native.py` passed **221 tests / 20,749 original-x86 calls**,
with zero failures, errors or skips in 220.012 seconds. All 45 calculator tests
passed. All 136 source/artifact hashes in the receipt match the completed tree.

- Current receipt: `analysis/native-oracle/validation.json`.
- Preserved final receipt: `validation-checkpoint-c36e14186872.json`.
- Preserved final report: `test-report-checkpoint-c80f95c95e39.txt`.
- Earlier 188-test checkpoint: `validation-checkpoint-1ede86bdf9aa.json`.
- Earlier 147-test/three-failure checkpoint: `validation-checkpoint-5ffb9db519a6.json`.

The checkpoint/report paths above are under `analysis/native-oracle/`.
The 188-test checkpoint predates corrected OD3 binding and completed runtime
integration. Historical receipts retain their original hashes and scope; do not
expect their old source hashes to describe the current tree. The prior root
manifest is preserved as `analysis/SHA256-checkpoint-8a4b1cbbab07.json`.

## Completed recovery and public wiring

- Driver counts, forced velocity/acceleration, maximum-output constraints and
  both passive filter networks, including Le Cleac'h calculator tests.
- TH/TH1 front/rear chambers and ducts plus guarded front expansion; SH necks;
  CH chamber/neck branches and both flow fractions; PH/OD3 source options.
- Finite normal Con/Exp/Par filling. All three retained Par disagreements are
  resolved without changing tolerances or dropping cases.
- Normal distributed sealed/vented and sealed lined rear chambers; passive
  radiators with native face pressure and radiation-resistance power fraction.
- Actual R8 rounding, numeric fractional-temperature preparation, thermal Re/R0
  preparation, optional port correction and complete rounded E-M/T-S conversions.
- Native frequency sweeps, all supported drive references, front/rear/combined
  phase, group delay, first-column cleanup, fixed unwrap, extrapolated/excess
  phase and time-offset selection.

Public API, units, restrictions and examples: `analysis/recovery/calculator.md`.
Root integrated the changes. Sol 6.1 high agents `topology_options`,
`phase_directivity` and `losses_finish` have completed. Final read-only integration
review found no confirmed bug or missing guard; temperature preparation was
separately checked and included in the final combined gate. No agents or tests
remain active. No new numerical work is required for this batch.

## Important recovered behavior and evidence boundaries

OD3 uses unit-count voltage drive for early mouth states, then requested source
options for later driver motion/current/powers. Combined output uses signed
mouth flows, not the formerly mislabeled pressures. MainDriverResponse exposes
actual `drive_reference` and loaded `filter_response`; forced/limited source
references preserve original current/count conventions.

TH front expansion uses chamber * duct * shape and disables the rear path.
Original Par determinant `1.0000000014933277` is preserved exactly; tests compare
original forward propagation rather than imposing exact power conservation.
Filling absorption and PR mechanical dissipation retain native output conventions.

Six KB924053 OLEAUT32 variants and actual VB rtcRound qualify scaled-binary64
rounding under nearest/53-bit setup. Scientific Cms and literal0 temperature
formatting are qualified specifically against OLEAUT 2.40.4531.0 with prepared
enUS/deDE numeric locale, heap/BSTR/TLS services. The formatter's 15-significant-
digit canonicalization and HALF_UP result differ from rtcRound's scaled-even
rule. Full inverse conversion computes Qts from rounded Qes/Qms and leaves the
final recomputed Mms array field unrounded.

Runtime evidence: `analysis/runtime/kb924053/` and
`analysis/recovery/runtime-{rounding,formatting,phase}/`. The supplied installer
was extracted, never installed. Wine/VBDEC was not relaunched. Supplied DLL
versions are candidates, not proof of the unknown original host's installed DLL.
Wine reference commit 0c738d900a8daccf2c5460972033766d34d59aed adds VT_DECIMAL;
the linked 2528aff26208257fdbf980666a4f0e66d47563ce VT_R8 implementation uses
rounding that must not replace the recovered scaled-even behavior.

## Still needs recovery work — broader scope, excluded from this batch

- Complete direct-radiator/open-baffle selection and remaining enclosure modes.
- Design, alignment, sizing and optimisation tools.
- Impulse response, spectrogram and broader time-domain workflows.
- Full polar-map, beam-width and wavefront tools.
- Remaining geometry/export, room-gain, record-format and UI behavior.

This list summarizes broader unfinished areas, not a claim that every component
inside them is absent. The old broad `coverage.csv` rows are an initial inventory;
more specific completed rows and current calculator documentation take precedence.
Do not restart these areas under the user's existing partial-only instruction.

## Still needs wiring — outside the completed calculator batch

- Automatic piston/directivity selection: helpers are explicit; the full
  direct-radiator modes are a dependency.
- Complete active/EQ parameter-to-calculator workflow: current calculator accepts
  the prepared complex filter response.
- Application UI, records and chart/export workflows.

There are no remaining wiring tasks within the agreed integration batch.
These broader items are not all ready for wiring without further recovery.

## Preservation and resume boundary

No usable Git repository. Preserve all original, historical and parallel work;
no cleanup/reset/deletion. The final root manifest is `analysis/SHA256.json`.
Original EXE SHA256:
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
Sealed pass6 IDB SHA256:
`66ca4ec4af21ae1b6f7397af2babccd0ad040c04f868fed408e4e242e3517bb4`.
Supplied KB924053 installer SHA256:
`a370f98c5c508a4c0f95ad1b881c41f6bbf6022b46ba1abbc20769052babaab7`.

Validation executes isolated original code and composed numerical paths. It does
not establish Windows startup, arbitrary locale/UI coercion, chart exports or
whole-application parity. Broader subsystems require a new scope instruction.
The immediately preceding in-progress handoff is preserved beside this file as
`ROOT-HANDOFF-pre-final-20261101.md`; sections below are historical.

---

# Historical checkpoint (superseded by active continuation above)

# Current integrated continuation checkpoint — 2026-11-01

Resumed with three GPT-6.1 Sol high agents. All three completed their bounded
work; no agents or tests remain running. Root integrated their results.
The objective is still full readable Hornresp60.60 reconstruction; this is a
completed integration batch, not a claim of full application parity.

## New public calculator paths

- TH/TH1: `DistributedRearChamber(volume_litres, depth_cm)` via rear_chamber,
  plus `FrontDuct(area_cm2, length_cm)` via front_duct. Native coupled face sum
  goes into driver mechanics exactly once; independent rear_impedance stays0.
  Front path is chamber then duct; inactive chamber bypasses the entire path.
  Rear volume0 or depth0 bypasses its cylinder. Lumped RearChamber is rejected
  for TH; distributed rear convenience is TH-only. Rear ducts remain open.
- Normal finite analytic Con/Exp: `fillings=[HornFilling(Fr,Tal), None, ...]`,
  one entry per segment. Fr uses mks rayls/m; entered Tal is integer[-100,100].
  Positive fills from mouth, negative from throat, zero empty, either signed100
  full. Correct pair1165810/11667F0 is used. Unsupported profiles, sampled horns,
  infinite filling and other topology filling are rejected.
- Normal vented RearChamber: rear/combined radiation including spacing, with
  complex rear port-mouth Q/P in SI RMS units. Same geometry, prepared added
  length and leakage are used for load/output. Outward rear flow is passed
  directly to the combined helper; no extra sign or length correction.

Power convention: main0x10d8070 writes11877a4 from real front input load times
squared driver flow BEFORE mouth propagation. With filling, native main
reference SPL therefore includes absorbed power. Calculator preserves this
static-source-bound convention; transmitted mouth power is Re(P*conj(Q)).
Acoustic caller plus injected main-driver composition is native qualified,
not an uninterrupted filled application run. Do not relabel reference SPL
as loss-corrected emitted power or silently replace it with mouth power.

## Current combined validation

`python tools/validate_native.py` completed once:147 tests,19430 original-x86
calls,3 known failing lossy Par comparisons,0 errors,0 skips,230.655seconds.
All19 calculator tests passed. No tolerance widened or case removed.
Detailed current source/input/output receipt:
`analysis/native-oracle/validation.json`; exact failures in test-report.txt.
All72 recorded source/artifact hashes were checked after completion and match.
Native counts: main4198, drivers7432, topologies4717, profiles3083.

The three failures are retained in test_joined_partial_material_propagation:
Par(100,1000,100),nativeTal-30,f200,Fr10000;
Par(100,1000,100),nativeTal80,f800,Fr10000;
Par(1000,100,50),nativeTal30,f800,Fr10000.
Prior attribution is x87 complex trig/extended intermediate precision versus
Python/libm binary64; see profile evidence. No new Par investigation this batch.

Historical89/7274 passing receipt is preserved as
`analysis/native-oracle/validation-checkpoint-d32091b4ab7f.json`, with matching
`test-report-checkpoint-49c51a396fd2.txt`. Latest validation.json is deliberately
NOT a passing whole-tree gate. Validator now serializes exceptional native
values as strings and stores exact80-byte output_hex;80 nonfinite values were
verified against raw packets. This retains existing PH exceptional-domain cases
without producing invalid JSON. It does not turn failing comparisons into passes.

Focused addition evidence: TH27 topology +27 main-driver native calls;
normal filling4 tests/13 original caller chains in profiles/filled-horns-validation.json;
new calculator filling2 tests/12 calls and vented2 tests/20 calls are also
covered by the combined receipt. No private fixture was rebuilt this batch.

## Thermal rounding boundary

The thermal agent proved supplied Msvbvm60 rtcRound delegates through its
runtime-resolved OLEAUT32 VarRound pointer. Original OLEAUT32 is absent from
supplied extracted/runtime artifacts. Seven original-byte/string checks and
existing3-test/10-call pre-round thermal test pass; no actual rounding calls.
Evidence: drivers_chambers/thermal-rounding-runtime-boundary.asm/json.
No guessed rounding API was added. Re/R0 still require prepared hundredths;
fractional-degree UI formatting is also unrecovered.

## Resume work

1. Resolve the three retained lossy Par precision discrepancies without widening
   tolerances or substituting unproved semantics. The known failures are isolated
   from the newly exposed Con/Exp filling path.
2. Integrate already recovered main-driver counts/forced/maximum-output/passive
   APIs with explicit native units and output/count semantics. Current calculator
   still exposes active/EQ voltage transfer only.
3. Continue bounded missing options: TH rear duct, SH necks, CH chambers/ducts,
   PH special source preparation/options, multiple-entry and PR/DBR/ABC paths.
4. Full UI/runtime, actual VB6/OLEAUT rounding and original chart exports remain
   separate from native arithmetic. Frequency-grid/phase cleanup tracing in the
   historical handoff below is still unimplemented.

Calculator docs, README, root equations/coverage and analysis/SHA256.json were
updated for this checkpoint. Original EXE and sealed pass6 IDB hashes match:
EXE7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5;
IDB66ca4ec4af21ae1b6f7397af2babccd0ad040c04f868fed408e4e242e3517bb4.
No original/DB writes, cleanup, commit or Windows execution. No usable Git repo.
Preserve all pre-existing files; prior sections below are historical.

---

# Previous integration checkpoint — 2026-11-01

User explicitly resumed parallel recovery after the usage concern. Keep the
three GPT-6.1 Sol high agents on disjoint, bounded capabilities; root integrates
results. Use nominal/boundary/branch tests and expand only for observed failures.
Do not repeat historical Cartesian grids for each small change. The older
checkpoint below is historical, not a description of current integration.

Root `hornresp.py` now composes the actual main driver with normal/OD/TH/SH/CH,
all eight sampled `ProfileHorn` families, OD3 front/rear/combined output and
PH1–PH4 finite/infinite acoustic paths. PH uses three explicit loop segments;
its mouth fields preserve the infinite-mode reporting plane. TH/TH1 accepts
distributed `FrontChamber` via the coupled solver, avoiding double application
of the generic chamber transform. No rear TH chamber or duct is integrated yet.
OD3 uses its dedicated signed-pressure correlation helper, front=second mouth.
PH special source preparation is not qualified by the main-driver composition.

Latest root command `PYTHONPATH=tests:. python -m unittest test_calculator`:
13 tests passed in 4.708s. Calculator docs are current. This is a focused
integration checkpoint, not a fresh whole-tree gate. Historical combined89/7274
receipt predates these changes. Shared Bessel explicit division ordering now
matches original, but three lossy Par filling comparisons still fail due to
x87 complex trig/extended intermediates versus Python libm/binary64. Attribution
is retained under profiles/evidence; no tolerances widened or cases removed.

Agent status at the latest continuation:
- topologies_sol delivered TH front chamber and front duct (21 focused native
  calls). Duct follows chamber; inactive chamber bypasses the whole front path.
  It is now recovering only the distributed TH rear chamber.
- profiles_losses_sol completed normal_filled_segment_transfer for finite normal
  Con/Exp, with integer entered Tal: positive fills from mouth, negative from
  throat, zero empty, either signed100 full. 12 actual caller chains passed.
  Correct normal pair is reverse1165810 / forward11667F0, through E761C0 and
  the actual Tal key handler. Its earlier mixed-direction API remains separate.
  Root must integrate the new normal filling API, not the old direction pair.
- drivers_chambers_sol delivered focused thermal multiplier/unrounded resistance
  preparation (10 native cases). Actual temperature formatting/decimal resistance
  rounding remain unproved; do not silently round in the calculator. Its earlier
  24-test7066-call checkpoint covers limits/counts/forced/passive component APIs,
  which still need public calculator integration.
  It is now recovering only the normal vented rear-output path.

Scheduler recovery verified in this thread: old drivers_chambers and
horn_profiles became stuck pending_init and interrupt_agent did not clear them.
After the live filling agent finished, followup_task to each old entry with
an exit-only instruction succeeded. Both returned final and became completed.
Then followup_task successfully resumed topologies_sol and drivers_chambers_sol;
list_agents confirmed both running. No fresh task, archive, restart or file
cleanup was necessary. Do not repeat the earlier claim that reset is required.

No original executable/DB mutation, cleanup, commit or full Windows validation.

---

# Reconstruction checkpoint and integration handoff

Updated 2026-11-01, during the requested replacement of Astra high agents by
GPT-6.1 Sol high agents. The objective remains full Hornresp 60.60 reconstruction
as readable Python, address-bound equation notes and original-native validation.
The user explicitly wants all horns/configurations, not only primitives.

## Current integration

`hornresp.py` provides `DriverParameters`, `FrontChamber`, `RearChamber`,
`HornResponse`, and `calculate_horn`. Integrated topology selectors:
normal, OD, OD1, OD2, TH, TH1, SH1, SH2, SH3, SH4. Normal supports finite and
analytic infinite horns. TH/TH1 currently reject chambers. SH requires a
separate `NativeHornSegment` stub. Unknown topologies fail explicitly.

The calculator uses `driver_network` from the independently recovered complete
0xa1feb0 routine. This is not yet a proof of the entire main solver 0x10d8070.
DriverParameters now accepts complex-compliance loss, advanced lossy-coil
parameters and the separate empirical Lossy Le flag. Front chambers use the
original lumped/distributed load equations and corresponding flow propagation.
Rear chambers currently support unlined lumped sealed/ported loads and leakage.

The integrated return's `driver.spl` is front power-derived reference SPL.
It does not combine rear-port radiation or apply directivity. `mouth_pressure`
is local Pa RMS; `mouth_volume_velocity` is m³/s RMS. For TH the summed coupled
face load drives the mechanical calculation, with the separate mouth flow
fraction used for propagation. Never treat the individual face resistances as
independently radiated powers.

Not yet integrated: CH family, OD3 outputs, PH family, sampled profile acoustic
paths, distributed material loss propagation, lined rear chamber convenience,
passive radiators, multiple-driver UI binding, filters and combined front/rear
output. Some of these already have validated component APIs in agent modules.

## Verification

Last combined checkpoint: `analysis/native-oracle/validation.json`, 89 tests,
7,274 original-x86 calls, no failures/errors/skips. It predates later additions:
SH integration, front chamber/driver-loss integration, group delay, expanded
agent sampling/compound/lined-chamber work, and the main-driver prototype.
Its recorded hashes identify the old tested state; do not call it a current
whole-tree qualification without rerunning after the agents stabilize.

Root focused checks since then:

- SH integration: 20 original dispatcher-to-driver compositions and power checks passed.
- Front chamber + driver losses: 40 composed cases plus one empirical Bl case passed.
- Group delay: 66 original differencing calls passed, including exact phase-wrap boundaries.
- Earlier root calculator: 28 serial, 15 OD and 10 TH/TH1 native compositions passed.

The calculator tests use 3e-11 relative / 2e-14 absolute comparisons, consistent
with the topology suite; individual primitive/driver/filter suites retain their
own tighter documented bounds. Native parabolic Bessel approximation leaves
~1e-8 determinant/power error on a mixed grid; the power test checks this
against the product of actual native matrix determinants, not a normalized matrix.

`tools/validate_native.py` now records every subprocess invocation of all four
native oracles, rather than only the main test function. It records raw 12-double
packets, outputs, per-oracle counts, root/agent source and binary hashes.
Agents must not rebuild their private oracles during a combined run.

## Root-owned numerical work

`hornresp_filters.py` now restores coefficient design (0x9bd180), all active
crossover modes (0x111c790, tables initialized by 0x6ad620), passive ladder
(0x1121f10), and separate Le Cleac'h passive filter (0x1124680), in addition to
the prior biquad/equalizer/Linkwitz code. Native operations62–67 cover these.
The complete root fixture had 4,132 calls at the 89-test checkpoint.
Mode3 active filter uses a different coefficient column when both sections are
enabled; numeric high-pass coefficient kind +35 is positive in this writer.
Both quirks are native-validated and preserved.

`hornresp_phase.py::group_delay` restores 0x10ee6f0. It samples at
f-(s*.1)/10 then previous+(s*.2)/10. Only upward phase jumps >270° are corrected,
once. Its second delay uses fixed .2 Hz even for nondefault scale. Operation68
substitutes supplied phase samples at two original system-solver call sites;
all differencing remains original. `group-delay-calls.json` records the patches.
The rebuilt main image now has194 SEH replacements and the prior loss-prefix
stop, plus those two call substitutions. General Windows/VB6 execution is not
claimed. All new root equations are appended in `analysis/equations.md`.

Root code ownership: existing shared modules/tools/docs plus `hornresp.py`,
`hornresp_phase.py`, and `tests/test_calculator.py`. Do not let agents overwrite
shared builders/docs while integrating their separate fixtures.

## In-progress root tracing, no implementation yet

1. Frequency grid in0x79a390, pseudocode lines7760–7895: native indices-10..0
   are(.8,.9,1,2,3,4,5,6,7,8,9)*scale/10; indices1..532 are
   scale*10**((i-1)/161); indices533/534 are20000/20000.1*scale/10.
   Grid array pointer0x11882fc; scale0x118760c initialized10. No native grid
   fixture or Python function was added yet.
2. Group-delay chart cleanup0x10f2cb0..0x10f2fc0: sequentially updates column6
   of chart array0x1188300, native indices-8 through right+1; right is DWORD
   0x1187238. Given input samples beginning at native-10, visit Python indices
   2..len-2. If abs(d[i-1]+d[i]+d[i+1]-3*d[i-2]) is less than
   1.2000000000000002*abs(d[i]-d[i-2]), and the latter difference exceeds50,
   replace d[i] by d[i-1]. Verify operand order against original code before
   implementing. No Python implementation/native fixture exists yet.
3. 0x10fa3b0 handles extrapolated phase unwrapping, a separate fixed360° unwrap,
   and further output processing. Full479-line pseudocode is available; only
   its first half was read. This is not reconstructed.

## Resume priorities

Read each agent HANDOFF.md and README before continuing. First qualify the
new main-driver arithmetic prototype (single smoke only), and reconcile main
solver resistance rounding/output conventions with the current calculator.
Then integrate CH plus the recovered combined-radiation function. OD3 loads
are qualified but native mouth propagation reportedly uses cylinders despite
conical loading, so do not advertise its outputs until traced. PH has dedicated
solvers, not a trivial serial flag.

Sampled profiles have DIFFERENT reverse-load and forward arrays. Reverse
areas/lengths include radiation angle and wavefront corrections; forward arrays
are unscaled geometric values. Both have count+1 entries and lengths[0]=0.
Reverse sampled load uses fixed space factor2, rescales area[0]/inputS1 and
rounds real/imag to12places. Do not reuse reverse areas for forward propagation.
Topology/profile agents were coordinating this binding when models changed.

After stable integration, run the combined suite once, update README counts,
coverage.csv and analysis/SHA256.json, and verify sealed DB/original hashes.
The calculator usage document still needs SH/front-chamber/advanced-driver
additions; README's89/7274 is explicitly a historical checkpoint.

## Preservation and limitations

There is no usable Git repository. Preserve every pre-existing/parallel file;
do not clean/reset/delete unexpected paths. Original EXE and installer remain
unchanged. Never open the sealed pass6 IDA database to inspect it: IDA can rewrite
the packed database on exit. Use saved fresh exports or the interactive copy.

Original EXE SHA256:
7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5

Sealed `analysis/vb6-current/pass-6/Hornresp.i64` SHA256:
66ca4ec4af21ae1b6f7397af2babccd0ad040c04f868fed408e4e242e3517bb4

Its prior fresh gate passes all3006 known procedures without SP warnings or
decompiler errors, with91 runtime-byte-proven signatures and588777 retained
call facts. The numeric reconstruction remains separate from that analysis
repair. Original Windows UI/startup/chart exports have not run: the earlier
isolated Wine launch was blocked by sandbox socket binding.

User was given a rough40% full-scope estimate (30–50% range), explicitly an
engineering estimate, not coverage inferred from test or function counts.
