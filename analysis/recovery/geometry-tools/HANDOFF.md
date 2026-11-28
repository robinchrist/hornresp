# Hornresp geometry and construction tools

The supplied Help file describes Throat Adaptor Designer, Rectangular Port
Tube, Lpt From Helmholtz Frequency, the Wizard Path Auto switch, and Export
Horn Data. The headless tools in `hornresp_geometry_tools.py` use the same
unit boundaries as their original form calculations.

## Throat adaptor and port tools

`design_throat_adaptor(D1, D2, A1, A2)` takes millimetres and degrees.
For the expanding transition, `d = (D2/2-D1/2)/(sin(A1)+sin(A2))`,
`length = d*(cos(A1)+cos(A2))`, and
`R = d*tan((π-|A2-A1|)/2)` (`0x4c0280`). Equal angles give a straight
wall. The arc center uses the chord and its sag geometry. The radius
and tangent profiles pin their first and last rows to the input
endpoints. The tabular portion of the original `0xfce790` export gives
axial length, area, radius, and tangent angle in mm, mm², mm, and
degrees. Its automatic length increment is the smallest suitable
1/2/5 size divided by 100. The public export also accepts an explicit
increment and returns text with six digits after the decimal point.

`rectangular_port_tube` covers the three `0x10ad7e0` conversions.
Given simulation area and length, specify either one of width and
height. For the inverse, specify the physical height, width, and
length. The simulation and physical tubes have the same area.
The length relation adds circular radiation and inner corrections and
subtracts the rectangular end correction. For short half-side `s` and
short-to-long side ratio `t`, the rectangular correction is
`s*((2/(3π))*(t+(1-(1+t²)^1.5)/t²)+(2/π)*ln((t+sqrt(1+t²))/t)+ln((1+sqrt(1+t²))/t))`.
Volume is in litres.

`tube_tuning_frequency` binds the already-qualified reflex resonance
search to the entered port length. The `0xfefe30` form and
`0x1182760` kernel share their fixed-point estimate, two-decimal
inner correction, and 0.1 Hz dip search. `design_tube_length`
implements the `0xff0f80` inverse bracket, 0.001 cm stop and
0.01 cm rounding. The form rejects a computed length below 0.1 cm.

## Acoustic paths and construction profiles

`dipole_path_length` transcribes the native aperture and depth
correction at `0x1180330`. It returns both acoustic legs and the
nearest-tenth sum used by the combined chart. The folded-baffle
route scales both equivalent aperture radii using the space factor.
The other route scales the first radius, retains the second radius,
and can suppress either prepared depth when its open-end flag is set.
The factors at Ang 0.5/1/2/4 are 1.8/1.6/1.2/1.
`offset_path_length` applies the `0xc193b0` one-decimal axial
length setting, using an extension where present. `acoustic_path_length`
computes a straight separation when centers are supplied as coordinates.

`schematic_profile` samples continuous calculator segments in local
centimetres. It includes circular section rows, rectangular width
or height taper (Con, Exp or Uni), and regular polygon petal rows.
Calculated area is preserved when deriving rectangular and petal
dimensions. The original rectangular dimensional helper is
`0xfbb420`. Side and top panel lengths accumulate the local arc
estimates from `0xfca120`, averaging overlapping intervals as in
`0xfaea90`. The Python output uses chord lengths when the local
circle is degenerate or the native expression has no real result.
`HornSchematic.export()` emits native tabular construction sections with
six decimal places, CRLF, blank lines after headings and between sections,
and tab/comma/semicolon delimiter selection. Rectangular rows include the
segment's taper name. The formatter uses the OLE packed-BCD canonical
number, then fixed-point half-up rounding and the selected decimal sign.
`plot_horn_schematic()` plots both walls in physical coordinates. The original column layouts
are circular at `0xfb5c11`, rectangular height and width flare at
`0xfb7996` and `0xfb7a17`, and petal at `0xfb8b31`. The petal
radius is the polygon circumradius and the last column is the number
of petals.

The standard rows use the native flare slopes from `0xfaea90`.
Sph uses a 0.000001 cm backwards secant in the internal generatrix
coordinate. Rad and Tra can take the two already prepared endpoint
angles with `endpoint_angles_degrees=(throat, mouth)`. Standard Le
Cléac’h interpolates the stored radii and slopes separately and follows
the native search on the returning lip. The standard grid accepts a
user-selected axial increment, including for Le Cléac’h.

`exact_le_cleach_profile` and the `schematic_profile(..., exact_le_cleach=True)`
selection run the separate `0xfccc90` Exact Profile construction. The
step along the wall is one 2000th of the cutoff wavelength.
Each turn solves for the target hyperbolic-exponential area by
bisection over a half-turn. The growing prior-arc contributions
are accumulated from their length and squared-length terms. Native
reported tangents look one row ahead and the last length, radius
and area are independently interpolated to 360 degrees. Entered
mouth area and axial length do not enter this calculation.

The standard Le Cléac’h route reuses the underlying profile sampler
already qualified in the profile fixture. Construction preview exposes
the diameter, width, height and petal panels. The width/height order
follows the chosen flare. The flat wall panels use the corresponding
developed side/top lengths. An entered increment equal to the segment
length develops the wall using a midpoint then emits the endpoint pair.

`horn_wireframe()` implements the single circular horn viewer's
`0xff4820` mesh. It uses 30 circumferential intervals, meridians and
rings, an axial center at half the maximum forward extent, and a common
scale of 400 divided by the larger full dimension. Returning Le
Cléac’h rows use the maximum axial extent. The `0x10b0a30` projection
consumes the two native angles, both 90 degrees on reset.

`schematic_system_volume` binds the existing segment volume kernel to
the `0xe8a7a0` View Schematic total. Pass the other prepared chamber
and duct contributions in litres. The native sum rounds each of up to
eight component slots to .001 litre before adding. The native infinite
branch reports `Infinite` in the title. System topology event handlers,
form placement, original naming and output dialogs remain open.

## Validation

```sh
python analysis/recovery/geometry-tools/build_native.py
python analysis/recovery/geometry-tools/validate.py
```

Operations 1–4 execute original Designer length/radius and all three
rectangular tube conversions with prepared numeric form fields.
Operation 5 runs the original automatic dipole path function.
Operation 6 runs the original wall arc calculation. Operation 7
executes the native inverse tube loop and rounding with a fixed analytic
dip callback. The full real-driver path is exercised by the Python
round-trip test and the separate existing native reflex-tuning gate.
Operation 8 runs the three original rectangular flare calculations.
Operation 9 executes the full original Exact Le Cléac’h callback and
captures the count and four numeric columns before VB array cleanup.
Three profiles cover T=0, T=.5, and T=1 with first, interior, and
interpolated terminal rows, within 1e-8 in their physical units.
Operation 10 executes the original standard construction row branches
with prepared form fields. It covers first, interior and last rows
for Bes, Hyp, Obl, Rad, Sph, Tra, Con, Par and Exp, and also forward
and returning Lec interpolation with prepared sample geometry.
Operation 11 captures the geometry and edge callbacks of the wireframe
renderer for two prepared profiles. Operation 12 runs the original
camera matrix at the reset and rotated angles.
Operation 13 runs the original View Schematic volume aggregation and
the finite/infinite selector with prepared component slots.
The formatting fixture runs original VB6 `rtcVarFromFormatVar` with
OLEAUT's fixed-decimal formatter and the original Print File worker.
It passes the original EXE descriptors and headings to the runtime,
supplies an in-memory file buffer in the write path, and skips runtime
SEH registration in the private DLL image. The tests compare complete
tab/comma/semicolon byte strings for circular, rectangular width,
rectangular height, petal and throat adaptor records.
The private fixture replaces Windows SEH and the necessary VB form/API
boundaries. It uses the original executable arithmetic directly and
leaves the executable and IDB unchanged.
