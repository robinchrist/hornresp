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
| Ap/Lpt, QL | Normal rear vent plus selected inner end correction. Saved QL or Lossless selects leakage. Supply `leakage_q=` for a form with no saved QL field. |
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

Some record types carry coupled bank settings or reuse form captions
across multiple bodies. Multiple entry, enclosure, Paraflex, closed
terminations including special offset, passive diaphragm caption sets,
and sampled profiles requiring separate flare/cutoff values use
their dedicated calculator preparation. Their raw records raise an
explicit error in this binder.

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
  Run `python -m unittest discover -s tests -p test_record_calculator.py`.
