# Recovered E-M/T-S numeric fields

The ordinary APIs now restore scientific Cms preparation and decimal-rounded
numeric output fields using actual-runtime-qualified arithmetic:

- `thiele_small_to_electromechanical` returns `ElectromechanicalParameters`:
  Sdcm², Reohms, BlT·m, Cmsm/N, RmsN·s/m, Mmdgrams and the canonical scientific
  Cms text. Sd/Re/Bl/Rms/Mmd use the original two-decimal rounding.
- `electromechanical_to_thiele_small` returns `ThieleSmallParameters`:
  Sdcm², Reohms, FsHz, Vaslitres, Qes, Qms, Qts and Mmsgrams. Sd/Re/Fs use two
  decimals; Vas/Qes/Qms/Qts use three. Qts consumes already-rounded Qes/Qms.
  Final Mms is recomputed from the rounded Fs and input Cms and is unrounded,
  matching the final native auxiliary array field rather than an earlier
  rounded intermediate.

`driver-conversion-validation.json` now records **five passing tests and48
original calls**, with source/input/output hashes stable after testing.
Twenty-six calls compose the actual original calculator methods with supplied
VB and oa2k OLEAUT32 scientific formatting, numeric coercion and decimal
rounding under both prepared enUS/deDE numeric locales. All six forward and
seven primary inverse numeric fields match exactly. The auxiliary inverse
Mms retains2e-12relative/2e-14absolute tolerance. The gate preserves a Qts case
where rounding qualities first gives.262 while using their raw values gives
.263, and a500.005cm² case that requires the native area-conversion round trip.

The formatter qualification is specifically the supplied oa2k OLEAUT32
version2.40.4531.0 with explicit numeric locale/heap/TLS state. Other formatter
versions, user overrides and general UI input validation remain outside this
claim. See `../runtime-formatting/README.md` for exact original calls, the
packed-BCD/15-digit preparation and the retained Python-format disagreement.
Known method-specific output guards are retained; additional UI input bounds
are not invented. In particular5CFDA0 bounds Cms/Mmd/Bl/Rms but does not check
Sd/Re ranges here, whereas5D1130 explicitly checks its rounded Sd/Re outputs.

## Retained prepared numeric boundaries

`hornresp_driver_conversion.py` qualifies the already traced arithmetic in
frmCalcDriver methods5CFDA0 and5D1130. It deliberately exposes the original
runtime preparation boundaries instead of guessing scientific formatting or
decimal rounding. This is not a design wizard or a complete UI workflow.

`thiele_small_to_electromechanical_numeric(Sd,Re,Fs,Vas,Qes,Qms,
prepared_cms_m_per_n=...)` takes Sdcm², Reohms, FsHz and Vaslitres. The prepared
Cms keyword is required. The result contains the raw compliance derived from
Vas, the explicitly supplied prepared compliance, and Mmdgrams, BlT·m and
RmsN·s/m before their display rounding. Cms usesm/N. Sound speedcm/s and density
g/cm³ are explicit keywords with the existing native defaults34400/.001205.

The native forward sequence is material to the result:

1. Copy the six input numbers from object array+352 into Sd+216, Re+184,
   Fs+92, Vas+232, Qes+132 and Qms+152.
2. Derive rawCms at+72 as `Vas*1e6/(rho*c²*Sd²)`.
3. Call actual IAT401090 `rtcVarFromFormatVar` at5CFFB0 using the literal
   `0.00E+00`, then store the formatter result back at+72. All following
   calculations consume this prepared Cms. The fixture validates that exact
   literal and supplies the prepared number from the packet.
4. Run original piston radiation10D78C0 with Sd and space factor2. Calculate
   air mass, subtract it from `1/(omega²*Cms*1e-3)` to obtain Mmd, then calculate
   Bl and Rms. The fixture passes only values separated from the native rounded
   validation bounds; its round stubs do not determine these independent
   expressions.
5. Reach the second scientific formatter at5D05F4 with the same prepared Cms.
   Capture numeric outputs at the last Mmd round call5D064F, before that final
   round, Qts or any UI methods execute. Both formatter calls are counted
   in every native packet.

`electromechanical_to_thiele_small_numeric(Sd,Re,Bl,Cms,Rms,Mmd)` uses the same
public units. It returns FsHz, Vaslitres, `qes_before_rounding` and
`qms_before_rounding`. It does not return Qts.

The native inverse first converts Sdcm² to m² and Mmdgrams tokg. It bisects
between0 and `1/(2*pi*sqrt(Cms*Mmd_kg))`, retaining the last tested midpoint
once the bracket width is strictly below1e-4Hz. The piston routine receives SI
area and SI wavenumber as a dimensionless-reactance generator; the original
explicitly cancels its cgs impedance scale before calculating SI air mass.
No implicit area conversion was inserted into the shared piston helper.

The inverse fixture reaches actual rtcRound calls5D17A9(Qes) and5D1864(Qms).
It captures the first pre-round input, copies it only to allow the independent
Qms arithmetic to run, and exits at the second pre-round input. It executes no
Qts calculation. The original would compute Qts from the **rounded** Qes/Qms;
computing it from these exposed raw results would change that workflow.

Private operation111 inputs are Sd,Re,Fs,Vas,Qes,Qms,preparedCms,cgsSpeed,cgsRho;
outputs0..4 are rawCms,preparedCms,Mmd,Bl,Rms, with output5 the formatter count2.
Operation112 inputs are Sd,Re,Bl,Cms,Rms,Mmd,cgsSpeed,cgsRho; outputs0..3 are
Fs,Vas_m3,rawQes,rawQms. Remaining slots are zero. The public API converts the
captured inverse Vas_m3 to litres.

The12 prepared-boundary calls remain within the current48-call receipt.
Five forward cases include a changed atmosphere; seven inverse cases include
a changed atmosphere and the one-versus-two iteration boundary at the strict
bracket stop. Their comparisons retain2e-12relative and2e-14absolute.
Invalid/nonpositive inputs and the required prepared-Cms boundary are checked
without invoking UI behavior.

Reproduce:

```
python analysis/recovery/profiles/validate_driver_conversion.py
```

Saved complete sources are `analysis/vb6-current/pass-6/005cfda0.c` and
`005d1130.c`; original instruction bytes and addresses are retained in
`analysis/initial/evidence/driver-calculator.asm`. The private image now has
238 scoped SEH replacements, six newly covering these two methods, and the
existing two arithmetic-prefix stops. No conversion arithmetic bytes were
patched. No original executable or sealed IDB was modified.

These retained prepared APIs are unchanged and remain useful at the explicit
preparation boundary. The newer ordinary APIs apply the now-qualified runtime
preparation and rounding; broader UI/runtime-version claims remain separate.
