# Hornresp text record exchange

The Windows frmMain writer at `0xa0c910` and the frmTransfer writer at
`0xfd6080` emit the 55.30 exchange format in the 60.60 application. The
frmTransfer dispatcher `0xfbe190` selects the labelled text parser at
`0xfd24a0` starting with ID 54.10. The labelled parser reads an ID,
blank, and separate Comment line, followed by 114 ordered caption/value
rows. It skips pipe headings and empty lines and inserts End Correction
Flag value 1 when the caption is missing from its expected slot. Captions
can repeat and depend on the selected form, so the portable record keeps
the original caption and value at each position.

| Zero-based slots | Contents |
| --- | --- |
| 0–3 | Radiation space, source excitation, source resistance, mouth |
| 4–19 | Four segments of two end areas, flare and flare parameter |
| 20–27 | Traditional driver and driver count or system selector |
| 28–32 | Semi-inductance coil fields |
| 33–34 | Frequency-dependent damping |
| 35 | Passive radiator area or added mass |
| 36–42 | Chamber entries and acoustic path length or Lp/Lpt |
| 43–48 | Amplifier, driver excursion and maximum SPL selector |
| 49–56 | Four absorbent filling frequencies and loss percentages |
| 57–72 | Active band-pass filter |
| 73–76 | Four passive-series/parallel choices |
| 77–100 | Passive ladder and Le Cléac'h components, or six four-field EQ bands |
| 101–107 | Status flags |
| 108–113 | Filter type and I/O indices, circuit type, multiple entry geometry and polarity |

Slots 0–27 share their numbers with the main form controls. Slots 36–41
pull main controls 28, 31, 29, 32, 30 and 33 in that order. The current
writer normalizes the selected locale decimal separator and preserves
the saved engineering notation. `record_exchange_captions()` exposes the
static captions and uses `None` for form-dependent captions.

`native-default.txt` is the original Windows executable's Export Record
output for the bundled default design. Run
`python -m unittest discover -s tests -p test_record_exchange.py`.
The test compares all bytes, including the blank lines, headings, field
order, engineering notation and Windows CRLF. The passive variant and
missing flag test cover the alternate branches in the C export and import.

## Older text imports

`parse_record_exchange` returns a `LegacyHornrespRecord` for ID values
below 54.10 or BOXPLAN. The legacy dispatcher at `0xfbe190` reads
34, 36 or 45 unspaced caption/value rows in the oldest and Boxplan
layouts. Its corresponding version boundaries are 26.50, 34.00 and
the distinct BOXPLAN identifier. Starting at 34.00 it reads separate
absorbent filling values and 12 packed trailer lines. The primary
row count is 36, 37, 38 or 53 across the 34.00, 34.10, 39.80 and 43.00
boundaries. Filter components, limits, flags and indexes occupy
grouped widths 7, 5, 3 and 1. The optional fourth character of the
penultimate packed group stores the MEH setting starting at 39.80.

The old record's positional slots are intentionally distinct from the
labelled exchange slots. Tests cover every version boundary and Boxplan
coil and damping flags, using records built from the original reader's
slot and width schedule.
