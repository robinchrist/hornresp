# Horn profile recovery handoff — stopped at user request

No new experiments remain running. Scope is ready for the requested GPT-6.1 Sol
high replacement. Workspace is shared and not a Git checkout. Preserve every
existing artifact. Do not open the sealed Hornresp.i64. Original EXE SHA256:
7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5.
VA file offset = VA-0x400000. All source decompilations:
analysis/vb6-current/pass-6/fresh-check-20261101T045317Z/worker-{1,2,3}/*.c.

## Completed APIs

`hornresp_profiles.py`:
- profile_radius/profile_area: Con,Exp,Par,Bes,Hyp,Obl,Rad,Sph,Tra,Lec.
- profile_coordinates: native40-interval display/export; Lec returning lip.
- le_cleach_profile: discrete numeric construction including native1-based
  mouth/max-x/max-radius indices, slopes, returned tangent angle.
- le_cleach_export: interpolation with **explicit keyword length**.
- profile_volume: all10 profiles; returns(unrounded litres, possibly changed L).
  Tra changes length; final3-decimal display rounding intentionally omitted.
- segment_volume: separate Con/Exp/Par/Hyp schematic volume core.
- _profile_radius_unchecked is private arithmetic shared by acoustic sampler:
  native multiplication step*count can exceed L by a few ulps. Public radius
  still validates position within[0,L].

`hornresp_profile_losses.py`:
- acoustic_profile_samples(profile,S1,S2,L,parameter=...,cutoff_hz=...,
  sound_speed=34400,radiation_angle=2,curved_wavefront=True,grid_parameter=0).
  Returns dict areas,lengths,forward_areas,forward_lengths,count,length,mouth_area.
  All arrays indexed0..count. `areas/lengths` are reverse acoustic arrays
  0x1188360/64; `forward_areas/forward_lengths` are0x1188358/5C, consumed by
  native forward0x10D73A0. Earlier messages called these display arrays; that
  was a premature name, now corrected. They are NOT40-point export coordinates.
- Supports Bes,Exp,Hyp,Obl,Rad,Sph,Tra,Lec, including infiniteObl(Ang0).
  Con/Par and Exp/Hyp wavefront-off explicitly bypass native sampler; Besm0
  skips native radius population and is rejected. Do not claim these missing
  sampler branches are missing analytical segment support.
- segment_material_propagation(frequency, seven_resistivities, *,sound_speed,
  density,density_si): native seven-entry active material preparation. Returns
  (tuple of k,tuple of Z) for native indices1..7. Reuses shared propagation law.
  Zero resistivity is lossless; disabled global filling leaves native arrays
  unchanged and is deliberately outside this helper.

Units: geometrycm/cm², frequenciesHz, sound speedcm/s, densityg/cm³,
density_sikg/m³, resistivitymks rayls/m. `grid_parameter` is0x1187750;
its UI identity is not established.

## Exact qualification and files

Last already-running qualification completed after stop was requested:
`python3 analysis/recovery/profiles/validate_profiles.py`
**10 tests PASS,0 skipped,2423 original-x86 calls,26.719seconds**.
Durable inputs/outputs and source/harness hashes: `validation.json`.
Breakdown:1674 coordinate/construction/volume calls,665 acoustic-node calls,
84 seven-segment material-prefix calls. Parent's earlier combined suite was
89tests7274nativecalls and includes only our earlier1674; do NOT add this
entire2423 to that total without subtracting the overlapping1674.

Hash caveat: after the test process finished, the module header docstring in
hornresp_profile_losses.py was corrected to acknowledge the new material
helper. No executable Python changed after qualification. Receipt hash for
that single file is therefore historical; all other receipt hashes currently
match. Do not silently rewrite the original qualification receipt. README,
evidence copies and this handoff were also saved afterward and are not in its
hash list. Next agent may requalify the documentation-only delta if desired.

Owned changed/new files (no shared root docs/tools/modules edited):
- hornresp_profiles.py; hornresp_profile_losses.py
- tests/test_profiles.py; tests/test_profiles_acoustic.py
- analysis/recovery/profiles/README.md,HANDOFF.md,validation.json
- private build_native_oracle.py,native_oracle.c,native_oracle_host.c,fixture.inc,
  validate_profiles.py; private native/ outputs and patch manifests
- evidence/ includes decoded original instructions and saved clean C for
  exporter,Lec,volume,Hypex,acoustic sampler,material prefix and binding routines.

Private harness is independent of shared tools. Rebuild only with
`python3 analysis/recovery/profiles/build_native_oracle.py`; coordinate with
parent before rebuilding while combined tests may read the private binary.
Current builder asserts196SEH patches. Explicit arithmetic-prefix stops are
0xAEFA66(old baseline) and0xC0722F(new seven-material loop). The latter must be
atC0722F, notC07229: loop completion jumps directly toC0722F.

Operations100exporter,101Lecconstructor,102Hypexvolume,103Lec+export,
104allprofilevolume,105actualsampler,106sevenmaterialprefix.
105inputs=[kind,S1,S2,L,param,fc,c,selected,Ang,curved,grid,unusedInitialRadGlobal].
Outputs0..7=[forwardArea,reverseArea,forwardLength,reverseLength,count,L,S2,
reverseArea0];output8 is final0x118784C,output9 original inputL.
Kinds0..9=Con,Exp,Par,Bes,Hyp,Obl,Rad,Sph,Tra,Lec.
106inputs=[frequency,c,rho,rho_si,Fr1..Fr7,selected1based];outputs0..3=kRe,kIm,ZRe,ZIm.

## Integration findings

Reversearea0=S1*2/effectiveAng;forwardarea0=S1;bothlength0=0.
Forward entries arepi*r² andstep. Reverse entries scale radius bysqrt(2/Ang)
and add native accumulated sag correction. README has exact equations.
Rad recomputes0x118784C=R*min(r2-r1,L)/((r2-r1)²+L²); it is NOT an independent
user input. Correction1below1,else reciprocal. Both branches are native-tested.
InfiniteObl can revise returnedL after count/step computation. Preserve actual
arrays: sum(lengths) can differ materially from returnedL. OriginalS2 restored.
Lec can change mouth_area to forward endpoint; retained by returned dict.

Parent/topology must pass reverse arrays directly to sampled_horn_load with
reference_area=originalS1, retaining its fixed factor2,area0/S1 scaling and
12-decimal rounding. Topology agent owns0x10D73A0 sampled forward and caller
0x10B3460 physical pressure/flow binding; pass forward arrays there. Parent
was informed of APIs and final key rename. Full combined network integration
was not completed/qualified by this agent.

## Static material binding recovered

Original0xAEE890 belongs to frmMultipleEntry per vb6-objects.json. Its field
+2824,index1 is Fr airflow resistivity, not an unidentified length:
0x9EE470 copies frmMain.txtHp(29) into auxiliaryrecord+240;
0xAD6E80 line2280 copies it to frmMultipleEntry+2824,index1;
0xA43B30 compares frmMain.lblHp(29) with UTF16literal0x45CF8C='Fr' before
corresponding writeback. Help1461definesFrmksrayls/m;help766specifiesFr for
ME1/ME2 throat-port tubes. Save evidence/material-label-binding.txt and copied
binding C. Shared hornresp_losses.py still calls material identity unverified;
parent owns its documentation update. No shared module was modified.

0xC05FB0 is frmParaflex and prepares seven materials from object+1984,indices
1..7, writing1187C30/4C(Zre/im),11874C8/E4(kre/im); globalflag*11888B0 enables
that preparation. Formula matches existing propagation_values in all84calls.
Do NOT conflate field offsets across classes:0xDF99B0 is frmSpeaker, whose
field+2824 is geometry length storage, unlike frmMultipleEntry+2824.

## Explicit limitations and next work

1. Finish topology/root integration with true forward/reverse arrays and native
   pressure/flow caller normalization; add joined native comparisons before
   claiming end-to-end parity.
2. Partial filling placement remains unimplemented. Investigated only statically:
   0xDF99B0 worker2 partitions Con/Exp/Par at a boundary derived from
   (100-abs(global1188950[index]))*frmSpeaker.lengthArray2824[index]/100.
   Read entire function/callers before implementation. Fr/Tal mapping and reverse
   orientation for compound horn2 must be traced, not inferred from help alone.
3. Per-profile distributed attenuation beyond the seven-entry preparation is not
   joined to generated-profile propagation. Native sampler itself contains only
   geometric wavefront correction; do not mislabel it an attenuation law.
4. Near exact unrounded Lec interpolation endpoint, x87/libm accumulated ulps can
   alter strict native segment selection. Saved diagnostic
   evidence/le-cleach-interpolation-boundary.json. Qualified Lec export cases
   use identical two-decimal UI lengths; do not hide this with loose tolerances.
5. VBstring parsing, full Windows UI, final volume formatting tie behavior and
   full charts are not qualified. Numeric/control fixtures are bounded and
   original arithmetic runs in isolated x86 under a64-bit host. Wine app startup
   remained blocked by environment socket binding; not revisited here.

For source arithmetic remember __vbaVarSub(out,right,left)=left-right and
__vbaVarDiv(out,right,left)=left/right; comparisons likewise compare second to
first. Misreading this caused an intermediate Rad min/max error, now fixed and
native-qualified. Avoid textbook formulas as native implementation evidence.

## GPT-6.1 Sol continuation checkpoint

The original stopped-agent receipt above remains historical and was not
rewritten. New joined-validation.json records177 successful original chains
sampler8A5E60→reverse10BFFC0→forward10D73A0, with actual arrays left native.
Root's ProfileHorn calculator integration can use this binding evidence.
Private operation109 uses sampler105's packet, but input7 is frequency;
outputs0..5=Zre,Zim,Qre,Qim,Pre,Pim,6=count,7=moutharea,8=returnedL,9=inputL.
Private build is currently stable with220 scoped SEH patches.

Added owned numeric APIs partial_filling_geometry and material_segment_matrices.
They expose native Tal storage and explicit helper area argument order. Do not
claim UI-level Tal orientation yet. Geometry matches63 original calls. Material
prefix→geometry→native reverse/forward fixture108 exercises360 cases; three
lossy Par numerical disagreements remain. A fourth native denominator-zero case
also raises ZeroDivisionError in Python and is asserted as a matching failure.
Five Fr0/abs(Tal)=100 cases additionally match native bypass behavior. The exact
four diagnostic packets and per-material-piece native matrix reductions live
in evidence/partial-filling-parabolic-failures.json. Root was notified and owns
the shared numerical fix. No failure cases were removed or tolerance-loosened.

Native Tal binding evidence:0xF0C290 transforms nonzero entered p to sign(p)*100-p,
zero to100;0xF39590 enables a segment iff Fr>0 and abs(nativeTal)!=100.
The DF99B0 split helper and the reverse/forward dispatchers place lengths
separately for their explicit arguments. Their application's geometric caller
orientation is still open. Source copies for DF99B0,1165F30,11667F0,1164AF0,
F0C290,F39590 were retained under evidence/. No shared root module was edited.

### Bessel disagreement attribution (requested by root)

Root applied the explicit asymptotic division ordering in shared
hornresp_special.py. The profiles agent made no shared change. A diagnostic
`probe_bessel_rounding.py` replaces helpers only in memory, calling existing
native operations0/1 (complex trig),10(sqrt),14(real power),15(Bessel).
`evidence/bessel-rounding-attribution.json` retains258 original calls.
For all nine asymptotic Bessel arguments behind the four retained filling
cases, replacing native complex_sin/cos alone makes every Bessel component
bit-identical. Replacing only real power changes none of the remaining ULPs;
replacing sqrt adds no benefit. No transcendental emulation was added.

The decoded native cosine instructions are retained as
`evidence/complex-cosine-x87.txt`:1116b41..b5c and1116b75..b91 implement
exp(+/-imag) with fldl2e/f2xm1/fscale and store binary64 exponential values;
1116b9d uses fcos,1116bac..bb2 sums/multiplies on the x87 stack,
1116bbd divides by2, and only1116bd6 stores the final component to binary64.
Imaginary output similarly uses fsin at1116c43 and stays on the x87 stack
through sum/product/division before its final store1116c7e. Python math libm
calls and intermediate binary64 operations need not produce identical ULPs.
The source of the remaining amplified error is therefore bounded concretely
inside the native trig helpers, not guessed from final matrix disagreement.

## Bounded normal filling deliverable completed

New root integration API:
`normal_filled_segment_transfer(profile,S1,S2,L,frequency,Fr,*,tal_percent=100,
 sound_speed=34400,density=.001205,density_si=1.205)` returns a single2x2matrix
for the normal finite Con/Exp path. `tal_percent_to_native(p)` accepts whole
entered percentages[-100,100], converting nonzero p to sign(p)*100-p and0to100.
Fr0 or entered0 is lossless; either signed100 is fully filled. Other profile
and compound/reversed bindings remain unsupported by this new convenience API.
Root owns hornresp.py integration. No shared root file was edited.

Focused receipt: normal-filling-validation.json, **2testsPASS,0skipped,12native
caller chains**,3e-11relative/2e-13absolute. Command:
`python3 analysis/recovery/profiles/validate_normal_filling.py`.
The actual native chain is integer Tal keyhandlerD7B130→preparation caller
E761C0→DF99B0(segment1)→complete normal loadDD2F30→originalforward11667F0.
Numeric-string/control stubs handle only the fixed integer inputs; unrelated UI
work is not executed. The original E761C0 first call atE762F3 passes object
S1(+1424),S2(+1432),L(+1568) through private slot3504. Its following segment2
call hands control to the fixture. DD2F30 normal reverse is1165810, pairing
with11667F0 forward. Earlier fixture108 instead used opposite reverse1165F30;
its distinct matrix API and three deferred Par failures were preserved.

Original numeric entry behavior differs from help: positive enteredTal fills
from the mouth, negative fills from the throat in this qualified normal path.
+40→native+60→mouth40%;-40→native-60→throat40%;0empty;±100full.
This was verified through actual entry/preparation/load callers, not inferred
from help. README records the source/caller bindings and complete op110 packet.

Private builder/oracle are stable with232 scoped SEH patches. No new stop patch
was added; the existing AEE890/C05FB0 prefix stops remain unchanged. The bounded
qualification did not rerun historical Cartesian grids or resume the deferred
Par/x87 work. All original diagnostic packets/tests/evidence remain intact.

## Bounded finite normal horn-load assembly delivery

`hornresp_topologies.py` adds `HornFilling(airflow_resistivity_mks,
tal_percent=100)` and `horn_load(..., fillings=None)`. A provided sequence has
one HornFilling or None per segment. Only finite normal Con/Exp accepts a filling
entry, including disabled entries; unqualified profiles/infinite paths raise.
Existing lossless callers and the NativeHornSegment shape are unchanged.
Material matrices use only `normal_filled_segment_transfer`, preserving the
actual1165810 reverse/11667F0 forward pairing. Parent owns calculator exposure.

New `tests/test_filled_horns.py`: four PASS, zero skipped,13 original operation110
chains. `filled-horns-validation.json` saves these native packets and hashes.
Tolerance remains3e-11relative/2e-13absolute. Checks include equal-area Exp,
contracting Con, both signs, full/empty/Fr0, unsupported scope, mixed serial
composition, material dissipation and air power conservation. Existing focused
normal profile binding tests also pass(two tests). No existing test or shared
root documentation/tooling was edited; deferred Par cases remain intact.
The existing topology suite also passed all21 tests, zero skipped, in28.311s:
`python3 -m unittest discover -s tests -p test_topologies.py -v`.

Power trace handed to root: saved `worker-3/010d8070.c` lines4909–4916 writes
11877A4 from front load resistance and squared driver flow BEFORE forwarding
at5004; its output branches5050,5086,5385,5483 consume that same global.
Saved `worker-2/010b3460.c` has no11877A4 write. Thus keep the recovered main
input-power reference distinct from physical finite-mouth transmitted power.
This is static source evidence, not full native filled-driver/UI qualification.
Root will retain current main power/SPL semantics and document the distinction;
the returned mouth P/Q carries transmitted power for consistent RMS units.
# Current lossy Par completion — 2026-11-01

The three historical lossy Par comparisons now pass unchanged. New
`losses-finish-validation.json`:17testsPASS,572original-x86 calls,0skips;
source/input/output/raw-byte hashes retained and stable after testing.
`evidence/loss-arithmetic-resolution.md` gives the corrected source-bound
diagnosis; preserve all earlier attribution/failure evidence as historical.
The earlier reduction stored Python k/Z, not actual prefix captures. The fix
restores native nested-root register precision and scalar quotient order in
`hornresp_losses.propagation_values`, extended trig only for asymptotic Bessel,
separate Y0 scaling, and final Par matrix product/scale/division order.
All360 original partial-material cases stay present. Native zero denominator
still matches Python ZeroDivisionError; no tolerance widened.

`normal_filled_segment_transfer` now accepts Par as well as Con/Exp, with its
unchanged API/Tal semantics.14new original op110 caller chains passed the
existing3e-11relative/2e-13absolute tolerance: nominal, both signs, full/empty,
Fr0, contraction/equal/nearequal areas, material small-slope fallback sides and
former cancellation geometry. The private fixture's op110 now admits labelPar
and delegates its coefficient-array requests to the existing bounded Bessel
constructor. Current private image has238SEH patches (six for the later driver
conversion methods) and both old prefix
stops. No more fixture rebuild is needed for root integration/combined gate.

Public horn_load guard and HornFilling docs now include Par; its four-test suite
passes19 native chains including sixPar public caller cases. Root owns remaining
calculator tests/docs. Do not broaden filling to infinite,
sampled or other topology paths. No original EXE or sealed IDB write occurred.

---

# Prepared driver conversion continuation — 2026-11-01

New `hornresp_driver_conversion.py` and `tests/test_driver_conversion.py` expose
the previously traced frmCalcDriver arithmetic without assuming formatter or
decimal-round behavior. Forward `thiele_small_to_electromechanical_numeric`
requires keyword `prepared_cms_m_per_n`; outputs raw/preparedCms and pre-round
Mmd/Bl/Rms. Inverse `electromechanical_to_thiele_small_numeric` returnsFs/Vas
and explicitly named pre-round Qes/Qms; noQts. Full workflow stays open until
the actual scientific formatter/round/coercion/output bounds are qualified.

`driver-conversion-validation.json`:3testsPASS,12original calls,0skips,
source/input/output/raw-byte hashes stable after the gate. Original5CFDA0 runs
through both exact scientific-format call sites with supplied preparedCms;
original5D1130 runs its actual piston air-mass resonance search, then captures
before quality rounding feedsQts. `DRIVER-CONVERSION.md` records precise call
addresses and packet layout. Native operations111/112 add no arithmetic patch;
only six SEH instructions covering the two methods were removed. Private build
is now238patches and stable. Final losses/public-Par gate was refreshed against
this same image:17tests/572callsPASS. Root may run the combined gate now.

Root owns public imports/integration. No additional fixture rebuild or numeric
module edit is planned. Keep prepared boundaries unchanged pending the separate
newly supplied OLEAUT runtime investigation; no result from it was assumed here.

# Current automatic conversion / temperature completion — 2026-11-01

The subsequent isolated runtime-formatting investigation qualified supplied
VB→oa2k OLEAUT32 science formatting→VB numeric coercion under explicit prepared
enUS/deDE numeric locale/heap/TLS data. Original instructions are unchanged.
The proven arithmetic retains80-bit packed-BCD scaling/rounding,15 significant
decimal digits, then three-digit half-up science formatting. A retained input
0.0002804999999999995 gives native2.81E-04 versus directPython2.80E-04.
`runtime-formatting/validation.json` records135 original formatting/coercion
calls and62 exact table-coefficient assertions, with end-of-test hash check.

New ordinary APIs `thiele_small_to_electromechanical` and
`electromechanical_to_thiele_small` return ElectromechanicalParameters and
ThieleSmallParameters. Existing `_numeric` APIs are unchanged. The refreshed
driver-conversion receipt is5tests/48callsPASS:26 original full numeric-method /
actual-runtime chains,12 prepared boundaries and10 science boundary checks.
Primary rounded fields match exactly; final inverse Mms is the unrounded
native field recomputed from rounded Fs. Qts uses already-rounded Qes/Qms.
`DRIVER-CONVERSION.md` and sibling runtime-formatting README give exact units,
source calls and the selected2.40.4531.0 formatter-candidate boundary.

Added only `hornresp_rounding.prepare_temperature_c`; existing round_r8 code
is unchanged. Literal0 formatting/coercion matches36 original calls covering
signed ties/neighbors and signed zero in both prepared locales.20.5→21,
-20.5→-21, nextafter(20.5,0)→21; formatted zero becomes positive0. Root owns
fractional-temperature calculator wiring and public exports. All numerical
modules/fixtures are frozen for the final combined gate. No more edits planned
outside docs/receipts. This does not establish all six formatter versions,
general Windows locale behavior or UI input workflows.

