# Design record to calculator

`prepare_record_calculator(record)` accepts a labelled `HornrespRecord`
or an older positional `LegacyHornrespRecord`. It upgrades legacy input
with `upgrade_legacy_record`; pass `template=` to supply the form controls
the older file omitted. A current design `DatRecord` uses
`record_exchange_from_dat`, with the same template option for captions
missing from the binary layout. For the reserved DAT template row,
convert explicitly using `record_exchange_from_dat(..., reserved_template=True)`.

The returned `RecordCalculatorInputs` contains `segments`, `driver`,
`rear_chamber` and an immutable `options` mapping. Call `.at(frequency_hz)`
or `.sweep()` with optional calculator overrides. Select the main
chamber resonance mask with `lumped=True`, sampled curved-wavefront
preparation with `curved_wavefront=True`, and stored limiter selection
with `maximum_output=True`.

## Recovered binding

| Record controls | Preparation |
| --- | --- |
| Ang, Eg/Vel/Acc, Rg | Ang in multiples of π, source in RMS units. Ang 0 selects an infinite ordinary horn. |
| Successive S/L rows | The four ordered sections retain both aperture areas, including a deliberately stepped joint. The active length caption selects the flare. |
| Sd, Bl/Bls/Blp, Cms, Rms, Mmd, Le, Re, Nd | Sd in cm², Mmd in g, Le in mH, Cms in m/N. Apply dual coils, isobaric module and multi-driver scaling before the main solve. |
| Slots 28–34, status 102–104 | Slot 102 packs Lossy Le and the Vrc unit. Convert Leb/Le from mH to H for the semi-inductance circuit. FDD uses its separate Rms and Ams. |
| Vrc, Lrc, Fr, Tal, Vtc, Atc | Rear volume in litres or cc according to slot 102, front volume in cc. A distributed lined rear chamber uses entered Fr and thickness. |
| Ap/Lpt, QL | Normal rear vent plus selected inner end correction. For an inline direct radiator, QL may appear as a QL row or a Cir code equal to `−100 − 10 × QL`. Supply `leakage_q=` when no value is saved. |
| Ap1, Lp or flare caption | Chamber then throat adaptor. Ordinary offset paths select a cylindrical adaptor. |
| Fr1–4, Tal1–4 | Preserve signed material placement. CH-derived frame section 4 reverses it for the outward rear path. |
| Maximum SPL Setting | Bits 4 through 0 select Pamp, Vamp, Iamp, Pmax and Xmax respectively. |
| Filter Type, alignment, bands and components | Apply saved crossover/parametric EQ, passive ladder or passive Le Cléac'h network to voltage drive. |

The ordinary geometry paths include finite and infinite horns with
verified analytic flares, exposed-face direct radiators, and flat, H-
and U-frame baffles. Offset OD through OD3, compound CH through CH3,
tapped TH/TH1 and stubbed SH1–SH4 use their typed calculator paths for
the corresponding supported geometry. The SH absorber comes from
section four, independently of the number of active main sections.
The extra tapped port uses captions on slots 35 and 42. Unsupported
topology, termination and chamber combinations raise a specific error
at preparation.

The exchange format carries dimensions and saved controls. Chart
output and resonance masking remain session choices. Default output
is combined for a vented, paired-horn or finite open-baffle system.
The documented normal horn combined chart with an exposed rear
diaphragm lacks a qualified portable selector. Specify `radiation="front"`
for that record to calculate the front output with the rear air load.
Automatic combined mouth spacing outside an open baffle likewise
requires separate prepared path geometry.

## Specialized records

- The band-pass, double-bass-reflex and aperiodic bi-chamber records store
  Vc/Lc and Ap/Lp pairs in successive four-field sections. `PR` selects
  a diaphragm at the indicated port. APR records use Sp2 in place of Lc2;
  their second chamber is lumped and has no physical axial depth.
- BP4 and BP6 read Lo1 and Lo2 as offsets in centimetres. The original
  form uses Lc1 minus Lo1 for the first near section. The second near
  section uses Lc2 minus Lo2 for BP4/BP6S and Lo2 for BP6P.
- At `0x517250`, enclosed ports receive the correction specific to
  their flanged, unflanged or interchamber location when the lumped
  resonance is below the quarter-wave limit. At `0x5c8620`, the form
  scans 371 dry motional-impedance magnitudes from 10 Hz. The first dip
  in its accepted index range, or its first peak otherwise, gives the
  reference frequency rounded to 0.1 Hz. QL sets a separate leakage
  resistance for each chamber from this frequency and its compliance.
- Sp1–Sp9, Cmp, Mmp, Rmp and Added Mass supply the ordinary passive
  radiator and its count. Closed offset records in the qualifying
  OD, OD1 and CH1 configurations use the same native selector as
  the existing side-termination calculator.
- PH1–PH4 store S6, S8 and S9 in slots 36, 38 and 40. The intervening
  rows store the three loop lengths and flare captions. The first
  two sections share a flare and the native interpolation at
  `0x1148ff0` determines their junction area.
- For a first-section Bes, Hyp, Lec, Obl, Rad or Sph profile, slot 11
  stores m, T, AT or R according to its caption. Slot 7 remains F12.
- In CH and CH1 the rear horn always occupies section slot four. The
  typed geometry contains the contiguous front sections followed by the
  rear section. CH allows one to three front sections and CH1 allows two
  or three. OD through OD2 and SH1 through SH4 accept the saved Fr/Tal
  rear-chamber lining controls.

Use `MultipleEntryWizard.from_records(nd, me1, me2=None)` for a forward
Nd record and its active Multiple Entry companions. The ordinary binder
reports missing or unsupported geometry for closed records outside the
recovered selectors and legacy captions whose required settings are absent.
Automatic spacing and the nondefault ABC source grouping remain prepared
calculator settings. A passive rear chamber with a saved nonzero QL
requires its prepared leakage resistance. The specialised enclosure
calculator accepts voltage drive with active filters and distributed chambers.

## Evidence

- `0x79a390` reads chamber data and scales the electromechanical driver.
  `0x8b2f40` reads the signed-case driver count labels. `0xfd24a0` restores
  the packed volume and Lossy Le setting and decodes maximum SPL bits.
- `0xa0c910` writes the same records and identifies the swapped port
  caption pair in the tapped mode. The installed `Hornresp.hlp` describes
  driver and chamber units and the ordinary open-baffle topology.
- `native-default-acoustic.txt` is the untouched original 60.60 All
  Charts export of the supplied default record, calculated using the
  unmasked original Windows app in an isolated Wine prefix.
  SHA-256 is `7100b4e80d3f275a0b952158016813bf6c792dab6e4af35de7df38b490bd5e4b`.
  The tests compare all 533 rows from 10 to 20000 Hz including the last
  native export bin. Frequency, real/imaginary/magnitude of normalized
  throat impedance, SPL, electrical impedance, excursion and both
  wrapped and impedance phase agree at the six-decimal export resolution.
- The same tests bind the native edited DAT/text pair and the upgraded
  ID 25.00 positional record, and exercise selected calculator branches.
- The ten saved enclosure designs in `examples/` bind their actual
  original form captions. `native-bp4-power.txt` and
  `native-bp6p-power.txt` are original Loudspeaker Wizard F9 exports.
  All 1,066 rows match frequency, SPL and wrapped phase at the
  two-decimal export precision. The capture also checks the physical
  mass and compliance binding independently of the numeric fixture.
- The paired native augmented passive radiator DAT and labelled exports in
  `../record-exchange/` bind both diaphragm areas and reproduce the same
  prepared response for added masses of 0 and 500 g.
- `native-{ch,od,sh1,bessel,ph1,th}-acoustic.tsv` retain the first eight
  columns and the final electrical phase column of the original
  unmasked All Charts exports `NativeCH.txt`, `NativeOD.txt`,
  `NativeSH1.txt`, `NativeBessel.txt`, `NativePH1.txt` and `NativeTH.txt`.
  The source records are the corresponding designs in `examples/`, with
  the front-loaded Bessel design providing its first-section m value.
  CH uses combined output. The other five use the front output. Each of
  the six 533-row curves agrees at the six-decimal export resolution.

Run `python -m unittest discover -s tests -p test_record_calculator.py`.
