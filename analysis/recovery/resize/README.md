# Resize Current Design

`hornresp_resize.resize_parameters` returns the original numeric field updates,
including decimal/scientific formatting and native limit rejection. It is
re-exported by `hornresp`. Inputs use the explicit original control indices in
`RESIZE_FIELDS`; they are not a DAT array. Captions select profile/port/chamber
branches. Field 28 is already divided by 1000 where the original input binding
requires it. System caption 27 controls second/third port field writes.

The unformatted `resize_parameters_numeric` exposes candidates and six limit
flags. Rejected candidates must not be applied. Original zero Mmd/Rms bound
division faults remain explicit exceptions. The input mapping is not mutated.

## Original boundaries

Original command `0x8414b0`; prepared arithmetic `0x843f16` through `0x84ad83`.
The fixture captures candidates/flags before dialog error handling. Its second
mode resumes at `0x84c4a3` and stops at `0x84febc`, executing original field
selection and format-pattern selection. Numeric/COM service stubs capture the
values and literal patterns; they do not emulate general Windows UI behavior.
The display boundary deliberately excludes record-title formatting, error
dialogs and subsequent form refresh/persistence.

Formatting is independently composed with actual supplied VB `rtcVarFromFormatVar`
and KB924053 oa2k `VarFormat`/numeric coercion, in an isolated extension of the
already-qualified runtime fixture. Tests use both en-US and de-DE locale data.
The native command's Lec/Tra expansion applies `rtcRound(cutoff,2)-0.01` before
formatting. The field-write fixture uses the previously qualified R8 round
semantics; actual original runtime formatting is separately executed.

The original Bl upper-limit comparison reads its still-empty voltage candidate;
this behavior is retained. Hyp/Lec area and non-S9 rear volume permit 999999.9;
large accepted values use one decimal. Other ordinary geometry limits are
99999.99. Numeric candidate generation and field writes have different port
selectors, so tests check both boundaries independently.

## Reproduce

With the existing runtime-formatting fixture built:

```
python analysis/recovery/resize/build.py
python analysis/recovery/resize/build_format.py
python analysis/recovery/resize/validate.py
```

`validation.json` records exact request/output bytes and source/fixture hashes.
Original EXE, DLLs, baseline fixtures and sealed IDB remain unchanged. Generated
images/executables are ignored; the builders preserve their reproducibility.
This qualifies numeric updates, not a Windows dialog or DAT persistence flow.
