# VBDec execution attempt

The requested VBDec form extraction has not run. No VBDec installer was downloaded
or installed, and no forms are claimed recovered by VBDec.

A new isolated Wine prefix failed on `wine cmd /c ver` before installation:
`wineserver: bind: Operation not permitted`. The session rejected a sandbox
escalation request because sandbox approval is disabled. A normal curl attempt
to obtain the official VBDec installer failed with exit6 (DNS resolution).
See `attempt.json` and `wine-smoke.txt` for the exact scope.

The checked retoolkit2026.04 installer is Inno Setup, so the documented quiet
switches are `/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-`, with `/LOG` for
installation evidence. This invocation was not executed. Its top-level
component include list does not include VBDec, so installing the entire toolkit
would not establish that VBDec is available. Obtain VBDec from its author.

Resume in a permitted Windows/Wine environment with network access. Inspect
VBDec's supplied automation scripts and Help before choosing exact batch
arguments; no unverified VBDec CLI switches are supplied here. Load an isolated
copy of Hornresp.exe; use Explore > Form Object Properties and the documented
`gui_scan.js` example as starting points. Retain per-control unprocessed-byte
and rewind diagnostics, raw blobs, typed properties and tool/package hashes.
Compare against the existing45-form/1178-named-control-descriptor inventory;
control-array elements need not equal descriptor counts. Do not claim complete
forms merely because a parse finished.

References:
- https://sandsprite.com/vbdec/
- https://sandsprite.com/vbdec/VB6_FileFormat_Spec.html
- https://github.com/mentebinaria/retoolkit/blob/main/src/installer/retoolkit.iss
- https://jrsoftware.org/ishelp/topic_setupcmdline.htm

Original Hornresp.exe hash was verified unchanged. No original executable or
IDA database was modified, no pre-existing prefix was used, and no files were
cleaned up. This attempt adds only this evidence directory.
