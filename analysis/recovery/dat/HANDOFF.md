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
