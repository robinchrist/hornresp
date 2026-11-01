# Supplied runtime rounding qualification — 2026-11-01

Stable `hornresp_rounding.round_r8(value,digits=0)` reproduces the numeric VT_R8
rounding path in six user-supplied KB924053 OLEAUT32 DLL versions, under an explicit
nearest/53-bit x87 environment. No existing shared/driver fixture or old public
module changed for this work. New module/test/isolated fixture only.

The actual supplied Msvbvm60 rtcRound export73502ffd calls the runtime-resolved
VarRound slot7352fe5c, then copies the16-byte result. The fixture maps the original
VB runtime and one complete OLEAUT image at their preferred bases, initializes
only that traced pointer, and executes the actual wrapper. No DLL startup or
Windows services are invoked. VT_R8 calls remain wholly inside original code.
Direct VarR8Round and VarRound are separately checked against that wrapper.

All six contained VarR8Round implementations accept digits0..22. For abs(x)<1e16,
they multiply by table10**digits, STORE binary64, FRNDINT, STORE binary64, then
divide by the same scale. At nearest this chooses even for exact SCALED ties.
Examples:2.5→2,-2.5→-2,2.675(d2)→2.68,1.245(d2)→1.25. Negative rounded zero
retains its sign. NaN/infinities and abs(x)>=1e16 retain native output behavior.
The public helper uses these explicit multiply/integer-tie/divide steps, not
Python round(value,digits) or decimal-string rounding. Invalid digits raise
ValueError; native direct helpers instead return E_INVALIDARG0x80070057.

The original supplied VB reset fragment7350ea3c issues FNINIT, then calls the
contained initializer73422869. It applies _PC_53=0x10000/_MCW_PC=0x30000 through
7342287c/73422894, ending in FLDCW734228c5. Executing this contained initializer
converts0x37f→0x27f. This proves THAT reset/setup path. It does not yet prove which
setup actual Hornresp launch reaches, nor a global application control word.
VarR8Round/VarRound/rtcRound themselves inherit and preserve the caller's control
word. Separate tests show downward/upward/truncating modes and24-bit precision
affect output. Sampled tie-neighbors at digits0,2,3 agree under53 and64 precision;
this is bounded numerical evidence, not an all-input proof of equivalence.
Existing root/driver arithmetic fixtures do not select a control word explicitly.

Five tests/444 native calls pass: six DLLs, three original rounding entrypoints
plus the original contained VB precision initializer, digits0/2/3/22, exact ties,
nextafter neighbors, both signs, zero/sign, magnitude threshold, nonfinite values,
invalid-digit HRESULTs and explicit x87 rounding/precision states. Exact source
hashes plus100-byte request/80-byte output packets are in validation.json.
Reproduce: `python analysis/recovery/runtime-rounding/build.py`, then
`python analysis/recovery/runtime-rounding/validate.py`.

Inputs are durable under analysis/runtime/kb924053/members with source package
hash a370f98c5c508a4c0f95ad1b881c41f6bbf6022b46ba1abbc20769052babaab7.
The six versions are2.40.4531.0,2.40.4519.0(two OS aliases),5.2.3790.569,
5.2.3790.2759,5.1.2600.2958. This is version-bound supplied-runtime evidence,
not a claim about the unknown DLL installed on another Windows system.
Root separately inspected the requested Wine source; its VT_R8 VarRound uses
away-from-zero ties, so it must not replace this original-runtime evidence.
No Wine code was used to derive or implement the helper.

Native host text is0x7b000000: above all supplied DLL bases and below2GB. This
keeps ASLR brk mappings from colliding with preferred runtime mappings; no mapping
overwrite/retry or numeric instruction patch is used. VB exception raising for
invalid digits, locale/string/decimal Variant types and full application launch
remain excluded. Runtime files/original executable and IDA databases untouched.
