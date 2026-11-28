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

Build with `python analysis/recovery/power-sample/build.py` and run
`python -m unittest discover -s tests -p test_power_sample.py`. The private
x86 image enters the original Sample dialog at `0xCC3A2D` and `0xCCAEC8`.
The thermal fixture supplies the two SPL results at the solver call and
captures multiplier transitions and output. The maximum-output fixture
supplies the solved displacement, configured Xmax and constraint identifier,
and captures the original formatter and print calls. Python tests also
exercise the ordinary, thermal and maximum-output solver entry points.
