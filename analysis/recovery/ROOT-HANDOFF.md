# Hornresp recovery handoff — 2026-11-28

The public calculator includes Loudspeaker, Dual Offset TL and Multiple Entry
design workflows, a playable Wavefront Simulator and construction geometry.
[Worked examples and validation](calculator.md)

## Current results

| Area | Recovery | Public wiring |
|---|---|---|
| Direct radiator, unbaffled, flat/H/U baffles | Validated, including lined rear transition | `DirectRadiator`; selected output, sweep, supported angular corrections |
| Closed/reflex design and alignment | Validated, including port search and leakage preparation | `RearChamber.from_design` plus public design functions |
| TL sizing: MJK2006, MJK2021A/B/C, BS2022 | Validated, including native rounding | Pass `TransmissionLineDesign` to calculator/sweep; binds OD and `RearAirLoad` |
| Resize | Numeric scaling, limits, field writes and formatting validated | `resize_parameters`; returns updates, does not persist records |
| BP4/BP6S/P/BP8S/P/BPA/BPB/BPC/DBR/ABC/APR | Loads, external flows and selected/combined radiation validated | `EnclosureSelection`; voltage source, prepared transfer or active filter settings |
| Optimum Hypex design | From Specifications and With Driver, including fixed upper corner and fixed T, count scaling and rounded fields | `hypex_calculator_inputs` binds driver, horn, both chambers, air and radiation settings |
| Hypex Approximator | Segment selection, lengths, automatic/manual junctions, volume difference and saved field values | `design.approximate(...)` or `approximate_hypex(...)` feeds the saved sections to point and sweep |
| Directivity | All ten profile kernels, piston/cosine, radiation-space correction, beam width and polar map | `calculate_directivity` selects the outlet. Point and sweep accept `angle_degrees` |
| Impulse and spectrogram | 48 kHz synthesis, alignment, both spectral scales, phase/delay charts, normalized PCM and float WAV | `HornSweep.impulse_response`, `.spectrogram`, `.phase_chart`, `.delay_chart`, `calculate_filter_impulse` and chart renderers |
| Active filters and EQ | Crossover, six bands, Linkwitz circuit, closed-box natural parameters and solver enable gates | `active_filter` feeds point and sweep. `calculate_filter_chart` and Filter Wizard impulse also accept loaded passive networks |
| Room gain | TXT/FRD import, 533 interpolated bins, coverage mask and original chart modes | `RoomGainProfile`, `HornSweep.room_gain_chart`, chart exports and the Loudspeaker Wizard |
| Saved designs | 124-field DAT records, seven legacy layouts, lossless library edits and current/historical TXT exchange | `DatDatabase`, `load_record_exchange`, `record_exchange_from_dat`, `record_exchange_to_dat`, `prepare_record_calculator` and Wizard Save |
| Derived output | ISO 226:2023 phon and sone, driver and electrical power, acoustic watts and conversion efficiency, diaphragm motion, sound pressure, velocity and Strouhal | `HornSweep.loudness_chart`, `.power_chart`, `.mechanical_chart` and `plot_derived_chart` |
| Sample and export | Exact-frequency recalculation, thermal and maximum-output reports, second-harmonic distortion and original chart writers | `calculate_chart_sample`, `calculate_power_sample`, `HornSweep.export` and `export_directivity_index` |
| Special-offset PR/vented/closed | Face loads, final source, control classification, emitted states and chart history | `prepare_special_offset_selection`, `SpecialOffset`, `previous_special_offset` and `HornSweep.final_special_offset` |
| Coupled-front CH1 with side port | Original four-section geometry, chamber/port loading and front, rear and combined outputs | `SpecialOffsetCoupled` in calculator and sweep |
| Loudspeaker and Dual Offset TL Wizards | F6 Boxplan import, record edits and F9 exports, U-frame Auto, drive and chamber controls, four memories, filled lines, optional necks, forced and limited drive, filter overlay, phase and group delay | `LoudspeakerWizard`, `DualOffsetTLWizard`, `import_boxplan_wizard`, `calculate_dual_offset_tl_chart`, `export_loudspeaker_wizard_chart` |
| Multiple Entry Horn Wizard | Two/three-way records, independent drives and filled ducts, delay, per-way filters, chart range and memories, schematic and F9 export | `MultipleEntryRecords`, `MultipleEntryWizard`, `MultipleEntryMemory`, `plot_multiple_entry` |
| Wavefront Simulator | Original iteration, source and wall editing, WFS, finite Current Record projections and all 13 presets at 29 preset/resolution combinations | `wavefront_preset`, `wavefront_from_horn`, `WavefrontSimulation`, `plot_wavefront` |
| Geometry | Throat adaptor, tube/port design, acoustic paths, profile tangents, panel development, volume, wireframes, Le Cléac’h return lip, driver front volume and file writers | `schematic_profile`, `schematic_system_volume`, `horn_wireframe` and the panel/profile renderers |

The Band Pass form uses effective driver parameters and its own input-power
display. Its original dispatcher supports voltage drive, crossover and loss
settings, and resets the additional series/parallel counts. The point report
retains both selected outlet watts and the per-driver display. The efficiency
chart uses actual terminal watts. Main-horn inputs for bare TL and thermal or
limited drive are described in the [calculator guide](calculator.md).

## Broader open subsystems

- **Application forms.** Reproduce the native Windows forms, global parameter/unit/air setup, dialogs and window behavior. End-to-end qualification of the running Windows application belongs here.

## Validation and resume

The working tree and a separately rebuilt checkout both passed **582 tests**
with zero failures, errors or skips. All **26,604 original x86 call records**
matched between runs. The receipt verifies **571 files** in each checkout.
[Integration gate and reproduction notes](calculator.md#current-integration-gate)
Run `python tools/validate_native.py` to refresh the raw packets, artifact hashes
and test report in `analysis/native-oracle/`. The November 13 checkpoint is
`validation-checkpoint-a902e66b634a.json` with 286 tests and 24,949 native calls.

Component evidence

- [Room gain and original chart exports](room-gain/HANDOFF.md), [DAT layouts and migrations](dat/HANDOFF.md),
  [record exchange](record-exchange/HANDOFF.md) and [record-to-calculator support](dat/calculator.md).

- [Loudness, power and diaphragm charts](derived-output/README.md), [native station selection](output-stations/HANDOFF.md),
  [Sample details](power-sample/HANDOFF.md) and [chart file formats](chart-export/HANDOFF.md).
- [Design/Hypex](hypex-design/HANDOFF.md)
- [Enclosures](enclosures/HANDOFF-20261113.md)
- [Special offset](special-offset/HANDOFF.md) and [coupled CH1](special-offset/coupled/HANDOFF.md)
- [TL sizing](tl-design/HANDOFF.md), [direct modes](direct-radiators/HANDOFF.md), [filled frame loads and polar output](frame-filling/HANDOFF.md),
  [throat adaptors](throat-adaptor/HANDOFF.md),
  [lined transition](direct-radiator-lining/HANDOFF.md), [Resize](resize/README.md).
- [Hypex Approximator](hypex-approximator/README.md), [directivity](polar/HANDOFF.md),
  [time domain](time-domain/HANDOFF.md) and [filter settings](filter-binding/README.md).
- [Loudspeaker and Dual Offset TL Wizards](loudspeaker-wizard/HANDOFF.md), [session controls](loudspeaker-wizard/session.md),
  [Multiple Entry](multiple-entry/README.md), [Wavefront](wavefront/HANDOFF.md),
  [construction geometry](geometry-tools/HANDOFF.md) and [Driver Front Volume](driver-front-volume/HANDOFF.md).

Preserve the original EXE and sealed `analysis/vb6-current/pass-6/Hornresp.i64`.

## Git

The November Hypex, enclosure, angular and time-domain checkpoint is
`91ad5d1`. The subsequent wizard, Wavefront and geometry features each have
their own commits on `master`. Use `git log --oneline 91ad5d1..HEAD` to
inspect them individually. For cherry-picks, the enclosure imports in
`25d161b` require `b52aeed`. The port-control changes in `0520cf0` rely on
the block-order correction in `fe3ebf5`. Both pairs are present in the
integrated revision.
