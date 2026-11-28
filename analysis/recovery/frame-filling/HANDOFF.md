# U-frame and H-frame filling

An active frame face is a constant-area Con record terminated by the
original circular piston load at the frame area. The short face of a
U-frame uses Sd, with no cylinder or material transfer. The native
short-face boundary is depth <=0.1 cm.

The Wizard uses segment 1 for the front face and segment 4 for the rear
face. Segment 4 runs in the reverse direction relative to radiated flow.
Equal outward partial placement therefore stores opposite signed Tal
values on the two faces. For example, 35 percent filled from the mouth
has stored Tal +65 on the front and -65 on the rear. Either signed
100 percent fills the complete tube. Zero resistivity or zero percent
leaves the path dry.

`0xDF99B0` prepares the split and the original material prefix at
`0xE806EF` prepares the complex propagation coefficients. The ordinary
front load/propagation pair is `0x1165810`/`0x11667F0`. The reversed
rear pair is `0x1165F30`/`0x1166F10`. The Wizard forward caller
`0xDD5830` selects those two propagation directions. Both outward paths
can use the ordinary portable constant-area transfer when given
outward-normalized filling percentages.

In `0xDF0B10`, the original power selection at `0xDF587E` replaces the
front face input watts when filling is enabled and the front face is
long. The power at the front mouth is Re(Zrad) × |Qmouth|², with the
original cgs watts conversion 10^-7. A short exposed front face retains
its face power. The compound-derived frame flags always select the
mouth formula for the rear face. With loss, the power absorbed in the
material contributes to diaphragm loading but is excluded from
reported acoustic radiation. The combined acoustic power report sums
both mouth powers before applying any interference to far-field SPL.

## Verification

Run `python analysis/recovery/frame-filling/build_native.py` after building
the Wizard's Hypex runtime, then
`python -m unittest discover -s tests -p test_frame_filling.py`.
The private fixture reuses the prepared Wizard split and both original
load routines. It calls both original propagation routines, then enters
the original power block at `0xDF587E` and captures watts when it reaches
`0xDF5A3C`. The adapter supplies the driver volume velocity and the
computed terminal and radiation values at these boundaries. The tests
also exercise the complete Python point calculation through front, rear,
and combined selection.

The request contains the 32-bit operation tag 24 and 12 doubles.
Bit 8 selects the rear mouth sample. The inputs are frequency, frame
area, Sd, space factor, front/rear depths, front/rear resistivities,
front/rear native Tal, and complex driver volume velocity in cm³/s.
The 10 doubles returned are the complex front/rear input loads, selected
complex mouth volume velocity and pressure, and both radiated watts.
The native tests cover mirrored U-frame orientations, both partial
signs and both full-fill signs, and H-frames with unequal material,
one dry face, and bypassed filling.

## Off-axis pressure and polar pattern in the Loudspeaker Wizard

With the Power selector on Combined, the separate Pressure view uses two
coherent sources. At `0xdf72c1`, the Wizard sums the front phasor and the
rear phasor delayed by `k d cos(angle)`, then takes the magnitude. Their
amplitudes come from the individual outlet watts. Front and rear use the
phase of i times front flow and −i times outward rear flow. The rear delay
uses the original rounded acoustic-centre spacing. The derived polar display
in `0xe29cb0` normalizes the 0–180 degree samples to their largest lobe and
subtracts the combined power SPL to produce the directivity index.

Call `calculate_wizard_baffle_pressure(frequency, wizard, driver)` and use
`.spl(angle)`, `.pressure(angle)` or `plot_pattern(result.pattern())`. The
frequency grid's F9 writer accepts `chart='pressure', angle_degrees=...`.
It uses angular SPL with the original *front* phase reference from
`0xdf79e4`. The native pressure chart floors levels below −150 dB to −990.
Operation 25 executes the original two-source phasor sum in 60.60.
Fifteen angular comparisons include a flat baffle and both orientations
of the resistively filled U-frame, plus a separate public FRD check.
