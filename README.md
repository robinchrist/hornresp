# Hornresp formula reconstruction

Target: the supplied Hornresp **60.60** executable, not a generic horn model.
Deliverable: readable Python, equation notes tied to executable addresses, and
validation tests. Full recovery is in progress. The callable calculator joins
normal, offset, tapped, stubbed, compound, OD3 and PH horn paths to the main
electromechanical driver. It does not yet cover every Hornresp mode or option.

Start with [the calculator and worked Python example](analysis/recovery/calculator.md).
The public entry point is [calculate_horn](hornresp.py), with explicit topology
selection and input units. Unknown/unrecovered modes raise an error.

Recovered primitives are in [hornresp_math.py](hornresp_math.py), with complex
Bessel approximations in [hornresp_special.py](hornresp_special.py). Cylindrical,
conical, exponential and parabolic matrices and propagation calculations are in
[hornresp_segments.py](hornresp_segments.py). See [equations](analysis/equations.md).
One propagation-array preparation path is in [hornresp_losses.py](hornresp_losses.py).
Angle conversion and 4x4 orientation transforms are in [hornresp_geometry.py](hornresp_geometry.py).
Separate lossless matrices include the exponential cutoff branch, real Bessel
parabolic path and fractional-order power-law path.
Biquad design/evaluation, the six-band equalizer, active crossovers, both passive
filter networks and Linkwitz circuit design/response are in [hornresp_filters.py](hornresp_filters.py).
All ten horn profiles, piston and cosine angular responses feed the public directivity index,
beam width, polar pattern and polar map tools. See [angular and time-domain workflows](analysis/recovery/calculator.md#angular-and-time-domain-workflows).
Piston radiation and infinite cone/exponential/parabolic/power-law loads are in [hornresp_radiation.py](hornresp_radiation.py).
All ten profile geometry and volume branches are in [hornresp_profiles.py](hornresp_profiles.py),
with [their native validation boundaries](analysis/recovery/profiles/README.md).
Driver, chamber, port and passive-radiator equations are documented in
[the component recovery notes](analysis/recovery/drivers_chambers/README.md).
The public calculator includes direct radiators, the documented enclosure
modes, and special-offset lines with vented, passive-radiator, closed or
coupled-front CH1 configurations. Both optimum Hypex design modes bind the
driver, horn and chambers to the calculator. The Hypex Approximator supplies
one to four saved conical, exponential or parabolic sections. Sweeps provide
impulse responses, spectrograms, delay charts and WAV export. The Filter Wizard
binds active crossover and EQ settings, loaded passive networks and impulse synthesis.
[Worked Hypex examples](analysis/recovery/calculator.md#hypex-design-and-approximation)
The design tools also cover Loudspeaker Wizard geometry, series/parallel
Dual Offset TL response, and two- and three-way Multiple Entry Horn systems.
The Wavefront Simulator opens custom grids, the axial view of current horn and
finite baffle records, and all 13 built-in presets. Construction tools produce
profile tables, developed panels and projected wireframes. [Wizard, simulator and geometry examples](analysis/recovery/calculator.md#design-wizards-wavefront-and-construction-geometry)
Sweeps expose loudness in phon and sone, efficiency, power per driver, acoustic
station pressure and velocity, diaphragm motion, and direct chart-file export.
The exact-frequency Sample reports the thermal, maximum-output and distortion
fields available for the selected design.
[Derived charts, exact-frequency samples and file export](analysis/recovery/calculator.md#derived-charts-exact-frequency-samples-and-file-export)

The calculator also opens Hornresp DAT libraries and text record exports.
It supports all eight native record widths, legacy upgrades, library edits,
and record-to-calculator preparation. Room profiles feed the acoustic power
display, the Loudspeaker Wizard and their exports.
[Storage and chart examples](analysis/recovery/calculator.md#saved-designs-and-room-gain)

The [current validation gate](analysis/recovery/calculator.md#current-integration-gate)
links the test report and original-x86 comparison packets.

Completed public paths include driver counts/forced/limited/passive modes,
TH chambers/ducts/front expansion, SH necks, CH chambers/necks, PH/OD3 source
options, normal Con/Exp/Par filling, distributed/lined rear chambers, passive
radiators, rounded E-M/T-S conversions, thermal and port preparation, and native
frequency/phase/group-delay/extrapolated/excess-phase sweeps. All three retained
Par precision failures pass at unchanged tolerances. OD3 preserves its original
early mouth states and later driver outputs; its combined output uses signed
mouth flows. Reference SPL retains original power conventions. See
[calculator documentation](analysis/recovery/calculator.md) for supported domains.

The supplied KB924053 package contains six OLEAUT32 candidates, preserved under
[KB924053 evidence](analysis/runtime/kb924053/README.md). Rounding is qualified
against all six; scientific and temperature formatting use OLEAUT 2.40.4531.0
with prepared English/German numeric locale services. The [current handoff](analysis/recovery/ROOT-HANDOFF.md) tracks remaining work.

The current analysis rebuild is `analysis/vb6-current/pass-6/Hornresp.i64`;
[its repair record](analysis/vb6-current/README.md) distinguishes completed repairs
from historical incomplete checkpoints. It restores 2,994 byte-verified VB6 procedure boundaries,
2,297 object prologues, matching Release epilogues and 58 stack probes.
Ninety-one shared VB6 helper signatures now have runtime-byte evidence, and all
13 lazy Windows API thunks have explicit prototypes. The fresh decompilation gate passes all 3,006 known procedures without SP
warnings or decompiler errors; the independent metadata check also passes. Earlier `vb6-*` directories are historical checkpoints,
including the [focused COM check](analysis/vb6-com/README.md).
The latest pass also uses [class, control and interface evidence](analysis/vb6-class-flow/README.md)
to constrain 123,557 virtual-call cleanup sizes. It includes 12 additional native
procedures outside the standard frame pattern. See [the passing gate](analysis/vb6-current/pass-6/validation.json).

## Evidence

- Original: `Setup.exe`, preserved unchanged.
- Extracted files: `analysis/initial/extracted/`.
- Source and member hashes plus extraction verification: `analysis/initial/evidence/extraction.json`.
- PE metadata, ASCII/UTF-16 strings, and line-numbered help excerpts:
  `analysis/initial/evidence/`.
- Runtime attempt: `analysis/initial/evidence/wine-startup.txt`.

The installer is a ZIP with a self-extracting stub. All four extracted members
were compared byte-for-byte with their ZIP contents. The application is a
32-bit x86 native executable using the Visual Basic 6 runtime. Its preferred
image base is `0x400000`; code references in the notes use virtual addresses.
The directory was not a usable Git repository at initial inspection.

IDA's initial open request timed out after 300 seconds, but its worker completed
analysis in the background (session `cb60d360`): 5,010 identified functions and
5,594 strings. These counts include runtime stubs and possible metadata
misidentifications, not just numerical routines. The saved database is
`analysis/initial/extracted/Hornresp.exe.i64`.

The tool's function-list queries returned only ten entries even when all were
requested. `ida-inventory.json` and `ida-functions.json` preserve those partial
responses; they are not complete inventories. A separate batch exporter,
`tools/export_ida.py`, works against a copy under `analysis/ida-batch/` and writes
`analysis/ida-export/`. Its `COMPLETE` marker means the export loop ended, not that
all decompilations succeeded or any pseudocode was validated.

That initial export was interrupted after 358 results while repairing the
analysis. It is incomplete. The pass-4 fresh check was superseded by further runtime repairs. Its partial
exports are retained; pass 6 now covers all 3,006 known procedures.

## Recovery contract

Each recovered calculation must record its inputs, units, mode switches,
constants, branches, executable address range, and callers. Preserve empirical
approximations and exceptional cases even when a textbook model differs.
Keep original decompilation/disassembly separate from readable Python.

Track these distinct stages: located, transcribed, statically checked,
numerically self-checked, and compared against application output. A self-check
or a match with a standard equation is not an application comparison.

The bundled help specifies `c = 344 m/s` and `rho = 1.205 kg/m³`, both mutable
for the current session. It distinguishes `Mmd` from `Mms`, uses cm² for `Sd`,
grams for `Mmd`, litres for `Vas`, m/N for `Cms`, and mH for `Le`.
These are documentation facts until confirmed along the corresponding code path.

## Full scope

See [coverage.csv](analysis/coverage.csv). This is an initial subsystem checklist,
not a count of all formulas. Split entries as code reveals separate algorithms.
Include UI parameter calculators and design wizards as well as the main solver.

## Validation

1. Check each translation against native instructions, including VB conversions,
   complex-number conventions, precision, units, and limits.
2. Add numerical tests for regular and boundary cases, with independent
   mathematical invariants where applicable.
3. Compare original-application exports with the Python implementation using
   saved input records and explicit mode settings. Compare complex quantities
   and phase as well as magnitudes. Measure export precision before setting
   tolerances; do not hide discrepancies behind broad tolerances.
4. Sweep each topology and option, including cylindrical limits, resonance,
   flare cutoff, low frequency, multiple drivers, and loss toggles.

The main chart export fixtures run the supplied writers and VB6 Print File
worker. The original 60.60 application also ran in an isolated Wine prefix.
Its DAT migrations, labelled record exports, acoustic curves and included
room-gain export are preserved alongside the tests.
[DAT validation](analysis/recovery/dat/HANDOFF.md) · [Room gain validation](analysis/recovery/room-gain/HANDOFF.md)

The [isolated native oracle](analysis/native-oracle/README.md) executes selected
original x86 arithmetic with numeric VB6 helper replacements and Windows SEH
bookkeeping removed from its private image. Additional fixtures run the original
chart, raster and file-writing routines with prepared inputs. Application
startup, general UI input conversion and the live Windows event loop remain
outside those fixtures.

```
python3 tools/build_native_oracle.py
python3 analysis/recovery/profiles/build_native_oracle.py
python3 analysis/recovery/drivers_chambers/build_native_oracle.py
python3 analysis/recovery/topologies/build_native.py
python3 analysis/recovery/runtime-rounding/build.py
python3 analysis/recovery/runtime-phase/build.py
python3 analysis/recovery/main-phase/build.py
python3 analysis/recovery/runtime-formatting/build.py
python3 analysis/recovery/design-tools/build.py
python3 analysis/recovery/tl-design/build_native.py
python3 analysis/recovery/tl-design/build_acoustics.py
python3 analysis/recovery/tl-design/build_volume_format.py
python3 analysis/recovery/resize/build.py
python3 analysis/recovery/resize/build_format.py
python3 analysis/recovery/direct-radiators/build_native.py
python3 analysis/recovery/direct-radiator-lining/build_native.py
python3 analysis/recovery/hypex-design/build.py
python3 analysis/recovery/hypex-approximator/build.py
python3 analysis/recovery/filter-binding/build_native.py
python3 analysis/recovery/polar/build_native.py
python3 analysis/recovery/time-domain/build_native.py
python3 analysis/recovery/special-offset/build_native.py
python3 analysis/recovery/special-offset/coupled/build_native.py
python3 analysis/recovery/loudspeaker-wizard/build.py
python3 analysis/recovery/multiple-entry/build_native.py
python3 analysis/recovery/wavefront/build_native.py
python3 analysis/recovery/geometry-tools/build_native.py
python3 analysis/recovery/driver-front-volume/build_native.py
python3 analysis/recovery/enclosures/build_native.py
python3 analysis/recovery/geometry-tools/formatting/build.py
python3 analysis/recovery/derived-output/build_native.py
python3 analysis/recovery/power-sample/build.py
python3 analysis/recovery/frame-filling/build_native.py
python3 analysis/recovery/chart-export/build.py
python3 analysis/recovery/output-stations/build_native.py
python3 analysis/recovery/throat-adaptor/build_native.py
python3 analysis/recovery/room-gain/build_native.py
python3 analysis/recovery/record-exchange/build.py
python3 tools/validate_native.py
```

The plotting tests use Matplotlib and can run headlessly with `MPLBACKEND=Agg`.
The final command runs all tests and saves inputs, outputs, failures and source
hashes in `analysis/native-oracle/validation.json`. The component suites also
require the private fixture builds documented under `analysis/recovery/`.
Without a built oracle,
ordinary unittest discovery skips the native tests; the validation command
rejects that incomplete run.
