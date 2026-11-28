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
| 49–56 | Four airflow resistivities and four signed filling percentages |
| 57–72 | Active band-pass filter |
| 73–76 | Four passive-series/parallel choices |
| 77–100 | Passive ladder and Le Cléac'h components, or six four-field EQ bands |
| 101–107 | Status flags |
| 108–113 | Filter type and I/O indices, circuit type, multiple entry geometry and polarity |

Slots 0–19 and 27 retain their main control indices. Exchange rows 20–26
read main controls 20, 24, 21, 25, 22, 26 and 23 (Sd, Bl, Cms, Rms, Mmd,
Le and Re). Slots 36–41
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

## Transfer and upgrade

`record_exchange_from_dat(record)` transfers a current 734-byte DAT
design into a labelled text record. `record_exchange_to_dat(record)`
creates the corresponding DAT record. A supplied template retains unused
form settings and otherwise untouched DAT fields. Use `reserved_template=True`
for the first database slot, which stores the version in place of Rg.
`default_exchange_record()` supplies the original default design, as
verified against the native text and both fresh DAT record formats.

The main DAT writers at `0x9040b0` and `0x98d040` use the fixed
descriptor at `0x458cb4`. The saved filter state writer around
`0x9b6c94` maps common active/passive settings and I/O indexes. Source
mode is DAT slot 106 and the four flare captions are DAT slots 116–119.
The packed selector adapter restores system, chamber, driver and port
captions directly from the DAT record.

`upgrade_legacy_record(record, template=labelled_record)` maps the
historical positional values through the original driver's control
order, sets the older amplifier limit defaults, and restores the
packed EQ variant and optional MEH setting. The template supplies later
settings that the older file does not carry, including end correction
and amplifier polarity.

The two `native-edited` fixtures were saved and exported by the
original executable after changing Rg to 1.25 ohms and editing the
comment. The test compares the complete translated record to the
native text export and the reconstructed DAT record to all 734
original bytes. A mixed control edit exercises reordered driver,
damping, limit, crossover, EQ, stepped segment flags and filter-index
slots. The forced-acceleration/dual-coil witness from the native port
exports also verifies fresh transfer of the disabled rear-port correction
and its original physical byte.

## Original reader execution

`python analysis/recovery/record-exchange/build.py` builds an isolated x86
oracle from the original 60.60 executable image used by the other
recovery fixtures. It enters at `0xfd2696` after FileOpen and returns at
the original FileClose call at `0xfd29b1`. The adapter supplies a UTF-16
in-memory Line Input stream and scalar VB string primitives. The
original loop selects headings, slices each pair, handles the inserted
correction flag and normalizes its locale decimal. The test compares
all 114 ordered pairs and Comment from both live exports, and verifies
the missing End Correction case with decimal comma localization.

The same fixture enters the older dispatcher at `0xfbe933` with the
selected version or BOXPLAN discriminator and a stream positioned after
ID. It stops at FileClose (`0xfbf0d8`), preserving the parser's raw
115 positional slots, comment and optional MEH staging string. Tests
compare every slot for seven representative version stamps and a
Boxplan input. The native two-stage early comment handling consumes
`Co= ` and the native Boxplan input rewrites the inductance caption
to `Le` after testing its original suffix.

Operation 3 runs the frmMain writer from `0xa19a84` through FileClose,
starting with prepared record values. It executes the original fixed
field sign selection for EQ or passive components, the original
labelled writer, and the VB6 Print File runtime worker. Each witness
compares every output byte beginning with the saved-filter section.
The passive witness includes the accented Le Cléac'h heading, branch
labels and status rows.

## Augmented passive radiator records

DAT slot 122 stores `V` for APR at frmMain `0x9040b0`. Loader
`0x8b2f40` selects the APR layout, and `0x9fe190` installs `Cir`,
`Vc1`/`Lc1`, `Vc2`/`Sp2`, and the first diaphragm fields
`Sp1`/`Cmp`/`Mmp`/`Rmp`. The shipped APR preset at `0x74e050`
supplies the same chamber and diaphragm controls. The first
diaphragm's area, compliance, mass and resistance occupy the
usual passive-radiator slots. The second diaphragm's area shares
segment slot 9 with the other enclosure layouts.

The APR witnesses were generated by opening the two design records in
`native-apr.dat` with the original application in a private Wine
prefix and exporting each as text. One has 500 grams added mass and
port code `A`. The other has zero added mass and initial port code
`1`. Both apply the same APR control captions. The bridge preserves
the existing code when updating an APR DAT record and emits `A`
for new designs. The captured blank MEH field is retained in a user
record. The reserved template supplies the normal default.
