# TH/TH1 front expansion completion — 2026-11-01

Current front-expansion API and exact original guard/coupling evidence:
[th-front-expansion.md](th-front-expansion.md). Keywordfront_expansion is an
optional NativeHornSegment appended after chamber and neck. It requires both
front components active, Con/Exp/Par throat=Ap1, Cyl own area=Ap2, and no rear
geometry because native shaped mode disables its rear path. Root must apply
the returned coupled load/ratios once, with no second chamber transform.

Original setup guard is executed, not substituted: six independent zero-field
bypasses plus caption/profile gates are checked. Twelve nominal profile/layout
cases and retained TH regressions pass. Named focused receipt:
validation-th-front-expansion.json,10 tests/109 native calls. Seven added
specialized count-limit phase cases confirm source reference uses systemcurrent
in maximum-output branches. Previous named receipts remain historical and
unchanged. Topology fixture/API are stable; root owns calculator integration.

The following source-option and prior checkpoints remain for provenance.

---

# Specialized source option and phase continuation — 2026-11-01

Current evidence is [specialized-source-options.md](specialized-source-options.md).
New source options close PH/OD3 forced, five maximum-output constraints and both
passive filters using existing main_driver_network. OD3 has distinct early mouth
and final driver planes; counts change FINAL driver Q while early mouth states
stay fixed. The former unchanged-count observation was an early capture only.
OD3 combined correlation reads signed mouth FLOW phases, not local pressures;
root must pass Q fields to ripole_radiation_pressure. Full original pressure/phase
continuations qualify this corrected binding. General main rear-only phase uses
negative outward rear Q for current open-main paths; OD3 rear remains signed+.

New named receipt: validation-specialized-source-options.json,7 tests/143 native
calls, no failures/errors/skips. The previous validation-options-source.json and
all historical receipts remain unchanged. See the new evidence record for exact
packets/flags/captures and bounded scope. Subsequent paragraphs are historical.

---

# Hornresp topology reconstruction

Readable implementation: `../../../hornresp_topologies.py`. Native source:
Hornresp 60.60 executable SHA-256
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.
This is numerical reconstruction of specific native paths, not full Hornresp UI
or a claim that every mode and option is implemented.

The API uses cm, cm², Hz, cm/s and g/cm³. Acoustic impedance is
`g/(cm⁴ s)`; multiply by `1e5` for SI. Matrix orientation is native row-state
`[Qout,Pout]=[Qin,Pin]*M`; see [equations.md](equations.md) for equations,
native global/control bindings and pressure/flow normalization.

Implemented assemblies include serial finite/infinite horns, supplied sampled
profile arrays, offset OD/OD1/OD2, coupled TH/TH1 with distributed front/rear
chambers and cylindrical ducts, SH1–SH4 with optional shaped stub necks,
CH family independent front/rear horns with bounded chamber/neck options,
OD3 acoustic loading with native cylindrical mouth propagation, and PH1–PH4
coupled loop networks with native mouth states. OD reverses its closed path;
TH couples opposite driver faces; SH removes branch flow at its attachment.
All use the native closed-end sentinel `1e99+i*1e99` where the program does.
Do not replace TH face loads with independent radiation powers: either face
can have negative real load while the combined driver load is passive.

The authoritative mode dispatcher is `0x116e580`: OD3 goes to `0x1167630`,
multiple-driver/entry flags to `0x1135b80`, TH/TH1 to `0x10e4180`, PH1–4 to
`0x1140b20`, `0x1149590`, `0x1151c20`, `0x115ac70`, respectively. Other modes
run `0x10c0d20` then `0x10d8070`. [coverage.csv](coverage.csv) tracks individual
mode status; unresolved modes are not silently treated as serial horns.

## Reproduce the native comparisons

From the workspace root:

```sh
python3 analysis/recovery/topologies/build_native.py
python3 analysis/recovery/topologies/validate.py
```

`validation.json` contains each input/output/status and hashes of the Python,
tests, private fixture, original executable and built artifacts. The fixture
executes original x86 instructions in a Linux host with narrow numeric VB6
helper and immutable input-control stubs. The original executable is never
modified. Private image patches and their original/replacement bytes are in
`native/seh-patches.json` and other named patch receipts. No sealed IDA database
is opened. Prefix captures stop before unmodeled UI/output paths.

Current bounded option/source work is described in
[options-source-boundary.md](options-source-boundary.md), with exact APIs,
input packets, native binding/order/bypasses and capture boundaries. Current
focused gate:11 tests/124 original calls, no failures/errors/skips, recorded in
`validation-options-source.json`. This includes PH original inline driver/source
and OD3 original1134990 source continuations; prepared filter transfer is
supplied and only unchanged exact-quarter resistance rounding is admitted.

PH extra count and infinite branches match the existing main driver. OD3 extra
series/parallel counts leave native driver/mouth Q unchanged and cannot use the
common main driver's count scaling. Native source/flow substitutions remain in
older acoustic-only operations; the new operations190–193/210 do not make them.

Remaining boundaries include TH special shape1187cda and leakage/lumped
alternatives, PH/OD3 forced/limit/passive options, complete sampled/distributed
option combinations, and exact VB6 decimal rounding ties. Multiple-entry solvers
remain a separately missing subsystem. Con/Exp/Par dispatcher grids and Hyp
primitive/cutoff grids are qualified separately. Native Par approximations
retain their small determinant/power error and strict direct comparison bounds.

The historical full18-test/4605-call receipt remains unchanged and predates these
options. `validation-focused.json` is the latest focused receipt; older TH
front-chamber/front-duct and full checkpoints remain historical. Root owns
public calculator integration and the combined validation gate.
