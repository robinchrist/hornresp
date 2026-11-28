# Multiple Entry Horn Wizard

The two-entry and three-entry methods are `frmMultipleEntry` procedures
311 (`0xaee890`) and 317 (`0xafd9f0`). Both reduce each active driver,
amplifier and rear load to a driving pressure and a complex source impedance.
The portion of the main horn after the last entry contributes a termination
impedance. Each offset driver can inject through its own throat duct.

For a section with the recovered forward matrix A,B,C,D,

    Qout = A Qin + C Pin
    Pout = B Qin + D Pin

The driver presents Pin = Ps − Zs Qin. At an offset entry, the duct outlet
and the main horn share a pressure; their volume velocities add. The Python
solver traverses the horn backwards twice to obtain the affine relation
between the mouth-side volume velocity and the throat residual. It then
recovers all the driver flows from the fitted downstream flow. Source
pressures are in dyn/cm², impedances in native cgs, and flows in cm³/s.

`python analysis/recovery/multiple-entry/build_native.py` builds the numeric
fixture using the existing PE image and numeric Variant host.
`python -m unittest discover -s tests -p test_multiple_entry.py` exercises it.
Operations 372 and 373 enter the original simultaneous solve at `0xaf3255`
and `0xb03aeb`. The fixture supplies prepared matrix, load and source fields
at their original local offsets and captures the final per-driver flows and
downstream flow. Comparisons cover identity sections, mixed Con and Exp
sections, real ducts, complex drives, and three frequencies.

`MultipleEntryWizard(segments, entries, entry_indices).calculate(frequency_hz)`
binds effective Nd/ME1/ME2 driver parameters, finite continuous horn segments,
optional series ducts and rear loads, amplifier voltage and resistance, active
crossover/EQ, polarity and relative delay. Indices count sections from the
throat. A two-segment Nd uses only its first two drivers. The point exposes
individual peak excursions and complex terminal impedances, mouth flow, power,
SPL and phase. Select `driven_entry=0`, 1 or 2 to excite one amplifier while
keeping the other assemblies connected. A terminal with zero current has
undefined impedance. `sweep` accepts either a frequency list or the chart grid.

Operation 374 executes original two-way driver preparation from `0xaefbbd`
through `0xaf102f`, starting with the gain and phase from the selected filters.
The original multiplies each force by amplifier voltage and polarity, applies
the offset phase minus wavenumber times delay distance, and divides by Sd
and the loaded coil impedance. Source impedance reflects mechanical impedance
and electromagnetic damping through Sd squared. The SI to cgs factors are
10 for pressure and 1e−5 for impedance. Tests pass those native results,
the rear terminations, the section matrices and the radiation tail into
operation 372 and compare against the public calculator path. Operation 377
executes the corresponding three-way preparation from `0xafeff7` to
`0xb00978` and pairs with operation 373.

`MultipleEntryWizard(..., drive_mode='velocity')` and `'acceleration'` use
the first driver's Eg setting in m/s RMS or m/s² RMS. The offset drivers
retain their own voltage drives. In the two native forced branches, the
throat drive bypasses its gain and phase and has real source impedance
10^11 Pa·s/m³ before adding its rear load. The source pressure is that
impedance times Sd times demanded velocity, with acceleration divided by
angular frequency first. The coupled flow then follows from the finite
source. The force balance at that calculated flow yields the throat driver's
electrical impedance. The fixture checks both forced branches at two
frequencies in each solver.

`EntryDriver(..., airflow_resistivity_mks=...)` fills the terminal duct
section of an offset entry. Its upstream chamber/neck sections retain their
ordinary propagation. The original switches the second and third media
independently with words at form +836 and +838. It reads the resistivity
from the matching array element at form +2824 and passes medium 2 or 3
through the full complex Con, Exp or Par matrix, including the cylindrical
limit. Operation 378 executes each propagation prefix and the selected
original matrix. Operations 379/380 pass those complete complex duct
matrices through the original two- and three-way simultaneous solvers.

The chart selector supports power, impedance and displacement. Use
`wizard.chart('power', entry=1)` for the first offset driver or omit the
entry for total power. Pass a chart directly to `plot_curve`, or write
`chart.export('frd').encode('ascii')` to a file in binary mode for CRLF.
Impedance uses TXT/ZMA and displacement uses TXT/CSV. The CSV separator
is a semicolon when `decimal=','`. A standard export has 532 logarithmic
samples and an explicit 533rd row at exactly 2000 or 20000 Hz.
Original methods `0xb15be0`, `0xb17260` and `0xb18b70` supply the selectors,
headers, grid and numeric patterns. The field fixture runs the original
VB/OLE format passes, including eight-character alignment and overflow.
Integration tests exercise selection, plotting and complete row assembly.

`MultipleEntryMemory(wizard)` holds the current design, a resettable baseline,
four independently stored designs and a captured power curve. Assign a new
immutable design to `memory.design` as controls change. The design's
`with_amplifier(..., linked=True)` applies the same Eg or Rg to all ways.

`with_length`, `with_area`, `with_flare` and `with_auto_junction` update
the same immutable geometry used by the point and chart calculations. Junction
1 is S2. Adjacent automatic junctions share one Con, Exp or Par flare between
the surrounding manual endpoints. Operation 376 runs the original
`0xb0e620` geometry and VB two-decimal formatting through the chart refresh
callback. Tests cover all eight S2/S3/S4 masks with expanding, contracting
and equal-endpoint spans.

Activate prepared offset assemblies using `MultipleEntryRecords().activate('ME1', entry)`
and optionally add ME2. Each activation returns a new record set.
`records.open(segments, nd, placement='Entry S3')` opens an editable Nd record.
The original enable guard reads the Nd caption, edit state, the active ME1
and ME2 slots and the four entered section lengths. ME2 stays stored when
opening a two-section Nd. At least two sections and ME1 are needed to open.
Operation 381 executes this guard at `0x9228bb` through `0x922df6`; the caller's
prepared status and edit-state fields mark the start of the fixture.

Active layouts determine the S2/S3/S4 menu. The default is the first
available layout. `wizard.with_entry_placement(label)` applies a menu choice
and `wizard.native_entry_selector` gives the original propagation selector.
Operation 382 checks the original menu handler at `0xa317c0`. The two-section
layout has fixed selector 0. The three-driver, three-section layout has
fixed selector 3. Use `with_entry(index, ...)` to change polarity, delay,
crossover, chamber, duct or filling in an active assembly. The activation
layer consumes prepared records.
