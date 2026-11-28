# Angular response, directivity index and beam width

`hornresp_directivity.horn_directivity` accepts frequency in Hz, throat and mouth areas in cm², length in cm and sound speed in cm/s. It returns the amplitude pattern, the on-axis directivity index, the correction at the selected angle and the peak amplitude used for polar normalization. `Piston`, `Cosine`, `Cyl` and Hornresp's ten entered profile names are available.

| Selector | Routine | Geometry and pattern |
|---|---|---|
| 3, 4 | `0x111b8f0` | Piston using diaphragm or prepared passive radiator area |
| 5, fixture code | `0x111b4a0` | Absolute cosine for combined baffle radiation |
| 10, 20 | `0x10ccf20` | Conical spherical wavefront. Equal end areas dispatch to exponential with zero flare |
| 11, 21 | `0x10cea80` | Exponential aperture from a bisection on flare angle and piston angle. The cylindrical aperture uses the full radius |
| 12, 22 | `0x10f5d80` | Parabolic aperture using the full mouth radius |
| 13 | `0x10cac90` | Bessel power-law flare and weighted curved/planar aperture |
| 14 | `0x10cfdc0` | Hyperbolic T flare and weighted curved/planar aperture |
| 15 | `0x10d29f0` | Le Cleac’h contour from `0x10c7fa0`, interpolated on a radius-angle threshold |
| 16 | `0x10d3bf0` | Oblate curved wavefront, using the throat angle in degrees |
| 17 | `0x110d270` | Radial arc and weighted curved/planar aperture |
| 18 | `0x10d5190` | Spherical contour from `0x10e3100`, interpolated on a radius-angle threshold |
| 19 | `0x10d6110` | Tractrix aperture, using the floored cutoff area and radius-angle threshold |

Pass `parameter` for the Bessel exponent, Hyp/Lec/Sph T, oblate entry angle or radial curvature radius. Pass `cutoff_hz` for Lec, Sph and Tra. A zero Le Cleac’h mouth area uses the entered `mouth_tangent_angle`, including through `ProfileHorn`. A zero spherical mouth area takes the end from the entered axial length and the Sph constructor. The radial geometry reconstructs the two end angles and the curvature ratio from the circular arc, exposing those inputs directly to the original kernel in validation.

The curved kernel sums unit phasors at equally spaced positions across the aperture. The sum uses the cosine of each position plus the observation angle, multiplied by the wavefront's phase radius. Integrated index weights the squared amplitude relative to axis by the sine of the angle. For piston-derived profiles, the pattern is `abs(2*J1(k*r*sin(theta))/(k*r*sin(theta)))`. Exponential, parabolic, tractrix and the planar component of the blended kernels suppress amplitudes from the first local minimum onward after computing the integrated index. Sph and Lec also use this first-lobe cutoff. Mode 4 applies the closed-form piston limit to the curved/blended index, or replaces the planar index with `10*log10(1+(k*r)**2)`.

The angle/control dispatcher is in `0x8d2bf0` and the angle-response bindings are in `0x9ba6a0`. Front auxiliary controls 33/29/32 provide throat area, mouth area and length. Rear controls 16/17/18 supply the analogous values, with auxiliary code 21 rear reading control 29 and using zero flare. The passive piston flag is selected with caption `Cmp`; setup multiplies the passive diaphragm area by its count at `0x79a390`. The ordinary chart selector admits a single passive diaphragm. The independent `Masked` acoustic option changes the power reference upstream and has no angular-kernel switch.

Both calculator entry points bind the same selected aperture. The front Horn and Horn 1 selectors in `0x8d2bf0` check the L23 caption and nondecreasing areas. A prepared four-segment CH or CH1 has three active front sections and one eligible rear section. The rear Horn 2 selector reads the fourth segment's areas separately, including when the front branch has a throat adaptor. An active direct-radiator frame uses the cylindrical aperture at the frame area. The exposed face uses driver Sd and the combined open-baffle pattern uses cosine.

The menu disables angular tools for Ang=0, maximum-output mode, thermal mode and the additional-speaker flag. `0xc617e0` case 8 sets that flag from the product of `1187970` and `1187714`. For piston selection on driver faces, `0x8d2bf0` separately compares text control 27, Nd, against the literal “1”. `0x992590` parses the fixed-area and area-stage counts from the same control into independent fields. At `0x817ef0`, only the area-stage pair scales Sd. Hypex preserves all four counts in the prepared driver so a fixed-area count by itself takes the exposed diaphragm outside the bare Nd selector. A passive outlet has its own single-diaphragm count gate.

Typed enclosure and special-offset models bind the native angular kernel to the emitted outlet from their recovered acoustic solvers. For coupled offset CH1 that means the opposite fourth-segment horn or the side port, according to the typed radiation selector. Enclosure ordinal selectors index the emitted radiator list. Native angular calls verify this composition using the resolved aperture and base SPL.

Payload generation and rendering are traced separately. `0xc26380` and `0xc66a70` request one-degree pattern sampling for the individual polar pattern and beam-width tools. The DI integration stride remains the space-dependent default. `0xc67020` computes the angular response over a frequency grid. `0xca4c00` computes full integer-angle map bins and interpolates the intermediate half-degree positions in dB. Peak-normalized patterns and axis-relative map corrections use different divisors. `0x10b2d60` interpolates the first strict drop below -6 dB, clamps to twice the angular range, and replaces exact 82 degrees with `2*acos(.75)` in degrees.

The Matplotlib pattern, map and curve readouts snap to sampled coordinates. Click or drag to set the cursor and use the arrow keys to step through samples. Home and End select the first and last horizontal samples, and Escape clears the cursor. The pattern reports its signed angle, peak-normalized amplitude or dB, and directivity index at that angle. Its dB display follows the -40 dB floor in `0xc26380`. That routine also enables the ka label for a direct front (`118728a`) or a regular rear passive radiator (`1187728`) and hides it for a compound rear outlet. The chart displays the value from `0xc22f70`, `ka = (2πf/c)·sqrt(Sd/π)`, to one decimal. A passive outlet keeps the driver Sd in the label and uses passive diaphragm area for the angular calculation at `0x111b8f0`. The 60 dB absolute and 40 dB axis-relative map spans come from the two color-scale loops in `0xc33bf0`.

## Native evidence

```sh
python analysis/recovery/polar/build_native.py
python analysis/recovery/polar/validate.py
```

The fixture uses the mapped original EXE, bounded numeric control and Variant stubs, and patches for Windows SEH bookkeeping. Angular calculations, geometry constructors and the beam-width helper execute from the original image. The fixture runs the selected functions with explicit prepared inputs. Windows menu and chart rendering are outside this execution boundary.

- 350 samples a requested range of the pattern with zero profile parameter.
- 351 supplies a profile parameter or Tra cutoff and samples positions 15 through 20. These packets use `(code,f,At,Am,L,angle,space,c,max,pattern_stride,DI_stride,last_field)`. Codes 20–22 bind front auxiliary controls. Add 100 to a profile code to select the rear branch. Code 4 supplies different driver Sd and prepared passive-radiator area to distinguish the piston selector.
- 352 takes the same packet as 351 and runs the original beam helper on the kernel result. For this operation use pattern stride 1. It returns beam width in the last field.
- 353 runs selected geometry-aware calls with packet `(code,f,At,Am,L,angle,space,c,geometry0,parameter,geometry1,geometry2)`. Rad supplies throat and mouth angles in `geometry0` and `geometry1`, and curvature ratio in `geometry2`. Lec/Sph run their original constructors. Supply cutoff in `geometry0` and Le Cleac’h angle selection in `geometry1`. Dense sampling and the native space defaults are used.
- 354 uses the 351 layout with the input power-reference SPL in the last field and a zero shape parameter. After the selected angular kernel it runs the original level calculation at `0x9bb748..0x9bb7e3`. This stores the sum of the supplied input SPL and kernel correction, less `10*log10(4/space)`.
- Each output begins with correction, peak, axis amplitude and the selected amplitude. Six adjacent sampled amplitudes follow. Operations 352 and 354 replace the sixth with beam width or corrected SPL.

The receipt includes original calls, raw packets, source and fixture hashes, and the unchanged EXE digest. Native BSTR parsing is outside the fixture. The tractrix formatter receives a value that has already been floored to hundredths by the original instructions and passes that numeric rendering back. Extreme or nonphysical geometry, sweep state across Windows events, and UI caption coercion are outside the comparisons.
