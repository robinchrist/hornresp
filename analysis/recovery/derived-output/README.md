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
extrapolated levels in red. The standard chart spans 435 frequency bins.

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

Operations 381–384 enter the shipped front, rear, combined and exact-cancel
power branches of 0x10d8070 at 0x10e2382, 0x10e1f5c, 0x10e1ade and
0x10e14ac. They stop after the original efficiency store. Operation 381 also
exercises the original division call at zero electrical input.
