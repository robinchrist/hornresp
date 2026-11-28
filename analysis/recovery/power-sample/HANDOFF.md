# Acoustical Power Sample

`calculate_power_sample` solves the requested frequency before forming the
detail report. `power_sample_report` also accepts an existing point and the
same enabled `DriveLimits` or corresponding unheated point.

In thermal mode, the Sample handler at `0xCC3A2D` temporarily writes 1 to
the resistance multiplier at `0x1187A34`, runs the cold calculation, restores
the saved multiplier, and runs the heated calculation. It rounds the cold
and heated SPL independently using VB Round at four decimal places and
formats their difference. The difference is cold less heated. The thermal
flag stays active through both solves and still bypasses the active filter.

The maximum-output report labels original constraint identifiers 1–5.
Only enabled constraints produce detail rows. The Sample handler formats
solved peak displacement at `0x11884D4` when an amplifier or driver power
limit wins. When diaphragm displacement wins, it reports the configured
Xmax at `0x1187BE0` and uses the highlight color. The native text prefixes
the displacement magnitude with ±.

## Second harmonic

The Sample uses the selected horn's power before the speaker-array count is
applied. Let S be the first throat area in cm², W the native power in watts,
ρ the density in g/cm³, and c the sound speed in cm/s. The pressure term is
`sqrt(100000 × c × ρ × W / S) × 120.15 / (1.403 × 101300)`.
The report multiplies that term by a flare-dependent factor and divides by
sqrt(2). Equal entered areas use the original cylindrical branch. Exp uses
the area-derived cutoff and, for finite propagation, the attenuation factor
`1 − exp(−log(Smouth / Sthroat) / 2)`. Con, Par and Hyp with T above 10
use the original T=10 integral and its surrogate-volume ratio. Other Hyp
settings use their own integral from `0xCCE9A0`. The fallback applies the
exponential-to-entered volume ratio. Profile volumes in these ratios are
formatted to three decimal places. The original overflow row appears only
above 100% before formatting.

`calculate_power_sample` binds the first segment for normal front and CH/CH1
front configurations. This includes ProfileHorn and Hypex sampled transfers.
In the Le Cléac’h branch the original exponential flare calculation caps the
entered mouth area at the area of the maximum axial station. Its surrogate
volume still uses the entered area. Automatic Sph and Lec mouth inputs
recover the stored visible area from the corresponding native profile shape.
The prepared `second_harmonic_distortion` entry point accepts the acoustic
power and optional stored subject volume explicitly.

The native front gate at `0xCC5D37` requires the front radiation selector and
the L23 caption. The independent second-horn gate at `0xCC7F9D` requires the
rear radiation selector and one of the CH or CH1 topology flags. Those cases
use the L45 fields. The combined selector omits both rows. Direct-radiator
and other topology bindings remain outside the qualified harmonic mapping.

Build with `python analysis/recovery/power-sample/build.py` and run
`python -m unittest discover -s tests -p test_power_sample.py`. The private
x86 image enters the original Sample dialog at `0xCC3A2D` and `0xCCAEC8`.
The thermal fixture supplies the two SPL results at the solver call and
captures multiplier transitions and output. The maximum-output fixture
supplies the solved displacement, configured Xmax and constraint identifier,
and captures the original formatter and print calls. The harmonic fixture
enters both original numeric bodies at `0xCC621A` and `0xCC8327`. It
supplies prepared volume results and executes the original Hyp integral
and report formatter. ProfileHorn checks obtain the subject and surrogate
volumes from the original profile fixture, including the Lec cap and automatic
mouth geometry. The fixture also executes the original radiation gates.
Python tests exercise ordinary, thermal, maximum output and compound rear
solver entry points.
