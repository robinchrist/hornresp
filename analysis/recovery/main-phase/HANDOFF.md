# General-main source phase reference — 2026-11-01

Completed bounded source/metadata qualification. Root owns public
MainDriverResponse and calculate_sweep changes; this agent changed neither.
The separate fixture leaves every earlier root, driver, runtime and phase
fixture/receipt untouched. New tests assert root's actual appended
`drive_reference` and `filter_response` fields against original native stores.

## Stable formula

For ordinary voltage, including loaded passive voltage:
`drive_reference = complex(level,0)`.

For forced velocity, forced acceleration, OR active maximum-output limits:
`drive_reference = (system_electrical_impedance + source_resistance) * system_current`.
Use the response's `system_current` field, not universally `branch_current`:

- Forced modes intentionally report/use branch current as system_current, even
  with additional parallel count. This matches existing recovered behavior.
- Maximum-output branch multiplies current by Np before source-reference
  calculation, so system_current=branch_current*Np there.
- Ordinary/passive voltage initially calculates system current, sets source
  reference to the unfiltered real level, and later divides current locals by
  Np for the driver-flow calculation. Those final locals are branch current.

The main source locals are1268/1235 (frame offsets310/520). LABEL620 forms them
from (systemZi+Rg) times current locals1270/1279. Forced branch reaches LABEL620
without Np multiplication; limit branch explicitly multiplies locals by Np at
pseudocode4718..4722 before LABEL620. Ordinary voltage assigns source=level+i0.
Native packet currentLocal below therefore means branch for voltage/forced and
system for limits. It is a diagnostic, not a uniform public current field.

Root's appended actual metadata fields pass all cases. Physical drive uses H
only in voltage mode; forced and limited motion ignore active H. Nevertheless
`filter_response` retains the actual prepared complex H, including a loaded
passive network's computed response. Native combined exact-zero computed phase
uses current filter phase as the reference fallback. It does NOT mean every
zero net flow automatically uses H: a complex drive reference can leave a
nonzero computed phase even with netQ0. The existing phase_outputs helper
preserves that distinction. Tests include counted forced/limited and passive
combined cases, plus voltage/forced zero drive with filter phase.4.

No new standalone product API was necessary. Recommendation adopted by root:
append drive_reference and filter_response to MainDriverResponse; use the actual
metadata in sweep callbacks. Keep input validation and iterable materialization
at the public calculator boundary. Normal phase unit/polarity binding remains
as established by earlier component and topology gates.

## Qualification boundary

`native_oracle.c` reuses a saved snapshot of the existing private driver harness.
Build makes only two harness setup changes: rename its run function and install
our numeric-copy hook after setup; call prepared-level setup before original
main_driver_entry. The generated snapshot and its exact source hash are kept in
native/driver-base.c and source-binding.json. No original arithmetic instruction
is changed; native/image.bin is identical to the earlier private driver image.
No earlier harness source/binary or receipt is overwritten.

Original main arithmetic starts at10de729, computes electrical/motional states,
counts, active/passive voltage drive or forced/limited motion and source locals.
At the existing10e122d numeric store, capture original reference/H/Zi/current
metadata and supply an IDENTITY acoustic continuation from actual native driver
Q, then execute the original front or combined final phase block. Source current,
reference or phase values are not replaced. Combined continuation sets rear Q
identical to front Q to exercise zero-net-flow/reference fallback. Actual horn
propagation remains covered separately and is composed by root's calculator tests.
Thus this gate qualifies driver→reference→final-phase composition, not one
uninterrupted acoustic-topology dispatcher run.

Prepared Re6 ohm and Le.5mH are fixed nominal fixture values; numeric rounding
stub copies already-prepared resistance. Active filter H=.6*exp(.4j) is supplied
at its existing prepared boundary. The base fixture's unrelated.73 Bl test is
explicitly reset to1, so filtered/unfiltered forced comparisons isolate H.
Passive branches run the actual original ladder or LeCleach solver using the
existing fixed twelve-component fixtures. Limits run original candidate
selection and current scaling, including a source-current-dominant case.
No x87 control state is changed in this fixture; no new rounding assertion.

## Packet and helper for root integration

`tests/test_main_phase_reference.py::native(operation,frequency=100,level=2.83,
front=.01+.02j,rear=.004-.01j)` accepts actual caller front/rear cgs loads.
Request is [f,Sd,Mms,Cms,preparedRe,Bl,Rms,level,ZfrontRe,Im,ZrearRe,Im].
This fixture fixes Le.5mH and Rg.1; slot7 is level, unlike the base driver packet.

Base operations140/144/148/152 select voltage with unit/count/filter/both flags;
188..203 velocity,204..219 acceleration,250..457 maximum-output limits,470..565
loaded passive modes. Existing low-bit4 uses Ns2/Np3, low-bit8 uses active H.
OR0x10000 selects combined zero-net-flow phase continuation. OR(1<<17) attaches
the loaded ladder to a limit case; OR(2<<17) attaches LeCleach to a limit case.
Ordinary passive470/474 selects ladder unit/counts;486/490 selects LeCleach.

Response80 bytes:
[driveRefRe,Im,Hmag,Hphase,systemZiRe,Im,currentLocalRe,Im,phaseDegrees,referenceRad].
The ordinary/current-local count distinction is documented above.

Gate:5 tests/40 native calls pass. Coverage includes voltage/velocity/acceleration,
active H with/without counts, max output and source-current limits with counts,
loaded passive voltage/counts/limits, actual metadata and final front/combined
phase, zero-drive boundary. Relative2e-12/absolute2e-14 unchanged; no case removed.
Reproduce `python analysis/recovery/main-phase/build.py` then
`python analysis/recovery/main-phase/validate.py`.

Limits: no full UI/startup, no new horn topology, no new filter design, no changed
count semantics, no assertion that this identity acoustic continuation is an
entire application solve. Original executable/DLLs and sealed IDA DB untouched.
