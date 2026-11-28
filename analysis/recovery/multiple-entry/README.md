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
`MultipleEntryWizard.from_records(nd, me1, me2=None)` opens the same solver
from labelled exchange records or individual current DAT records. Pass the
active companions explicitly. When using a DAT bank, skip its reserved
template record. `placement=` overrides the saved entry selection and
`lumped=` controls the rear-chamber approximation. Supply transient Auto
junctions through `auto_junctions=`.

The original activation methods `0x9ee470` and `0x9ef490` and the Wizard's
opening method `0xad6e80` supply the companion's Eg, Rg, driver assembly,
rear chamber and throat chamber. The latter is a cylinder of length
Vtc/Atc followed by the Ap1→Ap2 duct and its saved flare and length. Fr
with Tal zero fills that duct. The ME1 vent is disregarded in a three-way
system. The portable power chart follows the horn mouth; a vented
companion's separate radiated rear-port chart is outside this binding.

The offset delay is stored in Fr4 in centimetres. The activation methods
copy `1187380+64` into companion offset +768. The Wizard copies it into
its delay array, using zero for an initial value above 200 cm. `0xadf6a0`
maps amplifier polarity value 1 to positive and other values to negative.
The original opening method `0xa49e60` reads the saved MEH Configuration.
An unavailable entry layout falls back to the first available layout for
the active section and driver counts. The BPF on/off switch and first four
EQ controls are read separately from the ordinary filter type at opening.

`native-entry-records.dat` contains a seeded four-section Nd and the
activated ME1 and ME2. The three `native-*-record.txt` files are their
original 60.60 File Export results. `native-entry-*-power.txt` are F9
exports from the unmasked original Wizard in a private Wine prefix. The
retained layouts cover the three solo amplifiers and the total output.
Each 533-row curve matches frequency, SPL and WPhase at the two-decimal
export precision. The WPhase helpers `0xad6ac0` and `0xb0a030` propagate
the solved last-entry Q/P from fixed section two or three onward. The
reference applies even if the selected last entry is farther downstream.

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

## Editor controls

`with_automatic_delay(index)` uses the selected entry's horn length plus
the throat driver's prepared duct length, less the offset driver's prepared
duct length. For native chamber-to-duct records, the length through the
chamber is its volume in cm³ divided by area in cm². Include that effective
axial length in the prepared serial `EntryDriver.duct` path. Original
`0xac9dd0` clamps the difference to 0–200 cm, formats to two decimals and
switches back to centimetres. Operation 383 executes the caption handler
through its clamp, before the already qualified numeric formatting path.
`toggle_delay_unit`, `delay_value` and `with_delay` implement the prepared
centimetre and millisecond views from `0xac9980` and `0xa6c100`. Signed
manual delay adjusts the source phase by minus angular wavenumber times cm.

`MultipleEntryFilter` gives each way an independently enabled band-pass and
four parametric EQ bands. Butterworth and Linkwitz–Riley use the stored
crossover polynomials. The native alignment event `0xac72e0` rounds odd
Butterworth orders up to the next even order when switching to Linkwitz–Riley
and carries that order back on the reverse switch. Per-side slope labels
use the native `6*order` dB/octave or `20*order` dB/decade. Operation 384
executes `0xafabc0` with prepared filter settings and coefficient tables.
The EQ kinds, switches and shifts correspond to `0xacc930`, coefficient
preparation in `0xabf0c0` and the four complex products in `0xb11e20`.
`with_equalizer` accepts peaking, low shelf, high shelf, low pass and high
pass. Switching an EQ band off retains its settings. Low and high pass
zero the gain control. The active BPF switch is distinct from EQ switches.

`reset_filters()` applies the F5 branch in `0xa46c20` to each way. It sets
both cutoffs to zero, returns to first-order Butterworth and dB/octave, and
sets all EQ bands to Off, zero frequency and gain, Q=.01 and peaking kind.
The separate crossover On/Off switch and acoustic and amplifier settings
remain in the edited design. This statically recovered event is exercised
through the portable editor and Matplotlib, alongside the numerical fixture.

`MultipleEntryMemory` retains the opening baseline, four working slots and
the latest captured power curve. Solo power still uses total output for
the baseline trace. The baseline and capture use the form paths in
`0xa46c20`, `0xaa33f0`, `0xae8180` and `0xaea2b0`. The portable session can
also display the previous design, independently of the captured trace.
Its two displayed windows have 371 shared-grid bins. They span 10–2000 or
100–20000 Hz at a 10-Hz sweep scale, with the same decade shift at a 1-Hz
scale. The complete `wizard.chart(...).export(...)` grid is unaffected.
Native SPL steps cycle 5 → 6 → 3 → 5 dB with 50/48/48 dB vertical spans
(`0xa46750`, `0xaa33f0`).

`plot_multiple_entry(session)` wires the power, impedance and displacement
views. Double-click the axis labels for frequency and SPL display changes.
F1–F4 store, Ctrl+F1–F4 recall, Ctrl+C captures power and Ctrl+V shows or
hides it. Alt+B restores all controls and Ctrl+Alt+B saves a baseline.
`restore_slider` provides the single-control B action programmatically.
Escape clears the EQ frequency marker and holding V shows the axial
schematic and entry labels. The editor accepts prepared numerical changes
through its methods. Windows focus, scrollbars, slider keyboard repeat,
menus, exporter dialogs and record I/O are outside this portable view.
