# TH/TH1 front expansion — 2026-11-01

`tapped_horn_load(..., front_expansion: NativeHornSegment | None = None)`
completes the existing1187cda/1187cdc shaped front-path option. It does not add
a topology dispatcher or reinterpret an ordinary distributed rear chamber.
Default None preserves all earlier front/rear chamber and duct behavior.

## Actual geometry and order

Original setup0x79a390 reads fields28..33. The shape-selection menu changes
caption28 to Ap2 and caption31 from Lrc to Con/Cyl/Exp/Par. It sets1187ac8,
so setup's usual field28*1000 preparation stores1000*Ap2 in1187ab8. Here that
quantity is NOT a chamber volume; TH shape arithmetic explicitly divides it
by1000 to recover area Ap2. Source/menu bindings are visible in pass-6
007ce7a0.c23845–23900, 0079a390.c4690/4757/4780 and010e4180.c1612–1720.

Native bindings are:

| Entered field | Meaning in shaped mode | Prepared global |
| --- | --- | --- |
| 28 | Ap2 end area cm² | 1187ab8=1000*Ap2 |
| 29 | Ap1 neck/start area cm² | 11870f0 |
| 30 | Vtc cm³ | 1187acc |
| 31 | expansion length cm | 1187554 |
| 32 | neck length cm | 1187544 |
| 33 | Atc chamber area cm² | 1187118 |
| fixed caption31 | Con/Cyl/Exp/Par or default Lrc | 1187cdc |

The source-to-main-horn matrix is:

```
F = Cyl(Atc,Vtc/Atc) * Cyl(Ap1,Lp1) * Shape(Ap1,Ap2,Lexp)
R = identity
```

Con/Exp/Par use both entered areas. Cyl is a special native substitution:
its cylinder area is Ap2, ignoring Ap1 for that last segment. NativeHornSegment
Cyl therefore has BOTH end areas equal to Ap2 even when the preceding neck
area differs. For other profiles the expansion throat must equal the front
duct area. The coefficient/matrix dispatch uses the existing recovered
Con/Exp/Par/Cyl equations; inter-entry coupling and downstream mouth normalization
are unchanged. Returned face loads and inter-entry states include the entire F.
Do not apply a separate front chamber/expansion transform in root afterward.

## Guard and API restrictions

The ORIGINAL setup guard0x79db10..0x79e33d sets1187cda only if all six entered
fields are positive, caption29 is Ap1 and fixed profile is not Lrc. It multiplies
the entered fields as original x86 floating arithmetic and compares the result
with zero. The public API requires positive finite chamber/duct geometry and a
valid positive-length/area NativeHornSegment. Expansion geometry is not silently
ignored when those prerequisites are absent; ValueError identifies an inactive
chamber/duct or incompatible profile/throat.

Under1187cda, original TH rear matrix is identity regardless of the repurposed
rear globals. The API therefore rejects any nonzero rear chamber/duct scalar
when front_expansion is supplied, and root should reject explicit rear objects.
No separate rear volume/port interpretation is claimed in shaped mode.

The off branch is significant: if an entered field is zero, caption29 differs,
or profile is default Lrc, setup clears1187cda. TH then takes its existing front
and rear paths using the prepared globals. The fixture compares those raw
prepared off-branch values against existing rear-cylinder behavior; it does
not claim the shaped API accepts those invalid/inactive geometries.

## Original guard plus original TH coupling fixture

New operations230/231/232 choose TH3/TH4/TH1. Packet:

`[Vtc,Atc,Ap1,Lp1,Ap2,Lexp,f,profileId,captionAp1]`.

Profile0/1/2/3 is Con/Exp/Par/Cyl;4 is default Lrc for guard testing.
Main Con geometry is100/200/400/500/600, lengths30/25/50/40, truncated forTH3;
space2 and air34400cm/s/.001205g/cm³ are fixed. Narrow existing numeric getters
supply the actual six controls and Ap1 caption to original setup arithmetic.
A saved-frame wrapper enters79db10. A private jump at79e33d returns to the
fixture BEFORE the next input read; exact entry/stop/original/replacement bytes
are in `native/th-expansion-setup-stop.json`. No setup equation or guard result
is supplied by the fixture.

Prepared scalar globals are then supplied with the explicit conversions above,
and original10e4180 executes to the existing coupling capture10e8f76. Full
native original coupling outputs are first face Z, second face Z, final
inter-entry P/Q; packet field8 additionally reports actual1187cda. This is
numeric setup-guard plus entry-to-coupling qualification, not full UI setup or
later TH driver/SPL/chart execution.

Twelve nominal cases cover every layout and expansion profile with noncommuting
areas Atc160/Ap1=75/Ap2=275 and lengthsVtc/Atc=5,neck12,expansion20. Eight guard
cases independently zero each field, use Lrc and change the Ap1 caption.
Python tests also reject inactive paths, rear options, unsupported profile and
wrong shaped throat. Existing TH front/rear chamber and duct tests retain51
native calls. Three existing numerical invariant tests also pass.

## Limit-count source-phase discriminator retained in this gate

During this rebuild seven original PH/OD3 final-phase cases were added to the
existing source-phase test: max input-power limit with additional counts2/3,
for all four PH modes and all three OD3 output selectors. Required source phase
in these maximum-output branches uses `(systemZi+Rg)*system_current`, because
native code multiplies the local current back by parallel count before source
reconstruction. Forced branches use their branch/current convention. Previous
unit-count limit tests could not distinguish these references. This amends the
generalized reference wording in the earlier specialized source notes while
preserving their named receipt unchanged.

Final focused receipt`validation-th-front-expansion.json` records10 tests,
109 original calls:20 new TH,51 retained TH,38 specialized final-phase/pressure
calls (including the seven new count-limit discriminators). All pass; exact
source/input/raw-output/artifact hashes are recorded and rechecked. Named
previous source/chamber/full checkpoints remain unchanged. Root owns public
calculator wiring and the later combined gate. No Windows/UI execution,
new dispatcher, generic array radiation or unrelated subsystem was added.
