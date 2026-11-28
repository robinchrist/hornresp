# Wavefront simulator

WavefrontDesign holds a 27, 45, 81 or 135 element square with cell dimensions in centimetres. It has wall, line and box editing, point drives, signed two-sided diaphragm drives, and native .wfs load and save. WavefrontSimulation advances the persistent field, reports visible signed pressure and elapsed seconds, and flags fewer than seven cells per wavelength. A sound speed of 34400 cm/s is the default.

wavefront_from_horn binds a continuous one-to-four-segment Con, Exp, Par or Cyl record to the original Current Record raster boundary. The two resolutions allocate 51 or 85 longitudinal cells when the horn length exceeds its maximum diameter. Otherwise the maximum radius spans 25 or 42 cells. The raster first rounds section radii to cells and fills changes in radius across each axial column. A closed mouth fills the final aperture. The front source occupies the first visible column. wavefront_piston_in_baffle supplies the original 100 cm preset at 45, 81 or 135 elements.

plot_wavefront returns Matplotlib axes with an attached wavefront_editor. A standalone plot includes simulation, scale, edit, source and file controls. Space starts or stops, Enter advances one frame, and Escape stops or cancels a pending shape. Mouse clicks and drags paint or erase and arrow keys continue from the last edited element. Shift selects line endpoints, Ctrl selects opposite box corners, and Alt selects point or diaphragm endpoints. Source readouts show nondefault polarity, power and delay. The source options accept delay in elements, milliseconds, centimetres, or degrees. Changing resolution preserves the centered design and scales the visible window by its cell count. The editor resets the wave field on edits and settings changes.

## Original boundaries

- frmWavefront, object 43 in vb6-objects.json, owns the 62 form methods. Local help at lines 1248–1277 covers the simulator and custom designs. The menu entry is 0x858080.
- 0x1004eb0 initializes a .25 internal phase increment, a 20-element halo and the frequency table. 0x10049e0 calls the iteration and renderer from Start. 0x100b830 allocates pressure, quadrature, halo damping, wall and drive arrays. Halo layer i uses .999 - .002*(20-i) and the original edge-write order. 0x1011b90 extends edge walls through the halo and marks adjacent cells and the iterator's four starting corners.
- 0x1010eb0 sweeps rows in alternating directions and reverses horizontal direction on every row. Each update immediately feeds later elements in the same sweep. At an open cell, any wall neighbor is replaced by the open opposite neighbor. Two opposite walls use the center sample. Wall cells retain their prior state.
- With m = (west + east + south + north)/4, gain g, d = g*(P-m), z = g*Q, s = sin(.25), and a = 1 - sqrt(4*sin(.125)^2-s^2), the original stores P = m+a*d-s*z and Q = s*d+a*z. The corner flags ensure the iteration has loaded the coefficients before the interior uses them. The initial forward sweep ascends rows and descends within the first row.
- After each sweep the original advances time by one eighth of the acoustic transit time across a cell. Driven cells replace pressure with a polarity- and side-signed 10^(dB/20)*cos(2πf*(t-delay)) and clear quadrature. 0x10295b0 assigns the two opposite sides of a custom diaphragm in the direction perpendicular to its dominant raster axis. 0x1028ef0 rasterizes the custom wall. 0x102ec60 checks spatial aliasing.
- 0x101b1b0 prepares the current record distances and radii. 0x1012740 draws the section walls. 0x101f3d0 supplies the piston preset coordinates. 0x101a9e0 maps signed pressure times exp(.05*level-2.5) onto a saturated 0–255 index. 0x10f2fc0 supplies the palette. All 256 original entries match the portable lookup.
- 0x102bdf0 builds one text record per visible cell. 0xfd06d0 writes the window length first and then the cell records in row-major order. W is wall, X is empty. Other records encode the protected marker (A/B), drive side (+/−/0 as A/B/C), polarity (A/B), delay units (ABCD in the order above), optional ANSI power character at dB+77, then numeric delay. 0xfd0a10 imports the lines and normalizes decimal separators. 0x102d2d0 decodes cells, including the older numeric-delay format without a power character.

## Verification

~~~sh
python analysis/recovery/wavefront/build_native.py
python analysis/recovery/wavefront/validate.py
~~~

Oracle operation 360 runs original 0x1010eb0 with the signed drive arrays, numeric form fields, bounded Variant helpers and one slider accessor. The original x87 sine, cosine, square root, scan order, neighbor selection, field assignment and phase advance execute from the EXE image. The fixture supplies prepared dB values and the three selected amplitude powers. Its packets cover nonzero initial pressure/quadrature, both initial directions, gain damping, single and adjacent walls, positive and negative drive sides, reversed polarity, delay and phase baseline. The isolated fixture compares both pressure fields and iteration state. The raster and palette comparisons use static native evidence, and editor tests drive Matplotlib events and file round trips.

Current Record qualifications cover continuous analytic Con/Exp/Par/Cyl geometry. Remaining native preset layouts, special-profile rasterizers, compound/offset/chamber geometry and Windows window/timer behavior remain outside this binding. The prepared .wfs writer supports the unambiguous power-byte encoding and the four decoded delay representations.
