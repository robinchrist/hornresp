# Room gain

`RoomGainProfile.load(path)` imports a `.txt` or `.frd` profile.
`RoomGainProfile.parse(text)` accepts the same file contents, and the
constructor takes prepared `(frequency_hz, gain_db)` measurements.
The profile contains relative dB values. Frequencies must increase strictly.

The packaged `Hornresp.hlp` describes this format at lines 277–283.
Space and tab separate the frequency and gain, either decimal point or
decimal comma is accepted, and trailing numeric fields are ignored.
The original line scanner at `0xfec130` skips lines containing
characters outside digits, space, tab, period, comma, and minus.
The Windows import picker limits its filename field to 20 characters
including the four-character extension. The portable loader takes a
filesystem path.

The original numeric continuation at `0xfed0c0` discards records outside
10–20000 Hz and fills native slots 1 through 533. The first 532 frequencies
are `10 * 10 ** ((i - 1) / 161)`. The last is exactly 20000 Hz.
It interpolates gain linearly in hertz between covered records. Exact
endpoints and measured zero gains remain valid. Uncovered slots store zero
with the validity bit cleared. A profile can have no covered bins.

`RoomGainProfile.frequencies_hz`, `.gain_db`, and `.valid` expose these
arrays. `.gain_at(f)` uses the same interpolation at a custom frequency
and returns `None` outside the measurement span. `.chart()` returns the
gain-only chart. `room_gain_chart(frequencies_hz, dry_levels, ...)` selects
`excluded`, `included`, or `profile`. Its result exposes a validity mask
and uses NaN at masked positions for plotting. For a native subrange,
`start_index` identifies the first profile slot.

## Application paths

- The main acoustical power display restores dry SPL at `0x850540`,
  adds gain to dry SPL at `0x850f80`, and copies gain alone at
  `0x851a70`. It prepares all slots through 533 and limits the gain
  display to the mask. Room Gain is unavailable on the 1–2000 Hz view.
- The main SPL exporter at `0xfc8fb0` omits masked rows. Main all-chart
  exports at `0xfc74d0` and `0xa1c750` retain the rows and blank their
  SPL field. Main cursor methods `0x85d470`, `0x860510`, and
  `0x863820` check validity separately.
- The Loudspeaker Wizard adds gain in dB on its Power view, including
  individual outlet components when displayed. Its 10–2000 Hz window
  adds slots 1–371. Its 100–20000 Hz window adds slots 162–532 and
  treats a profile ending at 533 as reaching the right window limit.
  See `0x508c10`, `0xd84bc0`, and `0xf1a3f0`. The F9 writers
  at `0x5a4e10`, `0xbe2020`, `0xe10590`, and `0xf6cad0` add gain
  to each exported SPL but retain all rows. The unfilled endpoint uses
  slot 533. The filling branch in `0xf6cad0` uses slot 372 for its
  2000 Hz export endpoint. Phase remains the solver phase.
- Filter Wizard reapplication at `0x9ba6a0` adds the gain to its main
  SPL array. Its impulse preparation at `0x6e2e80` adds the gain to the
  stored SPL column at the 10-Hz scale. The filter solver at
  `0x6bce20` combines that level with filter dB before conversion to
  impulse spectral magnitude. The native main chart arrays for
  pressure in Pa and reference phase remain separate from the SPL
  room-gain store. The output selector at `0x6261e0` removes Impulse
  when room gain is included, even though the shared preparation handles
  the gain array. Gain-only mode disables the Filter Wizard.


### Main Sample and time-domain tools

Room Gain Included and Room Gain Profile disable the main Sample
and Impulse menu controls. The original setters at `0x850f80`
and `0x851a70` pass 0 to property slot 116 for frmMain getters
1080 (`mnuToolsSample`) and 1128 (`mnuToolsImpulse`). Impulse Response
and Impulse Spectrogram are the latter menu's child items at 1132
and 1136. The gain coverage mask applies to the level chart.

`calculate_chart_sample(..., room_gain_mode='excluded')`,
`HornSweep.impulse_response(room_gain_mode='excluded')` and
`HornSweep.spectrogram(room_gain_mode='excluded')` use that same
available mode. Sample runs the center-frequency solver and its
standard group-delay offsets. The main impulse at `0xca7290` scans
the dry chart SPL to select its alignment frequency and synthesizes
the waveform from the separate pressure and phase arrays. The
angular pressure chart uses its saved SPL ratios as before.
The spectrogram at `0xca5c70` uses the main impulse waveform.

`test_room_gain_main.py` covers both disabled display modes,
the masked plot and subsequent dry impulse, angular magnitudes,
and exact-frequency samples on both frequency scales.

## Verification

Run `python analysis/recovery/room-gain/build_native.py` then
`python -m unittest discover -s tests -p test_room_gain.py`.
The independent fixture seeds numeric records after native file I/O
and runs the original compaction, grid, interpolation, mask and
bounds code through `0xfed517`. It can then run the original
excluded, included or profile-only SPL loops. Seven profiles
compare all 533 frequencies, gains, mask bits and bounds.
Three additional comparisons cover the chart mode loops.
File parsing is traced to the original line scanner and tested
through the portable loader. The fixture executes a private PE
image and modeled VB6 Variant helpers.

### Complete application export

Hornresp 60.60 under Wine loaded its default DAT record and an FRD with
the measurements (20 Hz, −3 dB), (100 Hz, 6 dB), (1000 Hz, 0 dB) and
(5000 Hz, −2 dB). With chamber resonances unmasked and Room Gain Included,
File → Export → All Chart Data produced a TXT file with SHA256
`55b3fd81084b9f39e5ea5f6e8be97754de77dec30f9dcf8944442ca8b0c74526`.
`native-included-spl.tsv` retains its frequency and SPL columns. A dash
represents an eight-space SPL field. The integration test compares all 533
rows, including their frequency, mask and numeric level.
