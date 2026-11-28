# Derived charts

The Loudness menu handlers at `0x83b030` and `0x83b240` use the two adjacent
ISO 226:2023 contour entries in frmMain `0xa0ac00`. The coefficients are
stored in the executable. For each adjacent frequency the method subtracts
the threshold excitation from the SPL excitation, divides by
`(4e-10) ** (0.3 - alpha)`, adds `10 ** 0.072`, and takes
`(100/3) * log10(result)`. It interpolates the two phon outputs on a
log-frequency scale. Only levels strictly between 20 and 40 phon use
`(phon/40)**2.86 - .005`. All other levels use `2**(.1*phon - 4)`.
The original log returns NaN at an undefined excitation. The display marks
extrapolated levels in red. The chart writes the same 435 bins (native indices 50–484) in both frequency
ranges. In the lower range its last displayed frequency is 1000 Hz. The
original returns NaN below 20 Hz. The scalar lookup also supports the last
contour at 12500 Hz and holds its value above that frequency.

Build with `python analysis/recovery/derived-output/build_native.py` and
run `python -m unittest discover -s tests -p test_derived_output.py`.
Operation 380 executes the entire original contour method, with four bounded
numeric Variant work arrays. Tests cover table knots, between-knot values,
20/40 phon transitions, below-threshold SPL, and the calculator sweep.

The point calculator exposes `point.power_report` in watts. Front, rear and
individual enclosure-port selection use the selected source. Combined power
adds the source watts before multiplying by the number of speakers. Spacing
and directivity affect the SPL display. The electrical denominator uses
`abs(I_system)**2 * Re(Z_speaker_array)` at the driver terminals. The Driver
Power chart divides it by the product of the speaker counts and the four
prepared Nd counts. This preserves filter attenuation in driver watts while
nonzero scalar transfer cancels from efficiency. Zero excitation produces
undefined efficiency (`None` in the report and a gap in the chart).
`sweep.power_chart()` returns efficiency in percent. Its other quantities
are `driver_power`, `electrical_power` and `acoustic_power`.

The Band Pass form has a separate driver-power convention. It multiplies
its input-power display by the filter magnitude once. The point report
preserves that displayed wattage and its ratio to radiated watts. The
Efficiency chart follows the help's filter-independent definition, using
terminal current squared times the real part of the array impedance.
At a gain of 0.25 the Band Pass driver-power chart falls by four, terminal
and acoustic watts fall by sixteen, and the Efficiency chart holds its value.
[Original Band Pass power stores](../enclosures/README.md)

Operations 381–384 enter the shipped front, rear, combined and exact-cancel
power branches of 0x10d8070 at 0x10e2382, 0x10e1f5c, 0x10e1ade and
0x10e14ac. They stop after the original efficiency store. Operation 381 also
exercises the original division call at zero electrical input.

Use `point.station(name)` to read local complex RMS pressure and flow and
their peak pressure/particle velocity. The solver retains the selected
throat, mouth, diaphragm, passive radiator, port inlet/outlet, unstepped
minimum area and CH2 S4 as applicable. Port inlet values undo the original
outlet transfer at the effective port length. Combined radiation exposes
diaphragm states and power. The native local output branch at 0x10bfa04
(operation 385) converts cgs complex flow and pressure to SI peak values.
The port Strouhal number is the port radius divided by peak particle displacement.

`point.diaphragm` gives front/rear/total peak pressure, force, peak velocity,
acceleration and electrical impedance phase. For the total it subtracts the
two physical face pressure phasors before taking the magnitude. Use
`sweep.mechanical_chart(quantity, location=..., side=...)` for these charts,
passive displacement, particle velocity or Strouhal number. Locations use the
names in `point.acoustic_stations`.

`point.throat_impedance` reports complex MKS acoustic ohms and native
normalized impedance, Z S / (rho c). The offset and coupled paths distinguish
the outward branch impedance from the load across the driver. For PH1–PH4 the
throat plane is S2. In PH2 the native program derives throat flow from the
propagated mouth pressure and the main transfer matrix. The original arithmetic
is covered at three frequencies for all four PH layouts and OD3 by operations
386–390. These execute the original topology/source/pressure calculation up
to the normalized reactance store. Conventional and OD–OD2 tests compare
the two normalized fields from the independent topology fixture.
