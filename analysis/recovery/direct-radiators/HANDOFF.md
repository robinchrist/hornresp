# Direct-radiator/open-baffle recovery — 2026-11-13

## Integration contract

`hornresp_direct_radiators.DirectRadiator` selects:

| mode | Geometry and original classification |
|---|---|
| `infinite_baffle` | No finite area/depth fields. Bare front output. |
| `unbaffled` | Both entered depths <=0.1 cm; area equals effective Sd (default). |
| `flat_baffle` | Both depths <=0.1 cm; area strictly greater than effective Sd. |
| `h_frame` | Both entered depths >0.1 cm. |
| `u_frame` | Exactly one entered depth >0.1 cm; both front/rear orientations supported. |

Finite area must be >= effective driver Sd. H/U area is the constant common
S1=S2=S4=S5. The zero-length middle entries disappear from the public geometry.
These are native cylindrical frame branches, not a generic dipole substitute.
Ripole remains the existing OD3 API. No changes to shared files are owned here.

`direct_radiator_load(selection, frequency_hz, driver_area_cm2, space_factor=2,
sound_speed_cm_s=34400, density_g_cm3=.001205)` returns `DirectRadiatorLoad`:

- `front_impedance`, `rear_impedance`: native g/(cm⁴*s).
- `front_path`, `rear_path`: `HornLoad` normalized to each outward face flow.
- `spacing_cm`: original automatically prepared, one-decimal source spacing.
- `front_spacing_cm`, `rear_spacing_cm`: the unrounded empirical side values.
- `driver_impedance`: front+rear; do not add it as well as the two faces.

Use `main_driver_network` with both impedances. Native air loading on the back
of a bare infinite baffle is **not zero**: both faces use piston(Sd). An attached
sealed/vented/PR `RearChamber` replaces that rear air load through the existing
chamber helpers. Open baffles reject chambers. Infinite-baffle bare output is
front; an attached vented/PR chamber retains the existing rear/combined choices.
Open-baffle output supports front/rear/combined. Root owns public integration.

Multiply each final `volume_velocity_ratios[-1]` by actual SI driver Q; multiply
`pressure_per_throat_volume_velocity[-1]` by Q*1e5 for Pa. Rear Q is outward;
`combined_radiation_pressure` applies the native opposite-face convention once.
Use its existing power arguments and the prepared `spacing_cm`. Phase uses
front minus outward rear Q; rear-only phase has the ordinary negative sign.
Counts, filters, forced motion and limits keep ordinary main-driver semantics.
The Sd argument is already-effective driver area; earlier parameter-count scaling
must happen before area comparisons and spacing preparation.

`direct_radiator_directivity` selects the proven exposed-face piston branch
and combined open-baffle cosine branch. It adds correction to power-reference
SPL; it does not transform local mouth P. A framed front/rear side rejects the
unrecovered horn directivity kernel. Infinite bare combined output also rejects.
Thus this delivers acoustic mode selection and the proven angular branches,
not all angular/UI parity. The old single-area unbaffled record representation
and the CH-derived flat representation share these numerical loads/spacing;
this API selects the acoustic mode rather than recreating the old record layout.

## Original caller binding

Saved pseudocode under `analysis/vb6-current/pass-6/` was read without opening
any IDA database. Original EXE SHA256 is
`7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5`.

- `0x74e050`: setup IDs0x137 infinite;0x138 finite open-baffle subchoices401
  flat,402 H,403 U,404 existing Ripole/OD3.
- `0x909df0` lines4605..4658: either S1/S2 zero sets118728a (direct/infinite
  setup dispatch). Lines7200..7463 classify single-area flat/unbaffled versus
  infinite baffle. Lines7575..7885 classify CH-derived open baffles, requiring
  matching S1/S2/S4/S5, zero middle lengths (fields10/14), no front/rear chambers
  (field28*31 and29*33), and no closed-first selector. Front entered length<=.1
  sets11873e2; rear entered length<=.1 sets11873e4. Both short then compare area
  with effective Sd; otherwise one short is U and both long H.
- `0x909df0` lines8053..8138 calls `0x1180330` with numeric space, baffle area,
  effectiveSd=field20*1187960*1187704, and both entered depths.
- `0x10c0d20`:11873e2/11876a4/118728a select Sd for direct front piston;
  active frame uses the constant-area cylindrical path.
- `0x10d8070`:11873e0 bypasses generic front chamber;11873e4 bypasses rear
  frame. Rear caption None without an active rear frame calls piston(Sd).
  Capture after the complete front/rear load prefix is at0x10de729, before
  SI conversion and mechanical arithmetic. Native piston helper is0x10d78c0.
- `0x10b3460` skips forward front frame when11873e2 is set and rear frame when
  11873e4 is set; long cylindrical forward arithmetic is0x10fca10.
- `0x9ba6a0`:L12 exposed face uses0x111b8f0 with Sd (rear vent uses Ap).
  Combined output and11873e0 selects0x111b4a0 cosine. Framed-face Con/Bes/Exp/etc
  have separate kernels; they are not replaced with diaphragm piston radiation.

## Empirical spacing (`0x1180330`)

Native space factors .5,1,2,4 multiply baffle radius by1.8,1.6,1.2,1 respectively.
Clamp that effective radius r upward to driver radius a. Set entered front/rear
short depths to0. Let d be their sum and

`common = 1.136 - .19/(d/r + 1.14)`

`transition = r*(common - .308*exp(.455*(a/r)**2))`

`baseline = r*(common - .308*exp(.455))`

For each side depth L, choose L+baseline when L>transition; otherwise choose
`transition + (L/transition)*(L+baseline-transition)`. Preserve both unrounded
side values (native1188870/1188880), sum, and apply actual qualified R8 rounding
to1decimal. For a1000cm² flat baffle, Sd500cm² and half space, native spacing
is26.1cm, not zero. This prevents equal-mouth-flow cancellation being substituted
for the actual flat-baffle result.

## Validation and preservation

Build: `python analysis/recovery/direct-radiators/build_native.py`.
Focused gate: `python analysis/recovery/direct-radiators/validate.py`.
Result: **6 tests /68 original-x86 calls, zero failures/errors/skips**.
Receipt: `validation.json`; raw packet hex and source/artifact SHA256 included.
No comparison tolerance widened and no existing test/fixture was edited.

New private operations:

-300: actual0x10c0d20→0x10d8070 prefix with prepared finite open-baffle flags
  and numeric controls, captured at0x10de729. Tests front/rear independence,
  both U orientations, H, flat, unbaffled and nextafter(.1) boundary.
-301: entire original0x1180330 spacing arithmetic. Final rtcRound is a scoped
  scaled-binary64/FRNDINT shim matching the separately qualified OLEAUT/VB
  implementation; it is not claimed as an original runtime call in this fixture.
  Returned side values test the original arithmetic before final rounding.
-302: original direct/infinite branch with zero geometry,118728a and L12 caption;
  captures both native piston(Sd) loads.
-303: entire original0x10fca10 cylindrical forward flow/pressure arithmetic.

The same focused suite makes4 existing original main-driver output calls,
3existing combined-radiation calls and4existing piston/cosine calls. Load→driver
and driver→mouth/radiation checks are explicit compositions, not uninterrupted
Windows/UI runs. Nominal/threshold/high-frequency cases cover the branch inventory;
no historical Cartesian native suite is repeated here.

The builder reuses (reads) the established topology builder/stubs, writes a
private generated C source and native images under this directory, and adds only
SEH suppression for0x1180330. The generated C is separately hashed in this receipt.
Shared oracle images, prior receipts, original EXE and sealed database remain
untouched. No IDA, Wine, Windows startup, records or chart exports were run.
