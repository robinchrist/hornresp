# Driver Front Volume

The packaged help's Driver Front Volume tool takes six dimensions in
millimetres. D1 is the inside diameter of the mounting sealing strip,
D2 is the inside diameter of the diaphragm suspension, and D3 is the dust
cap diameter. H1 is the sealing strip thickness. H2 and H3 are the depths
from the mounting plane to the cap edge and center.

`driver_front_volume(d1_mm, d2_mm, d3_mm, h1_mm, h2_mm, h3_mm)`
returns `DriverFrontVolume(volume_cm3, cross_section_cm2)`. The area
is the profile cut through the driver axis. Add `volume_cm3` manually
to the calculator's Vtc in cm³. The `volume_litres` property converts
the result for records displayed in litres. The function accepts
fractional millimetres.

The original `frmVolume` draw callback at `0xffdd70` divides diameters
by two before the numerical mode selector at `0x1000aba`. Both modes
sum the sealing-strip pocket and the straight cone region from D2 to
D3, then subtract the signed dust-cap segment. For cap radius `r`
and edge-to-center sag `s = H2 - H3`, the spherical segment is
`π*s*(3*r*r + s*s)/6`. The cross-section uses a circular segment of
signed radius `R = (r*r + s*s)/(2*s)` and center offset `R - s`.
Its branches cover the flat cap, either hemisphere, and a general
circular cap. The original display rounds to two decimal places. The
Python result keeps the numeric values before display formatting.

The form's constraint handling in `0xffc360` orders the diameters,
keeps H2 at least H1, and limits the cap center depth to a radius on
either side of H2. The typed solver validates those geometric bounds.
The original textbox presets, clamping and 2D UI rendering are outside
this entry point.

## Validation

```sh
python analysis/recovery/driver-front-volume/build_native.py
python analysis/recovery/driver-front-volume/validate.py
```

Operations 1 and 2 enter the original mode selector with the prepared
radii and heights. They execute the numeric instructions through the
assignments at `0x1000dd6` and `0x1001436`, then capture the results
before formatting. The fixture supplies the original numeric VB6 type
operations and runs the original x87 arithmetic directly from a
private executable image. Eighteen calls cover convex, concave, flat,
both hemispherical limits, a fractional example, a seal with no cone
height, a zero-width cap and entirely zero dimensions.
