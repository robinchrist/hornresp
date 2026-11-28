# Hornresp 60.60 time-domain recovery

## Public calculation

`impulse_response(frequencies_hz, pressures_pa, reference_phase_radians,
reference_group_delay_ms, *, spl_db=None)` consumes prepared chart rows.
The standard sweep passes native indices 1–532 from `frequency_grid()[11:-2]`.
Reference delay additionally includes index 533 from `[11:-1]`. The kernel
uses chart SPL to choose the frequency for its alignment/envelope window.

- Main acoustic-power sweep `0x79a390` lines 8294–8318 stores the solver's
  pressure in Pa, phase-reference radians, and second group-delay output in
  milliseconds. The first delay output is used for the group-delay chart.
- Off-axis Acoustical Pressure `0xc67020` lines 272–302 applies the
  directional correction and subtracts `10*log10(4/space)` from the stored
  power SPL. It stores the resulting SPL and `10**(SPL/20)` for impulse
  calculations. It retains the previous phase/delay arrays. The native
  impulse kernel consumes this ratio directly.
- Filter Wizard `0x6e2e80` prepares dry SPL, dry electrical load and dry
  terminal voltage in `0x1188304`, and dry reference phase in `0x11883b4`.
  It caches reference delay in `0x11883b8` before calculating the next
  delay, so these values lag by one frequency index. The 533-value
  reference-delay input is the dry sweep's native indices 0–532.
  `0x6bce20` adds the selected filter's gain and phase without wrapping.
  Active/EQ uses the product of the crossover and equalizer gains and
  the sum of their phases. The passive branches use the magnitude ratio
  and phase difference between filtered and dry terminal voltages.
  The dry terminal phase reference is `arg(Eg*Z/(Z+Rg))` from `0x6d8cb0`.
  The resulting magnitude is `10**(SPL/20)` in all three branches.
  `0x6c02f0` reads those prepared arrays and repeats the impulse kernel.
  `calculate_filter_impulse` accepts typed active, passive ladder, or
  Le Cléac’h settings and runs the dry sweep before assembling this spectrum.
  The Filter Wizard output-selector builder at `0x6261e0` enables Impulse
  only when room gain is excluded and the Filter Wizard was opened from the
  main chart. With room gain included, the filtered power chart uses the
  corrected SPL array and the Impulse command is unavailable.

The original sums a weighted cosine for each frequency across the
20,001-sample, 48 kHz source record. For a particular frequency `f`, it
rounds `3360000/f + .5000000100000001` to obtain a sample radius. The
origin for that window is 10,001 plus the nonnegative rounded sample
equivalent of the capped upper-band delay statistic. The statistic uses the
25th smallest of the last 50 reference delays (indices `right-48..right+1`)
capped above at 25 ms. The original squared raised-cosine window multiplies
`f * magnitude`. A fourth-power leading taper and integer floor at a 32767
peak scale precede the envelope alignment.

The 9 kHz quadrature envelope sets the reference position. A second envelope
at the peak-SPL frequency sets the crop using left/right thresholds of
1/200 and 1/100 of its peak. The native crop length is 481 times an integer
stride. The display chart measures the maximum absolute cropped integer
sample and scales the display to 0.9. `ImpulseResponse.raw_samples` preserves
the full pre-quantization waveform. An input that gives no valid native
chart envelope/window raises `ValueError` in Python.

`impulse_spectrogram(response, frequency_scale=10)` implements `0xca5c70`.
Its 339 visible rows are `scale*10**((row+84)/141)`, rows 1–339. It
evaluates sliding quadrature in windows of about two-thirds of a cycle
at each third row and interpolates the remaining rows linearly in Hz.
The spectrum has 481 time columns. The peak is 0 dB and the floor is
−40 dB. Scale 1 provides the low-frequency chart. Time labels follow the
original chart coordinate, `first_time + column*duration/481`
(`0xe9fce0` lines 1831–1838 and `0xea4010` lines 295–324).

`ImpulseResponse.to_wav()` or `impulse_wav(response, bits=16,
offset_db=0, offset_mode='rms')` returns native 48 kHz mono RIFF bytes
from all 20,001 raw samples before chart cropping. The 16-bit path is
PCM with `floor(sample*32767/peak)`, with scale applied before the floor.
The 32-bit IEEE-float path uses `sample/33.565/10**(offset/20)` without
normalization. Peak mode subtracts `10*log10(2)` from the entered offset,
and the RMS default uses it directly. Source exports are `0xfbd8c0`
and `0xfd1090`.

### Standalone Filter Wizard charts

`calculate_filter_chart` returns gain in dB, phase in degrees, and group
delay in milliseconds. Its three `DirectivityCurve` values work with
`plot_curve`. The default grid is the 532 logarithmic samples from the
10 Hz scale. A prepared `HornSweep` supplies its own scale.

`0x6b8fb0` computes `20*log10(gain)`. The standalone passive branches
reference the voltage at the filter input, so the source-resistance
voltage drop cancels. The passive phase and delay callbacks
`0x6aded0` and `0x6b35a0` call the network at zero source resistance.
The acoustic Filter Wizard Impulse uses its separate dry-driver voltage
reference described above. Standalone active gain multiplies the
crossover and EQ gains. Its phase sums the two and subtracts the nearest
integer multiple of 360° when both are active. The crossover needs a
nonzero cutoff. An enabled saved EQ kind selects wrapping even when its
zero center frequency bypasses the numeric EQ response. The form reads
the EQ On state in `0x6aded0` and restores it from saved kinds below −6
in `0x6cffd0`.

Standalone delay evaluates the filter at `f−0.1` and `(f−0.1)+0.2` Hz.
It adjusts the upper phase by one 180° step if the difference exceeds
90° in either direction, then computes the negative slope in ms.
The passive branches set residuals below `1e−12` ms to zero.
The chart applies the original sequential delay-spike cleanup.
A passive load can be a constant, a callable in Hz, or a prepared
`HornSweep`. At each center frequency the passive delay uses the two
distinct dry impedance values captured by `0x10ee6f0` in
`0x1188b20` and `0x1188b50`. Those captures use
`0.1*scale/10` and `0.2*scale/10` for their two frequency steps,
including on the 1 Hz scale.

### Phase chart

`HornSweep.phase_chart(mode='wrapped', offset_delay_ms=None)` selects
standard wrapped, fixed unwrapped, or offset-delay-corrected phase with
`mode='corrected'`. All three expose 532 visible samples in degrees.
Wrapped uses the original saved standard phase, and unwrapped uses the
existing fixed-360° loop at `0x10fa925`.

The corrected chart uses the fitted delay from `phase_processing`. A
sweep without prepared processing calculates the ordinary fit on demand.
For an explicit offset, the Phase Response form selects delay in 0.1 ms
steps. It uses the full fitted precision when the selected value has the
same one-decimal setting as the fit (`0x60b7b0`, `0x60c6f0`).
`0x60cbc0` adds `f*(2*delay_ms)*π/1000` to the extrapolated phase. It
adds π when the fitted centered absolute squared sum is below the
ordinary squared sum. The continuous corrected result is the saved
chart column 14. The visible corrected phase subtracts the nearest
integer multiple of 2π before conversion to degrees. The same callback
restores the standard wrapped values from saved column 8.

`plot_phase(chart, previous=None, ax=None)` displays a comparison when
supplied and breaks wrapped curves at the phase boundary. It uses the
pointer and keyboard cursor with frequency to two decimals and phase
to four decimals, following the native display formats. Waveform and
phase chart plotting use Matplotlib.

## Native validation

```sh
python analysis/recovery/time-domain/build_native.py
python analysis/recovery/time-domain/validate.py
```

The private harness executes the original mapped PE calculation bodies
with numeric Variant/SAFEARRAY and COM fixtures. For WAV it captures writes
from the original export functions in a bounded memory buffer. It stops
at file close before the original file rename and checks complete bytes.
The numeric WAV contract is tested independently of waveform synthesis.
The 339 × 481 spectral matrix is compared cell by cell in both chart ranges.
The original signed absolute peak can fall one PCM count from the Python
result when libm and x87 disagree on its last bit. In that case the spectral
comparison supplies the original cropped PCM values to the Python spectral
stage to isolate the numerical boundary. The fixture does not launch the
Windows GUI or exercise file dialogs, platform file I/O, or UI error handling.

Operation 7 starts at the original dry-row stores in `0x6e2e80`.
The angular case executes the original level correction with the dry SPL
and directivity index supplied by the calculator. The delay helper call is
the return boundary. The harness writes the next dry delay there only after
the original has saved the prior delay in the current row. The original
active/EQ, four-branch passive, and Le Cléac’h row arithmetic runs from
`0x6bf183`, `0x6be935`, and `0x6bee42`, respectively. The probe supplies
dry electrical values and filter responses at that boundary. It executes
the original passive phase reference helper, `0x6d8cb0`, and complete
`0x6c02f0` impulse. The six cases cover both chart types and frequency scales,
a two-driver electrical load, a signed drive case, all 532 prepared rows,
the lagged guard, and all 20,001 synthesized samples per case.

Operation 8 feeds standalone chart gain and phase samples into the
original dB conversion, combined phase wrap, slope correction, and
delay cleanup. The test compares 532 rows for crossover, EQ, combined
active, passive ladder, and Le Cléac’h configurations on both scales.
Synthetic samples exercise the exact ±90° branch boundaries and
the in-place delay cleanup. Prepared sweeps use saved low/high
impedance samples and are compared with a direct load callable.

Operation 9 runs the complete original `0x60cbc0` callback at its
prepared array boundary using both frequency scales. It compares the
wrapped restore, the corrected chart at the fitted and selected offsets,
both polarity branches and the continuous corrected column. The separate
`runtime-phase` test gate qualifies fixed unwrapping, extrapolation,
automatic fitting and rounding with the supplied VB and OLEAUT32 runtime.

| Fixture operation | Original path |
| --- | --- |
| 1 | Main impulse kernel and crop at 0xca7290 |
| 2 | Spectrogram at 0xca5c70, including its native fresh-impulse call and the cached-impulse route |
| 3 | Filter Wizard impulse kernel and crop at 0x6c02f0 |
| 4 | 16-bit WAV writer at 0xfbd8c0 |
| 5 | 32-bit WAV writer and RMS/peak modes at 0xfd1090 |
| 6 | Original post-crop plot normalization at 0x83a3b0 |
| 7 | Original dry baseline storage, three Filter Wizard spectrum branches, and Wizard impulse |
| 8 | Standalone gain, phase wrap, delay slope and cleanup at 0x6ba087, 0x6ae9c0, 0x6b3f8f/0x6b4574, and 0x6b5e77 |
| 9 | Standard wrapped restore and offset-delay-corrected phase at 0x60cbc0 |

The extracted Help topics Impulse Response and Impulse Spectrogram,
the PE string inventory, and the application chart entry point
`0xc617e0` identify these two numerical time-domain workflows and WAV
export. Comparison saves/restores the existing chart arrays (`0x72c790`).
The main impulse chart includes negative time and crosses zero at the
original aligned origin. The cursor callbacks at `0x72f620`, `0x72ea90`, and
`0x72f0e0` read those coordinates. The Help describes the default alignment
and the recovered array writers show automatic peak alignment. A separate
manual shift-zero command has no evidence in those paths.
No FFT, step, tone burst, waterfall,
or energy-time chart was identified in these paths. Group delay is implemented
in `hornresp_phase.py` and feeds impulse construction.
