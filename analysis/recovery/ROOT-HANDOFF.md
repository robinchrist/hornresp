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
| Special-offset PR/vented/closed | Face loads, final source, emitted outlet states and display selectors | `SpecialOffset` in calculator and sweep. Closed mode exposes front output |
| Coupled-front CH1 with side port | Original four-section geometry, chamber/port loading and front, rear and combined outputs | `SpecialOffsetCoupled` in calculator and sweep |
| Loudspeaker and Dual Offset TL Wizards | Width, Save, fixed/moving centre, Auto S3 and path; two-driver voltage response for open, mass-loaded and offset-port lines | `loudspeaker_wizard_calculator_inputs`; `calculate_dual_offset_tl` and its sweep |
| Multiple Entry Horn Wizard | Two/three-way coupling, independent amplifiers and rear loads, linked sliders, automatic junctions, chart selection, memories and export | `MultipleEntryWizard.calculate`, `.sweep`, `.chart`; `MultipleEntryMemory` |
| Wavefront Simulator | Original iteration, source and wall editing, WFS, all 13 presets at 29 preset/resolution combinations | `wavefront_preset`, `wavefront_from_horn`, `WavefrontSimulation`, `plot_wavefront` |
| Geometry | Throat adaptor, tube/port design, dipole and offset paths, circular/rectangular/petal profiles, Exact Le Cléac’h construction, driver front volume | `schematic_profile`, `plot_horn_schematic`, profile exports and named design tools |

Usage and supported-option boundaries: [calculator.md](calculator.md).
Enclosures explicitly reject additional counts, forced drive, limits, passive
filters, thermal and advanced-loss options. ABC exposes driver/port1/port2/all;
its grouped magnitude uses power weighting but grouped phase uses raw signed
flows, including the qualified exact-zero fallback. Full Windows/UI parity is
not claimed. Existing ordinary horn `rear_chamber=None` retains zero-load
semantics; native bare TL explicitly requires rear piston air loading.

## Still needs recovery

- Special-offset Windows control classification, chart-state history on exact
  cancellation, and application behavior with zero electrical drive. The numeric
  API accepts prepared configurations and flags the stateless cancellation result.
- Loudspeaker Wizard mode-specific record/control edits beyond the public
  editor. Dual Offset TL filling, optional chamber necks, filtered or limited
  drive, and native phase and group-delay chart arrays.
- Multiple Entry forced drive, filled ducts, form-to-record activation and
  the remaining original controls. [Multiple Entry boundaries](multiple-entry/README.md)
- Current Record Wavefront rasterization for special profiles, chambers,
  compound and offset geometries. [Wavefront fixtures and limits](wavefront/HANDOFF.md)
- Standard schematic tangent columns for profiles identified in the geometry
  handoff, original Windows drawing panels, and export byte fidelity outside
  the qualified layouts. [Geometry scope](geometry-tools/HANDOFF.md)

## Broader open subsystems — not started in this batch

- Room-gain import/interpolation/application and remaining output interpolation,
  scaling, formatting and export behavior.
- Remaining derived-output tools, including loudness (phon/sone) and complete
  efficiency reporting; existing driver power/SPL outputs do not close these.
- Complete record/DAT parsing, editing, persistence and import/export behavior.
- Application forms, parameter/unit/air-constant setup, charts and other UI
  workflows. Full native Windows/runtime/application qualification remains open.

These are unfinished subsystems, not claims that every underlying primitive is
absent. `analysis/coverage.csv` is an older inventory; this handoff and the
specific validated component receipts take precedence over its broad pending rows.

## Validation and resume

The full suite passed **412 tests** with zero failures, errors or skips,
including **71 calculator tests**. It recorded **25,834 original-x86 calls**.
All **389 artifact hashes** matched after execution. [Gate and receipt](calculator.md#current-integration-gate)
Run `python tools/validate_native.py` to refresh the raw packets, artifact hashes
and test report in `analysis/native-oracle/`. The November 13 checkpoint is
`validation-checkpoint-a902e66b634a.json` with 286 tests and 24,949 native calls.

Component evidence and remaining recovery boundaries

- [Design/Hypex](hypex-design/HANDOFF.md)
- [Enclosures](enclosures/HANDOFF-20261113.md)
- [Special offset](special-offset/HANDOFF.md) and [coupled CH1](special-offset/coupled/HANDOFF.md)
- [TL sizing](tl-design/HANDOFF.md), [direct modes](direct-radiators/HANDOFF.md),
  [lined transition](direct-radiator-lining/HANDOFF.md), [Resize](resize/README.md).
- [Hypex Approximator](hypex-approximator/README.md), [directivity](polar/HANDOFF.md),
  [time domain](time-domain/HANDOFF.md) and [filter settings](filter-binding/README.md).
- [Loudspeaker and Dual Offset TL Wizards](loudspeaker-wizard/HANDOFF.md),
  [Multiple Entry](multiple-entry/README.md), [Wavefront](wavefront/HANDOFF.md),
  [construction geometry](geometry-tools/HANDOFF.md) and [Driver Front Volume](driver-front-volume/HANDOFF.md).

Preserve the original EXE and sealed `analysis/vb6-current/pass-6/Hornresp.i64`.

## Git

The November Hypex, enclosure, angular and time-domain checkpoint is
`91ad5d1`. The subsequent wizard, Wavefront and geometry features each have
their own commits on `master`. Use `git log --oneline 91ad5d1..HEAD` to
inspect them individually.
