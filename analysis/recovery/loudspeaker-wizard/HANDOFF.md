# Loudspeaker Wizard and Dual Offset Driver TL

`hornresp_loudspeaker_wizard.py` represents the editor's prepared geometry and
the numeric Save transaction. `LoudspeakerWizard` accepts native segments or
a `DirectRadiator` selection. `loudspeaker_wizard_calculator_inputs` supplies
the normal, direct-radiator and single-offset selections to both
`calculate_horn` and `calculate_sweep`. The caller supplies the driver and, if
the Wizard edits its volume, the prepared rear chamber. The optional
`committed=True` binds the area, length and volume values written by Save.

`DualOffsetTLWizard` holds open, stepped mass-load or offset-port geometry.
`edit_l23` keeps either the centre between the drivers or L12 fixed. It
redistributes the lengths, including the 0.1 cm clamps, while retaining the
original overall length. `set_auto_s3` interpolates from S2 to S4 according to
the L23 profile when enabled and retains the current value when disabled.
`edit_s3` updates both Manual junction endpoints. `path_length_cm` is a
separate saved acoustic-path setting. Auto computes L23/2+L34 and adds L45 for
a four-segment open or mass-loaded line. Manual retains the last path.

Use `calculate_dual_offset_tl` for a frequency point and
`calculate_dual_offset_tl_sweep` for the native frequency grid. Both take
a `DualOffsetTLWizard`, a single physical driver's T/S values before Nd
aggregation, and a series/parallel connection. Each of the two drivers uses
the specified rear load independently. The response includes complex driver
currents, diaphragm velocities, acoustic pressures, outlet flow, electrical
impedance, peak displacements, and the front, individual rear and combined
power-derived SPL. Physical results use SI.

Both editors expose `save()` to return the prepared update with the path,
filling state and pairs, and numeric `record_values` and `record_captions` keyed by
the main input controls. Active segment triplets are 4/5/6 through 16/17/18.
Areas and lengths use the original two-decimal Save format. Vrc uses the
physical litres Variant at field 28. The Width tool displays cc optionally.
It uses heights captured on entry and scales S1–S5 and Vrc while preserving
lengths. The exposed Width operation covers regular serial geometry. Native
special flags suppress the last area write. The editor's Cyl caption is
saved as Con. Direct radiator selections retain their supplied calculator
geometry because multiple native record forms can represent one selection.

The ordinary editor exposes the Con/Cyl/Exp/Par flare cycle through
`cycle_flare`, including the Ctrl-all behavior. Cyl is selectable for stepped
geometry with all junctions in Manual. A single open-mouth segment alternates
Con and Par, with an Exp choice for a closed-mouth segment. A cylindrical area
edit changes both endpoints. `set_auto_junction` controls each S2, S3 or S4
junction. The original two-adjacent-Auto branches interpolate across three
sections with the first segment's flare, then format both junctions to two
decimals. The original first pair takes precedence if all three flags are
present. Shared Manual junctions keep the downstream throat equal to the
upstream mouth. Stepped geometry preserves separate Manual endpoints.
The Auto and flare fixtures run the original `0xE4C2B0`, `0xE4D490`,
`0xE4DC90` and `0xE4E200` handlers.

## Original entry points

| Address | Evidence |
|---|---|
| `0x854590`, `0x838E30` | frmMain Loudspeaker Wizard menu and temporary Dual Offset option. The latter sets the high word at 0x1188894 while calling the shared menu handler. |
| `0xD80AA0`, `0xD81970` | Capture section area and volume per unit width, validate/apply new width, and format/clamp the width input to 1–300 cm. The tests enter the arithmetic block at 0xD810FC. |
| `0xCF0FF0` | frmSpeaker Save. Capture the geometry block at 0xCF1CFA, and the Vrc block at 0xCF3AF3. The acoustic path is copied from editor +2520 to 0x118772C later in the form. |
| `0xD57E10` | L23 slider change. The bounded test enters the two redistribution branches at 0xD59074. The low word at 0x1188894 chooses fixed centre or fixed L12. |
| `0xE4C2B0`, `0xE4DC90` | Auto area handler and Con/Exp/Par interpolation kernel. The native fixture exercises the kernel and actual two-decimal formatting. |
| `0xDA86D0` | Auto path switch at 0xDA8C89. Mode value 3 excludes the port section from the path. |
| `0xDF0B10`, `0xE802F0` | Dual acoustic response dispatch. Both drivers share one driver type with separate rear chambers per driver, as described in the original help. The physical binding uses the separate two-driver solver. |

Source is the shipped Hornresp 60.60 help and the preserved pass-6 C saved from
the original EXE. The executable and sealed database were not modified. The
bounded fixture seeds prepared Variants and substitutes form control reads
and writes. It uses the shared VB/OLE formatter and Round implementation.
The fixture skips Windows form startup and full chart rendering. Full DAT record operations and original modal control behavior outside
the traced branches remain outside this boundary.

## Dual acoustic and electrical response

`0xE7BF90` couples the S2 and S3 driver pressures and flows. The closed L12
branch runs in reverse from the first entry. It can be eliminated using
`g = Zclosed/(Zclosed + Zdriver1)`, scaling both pressure and source impedance
of the first entry by g. The shared entry network then gives the junction
states. The physical first diaphragm flow is `(Psource1 − Pentry1)/Zdriver1`.
Both drivers inject with the same polarity. In `0xE802F0` each
driver's diaphragm-to-entry path is the identity or a cylindrical transfer.
An Ap1 caption plus positive fields Ap1/Lp and Ap/Lpt enables the two
cylinders in series. `throat_necks` takes those one or two ducts in order.
The native acoustic solve receives the same cascaded coefficients for both
drivers. The offset-port configuration reuses the Ap/Lpt and Apt control
slots, so this binding keeps that termination and the independent neck
selector mutually exclusive. With a port at S4, L45 remains
a closed side branch. Transform the parallel load of that branch and the
radiating offset port through L34. Open and stepped terminations instead
use all downstream sections leading to the last mouth.

`0xE98100` builds the current-driven source pressure from Bl × I/Sd and
source impedance from the diaphragm's mechanical impedance divided by
Sd², including its own rear air or chamber load. `0xE7F280` gives the dual
solver the corresponding voltage-driven source with the coil reflected
into mechanics. The Python solution uses the linear acoustic response
and back EMF to solve equivalent electrical terminal constraints. Series
uses common current, parallel uses common voltage, and Rg sees total
source current. Both paths keep each diaphragm's own displacement.

Drive selection in `0xE802F0` has a second solve when the form requests
constant diaphragm velocity, constant acceleration, or Pmax/Xmax. The
first solution provides the effective electrical and mechanical impedance
for each driver. For Vel/Acc the requested displacement is derived from
the specified RMS motion. For the limit case, the initial velocity is
sqrt(Pmax/Re Ze) × sqrt(Re Zmotional/Re Zm). The native Xmax comparison is
independent per driver, and the 99.9 mm setting bypasses excursion limiting.
These velocities determine two terminal voltages; the acoustic network
is then solved again. The displayed peak displacement uses the requested
targets, while reported complex flows come from the coupled solve. The
Power phase uses the native source voltage reconstructed from the initial
wiring and source resistance. `drive_mode` and `DualOffsetDriveLimits`
expose these controls. Native x86 comparisons include one-driver-only
clamping and both wiring modes.
The chart branch correlates the two rear source pressures using
sinc(k × L23), halves the resulting rear pressure squared, and uses
sinc(k × Path) for the signed front/rear correlation. Each separate
rear curve uses the individual unscaled rear power.

`calculate_dual_offset_tl_chart` follows the separate frmSpeaker graph grid
from `0xCEF970`: 532 logarithmic samples and one 2000×scale guard. Power
output selects mouth phase from −jQmouth, individual rear phase from +jQrear,
and combined phase from the signed sum of the complex mouth and rear flows.
The acoustic path affects the combined power correlation. The phase column
and its group delay use the signed flow sum. Low and high evaluations use
0.1×scale/10 on either side of the sample centre. The finite difference
at `0xCF039A` subtracts 360° for an upward jump strictly larger than 270°.
The original sequential cleanup applies to indices 3 through 531. The
core calculator frequency-grid sweep remains available separately.

The fixture invokes the original `0xE7BF90` acoustic kernel directly and
enters `0xE802F0` at `0xE8377F` after preparation. Its two source
callbacks are the original `0xE7F280` and `0xE98100`. It captures both
driver flows, outlet flow, electrical impedance magnitude/phase and peak
displacements from the native electrical and acoustic pass. The optional
chart branch also captures four SPL outputs at `0xE898B2`. The fixture
prepares the closed/stub and terminal loads and uses the original piston
and dry flare helpers. Tests cover both wirings, all four finite Ang
values, three- and four-section open lines, a stepped load, cylindrical
and flared ports, the optional cylindrical inner correction, exposed
backs, sealed rear chambers, vented outputs, and zero geometric path.

The physical binding covers finite dry and filled Con/Exp/Par/Cyl lines,
with exposed, sealed or vented driver backs. Prepared input validation
covers the existing Python parameter types. The source/terminal solver can
consume prepared complex matrices independently.

### Filling

The editor retains one Fr and signed Tal per section, supports a Ctrl-all
edit of either field, and switches all material off without losing the
settings. Save uses four Fr/Tal pairs and preserves the original ` -0`
string for no filling. A full fill saves Tal as positive 100. The numerical
Tal sign follows the original preparation, with positive values filling
from the mouth and negative values from the throat.

The material fixture runs the original `0xDF99B0` geometry split,
`0xE806EF` dual material propagation prefix, and `0x1164AF0` forward
coefficient assembly. It also exercises both original load kernels.
For the ordinary downstream path, `0x1165810` uses the forward matrix.
At the closed L12 end, `0x1165F30` uses physical reversal, which swaps
the diagonal coefficients while keeping the two signed cross terms.
The filled L45 stub in Offset Port remains oriented S4 to S5. Native
tests combine partial and full filling at L12/L23/L34 with the original
dual circuit and pressure/flow solve.

### Filter Wizard

F8 uses `cmdRecall(5)` on eligible speaker charts. The enable expression at
`0xDBBF16` allows both voltage states (0–1) only while the Pmax slider is hidden.
The command in `0xCEF970` hands the selected dry SPL, phase and group delay to
frmFilter. The Active and Equaliser tabs each combine the dry rows with the
selected filter's gain and phase. The centre phase uses the original VB
Round-to-even winding, and filter delay uses samples fixed at f−0.1 and f+0.1 Hz.
The combined delay goes through sequential outlier cleanup with the right guard.

`DualOffsetTLChart.filter_overlay(settings)` uses the selected radiation.
`loudspeaker_wizard_filter_overlay` accepts already prepared dry Power rows
for the ordinary Wizard. The fixture captures the original F8 enabled setter
and executes the Active tab row from `0x634121` through `0x634851`, supplying
the selected filter's three evaluated probe responses. The Equaliser tab uses
the same operations in its separate branch of `0x631AA0`. The underlying
crossover and equalizer arithmetic is covered by the filter-binding fixture.

### F9 chart files

`export_loudspeaker_wizard_chart(wizard, driver, chart='spl', file_format='frd')`
recalculates the selected Wizard samples. SPL supports TXT/FRD and uses
wrapped phase. Electrical impedance supports TXT/ZMA. Displacement supports
TXT/CSV. Use `driver_index=0` or `1` to select a Dual Offset TL diaphragm.
TXT, FRD and ZMA have tab-separated, fixed-width fields and a decimal point.
Displacement CSV uses the decimal choice and the corresponding delimiter.

The original `0xE10590`, `0xE11A30`, `0xE12E40` and `0xE14750` writers
evaluate 532 logarithmic rows when filling is off, followed by exactly
2000 × frequency scale. With active filling they evaluate 371 logarithmic
rows followed by exactly 2000 Hz. The x86 fixture checks both branch bounds,
the original Power heading, and the original two-stage numeric and width
formatting in SPL, Ze and displacement output. Python tests compare
first and last rows on calculated ordinary and filled Dual Offset TL systems.

### Direct U-frame Cardioid Auto

`u_frame_cardioid(geometry, effective_sd)` implements the coefficient update
in `0xDA86D0`. The target Ra is the ratio of 80 percent of the rounded
dipole spacing divided by sound speed to the frame compliance
`frame_volume/(air_density*sound_speed²)` in SI units. Rs is Ra times
the frame area. On entry to Auto the native loop increases the fill percentage
one point at a time. It uses thickness rounded to a hundredth of a centimetre
when finding the first Fr that fits the control. Entering an actual material
computes the required thickness to a whole centimetre, then the percentage
of the frame depth to a whole percent. The displayed final thickness follows
the retained percentage. The original reverse orientation stores an opposite
Tal sign.

`LoudspeakerWizard.set_cardioid_auto` and `.fit_cardioid_material` retain
the result in the editor, including upon return to Manual. Save exposes the
prepared long-face Fr/Tal record. The native fixture enters the air and geometry
calculation at `0xDB74DF`, skips slider access, then captures Ra, Rs, Fr and
internal Tal from both original orientation branches in both modes. Ten
original calls cover zero material, full and partial fill, and the Fr cap.
The calculator binder supplies the prepared filling on the long face.
Turning Filling off returns to a dry solve and retains Fr and Tal for Save.
The F9 export uses the same prepared filling and the original 2000 Hz cap.

### F6 Boxplan import

`import_boxplan_wizard(text, wizard, driver, import_driver=False)` applies the
geometry and preserves the current driver, corresponding to Ctrl+F6. The
default imports the Boxplan driver. The input is a heading and 45 positional
key=value lines. `0xE011E0` ignores an optional final line and validates the
current design and S2/S2S captions. The imported layout differs from the main
record driver order. Rows20–26 are Sd, Bl, Cms, Rms, Mmd, Le and Re.
The driver calculations in `0xD83FC0` identify these editor offsets from
their use in resonance, Qes, Qms and Vas. The
preparation in `0x11262B0` normalizes delimiters and flares, exports values
written to the original controls, and applies the range and formatting rules.

The returned `BoxplanWizardImport` contains a replacement Wizard, effective
driver, and the imported record entries with their captions. The record
retains chamber, path and limit entries for callers with separately prepared
settings. Its `.calculator_inputs()` method binds Ang, Eg, Rg and the updated
vent geometry for an existing typed port. The import clamps Rg to
−9999.99 through 99999.99 Ω and applies the original 0.00 format.
Negative source resistance goes into the original voltage divider
`I = Eg / (Ze + Rg)`. The fixture drives `0xDF4D97` through `0xDF51DF`
with prepared electrical and motional impedance and captures current,
diaphragm flow and displacement. The regression compares both a negative
value rounded on entry and the native lower bound.
Here the open Wizard is an ordinary serial horn or a single-driver
offset horn. The component does not choose or open a workbook file. The
original form has further geometry mappings for other system selectors.
Three x86 witness calls capture saved areas, lengths, flare captions,
driver values, volume, path and closed-mouth flag, and cover Ctrl retaining
all seven driver sliders. The slice starts after native text validation and
ends before UI recalculation. Text parsing and boundary behavior are tested
by Python tests.

### Driver and Chamber labels

`WizardDriverControls` retains the ordinary Wizard's drive mode and level,
dual voice-coil selection, isobaric arrangement and selected Thiele-Small
display. Changing Eg to Vel resets the level to 0.10 m/s. The next click
selects Acc at 100 m/s², and the following click selects Eg at 2.83 V.
These clicks are disabled while Pmax is visible. The Bl label switches
through Bl, Bls and Blp. Nd Series switches No → 2s through 9s → 2p through
9p → No. The displayed T/S values are prepared from the entered driver
parameters. The Re display clicks cycle fs, Qes, Qms, Qts and Vas.

`WizardChamberControls` rotates Sp1 through Sp9 and edits either the nominal
moving mass or the additional mass per diaphragm. The QL reset writes
slider position 70 for QL 7. Tick 201 selects Lossless. Provide the prepared
vent tuning frequency and native chamber compliance when applying a finite
QL setting. The calculator binder and F9 chart export accept both control
objects with the prepared Wizard. Closed-box Qtc is available with the
existing `closed_box_resonance` calculation.

The fixture calls original handlers `0xDBF490`, `0xDBFBB0`, `0xDC8F30`,
`0xDC8980`, `0xDD0830`, `0xDCBCC0`, `0xDC58E0` and `0xDC8560`. It captures
the drive default, coil index, fixed-area driver counts, T/S selector,
passive count, QL reset tick and passive mass mode. Python tests run the
prepared calculator through the resulting changed acoustic and driver state.

### Path and Lp/Lpt

`LoudspeakerWizard.set_auto_path(True)` calculates the spacing between the
offset vent or passive radiator and the diaphragm. The three-section path
uses L23, the four-section path uses L23 + L34. The folded OD3 path uses
the two apertures and exterior lengths in `0x1180330`. Switch to Manual to
retain the current value or set a new value with `.edit_path(length_cm)`.
Use `radiation='combined'` with the calculator binder to apply the spacing.
The dual editor retains its own inter-driver path calculation and also
accepts Manual path edits. Save reports the retained path.

`WizardPortControl` captures the entered port area and length. A rear Lpt
double-click toggles end correction. The offset Lpt cycle is Cyl with end
correction, Cyl without it, Con, Exp, Par, and back to Cyl with correction.
For a tapered offset port supply Apt as the other aperture. Lp cycles Con,
Cyl, Exp and Par. The front adaptor and absorber use the adjoining horn or
stub throat as their second aperture, and the offset throat adaptor uses
Cyl. Both Wizard editors accept the appropriate `port_control=` selection,
`cycle_port()`, and save the record values, captions and correction flag.
The ordinary calculator binder accepts front chamber geometry and an SH stub
when selected. Its vented OD/OD1 branch binds a typed offset vent and its
one- or two-driver relative path. A separate prepared `offset_selection=`
can carry a special-offset passive radiator.

Native tests execute the accepted Lp and Lpt portions of `0xDC3BD0`,
including the original cylindrical correction calculation. They cover
native `0xDC95B0` Path mode flips and `0xDA86D0` recalculation for the
three- and four-section offset routes. Public tests exercise prepared rear
vent, normal throat adaptor, SH absorber, OD/OD1 and dual offset ports.

Build with `python analysis/recovery/loudspeaker-wizard/build.py`, then run
`python analysis/recovery/loudspeaker-wizard/validate.py`.

### Save to a design library

`wizard.save().apply_to(existing_record)` writes the prepared main-control
values into the labelled design. It preserves the stored rear-volume unit
and the second tapped port, and writes the individual filling pairs, manual
or automatic path and end-correction state. The filling preview switch
retains the entered material. For changed ordinary Con/Exp/Par sections,
the original main refresh at `0x909df0` updates the cutoff, mouth tangent
or circumference ratio, and the single-section throat tangent. Supply
`sound_speed_cm_s=` to reproduce a session using custom air constants.
Use `record_exchange_to_dat(edited, template=original_raw)` to preserve
storage-only information before replacing the library record.
