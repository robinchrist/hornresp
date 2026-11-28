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
`HornSchematic.export()` emits tabular construction sections with
six decimal places and `plot_horn_schematic()` plots both walls
in physical coordinates. Point capture, rendering and table
assembly use the same profile rows.

The numeric profile scope uses the standard Le Cléac’h sampling
already qualified in the profile fixture. The optional Exact Profile
branch in `0xfccc90`, intermediate spline or export helper operations
not covered by the tested routes, the full multi-panel application
schematic, and byte parity for the original VB transfer form remain open.
The plot uses a headless Matplotlib axes rather than the host's drawing
surface. Original file naming and output dialogs are outside this scope.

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
The private fixture replaces Windows SEH and the necessary VB form/API
boundaries. It uses the original executable arithmetic directly and
leaves the executable and IDB unchanged.
