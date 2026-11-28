# Hypex Approximator

`approximate_hypex(S1, S2, L12, T, profiles)` accepts one through four
`Con`, `Exp` or `Par` sections. `HypexDesign.approximate(profiles)` supplies
the committed geometry from either Hypex design tool. `lengths_cm` accepts
the final edited section lengths. `junction_areas_cm2` accepts `None` for
Auto and numeric entries for Manual. These options can mix within a horn.

`HypexApproximation.preview_segments` contains the raw editable geometry.
`schematic_segments` gives the geometry at the last redraw. `segments`
contains the two-decimal geometry written by Save and
can be passed directly to the calculator. The result itself is also accepted
by `calculate_horn` and `calculate_sweep`. `record_values` and
`profile_captions` provide the original active control updates.

## Successive length edits

Call `approximation.edit_length(index, value_cm, mode="text")` on a
two-, three-, or four-section approximation. Index zero selects the first
section. Use `mode="slider"` for a direct scrollbar tick change or
`mode="drag"` for the final thumb position through Scroll and Change.
Each call returns a new approximation and keeps its scrollbar values,
original Hyp geometry and Auto/Manual junction state for subsequent edits.

Enter formats the entered length to two decimals, bounds it to .1 cm
through the original L12, then sets the scrollbar to the nearest integer
tenth of a centimetre. The native Value setter only dispatches Change
when the tick changes. For example, entering 36.60 cm into the second
section of a 73.23 cm two-section default split updates the stored
36.63 cm length while its slider remains at tick 366. The original
schematic and Auto areas stay at the previous redraw. The new value
appears in `segments` and `record_values` when saved.

Change initially reads the edited length from the tick and redistributes
the pair. L1 trades length with L2. L2 trades with L3 when present and
with L1 otherwise. L3 trades with L4 when present and with L2 otherwise.
L4 trades with L3. The handler derives the pair's available length by
subtracting the other sections from the original length in section
order. If the neighbor would fall below .1 cm, it fixes the neighbor
at .1 cm and gives the rest to the edited section. Both scrollbar
updates can dispatch their own Change. During a direct tick change,
a two-decimal length delta between .10 and .20 cm exclusively also
shifts the pair's earlier scrollbar by one tick opposite to the
signed change. Scroll writes the thumb's length into the selected
section before Change, so the final thumb position enters Change
with a zero delta. After redistribution, each handler recomputes
its affected Auto junction and retains any Manual value.

`source_geometry` stores the original `(S1, S2, L12, T)`.
`source_area_at(position_cm)` evaluates the original contour.
`junction_areas_cm2` stores the retained Manual values, with `None`
for Auto.

## Areas, flare selection and section count

All controls return a new approximation. A junction index is zero-based
and selects the boundary after the corresponding section.

- `toggle_area_mode(index)` copies the current Auto value to Manual at its
  full stored precision. Switching back to Auto re-evaluates the original
  Hyp contour at the current junction.
- `edit_area(index, value_cm2, mode="text")` requires a Manual junction.
  Text keeps two decimals and bounds the value to .01–99999.99 cm². Use
  `mode="slider"` for a direct scrollbar step or `mode="drag"` for the
  final thumb position. The slider advances in 1 cm² steps up to 10,000
  and 10 cm² steps above it, bounded by the native scrollbar maximum
  derived from the largest area. A changed tick limits the raw area to
  1–99,990 cm². When a direct change from a fractional area would be
  between −2 and −1 or between −20 and −10 cm², the handler advances
  the slider one tick. An equivalent drag has already stored the thumb
  value before Change and keeps that requested tick.
- `cycle_flare(index, all_segments=False)` advances the active flare
  through Con, Exp and Par. With `all_segments=True`, the new choice
  applies to all four positions, including hidden sections.
- `change_count(count)` resets all junctions to Auto and starts from
  the default equal split. The native scrollbar setters can then
  redistribute hundredths when resized controls fire Change. All four
  flare choices persist as sections are hidden and shown.

## Original paths

| Entry | Behavior |
| --- | --- |
| `0x839AD0` | The menu handler accepts original L12 from 1 through 3200 cm. Both boundary comparisons are inclusive. |
| `0x713FE0` | Form initialization reads S1, S2, L12 and T from fields 4, 5, 6 and 11 and initializes the flare labels to Con. |
| `0x7101B0` | One section takes the entire length. For two through four, `rtcRound(L12/n, 1)` supplies the first n−1 lengths. The last length is the original length minus each preceding length in order. |
| `0x718DA0`, `0x71A580`, `0x71F3C0` | The Manual area Enter paths for S2, S3 and S4 apply `Format("0.00")`, clamp to .01–99999.99 cm² and commit two decimals. |
| `0x716C20`, `0x7172A0`, `0x717920`, `0x717FA0` | L1 through L4 numeric Enter handlers format and clamp input before setting the selected scrollbar. |
| `0x7203A0`, `0x71B560`, `0x71CA10`, `0x71DDA0` | L1 through L4 Change handlers redistribute the active pair and refresh the affected Auto junction and schematic. |
| `0x721090`, `0x71C850`, `0x71DBE0`, `0x71EA00` | L1 through L4 Scroll handlers record the intermediate thumb position and update the label. |
| `0x7185A0`, `0x719D80`, `0x71EBC0` | Manual area Change handlers decode the slider, correct its bounds and redraw. |
| `0x719710`, `0x71AEF0`, `0x71FD30` | Manual area Scroll handlers write the raw thumb value before Change. |
| `0x727320`, `0x7278D0`, `0x727E90` | Each area label toggles its junction between Auto and Manual. |
| `0x729AC0` | Below 10,000 cm² the maximum in ticks is `1000 * (floor(max_area / 1000) + 1)`. At and above 10,000 it is `1000 * (floor(max_area / 10000) + 10)`. |
| `0x7264A0`, `0x7267F0`, `0x726B40`, `0x726E90` | Each length label cycles its flare. Ctrl copies the new flare to all four stored positions. |
| `0x728690`, `0x729FE0` | Each Auto junction samples the original Hyp curve at its cumulative axial distance. Manual junctions retain their entered area. An Auto area can exceed a neighboring Manual area or the terminal area on a contracting source. |
| `0x724130`, `0x721250` | The individual original and substitute volumes round to .001 L. The schematic sums the substitute volumes in section order. It displays the signed difference in litres or divides it by the original volume before formatting the percentage. |
| `0x712AE0` | Save formats each active area and length with `"0.00"` and right-aligns it with `"@@@@@@@@"`. Text controls write (4, 5, 6), then (8, 9, 10), (12, 13, 14), and (16, 17, 18) as needed. The corresponding length controls receive flare captions. The method sets both refresh flags, clears the other record options through its original loop, and closes the form. |

The bundled help documents the S2 limit of 99999.99 cm² and the source menu
focus requirement on S1, S2, L12 or T. Expanding, equal-area and real
contracting source geometries are supported. The exact native conical T
sentinel is binary64 `0x1.869ffd70a3d71p+16`. Its nearest representable
neighbors take the general curve path. Higher T values use numerical volume
integration with the native default 15 cm step set in `0xEA5A20`.

The focused fixture executes the original geometry, volume and Save methods
with prepared form state. It also executes the original length guard, all
three Manual area Enter, Change, Scroll and mode handlers, four flare
handlers, and all four length Enter, Change and Scroll handlers. It checks
the original caption writes and state after mixed commands. The scrollbar fixture synchronously dispatches the native Change
handler for a changed Value, including successive and neighboring edits.
Native VB and OLEAUT perform Round, Format and BSTR coercion. The fixture
supplies numeric Variant arithmetic, scrollbar and display controls, and fixed
render state. Pointer trajectories, Windows drawing, undo-log UI and disk
export are outside that boundary. [Microsoft Visual Basic 6.0 HScrollBar behavior](https://download.microsoft.com/download/1/6/d/16d24ada-5317-4de1-b2b2-890b51813d6e/VS2005_VB_en-us.pdf)

Native Save writes geometry to the current record
through form controls. The bundled help lists disk export separately as
Export Hornresp Record.

With the Hypex design fixture built, run:

```sh
python analysis/recovery/hypex-approximator/build.py
python analysis/recovery/hypex-approximator/validate.py
```

`validation.json` preserves the checked source and runtime hashes along with
the original request and response packets.
