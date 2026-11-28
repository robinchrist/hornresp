# Hornresp design DAT storage

Hornresp design libraries are sequences of equal-length random access records.
The first physical record is the reserved template and library setup. Its
third field is the file schema version and its final byte is library state.
Normal design records store Rg in the third field. The Editor marks deletions
by writing `X` into the last byte, then rewrites only the retained records.
Physical record numbers are one-based. Python field indices are zero-based.

`DatDatabase.load(path)` reads the current or legacy record width.
`DatDatabase.new()` copies the defaults written by the original app.
`.record(n)`, `.with_record(n, record)`, `.append(record)`, `.delete(n)` and
`.compact()` provide prepared storage edits. `DatRecord.with_fields({...})`
updates only the specified physical fields. It pads each entered string
to field width. The API preserves other bytes, including original spaces and
NUL values. `.with_comment(text)` assigns the 76-byte design comment.
`.save(path, backup=True)` atomically replaces the DAT and stores the previous
image at the sibling .bak path. The encoding defaults to Windows-1252 and
can be changed when opening libraries created under another Windows code page.

## Evidence

Original `0x971B40` opens a headerless 734-byte random access file and reads
the UDT at `0x1187D34`. The VB6 file descriptor at `0x458CB4` expands to 124
fields. Its count × width groups are 45×8, 4×8, 4×3, 24×7, 4×5, 8×3, 26×1,
1×76, 4×3 and 4×1. The comment occupies byte offsets 642 through 717.
Following it are the four horn flare captions and the final status bytes.
Its numeric fields 0–33 follow the main textbox collection order written
by `0x98D040`. Physical fields 20–26 are Sd, Cms, Mmd, Re, Bl, Rms, and Le.
The portable text order is separate. Native `0x618130` stamps the reserved
first record as 55.30. New-file `0x7FEA80` copies that record and sets the
last byte to `A`. Editor `0x612380` and compaction `0x9714B0` use deletion
marker `X`.

Native conversion `0x10FCCF0` refers to seven earlier design layouts.

| Width | Descriptor | Primary values | Other fields |
| --- | --- | --- | --- |
| 365 | 0x49A488 | 34 × 8 | Comment, four 4-byte flares, one status byte |
| 361 | 0x499D68 | 34 × 8 | Comment, four 3-byte flares, one status byte |
| 377 | 0x499B84 | 36 × 8 | Comment, four 3-byte flares, one status byte |
| 380 | 0x499604 | 36 × 8 | Comment, four 3-byte flares, four status bytes |
| 662 | 0x49A520 | 36 × 8 | Same remaining run widths as current |
| 670 | 0x49A5C0 | 37 × 8 | Same remaining run widths as current |
| 678 | 0x49A660 | 38 × 8 | Same remaining run widths as current |
| 734 | 0x458CB4 | 45 × 8 | Current |

Each type is read and written in its existing layout. When the file size
divides more than one record width, detection uses the original version
bands and old signature markers. Specify `layout=...` to open a file with
ambiguous size and a missing or damaged version marker. The 496-byte record
of descriptor `0x467D64` belongs to the application's UndoRedo.tmp file.

`database.upgrade()` applies the versioned rewrites and returns a 734-byte
library. It leaves the original in memory and on disk until the caller saves
the returned library. Use `decimal=','` for a current file with comma decimal
fields. The current schema marker is 55.30 even when the running application
version is 60.60.

The migration reads the initial Angle field and the reserved version field
to select the original width. Earlier versions carry an integer format,
four-byte flare names, and a one-byte chamber-mode code. Conversion expands
the integer fields and the original mode code, translates old driver count
notation, supplies the added tuning and filter controls, normalizes the
old negative amplifier limit, and moves the applicable APR dimensions into
the current fields. The final deletion marker survives. The native startup
rewrites the first record with the default horn and copies its active filter
mode bytes and populated application state byte from the migrated library.
Ordinary comments remain in place.

Run `python analysis/recovery/dat/prepare_legacy.py OUTPUT_DIRECTORY` to
reproduce the migration inputs. The pristine 60.60 executable loaded these
inputs under isolated Wine and wrote the byte witnesses in
`native-migrations/`. Every fixed width has an independent original output.
The extra 678-byte input exercises the signed amplifier limit, APR field
relocation, the deleted-record marker, and startup's reserved-record reset.
The pre-5.7 input independently checks integer units, scientific Cms,
voltage reconstruction, chamber-mode translation, and carried mode flags
in a deleted design. The extra 377-byte input checks the three driver count
notations and five chamber-mode translations.

`native-default.dat` was written in a fresh isolated Wine prefix by the
pristine Hornresp 60.60 executable. SHA-256
`ce10978ea50aad26a8c7b8f481f7a1c9b2e901364c1bb7fbdd17a1919cdad1a1`.
The tests decode and regenerate this exact file and verify all eight field
tables independently against the PE descriptors. Run
`python -m unittest discover -s tests -p test_dat.py`.

## Port and driver selectors

The DAT writers `0x9040b0` and `0x980650` and recall handler `0x8b2f40`
store the drive caption in byte field 106. Codes 1–3 select Eg, Vel, and Acc.
The final quartet begins at field 120. Its codes 1–2, 3–4, and 5–6 select Bl,
Bls, and Blp. The paired code preserves the Calculate button state. The
55.30 text writer carries the Bl caption and the DAT encoder preserves the
state from the destination DAT template.

| DAT field 121 | Exchange captions 38 and 39 |
| --- | --- |
| 1 | Fr and Tal |
| 2, V | Ap and Lpt |
| S, T, U | Ap and Con, Exp, Par |
| 3, J, K, L, M | Ap1 and Lp, Con, Exp, Par, Cyl |
| N, O, P, Q, R | Ap2 and Lp, Con, Exp, Par, Cyl |
| A–I | Sp1–Sp9 and Cmp |

Cmp changes captions 40 and 41 to Mmp and Rmp. Shaped rear ports change
caption 41 to Apt and disable end correction. V is the cylindrical rear
port with correction disabled. For the external Lp1 control, physical
Vrc −100 disables end correction. The recall handler clears the textbox
for this sentinel. The public Transfer export routine `0xfd6080` writes
it as `-100.00` with the End Correction Flag set to zero.

Tapped horns keep both ports in the DAT. Physical fields 29 and 32 always
store the rear port and fields 36 and 37 store the front port. The active
port occupies exchange rows 38 and 39. The other port appears on rows 35
and 42, which otherwise hold added mass and acoustic path length.

`native-port-exports.tsv` records the altered DAT fields and corresponding
public File Export rows from 21 cases in the pristine 60.60 executable in
an isolated Wine prefix. These cover all six coil states, three drive
captions, both tapped views, both correction states, the five Ap2 shapes
in an SH1 stub, and Sp1/Sp9 boundaries. Run
`python -m unittest discover -s tests -p test_record_ports.py` to verify
both directions. The fixture uses the topology captions already produced
by the native mode and verifies the port/drive subset.

For a cross-library copy, call `source, target = source.transfer_to(target,
numbers)` with the physical design numbers in the desired destination order.
Use `move=True` to remove those designs from the returned source. Both
libraries retain their own reserved record. Save the target successfully
before saving the source of a move. Each file save is atomic individually.
For transfers across schema versions, upgrade both libraries first.

## Topologies and exchange

`record_exchange_from_dat` restores the design's control captions from
field 122, the port and coil bytes, and the four stored profiles. Field
110 selects a radiator or second absorber duct, or packs the Paraflex
flare pair. Field 3 can contain a signed leakage code. The bridge retains
its native spelling in DAT and its displayed decimal places in the export.
A destination template preserves unexported controls such as the Calculate
button state. Pass `reserved_template=True` for the first physical record.

The nineteen [original paired designs](examples/README.md) match all 114
exchange fields, comments and source DAT bytes independently in both
directions. Additional exports cover the APR control overrides, stored
geometry labels, ports and driver controls. See [profile and polarity
evidence](profiles.md), [record exchange](../record-exchange/HANDOFF.md)
and [preparing the acoustic calculator](calculator.md).
